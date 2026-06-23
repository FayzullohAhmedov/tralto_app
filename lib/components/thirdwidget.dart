import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:travel_app/models/app_theme.dart';
import 'package:travel_app/models/listcard.dart';

class ThirdWidget extends StatelessWidget {
  final Listcard package;

  const ThirdWidget({required this.package});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.fromLTRB(20, 0, 20, 10),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppTheme.container(context),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Container(
              width: 70,
              height: 70,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(package.image),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  package.name,
                  style: GoogleFonts.ubuntu(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.titleText(context),
                  ),
                ),
                SizedBox(height: 3),
                Row(
                  children: [
                    Icon(Icons.location_on, color: Color(0xFFE53E3E), size: 11),
                    SizedBox(width: 2),
                    Text(
                      package.location,
                      style: GoogleFonts.ubuntu(
                        fontSize: 11,
                        color: Color(0xFF6B7280),
                      ),
                    ),
                    Text(
                      ' • ',
                      style: GoogleFonts.ubuntu(
                        fontSize: 11,
                        color: Color(0xFF9CA3AF),
                      ),
                    ),
                    Text(
                      package.price,
                      style: GoogleFonts.ubuntu(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF6366F1),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 4),
                Row(
                  children: [
                    Icon(Icons.star, color: Color(0xFFFBBF24), size: 12),
                    SizedBox(width: 3),
                    Text(
                      '${package.rating} (${package.reviews})',
                      style: GoogleFonts.ubuntu(
                        fontSize: 11,
                        color: Color(0xFF6B7280),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
