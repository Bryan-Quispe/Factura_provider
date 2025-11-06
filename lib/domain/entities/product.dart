class Product {
  final String name;
  final int quantity;
  final double unitPrice;

  Product({
    required this.name,
    required this.quantity,
    required this.unitPrice,
  });

  double get totalPriceWithoutVat => quantity * unitPrice;
}
