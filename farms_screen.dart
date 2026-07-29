import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/farm.dart';
import '../providers/farm_provider.dart';
import 'package:file_picker/file_picker.dart';

class FarmsScreen extends StatelessWidget {
  const FarmsScreen({super.key});

  void _showAddFarmDialog(BuildContext context) {
    final nameController = TextEditingController();
    final cropController = TextEditingController();
    final sizeController = TextEditingController();
    String? selectedImagePath;

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text('Add Farm'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: nameController,
                    decoration: const InputDecoration(labelText: 'Farm Name'),
                  ),
                  TextField(
                    controller: cropController,
                    decoration: const InputDecoration(labelText: 'Crop Type'),
                  ),
                  TextField(
                    controller: sizeController,
                    decoration: const InputDecoration(labelText: 'Size (acres)'),
                    keyboardType: TextInputType.number,
                  ),
                  const SizedBox(height: 12),
                  if (selectedImagePath != null)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Text(
                        'Photo selected ✓',
                        style: TextStyle(color: Colors.green[800]),
                      ),
                    ),
                  OutlinedButton.icon(
                    icon: const Icon(Icons.photo),
                    label: Text(selectedImagePath == null ? 'Add Photo' : 'Change Photo'),
                    onPressed: () async {
                      final result = await FilePicker.platform.pickFiles(
                        type: FileType.image,
                      );
                      if (result != null && result.files.single.path != null) {
                        setDialogState(() {
                          selectedImagePath = result.files.single.path;
                        });
                      }
                    },
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Cancel'),
                ),
                ElevatedButton(
                  onPressed: () {
                    final name = nameController.text.trim();
                    final crop = cropController.text.trim();
                    final size = double.tryParse(sizeController.text) ?? 0.0;

                    if (name.isEmpty || crop.isEmpty || size <= 0) return;

                    final newFarm = Farm(
                      id: DateTime.now().millisecondsSinceEpoch.toString(),
                      name: name,
                      cropType: crop,
                      sizeInAcres: size,
                      plantedDate: DateTime.now(),
                      imagePath: selectedImagePath,
                    );

                    context.read<FarmProvider>().addFarm(newFarm);
                    Navigator.pop(context);
                  },
                  child: const Text('Save'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  IconData _iconForCrop(String cropType) {
  final crop = cropType.toLowerCase();
  if (crop.contains('maize') || crop.contains('corn')) return Icons.grain;
  if (crop.contains('cassava') || crop.contains('yam')) return Icons.eco;
  if (crop.contains('tomato') || crop.contains('pepper')) return Icons.local_florist;
  if (crop.contains('rice')) return Icons.rice_bowl;
  return Icons.agriculture;
}

  @override
  Widget build(BuildContext context) {
    final farmProvider = context.watch<FarmProvider>();
    final farms = farmProvider.farms;

    return Scaffold(
      appBar: AppBar(title: const Text('My Farms')),
      body: farms.isEmpty
          ? const Center(child: Text('No farms yet. Tap + to add one.'))
          : ListView.builder(
              itemCount: farms.length,
              itemBuilder: (context, index) {
                final farm = farms[index];
                return Card(
                  margin:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  child: ListTile(
  leading: farm.imagePath != null
      ? CircleAvatar(
          backgroundImage: FileImage(File(farm.imagePath!)),
        )
      : CircleAvatar(
          backgroundColor: Colors.green[100],
          child: Icon(_iconForCrop(farm.cropType), color: Colors.green[800]),
        ),
  title: Text(farm.name),
  subtitle: Text('${farm.cropType} • ${farm.sizeInAcres} acres'),
  trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () {
                        context.read<FarmProvider>().removeFarm(farm.id);
                      },
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddFarmDialog(context),
        child: const Icon(Icons.add),
      ),
    );
  }
}