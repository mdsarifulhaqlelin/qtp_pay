import 'package:get/get.dart';
import '../screens/language/language_screen.dart';
import '../screens/auth/signup_screen.dart';
import '../screens/auth/otp_screen.dart';
import '../screens/auth/login_screen.dart';
import '../screens/dashboard/dashboard_main.dart';
import '../views/splash/splash_screen.dart';

class AppRoutes {
  static const splash = '/';
  static const language = '/language';
  static const signup = '/signup';
  static const otp = '/otp';
  static const login = '/login';
  static const dashboard = '/dashboard';

  static final pages = [
    GetPage(name: splash, page: () => const SplashScreen()),
    GetPage(name: language, page: () => const LanguageScreen()),
    GetPage(name: signup, page: () => SignupScreen()),
    GetPage(name: otp, page: () => const OTPScreen()),
    GetPage(name: login, page: () => LoginScreen()),
    GetPage(name: dashboard, page: () => const DashboardMain()),
  ];
}
