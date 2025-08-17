import 'dart:io';

import 'package:arabic_pdf/pdf_generate.dart';
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Arabic PDF'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {

  late Future<File> _file ;

  @override
  void initState(){
    // TODO: implement initState
    super.initState();
    _file  = pdfGenerate.saveFilePdf(name: 'testArabic');

  }

  PdfGenerate pdfGenerate = PdfGenerate();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: FutureBuilder<File>(
          future: _file,
          builder: (BuildContext context, AsyncSnapshot<File> snapshot) {
            // Check the state of the future
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const CircularProgressIndicator(); // Show a loading spinner
            } else if (snapshot.hasError) {
              // Show an error message
              return Text('Error: ${snapshot.error}');
            } else if (snapshot.hasData) {
              // Display the data
                  return  SfPdfViewer.file(
                       snapshot.data!
                    );
            } else {
              // This case handles when snapshot has no data and no error
              return const Text('No data found');
            }
          },
        ),
      ),
    );
  }
}
