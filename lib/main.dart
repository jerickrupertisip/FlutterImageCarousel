import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';

void main() {
  var app = MyApp();
  runApp(app);
}

class MyApp extends StatelessWidget {
  final List<String> imgList = List.generate(10, (index) => "https://picsum.photos/seed/$index/600/400");
  final List<String> captionList = [
    "Lorem ipsum dolor sit amet, consectetur adipiscing elit.",
    "Nam sollicitudin massa a urna rhoncus, eget convallis libero dictum.",
    "Aliquam sed massa ac erat vulputate molestie vel sed tellus.",
    "Fusce convallis eros in porttitor consequat.",
    "Aliquam accumsan risus in magna vehicula venenatis.",
    "Nullam condimentum ex vel lorem finibus, sit amet hendrerit ante aliquam.",

    "Nulla eleifend turpis eu congue bibendum.",
    "Nam facilisis ligula eu eros ornare faucibus.",
    "Donec consectetur quam non metus hendrerit, ac euismod dui fermentum.",

    "Nam semper mauris ut augue dictum varius.",
    "Donec iaculis risus sit amet massa condimentum dignissim.",
  ];
  MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text("Welcome"),
          titleTextStyle: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
          foregroundColor: Color(0xffffffff),
          backgroundColor: Color(0xffBD1212),
        ),
        body: Column(
          children: [
            Padding(
              padding: EdgeInsetsGeometry.all(16.0),
              child: Text(
                "Global Reciprocal Colleges",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 20
                ),
              ),
            ),
            Padding(
              padding: EdgeInsetsGeometry.all(16.0),
              child: CarouselSlider(
                items: imgList.asMap().entries.map((entry) {
                  int index = entry.key;
                  String imageUrl = entry.value;
                  String caption = captionList[index];
                  return Column(
                    children: [
                      Expanded(
                        child: Image.network(
                          "https://picsum.photos/seed/$index/600/400",
                          width: double.infinity,
                          errorBuilder: (context, error, stackTrace) => Icon(Icons.error),
                        )
                      ),
                      Text(
                        caption,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          color: Colors.black54,
                        ),
                      ),
                    ],
                  );
                }).toList(),
                options: CarouselOptions(
                  autoPlay: true,
                  autoPlayCurve: Curves.elasticInOut,
                  autoPlayAnimationDuration: Duration(seconds: 2),
                  enlargeCenterPage: true,
                ),
              ),
            ),
            Padding(
              padding: EdgeInsetsGeometry.all(16.0),
              child: Text(
                "Touching hearts, Renewing Minds, Transforming Lives!",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 30,
                  color: Colors.red,
                ),
              ),
            ),
            Padding(
              padding: EdgeInsetsGeometry.all(16.0),
              child: Image.network(
                "https://grc.edu.ph/wp-content/uploads/2021/02/grc.png",
                width: double.infinity,
              )
            )
          ],
        ),
      ),
    );
  }
}