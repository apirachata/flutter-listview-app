

/// RegisterData model class for storing registration form data.
class RegisterData {
  final String name;
  final String department;
  final String gender;
  final DateTime? birthday;
  final bool acceptTerm;

  RegisterData({
    required this.name,
    required this.department,
    required this.gender,
    this.birthday,
    required this.acceptTerm,
  });

  @override
  String toString() {
    return 'Name: $name, Department: $department, Gender: $gender, '
        'Birthday: ${birthday != null ? "${birthday!.day}/${birthday!.month}/${birthday!.year}" : "N/A"}, '
        'Accept Terms: $acceptTerm';
  }
}
