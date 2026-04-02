import 'package:fazi_fragrances_admin_panel/core/extensions/build_context_x.dart';
import 'package:fazi_fragrances_admin_panel/core/localization/app_localizations.dart';
import 'package:fazi_fragrances_admin_panel/core/localization/locale_controller.dart';
import 'package:fazi_fragrances_admin_panel/core/theme/theme_controller.dart';
import 'package:fazi_fragrances_admin_panel/features/auth/application/auth_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;
    final theme = Theme.of(context);

    return Directionality(
      textDirection: strings.textDirection,
      child: Scaffold(
        body: DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                theme.scaffoldBackgroundColor,
                theme.colorScheme.primary.withValues(alpha: 0.12),
                theme.scaffoldBackgroundColor,
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1120),
                child: Wrap(
                  spacing: 24,
                  runSpacing: 24,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    SizedBox(
                      width: 460,
                      child: _BrandPanel(strings: strings),
                    ),
                    SizedBox(
                      width: 420,
                      child: Card(
                        child: Padding(
                          padding: const EdgeInsets.all(28),
                          child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Text(
                                  strings.text('loginTitle'),
                                  style: theme.textTheme.headlineMedium,
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  strings.text('loginSubtitle'),
                                  style: theme.textTheme.bodyMedium,
                                ),
                                const SizedBox(height: 24),
                                TextFormField(
                                  controller: _usernameController,
                                  decoration: InputDecoration(
                                    labelText: strings.text('username'),
                                  ),
                                ),
                                const SizedBox(height: 16),
                                TextFormField(
                                  controller: _passwordController,
                                  obscureText: true,
                                  decoration: InputDecoration(
                                    labelText: strings.text('password'),
                                  ),
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  strings.text('demoHint'),
                                  style: theme.textTheme.bodyMedium,
                                ),
                                const SizedBox(height: 24),
                                FilledButton(
                                  onPressed: _submit,
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 14,
                                    ),
                                    child: Text(strings.text('signIn')),
                                  ),
                                ),
                                const SizedBox(height: 16),
                                Row(
                                  children: [
                                    Expanded(
                                      child: OutlinedButton.icon(
                                        onPressed: () {
                                          ref
                                              .read(themeControllerProvider.notifier)
                                              .toggle();
                                        },
                                        icon: const Icon(Icons.contrast),
                                        label: Text(strings.text('theme')),
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: OutlinedButton.icon(
                                        onPressed: () {
                                          ref
                                              .read(localeControllerProvider.notifier)
                                              .toggle();
                                        },
                                        icon: const Icon(Icons.translate),
                                        label: Text(strings.text('language')),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _submit() {
    final isSuccess = ref.read(authControllerProvider.notifier).signIn(
          username: _usernameController.text,
          password: _passwordController.text,
        );

    if (!isSuccess) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.strings.text('loginFailed'))),
      );
      return;
    }

    context.go('/dashboard');
  }
}

class _BrandPanel extends StatelessWidget {
  const _BrandPanel({required this.strings});

  final AppLocalizations strings;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 76,
            height: 76,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: theme.colorScheme.primary.withValues(alpha: 0.16),
              border: Border.all(
                color: theme.colorScheme.primary.withValues(alpha: 0.4),
              ),
            ),
            alignment: Alignment.center,
            child: Icon(
              Icons.local_mall_outlined,
              size: 34,
              color: theme.colorScheme.primary,
            ),
          ),
          const SizedBox(height: 24),
          Text(
            strings.text('appName'),
            style: theme.textTheme.displaySmall,
          ),
          const SizedBox(height: 12),
          Text(
            strings.text('brandTagline'),
            style: theme.textTheme.bodyLarge,
          ),
          const SizedBox(height: 20),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              Chip(label: Text(strings.text('adminPanel'))),
              Chip(label: Text(strings.text('mockedAuth'))),
              Chip(label: Text(strings.text('responsiveHint'))),
            ],
          ),
        ],
      ),
    );
  }
}
