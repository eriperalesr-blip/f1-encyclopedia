import 'package:flutter/material.dart';
import '../models/regulation_topic.dart';
import '../theme/app_theme.dart';

class RegulationsScreen extends StatefulWidget {
  const RegulationsScreen({super.key});

  @override
  State<RegulationsScreen> createState() => _RegulationsScreenState();
}

class _RegulationsScreenState extends State<RegulationsScreen> {
  String _query = '';
  String? _category;

  @override
  Widget build(BuildContext context) {
    var topics = regulationTopics.where((t) {
      final matchesQuery = _query.isEmpty ||
          t.title.toLowerCase().contains(_query) ||
          t.explanation.toLowerCase().contains(_query);
      final matchesCategory = _category == null || t.category == _category;
      return matchesQuery && matchesCategory;
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('REGLAMENTO FIA')),
      body: Column(
        children: [
          const RacingStripe(),
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              onChanged: (v) => setState(() => _query = v.toLowerCase()),
              decoration: const InputDecoration(
                hintText: 'Ej: DRS, bandera roja, penalización...',
                prefixIcon: Icon(Icons.search, color: AppColors.textSecondary),
              ),
            ),
          ),
          SizedBox(
            height: 40,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              children: [
                _CategoryChip(
                  label: 'Todas',
                  selected: _category == null,
                  onTap: () => setState(() => _category = null),
                ),
                ...regulationCategories.map((c) => _CategoryChip(
                      label: c,
                      selected: _category == c,
                      onTap: () => setState(() => _category = c),
                    )),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: topics.isEmpty
                ? const Center(
                    child: Text('Sin resultados', style: TextStyle(color: AppColors.textSecondary)),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.all(12),
                    itemCount: topics.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 8),
                    itemBuilder: (context, index) {
                      final t = topics[index];
                      return ExpansionTile(
                        collapsedBackgroundColor: AppColors.surface,
                        backgroundColor: AppColors.surface,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14)),
                        collapsedShape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14)),
                        title: Text(t.title,
                            style: const TextStyle(fontWeight: FontWeight.w700)),
                        subtitle: Text(t.category,
                            style: const TextStyle(
                                color: AppColors.accentGold, fontSize: 11)),
                        children: [
                          Padding(
                            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: Text(t.explanation,
                                  style: const TextStyle(
                                      color: AppColors.textSecondary, height: 1.4)),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;
  const _CategoryChip({required this.label, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        label: Text(label),
        selected: selected,
        onSelected: (_) => onTap(),
        selectedColor: AppColors.racingRed,
        backgroundColor: AppColors.surface,
        labelStyle: TextStyle(
          color: selected ? Colors.white : AppColors.textSecondary,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
