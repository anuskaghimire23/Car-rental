
import 'package:car_rental_system/Profilepage.dart';
import 'package:car_rental_system/carDetails.dart';
import 'package:car_rental_system/chatpage.dart';
import 'package:car_rental_system/core/utils/color_utils.dart';
import 'package:car_rental_system/core/utils/display_snackbar.dart';
import 'package:car_rental_system/core/utils/route_const.dart';
import 'package:car_rental_system/core/utils/route_generator.dart';
import 'package:car_rental_system/core/utils/string_utils.dart';
import 'package:car_rental_system/historypage.dart';
import 'package:car_rental_system/model/carModel.dart' as model;

import 'package:car_rental_system/wigets/custombutton.dart';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';



class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  List<model.Cardetails> carsList = [];

  bool loader = false;
  int _selectedIndex = 0;

  List<Brand> brandItems = [
    Brand(image: "assets/images/bmwlogo.jpg", name: "BMW"),
    Brand(image: "assets/images/audi.png", name: "Audi"),
    Brand(image: "assets/images/lexus.png", name: "Lexus"),
    Brand(image: "assets/images/ferrari.png", name: "Ferrari"),
    Brand(image: "assets/images/tesla.png", name: "Tesla"),
    Brand(image: "assets/images/mercedes.jpg", name: "Mercedes"),
    Brand(image: "assets/images/bmwlogo.jpg", name: "BMW"),
    Brand(image: "assets/images/ferrari.png", name: "Ferrari"),
  ];

  List<Widget> widgetList = [
    Homepage(),
    Historypage(),
    Chatpage(),
    Profilepage()
  ];

  final TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    fetchCarDetails();
  }

  void fetchCarDetails() {
    setState(() {
      loader = true;
    });

    FirebaseFirestore firestore = FirebaseFirestore.instance;

    firestore.collection("cars").get().then((value) {
      if (value.docs.isNotEmpty) {
        setState(() {
          carsList = value.docs
    .map((doc) => model.Cardetails.fromJson(doc.data()))
    .cast<model.Cardetails>()
    .toList();

          loader = false;
        });
      } else {
        setState(() {
          loader = false;
        });
        DisplaySnackbar.show(context, "No values");
      }
    }).catchError((e) {
      setState(() {
        loader = false;
      });
      DisplaySnackbar.show(context, e.toString());
    });
  }

  void addNewCar(Cardetails car) {
    Map<String, String> brandImages = {
      'BMW': 'assets/images/bmw.jpg',
      'Audi': 'assets/images/audi_car.jpg',
      'Lexus': 'assets/images/lexuscar.jpg',
      'Tesla': 'assets/images/teslaCar.jpg',
      'Ferrari': 'assets/images/ferrari.png',
      'Mercedes': 'assets/images/mercedes_car.jpg',
    };

    Map<String, String> brandLogos = {
      'BMW': 'assets/images/bmwlogo.jpg',
      'Audi': 'assets/images/audi.png',
      'Lexus': 'assets/images/lexus.png',
      'Tesla': 'assets/images/tesla.png',
      'Ferrari': 'assets/images/ferrari.png',
      'Mercedes': 'assets/images/mercedes.jpg',
    };

    ;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: backgroundColor,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(locationstr, style: TextStyle(color: Colors.grey, fontSize: 14)),
            Row(
              children: [
                Icon(Icons.location_on, color: Colors.orange, size: 30),
                Text(country,
                    style:
                        TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.notifications,
                color: Color.fromARGB(255, 124, 117, 114)),
            onPressed: () {},
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextField(
                controller: searchController,
                onTap: () {
                  // Navigate when the TextField is tapped
                  RouteGenerator.navigateToPage(
                    context,
                    Routes.searchRoute,
                  );
                },
                onSubmitted: (value) {
                  if (value.trim().isNotEmpty) {
                    // Navigate to search page and pass the search query as argument
                    RouteGenerator.navigateToPage(
                      context,
                      Routes.searchRoute,
                      arguments: value.trim(),
                    );
                  } else {
                    DisplaySnackbar.show(
                        context, "Please enter a car name to search");
                  }
                },
                decoration: InputDecoration(
                  hintText:
                     " hintText", // You can replace this with your hintText variable
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.0),
                    borderSide: BorderSide.none,
                  ),
                  fillColor: Colors.grey[200],
                  filled: true,
                ),
              ),
              SizedBox(height: 20),
              Text(
                Topbrands,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              SizedBox(
                height: 120,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: brandItems.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.only(left: 10),
                      child: Column(
                        children: [
                          Container(
                            width: 80,
                            height: 60,
                            decoration: BoxDecoration(
                              color: Color.fromARGB(255, 215, 215, 206),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Padding(
                              padding: EdgeInsets.all(5.0),
                              child: Image.asset(
                                brandItems[index].image ?? "",
                                fit: BoxFit.contain,
                              ),
                            ),
                          ),
                          SizedBox(height: 5),
                          Text(
                            brandItems[index].name ?? "Invalid",
                            style: TextStyle(
                                fontSize: 14, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    popularcarstr,
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    seeAllstr,
                    style: TextStyle(fontSize: 20, color: primaryColor),
                  )
                ],
              ),
              SizedBox(
                height: 370,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: carsList.length,
                  itemBuilder: (context, index) {
                    bool isFavorited = true;
                    String ratings = carsList[index].ratings?? "4.5";
                    String fuelCapacity =
                        carsList[index].fuelCapacity ?? "Unknown";
                    return Container(
                      width: 300,
                      margin: EdgeInsets.only(right: 10),
                      child: Card(
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
                        elevation: 5,
                        child: Padding(
                          padding: EdgeInsets.all(10),
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Image.asset(
                                    // carsList[index]['logo']!,
                                    "assets/images/bmwlogo.jpg",
                                    width: 50,
                                    height: 50,
                                    fit: BoxFit.contain,
                                  ),
                                  IconButton(
                                    icon: Icon(
                                      isFavorited
                                          ? Icons.favorite
                                          : Icons.favorite_border,
                                      color: isFavorited
                                          ? Colors.red
                                          : Colors.grey,
                                    ),
                                    iconSize: 20,
                                    onPressed: () {
                                      // setState(() {
                                      //   carsList[index]['isFavorited'] = !isFavorited;
                                      // });
                                    },
                                  ),
                                ],
                              ),
                              SizedBox(height: 10),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SizedBox(height: 5),
                                    Image.asset(
                                      // carsList[index]['image']!,
                                      "assets/images/bmw.jpg",
                                      height: 100,
                                      width: double.infinity,
                                      fit: BoxFit.cover,
                                    ),
                                    SizedBox(height: 10),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Expanded(
                                          child: Center(
                                            child: Text(
                                              carsList[index].name!,
                                              style: TextStyle(
                                                  fontSize: 18,
                                                  fontWeight: FontWeight.bold),
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                        ),
                                        Row(
                                          children: [
                                            Text(ratings.toString()),
                                            IconButton(
                                              icon: Icon(
                                                isFavorited
                                                    ? Icons.star
                                                    : Icons.star_border,
                                                color: isFavorited
                                                    ? Colors.yellow
                                                    : Colors.grey,
                                              ),
                                              onPressed: () {
                                                // setState(() {
                                                //   carsList[index]['isFavorited'] =
                                                //       !(carsList[index]['isFavorited']);
                                                // });
                                              },
                                            ),
                                          ],
                                        )
                                      ],
                                    ),
                                    SizedBox(height: 5),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceEvenly,
                                      children: [
                                        Icon(Icons.local_gas_station_sharp),
                                        Text("$fuelCapacity L"),
                                        Icon(Icons.directions_car),
                                        Text("Manual"),
                                        Icon(Icons.people_outline_outlined),
                                        Text("people"),
                                      ],
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Row(
                                        children: const [
                                          Expanded(child: Divider())
                                        ],
                                      ),
                                    ),
                                    Expanded(
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceEvenly,
                                        children: [
                                          Text(
                                            carsList[index].price!,
                                            style: TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.bold),
                                          ),
                                          SizedBox(
                                            width: MediaQuery.of(context)
                                                    .size
                                                    .width *
                                                0.5,
                                            child: CustomButton(
                                              backgroundColor: primaryColor,
                                              child: Text(
                                                rentstr,
                                                style: TextStyle(
                                                    fontSize: 22,
                                                    color: Colors.white),
                                              ),
                                              onPressed: () {
                                                RouteGenerator.navigateToPage(
                                                    context,
                                                    Routes.carDetailsRoute);
                                              },
                                            ),
                                          )
                                        ],
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      // bottomNavigationBar: BottomNavigationBar(
      //   selectedItemColor: const Color.fromARGB(255, 244, 100, 4),
      //   unselectedItemColor: Colors.grey,
      //   currentIndex: _selectedIndex,
      //   onTap: (value) {
      //     setState(() {
      //       _selectedIndex = value;
      //     });
      //   },
      //   items: const [
      //     BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
      //     BottomNavigationBarItem(icon: Icon(Icons.history), label: 'History'),
      //     BottomNavigationBarItem(icon: Icon(Icons.directions_car), label: 'Cars'),
      //     BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
      //   ],
      // ),
      // floatingActionButton: FloatingActionButton(
      //   onPressed: () {
      //     Navigator.push(
      //       context,
      //       MaterialPageRoute(
      //         builder: (context) => AddCarForm(onCarAdded: addNewCar),
      //       ),
      //     );
      //   },
      //   child: const Icon(Icons.add),
      // ),
    );
  }
}

// 👇 This stays OUTSIDE
class Brand {
  String? name, image;
  Brand({required this.image, required this.name});
}

