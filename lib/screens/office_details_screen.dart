import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/admin_provider.dart';
import '../models/admin_models.dart';
import 'edit_office_screen.dart';

class OfficeDetailsScreen extends StatefulWidget {
  final String userId;

  const OfficeDetailsScreen({Key? key, required this.userId}) : super(key: key);

  @override
  _OfficeDetailsScreenState createState() => _OfficeDetailsScreenState();
}

class _OfficeDetailsScreenState extends State<OfficeDetailsScreen> {
  bool _loading = true;
  Customer? _user;
  List<dynamic> _history = [];

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    setState(() => _loading = true);
    try {
      final data = await Provider.of<AdminProvider>(
        context,
        listen: false,
      ).fetchUserDetails(widget.userId);
      setState(() {
        _user = Customer.fromJson(data['user']);
        _history = data['history'];
        _loading = false;
      });
    } catch (e) {
      setState(() => _loading = false);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Error loading details: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: Text(
          _user?.name ?? 'Office Details',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.black),
        actions: [
          if (_user != null)
            IconButton(
              icon: Icon(Icons.edit, color: Colors.brown),
              onPressed: () async {
                final result = await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => EditOfficeScreen(user: _user!),
                  ),
                );
                if (result == true) _loadData();
              },
            ),
        ],
      ),
      body: _loading
          ? Center(child: CircularProgressIndicator())
          : _user == null
          ? Center(child: Text('User not found'))
          : SingleChildScrollView(
              padding: EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Balance Card
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.brown.shade700, Colors.brown.shade500],
                      ),
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.brown.withOpacity(0.3),
                          blurRadius: 10,
                          offset: Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Current Balance',
                          style: TextStyle(color: Colors.white70, fontSize: 16),
                        ),
                        SizedBox(height: 8),
                        Row(
                          children: [
                            Icon(Icons.token, color: Colors.amber, size: 32),
                            SizedBox(width: 12),
                            Text(
                              '${_user?.balance ?? 0}',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 40,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 20),
                        Text(
                          _user?.locationString ?? '',
                          style: TextStyle(color: Colors.white70, fontSize: 14),
                        ),
                        if (_user?.phone != null)
                          Text(
                            'Phone: ${_user?.phone}',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 14,
                            ),
                          ),
                      ],
                    ),
                  ),

                  SizedBox(height: 30),
                  Text(
                    'Transaction History',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  SizedBox(height: 16),

                  _history.isEmpty
                      ? Center(
                          child: Padding(
                            padding: EdgeInsets.all(20),
                            child: Text('No transactions found'),
                          ),
                        )
                      : ListView.builder(
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          itemCount: _history.length,
                          itemBuilder: (ctx, i) {
                            final txn = _history[i];
                            final isCredit = txn['type'] == 'CREDIT';
                            final amount = txn['amount_tokens'];
                            final date = DateTime.parse(txn['date']);
                            final timeStr =
                                "${date.hour}:${date.minute.toString().padLeft(2, '0')}";
                            final dateStr =
                                "${date.day}/${date.month}/${date.year}";

                            return Container(
                              margin: EdgeInsets.only(bottom: 12),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(16),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.04),
                                    blurRadius: 4,
                                    offset: Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: ListTile(
                                leading: Container(
                                  padding: EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    color: isCredit
                                        ? Colors.green.shade50
                                        : Colors.orange.shade50,
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    isCredit ? Icons.add : Icons.remove,
                                    color: isCredit
                                        ? Colors.green
                                        : Colors.orange,
                                  ),
                                ),
                                title: Text(
                                  isCredit ? 'Recharge' : 'Tea Served',
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                subtitle: Text("$dateStr at $timeStr"),
                                trailing: Text(
                                  '${isCredit ? '+' : '-'}$amount',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: isCredit ? Colors.green : Colors.red,
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                ],
              ),
            ),
    );
  }
}
