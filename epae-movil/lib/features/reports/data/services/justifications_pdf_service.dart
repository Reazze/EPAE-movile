import 'dart:typed_data';

import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../../../core/utils/name_utils.dart';
import '../../../attendance/domain/entities/attendance_status.dart';
import '../../../justification/domain/entities/justification_status.dart';
import '../../domain/entities/justifications_report.dart';

class JustificationsPdfService {
  const JustificationsPdfService();

  static final PdfColor _brand = PdfColor.fromHex('#7A0C1E');

  Future<Uint8List> build({
    required JustificationsReport report,
    required String teacherName,
  }) async {
    final dateFormat = DateFormat('dd/MM/yyyy', 'es');
    final period =
        '${dateFormat.format(report.from)} al ${dateFormat.format(report.to)}';
    final generated = DateFormat('dd/MM/yyyy HH:mm', 'es').format(DateTime.now());

    final rows = report.items
        .map(
          (j) => [
            titleCaseName(j.studentName),
            j.studentDni,
            j.moduleName,
            dateFormat.format(j.sessionDate),
            j.attendanceStatus == AttendanceStatus.late ? 'Tardanza' : 'Falta',
            j.status == JustificationStatus.approved ? 'Aprobada' : 'Rechazada',
            j.reviewComment ?? '-',
          ],
        )
        .toList();

    final doc = pw.Document(
      title: 'Reporte de justificaciones',
      author: teacherName,
    );

    doc.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4.landscape,
        margin: const pw.EdgeInsets.all(32),
        footer: (context) => pw.Align(
          alignment: pw.Alignment.centerRight,
          child: pw.Text(
            'Pagina ${context.pageNumber} de ${context.pagesCount}',
            style: const pw.TextStyle(fontSize: 9),
          ),
        ),
        build: (context) => [
          pw.Text(
            'CETPRO EPAE',
            style: pw.TextStyle(
              fontSize: 20,
              fontWeight: pw.FontWeight.bold,
              color: _brand,
            ),
          ),
          pw.SizedBox(height: 4),
          pw.Text(
            'Reporte de justificaciones de inasistencias',
            style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold),
          ),
          pw.SizedBox(height: 10),
          pw.Text('Docente: ${titleCaseName(teacherName)}'),
          pw.Text('Periodo: $period'),
          pw.Text('Generado: $generated'),
          pw.SizedBox(height: 10),
          pw.Text(
            'Total: ${report.items.length}    '
            'Aprobadas: ${report.approvedCount}    '
            'Rechazadas: ${report.rejectedCount}',
            style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
          ),
          pw.SizedBox(height: 12),
          pw.TableHelper.fromTextArray(
            headers: const [
              'Estudiante',
              'DNI',
              'Modulo',
              'Fecha',
              'Condicion',
              'Resolucion',
              'Observacion',
            ],
            data: rows,
            headerStyle: pw.TextStyle(
              fontSize: 9,
              fontWeight: pw.FontWeight.bold,
              color: PdfColors.white,
            ),
            headerDecoration: pw.BoxDecoration(color: _brand),
            cellStyle: const pw.TextStyle(fontSize: 9),
            cellPadding: const pw.EdgeInsets.all(5),
            oddRowDecoration: const pw.BoxDecoration(color: PdfColors.grey200),
            border: pw.TableBorder.all(color: PdfColors.grey400, width: 0.5),
            columnWidths: {
              0: const pw.FlexColumnWidth(3),
              1: const pw.FlexColumnWidth(1.4),
              2: const pw.FlexColumnWidth(3),
              3: const pw.FlexColumnWidth(1.4),
              4: const pw.FlexColumnWidth(1.4),
              5: const pw.FlexColumnWidth(1.5),
              6: const pw.FlexColumnWidth(4),
            },
          ),
          pw.SizedBox(height: 56),
          pw.Align(
            alignment: pw.Alignment.centerLeft,
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Container(width: 220, height: 0.8, color: PdfColors.black),
                pw.SizedBox(height: 4),
                pw.Text('Firma del docente', style: const pw.TextStyle(fontSize: 9)),
              ],
            ),
          ),
        ],
      ),
    );

    return doc.save();
  }
}