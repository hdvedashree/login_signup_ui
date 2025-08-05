import 'package:flutter/material.dart';

import '../../utilities/app_colors.dart';
import '../../utilities/app_constants.dart';
import '../../utilities/app_text_styles.dart';

class SignUpTwoWidget extends StatelessWidget {
  const SignUpTwoWidget({super.key});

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
            AppColors.gradientColorTwo, // bottomColor color
          ],
        ),
      ),
      child: Center(
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 20,horizontal: 10),
          child:
          Card(
            elevation: 5,
            color: AppColors.whiteColor,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25,vertical: 25),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _BackIcon(),
                  SizedBox(height: 40),
                  Text(
                    "Sign up",
                    style: AppTextStyles.interBlack32Bold,
                  ),
                  SizedBox(height: 10),
                  _LoginLayout(),
                  SizedBox(height: 30),
                  _FullNameLayout(),
                  SizedBox(height: 20),
                  _EmailLayout(),
                  SizedBox(height: 20),
                  _DateOfBirthLayout(),
                  SizedBox(height: 20),
                  _PhoneNumberLayout(),
                  SizedBox(height: 20),
                  _PasswordLayout(),
                  SizedBox(height: 20),
                  _RegisterButton(),
                ],
              )
            ),
          ),
        ),
      ),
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
        Text("Set Password", style: AppTextStyles.plusJakartaSansGrey12Medium),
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

class _BackIcon extends StatelessWidget {
  const _BackIcon();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(Icons.arrow_back),
      ],
    );
  }
}

class _FullNameLayout extends StatelessWidget {
  const _FullNameLayout();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Full Name", style: AppTextStyles.plusJakartaSansGrey12Medium),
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

class _PhoneNumberLayout extends StatelessWidget {
  const _PhoneNumberLayout();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Phone Number", style: AppTextStyles.plusJakartaSansGrey12Medium),
        SizedBox(height: 5),
        Row(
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
        ),
      ],
    );
  }
}

class _DateOfBirthLayout extends StatelessWidget {
  const _DateOfBirthLayout();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Date of Birth", style: AppTextStyles.plusJakartaSansGrey12Medium),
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
              suffixIcon: IconButton(
                icon: Icon(
                  Icons.calendar_month,
                  color: Colors.grey,
                ),
                onPressed: () {},
              ),
            ))
      ],
    );
  }
}

class _RegisterButton extends StatelessWidget {
  const _RegisterButton();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(10)),
          color: AppColors.darkBlue),
      child: Center(
          child: Text("Register", style: AppTextStyles.interWhiteMedium)),
    );
  }
}

class _LoginLayout extends StatelessWidget {
  const _LoginLayout();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Text(
          "Already have an account? ",
          style: AppTextStyles.interGrey12Medium,
        ),
        Text(
          'Login',
          style: AppTextStyles.interBlue12SemiBold,
        ),
      ],
    );
  }
}
