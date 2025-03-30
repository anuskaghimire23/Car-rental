
import 'package:car_rental_system/core/utils/color_utils.dart';
import 'package:car_rental_system/core/utils/route_const.dart';
import 'package:car_rental_system/core/utils/route_generator.dart';
import 'package:car_rental_system/core/utils/string_utils.dart';
import 'package:car_rental_system/wigets/custombutton.dart';

import 'package:flutter/material.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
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
  // List<Widget> widgetList = [
  //   Homepage(),
  //   HistoryPage(),
  //   ChatPage(),
  //   ProfilePage()
  // ];
  final List<Map<String, dynamic>> cars = [
    {
      'logo': 'assets/images/audi.png',
      'image': 'assets/images/audi_car.jpg',
      'name': 'Audi Q7 Quattro',
      'price': "\$128/day",
      // 'content':" 90L manual people",
      'isFavorited': false
    },
    {
      'logo': 'assets/images/mercedes.jpg',
      'image': 'assets/images/mercedes_car.jpg',
      'name': 'Mercedes-Benz....     ',
      'price': "\$88/day",
      // 'content':" 80L Manual people",
      'isFavorited': false
    },
    {
      'logo': 'assets/images/bmwlogo.jpg',
      'image': 'assets/images/bmw.jpg',
      'name': 'BMW....  ',
      'price': "\$128/day",
      // 'content':" 120L manual people",
      'isFavorited': false,
    },
    {
      'logo': 'assets/images/tesla.png',
      'image': 'assets/images/teslCar.jpg',
      'name': 'Tesla Model S',
      // 'content':" 350V Autopilot people",
      'price': "\$120/day",
      'isFavorited': false,
    },
    {
      'logo': 'assets/images/audi.png',
      'image': 'assets/images/audi_car.jpg',
      'name': 'Audi Q7 Quattro',
      'price': "\$128/day",
      // 'content':" 90L manual people",
      'isFavorited': false
    },
    {
      'logo': 'assets/images/bmwlogo.jpg',
      'image': 'assets/images/bmw.jpg',
      'name': 'BMW....  ',
      'price': "\$128/day",
      // 'content':" 120L manual people",
      'isFavorited': false,
    },
  ];

  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: backgroundColor,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(Location, style: TextStyle(color: Colors.grey, fontSize: 14)),
            Row(
              children: [
                Icon(Icons.location_on, color: Colors.orange, size: 30),
                Text("country",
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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              decoration: InputDecoration(
                hintText: "hintText",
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
              "Topbrands",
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
                            padding: EdgeInsets.all(
                                5.0), // Padding for logo inside container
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
                  "popularcarstr",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                Text(
                  "seeAllstr",
                  style: TextStyle(fontSize: 20, color: primaryColor),
                )
              ],
            ),
            SizedBox(
              height: 370,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: cars.length,
                itemBuilder: (context, index) {
                  bool isFavorited = cars[index]['isFavorited'];
                  return Container(
                    width: 300, // Adjust width for each card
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
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                // Car Logo
                                Image.asset(
                                  cars[index]['logo']!,
                                  width: 50,
                                  height: 50,
                                  fit: BoxFit.contain,
                                ),
                                IconButton(
                                  icon: Icon(
                                    isFavorited
                                        ? Icons.favorite
                                        : Icons.favorite_border,
                                    color:
                                        isFavorited ? Colors.red : Colors.grey,
                                  ),
                                  iconSize:
                                      20, // Reduce icon size to fit better
                                  onPressed: () {
                                    setState(() {
                                      cars[index]['isFavorited'] = !isFavorited;
                                    });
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
                                    cars[index]['image']!,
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
                                            cars[index]['name']!,
                                            style: TextStyle(
                                                fontSize: 18,
                                                fontWeight: FontWeight.bold),
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                      ),
                                      Row(
                                        children: [
                                          Text("4.5"),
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
                                              setState(() {
                                                cars[index]['isFavorited'] =
                                                    !(cars[index]
                                                        ['isFavorited']);
                                              });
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
                                      Text("90L"),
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
                                        Expanded(child: Divider()),
                                      ],
                                    ),
                                  ),
                                  Expanded(
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceEvenly,
                                      children: [
                                        Text(
                                          cars[index]['price']!,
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
                                              "rentstr",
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
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: const Color.fromARGB(255, 244, 100, 4),
        unselectedItemColor: Colors.grey,
        currentIndex: _selectedIndex,
        onTap: (value) {
          setState(() {
            _selectedIndex = value;
          });
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.history), label: 'History'),
          BottomNavigationBarItem(
              icon: Icon(Icons.directions_car), label: 'Cars'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

class Brand {
  String? name, image;
  Brand({required this.image, required this.name});
}
