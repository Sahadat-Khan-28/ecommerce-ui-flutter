import 'package:flutter/cupertino.dart';

class ItemBanner extends StatelessWidget {
  final String images;
  const ItemBanner({super.key, required this.images});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 150,
      margin: EdgeInsets.symmetric(horizontal: 15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        image: DecorationImage(
          fit: BoxFit.cover,
          image: AssetImage(images),
        ),
      ),
    );
  }
}
