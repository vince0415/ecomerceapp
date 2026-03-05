import 'package:flutter/material.dart';

class homeScreen extends StatelessWidget {
  const homeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
        AppBar(
        title: TextField(
          decoration: InputDecoration(
            filled: true,                
            fillColor: Colors.white, 
            hintText: 'Search products...',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(
                color: Colors.white,
              ),
            ),
          focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(
                color: Colors.white,
              ),
            ),
            prefixIcon: Icon(Icons.search),
        )
      ),
      automaticallyImplyLeading: false,
      actions: [
        Padding(padding: EdgeInsets.only(right: 10),child: IconButton(icon: Icon(Icons.shopping_cart), onPressed: () {})),
        IconButton(
          icon: Icon(Icons.menu),
          onPressed: () {
            // Navigate to cart screen
          },
        ),
        
      ],
      backgroundColor: Colors.pinkAccent,
    ),
      
        ],
      ),
    );
  }
}