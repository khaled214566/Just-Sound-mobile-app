import 'package:flutter_test/flutter_test.dart';
import 'package:idgaf/core/models/downloader.dart';
import 'package:youtube_explode_dart/youtube_explode_dart.dart';

void main() {
  test('DownloadStatus constants are properly defined', () {
    expect(DownloadStatus.queued, 'QUEUED');
    expect(DownloadStatus.downloading, 'DOWNLOADING');
    expect(DownloadStatus.downloaded, 'DOWNLOADED');
    expect(DownloadStatus.failed, 'FAILED');
    expect(DownloadStatus.deleted, 'DELETED');
  });

  test('YouTube stream resolution with Android client succeeds', () async {
    final yt = YoutubeExplode();
    // Test video ID (Rick Astley - standard test)
    const videoId = 'dQw4w9WgXcQ';

    final manifest = await yt.videos.streamsClient.getManifest(
      videoId,
      requireWatchPage: false,
      ytClients: [YoutubeApiClient.android],
    );

    expect(manifest.streams.isNotEmpty, isTrue);
    expect(manifest.audioOnly.isNotEmpty, isTrue);

    final mp4Audio = manifest.audioOnly.where((s) => s.container == StreamContainer.mp4).toList();
    expect(mp4Audio.isNotEmpty, isTrue);

    yt.close();
  });
}

