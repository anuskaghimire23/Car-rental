import 'package:car_rental_system/core/utils/color_utils.dart';
import 'package:car_rental_system/core/utils/string_utils.dart';
import 'package:flutter/material.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: backgroundColor,
        title: const SafeArea(
          child: Column(
            children: [
              Text(
                locationstr,
                style: TextStyle(color: Colors.grey, fontSize: 15),
              ),
              Row(
                children: [
                  Icon(
                    Icons.location_on,
                    color: Colors.orange,
                    size: 30,
                  ),
                  Text(
                    countrystr,
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  )
                ],
              )
            ],
          ),
        ),
        actions: [
          IconButton(
              onPressed: () {},
              icon: Icon(
                Icons.notifications,
              ))
        ],
      ),
      body: Column(),
    );
  }
}
