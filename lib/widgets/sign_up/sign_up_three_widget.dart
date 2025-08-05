import 'package:flutter/material.dart';

import '../../utilities/app_colors.dart';
import '../../utilities/app_constants.dart';
import '../../utilities/app_text_styles.dart';

class SignUpThreeWidget extends StatelessWidget {
  const SignUpThreeWidget({super.key});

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
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.gradientColorOne, // Top color
              AppColors.whiteColor, // bottomColor color
            ],
            stops: [0.5,0.5]
        ),
      ),
      child: Center(
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 25,horizontal: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _BackIcon(),
              SizedBox(height: 40),
              Text(
                "Sign up",
                style: AppTextStyles.interBlack32Bold.copyWith(color: AppColors.whiteColor),
              ),
              SizedBox(height: 15),

              _LoginLayout(),
              SizedBox(height: 30),
              Card(
                elevation: 5,
                color: AppColors.whiteColor,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25,vertical: 25),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                 //     SocialLoginSection(),
                    //  SizedBox(height: 10,),
                      _FirstAndLastNameLayout(),
                      SizedBox(height: 20),
                      _EmailLayout(),
                      SizedBox(height: 20),
                      _DateOfBirthLayout(),
                      SizedBox(height: 20),
                      _PhoneNumberLayout(),
                      SizedBox(height: 20),
                      _PasswordLayout(),
                      SizedBox(height: 20),
                      _LoginButton(),
                      SizedBox(height: 20),
                      SocialLoginSection(),

                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


class _FirstAndLastNameLayout extends StatelessWidget {
  const _FirstAndLastNameLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.max,
      children: const [
        Expanded(child: _FirstNameLayout()),
        SizedBox(width: 10),
        Expanded(child: _LastNameLayout()),
      ],
    );
  }
}




class _FirstNameLayout extends StatelessWidget {
  const _FirstNameLayout();

  @override
  Widget build(BuildContext context) {
    return TextField(
        decoration: InputDecoration(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(
              color: AppColors.blackColor,
              width: 1,
            ),
          ),
        ));
  }
}

class _LastNameLayout extends StatelessWidget {
  const _LastNameLayout();

  @override
  Widget build(BuildContext context) {
    return TextField(
        decoration: InputDecoration(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(
              color: AppColors.blackColor,
              width: 1,
            ),
          ),
        ));
  }
}

class _EmailLayout extends StatelessWidget {
  const _EmailLayout();

  @override
  Widget build(BuildContext context) {
    return TextField(
        decoration: InputDecoration(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(
              color: AppColors.blackColor,
              width: 1,
            ),
          ),
        ));
  }
}

class _PhoneNumberLayout extends StatelessWidget {
  const _PhoneNumberLayout();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        DropdownButtonHideUnderline(
          child: DropdownButton<Map<String, String>>(
            value: AppConstants.countries
                .firstWhere((c) => c['code'] == AppConstants.selectedCountryCode),
            items: AppConstants.countries.map((country) {
              return DropdownMenuItem<Map<String, String>>(
                value: country,
                child:
                Text(country['flag']!),
              );
            }).toList(),
            onChanged: (value) {
              if (value != null) {
              }
            },
          ),
        ),

        const SizedBox(width: 8),
        Expanded(
          child: TextField(
            keyboardType: TextInputType.phone,
            decoration:  InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(
                  color: AppColors.blackColor,
                  width: 1,
                ),
              ),
              hintText: '',
            ),
            onChanged: (value) {
            },
          ),
        ),
      ],
    );
  }
}

class _DateOfBirthLayout extends StatelessWidget {
  const _DateOfBirthLayout();

  @override
  Widget build(BuildContext context) {
    return TextField(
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
              Icons.calendar_month,
              color: Colors.grey,
            ),
            onPressed: () {},
          ),
        ));
  }
}


class _LoginLayout extends StatelessWidget {
  const _LoginLayout();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          "Already have an account? ",
          style: AppTextStyles.interGrey12Medium.copyWith(color: AppColors.whiteColor),
        ),
        Text(
          'Login',
          style: AppTextStyles.interGrey12Medium.copyWith(color: AppColors.whiteColor),
        ),
      ],
    );
  }
}


class _BackIcon extends StatelessWidget {
  const _BackIcon();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(Icons.arrow_back,color: AppColors.whiteColor,),
      ],
    );
  }
}


class _RememberAndForgotWidget extends StatelessWidget {
  const _RememberAndForgotWidget();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: _RememberMeCheckBox()),
        _ForgotPasswordText()
      ],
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
          onChanged: (bool? newValue) {

          },
        ),
        Text('Remember Me',style: AppTextStyles.interGrey12Medium),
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
    return TextField(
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
        const SizedBox(height: 12),

        SocialButton(
          iconPath: "assets/images/google.png",
          text: "Sign up with Google",
          onTap: () {},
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

