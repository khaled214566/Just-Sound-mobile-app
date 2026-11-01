# PROJECT_CONTEXT

## 1. Project Overview

`idgaf` is a Flutter-based audio player and downloader app. It targets mobile platforms, primarily Android, with support for local audio playback, playlist management, favorites, theme selection, and YouTube-to-audio downloads.

Core purpose:
- scan and play local music files from storage
- manage favorites and playlists
- download YouTube audio tracks and persist them to local storage
- provide a mini-player and playback queue
- support a first-launch onboarding flow with light/dark theme selection

## 2. Architecture

### State management
- `flutter_bloc` / `hydrated_bloc` is used for app theme persistence via `ThemeCubit`
- `ValueNotifier` / `ValueListenableBuilder` is used extensively for reactive UI state across playback queue, current playing song, favorites, playlists, and downloader progress
- Singleton services are used for audio playback, favorites, and playlist persistence

### Folder structure
- `lib/main.dart` — app entrypoint, theme initialization, onboarding routing, `HydratedBloc` storage setup, and `JustAudioBackground` initialization
- `lib/core/` — business logic and reusable core models/services/configuration
  - `configs/` — app theme colors, themes, assets definitions
  - `models/` — playback service, playlist persistence, favorites persistence, downloader, song metadata loader, permission helpers, bottom sheet UI, mini player, and search delegate
  - `utils/` — likely shared utilities if present (not deeply inspected, but typically helper functions)
- `lib/presentation/` — UI screens and pages
  - `choose_mode/` — onboarding theme selection flow with `ThemeCubit`
  - `home/` — main tabbed app shell with bottom navigation and global mini-player area
  - `intro/` — onboarding entry page and navigation to theme selection
  - `pages/` — main app screens: Songs, Favorites, Playlists, Download, Playlist detail
  - `splash/` — opening page checks first-launch state and routes to either onboarding or home
- `lib/common/` — shared UI widgets, such as buttons

## 3. Key Models & Services

- `AudioService` (`lib/core/models/audio_player.dart`)
  - singleton playback manager wrapping `just_audio`
  - exposes `currentFilePath`, `isPlaying`, `currentQueue` via `ValueNotifier`
  - handles queue updates, play/pause/resume/seek/next/previous, and maintains `_currentIndex`

- `PlaylistService` (`lib/core/models/playlist_service.dart`)
  - Hive-backed singleton service for playlist CRUD
  - exposes `playlistsNotifier` to update playlist UI reactively
  - manages playlist creation, deletion, rename, add/remove song operations

- `FavoritesService` (`lib/core/models/favorites_service.dart`)
  - singleton SQLite-backed favorites manager
  - exposes `favoriteFilePathsNotifier`
  - persists favorite song metadata and artwork
  - supports add/remove/clear and query operations

- `SongLoader` / `getSongMetadata` (`lib/core/models/files_loader.dart`)
  - scans configured local directories for supported audio extensions (`.mp3`, `.m4a`)
  - reads metadata with `audio_metadata_reader`
  - returns normalized song map data for UI and playback

- `DownloadManager` (`lib/core/models/downloader.dart`)
  - Hive-backed download queue manager for YouTube audio extraction
  - uses `youtube_explode_dart` and `audiotags`
  - exposes `downloadsNotifier` and `getProgressNotifier(videoId)`
  - writes downloaded `.m4a` files into `saveDirectory`
  - maintains concurrent downloads, cancellation, and persisted status

- `PermissionService` (`lib/core/models/permission.dart`)
  - central helper to request storage permissions on Android

- `ThemeCubit` (`lib/presentation/choose_mode/bloc/theme_cubit.dart`)
  - `HydratedCubit<ThemeMode>` that stores the selected theme across app restarts

- `MiniPlayer` (`lib/core/models/miniPlayer.dart`)
  - reusable playback controls widget that listens to `AudioService.currentQueue` and `isPlaying`
  - renders play/pause/prev/next and a seek bar

- `SortFilterBottomSheet` (`lib/core/models/BottomSheet.dart`)
  - reusable sort/filter bottom sheet UI
  - supports sort options: title, artist, album, date and order ascending/descending

## 4. Data Flow

1. App startup in `main.dart` initializes Hive, `PlaylistService.instance`, and `HydratedBloc.storage`.
2. `OpeningPage` checks `SharedPreferences` first-launch state and routes to either `GetStartedPage` or `Home`.
3. `ChooseModePage` sets theme using `ThemeCubit`, which is persisted by `hydrated_bloc`.
4. `Home` hosts bottom navigation and an `IndexedStack` of page widgets.
5. `SongsPage` triggers `SongLoader.loadSongs()` after permission grant, loads local audio metadata, stores results in `_songs`, and calls `AudioService.setQueue(_songs)`.
6. `AudioService` exposes the current queue and current playing path via `ValueNotifier`, enabling `MiniPlayer`, `SongsPage`, `FavoritesPage`, and playlist pages to react to playback changes.
7. `FavoritesService` and `PlaylistService` both expose `ValueNotifier` objects for reactive UI updates:
   - `FavoritesPage` listens to `favoriteFilePathsNotifier` and refreshes cached favorites.
   - `PlaylistsPage` listens to `playlistsNotifier` and rebuilds playlist list automatically.
