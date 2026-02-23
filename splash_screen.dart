class TrustedContact {
  TrustedContact({
    required this.name,
    required this.phone,
    this.isPrimary = false,
    this.autoSosEnabled = true,
  });

  final String name;
  final String phone;
  bool isPrimary;
  bool autoSosEnabled;

  Map<String, dynamic> toJson() => {
        'name': name,
        'phone': phone,
        'isPrimary': isPrimary,
        'autoSosEnabled': autoSosEnabled,
      };
}
