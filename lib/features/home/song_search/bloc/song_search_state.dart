part of 'song_search_bloc.dart';

enum SongSearchStatus { initial, loading, loaded, failure, reset, noInternet }

const _unsetSongSearchValue = Object();

class SongSearchState extends Equatable {
  const SongSearchState({
    this.status = SongSearchStatus.initial,
    this.books = const [],
    this.allSongs = const [],
    this.selectedBook,
    this.feedback,
  });

  final SongSearchStatus status;
  final List<SongBook> books;
  final List<SongExt> allSongs;
  final SongBook? selectedBook;
  final String? feedback;

  // Loaded songs that belong to the selected songbook
  List<SongExt> get selectedSongs {
    final book = selectedBook;
    if (book == null) return const [];
    if (book.isAllSongbooks) return allSongs;
    return allSongs.where((song) => song.book == book.bookId).toList();
  }

  // Loaded songs that are liked
  List<SongExt> get likes => allSongs.where((song) => song.liked).toList();

  SongSearchState copyWith({
    SongSearchStatus? status,
    List<SongBook>? books,
    List<SongExt>? allSongs,
    Object? selectedBook = _unsetSongSearchValue,
    Object? feedback = _unsetSongSearchValue,
  }) {
    return SongSearchState(
      status: status ?? this.status,
      books: books ?? this.books,
      allSongs: allSongs ?? this.allSongs,
      selectedBook: identical(selectedBook, _unsetSongSearchValue)
          ? this.selectedBook
          : selectedBook as SongBook?,
      feedback: identical(feedback, _unsetSongSearchValue)
          ? this.feedback
          : feedback as String?,
    );
  }

  @override
  List<Object?> get props => [status, books, allSongs, selectedBook, feedback];
}
