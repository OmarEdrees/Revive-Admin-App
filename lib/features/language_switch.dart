import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:revive_admin/generated/locale_keys.g.dart';

class LanguageSwitch extends StatelessWidget {
  const LanguageSwitch({super.key});

  @override
  Widget build(BuildContext context) {
    final isEnglish = context.locale.languageCode == 'en';

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          LocaleKeys.Splash_changeLanguage.tr(),
          style: const TextStyle(
              fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 5),
          child: Switch(
            activeColor: Colors.black,
            value: isEnglish,
            onChanged: (value) {
              if (value) {
                context.setLocale(const Locale('en'));
              } else {
                context.setLocale(const Locale('ar'));
              }
            },
          ),
        ),
      ],
    );
  }
}
