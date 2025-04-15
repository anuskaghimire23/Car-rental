
import 'package:car_rental_system/wigets/custom_Textformfield.dart';
import 'package:flutter/material.dart';

class Searchpage extends StatelessWidget {
    final String query;
   Searchpage({super.key,required this.query});
  final TextEditingController searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
      return Scaffold(
      appBar: AppBar( toolbarHeight: 0, // hide the default AppBar space
        backgroundColor: Colors.white,
        elevation: 0,),

        body: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            children: [
            Customformfield(labelText: "search",
                prefixIcon: Icon(Icons.search),
               
               ),
               Row(
                children: [
                  Text("Search History",style: TextStyle(fontWeight: FontWeight.bold),)

                ],
               )
          
            ],
          ),
        ),
     
    );
  }
}
