import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:travel_app/models/app_theme.dart';
import 'package:travel_app/pages/home/search_flight_page.dart';

class FlightOffer {
  final String airline;
  final String airlineLogo;
  final String from;
  final String fromCode;
  final String to;
  final String toCode;
  final String duration;
  final String departTime;
  final String arriveTime;
  final String date;
  final int price;

  const FlightOffer({
    required this.airline,
    required this.airlineLogo,
    required this.from,
    required this.fromCode,
    required this.to,
    required this.toCode,
    required this.duration,
    required this.departTime,
    required this.arriveTime,
    required this.date,
    required this.price,
  });
}

final _flights = [
  FlightOffer(
    airline: 'American Airlines'.tr(),
    airlineLogo: '✈',
    from: 'New York'.tr(),
    fromCode: 'NYC',
    to: 'Singapore'.tr(),
    toCode: 'SIN',
    duration: '06h 30m',
    departTime: '19:00',
    arriveTime: '01:30',
    date: 'August 25, 2023'.tr(),
    price: 160,
  ),
  FlightOffer(
    airline: 'Lufthansa Airlines'.tr(),
    airlineLogo: '✈',
    from: 'New York'.tr(),
    fromCode: 'NYC',
    to: 'Singapore'.tr(),
    toCode: 'SIN',
    duration: '07h 00m',
    departTime: '19:00',
    arriveTime: '02:00',
    date: 'August 25, 2023'.tr(),
    price: 150,
  ),
  FlightOffer(
    airline: 'Singapore Airlines'.tr(),
    airlineLogo: '✈',
    from: 'New York'.tr(),
    fromCode: 'NYC',
    to: 'Singapore'.tr(),
    toCode: 'SIN',
    duration: '08h 15m',
    departTime: '10:00',
    arriveTime: '02:15',
    date: 'August 25, 2023'.tr(),
    price: 210,
  ),
  FlightOffer(
    airline: 'Emirates'.tr(),
    airlineLogo: '✈',
    from: 'New York'.tr(),
    fromCode: 'NYC',
    to: 'Singapore'.tr(),
    toCode: 'SIN',
    duration: '09h 45m',
    departTime: '14:00',
    arriveTime: '05:45',
    date: 'August 25, 2023'.tr(),
    price: 195,
  ),
];

const _blue = Color(0xFF3AA8F8);
const _green = Color(0xFF4CAF50);
const _orange = Color(0xFFFF9800);
const _purple = Color(0xFF7C4DFF);

class FlightPage extends StatefulWidget {
  const FlightPage({super.key});

  @override
  State<FlightPage> createState() => _FlightPageState();
}

class _FlightPageState extends State<FlightPage> {
  late final List<DateTime> _days;
  late DateTime _selectedDay;
  late final ScrollController _dateScrollCtrl;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    final firstDay = DateTime(now.year, now.month, 1);
    final lastDay = DateTime(now.year, now.month + 1, 0);
    _days = List.generate(lastDay.day, (i) => firstDay.add(Duration(days: i)));
    _selectedDay = now;
    _dateScrollCtrl = ScrollController();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final idx = _selectedDay.day - 1;
      final offset = idx * 72.0;
      _dateScrollCtrl.animateTo(
        offset.clamp(0, _dateScrollCtrl.position.maxScrollExtent),
        duration: Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    });
  }

  @override
  void dispose() {
    _dateScrollCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: Column(
        children: [
          _DateStrip(
            days: _days,
            selectedDay: _selectedDay,
            controller: _dateScrollCtrl,
            onSelect: (d) => setState(() => _selectedDay = d),
          ),
          Expanded(child: _FlightsPanel(selectedDay: _selectedDay)),
        ],
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      centerTitle: true,
      backgroundColor: AppTheme.scaffold(context),
      elevation: 0,
      title: Text(
        "Flights".tr(),
        style: GoogleFonts.ubuntu(
          fontWeight: .bold,
          color: AppTheme.titleText(context),
        ),
      ),
      actions: [
        IconButton(
          icon: Icon(Icons.search, color: AppTheme.titleText(context)),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => SearchFlightPage()),
            );
          },
        ),
      ],
    );
  }
}

class _DateStrip extends StatelessWidget {
  final List<DateTime> days;
  final DateTime selectedDay;
  final ScrollController controller;
  final ValueChanged<DateTime> onSelect;

  const _DateStrip({
    required this.days,
    required this.selectedDay,
    required this.controller,
    required this.onSelect,
  });

