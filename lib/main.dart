import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'languages/landing_language.dart';
import 'pages/mateblue_landing_page.dart';
import 'pages/website_policy_page.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MateBlue',
      debugShowCheckedModeBanner: false,
      home: kIsWeb
          ? const MateBlueLandingPage()
          : const Scaffold(body: Center(child: Text('Hello World!'))),
      routes: {
        if (kIsWeb)
          for (final policy in WebsitePolicy.values)
            policy.route: (context) {
              final language = ModalRoute.settingsOf(context)?.arguments;
              return WebsitePolicyPage(
                policy: policy,
                language: language is LandingLanguage
                    ? language
                    : LandingLanguage.es,
              );
            },
      },
    );
  }
}
