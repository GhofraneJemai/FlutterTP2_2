import 'package:flutter/material.dart';
import 'package:number_to_words/number_to_words.dart';
import 'package:number_to_word_arabic/number_to_word_arabic.dart';

void main() => runApp(MyApp());

class MyApp extends StatefulWidget {
  @override
  MyAppState createState() => MyAppState();
}

class MyAppState extends State<MyApp> {
  String _typedText = '';
  String _numberInWords = '';
  String _language = 'Arabic';

  void _convertNumber() {
    if (_typedText.isEmpty) {
      _numberInWords = '';
      return;
    }
    

    double value = double.tryParse(_typedText) ?? 0.0;
    int thousands = value.floor(); // integer part
    int millimes = ((value - thousands) * 1000).round(); // decimal part as millimes

    if (_language == 'English') {
      String words = "${NumberToWord().convert('en-in', thousands)} thousand";
      if (millimes > 0) {
        words += " and ${NumberToWord().convert('en-in', millimes)} millimes";
      }
      _numberInWords = words;
    } else if (_language == 'Arabic') {
      // Use the package to convert integer and millimes
      String words = "${Tafqeet.convert(thousands.toString())} ألف";
      if (millimes > 0) {
        words += " و${Tafqeet.convert(millimes.toString())} مليم";
      }
      _numberInWords = words;
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Number to Words Converter',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.blue.shade50,
        fontFamily: 'Roboto',
        inputDecorationTheme: InputDecorationTheme(
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.blue, width: 2),
          ),
          border: OutlineInputBorder(),
        ),
      ),
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Number to Words Converter'),
          centerTitle: true,
          backgroundColor: Colors.blue,
          elevation: 4,
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Center(
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    decoration: const InputDecoration(
                      labelText: 'Enter a number',
                      prefixIcon: Icon(Icons.edit, color: Colors.blue),
                    ),
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    onChanged: (text) {
                      setState(() {
                        _typedText = text;
                        _convertNumber();
                      });
                    },
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      const Text(
                        'Language:',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.blueAccent,
                        ),
                      ),
                      const SizedBox(width: 12),
                      DropdownButton<String>(
                        value: _language,
                        dropdownColor: Colors.blue.shade50,
                        items: ['English', 'Arabic']
                            .map((v) => DropdownMenuItem(
                                value: v,
                                child: Text(
                                  v,
                                  style: TextStyle(color: Colors.blue.shade900),
                                )))
                            .toList(),
                        onChanged: (v) {
                          setState(() {
                            _language = v!;
                            _convertNumber();
                          });
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.blue.shade100,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      children: [
                        Text(
                          'You typed: $_typedText',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.blue.shade800,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'In words: $_numberInWords',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.blue.shade900,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}