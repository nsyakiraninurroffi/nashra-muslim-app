import 'package:flutter/material.dart';
import '../repository/user_repository.dart';

class UserViewModel extends ChangeNotifier {
  final UserRepository _repo;

  UserViewModel(this._repo) {
    _listenToBookmarks();
  }

  List<String> _bookmarkedAyats = [];
  List<String> get bookmarkedAyats => _bookmarkedAyats;

  List<String> _favoriteDoas = [];
  List<String> get favoriteDoas => _favoriteDoas;

  void _listenToBookmarks() {
    _repo.getBookmarkedAyats().listen((ayats) {
      _bookmarkedAyats = ayats;
      notifyListeners();
    });

    _repo.getFavoriteDoaIds().listen((doas) {
      _favoriteDoas = doas;
      notifyListeners();
    });
  }

  bool isAyatBookmarked(int surah, int ayat) {
    return _bookmarkedAyats.contains('${surah}_$ayat');
  }

  Future<void> toggleAyatBookmark(int surah, int ayat) async {
    await _repo.toggleQuranBookmark(surah, ayat);
  }

  bool isDoaFavorite(String doaId) {
    return _favoriteDoas.contains(doaId);
  }

  Future<void> toggleDoaFavorite(String doaId, Map<String, dynamic> doaData) async {
    await _repo.toggleDoaFavorite(doaId, doaData);
  }
}
