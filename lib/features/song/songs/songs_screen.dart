// Flutter imports:
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

// Package imports:
import 'package:styled_widget/styled_widget.dart';

// Project imports:
import '../../../common/utils/logging/app_logger.dart';
import '../../../common/utils/formatting/song_text_utils.dart';
import '../../../common/utils/display/app_window.dart';
import '../../../common/widgets/app_intents.dart';
import '../../../common/widgets/list_items/search_book_item.dart';
import '../../../common/widgets/list_items/search_song_item.dart';
import '../../../core/theme/theme_styles.dart';
import '../../../data/models/song/songbook.dart';
import '../../../data/models/song/songbook_all.dart';
import '../../../data/models/song/songext.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../../home/main/shell/app_module.dart';
import '../../home/main/shell/module_focus.dart';
import '../../home/song_search/bloc/song_search_bloc.dart';
import '../../home/song_search/ui/song_search_screen.dart';
import '../../presentation/controller/presentation_controller.dart';

part 'widgets/song_viewer.dart';
part 'widgets/list_widgets.dart';

class SongsScreen extends StatefulWidget {
  final SongSearchScreenState parent;

  const SongsScreen({super.key, required this.parent});

  @override
  State<SongsScreen> createState() => _SongsScreenState();
}

class _SongsScreenState extends State<SongsScreen> {
  SongSearchScreenState get parent => widget.parent;

  Future<void> onSongSelect(SongExt song, bool shouldOpen) async {
    parent.selectSong(song);
    if (shouldOpen) parent.presentSelected();
  }

  Future<void> onSongOpen() => parent.presentSelected();

  @override
  Widget build(BuildContext context) {
    final presentation = PresentationController.instance;
    return ListenableBuilder(
      listenable: Listenable.merge([presentation, AppWindow.fullScreen]),
      builder: (context, _) => LayoutBuilder(
        builder: (context, dimens) {
          final outline = Theme.of(context).colorScheme.outlineVariant;
          final l10n = AppLocalizations.of(context)!;
          final hidePreview = presentation.active || AppWindow.fullScreen.value;
          final filteredSongs = parent.filtered;
          var bigScreenView = Row(
            children: [
              Column(
                    children: [
                      BooksList(
                        books: parent.books,
                        selectedBook: parent.selectedBook,
                      ),
                      if (filteredSongs.isEmpty)
                        Text(l10n.noSongsInSongbook).center().expanded()
                      else
                        SongsList(
                          selectedSong: parent.selectedSong,
                          songs: filteredSongs,
                          onTap: onSongSelect,
                          isBigScreen: true,
                          showSongbook: parent.showingAllSongbooks,
                        ).expanded(),
                    ],
                  )
                  .decorated(
                    border: Border(right: BorderSide(color: outline)),
                  )
                  .expanded(),
              if (!hidePreview)
                (parent.selectedSong.songId == 0
                        ? Text(l10n.noSongSelected).center()
                        : SongViewer(song: parent.selectedSong))
                    .expanded(),
            ],
          );
          return Shortcuts(
            shortcuts: <ShortcutActivator, Intent>{
              CharacterActivator('s'): SearchIntent(),
              const SingleActivator(LogicalKeyboardKey.keyF, control: true):
                  SearchIntent(),
              SingleActivator(LogicalKeyboardKey.enter): OpenIntent(),
              SingleActivator(LogicalKeyboardKey.escape): CloseIntent(),
            },
            child: Actions(
              actions: <Type, Action<Intent>>{
                SearchIntent: CallbackAction<SearchIntent>(
                  onInvoke: (intent) => parent.focusSearch(),
                ),
                OpenIntent: CallbackAction<OpenIntent>(
                  onInvoke: (intent) => onSongOpen(),
                ),
              },
              child: ModuleFocus(
                module: AppModule.songlib,
                onKeyEvent: (node, event) {
                  logger('Key pressed: ${event.logicalKey.keyLabel}');
                  return KeyEventResult.ignored;
                },
                child: bigScreenView,
              ),
            ),
          );
        },
      ),
    );
  }
}
