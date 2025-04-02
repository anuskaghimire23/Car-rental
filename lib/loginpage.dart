
import 'package:car_rental_system/core/utils/color_utils.dart';
import 'package:car_rental_system/core/utils/route_const.dart';
import 'package:car_rental_system/core/utils/route_generator.dart';
import 'package:car_rental_system/core/utils/string_utils.dart';
import 'package:car_rental_system/wigets/custom_Textformfield.dart';
import 'package:car_rental_system/wigets/custombutton.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class Loginpage extends StatefulWidget {
  const Loginpage({super.key});

  @override
  State<Loginpage> createState() => _LoginpageState();
}

class _LoginpageState extends State<Loginpage> {
  String? email,password;
  bool showPassword=false;
  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: SingleChildScrollView(
          child: Form(
            child: Column(
              key: _formKey ,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(title,style: TextStyle(fontSize:20,fontWeight:FontWeight.bold),),
                Customformfield(
                  labelText: emailstr,
                  onChanged: (value){
                    email=value;
                  },
                  validator: (value) {
                    return value!.isEmpty ?emailvalidation:null;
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
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      Text(checkbox,
                      style: TextStyle(fontSize:15,color:  Colors.black),),
                      Spacer(),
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
                                      color: primaryColor
                                    ),
                                  )),
                      
                    ],
                  ),
                ),
                SizedBox(
                      width: MediaQuery.of(context).size.width*0.95,
                      height: 100,
                      child: CustomButton(
                        backgroundColor: primaryColor,
                        child: const Text(
                          loginstr,
                          style: TextStyle(fontSize: 22, color: Colors.white),
                        ),
                         onPressed: () async {
                                if (_formKey.currentState!.validate()) {
                                  FirebaseFirestore firestore =
                                      FirebaseFirestore.instance;
                                  await firestore
                                      .collection("Register")
                                      .where("email", isEqualTo: email)
                                      .where("password", isEqualTo: password)
                                      .get()
                                      .then(
                                        (value) {
                                    if (value.docs.isNotEmpty) {
                                      const snackBar = SnackBar(
                                          content: Text('Logged in successfully'));
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(snackBar);
                                      RouteGenerator.navigateToPage(
                                          context, Routes.HomepageRoute);
                                    } else {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                          content:
                                              Text("Invalid email or password"),
                                        ),
                                      );
                                    }
                                  }).catchError((error) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(snackBarstr),
                                      ),
                                    );
                                  });
                                }
                              },
                      ),
                    ),
                Row(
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
                        borderRadius: BorderRadius.circular(5)
                      ),
                      child: Image.asset('assets/images/google.png'),
                    ),
                    
                    Padding(
                      padding: const EdgeInsets.all(15.0),
                      child: Container(
                         height: 60,
                        padding: EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey),
                          borderRadius: BorderRadius.circular(12)
                        ),
                        child: Image.asset('assets/images/facebook.png'),
                      ),
                    ),
                  ],
                         ),
                          Center(
                            child: Padding(
                          padding: const EdgeInsets.all(20),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(accountstr,style: TextStyle(fontSize: 15),),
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
                                      color: primaryColor
                                    ),
                                  )),
                            ],
                          ),
                        ),
                ),
                      SizedBox(height: 20),
                      
            
              ],
            ),
          ),
        ),
      ),
    );
  }
}
