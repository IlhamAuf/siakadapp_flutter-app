import 'package:flutter/material.dart';

class TagihanListPage extends StatelessWidget {
  const TagihanListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Tagihan')),
      body: const Center(
        child: Text('Fitur Tagihan Admin sedang dalam perbaikan (Migrasi ke Student Portal)'),
      ),
    );
  }
}
