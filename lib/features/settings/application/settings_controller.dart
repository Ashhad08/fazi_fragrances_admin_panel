import 'package:fazi_fragrances_admin_panel/features/settings/domain/settings_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final settingsControllerProvider =
    NotifierProvider<SettingsController, SettingsState>(
      SettingsController.new,
    );

class SettingsController extends Notifier<SettingsState> {
  @override
  SettingsState build() => const SettingsState(
        whatsAppNumber: '+92 300 1234567',
        adminPassword: 'admin123',
      );

  void updateWhatsApp(String value) {
    state = state.copyWith(whatsAppNumber: value.trim());
  }

  void updatePassword(String value) {
    state = state.copyWith(adminPassword: value);
  }
}
