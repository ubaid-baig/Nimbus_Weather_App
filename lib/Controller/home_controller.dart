import 'dart:async';
import 'dart:convert';

import 'package:get/get.dart';
import '../constants/api_constants.dart';
import '../model/cities_weather_model.dart';
import '../model/city_model.dart';
import 'api_controller.dart';

class HomeController extends GetxController {
  int cityPage = 1;
  bool hasNext = true;
  bool isCitiesLoading = false;
  List<City> cities = [];
  Timer? searchTimer;
  String searchText = '';
  int requestNo = 0;

  @override
  void onInit(){
    RegionChip();
    CityData();
    super.onInit();
  }

  @override
  void onClose() {
    searchTimer?.cancel();
    super.onClose();
  }

  searchCity(String value){
    searchTimer?.cancel();
    searchTimer = Timer(Duration(milliseconds: 1500), (){
      searchText = value.trim();
      CityData(reset: true);
    });
  }

  selectRegion(int index){
    if (selectedIndex.value == index) return;
    selectedIndex.value = index;
    CityData(reset: true);
  }

  RxString name = "Ubaid Baig".obs;
  RxBool isLoading = true.obs;
  String getInitials() {
    List<String> parts = name.value.trim().split(' ');

    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    } else if (parts.isNotEmpty && parts[0].isNotEmpty) {
      return parts[0][0].toUpperCase();
    }
    return '';
  }

  RxList<String> regions = ["All"].obs;

  RxInt selectedIndex = 0.obs;

  Future<void> RegionChip() async {
    try {
      var response = await ApiController().get(
        url: ApiConstants.regionApi,
      );
      if (response.$1 == 200 || response.$1 == 201) {
        var regionResponse = jsonDecode(response.$2)['data'];
        for (var i in regionResponse){
          regions.add(i['name']);
        }
      }
    } catch (e) {
      print(e);
    }
    finally{
      isLoading.value = false;
    }
  }

  Future<void> CityData({bool reset = false}) async {
    if (reset){
      requestNo++;
      cities.clear();
      hasNext = true;
      cityPage = 1;
      isCitiesLoading = false;
    }
    if (isCitiesLoading || !hasNext) return;

    Map<String, String> queryParams = {};
    if(selectedIndex.value != 0){
      queryParams.addAll({'region' : regions[selectedIndex.value]});
    }
    if(searchText.isNotEmpty){
      queryParams.addAll({'search': searchText});
    }
    queryParams.addAll({'page' : cityPage.toString(), 'limit' : '8'});

    int myRequest = requestNo;
    isCitiesLoading = true;
    update();
    try {
      var cityResponse = await ApiController().get(
        url: ApiConstants.cityApi,
        queryParams : queryParams
      );
      if (myRequest != requestNo) return;
      if (cityResponse.$1 == 200 || cityResponse.$1 == 201) {
        final citiesWeather = citiesWeatherFromJson(cityResponse.$2);
        if(citiesWeather.data != null){
          cities.addAll(citiesWeather.data!);
          hasNext = citiesWeather.meta?.hasNext ?? false;
          cityPage++;
        }
      }
    } catch (e) {
      print(e);
    }
    finally{
      if (myRequest == requestNo) {
        isCitiesLoading = false;
        update();
      }
    }
  }

}
