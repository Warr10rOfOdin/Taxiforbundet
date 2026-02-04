import 'package:flutter/material.dart';

class ChecklistsSection extends StatelessWidget {
  const ChecklistsSection({super.key});

  @override
  Widget build(BuildContext context) {
    // Sample checklists for MVP
    final checklists = [
      {
        'title': 'Ansette en sjåfør',
        'description': 'Komplett veiledning for ansettelsesprosessen',
        'steps': 8,
        'category': 'Ansettelse',
      },
      {
        'title': 'Arbeidstidsplanlegging',
        'description': 'Planlegg skift i henhold til tariffavtalen',
        'steps': 6,
        'category': 'Arbeidstid',
      },
      {
        'title': 'HMS & Internkontroll',
        'description': 'Sjekk at HMS-rutiner er på plass',
        'steps': 10,
        'category': 'HMS',
      },
      {
        'title': 'Ferie og feriepenger',
        'description': 'Håndter ferieplanlegging og utbetaling',
        'steps': 5,
        'category': 'Ferie',
      },
      {
        'title': 'Oppsigelse og avslutning',
        'description': 'Korrekt fremgangsmåte ved oppsigelse',
        'steps': 7,
        'category': 'Ansettelse',
      },
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: checklists.length,
      itemBuilder: (context, index) {
        final checklist = checklists[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            contentPadding: const EdgeInsets.all(16),
            leading: CircleAvatar(
              backgroundColor: Theme.of(context).colorScheme.primary.withOpacity(0.1),
              child: Icon(
                Icons.checklist,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
            title: Text(
              checklist['title'] as String,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 4),
                Text(checklist['description'] as String),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Chip(
                      label: Text(
                        checklist['category'] as String,
                        style: const TextStyle(fontSize: 11),
                      ),
                      padding: EdgeInsets.zero,
                      visualDensity: VisualDensity.compact,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '${checklist['steps']} steg',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ],
            ),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              // TODO: Navigate to checklist details
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Åpner: ${checklist['title']}'),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
