import 'package:flutter/material.dart';
import 'package:mvvm/infrastructure/dependency_injection.dart';
import 'package:mvvm/presentation/viewmodels/invoice_viewmodel.dart';
import 'package:mvvm/presentation/views/invoice_page.dart';
import 'package:provider/provider.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => sl.invoiceViewModel,
      child: MaterialApp(
        title: 'Papeleria Lupe',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.amber),
        ),
        home: const InvoicePage(), // The ViewModel is now provided, not passed as an argument
      ),
    );
  }
}
