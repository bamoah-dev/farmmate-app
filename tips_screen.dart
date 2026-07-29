import 'package:flutter/material.dart';
import '../models/farming_tip.dart';

class TipsScreen extends StatelessWidget {
  const TipsScreen({super.key});

  static final List<FarmingTip> _tips = [
    FarmingTip(
      title: 'Crop Rotation',
      category: 'Soil Health',
      content:
          'Avoid planting the same crop in the same spot every season. '
          'Rotating crops (e.g. maize, then legumes) helps restore soil '
          'nutrients and reduces pest buildup.',
    ),
    FarmingTip(
      title: 'Mulching',
      category: 'Soil Health',
      content:
          'Cover soil around plants with dried leaves, straw, or grass. '
          'This keeps moisture in, blocks weeds, and slowly adds nutrients '
          'as it breaks down.',
    ),
    FarmingTip(
      title: 'Best Time to Water',
      category: 'Watering',
      content:
          'Water early in the morning or late in the evening. Watering '
          'during the hottest part of the day wastes water to evaporation.',
    ),
    FarmingTip(
      title: 'Spotting Pest Damage Early',
      category: 'Pest Control',
      content:
          'Check the underside of leaves weekly. Holes, discoloration, or '
          'sticky residue are early signs of pests — catching them early '
          'makes treatment much easier.',
    ),
    FarmingTip(
      title: 'Natural Pest Control',
      category: 'Pest Control',
      content:
          'Neem leaf extract or a mild soap-water spray can help control '
          'common pests without harsh chemicals.',
    ),
    FarmingTip(
      title: 'Reading Weather Before Spraying',
      category: 'Planning',
      content:
          'Avoid spraying pesticides or fertilizer right before expected '
          'rain — it can wash away before it takes effect. Check the '
          'Weather tab first.',
    ),
  ];

  IconData _iconForCategory(String category) {
  switch (category) {
    case 'Soil Health':
      return Icons.grass;
    case 'Watering':
      return Icons.water_drop;
    case 'Pest Control':
      return Icons.bug_report;
    case 'Planning':
      return Icons.calendar_today;
    default:
      return Icons.eco;
  }
}

  @override
  Widget build(BuildContext context) {
    // Group tips by category
    final Map<String, List<FarmingTip>> grouped = {};
    for (final tip in _tips) {
      grouped.putIfAbsent(tip.category, () => []).add(tip);
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Farming Tips')),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 8),
        children: grouped.entries.map((entry) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
  padding:
      const EdgeInsets.fromLTRB(16, 16, 16, 4),
  child: Row(
    children: [
      Icon(_iconForCategory(entry.key), color: Colors.green, size: 20),
      const SizedBox(width: 8),
      Text(
        entry.key,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Colors.green,
        ),
      ),
    ],
  ),
),
              ...entry.value.map((tip) {
                return Card(
                  margin: const EdgeInsets.symmetric(
                      horizontal: 12, vertical: 4),
                  child: ExpansionTile(
                    title: Text(tip.title),
                    childrenPadding:
                        const EdgeInsets.fromLTRB(16, 0, 16, 16),
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(tip.content),
                      ),
                    ],
                  ),
                );
              }),
            ],
          );
        }).toList(),
      ),
    );
  }
}