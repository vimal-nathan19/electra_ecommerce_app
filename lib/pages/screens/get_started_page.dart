import 'package:electra/pages/authentication/login_page.dart';
import 'package:electra/pages/screens/welcome_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class GetStartedPage extends StatelessWidget {
  const GetStartedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffF9FAFB),
      body: Stack(
        children: [
          Container(
            height: 540,
            width: 540,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage("lib/assets/images/Electronics.png"),
                opacity: 0.6,
              ),
            ),
          ),
          // Padding(
          //   padding: const EdgeInsets.only(top: 500),
          //   child: Container(
          //     height: 280,
          //     width: 360,
          //     decoration: BoxDecoration(
          //         gradient: LinearGradient(
          //             colors: [Color(0xff9d50bb), Color(0xff6e48aa)],
          //             begin: Alignment.centerLeft,
          //             end: Alignment.centerRight),
          //         borderRadius: BorderRadius.only(
          //              topRight: Radius.circular(60))
          //     ),
          //   ),
          // ),
          Stack(
            alignment: Alignment.bottomCenter,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 500),
                child: Container(
                  height: 280,
                  width: 360,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xff3e82ff), Color(0xff2a466a)],
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                    ),
                    borderRadius: BorderRadius.only(
                      topRight: Radius.circular(60),
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      SizedBox(height: 30),
                      RichText(
                        text: TextSpan(
                          text: "Elec",
                          style: TextStyle(
                            fontSize: 28,
                            color: Color(0xff00bfff),
                          ),
                          children: <TextSpan>[
                            TextSpan(
                              text: "tra",
                              style: TextStyle(
                                fontSize: 28,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 20),
                      Container(
                        height: 120,
                        width: 225,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          gradient: LinearGradient(
                            colors: [Color(0xff3e82ff), Color(0xff2a466a)],
                            begin: Alignment.centerLeft,
                            end: Alignment.centerRight,
                          ),
                          border: Border.all(color: Colors.black26),
                        ),
                        child: Text(
                          textAlign: TextAlign.center,
                          "Explore and shop the latest \nelectronics,"
                          " gadgets and tech \naccessories with our curated \nE-Commerce selection.",
                          style: TextStyle(fontSize: 20, color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: ElevatedButton(
                  onPressed: () async {
                    if (FirebaseAuth.instance.currentUser != null) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => WelcomeScreen(),
                        ),
                      );
                    } else {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => LoginPage()),
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    fixedSize: Size.fromWidth(200),
                    backgroundColor: Color(0xff00bfff),
                  ),
                  child: Text(
                    "Get Started",
                    style: TextStyle(fontSize: 22, color: Color(0xffffffff)),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
