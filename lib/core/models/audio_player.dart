import 'dart:async';
import 'dart:math';
import 'package:audio_service/audio_service.dart';
import 'package:audio_session/audio_session.dart';
import 'package:flutter/foundation.dart';
import 'package:just_audio/just_audio.dart';

/// A singleton [AudioService] so playback state is never lost across
/// widget rebuilds or navigation.
class AudioService {
  //  Singleton 
  static final AudioService _instance = AudioService._internal();

  factory AudioService() => _instance;
  AudioService._internal() {
    _initAudioSession();
    _audioPlayer.playerStateStream.listen((state) {
      isPlaying.value = state.playing;
      if (state.processingState == ProcessingState.completed) {
        if (_currentIndex >= 0 && _currentIndex < _queue.length) {
          playNext();
        }
      }
    });
  }

  Future<void> _initAudioSession() async {
    try {
      final session = await AudioSession.instance;
      await session.configure(const AudioSessionConfiguration.music());

      session.interruptionEventStream.listen((event) {
        if (event.begin) {
          switch (event.type) {
            case AudioInterruptionType.duck:
              _audioPlayer.setVolume(0.5);
              break;
            case AudioInterruptionType.pause:
            case AudioInterruptionType.unknown:
              pause();
              break;
          }
        } else {
          switch (event.type) {
            case AudioInterruptionType.duck:
              _audioPlayer.setVolume(1.0);
              break;
            case AudioInterruptionType.pause:
              break;
            case AudioInterruptionType.unknown:
              break;
          }
        }
      });

      session.becomingNoisyEventStream.listen((_) {
        pause();
      });
    } catch (e) {
      debugPrint("Error initializing AudioSession: $e");
    }
  }

  //  Internal player 
  final AudioPlayer _audioPlayer = AudioPlayer();

  //  State (observable so the UI can react) 
  /// File path of the currently active song. `null` means nothing loaded.
  final ValueNotifier<String?> currentFilePath = ValueNotifier<String?>(null);

  /// True while the player is actively playing.
  final ValueNotifier<bool> isPlaying = ValueNotifier<bool>(false);

  /// Holds the current playlist for the MiniPlayer
  final ValueNotifier<List<Map<String, dynamic>>> currentQueue = ValueNotifier(
    [],
  );

  /// True while shuffle mode is actively applied to the playback queue.
  final ValueNotifier<bool> isShuffle = ValueNotifier<bool>(false);

  // Concurrency tracking 
  /// Incremented with every new play request to cancel and discard stale in-flight loads.
  int _playSessionId = 0;

  // Internal index for playback control 
  int _currentIndex = -1;

  // Queue 
  List<Map<String, dynamic>> _queue = [];

  /// Preserved copy of the canonical queue before shuffle was activated.
  List<Map<String, dynamic>> _unshuffledQueue = [];

  /// Replace the queue. Automatically preserves the currently playing song
  /// by locating its new index (if it still exists in the new queue).
  void setQueue(List<Map<String, dynamic>> newQueue) {
    final String? playingPath = currentFilePath.value;

    _unshuffledQueue = List<Map<String, dynamic>>.from(newQueue);

    if (isShuffle.value && playingPath != null) {
      final exists = newQueue.any((s) => s['filePath'] == playingPath);
      if (!exists) {
        _queue = List<Map<String, dynamic>>.from(newQueue);
        _currentIndex = -1;
        _syncFilePathFromIndex();
        currentQueue.value = List.unmodifiable(_queue);
      }
    } else {
      _queue = List<Map<String, dynamic>>.from(newQueue);
      if (playingPath != null) {
        _currentIndex = _queue.indexWhere(
          (song) => song['filePath'] == playingPath,
        );
      } else {
        _currentIndex = -1;
      }
      _syncFilePathFromIndex();
      currentQueue.value = List.unmodifiable(_queue);
    }
  }

