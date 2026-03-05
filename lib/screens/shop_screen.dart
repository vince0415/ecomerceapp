import 'package:ecomerce_app/models/product.dart';
import 'package:ecomerce_app/screens/cart_screen.dart';
import 'package:flutter/material.dart';

class ShopScreen extends StatelessWidget {
  ShopScreen({super.key});
  final List<product> products = [
    product(
      id: "1",
      name: "Headphones",
      price: 59.99,
      image: "assets/images/headphones.jpg",
    ),

    product(
      id: "2",
      name: "Gaming Keyboard",
      price: 299.99,
      image: "assets/images/keyboard.jpg",
    ),
    product(
      id: "3",
      name: "Microphone Condenser",
      price: 199.99,
      image: "assets/images/microphone.jpg",
    ),
    product(
      id: "4",
      name: "Wireless Mouse",
      price: 49.99,
      image: "assets/images/mouse.jpg",
    ),
    product(
      id: "5",
      name: "Office Laptop",
      price: 899.99,
      image: "assets/images/laptop.jpg",
    ),
    product(
      id: "6",
      name: "Smartphone",
      price: 499.99,
      image: "assets/images/smartphone.jpg",
    ),
    product(
      id: "7",
      name: "Desktop Office",
      price: 1999.99,
      image: "assets/images/computerset.jpg",
    ),
    product(
      id: "8",
      name: "Gaming System unit",
      price: 14999.99,
      image: "assets/images/gamingsystemunit.jpg",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: TextField(
          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white,
            hintText: 'Search products...',
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(color: Colors.white),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(color: Colors.white),
            ),
            prefixIcon: Icon(Icons.search),
          ),
        ),
        automaticallyImplyLeading: false,
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 10),
            child: IconButton(
              icon: Icon(Icons.shopping_cart),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => CartScreen()),
                );
              },
            ),
          ),
          IconButton(
            icon: Icon(Icons.menu),
            onPressed: () {
              // Navigate to cart screen
            },
          ),
        ],
        backgroundColor: Colors.pinkAccent,
      ),
      body: GridView.builder(
        itemCount: products.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
        ),
        itemBuilder: (context, index) {
          final product = products[index];
          return Card(
            child: Column(
              children: [
                Expanded(
                  child: Image.asset(product.image, fit: BoxFit.contain),
                ),
                Text(
                  product.name,
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  "\$${product.price.toStringAsFixed(2)}",
                  style: TextStyle(color: Colors.green),
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: ElevatedButton(
                    onPressed: () {},
                    child: Text("Add to Cart"),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
