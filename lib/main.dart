import 'package:flutter/material.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'pages/main_page.dart';

void main() {
  runApp(const PortfolioApp());
}

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          title: 'Portfolio',
          debugShowCheckedModeBanner: false,

          theme: ThemeData(
            fontFamily: 'Inter',
            scaffoldBackgroundColor: const Color(0xFFF7F7F7),
            primarySwatch: Colors.orange,
            colorScheme: ColorScheme.fromSwatch(
              primarySwatch: Colors.orange,
              backgroundColor: const Color(0xFFF7F7F7),
            ),
          ),
          home: MainPage(),
        );
      },
    );
  }
}
