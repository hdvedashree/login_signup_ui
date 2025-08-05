import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import '../../utilities/app_colors.dart';
import '../../utilities/app_text_styles.dart';

class LoginScreenFourWidget extends StatelessWidget {
  const LoginScreenFourWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: _MainLayout()),
    );
  }
}

class _MainLayout extends StatelessWidget {
  const _MainLayout();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Flexible(
          flex: 3,
          child: Container(
            color: AppColors.blackTextColor,
            width: double.infinity,
            child: Padding(
              padding: const EdgeInsets.all(30),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _LogoLayout(),
                  Text(
                    "Sign in to your\nAccount",
                    style: AppTextStyles.interBlack32Bold
                        .copyWith(color: AppColors.whiteColor),
                  ),

                  _SignUpLayout()
                ],
              ),
            ),
          ),
        ),

        Flexible(
          flex: 7,
          child: Container(
            color: AppColors.whiteColor,
            child: Padding(
              padding: const EdgeInsets.all(30),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _EmailLayout(),
                  SizedBox(height: 20),
                  _PasswordLayout(),
                  _RememberAndForgotWidget(),
                  SizedBox(height: 20),
                  _LoginButton(),
                  SizedBox(height: 20),

                  SocialLoginSection(),
                  SizedBox(height: 50),

                  _TermsAndConditionText()
                ],
              ),
            ),
          ),
        )
      ],
    );

  }
}

class _RememberAndForgotWidget extends StatelessWidget {
  const _RememberAndForgotWidget();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [Expanded(child: _RememberMeCheckBox()), _ForgotPasswordText()],
    );
  }
}

class _RememberMeCheckBox extends StatelessWidget {
  const _RememberMeCheckBox();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Checkbox(
          value: false,
          onChanged: (bool? newValue) {},
        ),
        Text('Remember Me', style: AppTextStyles.interGrey12Medium),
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



class _SignUpLayout extends StatelessWidget {
  const _SignUpLayout();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Text(
          "Don't have an account? ",
          style: AppTextStyles.interGrey12Medium.copyWith(color: AppColors.whiteColor),
        ),
        Text(
          'Sign Up',
          style: AppTextStyles.interBlue12SemiBold,
        ),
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
            style: AppTextStyles.interBlack32Bold.copyWith(fontSize: 15,color: AppColors.whiteColor)),
      ],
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
              child:
              Text('Or login with', style: AppTextStyles.interGrey12Medium),
            ),
            Expanded(child: Divider()),
          ],
        ),
        const SizedBox(height: 12),

        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Expanded(
              child: SocialButton(
                iconPath: "assets/images/google.png",
                text: "Google",
                onTap: () {},
              ),
            ),
            SizedBox(width: 20),

            Expanded(
              child: SocialButton(
                iconPath: "assets/images/facebook.png",
                text: "Google",
                onTap: () {},
              ),
            ),
          ],
        ),

      ],
    );
  }
}

class _TermsAndConditionText extends StatelessWidget {
  const _TermsAndConditionText({super.key});

  @override
  Widget build(BuildContext context) {
    return RichText(
      textAlign: TextAlign.center,
      text: TextSpan(
        text: 'By signing up, you agree to the ',
        style: AppTextStyles.interGrey12Medium,
        children: [
          TextSpan(
            text: 'Terms of Service',
            style: AppTextStyles.interBlack32Bold.copyWith(fontSize: 12),
            recognizer: TapGestureRecognizer()
              ..onTap = () {
              },
          ),
          TextSpan(
            text: ' and ',
            style: AppTextStyles.interGrey12Medium,
          ),
          TextSpan(
            text: 'Data Processing Agreement',
            style: AppTextStyles.interBlack32Bold.copyWith(fontSize: 12),

            recognizer: TapGestureRecognizer()
              ..onTap = () {
              },
          ),
        ],
      ),
    )
    ;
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
