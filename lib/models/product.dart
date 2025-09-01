class Product {
  final String? id;
  final String productName;
  final int productCode;
  final String img;
  final int qty;
  final double unitPrice;
  final double totalPrice;

  Product({
    this.id,
    required this.productName,
    required this.productCode,
    required this.img,
    required this.qty,
    required this.unitPrice,
    required this.totalPrice,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['_id'],
      productName: json['ProductName'],
      productCode: json['ProductCode'],
      img: json['Img'],
      qty: json['Qty'],
      unitPrice: (json['UnitPrice'] as num).toDouble(),
      totalPrice: (json['TotalPrice'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'ProductName': productName,
      'ProductCode': productCode,
      'Img': img,
      'Qty': qty,
      'UnitPrice': unitPrice,
      'TotalPrice': totalPrice,
    };
  }
}
