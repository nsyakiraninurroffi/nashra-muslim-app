import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class UserRepository {
  final FirebaseFirestore _firestore;
  final FirebaseAuth _auth;

  UserRepository({FirebaseFirestore? firestore, FirebaseAuth? auth})
      : _firestore = firestore ?? FirebaseFirestore.instance,
        _auth = auth ?? FirebaseAuth.instance;

  String? get _userId => _auth.currentUser?.uid;

  // -- BOOKMARK QURAN --
  Future<void> toggleQuranBookmark(int surahNumber, int ayatNumber) async {
    if (_userId == null) return;
    
    final ref = _firestore.collection('users').doc(_userId).collection('bookmarks_quran').doc('${surahNumber}_$ayatNumber');
    final doc = await ref.get();
    
    if (doc.exists) {
      await ref.delete();
    } else {
      await ref.set({
        'surah': surahNumber,
        'ayat': ayatNumber,
        'timestamp': FieldValue.serverTimestamp(),
      });
    }
  }

  Stream<List<String>> getBookmarkedAyats() {
    if (_userId == null) return const Stream.empty();
    
    return _firestore
        .collection('users')
        .doc(_userId)
        .collection('bookmarks_quran')
        .snapshots()
        .map((snapshot) => snapshot.docs.map((doc) => doc.id).toList());
  }

  // -- FAVORITE DOA --
  Future<void> toggleDoaFavorite(String doaId, Map<String, dynamic> doaData) async {
    if (_userId == null) return;
    
    final ref = _firestore.collection('users').doc(_userId).collection('favorite_doas').doc(doaId);
    final doc = await ref.get();
    
    if (doc.exists) {
      await ref.delete();
    } else {
      await ref.set({
        ...doaData,
        'timestamp': FieldValue.serverTimestamp(),
      });
    }
  }

  Stream<List<String>> getFavoriteDoaIds() {
    if (_userId == null) return const Stream.empty();
    
    return _firestore
        .collection('users')
        .doc(_userId)
        .collection('favorite_doas')
        .snapshots()
        .map((snapshot) => snapshot.docs.map((doc) => doc.id).toList());
  }
}
