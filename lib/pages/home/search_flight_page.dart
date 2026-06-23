import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:travel_app/models/app_theme.dart';
import 'package:travel_app/pages/home/payment_page.dart';
import 'package:travel_app/pages/home/select_flight_page.dart';

class SearchFlightPage extends StatefulWidget {
  const SearchFlightPage({super.key});

  @override
  State<SearchFlightPage> createState() => _SearchFlightPageState();
}

class _SearchFlightPageState extends State<SearchFlightPage> {
  int count = 0;
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: AppTheme.scaffold(context),
        appBar: AppBar(
          bottom: TabBar(
            tabs: [
              Tab(text: "Round Trip"),
              Tab(text: "One Way"),
              Tab(text: "Multicity"),
            ],
          ),
          backgroundColor: AppTheme.scaffold(context),
          centerTitle: true,
          title: Text(
            "Search Flight",
            style: GoogleFonts.ubuntu(
              fontWeight: .bold,
              color: AppTheme.titleText(context),
            ),
          ),
        ),
        body: TabBarView(
          children: [
            Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  Container(
                    width: double.infinity,
                    height: 75,
                    decoration: BoxDecoration(
                      color: AppTheme.container(context),
                      border: Border.all(color: AppTheme.titleText(context)),
                      borderRadius: .all(.circular(15)),
                    ),
                    padding: .all(10),
                    child: Column(
                      crossAxisAlignment: .start,
                      children: [
                        Text(
                          "From (Location)",
                          style: GoogleFonts.ubuntu(
                            fontSize: 14,
                            color: Colors.grey,
                          ),
                        ),
                        SizedBox(height: 10),
                        Text(
                          "New York, United America",
                          style: GoogleFonts.ubuntu(
                            color: AppTheme.titleText(context),
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 25),
                  Container(
                    width: double.infinity,
                    height: 75,
                    decoration: BoxDecoration(
                      color: AppTheme.container(context),
                      border: Border.all(color: AppTheme.titleText(context)),
                      borderRadius: .all(.circular(15)),
                    ),
                    padding: .all(10),
                    child: Column(
                      crossAxisAlignment: .start,
                      children: [
                        Text(
                          "To (Destination)",
                          style: GoogleFonts.ubuntu(
                            fontSize: 14,
                            color: Colors.grey,
                          ),
                        ),
                        SizedBox(height: 10),
                        Text(
                          "East Evritania, Singapore",
                          style: GoogleFonts.ubuntu(
                            color: AppTheme.titleText(context),
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 25),
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          width: double.infinity,
                          height: 75,
                          decoration: BoxDecoration(
                            color: AppTheme.container(context),
                            border: Border.all(
                              color: AppTheme.titleText(context),
                            ),
                            borderRadius: .all(.circular(15)),
                          ),
                          padding: .all(10),
                          child: Column(
                            crossAxisAlignment: .start,
                            children: [
                              Text(
                                "Departure",
                                style: GoogleFonts.ubuntu(
                                  fontSize: 14,
                                  color: Colors.grey,
                                ),
                              ),
                              SizedBox(height: 10),
                              Text(
                                "07 June, 2023",
                                style: GoogleFonts.ubuntu(
                                  color: AppTheme.titleText(context),
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: Container(
                          width: double.infinity,
                          height: 75,
                          decoration: BoxDecoration(
                            color: AppTheme.container(context),
                            border: Border.all(
                              color: AppTheme.titleText(context),
                            ),
                            borderRadius: .all(.circular(15)),
                          ),
                          padding: .all(10),
                          child: Column(
                            crossAxisAlignment: .start,
                            children: [
                              Text(
                                "Return",
                                style: GoogleFonts.ubuntu(
                                  fontSize: 14,
                                  color: Colors.grey,
                                ),
                              ),
                              SizedBox(height: 10),
                              Text(
                                "15 June, 2023",
                                style: GoogleFonts.ubuntu(
                                  color: AppTheme.titleText(context),
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 30),
                  Text(
                    "Class:",
                    style: GoogleFonts.ubuntu(fontSize: 16, color: Colors.grey),
                  ),
                  SizedBox(height: 15),
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedIndex = 0;
                          });
                        },
                        child: Row(
                          children: [
                            Icon(
                              selectedIndex == 0
                                  ? Icons.radio_button_checked
                                  : Icons.radio_button_unchecked,
                              color: Colors.blue,
                            ),
                            SizedBox(width: 10),
                            Text(
                              "Economy",
                              style: GoogleFonts.ubuntu(
                                color: AppTheme.titleText(context),
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: 15),
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedIndex = 1;
                          });
                        },
                        child: Row(
                          children: [
                            Icon(
                              selectedIndex == 1
                                  ? Icons.radio_button_checked
                                  : Icons.radio_button_unchecked,
                              color: Colors.blue,
                            ),
                            SizedBox(width: 10),
                            Text(
                              "Business",
                              style: GoogleFonts.ubuntu(
                                color: AppTheme.titleText(context),
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: 15),
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedIndex = 2;
                          });
                        },
                        child: Row(
                          children: [
                            Icon(
                              selectedIndex == 2
                                  ? Icons.radio_button_checked
                                  : Icons.radio_button_unchecked,
                              color: Colors.blue,
                            ),
                            SizedBox(width: 10),
                            Text(
                              "Elite",
                              style: GoogleFonts.ubuntu(
                                color: AppTheme.titleText(context),
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 25),
                  Row(
                    mainAxisAlignment: .spaceBetween,
                    children: [
                      Text(
                        "Person:",
                        style: GoogleFonts.ubuntu(
                          fontSize: 17,
                          color: Colors.grey,
                        ),
                      ),
                      Row(
                        children: [
                          Container(
                            width: 20,
                            height: 20,
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.grey),
                              borderRadius: BorderRadius.circular(5),
                            ),
                            child: IconButton(
                              onPressed: () {
                                setState(() {
                                  count--;
                                });
                              },
                              padding: EdgeInsets.zero,
                              constraints: BoxConstraints(),
                              iconSize: 14,
                              icon: Icon(Icons.remove),
                            ),
                          ),
                          SizedBox(width: 10),
                          Text(
                            "$count",
                            style: GoogleFonts.ubuntu(
                              fontWeight: .bold,
                              fontSize: 17,
                              color: AppTheme.titleText(context),
                            ),
                          ),
                          SizedBox(width: 10),
                          Container(
                            width: 20,
                            height: 20,
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.grey),
                              borderRadius: BorderRadius.circular(5),
                            ),
                            child: IconButton(
                              onPressed: () {
                                setState(() {
                                  count++;
                                });
                              },
                              padding: EdgeInsets.zero,
                              constraints: BoxConstraints(),
                              iconSize: 14,
                              icon: Icon(Icons.add),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  Text(
                    "$count Persons",
                    style: GoogleFonts.ubuntu(
                      fontWeight: .bold,
                      fontSize: 25,
                      color: AppTheme.titleText(context),
                    ),
                  ),
                  SizedBox(height: 15),
                  Row(
                    children: [
                      Icon(Icons.info, size: 17, color: Colors.grey),
                      SizedBox(width: 15),
                      Text(
                        "Every person you add it will be \$520",
                        style: GoogleFonts.ubuntu(
                          fontSize: 17,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 250),
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => SelectFlightPage(),
                          ),
                        );
                      },
                      child: Ink(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Color(0xFF29B6F6), Color(0xFF1976D2)],
                          ),
                          borderRadius: .circular(50),
                        ),
                        child: Container(
                          alignment: .center,
                          child: Text(
                            "Search Flight",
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
            Center(child: Text("One Way")),
            Center(child: Text("Multicity")),
          ],
        ),
      ),
    );
  }
}
