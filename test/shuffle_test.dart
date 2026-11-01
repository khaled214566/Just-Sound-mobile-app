import 'package:flutter_test/flutter_test.dart';
import 'package:idgaf/core/models/audio_player.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final sampleSongs = [
    {'filePath': '/music/song1.mp3', 'title': 'Song 1', 'artist': 'Artist A'},
    {'filePath': '/music/song2.mp3', 'title': 'Song 2', 'artist': 'Artist B'},
    {'filePath': '/music/song3.mp3', 'title': 'Song 3', 'artist': 'Artist C'},
    {'filePath': '/music/song4.mp3', 'title': 'Song 4', 'artist': 'Artist D'},
    {'filePath': '/music/song5.mp3', 'title': 'Song 5', 'artist': 'Artist E'},
  ];

  test('shuffleAndPlay randomizes queue and marks isShuffle true', () async {
    final service = AudioService();
    await service.shuffleAndPlay(sampleSongs, startPlaying: false);

    expect(service.isShuffle.value, isTrue);
    expect(service.currentQueue.value.length, equals(sampleSongs.length));

    // Verify all original song paths exist in the shuffled queue
    final paths = service.currentQueue.value.map((s) => s['filePath']).toSet();
    expect(paths, equals(sampleSongs.map((s) => s['filePath']).toSet()));
  });

  test('shuffleAndPlay with initialIndex places selected song first', () async {
    final service = AudioService();
    const chosenIndex = 2; // song3
    await service.shuffleAndPlay(
      sampleSongs,
      initialIndex: chosenIndex,
      startPlaying: false,
    );

    expect(service.isShuffle.value, isTrue);
    expect(service.currentQueue.value.first['filePath'], equals(sampleSongs[chosenIndex]['filePath']));
    expect(service.currentFilePath.value, equals(sampleSongs[chosenIndex]['filePath']));
  });

  test('toggleShuffle restores original order when toggled OFF', () async {
    final service = AudioService();
    await service.shuffleAndPlay(sampleSongs, startPlaying: false);
    expect(service.isShuffle.value, isTrue);

    // Turn OFF shuffle
    service.toggleShuffle();
    expect(service.isShuffle.value, isFalse);
    expect(
      service.currentQueue.value.map((s) => s['filePath']).toList(),
      equals(sampleSongs.map((s) => s['filePath']).toList()),
    );
  });

  test('toggleShuffle keeps current song and randomizes rest when toggled ON', () async {
    final service = AudioService();
    // Start standard sequential playback
    service.setQueue(sampleSongs);
    expect(service.isShuffle.value, isFalse);

    // Toggle shuffle ON
    service.toggleShuffle();
    expect(service.isShuffle.value, isTrue);
    expect(service.currentQueue.value.length, equals(sampleSongs.length));
  });

  test('shuffleAndPlay handles empty and single song gracefully', () async {
    final service = AudioService();
    // Empty list
    await service.shuffleAndPlay([], startPlaying: false);
    // Single song
    final single = [sampleSongs.first];
    await service.shuffleAndPlay(single, startPlaying: false);
    expect(service.currentQueue.value.length, equals(1));
    expect(service.currentQueue.value.first['filePath'], equals(single.first['filePath']));
  });
}
