import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:ambapenat/model/phone_sales_model.dart';

class DashboardController extends GetxController {
  final tmp = GetStorage();

  final currentIndex = 0.obs;

  var token = ''.obs;
  var username = ''.obs;
  var email = ''.obs;

  final isLoading = false.obs;
  final totalRevenue = 0.obs;
  final unitsSold = 0.obs;
  final availableStock = 0.obs;
  final lowStockCount = 0.obs;
  final topPhones = <PhoneItem>[].obs;

  @override
  void onInit() {
    super.onInit();
    token.value = tmp.read('token') ?? '';
    username.value = tmp.read('name') ?? '';
    email.value = tmp.read('email') ?? '';
    dashboard();
  }

  void changeTab(int index) {
    currentIndex.value = index;
  }

  Future<void> dashboard() async {
    if (isLoading.value) return;
    isLoading.value = true;

    try {
      await Future.delayed(const Duration(milliseconds: 300));

      totalRevenue.value = 48500000;
      unitsSold.value = 6;
      availableStock.value = 42;
      lowStockCount.value = 2;
      topPhones.assignAll([
        PhoneItem(
          id: 1,
          brand: 'Apple',
          modelName: 'iPhone 15 Pro',
          storage: '256GB',
          price: 18500000,
          stock: 5,
        ),
        PhoneItem(
          id: 2,
          brand: 'Samsung',
          modelName: 'Galaxy S24 Ultra',
          storage: '512GB',
          price: 19999000,
          stock: 3,
        ),
        PhoneItem(
          id: 3,
          brand: 'Xiaomi',
          modelName: '14T Pro',
          storage: '512GB',
          price: 8499000,
          stock: 8,
        ),
      ]);
    } finally {
      isLoading.value = false;
    }
  }
}