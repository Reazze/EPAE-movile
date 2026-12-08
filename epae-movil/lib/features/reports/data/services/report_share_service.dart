import 'dart:io';

import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../domain/entities/justifications_report.dart';
import 'justifications_pdf_service.dart';

class ReportShareService {
  const ReportShareService(this._pdf);

  static const String _prefix = 'reporte_justificaciones_';

  final JustificationsPdfService _pdf;

  Future<void> shareJustificationsReport({
    required JustificationsReport report,
    required String teacherName,
  }) async {
    final bytes = await _pdf.build(report: report, teacherName: teacherName);

    final dir = await getTemporaryDirectory();
    await _cleanupPrevious(dir);

    final stamp = DateFormat('yyyyMMdd_HHmm').format(DateTime.now());
    final file = File('${dir.path}/$_prefix$stamp.pdf');
    await file.writeAsBytes(bytes, flush: true);

    await Share.shareXFiles(
      [XFile(file.path, mimeType: 'application/pdf')],
      subject: 'Reporte de justificaciones - CETPRO EPAE',
    );
  }

  Future<void> _cleanupPrevious(Directory dir) async {
    try {
      await for (final entity in dir.list()) {
        if (entity is File && entity.uri.pathSegments.last.startsWith(_prefix)) {
          await entity.delete();
        }
      }
    } catch (_) {
      // La limpieza es de mejor esfuerzo.
    }
  }
}