import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:shoes_store/pages/search_page_detail.dart';

import '../controller/product_controller.dart';

class SearchPage extends StatelessWidget {
  SearchPage({super.key});
  TextEditingController textController = TextEditingController();
  final ProductController productController = Get.find<ProductController>();

void _handleSearch(BuildContext context) {
  String query = textController.text.trim();
  if (query.isNotEmpty) {
    productController.addSearchQuery(query);
    FocusScope.of(context).unfocus();
    Get.to(() => SearchPageDetail(searchQuery: query)); 
  }
}
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: Color(0xfff8f9fa),
        appBar: AppBar(
          leadingWidth: 65,
          backgroundColor: Color(0xfff8f9fb),
          automaticallyImplyLeading: false,
          title: Center(
            child: Text(
              "Search",
              style: TextStyle(fontSize: 20),
            ),
          ),
          
          
        ),
        body: Padding(
          padding: const EdgeInsets.only(left: 20, right: 20, top: 20),
          child: Column(
            spacing: 25,
            children: [
              TextFormField(
                textInputAction: TextInputAction.search,
                keyboardType: TextInputType.text,
                controller: textController,
                onFieldSubmitted: (_){
                  _handleSearch(context);
                 // Get.to(SearchPageDetail(searchQuery: ,));
                },
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.grey.withOpacity(0.1),
                  prefixIcon: Icon(
                    Icons.search,
                    color: Colors.black.withOpacity(0.5),
                  ),
                  contentPadding:
                      EdgeInsets.symmetric( vertical: 15),
                  hintText: "Search Your Shoes",
                  hintStyle:
                      TextStyle(color: Colors.black.withOpacity(0.5)),
                  border: OutlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.circular(15)
                  )
                ),
              ),
              Obx(() {
                return productController.searchHistory.isNotEmpty
                    ? Column(
                        spacing: 20,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('Recent',
                                  style: TextStyle(
                                      fontSize: 18, fontWeight: FontWeight.w400)),
                              Text('See all',
                                  style: TextStyle(
                                      fontSize: 14, color: Colors.blue)),
                            ],
                          ),
                          // Map the history items here
                          // Inside your Obx Column
                          Column(
                            spacing: 5,
                            children: productController.searchHistory
                                .asMap()
                                .entries
                                .map((entry) {
                              int index = entry.key; // This is the index
                              String query = entry.value; // This is the title
                              return historysearchText(
                                  title: query, index: index);
                            }).toList(),
                          ),
                        ],
                      )
                    : Padding(
                        padding: const EdgeInsets.only(top: 200),
                        child: Column(
                          children: [
                            SizedBox(height: 30.h), // Add some spacing
                            Icon(Icons.search, size: 30, color: Colors.grey),
                            Text("You have no recent searches"),
                          ],
                        ),
                      );
              })
            ],
          ),
        ),
      ),
    );
  }

  Widget historysearchText({required String title, required int index}) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            GestureDetector(
              onTap: () {
                textController.text = title;
                Get.to(SearchPageDetail(searchQuery: title,));
              },
              child: Container(
                height: 40,
                width: 310.w,
                color: Color(0xfff8f9fa),
                child: Row(
                  spacing: 20,
                  children: [
                    Icon(
                      Icons.restore_rounded,
                      size: 25,
                      color: Colors.black.withOpacity(0.5),
                    ),
                    Text(
                      title,
                      style: TextStyle(fontSize: 17),
                    ),
                  ],
                ),
              ),
            ),
            Row(
              children: [
                GestureDetector(
                  onTap: () {
                    productController.searchHistory.removeAt(index);
                  },
                  child: Icon(
                    Icons.close,
                    color: Colors.black.withOpacity(0.7),
                    size: 20,
                  ),
                )
              ],
            )
          ],
        )
      ],
    );
  }
}
