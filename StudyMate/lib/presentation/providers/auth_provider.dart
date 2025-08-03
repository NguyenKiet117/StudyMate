import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../core/services/firebase_service.dart';
import '../../data/models/user_model.dart';

class AuthProvider extends ChangeNotifier {
  User? _currentUser;
  UserModel? _userProfile;
  bool _isLoading = false;
  String? _error;

  User? get currentUser => _currentUser;
  UserModel? get userProfile => _userProfile;
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get isAuthenticated => _currentUser != null;

  AuthProvider() {
    _initializeAuth();
  }

  void _initializeAuth() {
    FirebaseService.authStateChanges.listen((User? user) {
      _currentUser = user;
      if (user != null) {
        _loadUserProfile(user.uid);
      } else {
        _userProfile = null;
      }
      notifyListeners();
    });
  }

  Future<void> _loadUserProfile(String userId) async {
    try {
      _userProfile = await FirebaseService.getUserProfile(userId);
      notifyListeners();
    } catch (e) {
      _error = 'Failed to load user profile: $e';
      notifyListeners();
    }
  }

  Future<bool> signInWithEmailAndPassword(String email, String password) async {
    _setLoading(true);
    _clearError();

    try {
      final credential = await FirebaseService.signInWithEmailAndPassword(
        email,
        password,
      );
      
      if (credential != null) {
        _currentUser = credential.user;
        await _loadUserProfile(_currentUser!.uid);
        _setLoading(false);
        return true;
      } else {
        _setError('Sign in failed');
        _setLoading(false);
        return false;
      }
    } catch (e) {
      _setError('Sign in failed: $e');
      _setLoading(false);
      return false;
    }
  }

  Future<bool> createUserWithEmailAndPassword(
    String email, 
    String password, 
    String displayName
  ) async {
    _setLoading(true);
    _clearError();

    try {
      final credential = await FirebaseService.createUserWithEmailAndPassword(
        email,
        password,
      );
      
      if (credential != null) {
        _currentUser = credential.user;
        
        // Create user profile
        final userProfile = UserModel(
          id: _currentUser!.uid,
          email: email,
          displayName: displayName,
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        );
        
        await FirebaseService.createUserProfile(userProfile);
        _userProfile = userProfile;
        
        _setLoading(false);
        return true;
      } else {
        _setError('User creation failed');
        _setLoading(false);
        return false;
      }
    } catch (e) {
      _setError('User creation failed: $e');
      _setLoading(false);
      return false;
    }
  }

  Future<bool> signInWithGoogle() async {
    _setLoading(true);
    _clearError();

    try {
      final credential = await FirebaseService.signInWithGoogle();
      
      if (credential != null) {
        _currentUser = credential.user;
        
        // Check if user profile exists, if not create one
        _userProfile = await FirebaseService.getUserProfile(_currentUser!.uid);
        
        if (_userProfile == null) {
          final userProfile = UserModel(
            id: _currentUser!.uid,
            email: _currentUser!.email ?? '',
            displayName: _currentUser!.displayName,
            photoUrl: _currentUser!.photoURL,
            createdAt: DateTime.now(),
            updatedAt: DateTime.now(),
          );
          
          await FirebaseService.createUserProfile(userProfile);
          _userProfile = userProfile;
        }
        
        _setLoading(false);
        return true;
      } else {
        _setError('Google sign in cancelled');
        _setLoading(false);
        return false;
      }
    } catch (e) {
      _setError('Google sign in failed: $e');
      _setLoading(false);
      return false;
    }
  }

  Future<bool> signInWithApple() async {
    _setLoading(true);
    _clearError();

    try {
      final credential = await FirebaseService.signInWithApple();
      
      if (credential != null) {
        _currentUser = credential.user;
        
        // Check if user profile exists, if not create one
        _userProfile = await FirebaseService.getUserProfile(_currentUser!.uid);
        
        if (_userProfile == null) {
          final userProfile = UserModel(
            id: _currentUser!.uid,
            email: _currentUser!.email ?? '',
            displayName: _currentUser!.displayName,
            photoUrl: _currentUser!.photoURL,
            createdAt: DateTime.now(),
            updatedAt: DateTime.now(),
          );
          
          await FirebaseService.createUserProfile(userProfile);
          _userProfile = userProfile;
        }
        
        _setLoading(false);
        return true;
      } else {
        _setError('Apple sign in cancelled');
        _setLoading(false);
        return false;
      }
    } catch (e) {
      _setError('Apple sign in failed: $e');
      _setLoading(false);
      return false;
    }
  }

  Future<void> signOut() async {
    _setLoading(true);
    _clearError();

    try {
      await FirebaseService.signOut();
      _currentUser = null;
      _userProfile = null;
      _setLoading(false);
    } catch (e) {
      _setError('Sign out failed: $e');
      _setLoading(false);
    }
  }

  Future<void> updateUserProfile(UserModel updatedProfile) async {
    _setLoading(true);
    _clearError();

    try {
      await FirebaseService.updateUserProfile(updatedProfile);
      _userProfile = updatedProfile;
      _setLoading(false);
    } catch (e) {
      _setError('Profile update failed: $e');
      _setLoading(false);
    }
  }

  Future<void> deleteAccount() async {
    _setLoading(true);
    _clearError();

    try {
      await _currentUser?.delete();
      _currentUser = null;
      _userProfile = null;
      _setLoading(false);
    } catch (e) {
      _setError('Account deletion failed: $e');
      _setLoading(false);
    }
  }

  Future<void> resetPassword(String email) async {
    _setLoading(true);
    _clearError();

    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(email: email);
      _setLoading(false);
    } catch (e) {
      _setError('Password reset failed: $e');
      _setLoading(false);
    }
  }

  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void _setError(String error) {
    _error = error;
    notifyListeners();
  }

  void _clearError() {
    _error = null;
    notifyListeners();
  }

  void clearError() {
    _clearError();
  }
} 