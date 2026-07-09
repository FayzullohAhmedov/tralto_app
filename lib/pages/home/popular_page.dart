import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:travel_app/models/app_theme.dart';

import '../../components/firstcarwidget.dart';
import '../../models/first_card.dart';

class PopularPage extends StatefulWidget {
  const PopularPage({super.key});

  @override
  State<PopularPage> createState() => _PopularPageState();
}

class _PopularPageState extends State<PopularPage> {
  List<FirstCard> Cards = [
    FirstCard(
      name: 'The Blue House',
      location: 'East Evritania',
      rating: 4.9,
      price: '\$90/Night'.tr(),
      image: "assets/cardimages/img_3.png",
      icon: Icons.account_balance_outlined,
    ),
    FirstCard(
      name: 'The Lind Boracay',
      location: 'Santorini',
      rating: 4.7,
      price: '\$110/Night'.tr(),
      image: "assets/cardimages/img_4.png",
      icon: Icons.home_outlined,
    ),
    FirstCard(
      name: 'Southern Resort',
      location: 'Bali, Indonesia',
      rating: 4.8,
      price: '\$75/Night'.tr(),
      image: "assets/cardimages/img_5.png",
      icon: Icons.forest_outlined,
    ),
    FirstCard(
      name: 'Apanemo Resort',
      location: 'East Evritania',
      rating: 4.9,
      price: '\$90/Night'.tr(),
      image: "assets/cardimages/img.png",
      icon: Icons.account_balance_outlined,
    ),
    FirstCard(
      name: 'Laguna Resort',
      location: 'Santorini',
      rating: 4.7,
      price: '\$110/Night'.tr(),
      image: "assets/cardimages/img_1.png",
      icon: Icons.home_outlined,
    ),
    FirstCard(
      name: 'Ocean Breeze',
      location: 'Bali, Indonesia',
      rating: 4.8,
      price: '\$75/Night'.tr(),
      image: "assets/cardimages/img_2.png",
      icon: Icons.forest_outlined,
    ),
  ];

  void showSortDialog(BuildContext context) {
    int selectedIndex = 0;
    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              shape: RoundedRectangleBorder(borderRadius: .circular(20)),
              title: Text(
                "Sort By".tr(),
                style: GoogleFonts.ubuntu(
                  color: AppTheme.titleText(context),
                  fontWeight: .bold,
                ),
              ),
              content: Column(
                mainAxisSize: .min,
                children: [
                  _buildOption(
                    title: "Price".tr(),
                    selected: selectedIndex == 0,
                    onTap: () {
                      setState(() => selectedIndex = 0);
                    },
                  ),
                  SizedBox(height: 12),
                  _buildOption(
                    title: "Price".tr(),
                    selected: selectedIndex == 0,
                    onTap: () {
                      setState(() => selectedIndex = 0);
                    },
                  ),
                  SizedBox(height: 12),
                  _buildOption(
                    title: "Price".tr(),
                    selected: selectedIndex == 0,
                    onTap: () {
                      setState(() => selectedIndex = 0);
                    },
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Text(
                    "Cancel".tr(),
                    style: GoogleFonts.ubuntu(
                      color: AppTheme.titleText(context),
                    ),
                  ),
                ),
                ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Text(
                    "Apply".tr(),
                    style: GoogleFonts.ubuntu(
                      color: AppTheme.titleText(context),
                    ),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  Widget _buildOption({
    required String title,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: .circular(12),
      child: Container(
        padding: .symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          borderRadius: .circular(12),
          border: .all(color: selected ? Colors.blue : Colors.grey.shade300),
        ),
        child: Row(
          children: [
            Expanded(child: Text(title)),
            Icon(
              selected ? Icons.radio_button_checked : Icons.radio_button_off,
              color: Colors.blue,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.scaffold(context),
      appBar: AppBar(
        backgroundColor: AppTheme.scaffold(context),
        centerTitle: true,
        title: Text(
          "Popular Packages".tr(),
          style: GoogleFonts.ubuntu(
            fontWeight: .bold,
            color: AppTheme.titleText(context),
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Result found (${Cards.length})".tr(),
                  style: GoogleFonts.ubuntu(
                    color: AppTheme.titleText(context),
                    fontSize: 20,
                  ),
                ),
                IconButton(
                  onPressed: () {
                    showSortDialog(context);
                  },
                  icon: Icon(Icons.swap_vert, color: Colors.blue, size: 20),
                ),
              ],
            ),
            SizedBox(height: 20),
            Expanded(
              child: ListView.separated(
                itemCount: Cards.length,
                separatorBuilder: (_, _) => SizedBox(height: 14),
                itemBuilder: (context, i) {
                  return FirstCardWidget(card: Cards[i]);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
