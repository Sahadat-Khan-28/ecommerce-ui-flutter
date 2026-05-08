import 'package:ecommerce_app_ui/screens/categories/categories_screen.dart';
import 'package:ecommerce_app_ui/screens/home/widgets/item_banner.dart';
import 'package:ecommerce_app_ui/screens/home/widgets/item_category.dart';
import 'package:ecommerce_app_ui/screens/home/widgets/item_product.dart';
import 'package:ecommerce_app_ui/screens/products/product_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<String> bannners = [
    "assets/images/banner1.webp",
    "assets/images/banner2.jpg",
    "assets/images/banner3.jpg",
  ];
  int currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.all(10),
          child: Image(image: AssetImage("assets/icons/app_logo.png")),
        ),
        title: Text("E-commerce App"),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 15),
            child: Badge(
              label: Text("10"),
              child: Icon(CupertinoIcons.bell, size: 28),
            ),
          ),
        ],
      ),

      body: ListView(
        children: [
          // Search Box
          Card(
            margin: EdgeInsets.all(15),
            child: TextField(
              decoration: InputDecoration(
                prefixIcon: Icon(CupertinoIcons.search),
                prefixIconColor: Colors.grey,
                suffixIcon: Icon(Icons.filter_list),
                suffixIconColor: Colors.grey,
                hintText: "Search",
                hintStyle: TextStyle(fontWeight: FontWeight.w300),
                border: InputBorder.none,
                contentPadding: EdgeInsets.all(15),
              ),
            ),
          ),
          // Banners
          SizedBox(
            height: 150,
            child: PageView(
              onPageChanged: (value) {
                setState(() {
                  currentIndex = value;
                });
              },
              children: [
                for (String banner in bannners) ItemBanner(images: banner),
              ],
            ),
          ),
          SizedBox(
            height: 30,
            child: Row(
              spacing: 10,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (int index = 0; index < bannners.length; index++)
                  AnimatedContainer(
                    duration: Duration(milliseconds: 300),
                    height: currentIndex == index ? 12 : 8,
                    width: currentIndex == index ? 12 : 8,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: currentIndex == index
                          ? Colors.grey
                          : Colors.grey.shade400,
                    ),
                  ),
              ],
            ),
          ),
          // Categories
          ListTile(
            title: Text("Categories"),
            trailing: GestureDetector(
              onTap: () {
                setState(() {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => CategoriesScreen()),
                  );
                });
              },
              child: Text(
                "Show All",
                style: TextStyle(color: Colors.indigoAccent),
              ),
            ),
          ),
          SizedBox(
            height: 100,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.all(5),
              children: [
                ItemCategory(
                  title: "Beauty",
                  image: "beauty.png",
                  color: Colors.lime,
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
                ItemCategory(
                  title: "Books",
                  image: "book.png",
                  color: Colors.grey,
                ),
                ItemCategory(
                  title: "Pets",
                  image: "pets.png",
                  color: Colors.red,
                ),
                ItemCategory(
                  title: "Baby",
                  image: "baby.png",
                  color: Colors.yellowAccent,
                ),
              ],
            ),
          ),
          // Products
          ListTile(
            title: Text("Products"),
            trailing: GestureDetector(
              onTap: () {
                setState(() {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => ProductScreen()),
                  );
                });
              },
              child: Text(
                "Show All",
                style: TextStyle(color: Colors.indigoAccent),
              ),
            ),
          ),
          GridView.count(
            padding: EdgeInsets.symmetric(horizontal: 15),
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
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
            ],
          ),
        ],
      ),
    );
  }
}
