import 'package:mvvm/domain/usecases/calculate_invoice.dart';
import 'package:mvvm/presentation/viewmodels/invoice_viewmodel.dart';

// Simple Service Locator
class ServiceLocator {
  late final CalculateInvoice calculateInvoice;
  late final InvoiceViewModel invoiceViewModel;

  void initialize() {
    calculateInvoice = CalculateInvoice();
    invoiceViewModel = InvoiceViewModel(calculateInvoice);
  }
}

final sl = ServiceLocator();
