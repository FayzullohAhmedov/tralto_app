import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:travel_app/models/app_theme.dart';

class MyTripScreen extends StatefulWidget {
  const MyTripScreen({super.key});

  @override
  State<MyTripScreen> createState() => _MyTripScreenState();
}

enum _TripTab { packages, flight, hotel }

class _MyTripScreenState extends State<MyTripScreen> {
  _TripTab _selectedTab = _TripTab.flight;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.scaffold(context),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),
              const SizedBox(height: 20),
              _buildTabSelector(),
              const SizedBox(height: 20),
              Expanded(child: _buildTabContent()),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: Colors.orange, width: 2),
            image: const DecorationImage(
              image: NetworkImage('https://i.pravatar.cc/100?img=12'),
              fit: BoxFit.cover,
            ),
          ),
        ),
        Text(
          'MyTrip',
          style: GoogleFonts.ubuntu(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: AppTheme.titleText(context),
          ),
        ),
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: AppTheme.titleText(context),
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 8,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: Icon(
            Icons.grid_view_rounded,
            size: 20,
            color: AppTheme.scaffold(context),
          ),
        ),
      ],
    );
  }

  Widget _buildTabSelector() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _TabItem(
          emoji: '📦',
          label: 'Packages',
          isSelected: _selectedTab == _TripTab.packages,
          onTap: () => setState(() => _selectedTab = _TripTab.packages),
        ),
        _TabItem(
          emoji: '✈️',
          label: 'Flight',
          isSelected: _selectedTab == _TripTab.flight,
          onTap: () => setState(() => _selectedTab = _TripTab.flight),
        ),
        _TabItem(
          emoji: '🏨',
          label: 'Hotel',
          isSelected: _selectedTab == _TripTab.hotel,
          onTap: () => setState(() => _selectedTab = _TripTab.hotel),
        ),
      ],
    );
  }

  Widget _buildTabContent() {
    switch (_selectedTab) {
      case _TripTab.packages:
        return const _PackagesTabView();
      case _TripTab.flight:
        return const _FlightTabView();
      case _TripTab.hotel:
        return const _HotelTabView();
    }
  }
}


class _TabItem extends StatelessWidget {
  final String emoji;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _TabItem({
    required this.emoji,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: isSelected
                    ? const Color(0xFF3B82F6)
                    : Colors.transparent,
                width: 1.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.04),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            alignment: Alignment.center,
            child: Text(emoji, style: const TextStyle(fontSize: 26)),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: isSelected
                  ? const Color(0xFF3B82F6)
                  : Colors.grey.shade500,
            ),
          ),
        ],
      ),
    );
  }
}


class _FlightTabView extends StatelessWidget {
  const _FlightTabView();

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        _FlightTicketCard(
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
        ),
        SizedBox(height: 16),
        _FlightTicketCard(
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
        ),
      ],
    );
  }
}

class _FlightTicketCard extends StatelessWidget {
  final String fromCode, fromCity, toCode, toCity, duration;
  final String departTime, departDate, arriveTime, arriveDate;
  final String airline, price;
  final Color accentColor;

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
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.scaffold(context),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: accentColor.withOpacity(0.35)),
      ),
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                fromCode,
                style: GoogleFonts.ubuntu(
                  color: accentColor,
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                ),
              ),
              const SizedBox(width: 4),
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
                    painter: _DashedLinePainter(color: Colors.grey.shade300),
                  ),
                ),
              ),
              const Icon(Icons.flight, size: 16, color: Color(0xFF3B82F6)),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  child: CustomPaint(
                    size: const Size(double.infinity, 1),
                    painter: _DashedLinePainter(color: Colors.grey.shade300),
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
                style: GoogleFonts.ubuntu(color: Colors.grey.shade500, fontSize: 12),
              ),
              Text(
                duration,
                style: GoogleFonts.ubuntu(
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                ),
              ),
              Text(
                toCity,
                style: TextStyle(color: Colors.grey.shade500, fontSize: 12),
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
                    style: TextStyle(fontSize: 12, color: Colors.grey.shade500),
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
                    style: TextStyle(fontSize: 12, color: Colors.grey.shade500),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          CustomPaint(
            size: const Size(double.infinity, 1),
            painter: _DashedLinePainter(color: accentColor.withOpacity(0.4)),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Row(
              children: [
                Container(
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                    color: accentColor.withOpacity(0.12),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.flight_takeoff,
                    size: 15,
                    color: accentColor,
                  ),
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
        ],
      ),
    );
  }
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


