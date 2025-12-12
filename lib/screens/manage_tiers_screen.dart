import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/admin_provider.dart';
import '../widgets/custom_text_field.dart';

class ManageTiersScreen extends StatefulWidget {
  @override
  _ManageTiersScreenState createState() => _ManageTiersScreenState();
}

class _ManageTiersScreenState extends State<ManageTiersScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(
      () => Provider.of<AdminProvider>(context, listen: false).fetchTiers(),
    );
  }

  void _showAddEditDialog({
    String? id,
    String? currentName,
    int? currentPrice,
  }) {
    final nameCtrl = TextEditingController(text: currentName ?? '');
    final priceCtrl = TextEditingController(
      text: currentPrice?.toString() ?? '',
    );

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          id == null ? 'New Tier' : 'Update Price',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (id == null)
              CustomTextField(
                label: 'Tier Name',
                hint: 'e.g. VIP, Standard',
                controller: nameCtrl,
                icon: Icons.label_outline,
              ),
            SizedBox(height: 12),
            CustomTextField(
              label: 'Price per Token',
              hint: '0',
              controller: priceCtrl,
              keyboardType: TextInputType.number,
              icon: Icons.currency_rupee,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text('Cancel', style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            onPressed: () async {
              final price = int.tryParse(priceCtrl.text) ?? 0;
              if (price > 0) {
                if (id == null) {
                  await Provider.of<AdminProvider>(
                    context,
                    listen: false,
                  ).createTier(nameCtrl.text, price);
                } else {
                  await Provider.of<AdminProvider>(
                    context,
                    listen: false,
                  ).updateTier(id, price);
                }
                Navigator.pop(ctx);
              }
            },
            child: Text('Save Tier'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.brown,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tiers = Provider.of<AdminProvider>(context).tiers;
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: Text(
          'Token Pricing',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.black),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddEditDialog(),
        backgroundColor: Colors.brown,
        child: Icon(Icons.add),
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: tiers.length,
        itemBuilder: (ctx, i) {
          final tier = tiers[i];
          return Card(
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            margin: EdgeInsets.only(bottom: 12),
            child: ListTile(
              contentPadding: EdgeInsets.all(16),
              title: Text(
                tier.name,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              subtitle: Text('Cost per Token'),
              trailing: Container(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.teal.shade50,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.teal.shade200),
                ),
                child: Text(
                  '₹${tier.price}',
                  style: TextStyle(
                    color: Colors.teal.shade800,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
              onTap: () => _showAddEditDialog(
                id: tier.id,
                currentName: tier.name,
                currentPrice: tier.price,
              ),
            ),
          );
        },
      ),
    );
  }
}
