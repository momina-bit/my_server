import 'package:flutter/material.dart';
import 'services/api_service.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Flutter + Node.js')),
        body: const HomePage(),
      ),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String _message = '';
  final TextEditingController _controller = TextEditingController();

  void _getData() async {
    final data = await ApiService.getData();
    setState(() {
      _message = data['message'];
    });
  }

  void _sendData() async {
    final data = await ApiService.sendData(_controller.text);
    setState(() {
      _message = data['message'];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          ElevatedButton(onPressed: _getData, child: const Text('GET Data')),
          TextField(controller: _controller, decoration: const InputDecoration(labelText: 'Enter name')),
          ElevatedButton(onPressed: _sendData, child: const Text('POST Data')),
          const SizedBox(height: 20),
          Text(_message, style: const TextStyle(fontSize: 20)),
        ],
      ),
    );
  }
}
