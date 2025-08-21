import 'package:get/get.dart';

class MySearchController extends GetxController {
  static MySearchController get instance => Get.find<MySearchController>();
  // Search input
  var query = "".obs;

  // Recent searches (like Instagram)
  var recentSearches = <String>[
    "Flutter",
    "Firebase",
    "AI Tools",
    "Mobile UI Design",
  ].obs;

  // Suggested results (like LinkedIn/YouTube mix)
  var suggestions = <String>[
    "Flutter GetX Tutorial",
    "Best UI Design Practices",
    "How to scale apps",
    "AI in Mobile Development",
  ].obs;

  // Fake search results (could be users, videos, posts)
  var results = <Map<String, dynamic>>[].obs;

  // Perform search
  void performSearch(String text) {
    query.value = text;

    if (text.isEmpty) {
      results.clear();
      return;
    }

    // Fake filtering (simulate search)
    results.value = suggestions
        .where((item) => item.toLowerCase().contains(text.toLowerCase()))
        .map((e) => {
      "title": e,
      "subtitle": "Trending in tech",
      "type": "post", // could be 'user', 'video', etc.
    })
        .toList();
  }

  // Clear recent search
  void clearRecent() {
    recentSearches.clear();
  }

  // Add to recent searches
  void addToRecent(String text) {
    if (text.isNotEmpty && !recentSearches.contains(text)) {
      recentSearches.insert(0, text);
    }
  }
}
