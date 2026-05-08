import 'package:ecommerce_app_ui/screens/home/widgets/item_product.dart';
import 'package:flutter/material.dart';

class ProductScreen extends StatelessWidget {
  const ProductScreen({super.key});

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
      body: GridView.count(
        padding: EdgeInsets.symmetric(horizontal: 15),
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        crossAxisCount: 2,
        children: [
          ItemProduct(
            title: "Noise cancellation with deep bass sound",
            image: "product1.jpg",
            price: "49",
          ),
          ItemProduct(
            title: "Fitness tracking and heart rate monitor",
            image: "product2.webp",
            price: "79",
          ),
          ItemProduct(
            title: "Vitamin C brightening skincare serum",
            image: "product3.webp",
            price: "18",
          ),
          ItemProduct(
            title: "Lightweight foldable stroller for babies",
            image: "product4.webp",
            price: "120",
          ),
          ItemProduct(
            title: "RGB ergonomic high-speed gaming mouse",
            image: "product5.webp",
            price: "35",
          ),
          ItemProduct(
            title: "Automatic coffee machine with timer",
            image: "product6.jpeg",
            price: "65",
          ),
          ItemProduct(
            title: "Automatic coffee machine with timer",
            image: "product7.webp",
            price: "65",
          ),
          ItemProduct(
            title: "Automatic coffee machine with timer",
            image: "product8.webp",
            price: "65",
          ),
          ItemProduct(
            title: "Automatic coffee machine with timer",
            image: "product9.webp",
            price: "65",
          ),
          ItemProduct(
            title: "Automatic coffee machine with timer",
            image: "product10.webp",
            price: "65",
          ),
        ],
      ),
    );
  }
}
