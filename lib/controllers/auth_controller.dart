import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_storage/get_storage.dart';

class AuthController extends GetxController {
  final _auth = FirebaseAuth.instance;
  final _box = GetStorage();

  var isLoggedIn = false.obs;
  var userEmail = ''.obs;

  @override
  void onInit() {
    super.onInit();
    final uid = _box.read('uid');
    if (uid != null) {
      isLoggedIn.value = true;
      userEmail.value = _box.read('email') ?? '';
    }
  }

  Future<void> signup(String email, String password) async {
    try {
      await _auth.createUserWithEmailAndPassword(email: email, password: password);
      // save temporary data and navigate to OTP (if you want phone OTP)
      _box.write('temp_email', email);
      Get.toNamed('/otp');
    } on FirebaseAuthException catch (e) {
      Get.snackbar('Error', e.message ?? e.code);
    } catch (e) {
      Get.snackbar('Error', e.toString());
    }
  }

  Future<void> verifyOTP(String code) async {
    // Placeholder: if you're using phone auth, implement verification here
    // For email signup flow we can just return to login screen
    Get.offAllNamed('/login');
  }

  Future<void> login(String email, String password) async {
    try {
      final cred = await _auth.signInWithEmailAndPassword(email: email, password: password);
      final user = cred.user;
      if (user != null) {
        isLoggedIn.value = true;
        userEmail.value = user.email ?? '';
        // persist minimal info
        _box.write('uid', user.uid);
        _box.write('email', user.email ?? '');
        Get.offAllNamed('/dashboard');
      }
    } on FirebaseAuthException catch (e) {
      Get.snackbar('Error', e.message ?? e.code);
    } catch (e) {
      Get.snackbar('Error', e.toString());
    }
  }

  Future<void> logout() async {
    await _auth.signOut();
    _box.remove('uid');
    _box.remove('email');
    isLoggedIn.value = false;
    userEmail.value = '';
    Get.offAllNamed('/login');
  }
}
