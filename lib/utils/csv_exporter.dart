import 'dart:convert';
import 'package:csv/csv.dart';
import 'package:flutter/foundation.dart';
import 'package:universal_html/html.dart' as html;
import '../models/expense.dart';
import 'formatters.dart';

// Conditional imports
import 'csv_exporter_mobile.dart' if (dart.library.html) 'csv_exporter_web_stub.dart' as mobile;

class CsvExporter {
  static Future<void> exportExpenses(List<Expense> expenses) async {
    final csvData = _generateCsvData(expenses);
    
    if (kIsWeb) {
      _downloadCsvWeb(csvData);
    } else {
      await mobile.saveCsvMobile(csvData);
    }
  }

  static List<List<String>> _generateCsvData(List<Expense> expenses) {
    final List<List<String>> rows = [];
    
    // Cabeçalho
    rows.add([
      'Data',
      'Descrição',
      'Valor',
      'Categoria',
      'Método de Pagamento',
      'Data do Pagamento',
    ]);

    // Dados
    for (var expense in expenses) {
      rows.add([
        Formatters.formatDate(expense.date),
        expense.description,
        expense.amount.toStringAsFixed(2),
        expense.category.name,
        expense.payment.method.name,
        Formatters.formatDate(expense.payment.date),
      ]);
    }

    return rows;
  }

  static void _downloadCsvWeb(List<List<String>> csvData) {
    final csvString = const ListToCsvConverter().convert(csvData);
    final bytes = utf8.encode(csvString);
    final blob = html.Blob([bytes]);
    final url = html.Url.createObjectUrlFromBlob(blob);
    final anchor = html.AnchorElement(href: url)
      ..setAttribute('download', 'despesas_${DateTime.now().millisecondsSinceEpoch}.csv')
      ..click();
    html.Url.revokeObjectUrl(url);
  }
}
