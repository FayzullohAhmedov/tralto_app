import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:travel_app/models/app_theme.dart';

import '../../models/second_card.dart';

class SavedPage extends StatefulWidget {
  const SavedPage({super.key});

  @override
  State<SavedPage> createState() => _SavedPageState();
}

class _SavedPageState extends State<SavedPage> {
  int _selectedTab = 0;

  final List<String> _tabs = ['Packages'.tr(), 'Flight'.tr(), 'Places'.tr(), 'Hotel'.tr()];

  final List<Map<String, dynamic>> _items = [
    {
      'image': 'assets/cardimages/img2_1.png',
      'title': 'Jammu Kashmir'.tr(),
      'subtitle': '2 days 3 night full package'.tr(),
      'rating': 4.8,
    },
    {
      'image': 'assets/cardimages/img2_2.png',
      'title': 'Rome, Italy'.tr(),
      'subtitle': '2 days 3 night full package'.tr(),
      'rating': 4.7,
    },
  ];

  List<SecondCard> popularItems = [
    SecondCard(
      image: "assets/cardimages/img2_1.png",
      title: 'The Blue House'.tr(),
      subtitle: '2 days 3 night full package'.tr(),
      rating: 4.8,
    ),
    SecondCard(
      image: "assets/cardimages/img2_2.png",
      title: 'Mountain Retreat'.tr(),
      subtitle: '3 days 4 night adventure'.tr(),
      rating: 4.6,
    ),
    SecondCard(
      image: "assets/cardimages/img2_3.png",
      title: 'Dubai'.tr(),
      subtitle: '5 days 6 night luxury stay'.tr(),
      rating: 4.9,
    ),
  ];

  final List<IconData> _tabIcons = [
    Icons.inventory_2_outlined,
    Icons.flight,
    Icons.location_on_outlined,
    Icons.hotel_outlined,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        leading: Center(
          child: Container(
            margin: EdgeInsets.only(left: 20),
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: Colors.orange,
            ),
            child: Image.asset("assets/images/img_2.png"),
          ),
        ),
        title: Text(
          "Saved".tr(),
          style: GoogleFonts.ubuntu(
            color: AppTheme.titleText(context),
            fontWeight: .bold,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(
              Icons.grid_view_rounded,
              color: AppTheme.titleText(context),
            ),
          ),
        ],
        backgroundColor: AppTheme.scaffold(context),
      ),
      backgroundColor: AppTheme.scaffold(context),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(_tabs.length, (index) {
                  final isSelected = _selectedTab == index;
                  return GestureDetector(
                    onTap: () => setState(() => _selectedTab = index),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected ? Colors.white : Colors.transparent,
                        borderRadius: BorderRadius.circular(12),
                        border: isSelected
                            ? Border.all(color: Colors.orange, width: 1.5)
                            : null,
                      ),
                      child: Column(
                        children: [
                          Icon(
                            _tabIcons[index],
                            color: isSelected ? Colors.orange : Colors.grey,
                            size: 22,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            _tabs[index],
                            style: GoogleFonts.ubuntu(
                              fontSize: 11,
                              color: isSelected ? Colors.orange : Colors.grey,
                              fontWeight: isSelected
                                  ? FontWeight.bold
                                  : FontWeight.normal,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ),

              const SizedBox(height: 20),

              Text(
                'Result found (${_items.length})'.tr(),
                style: GoogleFonts.ubuntu(
                  fontSize: 24,
                  color: AppTheme.titleText(context),
                  fontWeight: .bold,
                ),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: ListView.separated(
                  itemCount: _items.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 16),
                  itemBuilder: (context, index) {
                    final item = _items[index];
                    return ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Stack(
                        children: [
                          Image.asset(
                            item['image'],
                            height: 180,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),

                          // Gradient
                          Container(
                            height: 180,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  Colors.transparent,
                                  Colors.black.withOpacity(0.7),
                                ],
                              ),
                            ),
                          ),

                          // Rating
                          Positioned(
                            top: 12,
                            left: 12,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.star,
                                    color: Colors.orange,
                                    size: 14,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    '${item['rating']}',
                                    style: GoogleFonts.ubuntu(
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),

                          // Bookmark
                          Positioned(
                            top: 12,
                            right: 12,
                            child: Container(
                              padding: const EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                color: Colors.blue.withOpacity(0.8),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const Icon(
                                Icons.bookmark,
                                color: Colors.white,
                                size: 18,
                              ),
                            ),
                          ),

                          // Title & subtitle
                          Positioned(
                            bottom: 16,
                            left: 16,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item['title'],
                                  style: GoogleFonts.ubuntu(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                                Text(
                                  item['subtitle'],
                                  style: GoogleFonts.ubuntu(
                                    fontSize: 12,
                                    color: Colors.white70,
                                  ),
                                ),
                              ],
                            ),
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
      ),
    );
  }
}
