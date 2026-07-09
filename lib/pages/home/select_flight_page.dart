import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:travel_app/models/app_theme.dart';

class FlightModel {
  final String from;
  final String fromCity;
  final String to;
  final String toCity;
  final String duration;
  final String departTime;
  final String departDate;
  final String arriveTime;
  final String arriveDate;
  final String airline;
  final String price;

  const FlightModel({
    required this.from,
    required this.fromCity,
    required this.to,
    required this.toCity,
    required this.duration,
    required this.departTime,
    required this.departDate,
    required this.arriveTime,
    required this.arriveDate,
    required this.airline,
    required this.price,
  });
}

class SelectFlightPage extends StatelessWidget {
  const SelectFlightPage({super.key});

  static List<FlightModel> flights = [
    FlightModel(
      from: 'NYC',
      fromCity: 'New York'.tr(),
      to: 'SIN',
      toCity: 'Singapore'.tr(),
      duration: '06h 30m',
      departTime: '19:00',
      departDate: 'June 07, 2023'.tr(),
      arriveTime: '01:30',
      arriveDate: 'June 08, 2023',
      airline: 'American Airlines'.tr(),
      price: '\$160',
    ),
    FlightModel(
      from: 'NYC',
      fromCity: 'New York'.tr(),
      to: 'SIN',
      toCity: 'Singapore'.tr(),
      duration: '06h 30m',
      departTime: '19:00',
      departDate: 'June 07, 2023'.tr(),
      arriveTime: '01:30',
      arriveDate: 'June 08, 2023',
      airline: 'American Airlines'.tr(),
      price: '\$160',
    ),
    FlightModel(
      from: 'NYC',
      fromCity: 'New York'.tr(),
      to: 'SIN',
      toCity: 'Singapore'.tr(),
      duration: '06h 30m',
      departTime: '19:00',
      departDate: 'June 07, 2023'.tr(),
      arriveTime: '01:30',
      arriveDate: 'June 08, 2023',
      airline: 'American Airlines'.tr(),
      price: '\$160',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.scaffold(context),
      appBar: AppBar(
        backgroundColor: AppTheme.scaffold(context),
        elevation: 0,
        leading: BackButton(color: AppTheme.titleText(context)),
        title: Text(
          'Select Flight'.tr(),
          style: GoogleFonts.ubuntu(
            color: AppTheme.titleText(context),
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        centerTitle: true,
      ),
      body: ListView.separated(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        itemCount: flights.length,
        separatorBuilder: (_, _) => SizedBox(height: 16),
        itemBuilder: (context, index) => FlightCard(flight: flights[index]),
      ),
    );
  }
}

class FlightCard extends StatelessWidget {
  final FlightModel flight;

  const FlightCard({super.key, required this.flight});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.container(context),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(16, 16, 16, 12),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      flight.from,
                      style: GoogleFonts.ubuntu(
                        color: Color(0xFFF5A623),
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    Text(
                      flight.duration,
                      style: GoogleFonts.ubuntu(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                        color: AppTheme.titleText(context),
                      ),
                    ),
                    Text(
                      flight.to,
                      style: GoogleFonts.ubuntu(
                        color: Color(0xFF5B5FC7),
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 6),
                Row(
                  children: [
                    Container(
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                        color: Color(0xFFF5A623),
                        shape: BoxShape.circle,
                      ),
                    ),
                    Expanded(
                      child: LayoutBuilder(
                        builder: (context, constraints) {
                          return Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: List.generate(
                              (constraints.maxWidth / 8).floor(),
                              (i) => Container(
                                width: 4,
                                height: 1,
                                margin: EdgeInsets.symmetric(
                                  horizontal: 1,
                                ),
                                color: AppTheme.titleText(context),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    Icon(Icons.flight, color: Color(0xFF4A90D9), size: 20),
                    Expanded(
                      child: LayoutBuilder(
                        builder: (context, constraints) {
                          return Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: List.generate(
                              (constraints.maxWidth / 8).floor(),
                              (i) => Container(
                                width: 4,
                                height: 1,
                                margin: EdgeInsets.symmetric(
                                  horizontal: 1,
                                ),
                                color: AppTheme.titleText(context),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    Container(
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                        color: Color(0xFF5B5FC7),
                        shape: BoxShape.circle,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 6),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      flight.fromCity,
                      style: GoogleFonts.ubuntu(
                        color: Colors.grey,
                        fontSize: 13,
                      ),
                    ),
                    Text(
                      flight.toCity,
                      style: GoogleFonts.ubuntu(
                        color: Colors.grey,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          flight.departTime,
                          style: GoogleFonts.ubuntu(
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                            color: AppTheme.titleText(context),
                          ),
                        ),
                        Text(
                          flight.departDate,
                          style: GoogleFonts.ubuntu(
                            color: Colors.grey,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          flight.arriveTime,
                          style: GoogleFonts.ubuntu(
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                            color: AppTheme.titleText(context),
                          ),
                        ),
                        Text(
                          flight.arriveDate,
                          style: GoogleFonts.ubuntu(
                            color: Colors.grey,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),

          Divider(height: 1, color: AppTheme.titleText(context)),

          Padding(
            padding:  EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.grey.shade100,
                    border: Border.all(color: AppTheme.container(context)),
                  ),
                  child: Icon(
                    Icons.flight_takeoff,
                    size: 20,
                    color: Colors.grey,
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    flight.airline,
                    style: GoogleFonts.ubuntu(
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                      color: AppTheme.titleText(context),
                    ),
                  ),
                ),
                Text(
                  flight.price,
                  style: GoogleFonts.ubuntu(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    color: AppTheme.titleText(context),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
