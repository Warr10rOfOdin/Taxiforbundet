import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class LibraryPage extends ConsumerStatefulWidget {
  const LibraryPage({super.key});

  @override
  ConsumerState<LibraryPage> createState() => _LibraryPageState();
}

class _LibraryPageState extends ConsumerState<LibraryPage> {
  final _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Sample documents for MVP
    final documents = [
      {
        'title': 'Arbeidsavtale mal',
        'category': 'Ansettelse',
        'summary': 'Standard arbeidsavtale for taxisjåfører',
        'offline': true,
      },
      {
        'title': 'HMS-rutiner for drosje',
        'category': 'HMS',
        'summary': 'Komplette HMS-rutiner og internkontroll',
        'offline': true,
      },
      {
        'title': 'Tariffavtale 2024-2026',
        'category': 'Tariff',
        'summary': 'Gjeldende tariffavtale for taxinæringen',
        'offline': true,
      },
      {
        'title': 'Etiske retningslinjer',
        'category': 'Etikk',
        'summary': 'NT sine etiske retningslinjer for medlemmer',
        'offline': false,
      },
      {
        'title': 'Fritt Taxivalg - Klistremerke',
        'category': 'Merkevare',
        'summary': 'Retningslinjer for bruk av klistremerke',
        'offline': false,
      },
      {
        'title': 'Oppsigelsesmal',
        'category': 'Ansettelse',
        'summary': 'Mal for oppsigelse av arbeidsforhold',
        'offline': true,
      },
    ];

    final filteredDocs = _searchQuery.isEmpty
        ? documents
        : documents.where((doc) {
            final title = doc['title'] as String;
            final category = doc['category'] as String;
            final summary = doc['summary'] as String;
            final query = _searchQuery.toLowerCase();
            return title.toLowerCase().contains(query) ||
                category.toLowerCase().contains(query) ||
                summary.toLowerCase().contains(query);
          }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Bibliotek'),
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: () {
              // TODO: Show filter dialog
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Search bar
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Søk i dokumenter...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchQuery.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          setState(() {
                            _searchController.clear();
                            _searchQuery = '';
                          });
                        },
                      )
                    : null,
              ),
              onChanged: (value) {
                setState(() {
                  _searchQuery = value;
                });
              },
            ),
          ),

          // Documents list
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: filteredDocs.length,
              itemBuilder: (context, index) {
                final doc = filteredDocs[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(16),
                    leading: CircleAvatar(
                      backgroundColor:
                          Theme.of(context).colorScheme.primary.withOpacity(0.1),
                      child: Icon(
                        Icons.description,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                    title: Text(
                      doc['title'] as String,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 4),
                        Text(doc['summary'] as String),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Chip(
                              label: Text(
                                doc['category'] as String,
                                style: const TextStyle(fontSize: 11),
                              ),
                              padding: EdgeInsets.zero,
                              visualDensity: VisualDensity.compact,
                            ),
                            if (doc['offline'] as bool) ...[
                              const SizedBox(width: 8),
                              const Icon(
                                Icons.offline_pin,
                                size: 16,
                                color: Colors.green,
                              ),
                              const SizedBox(width: 4),
                              const Text(
                                'Offline',
                                style: TextStyle(
                                  fontSize: 11,
                                  color: Colors.green,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ],
                    ),
                    trailing: PopupMenuButton<String>(
                      itemBuilder: (context) => [
                        const PopupMenuItem(
                          value: 'view',
                          child: Row(
                            children: [
                              Icon(Icons.visibility),
                              SizedBox(width: 8),
                              Text('Vis'),
                            ],
                          ),
                        ),
                        const PopupMenuItem(
                          value: 'download',
                          child: Row(
                            children: [
                              Icon(Icons.download),
                              SizedBox(width: 8),
                              Text('Last ned'),
                            ],
                          ),
                        ),
                        const PopupMenuItem(
                          value: 'share',
                          child: Row(
                            children: [
                              Icon(Icons.share),
                              SizedBox(width: 8),
                              Text('Del'),
                            ],
                          ),
                        ),
                      ],
                      onSelected: (value) {
                        // TODO: Handle menu actions
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('$value: ${doc['title']}')),
                        );
                      },
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
