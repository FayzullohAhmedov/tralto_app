import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:latlong2/latlong.dart';
import 'package:travel_app/components/hotel_detail_bottom_sheet.dart';
import 'package:travel_app/models/app_theme.dart';
import 'package:travel_app/pages/home/confirmation_page.dart';
import 'package:travel_app/pages/home/payment_page.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../components/calendar_widget.dart';
import '../../components/flight_detail_bottom_sheet.dart';

class FlightTrip extends StatelessWidget {
  const FlightTrip({super.key});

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
              "assets/cardimages/image_6.png",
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
                                "Jammu And Kashmir".tr(),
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
                              "Jammu Kashmir".tr(),
                              style: GoogleFonts.ubuntu(color: Colors.grey),
                            ),
                            Spacer(),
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
                                          "5K+".tr(),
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
                          ],
                        ),
                        SizedBox(height: 25),
                        Row(
                          children: [
                            Icon(
                              Icons.calendar_month,
                              color: AppTheme.titleText(context),
                              size: 20,
                            ),
                            SizedBox(width: 10),
                            Text(
                              "Flight :".tr(),
                              style: GoogleFonts.ubuntu(
                                fontSize: 20,
                                color: AppTheme.titleText(context),
                                fontWeight: .bold,
                              ),
                            ),
                            SizedBox(width: 20),
                            Text(
                              "07 June, 10:00 AM GST, 2023".tr(),
                              style: GoogleFonts.ubuntu(
                                fontSize: 20,
                                color: AppTheme.titleText(context),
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
                        Text(
                          "Kashmir was a region formerly administered by India as a state from 1952 to 2019, constituting the southern and southeastern portion of the larger Kashmir region which has been the subject of dispute between India, Pakistan and China since the mid-20th century.".tr(),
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
                                    return  FlightDetailsBottomSheet();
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
                                  context: context,
                                  isScrollControlled: true,
                                  backgroundColor: Colors.transparent,
                                  builder: (context) {
                                    return  HotelDetailsBottomSheet();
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
                                    initialCenter: LatLng(34.0837, 74.7973),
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
                                          point: LatLng(34.0837, 74.7973),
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
                                        "https://www.google.com/maps/search/?api=1&query=34.0837,74.7973",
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
