import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/admin_provider.dart';
import '../widgets/custom_text_field.dart';

class AddUserScreen extends StatefulWidget {
  @override
  _AddUserScreenState createState() => _AddUserScreenState();
}

class _AddUserScreenState extends State<AddUserScreen> {
  final _formKey = GlobalKey<FormState>();
  String name = '', username = '', password = '';
  String block = '', floor = '', office = '';
  String? selectedTier;

  @override
  void initState() {
    super.initState();
    Future.microtask(
      () => Provider.of<AdminProvider>(context, listen: false).fetchTiers(),
    );
  }

  void _submit() async {
    if (!_formKey.currentState!.validate()) return;
    _formKey.currentState!.save();

    final tiers = Provider.of<AdminProvider>(context, listen: false).tiers;
    if (tiers.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('No Tiers Available. Create Tiers first.')),
      );
      return;
    }
    // Default to first tier if none selected
    selectedTier ??= tiers[0].id;

    try {
      await Provider.of<AdminProvider>(context, listen: false).createCustomer(
        name,
        username,
        password,
        block,
        floor,
        office,
        selectedTier!,
      );
      Navigator.pop(context);
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Error: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final tiers = Provider.of<AdminProvider>(context).tiers;

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: Text(
          'Add New Office',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.black),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Account Details',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 16),
              CustomTextField(
                label: 'Company Name',
                hint: 'e.g. Acme Corp',
                icon: Icons.business,
                onSaved: (v) => name = v!,
                validator: (v) => v!.isEmpty ? 'Required' : null,
              ),
              SizedBox(height: 16),
              CustomTextField(
                label: 'Office ID / Username',
                hint: 'Unique ID for login',
                icon: Icons.badge,
                onSaved: (v) => username = v!,
                validator: (v) => v!.isEmpty ? 'Required' : null,
              ),
              SizedBox(height: 16),
              CustomTextField(
                label: 'Password',
                hint: 'Set initial password',
                icon: Icons.lock,
                obscureText: true,
                onSaved: (v) => password = v!,
                validator: (v) => v!.isEmpty ? 'Required' : null,
              ),
              SizedBox(height: 24),
              Text(
                'Location',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: CustomTextField(
                      label: 'Block',
                      onSaved: (v) => block = v!,
                      validator: (v) => v!.isEmpty ? 'Req' : null,
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: CustomTextField(
                      label: 'Floor',
                      onSaved: (v) => floor = v!,
                      validator: (v) => v!.isEmpty ? 'Req' : null,
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: CustomTextField(
                      label: 'Office No',
                      onSaved: (v) => office = v!,
                      validator: (v) => v!.isEmpty ? 'Req' : null,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 24),
              Text(
                'Pricing Tier',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 16),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    isExpanded: true,
                    value: selectedTier,
                    hint: Text('Select Tier'),
                    items: tiers
                        .map(
                          (t) => DropdownMenuItem(
                            value: t.id,
                            child: Text('${t.name} (₹${t.price})'),
                          ),
                        )
                        .toList(),
                    onChanged: (val) => setState(() => selectedTier = val),
                  ),
                ),
              ),
              SizedBox(height: 40),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _submit,
                  child: Text(
                    'CREATE ACCOUNT',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.brown,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 2,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
