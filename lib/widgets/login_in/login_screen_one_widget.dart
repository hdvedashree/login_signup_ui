import 'package:flutter/material.dart';
import 'package:login_signup_ui/utilities/app_colors.dart';
import 'package:login_signup_ui/utilities/app_text_styles.dart';

class LoginScreenOneWidget extends StatelessWidget {
  const LoginScreenOneWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: Padding(
        padding: const EdgeInsets.all(20),
        child: Center(child: _MainLayout()),
      )),
    );
  }
}

class _MainLayout extends StatelessWidget {
  const _MainLayout();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _LogoLayout(),
        SizedBox(height: 40),
        Text(
          "Sign in to your\nAccount",
          style: AppTextStyles.interBlack32Bold,
        ),
        SizedBox(height: 10),
        Text(
          "Enter your email and password to log in ",
          style: AppTextStyles.interGrey12Medium,
        ),
        SizedBox(height: 30),
        _EmailLayout(),
        SizedBox(height: 20),
        _PasswordLayout(),
        SizedBox(height: 15),
        _ForgotPasswordText(),
        SizedBox(height: 20),
        _LoginButton(),
        SizedBox(height: 20),
        SocialLoginSection()
      ],
    );
  }
}

class _LogoLayout extends StatelessWidget {
  const _LogoLayout();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Image.asset(
          "assets/images/blue_logo.png",
        ),
        const SizedBox(width: 5),
        Text('Logoipsum',
            style: AppTextStyles.interBlack32Bold.copyWith(fontSize: 15)),
      ],
    );
  }
}

class _EmailLayout extends StatelessWidget {
  const _EmailLayout();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Email", style: AppTextStyles.plusJakartaSansGrey12Medium),
        SizedBox(height: 5),
        TextField(
            decoration: InputDecoration(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(
              color: AppColors.blackColor,
              width: 1,
            ),
          ),
        ))
      ],
    );
  }
}

class _PasswordLayout extends StatefulWidget {
  const _PasswordLayout();

  @override
  State<_PasswordLayout> createState() => _PasswordLayoutState();
}

class _PasswordLayoutState extends State<_PasswordLayout> {
  bool _obscureText = true;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Password", style: AppTextStyles.plusJakartaSansGrey12Medium),
        SizedBox(height: 5),
        TextField(
          obscureText: _obscureText,
          decoration: InputDecoration(
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(
                color: AppColors.blackColor,
                width: 1,
              ),
            ),
            suffixIcon: IconButton(
              icon: Icon(
                _obscureText ? Icons.visibility_off : Icons.visibility,
                color: Colors.grey,
              ),
              onPressed: () {
                setState(() {
                  _obscureText = !_obscureText;
                });
              },
            ),
          ),
        ),
      ],
    );
  }
}

class _ForgotPasswordText extends StatelessWidget {
  const _ForgotPasswordText();

  @override
  Widget build(BuildContext context) {
    return Align(
        alignment: Alignment.topRight,
        child:
            Text("Forgot Password?", style: AppTextStyles.interBlue12SemiBold));
  }
}

class _LoginButton extends StatelessWidget {
  const _LoginButton();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(10)),
          color: AppColors.darkBlue),
      child: Center(
          child: Text("Login In", style: AppTextStyles.interWhiteMedium)),
    );
  }
}

class SocialLoginSection extends StatelessWidget {
  const SocialLoginSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(child: Divider()),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Text('Or',style: AppTextStyles.interGrey12Medium),
            ),
            Expanded(child: Divider()),
          ],
        ),
        const SizedBox(height: 16),
        SocialButton(
          iconPath: "assets/images/google.png",
          text: "Continue with Google",
          onTap: () {},
        ),
        const SizedBox(height: 12),
        SocialButton(
          iconPath: "assets/images/facebook.png",
          text: "Continue with Facebook",
          onTap: () {},
        ),
        const SizedBox(height: 30),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Don't have an account? ",
              style: AppTextStyles.interGrey12Medium,
            ),
            Text(
              'Sign Up',
              style: AppTextStyles.interBlue12SemiBold,
            ),
          ],
        ),
      ],
    );
  }
}

class SocialButton extends StatelessWidget {
  final String iconPath;
  final String text;
  final VoidCallback onTap;

  const SocialButton({
    super.key,
    required this.iconPath,
    required this.text,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        height: 48,
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: AppColors.strokeColor),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(iconPath),
              const SizedBox(width: 10),
              Text(text, style: AppTextStyles.interSemiBoldBlackTextColor),
            ],
          ),
        ),
      ),
    );
  }
}
