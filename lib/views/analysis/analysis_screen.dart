import 'package:flutter/material.dart';
import '../../viewmodels/dashboard_viewmodel.dart';

class AnalysisScreen extends StatelessWidget {
  const AnalysisScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = DashboardViewModel();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Extrato Completo'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(8.0),
        itemCount: viewModel.transactions.length,
        itemBuilder: (context, index) {
          final transaction = viewModel.transactions[index];
          return Card(
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: transaction.isIncome ? Colors.green[100] : Colors.red[100],
                child: Icon(
                  transaction.isIncome ? Icons.trending_up : Icons.trending_down,
                  color: transaction.isIncome ? Colors.green : Colors.red,
                ),
              ),
              title: Text(transaction.title, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(transaction.isIncome ? 'Entrada' : 'Saída'),
              trailing: Text(
                'R\$ ${transaction.value.toStringAsFixed(2)}',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: transaction.isIncome ? Colors.green : Colors.red,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}