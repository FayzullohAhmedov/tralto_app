import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:travel_app/models/app_theme.dart';

class FlightDetailsBottomSheet extends StatelessWidget {
  const FlightDetailsBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(20, 16, 20, 24),
      decoration: BoxDecoration(
        color: AppTheme.scaffold(context),
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              InkWell(
                onTap: () => Navigator.of(context).pop(),
                borderRadius: BorderRadius.circular(20),
                child: Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: AppTheme.titleText(context)),
                  ),
                  child: Icon(
                    Icons.close,
                    size: 18,
                    color: AppTheme.titleText(context),
                  ),
                ),
              ),
              Expanded(
                child: Center(
                  child: Padding(
                    padding: EdgeInsets.only(right: 36),
                    child: Text(
                      'Flight Details'.tr(),
                      style: GoogleFonts.ubuntu(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.titleText(context),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          const _FlightTicketCard(
            fromCode: 'NYC',
            fromCity: 'New York',
            toCode: 'SIN',
            toCity: 'Singapore',
            duration: '06h 30m',
            departTime: '19:00',
            departDate: 'June 07, 2023',
            arriveTime: '01:30',
            arriveDate: 'June 08, 2023',
            airline: 'American Airlines',
            price: '\$160',
            accentColor: Color(0xFFE53E3E),
            airlineIcon: Icons.flight_takeoff,
            airlineIconBg: Color(0xFFFFE5E5),
            airlineIconColor: Color(0xFFE53E3E),
          ),
          const SizedBox(height: 16),
          const _FlightTicketCard(
            fromCode: 'NYC',
            fromCity: 'New York',
            toCode: 'SIN',
            toCity: 'Singapore',
            duration: '07h 00m',
            departTime: '19:00',
            departDate: 'June 07, 2023',
            arriveTime: '02:00',
            arriveDate: 'June 08, 2023',
            airline: 'Lufthansa Airlines',
            price: '\$150',
            accentColor: Color(0xFFF5A623),
            airlineIcon: Icons.flight,
            airlineIconBg: Color(0xFFFFF3D6),
            airlineIconColor: Color(0xFFF5A623),
          ),
          SizedBox(height: 16),
          const _FlightTicketCard(
            fromCode: 'NYC',
            fromCity: 'New York',
            toCode: 'SIN',
            toCity: 'Singapore',
            duration: '06h 30m',
            departTime: '19:00',
            departDate: 'June 07, 2023',
            arriveTime: '01:30',
            arriveDate: 'June 08, 2023',
            airline: 'American Airlines',
            price: '\$160',
            accentColor: Color(0xFFE53E3E),
            airlineIcon: Icons.flight_takeoff,
            airlineIconBg: Color(0xFFFFE5E5),
            airlineIconColor: Color(0xFFE53E3E),
          ),
          const SizedBox(height: 16),
          const _FlightTicketCard(
            fromCode: 'NYC',
            fromCity: 'New York',
            toCode: 'SIN',
            toCity: 'Singapore',
            duration: '07h 00m',
            departTime: '19:00',
            departDate: 'June 07, 2023',
            arriveTime: '02:00',
            arriveDate: 'June 08, 2023',
            airline: 'Lufthansa Airlines',
            price: '\$150',
            accentColor: Color(0xFFF5A623),
            airlineIcon: Icons.flight,
            airlineIconBg: Color(0xFFFFF3D6),
            airlineIconColor: Color(0xFFF5A623),
          ),
        ],
      ),
    );
  }
}

class _FlightTicketCard extends StatelessWidget {
  final String fromCode;
  final String fromCity;
  final String toCode;
  final String toCity;
  final String duration;
  final String departTime;
  final String departDate;
  final String arriveTime;
  final String arriveDate;
  final String airline;
  final String price;
  final Color accentColor;
  final IconData airlineIcon;
  final Color airlineIconBg;
  final Color airlineIconColor;

