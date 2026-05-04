import 'package:flutter/material.dart';

import '../navigation/phone_navigation_bar.dart';

class WasteGuideScreen extends StatelessWidget {
  const WasteGuideScreen({super.key});

  static const List<_GuideEntry> _entries = <_GuideEntry>[
    _GuideEntry(
      title: 'Biodegradable',
      icon: Icons.eco,
      color: Color(0xFF2E7D32),
      description:
          'Food scraps, fruit peels, and compostable paper break down safely and belong in the biodegradable stream.',
    ),
    _GuideEntry(
      title: 'Recyclable',
      icon: Icons.recycling,
      color: Color(0xFF1565C0),
      description:
          'Clean bottles, cans, and dry paper are usually suitable for recycling when sorted correctly.',
    ),
    _GuideEntry(
      title: 'Residual',
      icon: Icons.delete_outline,
      color: Color(0xFF424242),
      description:
          'Contaminated packaging, mixed materials, and non-recyclable waste should go to the residual bin.',
    ),
    _GuideEntry(
      title: 'Hazardous',
      icon: Icons.warning_amber_rounded,
      color: Color(0xFFC62828),
      description:
          'Batteries, bulbs, and e-waste require special handling and must never go into general waste.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F8EE),
      appBar: AppBar(
        title: const Text('Waste Guide'),
        backgroundColor: const Color(0xFF1B5E20),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      bottomNavigationBar: const PhoneNavigationBar(currentIndex: 1),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
        physics: const BouncingScrollPhysics(),
        children: [
          const Text(
            'Quick sorting tips',
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.w900,
              letterSpacing: 0.3,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Learn the four main waste streams and how to sort each item with confidence.',
            style: TextStyle(
              fontSize: 15,
              height: 1.6,
              color: Color(0xFF5B6B58),
            ),
          ),
          const SizedBox(height: 24),
          const _HowItWorksSection(),
          const SizedBox(height: 20),
          for (final entry in _entries) ...[
            _GuideCard(entry: entry),
            const SizedBox(height: 16),
          ],
          const SizedBox(height: 6),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: const Color(0xFFD9E5D1)),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x11000000),
                  blurRadius: 14,
                  offset: Offset(0, 6),
                ),
              ],
            ),
            child: Row(
              children: const [
                Icon(Icons.info_outline, color: Color(0xFF2E7D32), size: 26),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Tip: when in doubt, check if the item is clean and dry. Contamination is the biggest recycling challenge.',
                    style: TextStyle(
                      fontSize: 14.5,
                      height: 1.5,
                      color: Color(0xFF4F5B49),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _GuideCard extends StatelessWidget {
  const _GuideCard({required this.entry});

  final _GuideEntry entry;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(22),
      elevation: 8,
      shadowColor: const Color(0x22000000),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: const Color(0xFFE7EDDE)),
        ),
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: entry.color.withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                ),
                child: Icon(entry.icon, color: entry.color, size: 28),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      entry.title,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: entry.color,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      entry.description,
                      style: const TextStyle(
                        fontSize: 15,
                        height: 1.6,
                        color: Color(0xFF535B4F),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: entry.color.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Text(
                  'Key',
                  style: TextStyle(
                    color: Color(0xFF4B5B46),
                    fontWeight: FontWeight.w700,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HowItWorksSection extends StatelessWidget {
  const _HowItWorksSection();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: const Color(0xFFD9E5D1)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x11000000),
            blurRadius: 16,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text(
            'How it works',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w900,
              letterSpacing: 0.2,
            ),
          ),
          SizedBox(height: 12),
          _StepItem(
            icon: Icons.search_rounded,
            title: 'Choose your item',
            description:
                'Watch the item as it falls and decide which waste stream it belongs to at a glance.',
          ),
          SizedBox(height: 12),
          _StepItem(
            icon: Icons.drive_file_move_outline,
            title: 'Sort it correctly',
            description:
                'Place the item in the correct waste stream to earn points and build good sorting habits.',
          ),
          SizedBox(height: 12),
          _StepItem(
            icon: Icons.star_outline,
            title: 'Get instant feedback',
            description:
                'The game tells you if the choice was right, helping you learn faster with every round.',
          ),
          SizedBox(height: 12),
          _StepItem(
            icon: Icons.auto_graph_rounded,
            title: 'Improve over time',
            description:
                'Track progress, unlock new challenges, and become confident in real-world sorting.',
          ),
        ],
      ),
    );
  }
}

class _StepItem extends StatelessWidget {
  const _StepItem({
    required this.icon,
    required this.title,
    required this.description,
  });

  final IconData icon;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 34,
          height: 34,
          decoration: BoxDecoration(
            color: const Color(0xFFE8F0E6),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, size: 20, color: const Color(0xFF2E7D32)),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                description,
                style: const TextStyle(
                  fontSize: 14,
                  height: 1.5,
                  color: Color(0xFF5B6B58),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _GuideEntry {
  const _GuideEntry({
    required this.title,
    required this.icon,
    required this.color,
    required this.description,
  });

  final String title;
  final IconData icon;
  final Color color;
  final String description;
}
