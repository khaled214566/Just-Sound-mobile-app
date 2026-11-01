# Graph Report - idgaf  (2026-11-01)

## Corpus Check
- Corpus is ~19,821 words - fits in a single context window. You may not need a graph.

## Summary
- 812 nodes · 976 edges · 103 communities (39 shown, 64 thin omitted)
- Extraction: 96% EXTRACTED · 4% INFERRED · 0% AMBIGUOUS · INFERRED: 37 edges (avg confidence: 0.87)
- Token cost: 0 input · 0 output

## Community Hubs (Navigation)
- Audio Downloader Service
- Audio Background Handler
- macOS Runner Platform Bridge
- Audio Playback Service
- Audio Downloader Service
- Audio Playback Service
- Linux Desktop Runner
- Audio Playback Service
- Local Audio Metadata Scanning
- Audio Downloader Service
- Windows Desktop Runner
- Sort & Filter Bottom Sheet
- Audio Playback Service
- Theme Selection & State
- Favorites Screen & Actions
- Windows Desktop Runner
- Playlist Storage Service
- Windows Desktop Runner
- Favorites Persistence Service
- Track List & Song Management
- Playlist Storage Service
- Playlist Detail Management
- Splash & Startup Routing
- Windows Desktop Runner
- Web Runner & Index
- debug test dart Module
- Home Shell & Navigation
- Windows Desktop Runner
- YouTube Audio Converter Page
- Theme Assets & Colors
- Audio Downloader Service
- Playlists Screen & CRUD
- Favorites Screen & Actions
- Windows Desktop Runner
- analysis options yaml Module
- Theme Assets & Colors
- Theme Selection & State
- Theme Selection & State
- Playlists Screen & CRUD
- Windows Desktop Runner
- Windows Desktop Runner
- Android Runner & Native Config
- Android Runner & Native Config
- Android Runner & Native Config
- Android Runner & Native Config
- Android Runner & Native Config
- Android Runner & Native Config
- Search Asset Module
- Sort Asset Module
- App Logo Asset Module
- YouTube Audio Converter Page
- Dark Mode Asset Module
- Favorites Screen & Actions
- Light Mode Asset Module
- Playlists Screen & CRUD
- Song Logo Dark Asset Module
- Song Logo Light Asset Module
- Songs Asset Module
- iOS Runner & Tests
- iOS Runner & Tests
- iOS Runner & Tests
- iOS Runner & Tests
- iOS Runner & Tests
- iOS Runner & Tests
- iOS Runner & Tests
- iOS Runner & Tests
- iOS Runner & Tests
- iOS Runner & Tests
- iOS Runner & Tests
- iOS Runner & Tests
- iOS Runner & Tests
- iOS Runner & Tests
- iOS Runner & Tests
- iOS Runner & Tests
- iOS Runner & Tests
- iOS Runner & Tests
- iOS Runner & Tests
- iOS Runner & Tests
- Linux Desktop Runner
- Linux Desktop Runner
- Linux Desktop Runner
- macOS Runner Platform Bridge
- macOS Runner Platform Bridge
- macOS Runner Platform Bridge
- macOS Runner Platform Bridge
- macOS Runner Platform Bridge
- macOS Runner Platform Bridge
- macOS Runner Platform Bridge
- Web Runner & Index
- Web Runner & Index
- Web Runner & Index
- Web Runner & Index
- Web Runner & Index
- Web Runner & Index
- Windows Desktop Runner
- Windows Desktop Runner
- Windows Desktop Runner

## God Nodes (most connected - your core abstractions)
1. `dependencies` - 22 edges
2. `Win32Window` - 21 edges
3. `ThemeCubit` - 17 edges
4. `FlutterWindow` - 10 edges
5. `AudioService` - 8 edges
6. `_MyApplication` - 7 edges
7. `WindowClassRegistrar` - 7 edges
8. `SongsPage` - 6 edges
9. `Architecture & State Management` - 6 edges
10. `JUST SOUND Player` - 6 edges

## Surprising Connections (you probably didn't know these)
- `AudioService Architecture` --conceptually_related_to--> `AudioService`  [INFERRED]
  PROJECT_CONTEXT.md → lib/core/models/audio_player.dart
- `ThemeCubit State Persistence` --conceptually_related_to--> `ThemeCubit`  [INFERRED]
  PROJECT_CONTEXT.md → lib/presentation/choose_mode/bloc/theme_cubit.dart
- `Playlists Feature` --conceptually_related_to--> `PlaylistsPage`  [INFERRED]
  README.md → lib/presentation/pages/playlists.dart
- `Playback Feature` --conceptually_related_to--> `SongsPage`  [INFERRED]
  README.md → lib/presentation/pages/songs_page.dart
- `Song Playing Asset` --references--> `AudioService`  [INFERRED]
  assets/images/song_playing.jpg → lib/core/models/audio_player.dart

