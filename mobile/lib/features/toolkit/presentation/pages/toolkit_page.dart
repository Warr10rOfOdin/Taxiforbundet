import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../widgets/calculators_section.dart';
import '../widgets/checklists_section.dart';

class ToolkitPage extends ConsumerWidget {
  const ToolkitPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Verktøy'),
          bottom: const TabBar(
            indicatorColor: Colors.white,
            tabs: [
              Tab(text: 'Sjekklister', icon: Icon(Icons.checklist)),
              Tab(text: 'Kalkulatorer', icon: Icon(Icons.calculate)),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            ChecklistsSection(),
            CalculatorsSection(),
          ],
        ),
      ),
    );
  }
}
