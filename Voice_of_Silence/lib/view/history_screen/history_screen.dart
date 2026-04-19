import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controller/themeController.dart';
import '../../core/resources/color_manager.dart';
import '../../core/resources/styles.dart';
import '../../core/responsive/responsive_helper.dart';
import '../../core/widget/main_text_field.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  TextEditingController searchController = TextEditingController();
  final themeController = Get.find<ThemeController>();

  String searchQuery = "";

  List<Map<String, dynamic>> allItems = [
    {"title": "Hello", "date": "Today", "isFavorite": true},
    {"title": "Item 2", "date": "Today", "isFavorite": false},
    {"title": "Item 3", "date": "This Week", "isFavorite": true},
    {"title": "Item 4", "date": "Yesterday", "isFavorite": false},
  ];

  @override
  void initState() {
    super.initState();
    searchController.addListener(() {
      setState(() {
        searchQuery = searchController.text.toLowerCase();
      });
    });
  }

  List<Map<String, dynamic>> getFilteredItems(int tabIndex) {
    List<Map<String, dynamic>> filtered = allItems;

    switch (tabIndex) {
      case 1:
        filtered =
            filtered.where((item) => item['date'] == 'Today').toList();
        break;
      case 2:
        filtered =
            filtered.where((item) => item['date'] == 'This Week').toList();
        break;
      case 3:
        filtered =
            filtered.where((item) => item['isFavorite'] == true).toList();
        break;
    }

    if (searchQuery.isNotEmpty) {
      filtered = filtered
          .where((item) =>
          item['title'].toLowerCase().contains(searchQuery))
          .toList();
    }

    return filtered;
  }

  @override
  Widget build(BuildContext context) {
    final responsive = context.responsive;

    return Scaffold(
      body: ResponsiveContainer(
        padding: EdgeInsets.all(responsive.scale(20)),
        child: Column(
          children: [
            BuildTextField(
              controller: searchController,
              backgroundColor:
              themeController.themeMode.value == ThemeMode.dark
                  ? ColorManager.white
                  : null,
              hint: "Search here".tr,
              textInputType: TextInputType.text,
              cursorColor: ColorManager.darkGreen,
              labelTextStyle:
              themeController.themeMode.value == ThemeMode.dark
                  ? TextStyles.font12BlackLight.copyWith(
                color: ColorManager.white,
                fontSize:
                responsive.scaleFontSize(12),
              )
                  : TextStyle(
                fontSize:
                responsive.scaleFontSize(12),
              ),
              prefixIcon: Icon(
                Icons.search,
                size: responsive.scaleIconSize(24),
              ),
            ),

            SizedBox(height: responsive.scale(20)),

            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildTab('All'.tr, 0),
                  _buildTab('Today'.tr, 1),
                  _buildTab('This Week'.tr, 2),
                  _buildTab('Favorites'.tr, 3),
                ],
              ),
            ),

            SizedBox(height: responsive.scale(20)),

            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (index) {
                  setState(() => _currentPage = index);
                },
                itemCount: 4,
                itemBuilder: (context, index) {
                  return _buildPageContent(index);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPageContent(int pageIndex) {
    final responsive = context.responsive;
    final items = getFilteredItems(pageIndex);

    if (items.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.inbox_outlined,
              size: responsive.scaleIconSize(64),
              color: Colors.grey,
            ),
            SizedBox(height: responsive.scale(16)),
            Text(
              'No items found',
              style: TextStyle(
                color: Colors.grey,
                fontSize: responsive.scaleFontSize(16),
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      itemCount: items.length,
      itemBuilder: (context, index) {
        return _buildHistoryCard(items[index]);
      },
    );
  }

  Widget _buildHistoryCard(Map<String, dynamic> item) {
    final responsive = context.responsive;

    return InkWell(
      onTap: () {
        debugPrint('Tapped on ${item['title']}');
      },
      child: Card(
        color: themeController.themeMode.value == ThemeMode.dark
            ? ColorManager.white
            : null,
        margin: EdgeInsets.only(bottom: responsive.scale(12)),
        shape: RoundedRectangleBorder(
          borderRadius:
          BorderRadius.circular(responsive.scale(12)),
        ),
        child: Padding(
          padding: EdgeInsets.all(responsive.scale(12)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    "Hello, How are you?",
                    style: TextStyles.font15blackBold.copyWith(
                      fontSize:
                      responsive.scaleFontSize(15),
                    ),
                  ),
                  const Spacer(),
                  Icon(
                    item['isFavorite']
                        ? Icons.favorite
                        : Icons.favorite_border,
                    color:
                    item['isFavorite'] ? Colors.red : Colors.grey,
                    size: responsive.scaleIconSize(20),
                  ),
                ],
              ),
              SizedBox(height: responsive.scale(10)),
              Row(
                children: [
                  Text(
                    "2 min ago",
                    style:
                    TextStyles.font12BlackBold.copyWith(
                      fontSize:
                      responsive.scaleFontSize(12),
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    onPressed: () {},
                    icon: Icon(
                      Icons.play_arrow,
                      size:
                      responsive.scaleIconSize(22),
                      color: ColorManager.primary,
                    ),
                  ),
                  IconButton(
                    onPressed: () {},
                    icon: Icon(
                      Icons.share_outlined,
                      size:
                      responsive.scaleIconSize(22),
                      color: ColorManager.darkGreen,
                    ),
                  ),
                  IconButton(
                    onPressed: () {},
                    icon: Icon(
                      Icons.delete,
                      size:
                      responsive.scaleIconSize(22),
                      color: Colors.red,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTab(String title, int index) {
    final responsive = context.responsive;

    return Padding(
      padding: EdgeInsets.only(right: responsive.scale(8)),
      child: GestureDetector(
        onTap: () {
          _pageController.animateToPage(
            index,
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
          );
        },
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: responsive.scale(20),
            vertical: responsive.scale(12),
          ),
          decoration: BoxDecoration(
            color: _currentPage == index
                ? ColorManager.darkGreen
                : Colors.grey[200],
            borderRadius:
            BorderRadius.circular(responsive.scale(20)),
          ),
          child: Text(
            title,
            style: TextStyle(
              fontSize:
              responsive.scaleFontSize(14),
              color: _currentPage == index
                  ? Colors.white
                  : Colors.black,
              fontWeight: _currentPage == index
                  ? FontWeight.w600
                  : FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    searchController.dispose();
    _pageController.dispose();
    super.dispose();
  }
}
