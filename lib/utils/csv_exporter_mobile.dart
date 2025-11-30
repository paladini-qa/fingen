import 'dart:io';
import 'package:csv/csv.dart';
import 'package:path_provider/path_provider.dart';

Future<void> saveCsvMobile(List<List<String>> csvData) async {
  final csvString = const ListToCsvConverter().convert(csvData);
  final directory = await getDownloadsDirectory() ?? 
                    await getApplicationDocumentsDirectory();
  final file = File('${directory.path}/despesas_${DateTime.now().millisecondsSinceEpoch}.csv');
  await file.writeAsString(csvString);
}