  /// Randomly shuffles [songs] and begins playback immediately.
  /// If [initialIndex] is provided, that song is placed first and the remaining
  /// songs are shuffled around it. Set [startPlaying] to false to shuffle the queue
  /// without triggering immediate audio playback (useful for testing or preparing queue).
  Future<void> shuffleAndPlay(
    List<Map<String, dynamic>> songs, {
    int? initialIndex,
    bool startPlaying = true,
  }) async {
    if (songs.isEmpty) return;

    _unshuffledQueue = List<Map<String, dynamic>>.from(songs);

    List<Map<String, dynamic>> shuffled;
    if (initialIndex != null &&
        initialIndex >= 0 &&
        initialIndex < songs.length) {
      final firstSong = songs[initialIndex];
      final others = List<Map<String, dynamic>>.from(songs)
        ..removeAt(initialIndex);
      others.shuffle(Random());
      shuffled = [firstSong, ...others];
    } else {
      shuffled = List<Map<String, dynamic>>.from(songs)..shuffle(Random());
    }

    _queue = shuffled;
    _currentIndex = 0;
    _syncFilePathFromIndex();
    isShuffle.value = true;
    currentQueue.value = List.unmodifiable(_queue);

    if (startPlaying) {
      final sessionId = ++_playSessionId;
      await _playCurrent(sessionId);
    }
  }

  /// Toggles shuffle mode on/off.
  /// If turning ON while playing: keeps the currently playing song at index 0 and shuffles the rest.
  /// If turning OFF: restores the original un-shuffled queue while keeping the active track.
  void toggleShuffle() {
    if (_queue.isEmpty && _unshuffledQueue.isEmpty) return;

    if (isShuffle.value) {
      // Turn OFF shuffle
      if (_unshuffledQueue.isNotEmpty) {
        final playingPath = currentFilePath.value;
        _queue = List<Map<String, dynamic>>.from(_unshuffledQueue);
        if (playingPath != null) {
          _currentIndex = _queue.indexWhere(
            (s) => s['filePath'] == playingPath,
          );
        }
        currentQueue.value = List.unmodifiable(_queue);
      }
      isShuffle.value = false;
    } else {
      // Turn ON shuffle
      _unshuffledQueue = List<Map<String, dynamic>>.from(_queue);
      if (_currentIndex >= 0 && _currentIndex < _queue.length) {
        final currentSong = _queue[_currentIndex];
        final others = List<Map<String, dynamic>>.from(_queue)
          ..removeAt(_currentIndex);
        others.shuffle(Random());
        _queue = [currentSong, ...others];
        _currentIndex = 0;
      } else {
        _queue = List<Map<String, dynamic>>.from(_queue)..shuffle(Random());
        _currentIndex = 0;
      }
      isShuffle.value = true;
      currentQueue.value = List.unmodifiable(_queue);
    }
  }

  // Playback 

  /// Main entry point used by the song list.
  Future<void> playFromList(List<Map<String, dynamic>> songs, int index) async {
    // Determine if we are tapping the currently playing song from the same queue
    final String? playingPath = currentFilePath.value;
    final bool isSameSong =
        playingPath != null &&
        index >= 0 &&
        index < songs.length &&
        songs[index]['filePath'] == playingPath;

    if (isSameSong) {
      // Toggle play/pause
      if (isPlaying.value) {
        await pause();
      } else {
        await resume();
      }
      return;
    }

    _unshuffledQueue = List<Map<String, dynamic>>.from(songs);

    if (isShuffle.value) {
      // User tapped a specific song while shuffle is enabled:
      // Start this song and shuffle the rest around it
      final chosen = songs[index];
      final others = List<Map<String, dynamic>>.from(songs)..removeAt(index);
      others.shuffle(Random());
      _queue = [chosen, ...others];
      _currentIndex = 0;
    } else {
      _queue = List<Map<String, dynamic>>.from(songs);
      _currentIndex = index;
    }

    _syncFilePathFromIndex();
    currentQueue.value = List.unmodifiable(_queue);

    final sessionId = ++_playSessionId;
    await _playCurrent(sessionId);
  }