  static const _weekNames = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppTheme.scaffold(context),
      padding: EdgeInsets.symmetric(vertical: 12),
      child: SizedBox(
        height: 72,
        child: ListView.separated(
          controller: controller,
          scrollDirection: Axis.horizontal,
          padding: EdgeInsets.symmetric(horizontal: 16),
          itemCount: days.length,
          separatorBuilder: (_, _) => SizedBox(width: 8),
          itemBuilder: (context, i) {
            final day = days[i];
            final isSelected =
                day.day == selectedDay.day &&
                day.month == selectedDay.month &&
                day.year == selectedDay.year;
            final weekName = _weekNames[day.weekday - 1];
            return GestureDetector(
              onTap: () => onSelect(day),
              child: AnimatedContainer(
                duration: Duration(milliseconds: 200),
                width: 56,
                decoration: BoxDecoration(
                  color: isSelected ? _green : AppTheme.container(context),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: isSelected ? _green : AppTheme.container(context),
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      weekName,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                        color: isSelected
                            ? Colors.white
                            : AppTheme.titleText(context),
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      '${day.day}',
                      style: GoogleFonts.ubuntu(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: isSelected
                            ? Colors.white
                            : AppTheme.titleText(context),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _FlightsPanel extends StatelessWidget {
  final DateTime selectedDay;

  const _FlightsPanel({required this.selectedDay});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: _blue,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      child: Column(
        children: [
          Container(
            margin: EdgeInsets.only(top: 10),
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.5),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(20, 14, 20, 0),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    '${_flights.length} flights available New-York to Singapore'.tr(),
                    style: GoogleFonts.ubuntu(
                      color: AppTheme.titleText(context),
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: [
                      Text(
                        'Sort by :'.tr(),
                        style: GoogleFonts.ubuntu(
                          color: Colors.white,
                          fontSize: 12,
                        ),
                      ),
                      Text(
                        'Price'.tr(),
                        style: GoogleFonts.ubuntu(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(width: 4),
                      Icon(
                        Icons.keyboard_arrow_down,
                        color: Colors.white,
                        size: 16,
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 8),
                Container(
                  padding: EdgeInsets.all(7),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(Icons.tune, color: Colors.white, size: 16),
                ),
              ],
            ),
          ),
          SizedBox(height: 14),
          Expanded(
            child: ListView.separated(
              padding: EdgeInsets.fromLTRB(16, 0, 16, 24),
              itemCount: _flights.length,
              separatorBuilder: (_, _) => SizedBox(height: 14),
              itemBuilder: (_, i) => _FlightCard(flight: _flights[i]),
            ),
          ),
        ],
      ),
    );
  }
}

class _FlightCard extends StatelessWidget {
  final FlightOffer flight;

  const _FlightCard({required this.flight});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.container(context),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.07),
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(20, 18, 20, 0),
            child: Column(
              children: [
                Row(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              flight.fromCode,
                              style: GoogleFonts.ubuntu(
                                color: _orange,
                                fontWeight: FontWeight.w700,
                                fontSize: 15,
                              ),
                            ),
                            SizedBox(width: 4),
                            _DotIndicator(color: _orange),
                          ],
                        ),
                        Text(
                          flight.from,
                          style: GoogleFonts.ubuntu(
                            fontSize: 12,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                    Expanded(
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 8),
                        child: Row(
                          children: [
                            Expanded(
                              child: _DashedLine(
                                color: AppTheme.titleText(context),
                              ),
                            ),
                            Icon(Icons.flight, color: _blue, size: 22),
                            Expanded(
                              child: _DashedLine(
                                color: AppTheme.titleText(context),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Row(
                          children: [
                            _DotIndicator(color: _purple),
                            SizedBox(width: 4),
                            Text(
                              flight.toCode,
                              style: TextStyle(
                                color: _purple,
                                fontWeight: FontWeight.w700,
                                fontSize: 15,
                              ),
                            ),
                          ],
                        ),
                        Text(
                          flight.to,
                          style: TextStyle(fontSize: 12, color: Colors.grey),
                        ),
                      ],
                    ),
                  ],
                ),
                Center(
                  child: Text(
                    flight.duration,
                    style: GoogleFonts.ubuntu(
                      fontWeight: FontWeight.w700,
                      fontSize: 13,
                      color: AppTheme.titleText(context),
                    ),
                  ),
                ),
                SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _TimeBlock(
                      time: flight.departTime,
                      date: flight.date,
                      align: CrossAxisAlignment.start,
                    ),
                    _TimeBlock(
                      time: flight.arriveTime,
                      date: flight.date,
                      align: CrossAxisAlignment.end,
                    ),
                  ],
                ),
              ],
            ),
          ),
          _TicketDivider(),
          Padding(
            padding: EdgeInsets.fromLTRB(20, 12, 20, 16),
            child: Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: AppTheme.titleText(context),
                      width: 1.5,
                    ),
                  ),
                  child: Center(
                    child: Text(
                      flight.airlineLogo,
                      style: GoogleFonts.ubuntu(fontSize: 16),
                    ),
                  ),
                ),
                SizedBox(width: 10),
                Text(
                  flight.airline,
                  style: GoogleFonts.ubuntu(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
                Spacer(),
                Text(
                  '\$${flight.price}',
                  style: GoogleFonts.ubuntu(
                    fontWeight: FontWeight.w800,
                    fontSize: 20,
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

class _DotIndicator extends StatelessWidget {
  final Color color;

  const _DotIndicator({required this.color});

  @override
  Widget build(BuildContext context) => Container(
    width: 8,
    height: 8,
    decoration: BoxDecoration(shape: BoxShape.circle, color: color),
  );
}

class _DashedLine extends StatelessWidget {
  final Color color;

  const _DashedLine({required this.color});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (_, constraints) {
        final count = (constraints.maxWidth / 6).floor();
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(
            count,
            (_) => Container(width: 3, height: 1.5, color: color),
          ),
        );
      },
    );
  }
}

class _TimeBlock extends StatelessWidget {
  final String time;
  final String date;
  final CrossAxisAlignment align;

  const _TimeBlock({
    required this.time,
    required this.date,
    required this.align,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: align,
      children: [
        Text(
          time,
          style: GoogleFonts.ubuntu(fontWeight: FontWeight.w800, fontSize: 18),
        ),
        Text(date, style: GoogleFonts.ubuntu(color: Colors.grey, fontSize: 11)),
      ],
    );
  }
}

class _TicketDivider extends StatelessWidget {
  const _TicketDivider();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Transform.translate(
            offset: Offset(-12, 0),
            child: Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(color: _blue, shape: BoxShape.circle),
            ),
          ),

          Expanded(child: _DashedLine(color: AppTheme.titleText(context))),

          Transform.translate(
            offset: Offset(12, 0),
            child: Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(color: _blue, shape: BoxShape.circle),
            ),
          ),
        ],
      ),
    );
  }
}
