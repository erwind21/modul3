import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/car_controller.dart';

class CarRentalPage extends StatelessWidget {
  final CarController controller = Get.put(CarController());
  final TextEditingController searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('🚗 Autorent'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: searchController,
              decoration: InputDecoration(
                labelText: 'Cari Brand Mobil',
                hintText: 'Toyota, Honda, Suzuki...',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.search),
              ),
            ),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                controller.fetchCarsWithHttp(make: searchController.text);
              },
              child: Text('Cari dengan HTTP'),
              style: ElevatedButton.styleFrom(
                minimumSize: Size(double.infinity, 50),
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
              ),
            ),
            SizedBox(height: 8),
            ElevatedButton(
              onPressed: () {
                controller.fetchCarsWithDio(make: searchController.text);
              },
              child: Text('Cari dengan DIO'),
              style: ElevatedButton.styleFrom(
                minimumSize: Size(double.infinity, 50),
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
              ),
            ),
            SizedBox(height: 8),
            ElevatedButton(
              onPressed: () {
                controller.chainedRequest(searchController.text, 3);
              },
              child: Text('Chained Request'),
              style: ElevatedButton.styleFrom(
                minimumSize: Size(double.infinity, 50),
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
              ),
            ),
            SizedBox(height: 16),
            Obx(() {
              if (controller.httpTime.value > 0 ||
                  controller.dioTime.value > 0) {
                return Card(
                  child: Padding(
                    padding: EdgeInsets.all(12),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Column(
                          children: [
                            Text(
                              'HTTP',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            Text(
                              '${controller.httpTime.value}ms',
                              style: TextStyle(
                                fontSize: 18,
                                color: Colors.blue,
                              ),
                            ),
                          ],
                        ),
                        Column(
                          children: [
                            Text(
                              'DIO',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            Text(
                              '${controller.dioTime.value}ms',
                              style: TextStyle(
                                fontSize: 18,
                                color: Colors.orange,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              }
              return SizedBox.shrink();
            }),
            SizedBox(height: 16),
            Obx(() {
              if (controller.isLoading.value) {
                return CircularProgressIndicator();
              }
              return SizedBox.shrink();
            }),
            Expanded(
              child: Obx(() {
                if (controller.carList.isEmpty) {
                  return Center(
                    child: Text('Belum ada data. Coba cari mobil!'),
                  );
                }

                return ListView.builder(
                  itemCount: controller.carList.length,
                  itemBuilder: (context, index) {
                    final car = controller.carList[index];
                    return Card(
                      margin: EdgeInsets.only(bottom: 12),
                      child: ListTile(
                        leading: Icon(
                          Icons.directions_car,
                          size: 40,
                          color: Colors.blue,
                        ),
                        title: Text(
                          '${car.make} ${car.model}',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Text(
                          '${car.year} | ${car.transmission} | ${car.fuelType}',
                        ),
                        trailing: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              'Rp ${car.pricePerDay.toStringAsFixed(0)}',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.green,
                              ),
                            ),
                            Text('/hari', style: TextStyle(fontSize: 10)),
                          ],
                        ),
                      ),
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
}
