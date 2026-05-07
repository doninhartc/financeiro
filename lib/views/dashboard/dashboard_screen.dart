import 'package:flutter/material.dart';
import '../../viewmodels/dashboard_viewmodel.dart';
import '../../routes/app_routes.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Instancia a ViewModel
    final viewModel = DashboardViewModel();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Meu Painel'),
        actions: [
          IconButton(
            icon: const Icon(Icons.list_alt),
            onPressed: () => Navigator.pushNamed(context, AppRoutes.details),
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Resumo Financeiro (Cards)
            Card(
              elevation: 4,
              color: Colors.blue[50],
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  children: [
                    const Text('Saldo Atual', style: TextStyle(fontSize: 16)),
                    Text(
                      'R\$ ${viewModel.balance.toStringAsFixed(2)}',
                      style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildSummaryItem('Receitas', viewModel.income, Colors.green),
                        _buildSummaryItem('Despesas', viewModel.expense, Colors.red),
                      ],
                    )
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Transações Recentes',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            // Lista Simplificada usando ListView.builder
            Expanded(
              child: ListView.builder(
                itemCount: 3, // Mostra apenas as 3 mais recentes
                itemBuilder: (context, index) {
                  final transaction = viewModel.transactions[index];
                  return ListTile(
                    leading: Icon(
                      transaction.isIncome ? Icons.arrow_upward : Icons.arrow_downward,
                      color: transaction.isIncome ? Colors.green : Colors.red,
                    ),
                    title: Text(transaction.title),
                    trailing: Text(
                      'R\$ ${transaction.value.toStringAsFixed(2)}',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: transaction.isIncome ? Colors.green : Colors.red,
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Ação simulada de adicionar movimentação
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Função de adicionar em desenvolvimento!')),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildSummaryItem(String label, double value, Color color) {
    return Column(
      children: [
        Text(label, style: const TextStyle(fontSize: 14)),
        Text(
          'R\$ ${value.toStringAsFixed(2)}',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: color),
        ),
      ],
    );
  }
}