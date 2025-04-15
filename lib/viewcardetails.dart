import 'package:car_rental_system/core/utils/dialogBox.dart';
import 'package:car_rental_system/core/utils/route_const.dart';
import 'package:car_rental_system/core/utils/route_generator.dart';
import 'package:car_rental_system/core/utils/string_utils.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Main Widget Class for Viewing Car Details
class ViewCarDetailsPage extends StatefulWidget {
  const ViewCarDetailsPage({super.key});

  @override
  State<ViewCarDetailsPage> createState() => _ViewCarDetailsPageState();
}

class _ViewCarDetailsPageState extends State<ViewCarDetailsPage> {
  List<CarDetails> carsList = []; // List of car details
  bool loader = false; // To show loader during fetch

  @override
  void initState() {
    super.initState();
    fetchCarDetails(); // Fetch car data on initialization
  }

  // Function to fetch car details from Firestore
  fetchCarDetails() {
    setState(() {
      loader = true;
    });

    FirebaseFirestore firestore = FirebaseFirestore.instance;

    firestore.collection("cars").get().then((value) {
      if (value.docs.isNotEmpty) {
        setState(() {
          carsList = value.docs
              .map((doc) => CarDetails.fromJson(doc.data()))
              .toList();
        });
      } else {
        setState(() {
          carsList = List.empty();
        });
      }
      setState(() {
        loader = false;
      });
    }).catchError((e) {
      print("Error fetching cars: $e");
      setState(() {
        loader = false;
      });
    });
  }

  // Function to render car cards
  Widget buildCarCard(CarDetails car) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      elevation: 5,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                car.image ??
                    'https://hips.hearstapps.com/hmg-prod/images/2025-tesla-model-s-1-672d42e172407.jpg?crop=0.465xw:0.466xh;0.285xw,0.361xh&resize=1200:*', // Default placeholder
                height: 180,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(height: 10),

            // Car Name and Brand
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(car.name ?? 'Unknown Name',
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold)),
                Text(car.brand ?? 'Unknown Brand',
                    style: const TextStyle(color: Colors.grey)),
              ],
            ),

            const SizedBox(height: 10),

            // Car details: fuel, seats, type, price
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                detailIconText(Icons.local_gas_station, "Fuel",
                    car.fuelCapacity?.toString() ?? '0'),
                detailIconText(
                    Icons.event_seat, "Seats", car.seat?.toString() ?? '0'),
              ],
            ),

            const SizedBox(height: 5),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                detailIconText(
                    Icons.settings, "Type", car.transmission ?? 'Unknown'),
                detailIconText(
                    Icons.currency_rupee, "Price", car.price?.toString() ?? '0'),
              ],
            ),

            const SizedBox(height: 10),

            // Owner details
            Row(
              children: [
                CircleAvatar(
                  backgroundImage: NetworkImage(car.ownerImage ??
                      'https://www.w3schools.com/howto/img_avatar.png'),
                  radius: 20,
                ),
                const SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(car.owner ?? 'Unknown Owner',
                        style: const TextStyle(fontWeight: FontWeight.bold)),
                    Text("Registered: ${car.registered ?? 'N/A'}",
                        style: const TextStyle(color: Colors.grey)),
                  ],
                )
              ],
            ),

            const SizedBox(height: 10),

            // Action buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                IconButton(
                    onPressed: () {}, 
                    icon: const Icon(Icons.edit, color: Colors.blue)),

                    IconButton(
  onPressed: () {
    DialogBox.showConfirmBox(
      context: context,
      title: deletestr, // Title for dialog
      message: deleteConfirmStr, // Message for dialog
      onCancelPressed: () {
        // Action when Cancel button is pressed (e.g., close dialog)
        Navigator.of(context).pop();
      },
      onOkPressed: () async {
        try {
          SharedPreferences prefs = await SharedPreferences.getInstance();
          prefs.remove("car_key");

          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Car deleted successfully!')),
          );

        } catch (e) {
          
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Error deleting car!')),
          );
        }
      },
    );
  },
  icon: const Icon(Icons.delete, color: Colors.red),
)

              
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Helper method for icons with labels
  Widget detailIconText(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, color: Colors.orange, size: 20),
        const SizedBox(width: 5),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
            Text(value),
          ],
        ),
      ],
    );
  }

  // Main UI build method
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("View Car Details"),
        leading: const BackButton(),
      ),
      body: loader
          ? const Center(child: CircularProgressIndicator())
          : carsList.isEmpty
              ? const Center(child: Text("No cars available"))
              : Column(
                  children: [
                    // Search bar
                    Padding(
                      padding: const EdgeInsets.all(15.0),
                      child: TextFormField(
                        decoration: const InputDecoration(
                          hintText: "Search car...",
                          prefixIcon: Icon(Icons.search),
                          border: OutlineInputBorder(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(12))),
                        ),
                      ),
                    ),

                    // Car list
                    Expanded(
                      child: ListView.builder(
                        itemCount: carsList.length,
                        itemBuilder: (context, index) {
                          return buildCarCard(carsList[index]);
                        },
                      ),
                    )
                  ],
                ),
    );
  }
}

// Model Class for Car Details
class CarDetails {
  String? name, brand, image, owner, ownerImage, transmission, registered;
  int? fuelCapacity, seat, price;

  CarDetails(
      {this.name,
      this.brand,
      this.image,
      this.owner,
      this.ownerImage,
      this.transmission,
      this.registered,
      this.fuelCapacity,
      this.seat,
      this.price});

  factory CarDetails.fromJson(Map<String, dynamic> json) {
    return CarDetails(
      name: json['name'],
      brand: json['brand'],
      image: json['image'],
      owner: json['owner'],
      ownerImage: json['ownerImage'],
      transmission: json['transmission'],
      registered: json['registered'],
      fuelCapacity: json['fuelCapacity'] is int
          ? json['fuelCapacity']
          : int.tryParse(json['fuelCapacity']?.toString() ?? '0'),
      seat: json['seat'] is int
          ? json['seat']
          : int.tryParse(json['seat']?.toString() ?? '0'),
      price: json['price'] is int
          ? json['price']
          : int.tryParse(json['price']?.toString() ?? '0'),
    );
  }
}

