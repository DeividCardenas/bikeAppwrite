import 'package:get/get.dart';
import 'package:users/model/bike_model.dart';
import 'package:users/data/repositories/bike_repository.dart';

class BikeController extends GetxController {
  final BikeRepository repository;

  BikeController({required this.repository});

  final RxList<BikeModel> bikes = <BikeModel>[].obs;
  final RxBool isLoading = false.obs;
  final RxString error = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchBikes();
  }

  Future<void> fetchBikes() async {
    try {
      isLoading.value = true;
      error.value = '';
      final fetchedBikes = await repository.getBikes();
      bikes.assignAll(fetchedBikes);
    } catch (e) {
      error.value = e.toString();
      bikes.clear();
    } finally {
      isLoading.value = false;
    }
  }

  Future<bool> addBike(BikeModel bike) async {
    try {
      isLoading.value = true;
      error.value = '';
      final newBike = await repository.createBike(bike);
      bikes.add(newBike);
      return true;
    } catch (e) {
      error.value = e.toString();
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  Future<bool> updateBike(String bikeId, BikeModel bike) async {
    try {
      isLoading.value = true;
      error.value = '';
      final updatedBike = await repository.updateBike(bikeId, bike);
      final index = bikes.indexWhere((b) => b.id == bikeId);
      if (index != -1) {
        bikes[index] = updatedBike;
      } else {
        bikes.add(updatedBike);
      }
      return true;
    } catch (e) {
      error.value = e.toString();
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  Future<bool> deleteBike(String bikeId) async {
    try {
      isLoading.value = true;
      error.value = '';
      await repository.deleteBike(bikeId);
      bikes.removeWhere((bike) => bike.id == bikeId);
      return true;
    } catch (e) {
      error.value = e.toString();
      return false;
    } finally {
      isLoading.value = false;
    }
  }
}
