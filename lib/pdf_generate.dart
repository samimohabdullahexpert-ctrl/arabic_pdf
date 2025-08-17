import 'dart:io';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;


class PdfGenerate{


 Future<File> saveFilePdf(
      {required String name}) async
  {


      ///Font Of PDF
      var arabicFont =
      pw.Font.ttf(await rootBundle.load("assets/fonts/Hacen-Tunisia.ttf"));

      final pdf = pw.Document();

      pdf.addPage(pw.Page(
          theme: pw.ThemeData.withFont(
            base: arabicFont,//Font Type
          ),
          pageFormat: PdfPageFormat.a4,
          build: (pw.Context context) {
            return pw.Column(children: [

              pw.SizedBox(height: 20),
              pw.Container(
                  width: double.infinity,
                  child: pw.Directionality(
                    textDirection: pw.TextDirection.rtl,
                    child: pw.Text('بسم الله الرحمن الرحيم',
                      style: pw.TextStyle(fontSize:  44)
                       ),
                  )),
              pw.Container(
                  width: double.infinity,
                  child: pw.Directionality(
                    textDirection: pw.TextDirection.rtl,
                    child: pw.Text('تجربة انشاء PDF باللغة العربية',
                        style: pw.TextStyle(fontSize:  44)),
                  )),
              pw.SizedBox(height: 20),
            ]); // Center
          })); // Page

      //Get Directory
      Directory directory = await getTemporaryDirectory();
      String path = directory.path;
      //Create PDF File
      File file = File('$path/${'$name.pdf'}');

      //Save PDF
      await file.writeAsBytes(await pdf.save());
    return file;

  }//End Of Save PDF File Function


}