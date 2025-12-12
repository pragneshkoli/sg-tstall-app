import 'package:flutter/material.dart';
import '../models/admin_models.dart';
import '../network/network_helper.dart';

class CustomerProvider with ChangeNotifier {
  Customer? _profile;
  List<dynamic> _history = [];
  bool _isLoading = false;

  Customer? get profile => _profile;
  List<dynamic> get history => _history;
  bool get isLoading => _isLoading;

  Future<void> fetchProfile() async {
    _isLoading = true;
    notifyListeners();
    try {
      final response = await NetworkHelper.get('/customer/me');
      if (response['success']) {
        // Backend returns "data" for profile
        // Our Customer model expects certain fields. Let's map it.
        // Wait, the AdminModel's Customer has 'balance', 'location'.
        // Let's reuse Customer model from admin_models for now or verify backend response structure.
        // Backend /me returns: { success: true, data: { _id, name, username, balance, location... } }

        // I'll create a local helper or use the JSON directly to update state.
        // Ideally we should use a consistent model.
        // Let's use the same structure as we did for admin.
        _profile = Customer.fromJson(response['data']);
      }
    } catch (e) {
      print('Error fetching profile: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchHistory() async {
    try {
      final response = await NetworkHelper.get('/customer/history');
      if (response['success']) {
        _history = response['data'];
      }
    } catch (e) {
      print('Error fetching history: $e');
    }
    notifyListeners();
  }
} 

// Temporarily defining Customer model here if not importable from admin_models correctly, 
// but it is better to import. I will import from generic location.
// Actually, admin_models has "Customer" class. I should probably move that to a shared model file 
// or import it.
// Checking `admin_models.dart` usage in previous steps... it was created.
// I will import it from there.
