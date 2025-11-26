import 'package:get/get.dart';
import '../models/car_model.dart';
import '../services/http_service.dart';
import '../services/dio_service.dart';

class CarController extends GetxController {
  final httpService = HttpService();
  final dioService = DioService();

  var isLoading = false.obs;
  var carList = <CarModel>[].obs;
  var errorMessage = ''.obs;

  var httpTime = 0.obs;
  var dioTime = 0.obs;

  // Fetch dengan HTTP
  Future<void> fetchCarsWithHttp({String? make}) async {
    isLoading.value = true;
    errorMessage.value = '';

    final stopwatch = Stopwatch()..start();

    try {
      final cars = await httpService.getCars(make: make);
      stopwatch.stop();

      httpTime.value = stopwatch.elapsedMilliseconds;
      carList.value = cars;

      Get.snackbar(
        '✅ HTTP Berhasil',
        'Ditemukan ${cars.length} mobil dalam ${stopwatch.elapsedMilliseconds}ms',
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      stopwatch.stop();
      errorMessage.value = 'Error: $e';
      Get.snackbar('❌ Error', 'Gagal mengambil data');
    } finally {
      isLoading.value = false;
    }
  }

  // Fetch dengan Dio
  Future<void> fetchCarsWithDio({String? make}) async {
    isLoading.value = true;
    errorMessage.value = '';

    final stopwatch = Stopwatch()..start();

    try {
      final cars = await dioService.getCars(make: make);
      stopwatch.stop();

      dioTime.value = stopwatch.elapsedMilliseconds;
      carList.value = cars;

      Get.snackbar(
        '✅ DIO Berhasil',
        'Ditemukan ${cars.length} mobil dalam ${stopwatch.elapsedMilliseconds}ms',
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      stopwatch.stop();
      errorMessage.value = 'Error: $e';
      Get.snackbar('❌ Error', 'Gagal mengambil data');
    } finally {
      isLoading.value = false;
    }
  }

  // Chained Request: Cari mobil -> Check ketersediaan -> Hitung total
  Future<void> chainedRequest(String make, int days) async {
    isLoading.value = true;
    errorMessage.value = '';

    try {
      // Step 1: Cari mobil
      Get.snackbar('🔍', 'Mencari mobil $make...');
      final cars = await httpService.getCars(make: make);

      if (cars.isEmpty) {
        Get.snackbar('❌', 'Mobil tidak ditemukan');
        isLoading.value = false;
        return;
      }

      carList.value = cars;

      // Step 2: Check ketersediaan
      Get.snackbar('⏳', 'Mengecek ketersediaan...');
      final available = await httpService.checkAvailability(cars.first.model);

      // Step 3: Hitung total
      if (available) {
        final totalPrice = cars.first.pricePerDay * days;
        Get.snackbar(
          '✅ Tersedia!',
          '${cars.first.make} ${cars.first.model}\n${days} hari = Rp ${totalPrice.toStringAsFixed(0)}',
          duration: Duration(seconds: 4),
        );
      }
    } catch (e) {
      errorMessage.value = 'Error: $e';
      Get.snackbar('❌ Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}
