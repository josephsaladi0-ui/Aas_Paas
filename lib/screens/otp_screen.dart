import 'dart:async';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:aas_paas/screens/home_screen.dart';
import 'package:aas_paas/utils/custom_page_route.dart';
import 'package:flutter/material.dart';
import 'package:aas_paas/theme/app_theme.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  TextEditingController otpcontroller = TextEditingController();
  int secondsleft = 45;
  Timer? timer;
  @override
  void initState() {
    super.initState();
    startTimer();
  }

  void startTimer() {
    timer = Timer.periodic(Duration(seconds: 1), (t) {
      if (secondsleft == 0) {
        t.cancel();
      } else {
        if (mounted) {
          // ← add this check
          setState(() {
            secondsleft--;
          });
        } else {
          t.cancel(); // ← cancel if screen is gone
        }
      }
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFCF9F2),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 20),
                // back button
                Container(
                  height: 40,
                  width: 40,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.grey.shade200,
                  ),
                  child: IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: Icon(Icons.arrow_back),
                  ),
                ),
                SizedBox(height: 25),
                // text veryfy otp
                Text(
                  'Verify OTP',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                SizedBox(height: 8),
                // sub text
                Text(
                  'We sent a 6-digit code to \n +91 90000 00000',
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 44),
                //<<<<< 6 digit OTP Input>>>>>>>>
                PinCodeTextField(
                  appContext: context,
                  length: 6,
                  readOnly: true,

                  enableActiveFill: true,
                  controller: otpcontroller,
                  keyboardType: TextInputType.number,
                  animationType: AnimationType.fade,
                  pinTheme: PinTheme(
                    shape: PinCodeFieldShape.box,
                    borderRadius: BorderRadius.circular(14),
                    fieldHeight: 52,
                    fieldWidth: 44,
                    borderWidth: 1.5,
                    activeFillColor: AppColors.lightGreen,
                    selectedFillColor: AppColors.lightGreen,
                    inactiveFillColor: Colors.grey.shade200,
                    activeColor: AppColors.darkGreen,
                    selectedColor: AppColors.darkGreen,
                    inactiveColor: Colors.grey.shade300,
                    fieldOuterPadding: EdgeInsets.symmetric(horizontal: 2),
                  ),
                  onChanged: (value) {},
                ),
                SizedBox(height: 8),
                Center(
                  child: Text(
                    secondsleft > 0
                        ? 'Resend OTP in 00:${secondsleft.toString().padLeft(2, '0')}'
                        : 'Resend OTP',
                    style: TextStyle(fontSize: 13, color: Colors.grey),
                  ),
                ),
                SizedBox(height: 30),
                SizedBox(
                  width: double.infinity,
                  height: 64,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.darkGreen,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(40),
                      ),
                    ),
                    onPressed: () async {
                      if (otpcontroller.text.length == 6) {
                        final prefs = await SharedPreferences.getInstance();
                        await prefs.setBool('isLoggedIn', true);
                        Navigator.pushAndRemoveUntil(
                          context,
                          CustomPageRoute(child: HomeScreen()),
                          (route) => false,
                        );
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Please enter complete 6-digit code'),
                          ),
                        );
                      }
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Verify & Continue',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(width: 12),
                        Icon(
                          Icons.arrow_forward,
                          color: Colors.white,
                          size: 22,
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 16),
                Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.lock, size: 16, color: Colors.black),
                      SizedBox(width: 6),
                      Text(
                        'Secured by Aas-Paas',
                        style: TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 65),

                // keypad buttons
                keypad(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // OTP screeen  key pad
  Widget keypad() {
    List keys = ['1', '2', '3', '4', '5', '6', '7', '8', '9', '*', '0', 'back'];
    return GridView.builder(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 1.9,
      ),
      itemCount: keys.length,
      itemBuilder: (BuildContext context, int index) {
        final key = keys[index];
        bool isback = key == 'back';
        return GestureDetector(
          onTap: () => onkeytap(key),
          child: Container(
            decoration: BoxDecoration(
              color: isback ? AppColors.lightGreen : Color(0xFFF6F3EC),
              borderRadius: BorderRadius.circular(12),
            ),
            alignment: Alignment.center,
            child: isback
                ? Icon(Icons.backspace_outlined, size: 20, color: Colors.black)
                : Text(
                    key,
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
          ),
        );
      },
    );
  }

  void onkeytap(String key) {
    setState(() {
      if (key == 'back') {
        if (otpcontroller.text.isNotEmpty) {
          otpcontroller.text = otpcontroller.text.substring(
            0,
            otpcontroller.text.length - 1,
          );
        }
      } else if (key == '*') {
        return;
      } else {
        if (otpcontroller.text.length < 6) {
          otpcontroller.text += key;
        }
      }
    });
  }
}
