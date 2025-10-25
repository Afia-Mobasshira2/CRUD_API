class ProductModel {
  final String status;
  final List<Product> Data;

  ProductModel({
    required this.status,
    required this.Data,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      status: json['status'] ?? '',
      Data: (json['Data'] as List)
          .map((item) => Product.fromJson(item))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'Data': Data.map((item) => item.toJson()).toList(),
    };
  }
}

class Product {
  final String id;
  final String productName;
  final int productCode;
  final String img;
  final int qty;
  final int unitPrice;
  final int totalPrice;

  Product({
    required this.id,
    required this.productName,
    required this.productCode,
    required this.img,
    required this.qty,
    required this.unitPrice,
    required this.totalPrice,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['_id'] ?? '',
      productName: json['ProductName'] ?? '',
      productCode: json['ProductCode'] ?? 0,
      img: json['Img'] ?? '',
      qty: json['Qty'] ?? 0,
      unitPrice: json['UnitPrice'] ?? 0,
      totalPrice: json['TotalPrice'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'ProductName': productName,
      'ProductCode': productCode,
      'Img': img,
      'Qty': qty,
      'UnitPrice': unitPrice,
      'TotalPrice': totalPrice,
    };
  }
}
