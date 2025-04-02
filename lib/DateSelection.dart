
import 'package:car_rental_system/core/utils/route_const.dart';
import 'package:car_rental_system/core/utils/route_generator.dart';
import 'package:car_rental_system/core/utils/string_utils.dart';
import 'package:car_rental_system/wigets/custombutton.dart';
import 'package:flutter/material.dart';

class DateSelection extends StatefulWidget {
  const DateSelection({super.key});

  @override
  State<DateSelection> createState() => _DateSelectionState();
}

class _DateSelectionState extends State<DateSelection> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: Center(
            child: const Text(
                    booking,
                    style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                  ),
          )),
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          
          children: [
            Image.asset("assets/images/Car.png"),
             Text(
                pickupstr,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            Text(dateselect,style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),),
            CalendarDatePicker(
              initialDate: DateTime.now(),
              firstDate: DateTime.now(),
              lastDate: DateTime(2030),
              onDateChanged: (date) {},
            ),
            CustomButton(
              onPressed: () {
                RouteGenerator.navigateToPage(context, Routes.BillingRoute);
              },
              child: const Text(continuestr),
            ),
          ],
        ),
      ),
    );
  }
}
