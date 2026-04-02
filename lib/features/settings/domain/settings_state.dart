class SettingsState {
  const SettingsState({
    required this.whatsAppNumber,
    required this.adminPassword,
  });

  final String whatsAppNumber;
  final String adminPassword;

  SettingsState copyWith({
    String? whatsAppNumber,
    String? adminPassword,
  }) {
    return SettingsState(
      whatsAppNumber: whatsAppNumber ?? this.whatsAppNumber,
      adminPassword: adminPassword ?? this.adminPassword,
    );
  }
}
