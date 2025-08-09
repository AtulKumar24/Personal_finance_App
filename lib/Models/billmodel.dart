class BillModel {
  final String id;
  final String name;
  final double amount;
  final DateTime dueDate;
  final bool isPaid;

  BillModel({
    required this.id,
    required this.name,
    required this.amount,
    required this.dueDate,
    this.isPaid = false,
  });

  factory BillModel.fromJson(Map<String, dynamic> json) {
    return BillModel(
      id: json['id'],
      name: json['name'],
      amount: json['amount'].toDouble(),
      dueDate: DateTime.parse(json['dueDate']),
      isPaid: json['isPaid'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'amount': amount,
      'dueDate': dueDate.toIso8601String(),
      'isPaid': isPaid,
    };
  }
}