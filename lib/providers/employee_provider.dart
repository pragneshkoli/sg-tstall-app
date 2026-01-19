import 'package:flutter/material.dart';
import '../network/network_helper.dart';
import '../models/admin_models.dart'; // Reuse Customer model

class EmployeeProvider with ChangeNotifier {
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  List<String> _blocks = [];
  List<String> get blocks => _blocks;

  List<String> _floors = [];
  List<String> get floors => _floors;

  List<Customer> _offices = [];
  List<Customer> get offices => _offices;

  List<dynamic> _history = [];
  List<dynamic> get history => _history;

  Future<void> fetchBlocks() async {
    _isLoading = true;
    notifyListeners();
    try {
      final List data = await NetworkHelper.get('/service/blocks');
      _blocks = data.cast<String>();
    } catch (e) {
      print(e);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchFloors(String block) async {
    _isLoading = true;
    notifyListeners();
    try {
      final List data = await NetworkHelper.get('/service/floors/$block');
      _floors = data.cast<String>();
    } catch (e) {
      print(e);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchOffices(String block, String floor) async {
    _isLoading = true;
    notifyListeners();
    try {
      final List data = await NetworkHelper.get(
        '/service/offices/$block/$floor',
      );
      _offices = data.map((e) => Customer.fromJson(e)).toList();
    } catch (e) {
      print(e);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchHistoryLimited(String userId) async {
    _isLoading = true;
    notifyListeners();
    try {
      _history = await NetworkHelper.get('/service/history-limited/$userId');
    } catch (e) {
      print(e);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> deductTea(String userId, int count) async {
    final response = await NetworkHelper.post('/service/deduct', {
      'userId': userId,
      'count': count,
    });

    // Update local balance
    final newBalance = response['newBalance'];
    final index = _offices.indexWhere((o) => o.id == userId);
    if (index != -1) {
      final old = _offices[index];
      _offices[index] = Customer(
        id: old.id,
        name: old.name,
        username: old.username,
        balance: newBalance,
        tierId: old.tierId,
        locationString: old.locationString,
        phone: old.phone,
      );
    }

    // Refresh history
    await fetchHistoryLimited(userId);
  }

  Future<void> updateTransaction(
    String txnId,
    int newAmount,
    String userId,
  ) async {
    final response = await NetworkHelper.put('/service/transaction/$txnId', {
      'amount_tokens': newAmount,
    });

    // Update local balance
    final newBalance = response['newBalance'];
    final index = _offices.indexWhere((o) => o.id == userId);
    if (index != -1) {
      final old = _offices[index];
      _offices[index] = Customer(
        id: old.id,
        name: old.name,
        username: old.username,
        balance: newBalance,
        tierId: old.tierId,
        locationString: old.locationString,
        phone: old.phone,
      );
    }

    // Refresh history
    await fetchHistoryLimited(userId);
  }
}
