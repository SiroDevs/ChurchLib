// Project imports:
import '../../../common/constants/song_constants.dart';
import 'songbook.dart';

// Placeholder songbook that stands for every songbook
SongBook allSongbooksEntry() => SongBook(bookId: SongConstants.allBooksId);

extension SongBookAll on SongBook {
  // True when this entry stands for every songbook
  bool get isAllSongbooks => bookId == SongConstants.allBooksId;
}
