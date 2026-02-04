import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../core/theme/app_theme.dart';

class SupportPage extends ConsumerWidget {
  const SupportPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Support'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Emergency contact card
            Card(
              color: AppTheme.error.withOpacity(0.1),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Icon(
                      Icons.phone_in_talk,
                      size: 60,
                      color: AppTheme.error,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Trenger du hjelp nå?',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Ring NT support',
                      style: Theme.of(context).textTheme.bodyMedium,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton.icon(
                      onPressed: () async {
                        final uri = Uri.parse('tel:+4712345678');
                        if (await canLaunchUrl(uri)) {
                          await launchUrl(uri);
                        }
                      },
                      icon: const Icon(Icons.phone),
                      label: const Text('Ring nå'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.error,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 32,
                          vertical: 16,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Åpningstider: Man-Fre 08:00-16:00',
                      style: Theme.of(context).textTheme.bodySmall,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Case submission section
            Text(
              'Send inn sak',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(
              'Har du et spørsmål som ikke haster? Send inn en sak så kontakter vi deg.',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
                  ),
            ),
            const SizedBox(height: 16),

            // Case categories
            _SupportCategoryCard(
              icon: Icons.work_outline,
              title: 'Arbeidsrett',
              description: 'Spørsmål om ansettelser, oppsigelser, konflikter',
              color: AppTheme.ntPrimary,
              onTap: () {
                _showCaseForm(context, 'Arbeidsrett');
              },
            ),
            _SupportCategoryCard(
              icon: Icons.badge_outlined,
              title: 'Løyve & Regulering',
              description: 'Spørsmål om løyver, reguleringer, lokale regler',
              color: AppTheme.info,
              onTap: () {
                _showCaseForm(context, 'Løyve & Regulering');
              },
            ),
            _SupportCategoryCard(
              icon: Icons.account_balance_outlined,
              title: 'Skatt & Regnskap',
              description: 'Spørsmål om skatt, bokføring, regnskap',
              color: AppTheme.success,
              onTap: () {
                _showCaseForm(context, 'Skatt & Regnskap');
              },
            ),
            _SupportCategoryCard(
              icon: Icons.security_outlined,
              title: 'Forsikring & Ansvar',
              description: 'Spørsmål om forsikring, erstatning, ansvar',
              color: AppTheme.warning,
              onTap: () {
                _showCaseForm(context, 'Forsikring & Ansvar');
              },
            ),
            _SupportCategoryCard(
              icon: Icons.help_outline,
              title: 'Annet',
              description: 'Andre spørsmål',
              color: Colors.grey,
              onTap: () {
                _showCaseForm(context, 'Annet');
              },
            ),

            const SizedBox(height: 24),

            // My cases
            OutlinedButton.icon(
              onPressed: () {
                // TODO: Navigate to my cases
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Mine saker kommer snart')),
                );
              },
              icon: const Icon(Icons.folder_outlined),
              label: const Text('Mine saker'),
            ),
          ],
        ),
      ),
    );
  }

  void _showCaseForm(BuildContext context, String category) {
    // TODO: Navigate to case submission form
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Sender sak: $category')),
    );
  }
}

class _SupportCategoryCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final Color color;
  final VoidCallback onTap;

  const _SupportCategoryCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              CircleAvatar(
                backgroundColor: color.withOpacity(0.2),
                child: Icon(icon, color: color),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      description,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right),
            ],
          ),
        ),
      ),
    );
  }
}
