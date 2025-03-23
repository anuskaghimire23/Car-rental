
import 'package:car_rental_system/core/utils/color_utils.dart';
import 'package:car_rental_system/core/utils/route_const.dart';
import 'package:car_rental_system/core/utils/route_generator.dart';
import 'package:car_rental_system/core/utils/string_utils.dart';
import 'package:car_rental_system/wigets/custombutton.dart';
import 'package:flutter/material.dart';

class Onboarding extends StatefulWidget {
  const Onboarding({super.key});

  @override
  State<Onboarding> createState() => _OnboardingState();
}

class _OnboardingState extends State<Onboarding> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              children: [
                Center(
                    child: Image.asset(
                  "assets/images/onboarding.png",
                  height: 300,
                  fit: BoxFit.cover,
                )),
                Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: const Text(
                    titlestr,
                    style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: secondaryColor),
                  ),
                ),
                Container(color: Colors.black.withOpacity(0.2),),
                const Padding(
                  padding: EdgeInsets.all(2.0),
                  child: Text(perfectstr,style: TextStyle(
                    fontSize: 16,
                                color: Color.fromARGB(255, 99, 96, 96)
                  ),),
                ),
                Expanded(child: SizedBox()),
                SizedBox(
                  width: double.infinity,
                  height: 90,
                  child: CustomButton(
                    backgroundColor: primaryColor,
                   child:  const Text(
                              Registerstr,
                              style: TextStyle(fontSize: 22, color: Colors.white),
                            ),
                            onPressed: (){
                                 RouteGenerator.navigateToPage(
                                  context, Routes.signupRoute);
                            },
                  ),
                ),
                Padding(
                        padding: const EdgeInsets.all(20),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(Alreadystr,style: TextStyle(fontSize: 15),),
                            GestureDetector(
                                onTap: () {
                                  RouteGenerator.navigateToPage(
                                      context, Routes.loginRoute);
                                },
                                child: const Text(
                                  loginstr,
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
                          
              ],
            ),
          ),
        ),
      ),
    );
  }
}

  
