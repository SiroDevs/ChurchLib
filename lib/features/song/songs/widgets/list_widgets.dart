part of '../songs_screen.dart';

class BooksList extends StatelessWidget {
  final List<SongBook> books;
  final int selectedBook;
  const BooksList({super.key, required this.books, this.selectedBook = 0});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final tabs = [allSongbooksEntry(), ...books];
    return SizedBox(
      height: 40,
      child: ListView.separated(
        shrinkWrap: true,
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.all(5),
        itemCount: tabs.length,
        separatorBuilder: (context, index) => const SizedBox(width: 5),
        itemBuilder: (context, index) {
          final SongBook book = tabs[index];
          return SearchBookItem(
            text: book.isAllSongbooks ? l10n.allSongbooks : book.title!,
            isSelected: selectedBook == index,
            onPressed: () {
              context.read<SongSearchBloc>().add(FilterData(book));
            },
          );
        },
      ),
    );
  }
}

class SongsList extends StatelessWidget {
  final List<SongExt> songs;
  final SongExt selectedSong;
  final bool isBigScreen;
  final bool showSongbook;
  final void Function(SongExt, bool) onTap;

  const SongsList({
    super.key,
    required this.songs,
    required this.selectedSong,
    required this.onTap,
    this.isBigScreen = false,
    this.showSongbook = false,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: songs.length,
      physics: const ClampingScrollPhysics(),
      shrinkWrap: true,
      separatorBuilder: (_, _) => const SizedBox(height: Sizes.xs),
      padding: const EdgeInsets.only(left: Sizes.xs, right: Sizes.sm),
      itemBuilder: (context, index) {
        final song = songs[index];
        return SearchSongItem(
          song: song,
          height: 50,
          isSearching: showSongbook,
          isSelected: isBigScreen ? song == selectedSong : false,
          onTap: () => onTap(song, !isBigScreen),
          onDoubleTap: () {
            if (isBigScreen) {
              onTap(song, true);
            }
          },
        );
      },
    );
  }
}
