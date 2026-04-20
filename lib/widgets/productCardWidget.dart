import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class productCardWidget extends StatelessWidget {
  const productCardWidget({
    super.key,
    required this.image,
    required this.name,
    required this.rate,
    required this.rateCount,
    required this.price,
    required this.ontap,
    required this.icon,
  });
  final String image;
  final String name;
  final String rate;
  final String rateCount;
  final String price;
  final Function()? ontap;
  final Widget icon;

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Stack(
                children: [
                  Image.asset(
                    image,
                    height: 120,
                    fit: BoxFit.contain,
                    width: 146,
                  ),
                  Positioned(
                    bottom: 3,
                    right: 2,
                    child: GestureDetector(
                      onTap: ontap,
                      child: CircleAvatar(
                        radius: 20,
                        backgroundColor: Colors.white,
                        child: icon,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 10.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 10),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SvgPicture.asset('assets/images/Icons/star.svg'),
                    SizedBox(width: 5),
                    Text('$rate , $rateCount'),
                  ],
                ),
                SizedBox(height: 10),
                Text(
                  price,
                  style: TextStyle(fontWeight: FontWeight.w500, fontSize: 18),
                ),
                SizedBox(height: 10),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
