import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';
import '../Controller/home_controller.dart';
import '../constants/app_colors.dart';
import '../model/city_model.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  TextEditingController _searchController = TextEditingController();
  ScrollController _scrollController = ScrollController();
  HomeController controller = Get.put(HomeController());
  double _scrollThreshold = 150;

  @override
  void initState() {
    _scrollController.addListener((){
      if(!_scrollController.hasClients)return;
      if(_scrollController.position.extentAfter < _scrollThreshold && controller.hasNext){
        controller.CityData();
      }
    });
    super.initState();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: screenWidth * 0.05,
            vertical: screenHeight * 0.02,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  RichText(
                    text: TextSpan(
                      style: TextStyle(
                        fontSize: screenWidth * 0.035,
                        fontWeight: FontWeight.w400,
                        color: AppColors.black54,
                      ),
                      children: [
                        const TextSpan(text: "Good evening\n"),
                        TextSpan(
                          text: controller.name.value,
                          style: TextStyle(
                            fontSize: screenWidth * 0.065,
                            fontWeight: FontWeight.w900,
                            color: AppColors.black,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Obx(
                        () => CircleAvatar(
                      radius: screenWidth * 0.06,
                      backgroundColor: AppColors.primaryBlue,
                      child: Text(
                        controller.getInitials(),
                        style: TextStyle(
                          color: AppColors.white,
                          fontSize: screenWidth * 0.04,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: screenHeight * 0.025),

              TextField(
                controller: _searchController,
                onChanged: (value){
                  controller.searchCity(value);
                },
                style: TextStyle(
                  color: AppColors.black54,
                  fontSize: screenWidth * 0.038,
                ),
                decoration: InputDecoration(
                  hintText: "Search cities or countries...",
                  hintStyle: TextStyle(
                    color: AppColors.black38,
                    fontSize: screenWidth * 0.038,
                  ),
                  prefixIcon: Icon(
                    Icons.search,
                    color: AppColors.black54,
                    size: screenWidth * 0.055,
                  ),
                  filled: true,
                  fillColor: AppColors.white,
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide(color: Colors.grey.shade200),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide(color: Colors.grey.shade400),
                  ),
                ),
              ),

              SizedBox(height: screenHeight * 0.02),

              SingleChildScrollView(
                child: Obx(
                      () => SizedBox(
                    height: screenWidth * 0.12,
                    child: controller.isLoading.value
                        ? Shimmer.fromColors(
                      baseColor: Colors.grey.shade300,
                      highlightColor: Colors.grey.shade100,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: 5,
                        itemBuilder: (context, index) => Container(
                          width: screenWidth * 0.2,
                          margin: EdgeInsets.only(right: screenWidth * 0.03),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                      ),
                    )
                        : ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: controller.regions.length,
                      itemBuilder: (context, index) {
                        final bool isSelected =
                            controller.selectedIndex.value == index;

                        return Padding(
                          padding: EdgeInsets.only(right: screenWidth * 0.03),
                          child: TextButton(
                            onPressed: () {
                              controller.selectRegion(index);
                            },
                            style: TextButton.styleFrom(
                              backgroundColor: isSelected
                                  ? AppColors.primaryBlue
                                  : AppColors.white,
                              foregroundColor: isSelected
                                  ? AppColors.white
                                  : AppColors.black87,
                              padding: EdgeInsets.symmetric(
                                horizontal: screenWidth * 0.05,
                                vertical: screenWidth * 0.022,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                                side: BorderSide(
                                  color: isSelected
                                      ? AppColors.primaryBlue
                                      : Colors.grey.shade300,
                                ),
                              ),
                            ),
                            child: Text(
                              controller.regions[index],
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: screenWidth * 0.035,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),

              SizedBox(height: screenHeight * 0.025),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Cities",
                    style: TextStyle(
                      fontSize: screenWidth * 0.05,
                      fontWeight: FontWeight.w900,
                      color: AppColors.black,
                    ),
                  ),
                  GetBuilder<HomeController>(builder: (c){
                    return Text(
                      "${c.cities.length} results",
                      style: TextStyle(
                        fontSize: screenWidth * 0.035,
                        color: AppColors.black54,
                        fontWeight: FontWeight.w400,
                      ),
                    );
                  }),
                ],
              ),

              SizedBox(height: screenHeight * 0.015),

              GetBuilder<HomeController>(builder: (c){
                if (c.isCitiesLoading && c.cities.isEmpty) {
                  return Expanded(
                    child: Shimmer.fromColors(
                      baseColor: Colors.grey.shade300,
                      highlightColor: Colors.grey.shade100,
                      child: ListView.builder(
                        itemCount: 6,
                        physics: const NeverScrollableScrollPhysics(),
                        itemBuilder: (context, index) => Container(
                          height: screenHeight * 0.09,
                          margin: EdgeInsets.only(bottom: screenHeight * 0.015),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                      ),
                    ),
                  );
                }
                return Expanded(
                  child: ListView.builder(
                    controller: _scrollController,
                    itemCount: c.cities.length + (c.isCitiesLoading ? 1 : 0),
                    shrinkWrap: true,
                    physics: const BouncingScrollPhysics(),
                    itemBuilder: (context, index) {
                      if (index == c.cities.length) {
                        return Shimmer.fromColors(
                          baseColor: Colors.grey.shade300,
                          highlightColor: Colors.grey.shade100,
                          child: Container(
                            height: screenHeight * 0.06,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                        );
                      }
                      final city = c.cities[index];

                      return Container(
                        margin: EdgeInsets.only(bottom: screenHeight * 0.015),
                        padding: EdgeInsets.all(screenWidth * 0.035),
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.shade100,
                              blurRadius: 5,
                              spreadRadius: 2,
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Container(
                                  width: screenWidth * 0.12,
                                  height: screenWidth * 0.12,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Icon( Icons.location_city_outlined,
                                    size: screenWidth * 0.07,
                                  ),
                                ),
                                SizedBox(width: screenWidth * 0.035),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      city.name ?? '',
                                      style: TextStyle(
                                        fontSize: screenWidth * 0.042,
                                        fontWeight: FontWeight.bold,
                                        color: AppColors.black,
                                      ),
                                    ),
                                    SizedBox(height: screenHeight * 0.003),
                                    Text(
                                      "${city.country?? ''} · ${city.region ?? ''}",
                                      style: TextStyle(
                                        fontSize: screenWidth * 0.032,
                                        color: AppColors.black54,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            Text(
                              "${city.weather?.temperatureC?.toStringAsFixed(0) ?? '--'}°",
                              style: TextStyle(
                                fontSize: screenWidth * 0.055,
                                fontWeight: FontWeight.w900,
                                color: AppColors.black,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                );
              }),

              SizedBox(height: screenHeight * 0.02),

            ],
          ),
        ),
      ),
    );
  }
}
