import 'package:flutter/material.dart';
import '../network/network_helper.dart';
import '../models/admin_models.dart';

class AdminProvider with ChangeNotifier {
  // Stats
  Map<String, dynamic> _stats = {};
  Map<String, dynamic> get stats => _stats;

  // Data Lists
  List<Tier> _tiers = [];
  List<Employee> _employees = [];
  List<Customer> _customers = [];

  List<Tier> get tiers => _tiers;
  List<Employee> get employees => _employees;
  List<Customer> get customers => _customers;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<void> fetchStats() async {
    _isLoading = true;
    // notifyListeners(); // Avoid rebuild loop if called in build? Better call in init.
    try {
      final data = await NetworkHelper.get('/admin/stats');
      _stats = data;
    } catch (e) {
      print(e);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchTiers() async {
    try {
      final List data = await NetworkHelper.get('/admin/tier');
      _tiers = data.map((e) => Tier.fromJson(e)).toList();
      notifyListeners();
    } catch (e) {
      print(e);
    }
  }

  Future<void> createTier(String name, int price) async {
    await NetworkHelper.post('/admin/tier', {'name': name, 'price': price});
    await fetchTiers();
  }

  Future<void> updateTier(String id, int price) async {
    await NetworkHelper.put('/admin/tier/$id', {'price': price});
    await fetchTiers();
  }

  Future<void> fetchEmployees() async {
    try {
      final List data = await NetworkHelper.get('/admin/employee');
      _employees = data.map((e) => Employee.fromJson(e)).toList();
      notifyListeners();
    } catch (e) {
      print(e);
    }
  }

  Future<void> createEmployee(
    String name,
    String username,
    String password,
  ) async {
    await NetworkHelper.post('/admin/employee', {
      'name': name,
      'username': username,
      'password': password,
    });
    await fetchEmployees();
  }

  Future<void> fetchCustomers() async {
    try {
      final List data = await NetworkHelper.get('/admin/user');
      _customers = data.map((e) => Customer.fromJson(e)).toList();
      notifyListeners();
    } catch (e) {
      print(e);
    }
  }

  Future<void> createCustomer(
    String name,
    String username,
    String password,
    String block,
    String floor,
    String officeNo,
    String tierId,
  ) async {
    await NetworkHelper.post('/admin/user', {
      'name': name,
      'username': username,
      'password': password,
      'location': {'block': block, 'floor': floor, 'officeNo': officeNo},
      'tierId': tierId,
    });
    await fetchCustomers();
  }

  Future<void> rechargeUser(String userId, int tokenCount) async {
    await NetworkHelper.post('/admin/recharge', {
      'userId': userId,
      'tokenCount': tokenCount,
    });
    await fetchCustomers(); // Refresh balances
    await fetchStats(); // Refresh stats
  }

  Future<Map<String, dynamic>> fetchUserDetails(String userId) async {
    try {
      final data = await NetworkHelper.get('/admin/user/$userId');
      return data;
    } catch (e) {
      print(e);
      rethrow;
    }
  }

  Future<void> updateCustomerProfile(
    String userId,
    Map<String, dynamic> data,
  ) async {
    await NetworkHelper.put('/admin/user/$userId', data);
    await fetchCustomers();
  }
}
