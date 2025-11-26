import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'app/views/car_rental_page.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Aturent',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: CarRentalPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}
