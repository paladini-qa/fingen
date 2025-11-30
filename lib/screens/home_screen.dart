import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/expense_provider.dart';
import '../models/expense.dart';
import '../widgets/balance_display.dart';
import '../widgets/expense_list.dart';
import '../widgets/add_expense_modal.dart';
import '../utils/csv_exporter.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _showAddExpenseModal(BuildContext context, {Expense? expense}) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => AddExpenseModal(expense: expense),
    ).then((result) {
      if (result != null && result is Expense) {
        final provider = Provider.of<ExpenseProvider>(context, listen: false);
        if (expense != null) {
          provider.updateExpense(expense.id, result);
        } else {
          provider.addExpense(result);
        }
      }
    });
  }

  void _deleteExpense(BuildContext context, Expense expense) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirmar exclusão'),
        content: Text('Deseja realmente excluir a despesa "${expense.description}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () {
              Provider.of<ExpenseProvider>(context, listen: false)
                  .deleteExpense(expense.id);
              Navigator.of(context).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Despesa excluída com sucesso')),
              );
            },
            child: const Text('Excluir'),
          ),
        ],
      ),
    );
  }

  Future<void> _exportToCsv(BuildContext context) async {
    final provider = Provider.of<ExpenseProvider>(context, listen: false);
    if (provider.expenses.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Não há despesas para exportar')),
      );
      return;
    }

    try {
      await CsvExporter.exportExpenses(provider.expenses);
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Dados exportados com sucesso!')),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Erro ao exportar: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Controle de Gastos'),
        actions: [
          IconButton(
            icon: const Icon(Icons.dashboard_outlined),
            onPressed: () {
              Navigator.of(context).pushNamed('/dashboard');
            },
            tooltip: 'Dashboard',
          ),
          IconButton(
            icon: const Icon(Icons.download),
            onPressed: () => _exportToCsv(context),
            tooltip: 'Exportar CSV',
          ),
        ],
      ),
      body: Consumer<ExpenseProvider>(
        builder: (context, provider, child) {
          return AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            child: Column(
              key: ValueKey(provider.expenses.length),
              children: [
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: BalanceDisplay(balance: provider.totalBalance),
                ),
                Expanded(
                  child: ExpenseList(
                    expenses: provider.expenses,
                    onExpenseTap: (expense) => _showAddExpenseModal(context, expense: expense),
                    onExpenseDelete: (expense) => _deleteExpense(context, expense),
                  ),
                ),
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddExpenseModal(context),
        icon: const Icon(Icons.add),
        label: const Text('Nova Despesa'),
        tooltip: 'Adicionar nova despesa',
      ),
    );
  }
}