class _PackagesTabView extends StatefulWidget {
  const _PackagesTabView();

  @override
  State<_PackagesTabView> createState() => _PackagesTabViewState();
}

class _PackagesTabViewState extends State<_PackagesTabView> {
  final Set<int> _bookmarked = {};

  final List<_ImageCardData> _packages = const [
    _ImageCardData(
      rating: '4.8',
      title: 'Jammu Kashmir',
      subtitle: '2 days 3 night full package',
      imageUrl: 'https://picsum.photos/seed/kashmir/400/240',
    ),
    _ImageCardData(
      rating: '4.7',
      title: 'Rome, Italy',
      subtitle: '2 days 3 night full package',
      imageUrl: 'https://picsum.photos/seed/rome/400/240',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Result found (${_packages.length.toString().padLeft(2, '0')})',
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 12),
        Expanded(
          child: ListView.separated(
            itemCount: _packages.length,
            separatorBuilder: (_, __) => const SizedBox(height: 16),
            itemBuilder: (context, index) {
              return _ImageInfoCard(
                data: _packages[index],
                isBookmarked: _bookmarked.contains(index),
                bookmarkColor: const Color(0xFF3B82F6),
                onBookmarkTap: () => setState(() {
                  _bookmarked.contains(index)
                      ? _bookmarked.remove(index)
                      : _bookmarked.add(index);
                }),
              );
            },
          ),
        ),
      ],
    );
  }
}

// ---------------- HOTEL TAB ----------------

class _HotelTabView extends StatefulWidget {
  const _HotelTabView();

  @override
  State<_HotelTabView> createState() => _HotelTabViewState();
}

class _HotelTabViewState extends State<_HotelTabView> {
  final Set<int> _bookmarked = {};

  final List<_ImageCardData> _hotels = const [
    _ImageCardData(
      rating: '4.8',
      title: 'Sea Beach Hotel',
      subtitle: '\$30 / Per Day',
      imageUrl: 'https://picsum.photos/seed/seabeach/400/240',
    ),
    _ImageCardData(
      rating: '4.6',
      title: 'The Enchanted Garden',
      subtitle: '\$35 / Per Day',
      imageUrl: 'https://picsum.photos/seed/enchantedgarden/400/240',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: _hotels.length,
      separatorBuilder: (_, __) => const SizedBox(height: 16),
      itemBuilder: (context, index) {
        return _ImageInfoCard(
          data: _hotels[index],
          isBookmarked: _bookmarked.contains(index),
          bookmarkColor: Colors.white,
          onBookmarkTap: () => setState(() {
            _bookmarked.contains(index)
                ? _bookmarked.remove(index)
                : _bookmarked.add(index);
          }),
        );
      },
    );
  }
}

// ---------------- Umumiy rasmli karta (Packages/Hotel uchun) ----------------

class _ImageCardData {
  final String rating;
  final String title;
  final String subtitle;
  final String imageUrl;

  const _ImageCardData({
    required this.rating,
    required this.title,
    required this.subtitle,
    required this.imageUrl,
  });
}

class _ImageInfoCard extends StatelessWidget {
  final _ImageCardData data;
  final bool isBookmarked;
  final Color bookmarkColor;
  final VoidCallback onBookmarkTap;

  const _ImageInfoCard({
    required this.data,
    required this.isBookmarked,
    required this.bookmarkColor,
    required this.onBookmarkTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 170,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.network(
              data.imageUrl,
              fit: BoxFit.cover,
              loadingBuilder: (context, child, progress) => progress == null
                  ? child
                  : Container(color: Colors.grey.shade200),
              errorBuilder: (context, error, stackTrace) =>
                  Container(color: Colors.grey.shade300),
            ),
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, Colors.black.withOpacity(0.6)],
                  stops: const [0.4, 1.0],
                ),
              ),
            ),
            Positioned(
              top: 10,
              left: 10,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.star, size: 13, color: Color(0xFFFFC107)),
                    const SizedBox(width: 3),
                    Text(
                      data.rating,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: Colors.black87,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
              top: 10,
              right: 10,
              child: GestureDetector(
                onTap: onBookmarkTap,
                child: Container(
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.3),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    isBookmarked ? Icons.bookmark : Icons.bookmark_border,
                    size: 16,
                    color: bookmarkColor == Colors.white
                        ? Colors.white
                        : bookmarkColor,
                  ),
                ),
              ),
            ),
            Positioned(
              left: 14,
              right: 14,
              bottom: 12,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    data.title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    data.subtitle,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.white.withOpacity(0.9),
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
