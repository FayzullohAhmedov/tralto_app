import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:travel_app/models/app_theme.dart';
import '../../models/trip_package.dart';

class MyTripPage extends StatefulWidget {
  const MyTripPage({super.key});

  @override
  State<MyTripPage> createState() => _MyTripPageState();
}

class _MyTripPageState extends State<MyTripPage> {
  final List<TripPackage> _packages = [
    TripPackage(
      image: 'assets/cardimages/img2_1.png',
      title: 'Jammu Kashmir',
      subtitle: '2 days 3 night full package',
      rating: 4.8,
      isBookmarked: true,
    ),
    TripPackage(
      image: 'assets/cardimages/img2_2.png',
      title: 'Rome, Italy',
      subtitle: '2 days 3 night full package',
      rating: 4.7,
      isBookmarked: true,
    ),
    TripPackage(
      image: 'assets/cardimages/img2_3.png',
      title: 'Venezia',
      subtitle: '3 days 4 night full package',
      rating: 4.6,
    ),
    TripPackage(
      image: 'assets/cardimages/listimage/img.png',
      title: 'Singapore',
      subtitle: '5 days 6 night full package',
      rating: 4.9,
    ),
  ];

  int get _selectedCount => _packages.where((p) => p.isSelected).length;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.scaffold(context),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
            child: Row(
              children: [
                Text(
                  'Result found (',
                  style: GoogleFonts.ubuntu(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.titleText(context),
                  ),
                ),
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 250),
                  transitionBuilder: (child, anim) =>
                      ScaleTransition(scale: anim, child: child),
                  child: Text(
                    _packages.length.toString().padLeft(2, '0'),
                    key: ValueKey(_packages.length),
                    style: GoogleFonts.ubuntu(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: Colors.orange,
                    ),
                  ),
                ),
                Text(
                  ')',
                  style: GoogleFonts.ubuntu(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.titleText(context),
                  ),
                ),
                const Spacer(),
                if (_selectedCount > 0)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.orange.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      '$_selectedCount selected',
                      style: GoogleFonts.ubuntu(
                        fontSize: 12,
                        color: Colors.orange,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
              itemCount: _packages.length,
              separatorBuilder: (_, __) => const SizedBox(height: 16),
              itemBuilder: (context, index) => _TripCard(
                package: _packages[index],
                onCheckChanged: (val) {
                  setState(() => _packages[index].isSelected = val ?? false);
                },
                onBookmarkTap: () {
                  setState(
                    () => _packages[index].isBookmarked =
                        !_packages[index].isBookmarked,
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TripCard extends StatelessWidget {
  final TripPackage package;
  final ValueChanged<bool?> onCheckChanged;
  final VoidCallback onBookmarkTap;

  const _TripCard({
    required this.package,
    required this.onCheckChanged,
    required this.onBookmarkTap,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: package.isSelected
            ? Border.all(color: Colors.orange, width: 2)
            : Border.all(color: Colors.transparent, width: 2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.10),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(18),
        child: Stack(
          children: [
            SizedBox(
              height: 180,
              width: double.infinity,
              child: Image.asset(
                package.image,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => Container(
                  color: Colors.grey.shade300,
                  child: const Icon(
                    Icons.image_not_supported,
                    size: 48,
                    color: Colors.grey,
                  ),
                ),
              ),
            ),

            // ── Dark gradient overlay ─────────────────────────────────
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.black.withOpacity(0.75),
                    ],
                    stops: const [0.45, 1.0],
                  ),
                ),
              ),
            ),

            // ── Rating badge (top-left) ───────────────────────────────
            Positioned(
              top: 12,
              left: 12,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.55),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.star_rounded,
                      color: Colors.amber,
                      size: 16,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      package.rating.toString(),
                      style: GoogleFonts.ubuntu(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // ── Checkbox (top-left, below rating) ────────────────────
            Positioned(
              top: 10,
              left: 8,
              child: Transform.scale(
                scale: 1.1,
                child: Checkbox(
                  value: package.isSelected,
                  onChanged: onCheckChanged,
                  activeColor: Colors.orange,
                  checkColor: Colors.white,
                  side: const BorderSide(color: Colors.white, width: 2),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
              ),
            ),

            // ── Bookmark button (top-right) ───────────────────────────
            Positioned(
              top: 10,
              right: 10,
              child: GestureDetector(
                onTap: onBookmarkTap,
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 200),
                  child: Container(
                    key: ValueKey(package.isBookmarked),
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: package.isBookmarked
                          ? Colors.blue
                          : Colors.black.withOpacity(0.45),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(
                      package.isBookmarked
                          ? Icons.bookmark_rounded
                          : Icons.bookmark_border_rounded,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                ),
              ),
            ),

            // ── Title & subtitle (bottom-left) ────────────────────────
            Positioned(
              bottom: 14,
              left: 14,
              right: 56,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    package.title,
                    style: GoogleFonts.ubuntu(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    package.subtitle,
                    style: GoogleFonts.ubuntu(
                      color: Colors.white70,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
