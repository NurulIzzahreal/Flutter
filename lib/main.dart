import 'package:flutter/material.dart';

void main() {
  runApp(const CardApp());
}

class CardApp extends StatelessWidget {
  const CardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Laundry App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const CardScreen(),
    );
  }
}

class CardScreen extends StatelessWidget {
  const CardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Penerapan Widget Card')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Card(
            // Properti elevation memberikan efek bayangan 3D pada Card
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: const ListTile(
              // Title adalah widget utama di ListTile
              title: Text(
                'Aplikasi Laundry',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.blueAccent,
                ),
              ),
              // Subtitle adalah widget di bawah title
              subtitle: Text(
                'Rencana: Membuat fitur pemesanan dan pelacakan status laundry.',
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),
              // Leading dapat digunakan untuk ikon di sebelah kiri
              leading: Icon(
                Icons.local_laundry_service,
                color: Colors.blue,
                size: 30,
              ),
              // Trailing dapat digunakan untuk ikon/tombol di sebelah kanan (opsional)
              // trailing: Icon(Icons.arrow_forward),
              contentPadding: EdgeInsets.all(15.0),
            ),
          ),
        ),
      ),
    );
  }
}
