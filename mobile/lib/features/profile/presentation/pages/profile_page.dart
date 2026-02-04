import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../auth/providers/auth_providers.dart';
import '../../../../core/theme/app_theme.dart';
import 'package:qr_flutter/qr_flutter.dart';

class ProfilePage extends ConsumerWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentUser = ref.watch(currentUserProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profil'),
      ),
      body: currentUser.when(
        data: (user) {
          if (user == null) {
            return const Center(child: Text('Ikke innlogget'));
          }

          return SingleChildScrollView(
            child: Column(
              children: [
                // Membership card
                Container(
                  margin: const EdgeInsets.all(16),
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [AppTheme.ntPrimary, AppTheme.ntAccent],
                    ),
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.local_taxi,
                            color: AppTheme.ntSecondary,
                            size: 40,
                          ),
                          const SizedBox(width: 12),
                          Text(
                            'Norges Taxiforbund',
                            style: Theme.of(context)
                                .textTheme
                                .titleLarge
                                ?.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      Text(
                        user.displayName,
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        user.email,
                        style: const TextStyle(color: Colors.white70),
                      ),
                      if (user.phone != null) ...[
                        const SizedBox(height: 4),
                        Text(
                          user.phone!,
                          style: const TextStyle(color: Colors.white70),
                        ),
                      ],
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Text(
                              user.role.displayName,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      // QR Code
                      Center(
                        child: Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: QrImageView(
                            data: 'NT-MEMBER-${user.uid}',
                            version: QrVersions.auto,
                            size: 150,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      const Center(
                        child: Text(
                          'Medlemskort',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // Settings sections
                _SettingsSection(
                  title: 'Konto',
                  items: [
                    _SettingsItem(
                      icon: Icons.person_outline,
                      title: 'Personlig informasjon',
                      onTap: () {
                        // TODO: Navigate to edit profile
                      },
                    ),
                    _SettingsItem(
                      icon: Icons.business_outlined,
                      title: 'Organisasjon',
                      onTap: () {
                        // TODO: Navigate to organization
                      },
                    ),
                    _SettingsItem(
                      icon: Icons.lock_outline,
                      title: 'Endre passord',
                      onTap: () {
                        // TODO: Navigate to change password
                      },
                    ),
                  ],
                ),

                _SettingsSection(
                  title: 'Innstillinger',
                  items: [
                    _SettingsItem(
                      icon: Icons.notifications_outlined,
                      title: 'Varsler',
                      onTap: () {
                        // TODO: Navigate to notification settings
                      },
                    ),
                    _SettingsItem(
                      icon: Icons.download_outlined,
                      title: 'Offline dokumenter',
                      onTap: () {
                        // TODO: Navigate to offline docs
                      },
                    ),
                    _SettingsItem(
                      icon: Icons.security_outlined,
                      title: 'Sikkerhet',
                      onTap: () {
                        // TODO: Navigate to security settings
                      },
                    ),
                  ],
                ),

                _SettingsSection(
                  title: 'Om',
                  items: [
                    _SettingsItem(
                      icon: Icons.help_outline,
                      title: 'Hjelp & FAQ',
                      onTap: () {
                        // TODO: Navigate to help
                      },
                    ),
                    _SettingsItem(
                      icon: Icons.privacy_tip_outlined,
                      title: 'Personvern',
                      onTap: () {
                        // TODO: Navigate to privacy policy
                      },
                    ),
                    _SettingsItem(
                      icon: Icons.info_outline,
                      title: 'Om appen',
                      subtitle: 'Versjon 1.0.0',
                      onTap: () {
                        // TODO: Show about dialog
                      },
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                // Logout button
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: OutlinedButton.icon(
                    onPressed: () async {
                      await ref.read(loginProvider.notifier).logout();
                      if (context.mounted) {
                        context.go('/login');
                      }
                    },
                    icon: const Icon(Icons.logout),
                    label: const Text('Logg ut'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppTheme.error,
                      side: const BorderSide(color: AppTheme.error),
                    ),
                  ),
                ),

                const SizedBox(height: 32),
              ],
            ),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(child: Text('Feil: $error')),
      ),
    );
  }
}

class _SettingsSection extends StatelessWidget {
  final String title;
  final List<_SettingsItem> items;

  const _SettingsSection({
    required this.title,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Text(
            title,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: AppTheme.textSecondary,
                ),
          ),
        ),
        Card(
          margin: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: items.map((item) {
              final isLast = item == items.last;
              return Column(
                children: [
                  item,
                  if (!isLast) const Divider(height: 1),
                ],
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}

class _SettingsItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final VoidCallback onTap;

  const _SettingsItem({
    required this.icon,
    required this.title,
    this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      subtitle: subtitle != null ? Text(subtitle!) : null,
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
}
