import 'package:coding_tip/app_importer.dart';
import 'package:coding_tip/data/models/profile.dart';
import 'package:coding_tip/data/service/profile_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:flutter/material.dart';

class AuthController extends GetxController {
  static AuthController get instance => Get.find<AuthController>();

  final FirebaseAuth _auth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn();
  final ProfileService _profileService = Get.put(ProfileService());

  // Observable states
  var isLoggedIn = false.obs;
  var isLoading = false.obs;
  var isInitializing = true.obs;
  final Rx<ProfileModel?> currentUser = Rx<ProfileModel?>(null);
  final Rx<User?> firebaseUser = Rx<User?>(null);

  @override
  void onInit() {
    super.onInit();
    _initializeService();
  }

  /// Initialize services and check auth state
  Future<void> _initializeService() async {
    try {
      // Listen to Firebase Auth state changes
      _auth.authStateChanges().listen(_onAuthStateChanged);
      print("Checking status");

      // Check if user is already authenticated
      await _checkAuthenticationState();
    } catch (e) {
      debugPrint('Error initializing AuthController: $e');
    } finally {
      isInitializing.value = false;
    }
  }

  /// Handle Firebase Auth state changes
  Future<void> _onAuthStateChanged(User? user) async {
    firebaseUser.value = user;

    if (user != null) {
      await _loadUserProfile(user.uid);
    } else {
      _clearUserData();
    }
  }

  /// Load user profile data
  Future<void> _loadUserProfile(String uid) async {
    try {
      final profile = await _profileService.getProfile(uid);
      if (profile != null) {
        currentUser.value = profile;
        _profileService.setCurrentProfile(profile);
        isLoggedIn.value = true;
      } else {
        await signOut(showMessage: false);
      }
    } catch (e) {
      debugPrint('Error loading user profile: $e');
      await signOut(showMessage: false);
    }
  }

  /// Clear user data on sign out
  void _clearUserData() {
    currentUser.value = null;
    isLoggedIn.value = false;
    _profileService.setCurrentProfile(null);
  }

  /// Check initial authentication state
  Future<void> _checkAuthenticationState() async {
    final user = _auth.currentUser;
    if (user != null) {
      await _loadUserProfile(user.uid);
    }
  }

  // ================== AUTHENTICATION CHECKS ==================

  bool get isAuthenticated => _auth.currentUser != null;
  bool get isAnonymous => _auth.currentUser?.isAnonymous ?? false;
  bool get isEmailVerified => _auth.currentUser?.emailVerified ?? false;

  User? get getCurrentFirebaseUser => _auth.currentUser;
  String? get getCurrentUserId => _auth.currentUser?.uid;
  String? get getCurrentUserEmail => _auth.currentUser?.email;

  // ================== HELPERS ==================

  Future<void> _performWithLoading(Future<void> Function() action) async {
    try {
      isLoading.value = true;
      await action();
    } finally {
      isLoading.value = false;
    }
  }

  Future<String> _generateUniqueUserName(String email) async {
    final emailPrefix = email.split('@')[0];
    String baseUserName = "$emailPrefix@codeTip";
    String userName = baseUserName;

    int count = 1;
    bool exists = await _profileService.checkUserNameExists(userName);

    while (exists) {
      userName = "$emailPrefix$count@codeTip";
      exists = await _profileService.checkUserNameExists(userName);
      count++;
    }
    return userName;
  }

  Future<bool> _userExistsInDatabase(String uid) async {
    try {
      final profile = await _profileService.getProfile(uid);
      return profile != null;
    } catch (_) {
      return false;
    }
  }

  // ================== SIGN UP ==================

  Future<void> signUp({
    required String email,
    required String password,
    required String name,
    String? avatarUrl,
  }) async {
    await _performWithLoading(() async {
      UserCredential userCred = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      final userName = await _generateUniqueUserName(email);

      final user = ProfileModel(
        id: userCred.user!.uid,
        email: email,
        name: name,
        userName: userName,
        profilePic: avatarUrl,
        isPublic: true,
        showOnlineStatus: true,
        allowNotification: true,
        allowAnyoneMessage: true,
        skills: [],
      );

      await _profileService.createOrUpdateProfile(user);
      await sendEmailVerification();

      currentUser.value = user;
      _profileService.setCurrentProfile(user);
      isLoggedIn.value = true;

      Get.offAllNamed(AppRoutes.home);
      SnackBarHelper.showMessage("Success", "Account created successfully!");
    });
  }

  // ================== SIGN IN ==================

  Future<void> signIn({required String email, required String password}) async {
    await _performWithLoading(() async {
      UserCredential userCred = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      final profile = await _profileService.getProfile(userCred.user!.uid);

      if (profile == null) throw Exception("User profile not found");

      currentUser.value = profile;
      _profileService.setCurrentProfile(profile);
      isLoggedIn.value = true;

      Get.offAllNamed(AppRoutes.home);
      SnackBarHelper.showMessage("Success", "Welcome back, ${profile.name}!");
    });
  }

  Future<void> login({required String email, required String password}) async {
    await signIn(email: email, password: password);
  }

  // ================== GOOGLE SIGN IN ==================

