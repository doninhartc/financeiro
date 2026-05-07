import '../models/transaction_model.dart';
import '../services/fake_data_service.dart';

class DashboardViewModel {
  // Carrega os dados simulados
  List<TransactionModel> transactions = FakeDataService.getTransactions();

  // Cálculo do saldo total
  double get balance {
    double total = 0;
    for (var t in transactions) {
      total += t.isIncome ? t.value : -t.value;
    }
    return total;
  }

  // Cálculo total de receitas
  double get income {
    return transactions
        .where((t) => t.isIncome)
        .fold(0, (sum, t) => sum + t.value);
  }

  // Cálculo total de despesas
  double get expense {
    return transactions
        .where((t) => !t.isIncome)
        .fold(0, (sum, t) => sum + t.value);
  }
}