8. `DownloadPage` uses `DownloadManager.create()` to initialize a Hive downloads box and enqueues downloads. The manager updates `downloadsNotifier` and per-item progress notifiers.
9. Playlist detail pages load playlist song IDs, read metadata with `getSongMetadata`, and display the track list.

Singleton/instance patterns:
- `AudioService()` returns a singleton factory instance.
- `FavoritesService()` returns a singleton factory instance.
- `PlaylistService.instance` is an async singleton getter.
- `DownloadManager.create()` returns a managed instance (not strictly singleton but reused in page lifecycle).

Reactive UI patterns:
- `ValueListenableBuilder` wraps `AudioService.currentQueue`, `AudioService.currentFilePath`, `FavoritesService.favoriteFilePathsNotifier`, `PlaylistService.playlistsNotifier`, and download progress state.
- Some pages add/remove listeners manually on `ValueNotifier` for state-driven rebuilds.

## 5. UI Conventions

- The app uses dark theme styling by default, but supports light mode via `ThemeCubit`.
- `AppColors` centralizes the color palette and is used widely across pages.
- Page scaffolds generally use transparent or dark-grey AppBars and `backgroundColor: AppColors.darkBackground`.
- Common patterns:
  - long-press to enter multi-selection mode on song list items
  - list items show `Checkbox` when selection mode is active
  - `ListView.builder` renders song rows with artwork, title, subtitle, and trailing action buttons
  - `MiniPlayer` is shown below page content when the queue is non-empty
  - bottom sheets are used for sort/filter selection (`showSortFilterSheet`)
  - `AlertDialog` is used for playlist creation and deletion confirmation
  - `Dismissible` is used for playlist deletion in `PlaylistsPage`
- Reusable widgets like `BasicAppButton` centralize button styling.
- Onboarding flow uses full-screen background images, large illustration vectors, and `BasicAppButton`.

## 6. Naming & Style Conventions

- Pages are named `{Feature}Page` and stored in `lib/presentation/pages/`.
- Service classes are named `{Feature}Service` and stored under `lib/core/models/`.
- Models use plain Dart classes with Hive adapters where needed (`Playlist`).
- `ValueNotifier` fields use descriptive names ending with `Notifier`.
- `State` classes follow the `_{WidgetName}State` pattern.
- `ThemeCubit` uses `updateTheme(...)` to mutate state.
- UI uses `const` constructors and incremental `state` fields when needed.
- File paths and asset constants are centralized in `core/configs/assets/`.
- Methods are grouped with comments like `// ───` in core services and download manager to clarify behavior.
- Local song data is represented as `Map<String, dynamic>` rather than a dedicated song model in most UI flows.

## 7. Known Gotchas / TODOs

- Many song objects are plain `Map<String, dynamic>`, so field names must be consistent (`filePath`, `title`, `artist`, `album`, `duration`, `artwork`, `downloadDate`).
- The downloader and song scanner both hardcode `'/storage/emulated/0/Download'`; this is Android-specific and may not work on all platforms.
- `PlaylistService` and `DownloadManager` use Hive boxes; `Hive.registerAdapter(PlaylistAdapter())` must be called before `PlaylistService.instance`.
- `FavoritesService` database migration logic is present but may be fragile if schema changes again.
- `AudioService` is a singleton and cannot be safely disposed; it retains playback state across navigation.
- `OpeningPage` uses `SharedPreferences` to detect first launch and immediately pushes replacement routes, so rapid app startup depends on `SharedPreferences` readiness.
- Some files contain `// ignore_for_file: unused_element`, indicating potential dead code or refactor leftovers.
- No centralized song model is consistently used; adding one could clean up repeated map access.
- `DownloadManager` only supports `.m4a` naming and uses `audio_metadata_reader` for local metadata; downloaded file metadata may differ depending on YouTube content.

## 8. How to Build & Run

### Install dependencies

```bash
flutter pub get
```

### Run on attached device

```bash
flutter run
```

### Build APK release

```bash
flutter build apk --release
```

### Install to a specific Android device

1. List devices:

```bash
flutter devices
```

2. Build and install:

```bash
flutter install -d <device_id>
```

### Build for iOS

```bash
flutter build ios --release
```

(Requires Xcode and proper code signing)

---

### Notes for future AI assistants

- Prefer working through `AudioService`, `PlaylistService`, and `FavoritesService` rather than manipulating raw maps directly when possible.
- Keep the Android storage path assumption in mind when modifying download or local song scanning logic.
- Theme management is handled globally by `ThemeCubit` and persisted with `hydrated_bloc`.
- Most UI state is page-local, with the playback queue and favorites/playlists exposed through `ValueNotifier` objects.
