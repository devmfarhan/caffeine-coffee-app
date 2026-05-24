import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user_model.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Fixed: Changed toMap() to toJson() (or keep consistent)
  Future<void> saveUser(UserModel user) async {
    await _db.collection('users').doc(user.uid).set(user.toJson());
  }

  // Fixed: Changed fromMap to fromJson for consistency
  Future<UserModel?> getUser(String uid) async {
    try {
      final doc = await _db.collection('users').doc(uid).get();
      if (doc.exists) {
        return UserModel.fromJson(doc.data()!);
      }
      return null;
    } catch (e) {
      print('Error getting user: $e');
      return null;
    }
  }

  // Fixed: Added error handling and better structure
  Future<void> addToFavorites(String uid, String coffeeId) async {
    try {
      await _db
          .collection('users')
          .doc(uid)
          .collection('favorites')
          .doc(coffeeId)
          .set({
        'coffeeId': coffeeId,
        'addedAt': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      print('Error adding to favorites: $e');
      rethrow;
    }
  }

  // Fixed: Added error handling
  Future<void> removeFromFavorites(String uid, String coffeeId) async {
    try {
      await _db
          .collection('users')
          .doc(uid)
          .collection('favorites')
          .doc(coffeeId)
          .delete();
    } catch (e) {
      print('Error removing from favorites: $e');
      rethrow;
    }
  }

  // Fixed: Added better error handling and null safety
  Stream<List<String>> getFavoriteIds(String uid) {
    try {
      return _db
          .collection('users')
          .doc(uid)
          .collection('favorites')
          .snapshots()
          .map((snap) => snap.docs.map((doc) => doc.id).toList());
    } catch (e) {
      print('Error getting favorite IDs: $e');
      return Stream.value([]);
    }
  }

  // Added: New method to check if item is favorite
  Future<bool> isFavorite(String uid, String coffeeId) async {
    try {
      final doc = await _db
          .collection('users')
          .doc(uid)
          .collection('favorites')
          .doc(coffeeId)
          .get();
      return doc.exists;
    } catch (e) {
      print('Error checking favorite: $e');
      return false;
    }
  }

  // Added: New method to update user profile
  Future<void> updateUserProfile(String uid, Map<String, dynamic> data) async {
    try {
      await _db.collection('users').doc(uid).update(data);
    } catch (e) {
      print('Error updating user: $e');
      rethrow;
    }
  }

  // Added: New method to delete user account
  Future<void> deleteUserAccount(String uid) async {
    try {
      // Delete user document
      await _db.collection('users').doc(uid).delete();

      // Delete favorites subcollection
      final favorites = await _db
          .collection('users')
          .doc(uid)
          .collection('favorites')
          .get();

      for (var doc in favorites.docs) {
        await doc.reference.delete();
      }
    } catch (e) {
      print('Error deleting user: $e');
      rethrow;
    }
  }
}