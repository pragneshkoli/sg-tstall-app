// tier_model.dart
class Tier {
  final String id;
  final String name;
  final int price;

  Tier({required this.id, required this.name, required this.price});

  factory Tier.fromJson(Map<String, dynamic> json) {
    return Tier(id: json['_id'], name: json['name'], price: json['price']);
  }
}

// employee_model.dart
class Employee {
  final String id;
  final String name;
  final String username;

  Employee({required this.id, required this.name, required this.username});

  factory Employee.fromJson(Map<String, dynamic> json) {
    return Employee(
      id: json['_id'],
      name: json['name'],
      username: json['username'],
    );
  }
}

// customer_model.dart (Extending User concept)
class Customer {
  final String id;
  final String name;
  final String username;
  final int balance;
  final String tierId;
  final String locationString;
  final String? phone;

  Customer({
    required this.id,
    required this.name,
    required this.username,
    required this.balance,
    required this.tierId,
    required this.locationString,
    this.phone,
  });

  factory Customer.fromJson(Map<String, dynamic> json) {
    final loc = json['location'];
    String locStr = '';
    if (loc != null) {
      locStr = '${loc['block']}-${loc['floor']}-${loc['officeNo']}';
    }

    return Customer(
      id: json['_id'],
      name: json['name'] ?? 'Unknown',
      username: json['username'] ?? '',
      balance: json['balance'] ?? 0,
      tierId: json['tier'] != null
          ? (json['tier'] is Map
                ? json['tier']['_id']
                : json['tier'].toString())
          : '',
      locationString: locStr,
      phone: json['phone'],
    );
  }
}