## Import Cycles
- None detected.

## Hyperedges (group relationships)
- **Core Audio & Data Services** — project_context_audio_service, project_context_playlist_service, project_context_favorites_service, project_context_download_manager [EXTRACTED 1.00]
- **Main UI Feature Suite** — readme_playback_feature, readme_favorites_feature, readme_playlists_feature, readme_downloader_feature [EXTRACTED 1.00]

## Communities (103 total, 64 thin omitted)

### Community 0 - "Audio Downloader Service"
Cohesion: 0.04
Nodes (38): _active, _box, cancelDownload, _cleanStaleStatuses, create, deleted, deleteSong, dispose (+30 more)

### Community 1 - "Audio Background Handler"
Cohesion: 0.05
Nodes (35): BaseAudioHandler, _broadcastState, _init, _loadAndPlay, loadQueue, MusicAudioHandler, pause, play (+27 more)

### Community 2 - "macOS Runner Platform Bridge"
Cohesion: 0.05
Nodes (19): audio_service, audio_session, audiotags, Cocoa, Flutter, FlutterMacOS, Foundation, AppDelegate (+11 more)

### Community 3 - "Audio Playback Service"
Cohesion: 0.05
Nodes (34): build, createState, dispose, Home, _HomeState, initState, _onNavItemTapped, _pages (+26 more)

### Community 4 - "Audio Downloader Service"
Cohesion: 0.05
Nodes (41): dependencies, audio_metadata_reader, audio_service, audio_session, audiotags, build_runner, cupertino_icons, flutter (+33 more)

### Community 5 - "Audio Playback Service"
Cohesion: 0.07
Nodes (29): Song Playing Asset, Songs Page Asset, AudioService, _addSelectedToPlaylist, _audioService, _buildAppBarActions, createState, _currentOrder (+21 more)

### Community 6 - "Linux Desktop Runner"
Cohesion: 0.08
Nodes (14): fl_register_plugins(), main(), first_frame_cb(), my_application_activate(), my_application_class_init(), my_application_dispose(), my_application_init(), my_application_local_command_line() (+6 more)

### Community 7 - "Audio Playback Service"
Cohesion: 0.07
Nodes (22): build, buttonColor, height, onPressed, textColor, textSize, title, _audioService (+14 more)

### Community 8 - "Local Audio Metadata Scanning"
Cohesion: 0.07
Nodes (20): getAlbumArt, metadata, null, dirsToSearch, ext, _extensions, file, fileName (+12 more)

### Community 9 - "Audio Downloader Service"
Cohesion: 0.08
Nodes (23): Downloader Page Asset, build, _buildDownloadList, _buildInputSection, _controller, createState, dispose, _dm (+15 more)

### Community 10 - "Windows Desktop Runner"
Cohesion: 0.12
Nodes (4): wWinMain(), CreateAndAttachConsole(), GetCommandLineArguments(), Utf8FromUtf16()

### Community 11 - "Sort & Filter Bottom Sheet"
Cohesion: 0.10
Nodes (17): build, createState, genre, groupValue, icon, initialSort, initialWay, initState (+9 more)

### Community 12 - "Audio Playback Service"
Cohesion: 0.10
Nodes (18): SortOption, _applySort, _audioService, build, _cachedFavorites, createState, _currentOrder, _currentSort (+10 more)

### Community 13 - "Theme Selection & State"
Cohesion: 0.10
Nodes (12): createState, _darkScaleAnimation, _darkScaleController, dispose, initState, isSelected, _lightScaleAnimation, _lightScaleController (+4 more)

### Community 14 - "Favorites Screen & Actions"
Cohesion: 0.10
Nodes (17): AppImages, basePath, chooseModeBG, format, introBG, AppVectors, basePath, converter (+9 more)

### Community 15 - "Windows Desktop Runner"
Cohesion: 0.16
Nodes (6): EnableNonClientDpiScaling, Scale(), Win32Window::Win32Window(), WindowClassRegistrar, class_registered_, instance_

### Community 16 - "Playlist Storage Service"
Cohesion: 0.16
Nodes (11): hashCode, operator, PlaylistAdapter, read, typeId, write, copyWith, id (+3 more)

### Community 17 - "Windows Desktop Runner"
Cohesion: 0.12
Nodes (4): FlutterWindow, flutter_controller_, FlutterWindow::FlutterWindow(), project_

### Community 18 - "Favorites Persistence Service"
Cohesion: 0.11
Nodes (13): addFavorite, clearAllFavorites, closeDatabase, _database, favoriteFilePathsNotifier, getAllFavorites, getFavoriteFilePaths, getFavoritesCount (+5 more)

### Community 19 - "Track List & Song Management"
Cohesion: 0.14
Nodes (9): buildActions, buildLeading, buildResults, buildSuggestions, MySearchDelegate, ThemeCubit, _selectDark, _selectLight (+1 more)

