import 'package:electra/pages/screens/welcome_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  bool changeVisible = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffF9FAFB),
      body: SingleChildScrollView(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.only(top: 100),
            child: Column(
              children: [
                Image.asset(
                  "lib/assets/images/Flash.png",
                  height: 120,
                  width: 120,
                ),
                SizedBox(height: 15),
                Text("Welcome Back", style: TextStyle(fontSize: 32)),
                Text(
                  "Login to continue shopping",
                  style: TextStyle(fontSize: 22),
                ),
                SizedBox(height: 20),
                Container(
                  height: 145,
                  width: 290,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    color: Colors.white,
                  ),
                  child: Column(
                    children: [
                      SizedBox(height: 15),
                      TextFormField(
                        controller: emailController,
                        cursorColor: Colors.black87,
                        decoration: InputDecoration(
                          enabledBorder: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(
                            Icons.mail,
                            color: Color(0xff7f807f),
                          ),
                          hintText: "Email",
                          hintStyle: TextStyle(
                            fontSize: 20,
                            color: Color(0xff7f807f),
                          ),
                          filled: true,
                          fillColor: Colors.white,
                        ),
                      ),
                      SizedBox(height: 25),
                      TextFormField(
                        controller: passwordController,
                        cursorColor: Colors.black87,
                        decoration: InputDecoration(
                          enabledBorder: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(
                            Icons.lock_rounded,
                            color: Color(0xff7f807f),
                          ),
                          suffixIcon: IconButton(
                            onPressed: () {
                              setState(() {
                                changeVisible = !changeVisible;
                              });
                            },
                            icon:
                                changeVisible
                                    ? Icon(
                                      Icons.visibility_off,
                                      color: Color(0xff7f807f),
                                    )
                                    : Icon(
                                      Icons.visibility,
                                      color: Color(0xff7f807f),
                                    ),
                          ),
                          hintText: "Password",
                          hintStyle: TextStyle(
                            fontSize: 20,
                            color: Color(0xff7f807f),
                          ),
                          filled: true,
                          fillColor: Colors.white,
                        ),
                        obscureText: changeVisible,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.only(left: 170),
                  child: InkWell(
                    onTap: () async {
                      try {
                        await FirebaseAuth.instance.sendPasswordResetEmail(
                          email: emailController.text.trim(),
                        );
                        ScaffoldMessenger(
                          child: SnackBar(
                            content: Text("Password Reset Email Sent!"),
                          ),
                        );
                      } on FirebaseAuthException catch (e) {
                        ScaffoldMessenger(
                          child: SnackBar(
                            content: Text(e.message ?? "Something went Wrong!"),
                          ),
                        );
                      }
                    },

                    child: Text(
                      "Forget Password?",
                      style: TextStyle(fontSize: 18, color: Color(0xff2f71fe)),
                    ),
                  ),
                ),
                SizedBox(height: 15),
                ElevatedButton(
                  onPressed: () async {
                    try {
                      await FirebaseAuth.instance
                          .signInWithEmailAndPassword(
                            email: emailController.text.trim(),
                            password: passwordController.text.trim(),
                          )
                          .then((value) {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) {
                                  return WelcomeScreen();
                                },
                              ),
                            );
                          });
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("Login Successfully!")),
                      );

                      print("User Login");
                    } on FirebaseAuthException catch (e) {
                      String errorMessage;

                      ScaffoldMessenger.of(
                        context,
                      ).showSnackBar(SnackBar(content: Text("Login Failed")));

                      print("Error: ${e.code} - ${e.message}");
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    fixedSize: Size.fromWidth(280),
                    backgroundColor: Color(0xff2489fe),
                  ),
                  child: Text(
                    "Login",
                    style: TextStyle(fontSize: 22, color: Colors.white),
                  ),
                ),
                SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Already have an account?",
                      style: TextStyle(color: Color(0xff7f807f), fontSize: 18),
                    ),
                    SizedBox(width: 6),
                    InkWell(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Text(
                        "Sign Up",
                        style: TextStyle(
                          color: Color(0xff2489fe),
                          fontSize: 18,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
