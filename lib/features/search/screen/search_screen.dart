import 'package:coding_tip/features/search/controller/search_controller.dart';
import 'package:flutter/material.dart';
import '../../../app_importer.dart';

class SearchScreen extends StatelessWidget {

  SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final MySearchController controller = MySearchController.instance;
    final theme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text("Search",),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.clear, color: Colors.white),
          onPressed: () => Get.back(),
        ),
      ),
      body: Column(
        children: [
          // 🔎 Search Field
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              onChanged: controller.performSearch,
              onSubmitted: controller.addToRecent,
              decoration: InputDecoration(
                hintText: "Search...",
                prefixIcon: Icon(Icons.search, color: theme.onSurface),
                filled: true,
                fillColor: theme.surfaceBright,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          // 📌 Body
          Expanded(
            child: Obx(() {
              if (controller.query.isEmpty) {
                // Show recent + suggestions
                return ListView(
                  children: [
                    if (controller.recentSearches.isNotEmpty)
                      _buildSection(
                        title: "Recent Searches",
                        items: controller.recentSearches,
                        theme: theme,
                      ),
                    _buildSection(
                      title: "Suggestions",
                      items: controller.suggestions,
                      theme: theme,
                    ),
                  ],
                );
              } else if (controller.results.isEmpty) {
                return Center(
                  child: Text("No results found",
                      style: TextStyle(color: theme.onSurface)),
                );
              } else {
                // Show search results (like LinkedIn posts / YouTube videos)
                return ListView.builder(
                  itemCount: controller.results.length,
                  itemBuilder: (context, index) {
                    final item = controller.results[index];
                    return ListTile(
                      leading: CircleAvatar(
                        backgroundColor: theme.primary,
                        child: Icon(Icons.search, color: theme.onPrimary),
                      ),
                      title: Text(item["title"],
                          style: TextStyle(color: theme.onSurface)),
                      subtitle: Text(item["subtitle"],
                          style: TextStyle(color: theme.onSurfaceVariant)),
                      onTap: () => controller.addToRecent(item["title"]),
                    );
                  },
                );
              }
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildSection(
      {required String title,
        required List<String> items,
        required ColorScheme theme}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(title,
              style:
              TextStyle(fontWeight: FontWeight.bold, color: theme.onSurface)),
        ),
        ...items.map(
              (e) => ListTile(
            leading: Icon(Icons.history, color: theme.onSurfaceVariant),
            title: Text(e, style: TextStyle(color: theme.onSurface)),
            onTap: () => MySearchController.instance.performSearch(e),
          ),
        ),
        const Divider(),
      ],
    );
  }
}