### Community 20 - "Playlist Storage Service"
Cohesion: 0.13
Nodes (11): addSongToPlaylist, _box, createPlaylist, deletePlaylist, dispose, _init, _instance, _loadPlaylists (+3 more)

### Community 21 - "Playlist Detail Management"
Cohesion: 0.15
Nodes (10): Playlists Asset, _createPlaylistDialog, createState, _deletePlaylist, _initService, initState, _isLoading, _playlistService (+2 more)

### Community 22 - "Splash & Startup Routing"
Cohesion: 0.18
Nodes (4): build, init, initFlutter, main

### Community 23 - "Windows Desktop Runner"
Cohesion: 0.24
Nodes (4): Win32Window, child_content_, quit_on_close_, window_handle_

### Community 24 - "Web Runner & Index"
Cohesion: 0.18
Nodes (10): background_color, description, display, icons, name, orientation, prefer_related_applications, short_name (+2 more)

### Community 25 - "debug test dart Module"
Cohesion: 0.20
Nodes (4): build, DebugApp, main, main

### Community 26 - "Home Shell & Navigation"
Cohesion: 0.22
Nodes (6): build, checkFirstLaunch, createState, initState, OpeningPage, _OpeningPageState

### Community 28 - "YouTube Audio Converter Page"
Cohesion: 0.22
Nodes (8): Intro Background Asset, BasicAppButton, _RadioSection, MyApp, _ModeSelector, GetStartedPage, _DownloadTile, _StatusDot

### Community 29 - "Theme Assets & Colors"
Cohesion: 0.22
Nodes (7): AppColors, darkBackground, darkGrey, grey, lightBackground, lightBlue, primary

### Community 30 - "Audio Downloader Service"
Cohesion: 0.22
Nodes (9): DownloadManager, FavoritesService, PlaylistService, Architecture & State Management, AudioService Architecture, DownloadManager Architecture, FavoritesService Architecture, PlaylistService Architecture (+1 more)

### Community 31 - "Playlists Screen & CRUD"
Cohesion: 0.22
Nodes (3): build, build, build

### Community 32 - "Favorites Screen & Actions"
Cohesion: 0.29
Nodes (6): Favorites Asset, SortFilterBottomSheet, _SortFilterBottomSheetState, FavoritesPage, _FavoritesPageState, Favorites Feature

### Community 34 - "analysis options yaml Module"
Cohesion: 0.33
Nodes (5): analyzer, exclude, include, linter, rules

### Community 35 - "Theme Assets & Colors"
Cohesion: 0.33
Nodes (3): AppTheme, darkTheme, lightTheme

### Community 36 - "Theme Selection & State"
Cohesion: 0.40
Nodes (4): Choose Mode Bg Asset, ChooseModePage, _ChooseModePageState, Theme & Onboarding Feature

### Community 37 - "Theme Selection & State"
Cohesion: 0.40
Nodes (3): fromJson, toJson, updateTheme

### Community 38 - "Playlists Screen & CRUD"
Cohesion: 0.50
Nodes (4): Project Overview, JUST SOUND Player, Playback Feature, Playlists Feature

### Community 39 - "Windows Desktop Runner"
Cohesion: 0.50
Nodes (3): Point, x, y

### Community 40 - "Windows Desktop Runner"
Cohesion: 0.50
Nodes (3): Size, height, width

## Knowledge Gaps
- **387 isolated node(s):** `main`, `build`, `onPressed`, `title`, `height` (+382 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 553 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **64 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `AudioService` connect `Audio Playback Service` to `Audio Background Handler`, `Audio Playback Service`, `Audio Playback Service`, `Audio Playback Service`, `Audio Downloader Service`?**
  _High betweenness centrality (0.020) - this node is a cross-community bridge._
- **What connects `main`, `build`, `onPressed` to the rest of the system?**
  _387 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `Audio Downloader Service` be split into smaller, more focused modules?**
  _Cohesion score 0.041666666666666664 - nodes in this community are weakly interconnected._
- **Why does `ThemeCubit` connect `Track List & Song Management` to `Theme Selection & State`, `Theme Selection & State`, `Audio Playback Service`, `Theme Selection & State`, `YouTube Audio Converter Page`, `Audio Downloader Service`, `Playlists Screen & CRUD`?**
  _High betweenness centrality (0.016) - this node is a cross-community bridge._
- **Should `Audio Background Handler` be split into smaller, more focused modules?**
  _Cohesion score 0.04734299516908213 - nodes in this community are weakly interconnected._
- **Why does `FavoritesService` connect `Audio Downloader Service` to `Favorites Persistence Service`, `Audio Playback Service`, `Audio Playback Service`?**
  _High betweenness centrality (0.013) - this node is a cross-community bridge._
- **Should `macOS Runner Platform Bridge` be split into smaller, more focused modules?**
  _Cohesion score 0.05353535353535353 - nodes in this community are weakly interconnected._