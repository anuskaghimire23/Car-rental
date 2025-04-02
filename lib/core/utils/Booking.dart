
import 'package:car_rental_system/core/utils/color_utils.dart';
import 'package:car_rental_system/core/utils/route_const.dart';
import 'package:car_rental_system/core/utils/route_generator.dart';
import 'package:car_rental_system/core/utils/string_utils.dart';
import 'package:car_rental_system/wigets/custombutton.dart';
import 'package:flutter/material.dart';

class Booking extends StatefulWidget {
  const Booking({super.key});

  @override
  State<Booking> createState() => _BookingState();
}

class _BookingState extends State<Booking> {
  bool isInsuranceChecked = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: IconButton(
            onPressed: () => Navigator.pop(context),
            icon: Icon(Icons.arrow_back)),
        title: Text(
          booking,
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset("assets/images/Car.png"),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              pickupstr,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            
          ),
          Row(
            children: [
              Text(
                insurance,
                style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
              )
            ],
          ),
          Row(
            children: [
              Checkbox(
                  value: isInsuranceChecked,
                  onChanged: (value) {
                    setState(() {
                      isInsuranceChecked = value!;
                    });
                  }),
              Text(
                txt,
                style: TextStyle(fontSize: 16),
              )
            ],
          ),
          CustomButton(
            backgroundColor: primaryColor,
            child: Text(continuestr
             ,
              style: TextStyle(fontSize: 22, color: Colors.white),
            ),
            onPressed: () {
              RouteGenerator.navigateToPage(
                          context, Routes.DateSelectionRoute);
            },
          )
        ],
      ),
    );
  }
}

