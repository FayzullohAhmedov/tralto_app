import 'dart:js_interop';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:travel_app/components/firstcarwidget.dart';
import 'package:travel_app/components/secondwidget.dart';
import 'package:travel_app/components/thirdwidget.dart';
import 'package:travel_app/models/app_theme.dart';
import 'package:travel_app/models/first_card.dart';
import 'package:travel_app/models/listcard.dart';
import 'package:travel_app/models/listcard.dart';
import 'package:travel_app/models/listcard.dart';
import 'package:travel_app/models/listcard.dart';
import 'package:travel_app/models/listcard.dart';
import 'package:travel_app/models/second_card.dart';
import 'package:travel_app/pages/home/flight_page.dart';
import 'package:travel_app/pages/home/popular_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late PageController _controller;

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    _controller.dispose();
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _controller = PageController();
  }

  int currentIndex = 0;

  void onTap(int index) {
    setState(() {
      currentIndex = index;
    });
  }

  List<Map<String, String>> chips = [
    {"image": "assets/images/img_3.png", "text": "Packages".tr()},
    {"image": "assets/images/img_4.png", "text": "Flight".tr()},
    {"image": "assets/images/img_5.png", "text": "Places".tr()},
    {"image": "assets/images/img_6.png", "text": "Hotel".tr()},
  ];

  List<FirstCard> Cards = [
    FirstCard(
      name: 'Apanemo Resort',
      location: 'East Evritania',
      rating: 4.9,
      price: '\$90/Night'.tr(),
      image: "assets/cardimages/img.png",
      icon: Icons.account_balance_outlined,
    ),
    FirstCard(
      name: 'Laguna Resort',
      location: 'Santorini',
      rating: 4.7,
      price: '\$110/Night'.tr(),
      image: "assets/cardimages/img_1.png",
      icon: Icons.home_outlined,
    ),
    FirstCard(
      name: 'Ocean Breeze',
      location: 'Bali, Indonesia',
      rating: 4.8,
      price: '\$75/Night'.tr(),
      image: "assets/cardimages/img_2.png",
      icon: Icons.forest_outlined,
    ),
  ];

  List<SecondCard> popularItems = [
    SecondCard(
      image: "assets/cardimages/img2_1.png",
      title: 'The Blue House',
      subtitle: '2 days 3 night full package'.tr(),
      rating: 4.8,
    ),
    SecondCard(
      image: "assets/cardimages/img2_2.png",
      title: 'Mountain Retreat',
      subtitle: '3 days 4 night adventure'.tr(),
      rating: 4.6,
    ),
    SecondCard(
      image: "assets/cardimages/img2_3.png",
      title: 'Dubai',
      subtitle: '5 days 6 night luxury stay'.tr(),
      rating: 4.9,
    ),
  ];

  List<Listcard> ListPackages = [
    Listcard(
      name: 'Imperial Luxury Hotel',
      location: 'Queensland'.tr(),
      price: '\$120/Night'.tr(),
      rating: 4.9,
      reviews: '7.2K Reviews'.tr(),
      image: "assets/cardimages/listimage/img.png",
    ),
    Listcard(
      name: 'Walkabout Beach Hotel',
      location: 'New Zealand'.tr(),
      price: '\$100/Night'.tr(),
      rating: 4.8,
      reviews: '6.4K Reviews'.tr(),
      image: "assets/cardimages/listimage/img_1.png",
    ),
    Listcard(
      name: 'Antlers Hilton Resort',
      location: 'Singapore',
      price: '\$100/Night'.tr(),
      rating: 4.6,
      reviews: '3.9K Reviews'.tr(),
      image: "assets/cardimages/listimage/img_2.png",
    ),
    Listcard(
      name: 'Imperial Luxury Hotel'.tr(),
      location: 'Queensland'.tr(),
      price: '\$120/Night'.tr(),
      rating: 4.9,
      reviews: '7.2K Reviews'.tr(),
      image: "assets/cardimages/listimage/img_3.png",
    ),
  ];

  int currentpage = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.scaffold(context),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            backgroundColor: AppTheme.scaffold(context),
            pinned: true,
            expandedHeight: 150,
            leading: Center(
              child: Container(
                margin: EdgeInsets.only(left: 20),
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: Colors.orange,
                ),
                child: Image.asset("assets/images/img_2.png"),
              ),
            ),
            title: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.location_on, color: Colors.red),
                Text(
                  "New York, USA".tr(),
                  style: GoogleFonts.ubuntu(color: AppTheme.titleText(context)),
                ),
              ],
            ),
            centerTitle: true,
            actions: [
              Card(
                elevation: 3,
                child: IconButton(onPressed: () {}, icon: Icon(Icons.apps)),
              ),
              SizedBox(width: 20),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                alignment: Alignment.bottomLeft,
                padding: EdgeInsets.only(bottom: 10, left: 20),
                child: Text(
                  "Explore the\nBeautiful World".tr(),
                  style: GoogleFonts.ubuntu(
                    color: AppTheme.titleText(context),
                    fontWeight: FontWeight.bold,
                    fontSize: 35,
                  ),
                ),
              ),
            ),
          ),
          SliverPersistentHeader(pinned: true, delegate: MyDelegete()),
          SliverToBoxAdapter(
            child: SizedBox(
              height: 160,
              child: ListView.builder(
                itemCount: chips.length,
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                itemBuilder: (context, index) {
                  var map = chips[index];
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>FlightPage()));
                      onTap(index);
                      },
                    child: Column(
                      crossAxisAlignment: .center,
                      mainAxisSize: .min,
                      children: [
                        Container(
                          width: 80,
                          height: 85,
                          padding: EdgeInsets.all(20),
                          margin: EdgeInsets.only(right: 15),
                          decoration: BoxDecoration(
                            color: AppTheme.container(context),
                            borderRadius: BorderRadius.circular(15),
                            border: currentIndex == index
                                ? Border.all(width: 2, color: Colors.blue)
                                : null,
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(15),
                            child: Image.asset(
                              map['image']!,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        SizedBox(height: 10),
                        Text(
                          map['text']!,
                          style: GoogleFonts.ubuntu(
                            color: currentIndex == index
                                ? Colors.blue
                                : AppTheme.titleText(context),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Container(
              child: Padding(
                padding: EdgeInsets.fromLTRB(20, 16, 20, 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '${Cards.length} Packages'.tr(),
                      style: GoogleFonts.ubuntu(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Colors.grey,
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => PopularPage(),
                          ),
                        );
                      },
                      child: Text(
                        "See All".tr(),
                        style: GoogleFonts.ubuntu(
                          color: Colors.indigo,
                          fontWeight: .bold,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: SizedBox(
              height: 270,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.symmetric(horizontal: 20),
                itemCount: Cards.length,
                separatorBuilder: (_, _) => SizedBox(width: 14),
                itemBuilder: (context, i) => FirstCardWidget(card: Cards[i]),
              ),
            ),
          ),
          SliverToBoxAdapter(child: SizedBox(height: 15)),
          SliverToBoxAdapter(
            child: Container(
              child: Padding(
                padding: EdgeInsets.fromLTRB(20, 20, 20, 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Popular Packages'.tr(),
                      style: GoogleFonts.ubuntu(
                        color: AppTheme.titleText(context),
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => PopularPage(),
                          ),
                        );
                      },
                      child: Text(
                        "See All".tr(),
                        style: GoogleFonts.ubuntu(
                          color: Colors.indigo,
                          fontWeight: .bold,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(child: SizedBox(height: 15)),
          SliverToBoxAdapter(
            child: SizedBox(
              height: 210,
              child: PageView.builder(
                physics: PageScrollPhysics(),
                controller: _controller,
                itemCount: popularItems.length,
                onPageChanged: (index) {
                  setState(() {
                    currentpage = index;
                  });
                },
                itemBuilder: (context, index) {
                  return Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: SecondWidget(item: popularItems[index]),
                  );
                },
              ),
            ),
          ),
          SliverToBoxAdapter(child: SizedBox(height: 15)),
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.fromLTRB(20, 8, 20, 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Top Packages'.tr(),
                    style: GoogleFonts.ubuntu(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.titleText(context),
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => PopularPage()),
                      );
                    },
                    child: Text(
                      "See All".tr(),
                      style: GoogleFonts.ubuntu(
                        color: Colors.indigo,
                        fontWeight: .bold,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, i) => ThirdWidget(package: ListPackages[i]),
              childCount: ListPackages.length,
            ),
          ),
        ],
      ),
    );
  }
}

class MyDelegete extends SliverPersistentHeaderDelegate {
  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Container(
      color: AppTheme.scaffold(context),
      padding: EdgeInsets.symmetric(horizontal: 20),
      alignment: Alignment.center,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.search),
                hintText: "Search packages".tr(),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide.none,
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide(color: Colors.orange),
                ),
                filled: true,
                fillColor: AppTheme.container(context),
              ),
            ),
          ),
          Container(
            margin: EdgeInsets.only(left: 13),
            width: 55,
            height: 55,
            decoration: BoxDecoration(
              color: Colors.orange,
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                  color: Colors.orange,
                  blurRadius: 5,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: IconButton(
              onPressed: () {},
              icon: Icon(Icons.tune, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  @override
  double get maxExtent => 80;

  @override
  double get minExtent => 80;

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) =>
      true;
}
