import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../data/static_data.dart';
import '../widgets/portfolio_card.dart';

class PortfolioPage extends StatefulWidget {
  const PortfolioPage({super.key});

  @override
  State<PortfolioPage> createState() => _PortfolioPageState();
}

class _PortfolioPageState extends State<PortfolioPage> {
  final TextEditingController _searchController = TextEditingController();
  List<Map<String, String>> filteredData = [];

  @override
  void initState() {
    super.initState();
    filteredData = staticPortfolioData;
  }

  void _filterSearchResults(String query) {
    if (query.isEmpty) {
      setState(() {
        filteredData = staticPortfolioData;
      });
      return;
    }

    setState(() {
      filteredData =
          staticPortfolioData
              .where(
                (item) =>
                    item['title']!.toLowerCase().contains(query.toLowerCase()),
              )
              .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          title: Text(
            'Portfolio',
            style: TextStyle(
              color: Colors.black,
              fontSize: 18.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
          actions: [
            IconButton(
              onPressed: () {},
              icon: SvgPicture.asset(
                'assets/icons/bag.svg',
                width: 22.w,
                height: 22.h,
                colorFilter: const ColorFilter.mode(
                  Color(0xFFDF5532),
                  BlendMode.srcIn,
                ),
              ),
            ),
            IconButton(
              onPressed: () {},
              icon: Icon(
                Icons.notifications,
                size: 24.w,
                color: const Color(0xFFDF5532),
              ),
            ),
            SizedBox(width: 8.w),
          ],
          bottom: PreferredSize(
            preferredSize: Size.fromHeight(50.h),
            child: Column(
              children: [
                TabBar(
                  isScrollable: true,
                  tabAlignment: TabAlignment.start,
                  padding: EdgeInsets.zero,
                  labelColor: const Color(0xFFDF5532),
                  unselectedLabelColor: Colors.black,
                  indicatorColor: const Color(0xFFDF5532),
                  indicatorPadding: EdgeInsets.zero,
                  indicatorWeight: 3,
                  labelPadding: EdgeInsets.symmetric(horizontal: 20.w),
                  labelStyle: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                  ),
                  unselectedLabelStyle: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                  ),
                  tabs: const [
                    Tab(text: "Project"),
                    Tab(text: "Saved"),
                    Tab(text: "Shared"),
                    Tab(text: "Achievement"),
                  ],
                ),
                // Tiny border below the tab bar
                Container(color: const Color(0xFFEEEEEE), height: 1.h),
              ],
            ),
          ),
        ),
        body: TabBarView(
          children: [
            _buildProjectTab(),
            Container(), // Saved
            Container(), // Shared
            Container(), // Achievement
          ],
        ),
      ),
    );
  }

  Widget _buildProjectTab() {
    return Stack(
      children: [
        Column(
          children: [
            _buildSearchBar(),
            Expanded(
              child: ListView.builder(
                padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 80.h),
                itemCount: filteredData.length,
                itemBuilder: (context, index) {
                  return PortfolioCard(data: filteredData[index]);
                },
              ),
            ),
          ],
        ),
        Positioned(
          bottom: 20.h,
          left: 0,
          right: 0,
          child: Center(child: _buildFilterButton()),
        ),
      ],
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: EdgeInsets.all(12.w),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 8.w),
        height: 50.h,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: const Color(0xFFEEEEEE)),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,

          children: [
            Expanded(
              child: TextField(
                controller: _searchController,
                onChanged: _filterSearchResults,
                decoration: InputDecoration(
                  hintText: "Search a project",

                  hintStyle: TextStyle(
                    color: const Color.fromARGB(255, 157, 155, 155),
                    fontSize: 14.sp,
                  ),
                  border: InputBorder.none,

                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 5.w,
                    vertical: 5.h,
                  ),
                ),
              ),
            ),
            Container(
              width: 28.h,
              height: 28.h,
              decoration: BoxDecoration(
                color: const Color(0xFFDF5532),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Center(
                child: Icon(Icons.search, size: 15.w, color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterButton() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
      decoration: BoxDecoration(
        color: const Color(0xFFDF5532),
        borderRadius: BorderRadius.circular(30.r),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFDF5532).withValues(alpha: 0.3),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SvgPicture.asset(
            'assets/icons/filter.svg',
            width: 16.w,
            colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
          ),
          SizedBox(width: 8.w),
          Text(
            "Filter",
            style: TextStyle(
              color: Colors.white,
              fontSize: 14.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}
