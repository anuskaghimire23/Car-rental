
import 'package:car_rental_system/core/utils/color_utils.dart';
import 'package:car_rental_system/core/utils/route_const.dart';
import 'package:car_rental_system/core/utils/route_generator.dart';
import 'package:car_rental_system/core/utils/string_utils.dart';
import 'package:car_rental_system/wigets/custom_Textformfield.dart';
import 'package:car_rental_system/wigets/custombutton.dart';
import 'package:flutter/material.dart';

class Forgetpassword extends StatefulWidget {
  const Forgetpassword({super.key});

  @override
  State<Forgetpassword> createState() => _ForgetpasswordState();
}

class _ForgetpasswordState extends State<Forgetpassword> {
  String? email;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(forgetpassstr,
          style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
          Customformfield(
            labelText: emailstr,
            onChanged: (value){
              email=value;
            },
            validator: (value) {
              return value!.isEmpty ?emailvalidation:null;
            },
          ),
          CustomButton(
            backgroundColor: primaryColor,
            child: Text(linkstr,
            style: TextStyle(fontSize: 15),),
            onPressed: (){
                         RouteGenerator.navigateToPage(
                          context, Routes.VerificationRoute);
                    },
          )
        ],
      ),
    );
  }
}
