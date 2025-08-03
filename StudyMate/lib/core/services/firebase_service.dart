import 'dart:io';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';

import '../constants/app_constants.dart';
import '../../data/models/user_model.dart';
import '../../data/models/schedule_model.dart';
import '../../data/models/task_model.dart';
import '../../data/models/resource_model.dart';

class FirebaseService {
  static final FirebaseAuth _auth = FirebaseAuth.instance;
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  static final FirebaseStorage _storage = FirebaseStorage.instance;
  static final GoogleSignIn _googleSignIn = GoogleSignIn();

  // Authentication Methods
  static Future<UserCredential?> signInWithEmailAndPassword(
    String email, 
    String password
  ) async {
    try {
      return await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
    } catch (e) {
      throw Exception('Authentication failed: $e');
    }
  }

  static Future<UserCredential?> createUserWithEmailAndPassword(
    String email, 
    String password
  ) async {
    try {
      return await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
    } catch (e) {
      throw Exception('User creation failed: $e');
    }
  }

  static Future<UserCredential?> signInWithGoogle() async {
    try {
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      if (googleUser == null) return null;

      final GoogleSignInAuthentication googleAuth = 
          await googleUser.authentication;
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      return await _auth.signInWithCredential(credential);
    } catch (e) {
      throw Exception('Google sign-in failed: $e');
    }
  }

  static Future<UserCredential?> signInWithApple() async {
    try {
      final appleCredential = await SignInWithApple.getAppleIDCredential(
        scopes: [
          AppleIDAuthorizationScopes.email,
          AppleIDAuthorizationScopes.fullName,
        ],
      );

      final oauthCredential = OAuthProvider('apple.com').credential(
        idToken: appleCredential.identityToken,
        accessToken: appleCredential.authorizationCode,
      );

      return await _auth.signInWithCredential(oauthCredential);
    } catch (e) {
      throw Exception('Apple sign-in failed: $e');
    }
  }

  static Future<void> signOut() async {
    try {
      await _googleSignIn.signOut();
      await _auth.signOut();
    } catch (e) {
      throw Exception('Sign out failed: $e');
    }
  }

  static User? getCurrentUser() {
    return _auth.currentUser;
  }

  static Stream<User?> get authStateChanges => _auth.authStateChanges();

  // User Management
  static Future<void> createUserProfile(UserModel user) async {
    try {
      await _firestore
          .collection(AppConstants.usersCollection)
          .doc(user.id)
          .set(user.toMap());
    } catch (e) {
      throw Exception('Failed to create user profile: $e');
    }
  }

  static Future<UserModel?> getUserProfile(String userId) async {
    try {
      final doc = await _firestore
          .collection(AppConstants.usersCollection)
          .doc(userId)
          .get();
      
      if (doc.exists) {
        return UserModel.fromMap(doc.data()!);
      }
      return null;
    } catch (e) {
      throw Exception('Failed to get user profile: $e');
    }
  }

  static Future<void> updateUserProfile(UserModel user) async {
    try {
      await _firestore
          .collection(AppConstants.usersCollection)
          .doc(user.id)
          .update(user.toMap());
    } catch (e) {
      throw Exception('Failed to update user profile: $e');
    }
  }

  // Schedule Management
  static Future<void> createSchedule(ScheduleModel schedule) async {
    try {
      await _firestore
          .collection(AppConstants.schedulesCollection)
          .add(schedule.toMap());
    } catch (e) {
      throw Exception('Failed to create schedule: $e');
    }
  }

  static Future<List<ScheduleModel>> getUserSchedules(String userId) async {
    try {
      final querySnapshot = await _firestore
          .collection(AppConstants.schedulesCollection)
          .where('userId', isEqualTo: userId)
          .orderBy('startTime')
          .get();

      return querySnapshot.docs
          .map((doc) => ScheduleModel.fromMap(doc.data(), doc.id))
          .toList();
    } catch (e) {
      throw Exception('Failed to get user schedules: $e');
    }
  }

  static Future<void> updateSchedule(ScheduleModel schedule) async {
    try {
      await _firestore
          .collection(AppConstants.schedulesCollection)
          .doc(schedule.id)
          .update(schedule.toMap());
    } catch (e) {
      throw Exception('Failed to update schedule: $e');
    }
  }

