import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/villa.dart';
import '../services/villa_repository.dart';
import '../widgets/villa_card.dart';
import 'villa_detail_page.dart';

class VillaListPage extends StatelessWidget {
  const VillaListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final repository = context.read<VillaRepository>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Villa Dieng'),
        centerTitle: false,
      ),
      body: StreamBuilder<List<Villa>>(
        stream: repository.streamVillas(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Text('Terjadi kesalahan: ${snapshot.error}'),
            );
          }

          final villas = snapshot.data;
          if (villas == null || villas.isEmpty) {
            return const Center(
              child: Text('Belum ada data villa. Tambahkan melalui menu Partner.'),
            );
          }

          return ListView.builder(
            itemCount: villas.length,
            itemBuilder: (context, index) {
              final villa = villas[index];
              return VillaCard(
                villa: villa,
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => VillaDetailPage(villaId: villa.id, initialVilla: villa),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
