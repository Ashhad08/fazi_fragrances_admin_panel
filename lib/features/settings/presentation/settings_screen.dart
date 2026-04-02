import 'package:fazi_fragrances_admin_panel/core/extensions/build_context_x.dart';
import 'package:fazi_fragrances_admin_panel/features/settings/application/settings_controller.dart';
import 'package:fazi_fragrances_admin_panel/shared/widgets/page_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  late final TextEditingController _whatsAppController;
  final _currentPasswordController = TextEditingController();
  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  @override
  void initState() {
    super.initState();
    final current = ref.read(settingsControllerProvider);
    _whatsAppController = TextEditingController(text: current.whatsAppNumber);
  }

  @override
  void dispose() {
    _whatsAppController.dispose();
    _currentPasswordController.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;
    final settings = ref.watch(settingsControllerProvider);

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          PageHeader(
            title: strings.text('settings'),
            subtitle: strings.text('configureSettings'),
          ),
          const SizedBox(height: 24),
          Wrap(
            spacing: 16,
            runSpacing: 16,
            children: [
              SizedBox(
                width: 460,
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          strings.text('whatsAppNumber'),
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 16),
                        TextField(
                          controller: _whatsAppController,
                          decoration: InputDecoration(
                            labelText: strings.text('whatsAppNumber'),
                          ),
                        ),
                        const SizedBox(height: 16),
                        FilledButton(
                          onPressed: () {
                            ref
                                .read(settingsControllerProvider.notifier)
                                .updateWhatsApp(_whatsAppController.text);
                            _showSavedMessage();
                          },
                          child: Text(strings.text('save')),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(
                width: 460,
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          strings.text('adminPassword'),
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 16),
                        TextField(
                          controller: _currentPasswordController,
                          obscureText: true,
                          decoration: InputDecoration(
                            labelText: strings.text('currentPassword'),
                            hintText: settings.adminPassword,
                          ),
                        ),
                        const SizedBox(height: 12),
                        TextField(
                          controller: _newPasswordController,
                          obscureText: true,
                          decoration: InputDecoration(
                            labelText: strings.text('newPassword'),
                          ),
                        ),
                        const SizedBox(height: 12),
                        TextField(
                          controller: _confirmPasswordController,
                          obscureText: true,
                          decoration: InputDecoration(
                            labelText: strings.text('confirmPassword'),
                          ),
                        ),
                        const SizedBox(height: 16),
                        FilledButton(
                          onPressed: () {
                            if (_newPasswordController.text.isNotEmpty &&
                                _newPasswordController.text ==
                                    _confirmPasswordController.text) {
                              ref
                                  .read(settingsControllerProvider.notifier)
                                  .updatePassword(_newPasswordController.text);
                              _showSavedMessage();
                            }
                          },
                          child: Text(strings.text('updateSettings')),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _showSavedMessage() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(context.strings.text('settingsSaved'))),
    );
  }
}