  static Future<void> deleteSchedule(String scheduleId) async {
    try {
      await _firestore
          .collection(AppConstants.schedulesCollection)
          .doc(scheduleId)
          .delete();
    } catch (e) {
      throw Exception('Failed to delete schedule: $e');
    }
  }

  // Task Management
  static Future<void> createTask(TaskModel task) async {
    try {
      await _firestore
          .collection(AppConstants.tasksCollection)
          .add(task.toMap());
    } catch (e) {
      throw Exception('Failed to create task: $e');
    }
  }

  static Future<List<TaskModel>> getUserTasks(String userId) async {
    try {
      final querySnapshot = await _firestore
          .collection(AppConstants.tasksCollection)
          .where('userId', isEqualTo: userId)
          .orderBy('dueDate')
          .get();

      return querySnapshot.docs
          .map((doc) => TaskModel.fromMap(doc.data(), doc.id))
          .toList();
    } catch (e) {
      throw Exception('Failed to get user tasks: $e');
    }
  }

  static Future<void> updateTask(TaskModel task) async {
    try {
      await _firestore
          .collection(AppConstants.tasksCollection)
          .doc(task.id)
          .update(task.toMap());
    } catch (e) {
      throw Exception('Failed to update task: $e');
    }
  }

  static Future<void> deleteTask(String taskId) async {
    try {
      await _firestore
          .collection(AppConstants.tasksCollection)
          .doc(taskId)
          .delete();
    } catch (e) {
      throw Exception('Failed to delete task: $e');
    }
  }

  // Resource Management
  static Future<void> createResource(ResourceModel resource) async {
    try {
      await _firestore
          .collection(AppConstants.resourcesCollection)
          .add(resource.toMap());
    } catch (e) {
      throw Exception('Failed to create resource: $e');
    }
  }

  static Future<List<ResourceModel>> getUserResources(String userId) async {
    try {
      final querySnapshot = await _firestore
          .collection(AppConstants.resourcesCollection)
          .where('userId', isEqualTo: userId)
          .orderBy('createdAt', descending: true)
          .get();

      return querySnapshot.docs
          .map((doc) => ResourceModel.fromMap(doc.data(), doc.id))
          .toList();
    } catch (e) {
      throw Exception('Failed to get user resources: $e');
    }
  }

  static Future<void> updateResource(ResourceModel resource) async {
    try {
      await _firestore
          .collection(AppConstants.resourcesCollection)
          .doc(resource.id)
          .update(resource.toMap());
    } catch (e) {
      throw Exception('Failed to update resource: $e');
    }
  }

  static Future<void> deleteResource(String resourceId) async {
    try {
      await _firestore
          .collection(AppConstants.resourcesCollection)
          .doc(resourceId)
          .delete();
    } catch (e) {
      throw Exception('Failed to delete resource: $e');
    }
  }

  // File Storage
  static Future<String> uploadFile(
    String filePath, 
    String fileName, 
    String folder
  ) async {
    try {
      final ref = _storage.ref().child('$folder/$fileName');
      final uploadTask = ref.putFile(File(filePath));
      final snapshot = await uploadTask;
      return await snapshot.ref.getDownloadURL();
    } catch (e) {
      throw Exception('Failed to upload file: $e');
    }
  }

  static Future<void> deleteFile(String fileUrl) async {
    try {
      final ref = _storage.refFromURL(fileUrl);
      await ref.delete();
    } catch (e) {
      throw Exception('Failed to delete file: $e');
    }
  }

  // Real-time Listeners
  static Stream<List<ScheduleModel>> getUserSchedulesStream(String userId) {
    return _firestore
        .collection(AppConstants.schedulesCollection)
        .where('userId', isEqualTo: userId)
        .orderBy('startTime')
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => ScheduleModel.fromMap(doc.data(), doc.id))
            .toList());
  }

  static Stream<List<TaskModel>> getUserTasksStream(String userId) {
    return _firestore
        .collection(AppConstants.tasksCollection)
        .where('userId', isEqualTo: userId)
        .orderBy('dueDate')
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => TaskModel.fromMap(doc.data(), doc.id))
            .toList());
  }

  static Stream<List<ResourceModel>> getUserResourcesStream(String userId) {
    return _firestore
        .collection(AppConstants.resourcesCollection)
        .where('userId', isEqualTo: userId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => ResourceModel.fromMap(doc.data(), doc.id))
            .toList());
  }
} 