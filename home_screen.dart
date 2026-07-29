import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/language_provider.dart';
import '../providers/farm_provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isTwi = context.watch<LanguageProvider>().isTwi;
    final farms = context.watch<FarmProvider>().farms;
    final totalAcres =
        farms.fold(0.0, (sum, farm) => sum + farm.sizeInAcres);

    return Scaffold(
      appBar: AppBar(title: const Text('FarmMate')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
  isTwi ? 'Akwaaba 👋' : 'Welcome back 👋',
  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
),
            const SizedBox(height: 16),
            Card(
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Column(
                      children: [
                        Text(
                          '${farms.length}',
                          style: const TextStyle(
                              fontSize: 24, fontWeight: FontWeight.bold),
                        ),
                        const Text('Farms'),
                      ],
                    ),
                    Column(
                      children: [
                        Text(
                          totalAcres.toStringAsFixed(1),
                          style: const TextStyle(
                              fontSize: 24, fontWeight: FontWeight.bold),
                        ),
                        const Text('Total Acres'),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text(
  isTwi ? 'Wo Mfuo' : 'Your Farms',
  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
),
            const SizedBox(height: 8),
            Expanded(
              child: ListView.builder(
                itemCount: farms.length,
                itemBuilder: (context, index) {
                  final farm = farms[index];
                  return Card(
                  clipBehavior: Clip.antiAlias,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (farm.imagePath != null)
                        Image.file(
                          File(farm.imagePath!),
                          height: 160,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        )
                      else
                        Container(
                          height: 160,
                          width: double.infinity,
                          color: Colors.green[100],
                          child: const Icon(Icons.agriculture, size: 48, color: Colors.green),
                        ),
                      Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              farm.name,
                              style: const TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.bold),
                            ),
                            Text(
                                '${farm.cropType} • ${farm.sizeInAcres} acres'),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}