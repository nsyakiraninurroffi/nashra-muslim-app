import 'package:flutter/material.dart';
import '../model/doa_model.dart';
import '../repository/doa_repository.dart';

class DoaViewModel extends ChangeNotifier {
  final DoaRepository repository;
  List<DoaModel> listDoa = [];
  bool isLoading = false;
  String? error;

  DoaViewModel(this.repository);

  Future<void> ambilDoa() async {
    if (listDoa.isNotEmpty) return; // Cache — don't re-fetch if already loaded
    isLoading = true;
    error = null;
    notifyListeners();

    try {
      listDoa = await repository.fetchDaftarDoa();
    } catch (e) {
      error = e.toString();
      debugPrint('DoaViewModel error: $e');
    }

    isLoading = false;
    notifyListeners();
  }

  // Force refresh
  Future<void> refresh() async {
    listDoa = [];
    await ambilDoa();
  }
}