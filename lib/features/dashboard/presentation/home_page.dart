import 'package:find_chef/common/theme/text_style_theme.dart';
import 'package:find_chef/features/dashboard/widgets/banner_widgetd.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool isExpanded = false;
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.sizeOf(context).height;
    var width = MediaQuery.sizeOf(context).width;

    return Scaffold(
      appBar: AppBar(title: Text("Logo")),
      // floatingActionButton:
      // GestureDetector(
      //   onTap: () {
      //     setState(() {
      //       isExpanded = !isExpanded;
      //     });
      //   },
      //   child: AnimatedContainer(
      //     duration: Duration(milliseconds: 600),
      //     curve: Curves.easeInOut,
      //     width: isExpanded ? 120 : 60,
      //     height: 60,
      //     decoration: BoxDecoration(
      //       borderRadius: BorderRadius.circular(40),
      //       border: Border.all(color: Colors.black, width: 10),
      //     ),
      //   ),
      // ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            //banner
            BannerWidget(),
            //trending foods
            CustomCardWidget(width: width, height: height, header: "Food"),
            //trending chefs
            CustomCardWidget(width: width, height: height, header: "Chefs"),
            //bottom gap
            SizedBox(height: 80),
          ],
        ),
      ),
    );
  }
}

class CustomCardWidget extends StatelessWidget {
  const CustomCardWidget({
    super.key,
    required this.width,
    required this.height,
    required this.header,
  });

  final double width;
  final double height;
  final String header;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Text(header, style: TextStyleTheme.boldHeadText),
        ),
        SizedBox(
          height: 330,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: 4,
            itemBuilder: (context, index) => Container(
              margin: EdgeInsets.all(10),

              decoration: BoxDecoration(
                border: Border.all(
                  color: const Color.fromARGB(251, 197, 197, 197),
                  width: 5,
                ),
                color: const Color.fromARGB(250, 248, 248, 248),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  //image container & fav button
                  SizedBox(
                    width: width * 0.47,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          height: height * 0.23,
                          width: width * 0.34,
                          padding: EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: const Color.fromARGB(251, 197, 197, 197),
                          ),
                        ),

                        //fav button
                        IconButton(
                          onPressed: () {},
                          icon: Icon(Icons.favorite_border_rounded),
                        ),
                      ],
                    ),
                  ),
                  //title
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Food name", style: TextStyleTheme.boldHeadText),
                        //rating
                        customRatingWidget(ratingCount: 5),
                        //time
                        Text("Food name", style: TextStyleTheme.midText),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget customRatingWidget({required int ratingCount}) {
    return Row(
      children: List.generate(
        ratingCount,
        (index) => Icon(Icons.star, color: Colors.amber, size: 15),
      ),
    );
  }
}
