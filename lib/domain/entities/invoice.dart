import 'package:mvvm/domain/entities/product.dart';

class Invoice {
  final List<Product> products;
  final double vatRate;

  Invoice({
    required this.products,
    this.vatRate = 0.12, // 12% VAT
  });

  double get subtotal => products.fold(0, (sum, product) => sum + product.totalPriceWithoutVat);

  double get vat => subtotal * vatRate;

  double get total => subtotal + vat;
}
