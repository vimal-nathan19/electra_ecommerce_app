import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:electra/pages/authentication/login_page.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  bool changeVisible = false;
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmpasswordController = TextEditingController();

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
                Text("Create Account", style: TextStyle(fontSize: 32)),
                Text(
                  "Join us & explore top deals",
                  style: TextStyle(fontSize: 22),
                ),
                SizedBox(height: 20),
                Container(
                  height: 215,
                  width: 290,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    color: Colors.white,
                  ),
                  child: Column(
                    children: [
                      SizedBox(height: 15),
                      TextFormField(
                        controller: nameController,
                        cursorColor: Colors.black87,
                        decoration: InputDecoration(
                          enabledBorder: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(
                            Icons.person,
                            color: Color(0xff7f807f),
                          ),
                          hintText: "Full Name",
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
                      SizedBox(height: 25),
                      TextFormField(
                        controller: confirmpasswordController,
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
                SizedBox(height: 25),
                ElevatedButton(
                  onPressed: () async {
                    try {
                      UserCredential usercredential = await FirebaseAuth
                          .instance
                          .createUserWithEmailAndPassword(
                            email: emailController.text.trim(),
                            password: passwordController.text.trim(),
                          );

                      String uid = usercredential.user!.uid;

                      await FirebaseFirestore.instance
                          .collection('users')
                          .doc(uid)
                          .set({
                            "uid": uid,
                            "name": nameController.text.trim(),
                            "email": emailController.text.trim(),
                            "password": passwordController.text.trim(),
                          });

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("Registered Successfully!")),
                      );

                      print("User Registered");
                    } on FirebaseAuthException catch (e) {
                      String errorMessage;

                      if (e.code == 'email - already-in-use') {
                        errorMessage = "This Email is already registered.";
                      } else if (e.code == 'weak password') {
                        errorMessage =
                            "Password Should be at least 6 characters.";
                      } else if (e.code == 'invalid-email') {
                        errorMessage = "Invalid email address";
                      } else {
                        errorMessage = "Error : ${e.message}";
                      }

                      ScaffoldMessenger.of(
                        context,
                      ).showSnackBar(SnackBar(content: Text(errorMessage)));
                      print("Error: ${e.code} - ${e.message}");
                    } catch (e) {
                      print(e);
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
                    "Sign Up",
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
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) {
                              return LoginPage();
                            },
                          ),
                        );
                      },
                      child: Text(
                        "Login",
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
