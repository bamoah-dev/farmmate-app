import 'package:flutter/material.dart';
import '../models/farm.dart';
import '../services/database_helper.dart';

class FarmProvider extends ChangeNotifier {
  List<Farm> _farms = [];

  List<Farm> get farms => _farms;

  Future<void> loadFarms() async {
    _farms = await DatabaseHelper.instance.getAllFarms();
    notifyListeners();
  }

  Future<void> addFarm(Farm farm) async {
    await DatabaseHelper.instance.insertFarm(farm);
    await loadFarms();
  }

  Future<void> removeFarm(String id) async {
    await DatabaseHelper.instance.deleteFarm(id);
    await loadFarms();
  }
}