import 'package:flutter/material.dart';
import '../models/models.dart';
import '../theme/vidhi_theme.dart';
import 'atoms.dart';

class VidhiPujaHeroHeader extends StatelessWidget {
  final PujaModel puja;
  final String imageAsset;

  const VidhiPujaHeroHeader({
    super.key,
    required this.puja,
    required this.imageAsset,
  });

  @override
  Widget build(BuildContext context) {
    return VidhiCard(
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
            child: Stack(
              children: [
                Image.asset(
                  imageAsset,
                  height: 170,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
                Positioned(
                  right: 12,
                  bottom: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: VidhiColors.primary,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      '₹${puja.basePriceInr.toStringAsFixed(0)}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  puja.name,
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900),
                ),
                const SizedBox(height: 6),
                Text(
                  puja.description,
                  style: const TextStyle(
                    fontSize: 13,
                    color: VidhiColors.textSecondary,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children: [
                    VidhiBadge(label: '${puja.defaultDurationMinutes} mins'),
                    const VidhiBadge(label: 'Verified Panditji'),
                    VidhiBadge(
                      label: puja.samagriMode == 'PANDIT_BRINGS'
                          ? 'Samagri Included'
                          : 'Samagri Checklist Ready',
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class VidhiMuhuratSlotSelector extends StatelessWidget {
  final DateTime selectedDateTime;
  final ValueChanged<DateTime> onChanged;

  const VidhiMuhuratSlotSelector({
    super.key,
    required this.selectedDateTime,
    required this.onChanged,
  });

  static const _timeSlots = [
    ('Morning', 6, 30, Color(0xFFD97706)),
    ('Midday', 11, 0, Color(0xFFE25C22)),
    ('Evening', 16, 30, Color(0xFFC2410C)),
    ('Night', 19, 30, Color(0xFF4338CA)),
  ];

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final days = List.generate(7, (i) => now.add(Duration(days: i + 1)));

    return VidhiCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Select Date & Muhurat Slot',
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 58,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: days.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (_, i) {
                final d = days[i];
                final isSelected = d.year == selectedDateTime.year &&
                    d.month == selectedDateTime.month &&
                    d.day == selectedDateTime.day;
                const weekdays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
                return GestureDetector(
                  onTap: () => onChanged(
                    DateTime(d.year, d.month, d.day, selectedDateTime.hour, selectedDateTime.minute),
                  ),
                  child: Container(
                    width: 58,
                    decoration: BoxDecoration(
                      color: isSelected ? VidhiColors.primary : VidhiColors.whiteOff,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: isSelected ? VidhiColors.primary : VidhiColors.border,
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          weekdays[d.weekday - 1],
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: isSelected ? Colors.white : VidhiColors.textSecondary,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${d.day}',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: isSelected ? Colors.white : VidhiColors.textPrimary,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _timeSlots.map((slot) {
              final isSelected = selectedDateTime.hour == slot.$2;
              final h12 = slot.$2 > 12 ? slot.$2 - 12 : slot.$2;
              final ampm = slot.$2 >= 12 ? 'PM' : 'AM';
              final min = slot.$3.toString().padLeft(2, '0');
              return ChoiceChip(
                label: Text('${slot.$1} · $h12:$min $ampm'),
                selected: isSelected,
                selectedColor: slot.$4.withValues(alpha: 0.16),
                labelStyle: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: isSelected ? slot.$4 : VidhiColors.textPrimary,
                ),
                onSelected: (_) => onChanged(
                  DateTime(
                    selectedDateTime.year,
                    selectedDateTime.month,
                    selectedDateTime.day,
                    slot.$2,
                    slot.$3,
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}

class VidhiSamagriChecklistCard extends StatefulWidget {
  final String pujaSlug;
  final String defaultMode;

  const VidhiSamagriChecklistCard({
    super.key,
    required this.pujaSlug,
    required this.defaultMode,
  });

  @override
  State<VidhiSamagriChecklistCard> createState() => _VidhiSamagriChecklistCardState();
}

class _VidhiSamagriChecklistCardState extends State<VidhiSamagriChecklistCard> {
  bool _expanded = false;

  List<String> _items() {
    if (widget.pujaSlug.contains('satyanarayan')) {
      return const [
        'Kalash, Coconut & Mango Leaves',
        'Panchamrit (Milk, Curd, Ghee, Honey, Sugar)',
        'Tulsi Leaves, Betel Leaves & Supari',
        'Haldi, Kumkum, Chandan, Akshata & Camphor',
        'Banana Leaves, Flowers & Fruits',
        'Suji Halwa / Sheera Prasad',
      ];
    }
    if (widget.pujaSlug.contains('hawan') || widget.pujaSlug.contains('havan')) {
      return const [
        'Hawan Kund & Mango Wood Samidha',
        'Pure Cow Ghee & Hawan Samagri Mix',
        'Camphor, Loban & Dhoop',
        'Kalash, Coconut & Red Cloth',
      ];
    }
    return const [
      'Kalash, Coconut & Mango Leaves',
      'Haldi, Kumkum, Incense & Camphor',
      'Fresh Flowers, Fruits & Sweets',
      'Diya with Cotton Wicks & Ghee',
    ];
  }

  @override
  Widget build(BuildContext context) {
    final items = _items();
    return VidhiCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.inventory_2_outlined, size: 18, color: VidhiColors.primary),
              const SizedBox(width: 8),
              const Expanded(
                child: Text(
                  'Samagri Checklist',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
                ),
              ),
              TextButton(
                onPressed: () => setState(() => _expanded = !_expanded),
                child: Text(_expanded ? 'Hide' : 'View (${items.length})'),
              ),
            ],
          ),
          Text(
            widget.defaultMode == 'PANDIT_BRINGS'
                ? 'Panditji brings core puja samagri; keep fruits & prasad ready.'
                : 'Please arrange these items before Panditji arrives.',
            style: const TextStyle(fontSize: 12, color: VidhiColors.textSecondary),
          ),
          if (_expanded) ...[
            const SizedBox(height: 10),
            ...items.map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(
                  children: [
                    const Icon(Icons.check_circle_outline_rounded, size: 16, color: VidhiColors.primary),
                    const SizedBox(width: 8),
                    Expanded(child: Text(item, style: const TextStyle(fontSize: 13))),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class VidhiSankalpCard extends StatelessWidget {
  final TextEditingController gotraCtrl;
  final TextEditingController familyCtrl;
  final TextEditingController noteCtrl;

  const VidhiSankalpCard({
    super.key,
    required this.gotraCtrl,
    required this.familyCtrl,
    required this.noteCtrl,
  });

  @override
  Widget build(BuildContext context) {
    return VidhiCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Sankalp Details (Optional)',
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 4),
          const Text(
            'Shared with your Panditji before the ritual begins',
            style: TextStyle(fontSize: 12, color: VidhiColors.textSecondary),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: gotraCtrl,
            decoration: const InputDecoration(labelText: 'Gotra (e.g. Kashyap, Bharadwaj)'),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: familyCtrl,
            decoration: const InputDecoration(labelText: 'Devotee / Family Names for Sankalp'),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: noteCtrl,
            decoration: const InputDecoration(labelText: 'Special Request or Landmark Note'),
          ),
        ],
      ),
    );
  }
}
