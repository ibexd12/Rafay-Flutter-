import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:flutter_application_1/core/utils/device_info.dart';
import 'package:flutter_application_1/core/utils/network_info.dart';
import '../models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel> signUpWithEmail(String name, String email, String password);
  Future<UserModel> signInWithEmail(String email, String password);
  Future<UserModel> signInWithGoogle();
  Future<void> signOut();
  Stream<UserModel?> getCurrentUser();
  Future<List<UserModel>> getAllPublicProfiles();
  Future<Map<String, dynamic>> getPrivateInfo(String userId);
}

/// Helper function to create GoogleSignIn for Android
GoogleSignIn _createGoogleSignIn() {
  // For Android, GoogleSignIn() will automatically use the configuration from google-services.json
  return GoogleSignIn(
    scopes: [
      'email',
      'profile',
    ],
  );
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final FirebaseAuth firebaseAuth;
  final FirebaseFirestore firestore;
  final GoogleSignIn googleSignIn;

  AuthRemoteDataSourceImpl({
    required this.firebaseAuth,
    required this.firestore,
    GoogleSignIn? googleSignIn,
  }) : googleSignIn = googleSignIn ?? _createGoogleSignIn();

  /// ---------------- EMAIL / PASSWORD SIGN UP ----------------
  @override
  Future<UserModel> signUpWithEmail(String name, String email, String password) async {
    final result = await firebaseAuth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    final deviceName = await DeviceUtils.getDeviceName();
    final ip = await NetworkUtils.getPublicIP();

    // Save public info
    await firestore
        .collection('users')
        .doc(result.user!.uid)
        .collection('public')
        .doc('profile')
        .set({
      'name': name,
      'email': email,
      'role': 'user',
      'createdAt': DateTime.now(),
    });

    // Save private info
    await firestore
        .collection('users')
        .doc(result.user!.uid)
        .collection('private')
        .doc('deviceInfo')
        .set({
      'deviceName': deviceName,
      'ip': ip,
    });

    return UserModel(
      uid: result.user!.uid,
      email: email,
      name: name,
      deviceName: deviceName,
      ip: ip,
    );
  }

  /// ---------------- EMAIL / PASSWORD SIGN IN ----------------
  @override
  Future<UserModel> signInWithEmail(String email, String password) async {
    final result = await firebaseAuth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    return UserModel(uid: result.user!.uid, email: email);
  }

  /// ---------------- GOOGLE SIGN IN ----------------
  @override
  Future<UserModel> signInWithGoogle() async {
    try {
      debugPrint('Starting Google Sign-In process...');
      
      final googleUser = await googleSignIn.signIn();
      if (googleUser == null) {
        debugPrint('Google Sign-In was cancelled by user');
        throw Exception("Google Sign-In was cancelled");
      }
      
      debugPrint('Google user obtained: ${googleUser.email}');
      
      final googleAuth = await googleUser.authentication;
      
      if (googleAuth.accessToken == null || googleAuth.idToken == null) {
        debugPrint('Failed to get Google authentication tokens');
        throw Exception("Failed to get Google authentication tokens");
      }
      
      debugPrint('Google authentication tokens obtained');
      
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );
      
      debugPrint('Firebase credential created, signing in...');
      
      final result = await firebaseAuth.signInWithCredential(credential);
      
      if (result.user == null) {
        debugPrint('Firebase sign-in failed: no user returned');
        throw Exception("Firebase sign-in failed");
      }

    final uid = result.user!.uid;
    final email = result.user!.email ?? '';
    final name = result.user!.displayName ?? '';

    // Debug print
    debugPrint('Google Sign-In user uid: $uid, email: $email');

    // Check if user exists in Firestore
    final userDoc = await firestore.collection('users').doc(uid).get();
    debugPrint('Firestore user exists? ${userDoc.exists}');

    if (!userDoc.exists) {
      final deviceName = await DeviceUtils.getDeviceName();
      final ip = await NetworkUtils.getPublicIP();

      await firestore
          .collection('users')
          .doc(uid)
          .collection('public')
          .doc('profile')
          .set({
        'name': name,
        'email': email,
        'role': 'user',
        'createdAt': DateTime.now(),
      });

      await firestore
          .collection('users')
          .doc(uid)
          .collection('private')
          .doc('deviceInfo')
          .set({
        'deviceName': deviceName,
        'ip': ip,
      });

      return UserModel(
        uid: uid,
        email: email,
        name: name,
        deviceName: deviceName,
        ip: ip,
      );
    }

      return UserModel(uid: uid, email: email, name: name);
    } catch (e) {
      debugPrint('Google Sign-In error: $e');
      // Clean up any partial sign-in state
      try {
        await googleSignIn.signOut();
        await firebaseAuth.signOut();
      } catch (cleanupError) {
        debugPrint('Error during cleanup: $cleanupError');
      }
      rethrow;
    }
  }

  /// ---------------- SIGN OUT ----------------
  @override
  Future<void> signOut() async {
    await firebaseAuth.signOut();
    await googleSignIn.signOut();
  }

  /// ---------------- CURRENT USER STREAM ----------------
  @override
  Stream<UserModel?> getCurrentUser() {
    return firebaseAuth.authStateChanges().map(
      (user) => user != null ? UserModel(uid: user.uid, email: user.email) : null,
    );
  }

  /// ---------------- GET ALL PUBLIC PROFILES ----------------
  @override
  Future<List<UserModel>> getAllPublicProfiles() async {
    final snapshot = await firestore.collectionGroup('public').get();
    return snapshot.docs.map((doc) {
      final data = doc.data();
      return UserModel(
        uid: doc.reference.parent.parent!.id,
        name: data['name'],
        email: data['email'],
      );
    }).toList();
  }

  /// ---------------- GET PRIVATE INFO ----------------
  @override
  Future<Map<String, dynamic>> getPrivateInfo(String userId) async {
    final doc = await firestore
        .collection('users')
        .doc(userId)
        .collection('private')
        .doc('deviceInfo')
        .get();
    return doc.exists ? doc.data() ?? {} : {};
  }
}
