import 'package:car_rental_system/core/utils/color_utils.dart';
import 'package:car_rental_system/core/utils/string_utils.dart';
import 'package:car_rental_system/wigets/custom_Textformfield.dart';
import 'package:car_rental_system/wigets/custombutton.dart';
import 'package:flutter/material.dart';

class Signuppage extends StatefulWidget {
  const Signuppage({super.key});

  @override
  State<Signuppage> createState() => _SignuppageState();
}

class _SignuppageState extends State<Signuppage> {
  String? name, email, password;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const Center(
            child: Text(
              titletxt,
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
            ),
          ),
          Customformfield(
            labelText: namestr,
            onChanged: (value){
              name=value;
            },
            validator: (value) {
              return value!.isEmpty ?namevalidation:null;
            },
          ),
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
            labelText: passwordstr,
            onChanged: (value){
              password=value;
            },
            validator: (value) {
              return value!.isEmpty ?passwordvalidation:null;
            },
          ),
          
        ],
      ),
    );
  }
}
