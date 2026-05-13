import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/histrory_controller.dart';
import '../controller/product_controller.dart';

class HistoryPage extends StatelessWidget {
  HistoryPage({super.key});

final ProductController productController = Get.find<ProductController>();
final HistoryController historyController = Get.put(HistoryController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text("History"),
      ),
      backgroundColor: Color(0xfff2f3f8),
      body: Obx(() {
        if (historyController.isLoading.value) {
          return Center(child: CircularProgressIndicator());
        }

        if (historyController.orders.isEmpty) {
          return Center(child: Text("No orders yet"));
        }
        return ListView.builder(
          itemCount: historyController.orders.length,
          itemBuilder: (context, index) {
            final order = historyController.orders[index];
            final item = order.items.first;

            return Padding(
              padding: const EdgeInsets.only(top: 10,left: 15,right: 15),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                ),
                padding: EdgeInsets.all(15),
                child: Row(
                  mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.title,
                          style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700),
                        ),
                        SizedBox(height: 5),
                        Row(
                          spacing: 5,
                          children: [
                            Icon(Icons.access_time,size: 15,color: Colors.black.withOpacity(0.5),),
                            Text(
                              order.createdAt.substring(0, 20),
                              style: TextStyle(
                                  color: Colors.grey),
                            ),
                          ],
                        ),
                        
                        Image.network(
                          item.thumbnail,
                          height: 60,
                          width: 90,
                          fit: BoxFit.cover,
                        ),
                      ],
                    ),
                     Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.end,
                      mainAxisAlignment:
                          MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 15,
                              vertical: 3),
                          decoration: BoxDecoration(
                            color: Color(0xfff2f3f8),
                            borderRadius:
                                BorderRadius.circular(5),
                          ),
                          child: Text(
                           order.status,
                          
                            style: TextStyle(
                                  color:  Colors.green,
                              fontWeight:
                                  FontWeight.w600,
                            ),
                          ),
                        ),
                        SizedBox(height: 20),
                        Text(
                          "\$ ${order.totalAmount}",
                          style: TextStyle(
                              fontSize: 17,
                              fontWeight:
                                  FontWeight.w600),
                        ),
                        SizedBox(height: 10,),
                        Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: Text("Quality: ${item.quantity}",style: TextStyle(fontSize: 15),),
                        ),
                      ],
                    )
                  ],
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
