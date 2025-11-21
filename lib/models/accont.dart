// lib/models/account.dart
class Account {
  final String email;
  final String userName;
  final String accType;
  final String dateOfBirth;

  Account({
    required this.email,
    required this.userName,
    required this.accType,
    required this.dateOfBirth,
  });

  factory Account.fromJson(Map<String, dynamic> json) {
    return Account(
      email: json['email'] ?? '',
      userName: json['userName'] ?? '',
      accType: json['accType'] ?? '',
      dateOfBirth: json['dateOfBirth'] ?? '',
    );
  }

  bool get isAdmin => accType.toLowerCase() == 'admin';
}