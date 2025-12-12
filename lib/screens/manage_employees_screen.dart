import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/admin_provider.dart';
import '../widgets/custom_text_field.dart';

import 'add_employee_screen.dart';

class ManageEmployeesScreen extends StatefulWidget {
  @override
  _ManageEmployeesScreenState createState() => _ManageEmployeesScreenState();
}

class _ManageEmployeesScreenState extends State<ManageEmployeesScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(
      () => Provider.of<AdminProvider>(context, listen: false).fetchEmployees(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final employees = Provider.of<AdminProvider>(context).employees;
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: Text(
          'Manage Staff',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.black),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => AddEmployeeScreen()),
        ),
        backgroundColor: Colors.brown,
        child: Icon(Icons.add),
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: employees.length,
        itemBuilder: (ctx, i) {
          final emp = employees[i];
          return Card(
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            margin: EdgeInsets.only(bottom: 12),
            child: ListTile(
              contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              leading: CircleAvatar(
                radius: 24,
                backgroundColor: Colors.brown.shade50,
                child: Text(
                  emp.name[0].toUpperCase(),
                  style: TextStyle(
                    color: Colors.brown,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              title: Text(
                emp.name,
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(
                '@${emp.username}',
                style: TextStyle(color: Colors.grey.shade600),
              ),
              trailing: Icon(Icons.more_vert, color: Colors.grey),
            ),
          );
        },
      ),
    );
  }
}