  Future<void> _playCurrent(int sessionId) async {
    if (_currentIndex < 0 || _currentIndex >= _queue.length) return;

    final song = _queue[_currentIndex];
    final path = song['filePath'] as String?;
    if (path == null) return;

    try {
      if (sessionId != _playSessionId) return;

      // Ensure audio session is activated and audio focus is granted
      final session = await AudioSession.instance;
      if (sessionId != _playSessionId) return;

      final hasFocus = await session.setActive(true);
      if (sessionId != _playSessionId) return;

      if (!hasFocus) {
        debugPrint("Audio focus request was denied by the OS.");
        isPlaying.value = false;
        return;
      }

      await _audioPlayer.setAudioSource(
        AudioSource.uri(
          Uri.file(path),
          tag: MediaItem(
            id: path,
            title: song['title'] ?? 'Unknown Title',
            artist: song['artist'] ?? 'Unknown Artist',
            album: song['album'] ?? 'Unknown Album',
            duration: song['duration'] != null
                ? Duration(milliseconds: song['duration'] as int)
                : null,
          ),
        ),
      );

      // Check again if user selected another track while setAudioSource was loading
      if (sessionId != _playSessionId) return;

      await _audioPlayer.play().timeout(
        const Duration(seconds: 3),
        onTimeout: () {
          debugPrint("Timeout waiting for player.play()");
        },
      );

      if (sessionId == _playSessionId) {
        isPlaying.value = true;
      }
    } on PlayerInterruptedException catch (_) {
      // Expected when switching tracks quickly or when cancelled by a newer play request.
      // Must NOT call playNext() here!
      debugPrint("Track loading interrupted for: $path");
    } catch (e) {
      debugPrint("Error loading audio: $e");
      // Only advance if this failure belongs to the latest requested track
      if (sessionId == _playSessionId) {
        if (_currentIndex < _queue.length - 1) {
          playNext();
        } else {
          await _audioPlayer.stop();
          _currentIndex = -1;
          _syncFilePathFromIndex();
        }
      }
    }
  }

  //  Controls 

  Future<void> playNext() async {
    if (_currentIndex < _queue.length - 1) {
      _currentIndex++;
      _syncFilePathFromIndex();
      final sessionId = ++_playSessionId;
      await _playCurrent(sessionId);
    } else if (isShuffle.value && _queue.isNotEmpty) {
      // In shuffle mode, loop smoothly back to beginning of the shuffled list
      _currentIndex = 0;
      _syncFilePathFromIndex();
      final sessionId = ++_playSessionId;
      await _playCurrent(sessionId);
    } else {
      await _audioPlayer.stop();
      _currentIndex = -1;
      _syncFilePathFromIndex();
    }
  }

  Future<void> playPrevious() async {
    try {
      final pos = await getPosition();
      if (pos != null && pos.inSeconds >= 3) {
        await seek(Duration.zero);
        return;
      }
    } catch (_) {}

    if (_currentIndex > 0) {
      _currentIndex--;
      _syncFilePathFromIndex();
      final sessionId = ++_playSessionId;
      await _playCurrent(sessionId);
    } else {
      await seek(Duration.zero);
    }
  }

  Future<void> pause() async {
    try {
      await _audioPlayer.pause();
    } catch (e) {
      debugPrint("Error pausing audio: $e");
    } finally {
      isPlaying.value = false;
    }
  }

  Future<void> resume() async {
    if (_currentIndex < 0 || _currentIndex >= _queue.length) return;

    try {
      final session = await AudioSession.instance;
      final activated = await session.setActive(true);
      if (!activated) {
        debugPrint("Cannot resume: audio focus request denied");
        isPlaying.value = false;
        return;
      }

      await _audioPlayer.play().timeout(
        const Duration(seconds: 3),
        onTimeout: () {
          debugPrint("Timeout waiting for resume play()");
        },
      );
      isPlaying.value = true;
    } catch (e) {
      debugPrint("Error resuming audio: $e");
    }
  }

  /// Returns the current playback position.
  Future<Duration?> getPosition() async => _audioPlayer.position;

  /// Returns the total duration of the current track.
  Future<Duration?> getDuration() async => _audioPlayer.duration;

  /// Seeks to the given [position] in the current track.
  Future<void> seek(Duration position) async => _audioPlayer.seek(position);

  // Exposed for widgets that need low-level stream access (e.g. seek bar).
  AudioPlayer get player => _audioPlayer;

  //  Private helpers 
  void _syncFilePathFromIndex() {
    if (_currentIndex >= 0 && _currentIndex < _queue.length) {
      currentFilePath.value = _queue[_currentIndex]['filePath'] as String?;
    } else {
      currentFilePath.value = null;
    }
  }

  /// No-op kept for API compatibility  the singleton is never truly disposed.
  void dispose() {}
}
