class PhoneDashboardModel {
  final int totalRevenue;
  final int unitsSold;
  final int availableStock;
  final int lowStockCount;
  final List<PhoneItem> topPhones;

  PhoneDashboardModel({
    required this.totalRevenue,
    required this.unitsSold,
    required this.availableStock,
    required this.lowStockCount,
    required this.topPhones,
  });

  factory PhoneDashboardModel.fromJson(Map<String, dynamic> json) {
    final data = json['data'] ?? json;
    return PhoneDashboardModel(
      totalRevenue: data['total_revenue'] ?? 0,
      unitsSold: data['units_sold'] ?? 0,
      availableStock: data['available_stock'] ?? 0,
      lowStockCount: data['low_stock_count'] ?? 0,
      topPhones: (data['top_phones'] as List? ?? [])
          .map((e) => PhoneItem.fromJson(e))
          .toList(),
    );
  }
}

class PhoneItem {
  final int id;
  final String brand;
  final String modelName;
  final String storage;
  final int price;
  final int stock;

  PhoneItem({
    required this.id,
    required this.brand,
    required this.modelName,
    required this.storage,
    required this.price,
    required this.stock,
  });

  factory PhoneItem.fromJson(Map<String, dynamic> json) {
    return PhoneItem(
      id: json['id'] ?? 0,
      brand: json['brand'] ?? '',
      modelName: json['model_name'] ?? '',
      storage: json['storage'] ?? '128GB',
      price: json['price'] ?? 0,
      stock: json['stock'] ?? 0,
    );
  }
}