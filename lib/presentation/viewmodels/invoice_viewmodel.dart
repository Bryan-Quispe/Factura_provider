import 'package:flutter/material.dart';
import 'package:mvvm/domain/entities/invoice.dart';
import 'package:mvvm/domain/entities/product.dart';
import 'package:mvvm/domain/usecases/calculate_invoice.dart';

class InvoiceViewModel extends ChangeNotifier {
  final CalculateInvoice _calculateInvoice;

  Invoice? _invoice;
  Invoice? get invoice => _invoice;

  InvoiceViewModel(this._calculateInvoice) {
    _loadInitialData();
  }

  void _loadInitialData() {
    // Dummy data for a stationery store
    final products = [
      Product(name: 'Cuaderno Profesional', quantity: 3, unitPrice: 1.50),
      Product(name: 'Paquete de Plumas (12 pzs)', quantity: 1, unitPrice: 2.00),
      Product(name: 'Caja de Lápices', quantity: 2, unitPrice: 0.75),
      Product(name: 'Borrador', quantity: 5, unitPrice: 0.25),
    ];
    calculateInvoice(products);
  }

  void calculateInvoice(List<Product> products) {
    _invoice = _calculateInvoice(products);
    notifyListeners();
  }
}
