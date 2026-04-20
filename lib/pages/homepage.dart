import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fruits/model/Appcolor.dart';
import 'package:fruits/model/categoryModel.dart';
import 'package:fruits/model/productmodel.dart';
import 'package:fruits/widgets/categoryItemWidget.dart';
import 'package:fruits/widgets/productCardWidget.dart';
import 'package:google_fonts/google_fonts.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  final List<String> image = [
    'assets/images/sliders/Property 1=Default.png',
    'assets/images/sliders/Slider 2.png',
    'assets/images/sliders/Slider 3.png',
  ];

  final List<Categorymodel> category = [
    Categorymodel(name: 'Fruits', image: 'assets/images/category/image 38.png'),
    Categorymodel(
      name: 'Milk & Egg',
      image: 'assets/images/category/Frame 403.png',
    ),
    Categorymodel(
      name: 'Laundry',
      image: 'assets/images/category/Frame 404.png',
    ),
    Categorymodel(
      name: 'Beverages',
      image: 'assets/images/category/Frame 406.png',
    ),
    Categorymodel(
      name: 'Vegetables',
      image: "assets/images/category/image 36.png",
    ),
  ];

  final List<Productmodel> product = [
    Productmodel(
      image: 'assets/images/fruits/image 44.png',
      productName: 'Banana',
      productPrice: '\$ 3.99',
      productRate: '4.8',
      productRateCount: '(287)',
    ),
    Productmodel(
      image: 'assets/images/fruits/image 42.png',
      productName: 'Pepper',
      productPrice: '\$ 2.99',
      productRate: '4.9',
      productRateCount: '(387)',
    ),
    Productmodel(
      image:
          'assets/images/fruits/547235828bb14e118bce543d75f979cd88b64555.png',
      productName: 'Orange',
      productPrice: '\$ 1.99',
      productRate: '4.5',
      productRateCount: '(487)',
    ),
  ];

  List basketList = [];
  void toggleSwitch(Productmodel product) {
    setState(() {
      if (basketList.contains(product)) {
        basketList.remove(product);
      } else {
        basketList.add(product);
      }
    });
  }

  bool isSelected(Productmodel product) => basketList.contains(product);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        /* to remove the default space for leading icon
        // leading: SizedBox.shrink(),
         leadingWidth: 0,
         */

        // another method more simple (better)
        automaticallyImplyLeading: false,
        title: Row(
          children: [
            SvgPicture.asset(
              'assets/images/Icons/bike.svg',
              width: 24,
              height: 24,
            ),
            SizedBox(width: 10),
            Text('61 Hopper street..', style: TextStyle(fontSize: 16)),
            SizedBox(width: 10),
            Icon(Icons.arrow_drop_down_outlined, size: 30),
            // take empty space between elements
            Spacer(),
            SvgPicture.asset('assets/images/Icons/mart.svg'),
          ],
        ),
      ),
      body: Column(
        children: [
          CarouselSlider.builder(
            itemCount: image.length,
            itemBuilder:
                (BuildContext context, int itemIndex, int pageViewIndex) =>
                    Image.asset(image[itemIndex]),
            options: CarouselOptions(
              height: 170,
              viewportFraction: 0.8,
              autoPlay: true,
              autoPlayInterval: Duration(seconds: 4),
              autoPlayAnimationDuration: Duration(seconds: 4),
              enlargeCenterPage: true,
              autoPlayCurve: Curves.linear,
            ),
          ),
          SizedBox(height: 15),
          // SingleChildScrollView(
          //   scrollDirection: Axis.horizontal,
          //   child: Row(

          /* 
          “It builds all widgets at once. 
          and its a problem of we have many widgets
          */

          //     children: List.generate(category.length, (index) {
          //       return Padding(
          //         padding: EdgeInsets.symmetric(horizontal: 12.0),
          //         child: Column(
          //           children: [
          //             Container(
          //               width: 70,
          //               height: 70,
          //               decoration: BoxDecoration(
          //                 color: Colors.grey.shade200,
          //                 shape: BoxShape.circle,
          //               ),
          //               child: Image.asset(category[index].image, width: 43),
          //             ),
          //             SizedBox(height: 15),
          //             Text(
          //               category[index].name,
          //               style: TextStyle(
          //                 fontSize: 12,
          //                 fontWeight: FontWeight.bold,
          //               ),
          //             ),
          //           ],
          //         ),
          //       );
          //     }),
          //   ),
          // ),
          SizedBox(
            height: 110,
            // lazy loading (just build the widgets showed on screen)
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: category.length,
              itemBuilder: (context, index) {
                final Categorymodel item = category[index];
                return CategoryItemModel(item: item);
              },
            ),
          ),
          SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 22.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Fruits",
                  style: GoogleFonts.inter(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  "See all",
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Appcolor.primary,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 5),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: List.generate(product.length, (index) {
                final item = product[index];

                return productCardWidget(
                  image: item.image,
                  name: item.productName,
                  rate: item.productRate,
                  rateCount: item.productRateCount,
                  price: item.productPrice,
                  ontap: () {
                    toggleSwitch(item);
                  },
                  icon: isSelected(item) ? Icon(Icons.remove) : Icon(Icons.add),
                );
              }),
            ),
          ),
          SizedBox(height: 5),
          // cart
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Container(
              width: double.infinity,
              height: 77,
              decoration: BoxDecoration(
                color: Appcolor.primary,
                borderRadius: BorderRadius.circular(7),
              ),
              child: Row(
                children: [
                  SizedBox(
                    width: 170,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: basketList.length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.only(left: 4.0),
                          child: Container(
                            width: 50,
                            height: 50,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                            ),

                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Image.asset(basketList[index].image),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  Spacer(),
                  Container(width: 2, height: 40, color: Colors.white),
                  SizedBox(width: 10),
                  Text(
                    "View Basket",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(width: 10),
                  Icon(Icons.shopping_basket_outlined, color: Colors.white),
                  SizedBox(width: 10),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
