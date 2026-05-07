import '../models/transaction_model.dart';

class FakeDataService {
  static List<TransactionModel> getTransactions() {
    return [
      TransactionModel(title: "Salário Mensal", value: 3500.00, isIncome: true),
      TransactionModel(title: "Aluguel", value: 1200.00, isIncome: false),
      TransactionModel(title: "Supermercado", value: 650.00, isIncome: false),
      TransactionModel(title: "Freelance", value: 900.00, isIncome: true),
      TransactionModel(title: "Internet", value: 100.00, isIncome: false),
      TransactionModel(title: "Energia", value: 150.00, isIncome: false),
    ];
  }
}