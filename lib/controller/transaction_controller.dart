import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class TransactionController extends GetxController {
  final tmp = GetStorage();

  var token = ''.obs;
  final isLoading = false.obs;
  final transactions = [].obs;

  @override
  void onInit() {
    super.onInit();
    token.value = tmp.read('token') ?? '';
    fetchTransactions();
  }

  Future<void> fetchTransactions() async {
    if (isLoading.value) return;
    isLoading.value = true;

    try {
      await Future.delayed(const Duration(milliseconds: 300));

      transactions.assignAll([
        {
          'id': 101,
          'invoice_code': 'INV-20261113-01',
          'phone_name': 'Apple iPhone 15 Pro (256GB)',
          'total_price': 18500000,
        },
        {
          'id': 102,
          'invoice_code': 'INV-20261113-02',
          'phone_name': 'Samsung Galaxy S24 Ultra (512GB)',
          'total_price': 19999000,
        },
        {
          'id': 103,
          'invoice_code': 'INV-20261113-03',
          'phone_name': 'Xiaomi 14T Pro (512GB)',
          'total_price': 8499000,
        },
      ]);
    } finally {
      isLoading.value = false;
    }
  }
}