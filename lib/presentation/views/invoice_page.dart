import 'package:flutter/material.dart';
import 'package:mvvm/presentation/viewmodels/invoice_viewmodel.dart';
import 'package:provider/provider.dart';

class InvoicePage extends StatelessWidget {
  const InvoicePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Use context.watch to get the ViewModel and listen for changes.
    final viewModel = context.watch<InvoiceViewModel>();
    final invoice = viewModel.invoice;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Papeleria Lupe'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Text(
                'Factura de Compra',
                style: textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Detalles del Producto:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const Divider(),
            // Table Header
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(flex: 3, child: Text('Producto', style: TextStyle(fontWeight: FontWeight.bold))),
                Expanded(flex: 1, child: Text('Cant.', textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.bold))),
                Expanded(flex: 2, child: Text('P. Unit', textAlign: TextAlign.right, style: TextStyle(fontWeight: FontWeight.bold))),
                Expanded(flex: 2, child: Text('Total', textAlign: TextAlign.right, style: TextStyle(fontWeight: FontWeight.bold))),
              ],
            ),
            const Divider(),
            if (invoice != null)
              Expanded(
                child: ListView.builder(
                  itemCount: invoice.products.length,
                  itemBuilder: (context, index) {
                    final product = invoice.products[index];
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(flex: 3, child: Text(product.name)),
                          Expanded(flex: 1, child: Text(product.quantity.toString(), textAlign: TextAlign.center)),
                          Expanded(flex: 2, child: Text('\$${product.unitPrice.toStringAsFixed(2)}', textAlign: TextAlign.right)),
                          Expanded(flex: 2, child: Text('\$${product.totalPriceWithoutVat.toStringAsFixed(2)}', textAlign: TextAlign.right)),
                        ],
                      ),
                    );
                  },
                ),
              ),
            const Divider(),
            const SizedBox(height: 16),
            // Totals Section
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text('Subtotal: \$${invoice?.subtotal.toStringAsFixed(2) ?? '0.00'}', style: const TextStyle(fontSize: 16)),
                    const SizedBox(height: 4),
                    Text('IVA (${(invoice?.vatRate ?? 0) * 100}%): \$${invoice?.vat.toStringAsFixed(2) ?? '0.00'}', style: const TextStyle(fontSize: 16)),
                    const SizedBox(height: 8),
                    Text('Total: \$${invoice?.total.toStringAsFixed(2) ?? '0.00'}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
