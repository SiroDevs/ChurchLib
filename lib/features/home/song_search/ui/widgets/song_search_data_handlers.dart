part of '../song_search_screen.dart';

extension SongSearchDataHandlers on SongSearchScreenState {
  SongSearchState get _songState => _bloc.state;

  List<SongBook> get books => _songState.books;

  List<SongExt> get songs => _songState.allSongs;

  List<SongExt> get filtered {
    final selectedSongs = _songState.selectedSongs;
    if (searchQuery.isEmpty) return selectedSongs;
    return filterSongsByQuery(searchQuery.toLowerCase(), selectedSongs);
  }

  // True while the "All" tab is active
  bool get showingAllSongbooks =>
      _songState.selectedBook?.isAllSongbooks ?? false;

  // Index of the active tab, where tab 0 is "All"
  int get selectedBook {
    final selected = _songState.selectedBook;
    if (selected == null || selected.isAllSongbooks) return 0;
    final index = books.indexWhere((book) => book.bookId == selected.bookId);
    return index < 0 ? 0 : index + 1;
  }

  SongExt _emptySong() => SongExt(0, 0, 0, 0, '', '', '', 0, 0, false, '');

  // ignore: invalid_use_of_protected_member
  void onSearch(String query) => setState(() => searchQuery = query);

  void _onSearchStateLoaded(SongSearchState state) {
    final bookSongs = state.selectedSongs;
    selectedSong = state.books.isEmpty || bookSongs.isEmpty
        ? _emptySong()
        : bookSongs.first;
  }

  Widget _emptyLibrary(BuildContext context, AppLocalizations l10n) => Scaffold(
    body: EmptyState(
      title: l10n.noSongbooksAvailable,
      titleRetry: l10n.selectSongsAfresh,
      showRetry: true,
      onRetry: () => context.read<SongSearchBloc>().add(const ResetData()),
    ),
  );
}
