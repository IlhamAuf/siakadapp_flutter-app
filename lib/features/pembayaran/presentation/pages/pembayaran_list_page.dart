import 'package:flutter/material.dart';

class PembayaranListPage extends StatelessWidget {
  const PembayaranListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Pembayaran')),
      body: const Center(
        child: Text('Fitur Pembayaran Admin sedang dalam perbaikan (Migrasi ke Student Portal)'),
      ),
    );
  }
}
