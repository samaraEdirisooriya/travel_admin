import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import '../bloc/quotation_bloc.dart';
import '../bloc/quotation_state.dart';

class PdfPreviewScreen extends StatelessWidget {
  const PdfPreviewScreen({super.key});

  Future<pw.Document> generatePdf(QuotationLoaded state) async {
    final pdf = pw.Document();

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        build: (pw.Context context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Text(
                'TRAVEL PROPOSAL',
                style: pw.TextStyle(
                  fontSize: 24,
                  fontWeight: pw.FontWeight.bold,
                  color: PdfColors.blue900,
                ),
              ),
              pw.SizedBox(height: 16),
              pw.Text(
                'Client: ${state.clientName}',
                style: const pw.TextStyle(fontSize: 14),
              ),
              pw.Text(
                'Proposal: ${state.title}',
                style: const pw.TextStyle(fontSize: 14),
              ),
              pw.Divider(color: PdfColors.blue900, thickness: 2),
              pw.SizedBox(height: 16),
              pw.Text(
                'Includes:',
                style: pw.TextStyle(
                  fontSize: 16,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
              pw.SizedBox(height: 8),
              ...state.components.map((comp) {
                return pw.Padding(
                  padding: const pw.EdgeInsets.symmetric(vertical: 4),
                  child: pw.Row(
                    mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                    children: [
                      pw.Text(comp['description'].toString()),
                      pw.Text('${comp['netCost']} ${comp['currency']}'),
                    ],
                  ),
                );
              }),
              pw.SizedBox(height: 32),
              pw.Divider(),
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Text(
                    'Total Estimated Investment:',
                    style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
                  ),
                  pw.Text(
                    '₩${state.grossTotal.toStringAsFixed(2)} KRW',
                    style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
                  ),
                ],
              ),
              pw.SizedBox(height: 48),
              pw.Center(
                child: pw.Text(
                  'Thank you for choosing us!',
                  style: pw.TextStyle(
                    fontStyle: pw.FontStyle.italic,
                    color: PdfColors.grey700,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );

    return pdf;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Proposal PDF Preview')),
      body: BlocBuilder<QuotationBloc, QuotationState>(
        builder: (context, state) {
          if (state is QuotationLoaded) {
            return PdfPreview(
              build: (format) async {
                final doc = await generatePdf(state);
                return doc.save();
              },
              allowPrinting: true,
              allowSharing: true,
              canChangePageFormat: false,
              canChangeOrientation: false,
            );
          }
          return const Center(child: Text('Load a quotation to generate PDF.'));
        },
      ),
    );
  }
}
