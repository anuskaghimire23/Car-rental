
import 'package:car_rental_system/core/utils/color_utils.dart';
import 'package:car_rental_system/core/utils/route_const.dart';
import 'package:car_rental_system/core/utils/route_generator.dart';
import 'package:car_rental_system/core/utils/string_utils.dart';
import 'package:car_rental_system/wigets/custom_Textformfield.dart';
import 'package:car_rental_system/wigets/custombutton.dart';
import 'package:car_rental_system/wigets/customdropdown.dart';
import 'package:flutter/material.dart';

class Billing extends StatefulWidget {
  const Billing({super.key});

  @override
  State<Billing> createState() => _BillingState();
}

class _BillingState extends State<Billing> {
  String? name, email, address, country, gender;
  List<String> countrylist = ["Nepal", "USA", "Austrilia", "Canada"];
  List<String> genderlist = ["Male", "Female", "Other"];

  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          leading: IconButton(
              onPressed: () => Navigator.pop(context),
              icon: Icon(Icons.arrow_back)),
          title: Text(
            billstr,
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
        ),
        body: Form(
          child: Column(
              key: _formKey,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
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
                  labelText: addressstr,
                  onChanged: (value) {
                    address = value;
                  },
                  validator: (value) {
                    return value!.isEmpty ? addressvalidation : null;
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
                CustomDropDown(
                  labelText: country,
                  items: countrylist,
                  validator: (value) {
                    if (value == null) {
                      return countryvalidation;
                    }
                    return null;
                  },
                  onChanged: (value) {
                    country = value;
                  },
                ),
                CustomDropDown(
                  labelText: gender,
                  items: genderlist,
                  validator: (value) {
                    if (value == null) {
                      return gendervalidation;
                    }
                    return null;
                  },
                  onChanged: (value) {
                    gender = value;
                  },
                ),
                CustomButton(
                  backgroundColor: primaryColor,
                  child: Text(
                    continuestr,
                    style: TextStyle(fontSize: 22, color: Colors.white),
                  ),
                  onPressed: () {
                    RouteGenerator.navigateToPage(
                        context, Routes.PayementRoute);
                  },
                )
              ]),
        ));
  }
}

