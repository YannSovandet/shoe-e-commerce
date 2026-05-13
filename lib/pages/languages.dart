import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../controller/language_controller.dart'; // Ensure correct path

class Languages extends StatelessWidget {
  Languages({super.key});

  // Initialize the controller
  final LanguageController controller = Get.put(LanguageController());

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    
    return Scaffold(
      backgroundColor: const Color(0xfff7f9fb),
      body: SafeArea(
        child: Column(
          children: [
            // SEARCH BAR SECTION
            Padding(
              padding: const EdgeInsets.all(15),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 35.h,
                      width: size.width - 110,
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10)),
                      child: TextField(
                        onChanged: (value) => controller.filterLanguages(value),
                        decoration: InputDecoration(
                            contentPadding: const EdgeInsets.symmetric(horizontal: 10),
                            hintText: "Search languages",
                            hintStyle: TextStyle(color: Colors.black.withOpacity(0.3)),
                            prefixIcon: Icon(Icons.search, size: 20, color: Colors.black.withOpacity(0.3)),
                            border: OutlineInputBorder(borderSide: BorderSide.none)),
                      ),
                    ),
                  ),
                  TextButton(
                      onPressed: () => Get.back(),
                      child: Text("Cancel", style: TextStyle(fontSize: 16.sp, color: Colors.blueAccent)))
                ],
              ),
            ),
            
            // LIST OF LANGUAGES
            Expanded(
              child: Obx(() {
                if (controller.filteredLanguages.isEmpty) {
                  return const Center(child: Text("No languages found"));
                }
                
                return ListView.builder(
                  itemCount: controller.filteredLanguages.length,
                  itemBuilder: (context, index) {
                    final lang = controller.filteredLanguages[index];
                    return _buildTextlang(
                      title: lang['title']!,
                      subtitle: lang['subtitle']!,
                    );
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextlang({required String title, required String subtitle}) {
    return Obx(() {
      // Check if this specific item is the selected one
      bool isSelected = controller.selectedLanguageTitle.value == title;

      return InkWell(
        onTap: () => controller.selectLanguage(title),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, 
                        style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 17)),
                      Text(subtitle, 
                        style: TextStyle(color: Colors.black.withOpacity(0.5), fontSize: 15)),
                    ],
                  ),
                  if (isSelected)
                    const Icon(Icons.check, color: Colors.blueAccent)
                  else
                    const SizedBox(width: 24, height: 24),
                ],
              ),
            ),
            Divider(color: Colors.black.withOpacity(0.1), indent: 15, endIndent: 15),
          ],
        ),
      );
    });
  }
}