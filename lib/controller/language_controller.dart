import 'package:get/get.dart';

class LanguageController extends GetxController {
  // Store the title of the selected language (more reliable than index when filtering)
  var selectedLanguageTitle = "English".obs; 

  // The master list of data
  final List<Map<String, String>> allLanguages = [
    {"title": "English", "subtitle": "English"},
    {"title": "ខ្មែរ", "subtitle": "Khmer"},
    {"title": "English(Australia)", "subtitle": "English(Australia)"},
    {"title": "English(South Africa)", "subtitle": "English(South Africa)"},
    {"title": "English(United Kingdom)", "subtitle": "English(United Kingdom)"},
  ];

  // The list that actually shows in the UI
  var filteredLanguages = <Map<String, String>>[].obs;

  @override
  void onInit() {
    super.onInit();
    // Show all languages by default
    filteredLanguages.assignAll(allLanguages);
  }

  // Filter logic for the search bar
  void filterLanguages(String query) {
    if (query.isEmpty) {
      filteredLanguages.assignAll(allLanguages);
    } else {
      var result = allLanguages.where((lang) {
        return lang['title']!.toLowerCase().contains(query.toLowerCase()) ||
               lang['subtitle']!.toLowerCase().contains(query.toLowerCase());
      }).toList();
      filteredLanguages.assignAll(result);
    }
  }

  void selectLanguage(String title) {
    selectedLanguageTitle.value = title;
  }
}