import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'portfolio_page.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _currentIndex = 1; // Default to Portfolio

  final List<Widget> _pages = [
    const Scaffold(body: Center(child: Text("Home Container"))),
    const PortfolioPage(),
    const Scaffold(body: Center(child: Text("Input Container"))),
    const Scaffold(body: Center(child: Text("Profile Container"))),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: Container(
        height: 75.h,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(25.r),
            topRight: Radius.circular(25.r),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 10,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildNavItem(0, 'Home', 'assets/icons/home.svg'),
            _buildNavItem(1, 'Portfolio', 'assets/icons/portfolio.svg'),
            _buildNavItem(2, 'Input', 'assets/icons/input.svg'),
            _buildNavItem(3, 'Profile', 'assets/icons/profile.svg'),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(int index, String label, String iconPath) {
    bool isSelected = _currentIndex == index;
    // Base color matches the provided Figma design (grey vs orange)
    final color =
        isSelected ? const Color(0xFFE2613D) : const Color(0xFFD6D6D6);

    return GestureDetector(
      onTap: () => setState(() => _currentIndex = index),
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 70.w,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            // Indicator above the active icon
            Stack(
              alignment: Alignment.topCenter,
              children: [
                Container(
                  width: double.infinity,
                  height: 3.h,
                  color: Colors.transparent, // Maintain height
                ),
                if (isSelected)
                  Container(
                    width: 32.w,
                    height: 3.h,
                    decoration: BoxDecoration(
                      color: const Color(0xFFE2613D),
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(3.r),
                        bottomRight: Radius.circular(3.r),
                      ),
                    ),
                  ),
              ],
            ),
            SizedBox(height: 10.h),
            SvgPicture.asset(
              iconPath,
              width: 24.w,
              height: 24.w,
              colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
            ),
            SizedBox(height: 4.h),
            Text(
              label,
              style: TextStyle(
                fontSize: 12.sp,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
