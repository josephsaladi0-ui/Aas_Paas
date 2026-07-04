import 'package:aas_paas/screens/login_screen.dart';
import 'package:aas_paas/theme/app_theme.dart';
import 'package:aas_paas/utils/custom_page_route.dart';
import 'package:flutter/material.dart';

class L_screen extends StatefulWidget {
  const L_screen({super.key});

  @override
  State<L_screen> createState() => _L_screenState();
}

class _L_screenState extends State<L_screen> {
  String Scl_L = 'Telugu';
  bool hasSelected = false;
  final List<Map<String, String>> languages = [
    {'native': 'ಕನ್ನಡ', 'english': 'Kannada'},
    {'native': 'తెలుగు', 'english': 'Telugu'},
    {'native': 'English', 'english': 'English'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.greybg,

      body: Stack(
        children: [
          // Decorative  circle - top right
          Positioned(
            top: 20,
            left: 330,
            child: Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.grey.shade200,
              ),
            ),
          ),
          // Decorative light green circle - top left
          Positioned(
            top: 100,
            left: -20,
            child: Container(
              width: 100,
              height: 100,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Color.fromARGB(255, 216, 241, 208),
              ),
            ),
          ),

          Column(
            children: [
              // TOP SECTION - white background
              SafeArea(
                bottom: false,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 24),
                  child: Column(
                    children: [
                      SizedBox(height: 60),
                      Icon(
                        Icons.language,
                        size: 72,
                        color: AppColors.darkGreen,
                      ),
                      SizedBox(height: 30),
                      Text(
                        'Select your prefered language',
                        style: TextStyle(
                          color: Colors.grey.shade500,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 20),
              // BOTTOM SECTION - cream rounded card
              Expanded(
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  decoration: const BoxDecoration(color: AppColors.cream),
                  child: Column(
                    children: [
                      SizedBox(height: 20),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          'Choose Language',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      SizedBox(height: 16),
                      // language cards
                      ...languages.map((lang) => L_cards(lang)),
                      Spacer(),
                      //countiune button
                      SizedBox(
                        width: double.infinity,
                        height: 64,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.darkGreen,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(35),
                            ),
                          ),
                          onPressed:
                              // navigation for page
                              () {
                                if (Scl_L == 'English') {
                                  Navigator.push(
                                    context,
                                    CustomPageRoute(child: LoginScreen()),
                                  );
                                } else if (hasSelected) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        'Currentely only English is supported',
                                      ),
                                    ),
                                  );
                                } else {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        'Please select the a language to countiune',
                                      ),
                                    ),
                                  );
                                }
                              },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'Contiune',
                                style: TextStyle(
                                  fontSize: 20,
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Spacer(),
                              Icon(
                                Icons.arrow_forward,
                                size: 26,
                                color: Colors.white,
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: 36),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // cards creation for laguage
  Widget L_cards(Map<String, String> lang) {
    bool isSelect = Scl_L == lang['english'];
    return GestureDetector(
      onTap: () {
        setState(() {
          Scl_L = lang['english']!;
          hasSelected = true;
        });
      },
      child: Container(
        width: double.infinity,

        margin: EdgeInsets.symmetric(vertical: 8),
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: isSelect ? AppColors.lightGreen : Colors.white,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(
            color: isSelect ? AppColors.darkGreen : Colors.grey.shade300,
            width: isSelect ? 2 : 0,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  lang['native']!,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.darkGreen,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  lang['english']!,
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ],
            ),
            if (isSelect)
              CircleAvatar(
                radius: 12,
                backgroundColor: AppColors.darkGreen,
                child: Icon(Icons.check, size: 24, color: Colors.white),
              ),
          ],
        ),
      ),
    );
  }
}