  Future<void> signInWithGoogle() async {
    await _performWithLoading(() async {
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      if (googleUser == null) return;

      final GoogleSignInAuthentication googleAuth =
      await googleUser.authentication;

      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      UserCredential userCred = await _auth.signInWithCredential(credential);
      await _handleGoogleSignInResult(userCred, googleUser);
    });
  }

  Future<void> _handleGoogleSignInResult(
      UserCredential userCred,
      GoogleSignInAccount googleUser,
      ) async {
    final uid = userCred.user!.uid;
    bool userExists = await _userExistsInDatabase(uid);
    ProfileModel user;

    if (userExists) {
      user = (await _profileService.getProfile(uid))!;
    } else {
      final userName = await _generateUniqueUserName(
        userCred.user?.email ?? '',
      );

      user = ProfileModel(
        id: uid,
        email: userCred.user?.email ?? '',
        name: userCred.user?.displayName ?? googleUser.displayName ?? '',
        userName: userName,
        profilePic: userCred.user?.photoURL ?? googleUser.photoUrl,
        isPublic: true,
        showOnlineStatus: true,
        allowNotification: true,
        allowAnyoneMessage: true,
        skills: [],
      );

      await _profileService.createOrUpdateProfile(user);
    }

    currentUser.value = user;
    _profileService.setCurrentProfile(user);
    isLoggedIn.value = true;

    Get.offAllNamed(AppRoutes.home);
    SnackBarHelper.showMessage(
      "Success",
      userExists ? "Welcome back!" : "Account created successfully!",
    );
  }

  Future<void> loginWithGoogle() async => await signInWithGoogle();

  // ================== SIGN OUT ==================

  Future<void> signOut({bool showMessage = true}) async {
    await _performWithLoading(() async {
      await _auth.signOut();
      await _googleSignIn.signOut();

      debugPrint("User signed out: ${currentUser.value?.email}");

      _clearUserData();
      _profileService.clearCache();

      Get.offAllNamed(AppRoutes.start);
      if (showMessage) SnackBarHelper.showMessage("Success", "Signed out successfully");
    });
  }

  Future<void> logout() async => await signOut();

  // ================== ACCOUNT MANAGEMENT ==================

  Future<void> deleteAccount() async {
    await _performWithLoading(() async {
      final user = _auth.currentUser;
      if (user == null) throw Exception("No user found");

      bool? confirmed = await Get.dialog<bool>(
        AlertDialog(
          title: const Text("Delete Account"),
          content: const Text(
            "Are you sure you want to delete your account? This action cannot be undone.",
          ),
          actions: [
            TextButton(
              onPressed: () => Get.back(result: false),
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () => Get.back(result: true),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              child: const Text("Delete"),
            ),
          ],
        ),
      );

      if (confirmed != true) return;

      await _profileService.deleteProfile(user.uid);
      await user.delete();
      await _googleSignIn.signOut();

      _clearUserData();
      _profileService.clearCache();

      Get.offAllNamed(AppRoutes.start);
      SnackBarHelper.showMessage(
        "Account Deleted",
        "Your account has been deleted successfully",
      );
    });
  }

  // ================== EMAIL VERIFICATION ==================

  Future<void> sendEmailVerification() async {
    try {
      final user = _auth.currentUser;
      if (user != null && !user.emailVerified) {
        await user.sendEmailVerification();
        SnackBarHelper.showMessage(
          "Verification Email Sent",
          "Please check your email and click the verification link.",
        );
      }
    } catch (e) {
      SnackBarHelper.showMessage(
        "Error",
        "Failed to send verification email: ${_getErrorMessage(e.toString())}",
      );
    }
  }

  Future<void> reloadUser() async {
    try {
      await _auth.currentUser?.reload();
      firebaseUser.value = _auth.currentUser;
    } catch (e) {
      debugPrint('Error reloading user: $e');
    }
  }

  // ================== PASSWORD RESET ==================

  Future<void> sendPasswordResetEmail(String email) async {
    await _performWithLoading(() async {
      await _auth.sendPasswordResetEmail(email: email);
      SnackBarHelper.showMessage(
        "Password Reset Email Sent",
        "Check your email for password reset instructions.",
      );
    });
  }

  // ================== ERROR HANDLING ==================

  String _getErrorMessage(String error) {
    if (error.contains('user-not-found')) {
      return 'No user found with this email address.';
    } else if (error.contains('wrong-password')) {
      return 'Incorrect password.';
    } else if (error.contains('email-already-in-use')) {
      return 'An account already exists with this email address.';
    } else if (error.contains('weak-password')) {
      return 'Password is too weak. Please use a stronger password.';
    } else if (error.contains('invalid-email')) {
      return 'Please enter a valid email address.';
    } else if (error.contains('too-many-requests')) {
      return 'Too many failed attempts. Please try again later.';
    } else if (error.contains('network-request-failed')) {
      return 'Network error. Please check your internet connection.';
    } else if (error.contains('requires-recent-login')) {
      return 'This operation requires recent authentication. Please sign in again.';
    }
    return 'An error occurred. Please try again.';
  }

  @override
  void onClose() {
    currentUser.value = null;
    firebaseUser.value = null;
    super.onClose();
  }
}
