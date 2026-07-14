// import 'package:aas_paas/screens/otp_screen.dart';
// import 'package:aas_paas/utils/custom_page_route.dart';
// import 'package:flutter/material.dart';
// import 'package:aas_paas/theme/app_theme.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// class LoginScreen extends StatefulWidget {
//   const LoginScreen({super.key});

//   @override
//   State<LoginScreen> createState() => _LoginScreenState();
// }

// class _LoginScreenState extends State<LoginScreen> {
//   final formkey = GlobalKey<FormState>();
//   TextEditingController mobileController = TextEditingController();
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.darkGreen,
//       body: Column(
//         children: [
//           SizedBox(height: 50),
//           //top section
//           SafeArea(
//             bottom: false,
//             child: Padding(
//               padding: EdgeInsetsGeometry.symmetric(vertical: 32),
//               child: Text(
//                 'Aas-Paas',
//                 style: TextStyle(
//                   fontSize: 32,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.white,
//                 ),
//               ),
//             ),
//           ),
//           SizedBox(height: 40),
//           // bottom section
//           Expanded(
//             child: Container(
//               width: double.infinity,
//               padding: EdgeInsets.all(24),
//               decoration: BoxDecoration(
//                 color: Color(0xFFFCF9F2),
//                 borderRadius: BorderRadius.only(
//                   topLeft: Radius.circular(40),
//                   topRight: Radius.circular(40),
//                 ),
//               ),
//               child: SingleChildScrollView(
//                 child: Form(
//                   key: formkey,
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       SizedBox(height: 15),
//                       //text
//                       Text(
//                         'Welcome Back',
//                         style: TextStyle(
//                           fontWeight: FontWeight.bold,
//                           color: Colors.black,
//                           fontSize: 24,
//                         ),
//                       ),
//                       SizedBox(height: 8),
//                       Text(
//                         'Enter your mobile number to contiune',
//                         style: TextStyle(color: Colors.grey, fontSize: 12),
//                       ),
//                       SizedBox(height: 16),
//                       Text(
//                         'Mobile Number',
//                         style: TextStyle(
//                           color: Colors.grey,
//                           fontSize: 11,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                       SizedBox(height: 6),
//                       TextFormField(
//                         controller: mobileController,
//                         keyboardType: TextInputType.phone,
//                         decoration: InputDecoration(
//                           prefixIcon: Padding(
//                             padding: EdgeInsets.only(left: 10),
//                             child: Row(
//                               mainAxisSize: MainAxisSize.min,
//                               children: [
//                                 Icon(Icons.phone, size: 20, color: Colors.grey),
//                                 SizedBox(width: 8),
//                                 Text(
//                                   '+91',
//                                   style: TextStyle(
//                                     color: Colors.grey,
//                                     fontWeight: FontWeight.bold,
//                                     fontSize: 15,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),

//                           hintText: '90000 00000',
//                           filled: true,
//                           fillColor: Colors.grey.shade300,
//                           border: OutlineInputBorder(
//                             borderRadius: BorderRadius.circular(12),
//                             borderSide: BorderSide.none,
//                           ),
//                         ),
//                         validator: (value) {
//                           if (value == null || value.isEmpty) {
//                             return 'Please enter your mobile number';
//                           }
//                           if (value.length != 10) {
//                             return 'Enter a valid 10-digit number';
//                           }
//                           if (!value.startsWith('9')) {
//                             return 'mobile number must starts with 9';
//                           }
//                           return null;
//                         },
//                       ),
//                       SizedBox(height: 8),
//                       Padding(
//                         padding: EdgeInsets.symmetric(horizontal: 16),
//                         child: Text(
//                           'By countinuing you agree to our Terms & Privacy Policy',
//                           style: TextStyle(color: Colors.grey, fontSize: 9),
//                         ),
//                       ),
//                       SizedBox(height: 28),
//                       SizedBox(
//                         width: double.infinity,
//                         height: 64,
//                         child: ElevatedButton(
//                           style: ElevatedButton.styleFrom(
//                             backgroundColor: AppColors.darkGreen,
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(40),
//                             ),
//                           ),
//                           onPressed: () async {
//                             if (formkey.currentState!.validate()) {
//                               final prefs =
//                                   await SharedPreferences.getInstance();
//                               await prefs.setString(
//                                 'userPhone',
//                                 mobileController.text,
//                               );
//                               Navigator.push(
//                                 context,
//                                 CustomPageRoute(child: OtpScreen()),
//                               );
//                             }
//                           },
//                           child: Row(
//                             mainAxisAlignment: MainAxisAlignment.center,
//                             children: [
//                               Text(
//                                 'Send OTP ',
//                                 style: TextStyle(
//                                   color: Colors.white,
//                                   fontSize: 16,
//                                   fontWeight: FontWeight.bold,
//                                 ),
//                               ),
//                               Spacer(),
//                               Icon(
//                                 Icons.arrow_forward,
//                                 color: Colors.white,
//                                 size: 18,
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//                       SizedBox(height: 24),
//                       Row(
//                         children: [
//                           Expanded(child: Divider(color: Colors.grey.shade300)),
//                           Padding(
//                             padding: EdgeInsetsGeometry.symmetric(
//                               horizontal: 8,
//                             ),
//                             child: Text(
//                               'or Continue as',
//                               style: TextStyle(fontSize: 12),
//                             ),
//                           ),
//                           Expanded(child: Divider(color: Colors.grey.shade300)),
//                         ],
//                       ),
//                       SizedBox(height: 35),
//                       SizedBox(
//                         width: double.infinity,
//                         height: 54,
//                         child: OutlinedButton(
//                           style: OutlinedButton.styleFrom(
//                             backgroundColor: Colors.grey.shade200,
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(30),
//                             ),
//                             side: BorderSide.none,
//                           ),
//                           onPressed: () {},
//                           child: Text(
//                             'Continue as Guest',
//                             style: TextStyle(
//                               fontSize: 16,
//                               color: AppColors.darkGreen,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// <<<<<<<<        NEW LOGINSCREEEN       >>>>>>>>>>>
import 'package:aas_paas/screens/home_screen.dart';
import 'package:aas_paas/screens/signup_screen.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool isLoading = false;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  Future<void> login() async {
    if (emailController.text.isEmpty || passwordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter email and password")),
      );
      return;
    }

    setState(() => isLoading = true);

    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const HomeScreen()),
        );
      }
    } on FirebaseAuthException catch (e) {
      String message = "Login failed";
      if (e.code == 'user-not-found') {
        message = "No account found for this email";
      } else if (e.code == 'wrong-password') {
        message = "Incorrect password";
      } else if (e.code == 'invalid-email') {
        message = "Invalid email address";
      }
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(message)));
    } finally {
      if (mounted) setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Login")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                labelText: "Email",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: "Password",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 24),
            isLoading
                ? const CircularProgressIndicator()
                : SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: login,
                      child: const Text("Login"),
                    ),
                  ),
            const SizedBox(height: 16),
            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => SignupScreen()),
                );
              },
              child: const Text("Don't have an account? Sign Up"),
            ),
          ],
        ),
      ),
    );
  }
}
