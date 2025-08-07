import 'package:flutter/material.dart';

void main(List<String> args) {
  runApp(CounterApp());
}

class CounterApp extends StatefulWidget {
  @override
  _CounterAppState createState() => _CounterAppState();
}

class _CounterAppState extends State<CounterApp> {
  int _counter = 0;

  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text('Ứng dụng Đếm Số'),
          backgroundColor: Colors.blue,
        ),
        body: Center(
          child: Text(
            _counter.toString(),
            style: TextStyle(
              fontSize: 50,
              color: Colors.blue,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            setState(() {
              _counter += 1;
              print('Counter: $_counter');
            });
          },
          child: Icon(Icons.plus_one, color: Colors.blue),
        ),
      ),
    );
  }
}
