import 'package:flutter_test/flutter_test.dart';
import 'package:idgaf/core/models/audio_player.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('AudioService singleton and initial state test', () {
    final service1 = AudioService();
    final service2 = AudioService();

    expect(identical(service1, service2), isTrue);
    expect(service1.isPlaying.value, isFalse);
    expect(service1.currentFilePath.value, isNull);
    expect(service1.currentQueue.value, isEmpty);
  });

  test('AudioService queue and index tracking test', () {
    final service = AudioService();
    final sampleSongs = [
      {'filePath': '/path/song1.mp3', 'title': 'Song 1', 'artist': 'Artist 1'},
      {'filePath': '/path/song2.mp3', 'title': 'Song 2', 'artist': 'Artist 2'},
    ];

    service.setQueue(sampleSongs);
    expect(service.currentQueue.value.length, 2);
    expect(service.currentFilePath.value, isNull);
  });
}

