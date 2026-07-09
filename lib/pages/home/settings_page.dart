import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:travel_app/models/app_theme.dart';
import 'package:travel_app/providers/theme_provider.dart';

import '../../components/language_button.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool _notification = true;
  bool _emailNotification = false;

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();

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
          "Settings".tr(),
          style: GoogleFonts.ubuntu(
            color: AppTheme.titleText(context),
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          LanguageButton(),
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
          padding: EdgeInsets.all(20),
          child: Column(
            children: [
              _buildToggleItem('Notification'.tr(), _notification, (val) {
                setState(() => _notification = val);
              }),
              Divider(height: 1),
              _buildToggleItem('Dark Mode'.tr(), themeProvider.isDarkMode, (val) {
                themeProvider.toggleTheme(val);
              }),
              Divider(height: 1),
              _buildToggleItem('Email Notification'.tr(), _emailNotification, (val) {
                setState(() => _emailNotification = val);
              }),
              Divider(height: 1),
              _buildArrowItem('About App'.tr(), () {}),
              Divider(height: 1),
              _buildArrowItem('Share App'.tr(), () {}),
              Divider(height: 1),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildToggleItem(String title, bool value, Function(bool) onChanged) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 14),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: GoogleFonts.ubuntu(
              fontSize: 15,
              color: AppTheme.titleText(context),
            ),
          ),
          Switch(value: value, onChanged: onChanged, activeColor: Colors.blue),
        ],
      ),
    );
  }

  Widget _buildArrowItem(String title, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 18),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: GoogleFonts.ubuntu(
                fontSize: 15,
                color: AppTheme.titleText(context),
              ),
            ),
            Icon(Icons.chevron_right, color: AppTheme.titleText(context)),
          ],
        ),
      ),
    );
  }
}
