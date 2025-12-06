import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/anime.dart';


class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  CollectionReference _usersCollection() {
    return _firestore.collection('users');
  }

  Stream<List<Anime>> getFavoriteStream(String userId) {
    return _usersCollection()
        .doc(userId)
        .collection('favorites')
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        return Anime.fromFavoritesJson(doc.data());
      }).toList();
    });
  }

  Future<void> addFavorite(String usedId, Anime anime) async {
    await _usersCollection()
        .doc(usedId)
        .collection('favorites')
        .doc(anime.malId.toString())
        .set(anime.toJson());
  }

  Future<void> removeFavorite(String usedId, int animeId) async {
    await _usersCollection()
        .doc(usedId)
        .collection('favorites')
        .doc(animeId.toString())
        .delete();
  }
}