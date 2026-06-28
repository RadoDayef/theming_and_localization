import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:theming_and_localization/core/theming/theming.dart';

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool isEnabled = false;
  ThemeMode themeMode = .light;

  void toggleTheme() {
    setState(() {
      themeMode = themeMode == .light ? .dark : .light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      locale: context.locale,
      supportedLocales: context.supportedLocales,
      localizationsDelegates: context.localizationDelegates,
      debugShowCheckedModeBanner: false,
      theme: Theming.lightTheme,
      darkTheme: Theming.darkTheme,
      themeMode: themeMode,
      home: Scaffold(
        appBar: AppBar(title: Text("homeScreen".tr()), leading: Icon(Icons.home)),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextFormField(
                onChanged: (value) {
                  if (value.length > 8) {
                    setState(() {
                      isEnabled = true;
                    });
                  }
                },
              ),
              ElevatedButton(onPressed: () => toggleTheme(), child: Text("toggleTheme".tr())),
              ElevatedButton(onPressed: () => context.setLocale(Locale("ar")), child: Text("toggleLanguage".tr())),
            ],
          ),
        ),
      ),
    );
  }
}
