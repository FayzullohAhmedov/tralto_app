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

class PlacesDetailsPage extends StatelessWidget {
  const PlacesDetailsPage({super.key});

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
                                "Grand Canal in Venice",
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
                              "Venecia, Véneto, Italia",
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
                          ],
                        ),
                        SizedBox(height: 25),
                        Text(
                          "About Grand Canal",
                          style: GoogleFonts.ubuntu(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.titleText(context),
                          ),
                        ),
                        SizedBox(height: 15),
                        Text(
                          "Venice is a city in north-eastern Italy and the capital "
                          "of the Veneto region. It is built on a group of 118 small "
                          "slands that are separated by canals and linked by "
                          "over 400 bridges.",
                          style: GoogleFonts.ubuntu(
                            height: 1.7,
                            color: Colors.grey,
                            fontSize: 14,
                          ),
                        ),
                        SizedBox(height: 35),
                        Text(
                          "Image and Videos",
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
                              "See all 156 Photo",
                              style: GoogleFonts.ubuntu(color: Colors.indigo),
                            ),
                          ),
                        ),
                        SizedBox(height: 35),
                        Text(
                          "Chek in Map",
                          style: GoogleFonts.ubuntu(
                            fontSize: 25,
                            fontWeight: .bold,
                            color: AppTheme.titleText(context),
                          ),
                        ),
                        SizedBox(height: 25),
                        SizedBox(
                          width: double.infinity,
                          height: 190,
                          child: ClipRRect(
                            borderRadius: .circular(16),
                            child: Stack(
                              children: [
                                FlutterMap(
                                  options: MapOptions(
                                    initialCenter: LatLng(45.4408, 12.3155),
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
                                          point: LatLng(45.4408, 12.3155),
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
                                        "https://www.google.com/maps/search/?api=1&query=45.4408,12.3155",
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
                                  "Book Now",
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
        const SizedBox(height: 10),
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
                  "Flight Details",
                  style: GoogleFonts.ubuntu(
                    color: AppTheme.titleText(context),
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const Spacer(),
              ],
            ),

            const SizedBox(height: 30),

            Expanded(
              child: ListView.builder(
                itemCount: 5,
                itemBuilder: (context, index) {
                  return Container(
                    margin: const EdgeInsets.only(bottom: 20),
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppTheme.container(context),
                      borderRadius: BorderRadius.circular(25),
                      boxShadow: const [
                        BoxShadow(color: Colors.black12, blurRadius: 10),
                      ],
                    ),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            const Text(
                              "NYC",
                              style: TextStyle(
                                color: Colors.orange,
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const Spacer(),

                            const Icon(Icons.flight, color: Colors.blue),

                            const Spacer(),

                            const Text(
                              "SIN",
                              style: TextStyle(
                                color: Colors.deepPurple,
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 10),

                        const Row(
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

                        const SizedBox(height: 20),

                        const Row(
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

                        const SizedBox(height: 15),

                        Divider(),

                        const SizedBox(height: 15),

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

                            const SizedBox(width: 15),

                            const Expanded(
                              child: Text(
                                "American Airlines",
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),

                            const Text(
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
