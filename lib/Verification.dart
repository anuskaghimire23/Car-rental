import 'package:car_rental_system/core/utils/color_utils.dart';
import 'package:car_rental_system/core/utils/route_const.dart';
import 'package:car_rental_system/core/utils/route_generator.dart';
import 'package:car_rental_system/core/utils/string_utils.dart';
import 'package:car_rental_system/wigets/custombutton.dart';
import 'package:flutter/material.dart';

class Verification extends StatefulWidget {
  const Verification({super.key});

  @override
  State<Verification> createState() => _VerificationState();
}

class _VerificationState extends State<Verification> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(verifystr,
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold
            ),),

            Row(
              children: [
               Padding(
                 padding: const EdgeInsets.all(15.0),
                 child: Container(
                  height: 80,
                  width: 80,
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey),
                    borderRadius: BorderRadius.circular(5)
                  ),
                  child: Text("")
                               ),
               ),
              Padding(
                padding: const EdgeInsets.all(15.0),
                child: Container(
                  height: 80,
                   width: 80,
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey),
                    borderRadius: BorderRadius.circular(5)
                  ),
                  child: Text("")
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(15.0),
                child: Container(
                  height: 80,
                   width: 80,
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey),
                    borderRadius: BorderRadius.circular(5)
                  ),
                  child: Text("")
                ),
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
            Padding(
                        padding: const EdgeInsets.all(20),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(otpstr,style: TextStyle(fontSize: 15),),
                            GestureDetector(
                                onTap: () {
                                  RouteGenerator.navigateToPage(
                                      context, Routes.VerificationRoute);
                                },
                                child: const Text(
                                  resendstr,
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
                      SizedBox(height: 20),
                      CustomButton(
                    backgroundColor: primaryColor,
                   child:  const Text(
                              verifystr,
                              style: TextStyle(fontSize: 22, color: Colors.white),
                            ),
                            onPressed: (){
                                 RouteGenerator.navigateToPage(
                                  context, Routes.ResetRoute);
                            },
                  ),
                      
          ],
        ),
      ),
    );
  }
}