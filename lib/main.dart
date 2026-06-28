import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:theming_and_localization/app/my_app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await EasyLocalization.ensureInitialized();
  runApp(EasyLocalization(path: "assets/translations", fallbackLocale: Locale("en"), supportedLocales: [Locale("ar"), Locale("en")], child: MyApp()));
}
