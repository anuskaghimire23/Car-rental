import 'package:car_rental_system/core/utils/color_utils.dart';
import 'package:car_rental_system/core/utils/route_const.dart';
import 'package:car_rental_system/core/utils/route_generator.dart';
import 'package:car_rental_system/core/utils/string_utils.dart';
import 'package:car_rental_system/wigets/custom_Textformfield.dart';
import 'package:car_rental_system/wigets/custombutton.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class Loginpage extends StatefulWidget {
  const Loginpage({super.key});

  @override
  State<Loginpage> createState() => _LoginpageState();
}

class _LoginpageState extends State<Loginpage> {
  String? email, password;
  bool showPassword = false;
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 50),
          child: Form(
            key: _formKey, // ✅ Correctly placed key
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                      fontSize: 25, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 30),
                // Email Field
                Customformfield(
                  labelText: emailstr,
                  onChanged: (value) {
                    email = value;
                  },
                  validator: (value) {
                    return value!.isEmpty ? emailvalidation : null;
                  },
                ),
                const SizedBox(height: 20),
                // Password Field
                Customformfield(
                  labelText: passwordstr,
                  obscureText: !showPassword,
                  onChanged: (value) {
                    password = value;
                  },
                  validator: (value) {
                    if (value!.isEmpty) return passwordvalidation;
                    if (value.length < 6) return passwordvalidation;
                    return null;
                  },
                  suffixIcon: IconButton(
                    onPressed: () {
                      setState(() {
                        showPassword = !showPassword;
                      });
                    },
                    icon: Icon(
                        showPassword ? Icons.visibility : Icons.visibility_off),
                  ),
                ),
                const SizedBox(height: 15),
                // Checkbox + Forgot Password
                Row(
                  children: [
                    Text(
                      checkbox,
                      style: const TextStyle(fontSize: 15, color: Colors.black),
                    ),
                    const Spacer(),
                    GestureDetector(
                      onTap: () {
                        RouteGenerator.navigateToPage(
                            context, Routes.ForgetpasswordRoute);
                      },
                      child: const Text(
                        forgetpasswordstr,
                        style: TextStyle(
                            fontSize: 17,
                            decorationColor: Colors.blue,
                            decoration: TextDecoration.underline,
                            color: primaryColor),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                // Login Button
                SizedBox(
                  width: double.infinity,
                  height: 60,
                  child: CustomButton(
                    backgroundColor: primaryColor,
                    child: const Text(
                      loginstr,
                      style: TextStyle(fontSize: 22, color: Colors.white),
                    ),
                    onPressed: () async {
                      if (_formKey.currentState!.validate()) {
                        try {
                          await FirebaseAuth.instance
                              .signInWithEmailAndPassword(
                            email: email!.trim(),
                            password: password!.trim(),
                          );

                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                                content: Text("Logged in successfully")),
                          );

                          RouteGenerator.navigateToPage(
                              context, Routes.HomepageRoute);
                        } on FirebaseAuthException catch (e) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                                content: Text(e.message ?? "Login failed")),
                          );
                        }
                      }
                    },
                  ),
                ),
                const SizedBox(height: 20),
                // Or Divider
                Row(
                  children: const [
                    Expanded(child: Divider(thickness: 1)),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10),
                      child: Text("Or"),
                    ),
                    Expanded(child: Divider(thickness: 1)),
                  ],
                ),
                const SizedBox(height: 20),
                // Social Login
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      height: 60,
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey),
                          borderRadius: BorderRadius.circular(5)),
                      child: Image.asset('assets/images/google.png'),
                    ),
                    const SizedBox(width: 20),
                    Container(
                      height: 60,
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey),
                          borderRadius: BorderRadius.circular(5)),
                      child: Image.asset('assets/images/facebook.png'),
                    ),
                  ],
                ),
                const SizedBox(height: 30),
                // Register link
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      accountstr,
                      style: const TextStyle(fontSize: 15),
                    ),
                    const SizedBox(width: 5),
                    GestureDetector(
                      onTap: () {
                        RouteGenerator.navigateToPage(
                            context, Routes.loginRoute);
                      },
                      child: const Text(
                        Registerstr,
                        style: TextStyle(
                            fontSize: 17,
                            decorationColor: Colors.blue,
                            decoration: TextDecoration.underline,
                            color: primaryColor),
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
