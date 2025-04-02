import 'package:car_rental_system/core/utils/color_utils.dart';
import 'package:car_rental_system/core/utils/route_const.dart';
import 'package:car_rental_system/core/utils/route_generator.dart';
import 'package:car_rental_system/core/utils/string_utils.dart';

import 'package:car_rental_system/wigets/custombutton.dart';
import 'package:flutter/material.dart';

class Cardetails extends StatefulWidget {
  const Cardetails({super.key});

  @override
  State<Cardetails> createState() => _CardetailsState();
}

class _CardetailsState extends State<Cardetails> {
  bool isFavorited = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor:Colors.white,
      appBar: AppBar(
        backgroundColor:Colors.white,
        title: Text("cardetail",style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold)),
        leading: IconButton(
            onPressed: () => Navigator.pop(context),
            icon: Icon(Icons.arrow_back)),
        actions: [
          IconButton( icon:Icon(Icons.favorite,color: Colors.red,
          ),
          iconSize: 30,
          
          onPressed: () {
            
          },),
          
          // IconButton(
          //   icon: Icon(
          //     isFavorited ? Icons.favorite : Icons.favorite_border,
          //     color: isFavorited ? Colors.red : Colors.grey,
          //   ),
          //   iconSize: 40,
          //   onPressed: () {
          //     setState(() {
          //       isFavorited = !isFavorited;
          //     });
          //   },
          // )
        ],
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            
            children: [
              Center(
                child: Row(
                  children: [
                    Image.network(
                        "https://imgd.aeplcdn.com/1920x1080/cw/ec/31252/Audi-A5-Right-Front-Three-Quarter-165509.jpg?wm=0&q=80&q=80",
                        height: 200),
                  ],
                ),
              ),
              Row(
                children: [
                  Text(
                    "Audi Q7 50 Quattro",
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                  ),
                  Spacer(),
                  Text(
                    "4.5",
                    style: TextStyle(fontSize: 17),
                  ),
                  IconButton(
                    onPressed: () {},
                    icon: Icon(
                      Icons.star,
                      color: Colors.amber,
                    ),
                    iconSize: 40,
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [Text("Audi", style: TextStyle(fontSize: 25))],
                ),
              ),
              Row(
                children: [
                  CircleAvatar(
                    backgroundImage: NetworkImage(
                        'https://cdn.create.vista.com/api/media/medium/168580868/stock-photo-thoughtful-businessman-at-workplace?token='),
                  ),
                  SizedBox(width: 15),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Jenny Doe',
                          style:
                              TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                      Text('Owner',
                          style: TextStyle(fontSize: 14, color: Colors.grey)),
                    ],
                  ),
                  Spacer(),
                  IconButton(
                    icon: Icon(
                      Icons.message,
                      color: Colors.orange,
                    ),
                    iconSize: 30,
                    onPressed: () {},
                  ),
                  IconButton(
                    icon: Icon(
                      Icons.phone_outlined,
                      color: Colors.orange,
                    ),
                    iconSize: 30,
                    onPressed: () {},
                  ),
                ],
              ),
              const Row(
                children: [
                  Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Text(
                     " Description",
                      style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
              const Padding(
                padding: EdgeInsets.all(6.0),
                child: Column(
                  children: [
                    Text(
                      "The Audi Q7 50 Quattro is a luxurious and powerful SUV, perfect for city drives and long road trips. With its spacious interior, advanced technology, and smooth handling, it offers both comfort and performance.",
                      style: TextStyle(fontSize: 16, ),
                    )
                  ],
                ),
              ),
              const Padding(
                padding: EdgeInsets.all(10.0),
                child: Row(
                  children: [
                    Expanded(child: Divider()),
                  ],
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  const Column(
                    children: [
                    Text(
                  "Price\n\$88/day",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                    
                    ],
                  ),
                  SizedBox(
                    width: MediaQuery.of(context).size.width * 0.5,
                    child: CustomButton(
                      backgroundColor: primaryColor,
                      child: Text(
                        "rentstr",
                        style: TextStyle(fontSize: 22, color: Colors.white),
                      ),
                      // onPressed: () {
                      //   RouteGenerator.navigateToPage(context, Routes.bookingRoute);
                      // },
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
      
    );
  }
}
