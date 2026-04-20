import 'package:flutter/material.dart';
import 'package:fruits/model/categoryModel.dart';

class CategoryItemModel extends StatelessWidget {
  final Categorymodel item;
  const CategoryItemModel({super.key, required this.item});

  

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 12.0),
      child: Column(
        children: [
          Container(
            width: 70,
            height: 70,
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              shape: BoxShape.circle,
            ),
            child: Image.asset(item.image, width: 43),
          ),
          SizedBox(height: 15),
          Text(
            item.name,
            style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
