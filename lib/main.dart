import 'package:flutter/material.dart';

import 'core/theme.dart';
import 'data/portfolio_data.dart';
import 'pages/home_page.dart';

void main() => runApp(const PortfolioApp());

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: '${profile.nameAr} | ${profile.title}',
      theme: buildTheme(),
    
      builder: (context, child) => Directionality(
        textDirection: TextDirection.rtl,
        child: child ?? const SizedBox.shrink(),
      ),
      home: const HomePage(),
    );
  }
}
