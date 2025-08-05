import 'package:login_signup_ui/widgets/login_in/login_screen_four_widget.dart';
import 'package:login_signup_ui/widgets/login_in/login_screen_one_widget.dart';
import 'package:login_signup_ui/widgets/login_in/login_screen_three_widget.dart';
import 'package:login_signup_ui/widgets/login_in/login_screen_two_widget.dart';
import 'package:login_signup_ui/widgets/sign_up/sign_up_one_widget.dart';
import 'package:login_signup_ui/widgets/sign_up/sign_up_three_widget.dart';
import 'package:login_signup_ui/widgets/sign_up/sign_up_two_widget.dart';

import '../widgets/dashboard/model/dashboard_item.dart';

class AppConstants{
  static final List<DashboardItem> dashboardItems = [
    DashboardItem(title: 'Login Screen 1', screen: LoginScreenOneWidget()),
    DashboardItem(title: 'Login Screen 2', screen: LoginScreenTwoWidget()),
    DashboardItem(title: 'Login Screen 3', screen: LoginScreenThreeWidget()),
    DashboardItem(title: 'Login Screen 4', screen: LoginScreenFourWidget()),
    DashboardItem(title: 'SignUp Screen 1', screen: SignUpOneWidget()),
    DashboardItem(title: 'SignUp Screen 2', screen: SignUpTwoWidget()),
    DashboardItem(title: 'SignUp Screen 3', screen: SignUpThreeWidget()),
    DashboardItem(title: 'SignUp Screen 4', screen: SignUpOneWidget()),
  ];

  static String selectedCountryCode = '+1';
  static String selectedFlag = '🇺🇸';

  static final List<Map<String, String>> countries = [
    {'code': '+1', 'flag': '🇺🇸'}, // USA
    {'code': '+91', 'flag': '🇮🇳'}, // India
    {'code': '+44', 'flag': '🇬🇧'}, // UK
    {'code': '+61', 'flag': '🇦🇺'}, // Australia
    {'code': '+33', 'flag': '🇫🇷'}, // France
  ];


}