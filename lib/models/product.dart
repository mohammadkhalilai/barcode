class Product {
  final int id;
  final String barcode;
  final String name;
  final String description;
  final String price;
  final int quantity;
  final String createdAt;

  Product({
    required this.id,
    required this.barcode,
    required this.name,
    required this.description,
    required this.price,
    required this.quantity,
    required this.createdAt,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: int.tryParse(json["id"].toString()) ?? 0,
      barcode: json["barcode"]?.toString() ?? "",
      name: json["name"]?.toString() ?? "",
      description: json["description"]?.toString() ?? "",
      price: json["price"]?.toString() ?? "0.00",
      quantity: int.tryParse(json["quantity"].toString()) ?? 0,
      createdAt: json["created_at"]?.toString() ?? "",
    );
  }
}
