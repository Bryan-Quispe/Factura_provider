import 'package:mvvm/domain/entities/invoice.dart';
import 'package:mvvm/domain/entities/product.dart';

class CalculateInvoice {
  Invoice call(List<Product> products) {
    return Invoice(products: products);
  }
}
