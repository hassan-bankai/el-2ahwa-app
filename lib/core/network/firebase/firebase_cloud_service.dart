import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:injectable/injectable.dart';
import 'package:qahwa/core/model/user/user_entity.dart';

@injectable
class FirestoreService {
  final FirebaseFirestore _firestore;
  FirestoreService(this._firestore);

  /// Create a new user document
  Future<void> createUser({required UserEntity user}) async {
    // ignore: avoid_print
    print('🔥 Firestore createUser called');
    await _firestore.collection('users').doc(user.uid).set({
      'uid': user.uid,
      'name': user.displayName,
      'email': user.email,
      'image': user.photoUrl,
      'createdAt': FieldValue.serverTimestamp(),
      'status': user.status,
      'level': user.level,
      'gamesPlayed': user.gamesPlayed,
      'gamesWon': user.gamesWon,
      'lastSeen': user.lastSeen,
    });
  }

  /// Get user data
  Future<Map<String, dynamic>?> getUser(String uid) async {
    final doc = await _firestore.collection('users').doc(uid).get();

    if (!doc.exists) {
      return null;
    }

    return doc.data();
  }

  /// Update user data
  Future<void> updateUser({
    required String uid,
    String? name,
    String? phone,
    String? image,
  }) async {
    final data = <String, dynamic>{};

    if (name != null) data['name'] = name;
    if (phone != null) data['phone'] = phone;
    if (image != null) data['image'] = image;

    await _firestore.collection('users').doc(uid).update(data);
  }

  /// Delete user document
  Future<void> deleteUser(String uid) async {
    await _firestore.collection('users').doc(uid).delete();
  }

  /// Check if user exists
  Future<bool> userExists(String uid) async {
    final doc = await _firestore.collection('users').doc(uid).get();

    return doc.exists;
  }
}
