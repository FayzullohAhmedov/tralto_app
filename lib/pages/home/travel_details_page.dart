import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:latlong2/latlong.dart';
import 'package:travel_app/models/app_theme.dart';
import 'package:travel_app/pages/home/confirmation_page.dart';
import 'package:travel_app/pages/home/payment_page.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../components/calendar_widget.dart';

class TravelDetailsPage extends StatelessWidget {
  const TravelDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.scaffold(context),
      body: Stack(
        children: [
          SizedBox(
            height: 350,
            width: double.infinity,
            child: Image.asset(
              "assets/cardimages/img2_1.png",
              fit: BoxFit.cover,
            ),
          ),
          SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: 280),
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: AppTheme.scaffold(context),
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(40),
                    ),
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                "The Lind Boracay Resort".tr(),
                                style: GoogleFonts.ubuntu(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: AppTheme.titleText(context),
                                ),
                              ),
                            ),
                            Container(
                              height: 50,
                              width: 50,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(15),
                                border: Border.all(color: Colors.grey.shade300),
                              ),
                              child: Icon(
                                Icons.bookmark_border,
                                color: Colors.blue,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 15),
                        Row(
                          children: [
                            Icon(Icons.location_on, color: Colors.orange),
                            SizedBox(width: 5),
                            Text(
                              "East Evritania, Singapore".tr(),
                              style: GoogleFonts.ubuntu(color: Colors.grey),
                            ),
                            Spacer(),
                            Text(
                              "\$520",
                              style: GoogleFonts.ubuntu(
                                color: Colors.blue,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              "/Person".tr(),
                              style: GoogleFonts.ubuntu(color: Colors.grey),
                            ),
                          ],
                        ),
                        SizedBox(height: 25),
                        Row(
                          children: [
                            Container(
                              width: 142,
                              height: 40,
                              decoration: BoxDecoration(
                                color: Colors.transparent,
                              ),
                              child: Stack(
                                children: [
                                  Container(
                                    width: 40,
                                    height: 40,
                                    decoration: BoxDecoration(
                                      color: Colors.orange,
                                      borderRadius: BorderRadius.circular(20),
                                      border: Border.all(color: Colors.white),
                                    ),
                                  ),
                                  Positioned(
                                    left: 25,
                                    child: Container(
                                      width: 40,
                                      height: 40,
                                      decoration: BoxDecoration(
                                        color: Colors.green,
                                        borderRadius: BorderRadius.circular(20),
                                        border: Border.all(color: Colors.white),
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    left: 50,
                                    child: Container(
                                      width: 40,
                                      height: 40,
                                      decoration: BoxDecoration(
                                        color: Colors.indigo,
                                        borderRadius: BorderRadius.circular(20),
                                        border: Border.all(color: Colors.white),
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    left: 75,
                                    child: Container(
                                      width: 40,
                                      height: 40,
                                      decoration: BoxDecoration(
                                        color: Colors.green,
                                        borderRadius: BorderRadius.circular(20),
                                        border: Border.all(color: Colors.white),
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    left: 100,
                                    child: Container(
                                      width: 40,
                                      height: 40,
                                      decoration: BoxDecoration(
                                        color: Colors.orange,
                                        borderRadius: BorderRadius.circular(20),
                                        border: Border.all(color: Colors.white),
                                      ),
                                      child: Center(
                                        child: Text(
                                          "5K+",
                                          style: TextStyle(color: Colors.white),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(width: 15),
                            Icon(Icons.star, color: Colors.orange),
                            SizedBox(width: 5),
                            Text(
                              "4.8",
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            Spacer(),
                            GestureDetector(
                              onTap: () {
                                showModalBottomSheet(
                                  isScrollControlled: true,
                                  context: (context),
                                  builder: (context) {
                                    return Container(
                                      padding: EdgeInsets.all(20),
                                      width: double.infinity,
                                      height: 700,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.only(
                                          topRight: Radius.circular(30),
                                          topLeft: Radius.circular(30),
                                        ),
                                        color: AppTheme.scaffold(context),
                                      ),
                                      child: Column(
                                        children: [
                                          Row(
                                            children: [
                                              GestureDetector(
                                                onTap: () {
                                                  Navigator.pop(context);
                                                },
                                                child: Container(
                                                  height: 40,
                                                  width: 40,
                                                  decoration: BoxDecoration(
                                                    border: Border.all(
                                                      color: AppTheme.titleText(
                                                        context,
                                                      ),
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          12,
                                                        ),
                                                  ),
                                                  child: Icon(
                                                    Icons.close,
                                                  ),
                                                ),
                                              ),
                                              Spacer(),
                                              Text(
                                                "Chek Avialability".tr(),
                                                style: GoogleFonts.ubuntu(
                                                  fontSize: 28,
                                                  fontWeight: FontWeight.bold,
                                                  color: AppTheme.titleText(
                                                    context,
                                                  ),
                                                ),
                                              ),
                                              Spacer(),
                                            ],
                                          ),
                                          CalendarWidget(),
                                          Spacer(),
                                          Container(
                                            padding: EdgeInsets.all(15),
                                            width: double.infinity,
                                            height: 150,
                                            decoration: BoxDecoration(
                                              color: AppTheme.container(
                                                context,
                                              ),
                                              borderRadius: BorderRadius.only(
                                                topRight: Radius.circular(30),
                                                topLeft: Radius.circular(30),
                                              ),
                                            ),
                                            child: Column(
                                              children: [
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.start,
                                                  crossAxisAlignment: .start,
                                                  children: [
                                                    Text(
                                                      "June 2021 : 4 Days".tr(),
                                                      style: GoogleFonts.ubuntu(
                                                        fontSize: 24,
                                                        color:
                                                            AppTheme.titleText(
                                                              context,
                                                            ),
                                                        fontWeight: FontWeight(
                                                          600,
                                                        ),
                                                      ),
                                                    ),
                                                    TextButton(
                                                      onPressed: () {},
                                                      child: Text(
                                                        "Clear Date".tr(),
                                                        style:
                                                            GoogleFonts.ubuntu(
                                                              color: Colors.red,
                                                            ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                Spacer(),
                                                SizedBox(
                                                  width: double.infinity,
                                                  height: 60,
                                                  child: ElevatedButton(
                                                    style:
                                                        ElevatedButton.styleFrom(
                                                          backgroundColor:
                                                              Colors.blue,
                                                          foregroundColor:
                                                              Colors.white,
                                                        ),
                                                    onPressed: () {
                                                      Navigator.push(
                                                        context,
                                                        MaterialPageRoute(
                                                          builder: (context) =>
                                                              ConfirmationPage(),
                                                        ),
                                                      );
                                                    },
                                                    child: Text(
                                                      "Next".tr(),
                                                      style: GoogleFonts.ubuntu(
                                                        fontSize: 18,
                                                        color:
                                                            AppTheme.titleText(
                                                              context,
                                                            ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    );
                                  },
                                );
                              },
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 15,
                                  vertical: 15,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.blue,
                                  borderRadius: BorderRadius.circular(35),
                                ),
                                child: Text(
                                  "Check Availability".tr(),
                                  style: GoogleFonts.ubuntu(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 35),
                        Text(
                          "About Trip".tr(),
                          style: GoogleFonts.ubuntu(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.titleText(context),
                          ),
                        ),
                        SizedBox(height: 15),
                        Text("""
                          The Lind Boracay resort has its own train station and can be reached 
                          from ether lau spezia or levantonipo.From la spezia, take the local train trendo 
                          regionale in the direction of sestrin 
                          levante and get off at the first stop. From levanto, take the regional train in 
                          directionof la spezia centrale""".tr(),
                          style: GoogleFonts.ubuntu(
                            height: 1.7,
                            color: Colors.grey,
                          ),
                        ),
                        SizedBox(height: 35),
                        Text(
                          "What's Included?".tr(),
                          style: GoogleFonts.ubuntu(
                            color: AppTheme.titleText(context),
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            GestureDetector(
                              onTap: () {
                                showModalBottomSheet(
                                  context: context,
                                  isScrollControlled: true,
                                  backgroundColor: Colors.transparent,
                                  builder: (context) {
                                    return const FlightDetailsBottomSheet();
                                  },
                                );
                              },
                              child: includeItem(
                                "assets/images/img_4.png",
                                "Flight".tr(),
                              ),
                            ),
                            GestureDetector(
                              onTap: () {},
                              child: includeItem(
                                "assets/images/img_1.png",
                                "Transfer".tr(),
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                showModalBottomSheet(
                                  isScrollControlled: true,
                                  context: context,
                                  builder: (context) {
                                    return Container(
                                      width: double.infinity,
                                      child: Column(
                                        crossAxisAlignment: .start,
                                        mainAxisAlignment: .center,
                                        mainAxisSize: .min,
                                        children: [
                                          Text(
                                            "Hotel Details".tr(),
                                            style: GoogleFonts.ubuntu(
                                              fontSize: 25,
                                              fontWeight: .bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                    );
                                  },
                                );
                              },
                              child: includeItem(
                                "assets/images/img_6.png",
                                "Hotel".tr(),
                              ),
                            ),
                            GestureDetector(
                              onTap: () {},
                              child: includeItem(
                                "assets/images/img_1.png",
                                "Food".tr(),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 40),
                        Text(
                          "Image and Videos".tr(),
                          style: GoogleFonts.ubuntu(
                            color: AppTheme.titleText(context),
                            fontWeight: FontWeight.bold,
                            fontSize: 24,
                          ),
                        ),
                        SizedBox(height: 20),
                        Row(
                          children: [
                            Expanded(
                              flex: 2,
                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  Container(
                                    clipBehavior: Clip.antiAlias,
                                    height: 180,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(20),
                                      color: Colors.grey.shade300,
                                    ),
                                    child: Image.asset(
                                      "assets/cardimages/img2_3.png",
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(width: 15),
                            Expanded(
                              child: Column(
                                children: [
                                  Container(
                                    clipBehavior: Clip.antiAlias,
                                    height: 82,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(20),
                                      color: Colors.grey.shade300,
                                    ),
                                    child: Image.asset(
                                      "assets/cardimages/img2_1.png",
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  SizedBox(height: 15),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Container(
                                          clipBehavior: Clip.antiAlias,
                                          height: 82,
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              20,
                                            ),
                                            color: Colors.grey.shade300,
                                          ),
                                          child: Image.asset(
                                            "assets/cardimages/img_2.png",
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                      ),
                                      SizedBox(width: 10),
                                      Expanded(
                                        child: Container(
                                          clipBehavior: Clip.antiAlias,
                                          height: 82,
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              20,
                                            ),
                                            color: Colors.grey.shade300,
                                          ),
                                          child: Image.asset(
                                            "assets/cardimages/img_1.png",
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 20),
                        SizedBox(
                          width: double.infinity,
                          height: 60,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.blue.shade100,
                            ),
                            onPressed: () {},
                            child: Text(
                              "See all 156 Photo".tr(),
                              style: GoogleFonts.ubuntu(color: Colors.indigo),
                            ),
                          ),
                        ),
                        SizedBox(height: 35),
                        Text(
                          "Chek in Map".tr(),
                          style: GoogleFonts.ubuntu(
                            fontSize: 25,
                            fontWeight: .bold,
                            color: AppTheme.titleText(context),
                          ),
                        ),
                        SizedBox(height: 20),
                        SizedBox(
                          width: double.infinity,
                          height: 190,
                          child: ClipRRect(
                            borderRadius: .circular(16),
                            child: Stack(
                              children: [
                                FlutterMap(
                                  options: MapOptions(
                                    initialCenter: LatLng(1.3521, 103.8198),
                                    initialZoom: 14,
                                  ),
                                  children: [
                                    TileLayer(
                                      urlTemplate:
                                          "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
                                      userAgentPackageName: "com.example.app",
                                    ),
                                    MarkerLayer(
                                      markers: [
                                        Marker(
                                          point: LatLng(1.3521, 103.8198),
                                          child: Icon(
                                            Icons.location_on,
                                            color: Colors.red,
                                            size: 36,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                Positioned.fill(
                                  child: GestureDetector(
                                    onTap: () async {
                                      final uri = Uri.parse(
                                        "https://www.google.com/maps/search/?api=1&query=1.3521,103.8198",
                                      );
                                      if (await canLaunchUrl(uri)) {
                                        await launchUrl(
                                          uri,
                                          mode: LaunchMode.externalApplication,
                                        );
                                      }
                                    },
                                    child: Container(color: Colors.transparent),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(height: 20),
                        SizedBox(
                          width: double.infinity,
                          height: 56,
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => PaymentPage(),
                                ),
                              );
                            },
                            child: Ink(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    Color(0xFF29B6F6),
                                    Color(0xFF1976D2),
                                  ],
                                ),
                                borderRadius: .circular(50),
                              ),
                              child: Container(
                                alignment: .center,
                                child: Text(
                                  "Book Now".tr(),
                                  style: GoogleFonts.ubuntu(
                                    fontSize: 20,
                                    fontWeight: .bold,
                                    color: Colors.white,
                                    letterSpacing: 0.5,
                                  ),
                                ),
                              ),
                            ),
                            style:
                                ElevatedButton.styleFrom(
                                  shape: StadiumBorder(),
                                  padding: EdgeInsets.zero,
                                  elevation: 6,
                                  shadowColor: Colors.blue.withOpacity(0.4),
                                ).copyWith(
                                  backgroundColor: MaterialStateProperty.all(
                                    Colors.transparent,
                                  ),
                                ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          SafeArea(
            child: Padding(
              padding: EdgeInsets.all(20),
              child: GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Container(
                  height: 50,
                  width: 50,
                  decoration: BoxDecoration(
                    color: AppTheme.scaffold(context),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Icon(
                    Icons.arrow_back,
                    color: AppTheme.titleText(context),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  static Widget includeItem(String image, String title) {
    return Column(
      children: [
        Container(
          height: 70,
          width: 70,
          decoration: BoxDecoration(
            color: Colors.grey.shade100,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Image.asset(image),
        ),
        SizedBox(height: 10),
        Text(title),
      ],
    );
  }
}

class FlightDetailsBottomSheet extends StatelessWidget {
  const FlightDetailsBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * .8,
      decoration: BoxDecoration(
        color: AppTheme.scaffold(context),
        borderRadius: BorderRadius.vertical(top: Radius.circular(40)),
      ),
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Row(
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: Container(
                    height: 40,
                    width: 40,
                    decoration: BoxDecoration(
                      border: Border.all(color: AppTheme.titleText(context)),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      Icons.close,
                      color: AppTheme.titleText(context),
                    ),
                  ),
                ),
                Spacer(),
                Text(
                  "Flight Details".tr(),
                  style: GoogleFonts.ubuntu(
                    color: AppTheme.titleText(context),
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Spacer(),
              ],
            ),
            SizedBox(height: 30),
            Expanded(
              child: ListView.builder(
                itemCount: 5,
                itemBuilder: (context, index) {
                  return Container(
                    margin: EdgeInsets.only(bottom: 20),
                    padding: EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppTheme.container(context),
                      borderRadius: BorderRadius.circular(25),
                      boxShadow: [
                        BoxShadow(color: Colors.black12, blurRadius: 10),
                      ],
                    ),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Text(
                              "NYC",
                              style: TextStyle(
                                color: Colors.orange,
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Spacer(),
                            Icon(Icons.flight, color: Colors.blue),
                            Spacer(),
                            Text(
                              "SIN",
                              style: TextStyle(
                                color: Colors.deepPurple,
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 10),
                        Row(
                          children: [
                            Text("New York"),
                            Spacer(),
                            Text(
                              "06h 30m",
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            Spacer(),
                            Text("Singapore"),
                          ],
                        ),
                        SizedBox(height: 20),
                        Row(
                          children: [
                            Text(
                              "19:00",
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Spacer(),
                            Text(
                              "01:30",
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 15),
                        Divider(),
                        SizedBox(height: 15),
                        Row(
                          children: [
                            Container(
                              height: 55,
                              width: 55,
                              decoration: BoxDecoration(
                                color: Colors.grey.shade300,
                                shape: BoxShape.circle,
                              ),
                            ),
                            SizedBox(width: 15),
                            Expanded(
                              child: Text(
                                "American Airlines",
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                            Text(
                              "\$160",
                              style: TextStyle(
                                fontSize: 26,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
