
import 'package:car_rental_system/core/utils/color_utils.dart';
import 'package:car_rental_system/core/utils/route_const.dart';
import 'package:car_rental_system/core/utils/route_generator.dart';
import 'package:car_rental_system/core/utils/string_utils.dart';
import 'package:car_rental_system/wigets/custom_Textformfield.dart';
import 'package:car_rental_system/wigets/custombutton.dart';
import 'package:flutter/material.dart';

class Payement extends StatefulWidget {
  const Payement({super.key});

  @override
  State<Payement> createState() => _PayementState();
}

class _PayementState extends State<Payement> {
  String? paypal,googlepay,applepay;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          payment,
          style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
           Customformfield(
                  labelText: paypastr,
                  onChanged: (value) {
                    paypal = value;
                  },
                  
                ),
                Customformfield(
                  
                  labelText:googlepaystr ,
                  onChanged: (value) {
                    googlepay = value;
                  },
                
                ),
                Customformfield(
                  labelText: applepaystr,
                  onChanged: (value) {
                    applepay = value;
                  },
                 
                ),
            CustomButton(
            backgroundColor: primaryColor,
            child: Text(continuestr
             ,
              style: TextStyle(fontSize: 22, color: Colors.white),
            ),
            onPressed: () {
              RouteGenerator.navigateToPage(
                          context, Routes.PayementRoute);
            },
          )
        ],
      ),
    );
  }
}
