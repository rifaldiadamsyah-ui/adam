import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:ambapenat/model/phone_sales_model.dart';

class CatalogController extends GetxController {
  final tmp = GetStorage();

  var token = ''.obs;
  final isLoading = false.obs;
  final phones = <PhoneItem>[].obs;

  @override
  void onInit() {
    super.onInit();
    token.value = tmp.read('token') ?? '';
    fetchPhones();
  }

  Future<void> fetchPhones() async {
    if (isLoading.value) return;
    isLoading.value = true;

    try {
      await Future.delayed(const Duration(milliseconds: 300));

      phones.assignAll([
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
        PhoneItem(
          id: 4,
          brand: 'OPPO',
          modelName: 'Reno 12 Pro 5G',
          storage: '512GB',
          price: 7999000,
          stock: 6,
        ),
      ]);
    } finally {
      isLoading.value = false;
    }
  }
}