  const _FlightTicketCard({
    required this.fromCode,
    required this.fromCity,
    required this.toCode,
    required this.toCity,
    required this.duration,
    required this.departTime,
    required this.departDate,
    required this.arriveTime,
    required this.arriveDate,
    required this.airline,
    required this.price,
    required this.accentColor,
    required this.airlineIcon,
    required this.airlineIconBg,
    required this.airlineIconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ClipPath(
          clipper: _TicketNotchClipper(),
          child: Container(
            decoration: BoxDecoration(
              color: AppTheme.container(context),
              border: Border.all(color: accentColor.withOpacity(0.4)),
              borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
            ),
            padding: EdgeInsets.fromLTRB(16, 14, 16, 18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      fromCode,
                      style: TextStyle(
                        color: accentColor,
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                      ),
                    ),
                    SizedBox(width: 4),
                    Container(
                      width: 6,
                      height: 6,
                      decoration: BoxDecoration(
                        color: accentColor,
                        shape: BoxShape.circle,
                      ),
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 6),
                        child: CustomPaint(
                          size: const Size(double.infinity, 1),
                          painter: _DashedLinePainter(
                            color: Colors.grey.shade300,
                          ),
                        ),
                      ),
                    ),
                    const Icon(
                      Icons.flight,
                      size: 16,
                      color: Color(0xFF3B82F6),
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 6),
                        child: CustomPaint(
                          size: const Size(double.infinity, 1),
                          painter: _DashedLinePainter(
                            color: Colors.grey.shade300,
                          ),
                        ),
                      ),
                    ),
                    Container(
                      width: 6,
                      height: 6,
                      decoration: const BoxDecoration(
                        color: Color(0xFF6C63FF),
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 4),
                    const Text(
                      'SIN',
                      style: TextStyle(
                        color: Color(0xFF6C63FF),
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      fromCity,
                      style: TextStyle(
                        color: Colors.grey.shade500,
                        fontSize: 12,
                      ),
                    ),
                    Text(
                      duration,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      ),
                    ),
                    Text(
                      toCity,
                      style: TextStyle(
                        color: Colors.grey.shade500,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          departTime,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          departDate,
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey.shade500,
                          ),
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          arriveTime,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          arriveDate,
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey.shade500,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        CustomPaint(
          size: const Size(double.infinity, 1),
          painter: _DashedLinePainter(color: accentColor.withOpacity(0.4)),
        ),
        ClipPath(
          clipper: _TicketBottomNotchClipper(),
          child: Container(
            decoration: BoxDecoration(
              color: AppTheme.container(context),
              border: Border.all(color: accentColor.withOpacity(0.4)),
              borderRadius: const BorderRadius.vertical(
                bottom: Radius.circular(16),
              ),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: airlineIconBg,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(airlineIcon, size: 16, color: airlineIconColor),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    airline,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                  ),
                ),
                Text(
                  price,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _TicketNotchClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    const double notchRadius = 8;
    final path = Path()..addRect(Rect.fromLTWH(0, 0, size.width, size.height));
    final leftNotch = Path()
      ..addOval(
        Rect.fromCircle(center: Offset(0, size.height), radius: notchRadius),
      );
    final rightNotch = Path()
      ..addOval(
        Rect.fromCircle(
          center: Offset(size.width, size.height),
          radius: notchRadius,
        ),
      );
    return Path.combine(
      PathOperation.difference,
      Path.combine(PathOperation.difference, path, leftNotch),
      rightNotch,
    );
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

class _TicketBottomNotchClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    const double notchRadius = 8;
    final path = Path()..addRect(Rect.fromLTWH(0, 0, size.width, size.height));
    final leftNotch = Path()
      ..addOval(
        Rect.fromCircle(center: const Offset(0, 0), radius: notchRadius),
      );
    final rightNotch = Path()
      ..addOval(
        Rect.fromCircle(center: Offset(size.width, 0), radius: notchRadius),
      );
    return Path.combine(
      PathOperation.difference,
      Path.combine(PathOperation.difference, path, leftNotch),
      rightNotch,
    );
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

class _DashedLinePainter extends CustomPainter {
  final Color color;

  const _DashedLinePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1;
    const dashWidth = 4.0;
    const dashSpace = 3.0;
    double startX = 0;
    while (startX < size.width) {
      canvas.drawLine(Offset(startX, 0), Offset(startX + dashWidth, 0), paint);
      startX += dashWidth + dashSpace;
    }
  }

  @override
  bool shouldRepaint(covariant _DashedLinePainter oldDelegate) => false;
}
