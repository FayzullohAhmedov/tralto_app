import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:travel_app/models/app_theme.dart';

class HotelDetailsBottomSheet extends StatefulWidget {
  const HotelDetailsBottomSheet({super.key});

  @override
  State<HotelDetailsBottomSheet> createState() =>
      _HotelDetailsBottomSheetState();
}

class _HotelDetailsBottomSheetState extends State<HotelDetailsBottomSheet> {
  int _selectedIndex = 1;

  final Set<int> _bookmarked = {};

  final List<_HotelData> _hotels = const [
    _HotelData(
      rating: '4.9',
      title: 'The Golden Beach',
      price: '\$17.25',
      imageUrl: 'https://picsum.photos/seed/goldenbeach/400/240',
    ),
    _HotelData(
      rating: '4.8',
      title: 'Swiming  Pool Hotel',
      price: '\$19.95',
      imageUrl: 'https://picsum.photos/seed/poolhotel/400/240',
    ),
    _HotelData(
      rating: '4.8',
      title: 'Mountain Village Resort',
      price: '\$14.50',
      imageUrl: 'https://picsum.photos/seed/mountainresort/400/240',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.75,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      expand: false,
      builder: (context, scrollController) {
        return Container(
          padding: EdgeInsets.fromLTRB(20, 16, 20, 20),
          decoration: BoxDecoration(
            color: AppTheme.scaffold(context),
            borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
          ),
          child: Column(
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
                          'Hotel Details'.tr(),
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
              const SizedBox(height: 16),

              Expanded(
                child: ListView.separated(
                  controller: scrollController,
                  itemCount: _hotels.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 16),
                  itemBuilder: (context, index) {
                    final hotel = _hotels[index];
                    return _HotelCard(
                      data: hotel,
                      isSelected: _selectedIndex == index,
                      isBookmarked: _bookmarked.contains(index),
                      onTap: () => setState(() => _selectedIndex = index),
                      onBookmarkTap: () => setState(() {
                        if (_bookmarked.contains(index)) {
                          _bookmarked.remove(index);
                        } else {
                          _bookmarked.add(index);
                        }
                      }),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _HotelData {
  final String rating;
  final String title;
  final String price;
  final String imageUrl;

  const _HotelData({
    required this.rating,
    required this.title,
    required this.price,
    required this.imageUrl,
  });
}

class _HotelCard extends StatelessWidget {
  final _HotelData data;
  final bool isSelected;
  final bool isBookmarked;
  final VoidCallback onTap;
  final VoidCallback onBookmarkTap;

  const _HotelCard({
    required this.data,
    required this.isSelected,
    required this.isBookmarked,
    required this.onTap,
    required this.onBookmarkTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        height: 160,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? const Color(0xFFE53E3E) : Colors.transparent,
            width: 2,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(18),
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.network(
                data.imageUrl,
                fit: BoxFit.cover,
                loadingBuilder: (context, child, progress) {
                  if (progress == null) return child;
                  return Container(color: Colors.grey.shade200);
                },
                errorBuilder: (context, error, stackTrace) =>
                    Container(color: Colors.grey.shade300),
              ),
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.black.withOpacity(0.55),
                    ],
                    stops: const [0.4, 1.0],
                  ),
                ),
              ),
              Positioned(
                top: 10,
                left: 10,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.star,
                        size: 13,
                        color: Color(0xFFFFC107),
                      ),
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
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              // Title + price (bottom-left)
              Positioned(
                left: 12,
                right: 12,
                bottom: 10,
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
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: data.price,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                          TextSpan(
                            text: '/per day'.tr(),
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.white.withOpacity(0.85),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
