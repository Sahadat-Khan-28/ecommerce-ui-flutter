import 'package:ecommerce_app_ui/screens/home/widgets/item_category.dart';
import 'package:flutter/material.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 100,
        centerTitle: true,
        title: Text(
          "Categories",
          style: TextStyle(fontSize: 40, fontWeight: FontWeight.w300),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.only(top: 50),
        child: GridView.count(
          crossAxisCount: 3,
          children: [
            ItemCategory(
              title: "Beauty",
              image: "beauty.png",
              color: Colors.white24,
            ),
            ItemCategory(
              title: "Electronics",
              image: "electronics.png",
              color: Colors.pinkAccent,
            ),
            ItemCategory(
              title: "Fashion",
              image: "fashion.png",
              color: Colors.amberAccent,
            ),
            ItemCategory(
              title: "Grocery",
              image: "grocery.png",
              color: Colors.lightGreenAccent,
            ),
            ItemCategory(
              title: "Furniture",
              image: "furniture.png",
              color: Colors.deepOrange,
            ),
            ItemCategory(
              title: "Fitness",
              image: "fitness.png",
              color: Colors.purple,
            ),
            ItemCategory(
              title: "Medical",
              image: "medical.png",
              color: Colors.cyanAccent,
            ),
            ItemCategory(title: "Books", image: "book.png", color: Colors.grey),
            ItemCategory(title: "Pets", image: "pets.png", color: Colors.red),
            ItemCategory(
              title: "Baby",
              image: "baby.png",
              color: Colors.yellowAccent,
            ),
            ItemCategory(
              title: "Toys",
              image: "toy.png",
              color: Colors.deepPurple,
            ),
            ItemCategory(
              title: "Juelaries",
              image: "juelary.png",
              color: Colors.black,
            ),
          ],
        ),
      ),
    );
  }
}
