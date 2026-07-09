import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class LanguageButton extends StatelessWidget {
  const LanguageButton({super.key});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.language),
      onPressed: () => _showLanguageDialog(context),
    );
  }

  void _showLanguageDialog(BuildContext context) {
    final currentLocale = context.locale;

    final languages = [
      {'code': 'en', 'name': 'English'},
      {'code': 'ru', 'name': 'Русский'},
      {'code': 'uz', 'name': 'O\'zbekcha'},
    ];

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text('select_language'.tr()),
          contentPadding: const EdgeInsets.symmetric(vertical: 12),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: languages.map((lang) {
              final isSelected = currentLocale.languageCode == lang['code'];

              return ListTile(
                title: Text(lang['name']!),
                trailing: isSelected
                    ? const Icon(Icons.check_circle, color: Colors.green)
                    : null,
                onTap: () {
                  dialogContext.setLocale(Locale(lang['code']!));
                  Navigator.pop(dialogContext);
                },
              );
            }).toList(),
          ),
        );
      },
    );
  }
}