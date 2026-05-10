// Automatic FlutterFlow imports
import 'package:project/';
import 'package:project/';
import 'package:project/';
import 'package:project/';
import 'index.dart'; // Imports other custom actions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:project/';

import 'dart:typed_data';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:intl/intl.dart';

Future generateSuiviPDF(
  String? etat,
  String? recommandation,
  DateTime? prochaineVisite,
  String? type,
) async {
  final pdf = pw.Document(compress: false);
  final dateGen = DateFormat('dd/MM/yyyy HH:mm').format(DateTime.now());

  // Sécurité pour le texte de l'Enum
  final labelType = type?.split('.').last ?? 'Suivi';

  // COULEURS DU DESIGN PREMIUM
  final PdfColor bgColor = PdfColor.fromHex('#FFF0E6');
  final PdfColor accentColor = PdfColor.fromHex('#E67E22'); // Orange
  final PdfColor labelColor = PdfColor.fromHex('#7F8C8D'); // Gris-brun doux
  final PdfColor valueColor = PdfColor.fromHex('#2C3E50'); // Bleu-noir profond

  pdf.addPage(
    pw.Page(
      pageFormat: PdfPageFormat.a4,
      margin: const pw.EdgeInsets.all(0),
      build: (pw.Context context) {
        return pw.FullPage(
          ignoreMargins: true,
          child: pw.Container(
            color: bgColor,
            padding: const pw.EdgeInsets.all(45),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                // EN-TÊTE CHIC AVEC BADGE
                pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: pw.CrossAxisAlignment.end,
                  children: [
                    pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pw.Text("PAW TECH",
                            style: pw.TextStyle(
                                fontSize: 26,
                                fontWeight: pw.FontWeight.bold,
                                color: accentColor,
                                letterSpacing: 1.5)),
                        pw.SizedBox(height: 5),
                        pw.Text("SYNTHÈSE MÉDICALE DU PATIENT",
                            style: pw.TextStyle(
                                fontSize: 10,
                                fontWeight: pw.FontWeight.bold,
                                color: valueColor)),
                      ],
                    ),
                    pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.end,
                      children: [
                        // BADGE DU TYPE DE SUIVI
                        pw.Container(
                          padding: const pw.EdgeInsets.symmetric(
                              horizontal: 10, vertical: 5),
                          decoration: pw.BoxDecoration(
                            color: PdfColors.white,
                            borderRadius: const pw.BorderRadius.all(
                                pw.Radius.circular(15)),
                            border: pw.Border.all(
                                color: accentColor.withOpacity(0.4)),
                          ),
                          child: pw.Text(labelType.toUpperCase(),
                              style: pw.TextStyle(
                                  fontSize: 8,
                                  fontWeight: pw.FontWeight.bold,
                                  color: accentColor)),
                        ),
                        pw.SizedBox(height: 10),
                        pw.Text("Généré le $dateGen",
                            style:
                                pw.TextStyle(fontSize: 8, color: labelColor)),
                      ],
                    ),
                  ],
                ),
                pw.SizedBox(height: 15),
                pw.Divider(thickness: 1, color: accentColor.withOpacity(0.2)),
                pw.SizedBox(height: 40),

                // SECTION 1 : RÉSUMÉ
                pw.Text("1. DÉTAILS DE LA VISITE",
                    style: pw.TextStyle(
                        fontSize: 12,
                        fontWeight: pw.FontWeight.bold,
                        color: valueColor)),
                pw.SizedBox(height: 20),

                pw.Row(children: [
                  pw.Expanded(
                      child: _buildInfoCard("ÉTAT PATIENT", etat ?? "STABLE",
                          PdfColors.blue100, PdfColors.blue900)),
                  pw.SizedBox(width: 20),
                  pw.Expanded(
                      child: _buildInfoCard(
                          "PROCHAIN RAPPEL",
                          prochaineVisite != null
                              ? DateFormat('dd/MM/yyyy').format(prochaineVisite)
                              : "À DÉFINIR",
                          accentColor.withOpacity(0.1),
                          PdfColors.deepOrange800)),
                ]),

                pw.SizedBox(height: 40),

                // SECTION 2 : RECOMMANDATIONS
                pw.Text("2. OBSERVATIONS ET RECOMMANDATIONS",
                    style: pw.TextStyle(
                        fontSize: 12,
                        fontWeight: pw.FontWeight.bold,
                        color: valueColor)),
                pw.SizedBox(height: 15),
                pw.Container(
                  width:
                      pw.doubleInfinity, // FlutterFlow l'accepte si bien géré
                  padding: const pw.EdgeInsets.all(20),
                  decoration: pw.BoxDecoration(
                    color: PdfColors.white,
                    borderRadius:
                        const pw.BorderRadius.all(pw.Radius.circular(10)),
                    border: pw.Border.all(color: accentColor.withOpacity(0.1)),
                  ),
                  child: pw.Text(
                    recommandation ?? "Aucune observation enregistrée.",
                    style: pw.TextStyle(
                        fontSize: 10, color: valueColor, lineSpacing: 1.6),
                  ),
                ),

                pw.Spacer(),

                // FOOTER CHIC AVEC ZONE SIGNATURE
                pw.Divider(thickness: 0.5, color: labelColor.withOpacity(0.3)),
                pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  children: [
                    pw.Text("Rapport informative généré par PawTech",
                        style: pw.TextStyle(fontSize: 7, color: labelColor)),
                    pw.Column(children: [
                      pw.Container(
                          width: 80, height: 1, color: PdfColors.grey400),
                      pw.SizedBox(height: 3),
                      pw.Text("Signature Médicale",
                          style: pw.TextStyle(
                              fontSize: 7, color: PdfColors.grey600)),
                    ]),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    ),
  );

  await Printing.layoutPdf(
    onLayout: (PdfPageFormat format) async => pdf.save(),
    name: 'Synthese_PawTech.pdf',
  );
}

// Widget Helper pour les Info Cards (Intégré pour éviter les erreurs)
pw.Widget _buildInfoCard(
    String label, String value, PdfColor cardBgColor, PdfColor cardValueColor) {
  return pw.Container(
    padding: const pw.EdgeInsets.all(15),
    decoration: pw.BoxDecoration(
      color: cardBgColor,
      borderRadius: const pw.BorderRadius.all(pw.Radius.circular(10)),
    ),
    child: pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(label,
            style: pw.TextStyle(
                fontSize: 8,
                fontWeight: pw.FontWeight.bold,
                color: PdfColors.grey700)),
        pw.SizedBox(height: 5),
        pw.Text(value.toUpperCase(),
            style: pw.TextStyle(
                fontSize: 10,
                fontWeight: pw.FontWeight.bold,
                color: cardValueColor)),
      ],
    ),
  );
}

