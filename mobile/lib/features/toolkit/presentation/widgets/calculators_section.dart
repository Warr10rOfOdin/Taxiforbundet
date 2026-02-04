import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class CalculatorsSection extends StatelessWidget {
  const CalculatorsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final calculators = [
      {
        'title': 'Feriepenger',
        'description': 'Beregn feriepenger basert på lønn og periode',
        'icon': Icons.beach_access,
        'color': AppTheme.info,
      },
      {
        'title': 'Omsetningsbasert Lønn',
        'description': 'Estimér sjåførlønn basert på omsetning og prosentsats',
        'icon': Icons.attach_money,
        'color': AppTheme.success,
      },
      {
        'title': 'Overtid',
        'description': 'Sjekk om planlagte timer utløser overtid',
        'icon': Icons.access_time,
        'color': AppTheme.warning,
      },
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: calculators.length,
      itemBuilder: (context, index) {
        final calculator = calculators[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            contentPadding: const EdgeInsets.all(16),
            leading: CircleAvatar(
              backgroundColor: (calculator['color'] as Color).withOpacity(0.2),
              child: Icon(
                calculator['icon'] as IconData,
                color: calculator['color'] as Color,
              ),
            ),
            title: Text(
              calculator['title'] as String,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            subtitle: Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(calculator['description'] as String),
            ),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              // TODO: Navigate to calculator
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Åpner: ${calculator['title']}'),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
