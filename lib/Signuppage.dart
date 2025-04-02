import 'package:car_rental_system/core/utils/color_utils.dart';
import 'package:car_rental_system/core/utils/route_const.dart';
import 'package:car_rental_system/core/utils/route_generator.dart';
import 'package:car_rental_system/core/utils/spin_kit.dart';
import 'package:car_rental_system/core/utils/string_utils.dart';
import 'package:car_rental_system/wigets/custom_Textformfield.dart';
import 'package:car_rental_system/wigets/custombutton.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class Signuppage extends StatefulWidget {
  const Signuppage({super.key});

  @override
  State<Signuppage> createState() => _SignuppageState();
}

class _SignuppageState extends State<Signuppage> {
  String? name, email, password;
  bool showPassword = false;
  bool loader=false;
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(children: [
        ui(),
        loader? Loader.backdropFilter(context) :const SizedBox()
      ],)
    );
  }
ui()=>SafeArea(
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Center(
                  child: Text(
                    titletxt,
                    style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                  ),
                ),
                Customformfield(
                  labelText: namestr,
                  onChanged: (value) {
                    name = value;
                  },
                  validator: (value) {
                    return value!.isEmpty ? namevalidation : null;
                  },
                ),
                Customformfield(
                  labelText: emailstr,
                  onChanged: (value) {
                    email = value;
                  },
                  validator: (value) {
                    return value!.isEmpty ? emailvalidation : null;
                  },
                ),
                Customformfield(
                  obscureText: false,
                  labelText: passwordstr,
                  onChanged: (value) {
                    password = value;
                  },
                  validator: (value) {
                    if (value!.isEmpty) {
                      return passwordvalidation;
                    }
                    if (value.length < 6) {
                      return passwordvalidation;
                    }
                    return null;
                  },
                  suffixIcon: IconButton(
                      onPressed: () {},
                      icon: Icon(showPassword
                          ? Icons.visibility
                          : Icons.visibility_off)),
                ),
                Text(
                  acceptancestr,
                  style: TextStyle(fontSize: 15),
                ),
                SizedBox(
                  width: double.infinity,
                  height: 90,
                  child: CustomButton(
                    backgroundColor: primaryColor,
                    child: const Text(
                      Registerstr,
                      style: TextStyle(fontSize: 22, color: Colors.white),
                    ),
                    onPressed: () async {
                      if (_formKey.currentState!.validate()) {
                        setState(() {
                          loader=true;
                        });
                        
                        
                       
                        var data = {
                          "name": name,
                          "email": email,
                          "password": password
                        };
                        try {
                          
                          FirebaseFirestore firestore =
                              FirebaseFirestore.instance;
                          await firestore.collection("Carrental").add(data);
                          setState(() {
                          loader=false;
                        });
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("Signup Successfull")),
                          );
                          RouteGenerator.navigateToPage(
                              context, Routes.loginRoute);
                        } catch (e) {
                          setState(() {
                          loader=false;
                        });
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("Failed!")),
                          );
                        }
                      }
                    },
                  ),
                ),
                const Row(
                  children: [
                    Expanded(child: Divider()),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 15),
                      child: Text("Or"),
                    ),
                    Expanded(child: SizedBox())
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      height: 60,
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey),
                          borderRadius: BorderRadius.circular(5)),
                      child: Image.asset('assets/images/google.png'),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(15.0),
                      child: Container(
                        height: 60,
                        padding: EdgeInsets.all(10),
                        decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey),
                            borderRadius: BorderRadius.circular(12)),
                        child: Image.asset('assets/images/facebook.png'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      );
}
