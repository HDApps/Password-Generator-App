import 'dart:io';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:excel/excel.dart';
import 'package:intl/intl.dart';
import '../../data/models/vault_entry.dart';
import '../../data/local_db/hive_service.dart';

class ExportService {
  static Future<void> exportToTxt(BuildContext context) async {
    try {
      final items = HiveService.vaultBox.values.toList();
      String content = "PassGen Pro - Vault Export\n";
      content += "Generated: ${DateFormat('yyyy-MM-dd HH:mm').format(DateTime.now())}\n\n";

      for (var item in items) {
        content += "Title: ${item.title}\n";
        content += "Username: ${item.username ?? ''}\n";
        content += "Password: ${item.password}\n";
        content += "Description: ${item.description ?? ''}\n";
        content += "--------------------------\n";
      }

      final directory = await getApplicationDocumentsDirectory();
      final file = File('${directory.path}/vault_export.txt');
      await file.writeAsString(content);

      Share.shareXFiles([XFile(file.path)], text: 'My Password Vault Export');
    } catch (e) {
      _showError(context, e.toString());
    }
  }

  static Future<void> exportToPdf(BuildContext context) async {
    try {
      final items = HiveService.vaultBox.values.toList();
      final pdf = pw.Document();

      pdf.addPage(
        pw.MultiPage(
          build: (context) => [
            pw.Header(level: 0, child: pw.Text("PassGen Pro - Vault Export")),
            pw.Paragraph(text: "Generated: ${DateFormat('yyyy-MM-dd HH:mm').format(DateTime.now())}"),
            pw.TableHelper.fromTextArray(
              headers: ['Title', 'Username', 'Password', 'Notes'],
              data: items.map((item) => [
                item.title,
                item.username ?? '',
                item.password,
                item.description ?? ''
              ]).toList(),
            ),
          ],
        ),
      );

      final directory = await getApplicationDocumentsDirectory();
      final file = File('${directory.path}/vault_export.pdf');
      await file.writeAsBytes(await pdf.save());

      Share.shareXFiles([XFile(file.path)], text: 'My Password Vault Export (PDF)');
    } catch (e) {
      _showError(context, e.toString());
    }
  }

  static Future<void> exportToExcel(BuildContext context) async {
    try {
      final items = HiveService.vaultBox.values.toList();
      var excel = Excel.createExcel();
      Sheet sheetObject = excel['Vault'];
      excel.setDefaultSheet('Vault');

      sheetObject.appendRow([TextCellValue('Title'), TextCellValue('Username'), TextCellValue('Password'), TextCellValue('Notes')]);

      for (var item in items) {
        sheetObject.appendRow([
          TextCellValue(item.title),
          TextCellValue(item.username ?? ''),
          TextCellValue(item.password),
          TextCellValue(item.description ?? ''),
        ]);
      }

      final directory = await getApplicationDocumentsDirectory();
      final file = File('${directory.path}/vault_export.xlsx');
      await file.writeAsBytes(excel.save()!);

      Share.shareXFiles([XFile(file.path)], text: 'My Password Vault Export (Excel)');
    } catch (e) {
      _showError(context, e.toString());
    }
  }

  static void _showError(BuildContext context, String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Export failed: \$msg')));
  }
}
