import 'package:flutter/material.dart';

import '../main.dart';
import '../widgets/setup_widgets.dart';

class RoleSelectionPage extends StatefulWidget {
  const RoleSelectionPage({super.key});

  @override
  State<RoleSelectionPage> createState() => _RoleSelectionPageState();
}

class _RoleSelectionPageState extends State<RoleSelectionPage> {
  bool explorerSelected = true;

  void _continue() {
    Navigator.pushNamed(
      context,
      explorerSelected ? AppRoutes.profileSetup : AppRoutes.ownerPlaceSetup,
    );
  }

  @override
  Widget build(BuildContext context) {
    return SetupPageScaffold(
      child: Column(
        children: [
          const SetupStepHeader(step: 2, total: 4),
          const SizedBox(height: 21),
          const SetupTitle(
            firstLine: 'How will you use',
            secondLine: 'AroundU?',
            description: 'Choose your role — you can always\nchange this later',
          ),
          const SizedBox(height: 22),
          _RoleCard(
            selected: explorerSelected,
            icon: Icons.explore_outlined,
            title: 'Explorer',
            description: 'Browse restaurants, cafes,\npharmacies and more. Order food,\ndiscover new places, and leave\nreviews.',
            tags: const [
              _RoleTagData(Icons.search_rounded, 'Discover'),
              _RoleTagData(Icons.shopping_bag_outlined, 'Order'),
              _RoleTagData(Icons.star_border_rounded, 'Review'),
            ],
            onTap: () {
              setState(() => explorerSelected = true);
              Navigator.pushNamed(context, AppRoutes.profileSetup);
            },
          ),
          const SizedBox(height: 11),
          _RoleCard(
            selected: !explorerSelected,
            icon: Icons.storefront_outlined,
            title: 'Business Owner',
            description: 'Add your place, manage orders,\nand connect with customers.',
            tags: const [],
            onTap: () {
              setState(() => explorerSelected = false);
              Navigator.pushNamed(context, AppRoutes.ownerPlaceSetup);
            },
          ),
          const SizedBox(height: 21),
          SetupPrimaryButton(
            label: explorerSelected ? 'Continue as Explorer →' : 'Continue as Owner →',
            onPressed: _continue,
          ),
        ],
      ),
    );
  }
}

class _RoleCard extends StatelessWidget {
  const _RoleCard({
    required this.selected,
    required this.icon,
    required this.title,
    required this.description,
    required this.tags,
    required this.onTap,
  });

  final bool selected;
  final IconData icon;
  final String title;
  final String description;
  final List<_RoleTagData> tags;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(13, 12, 13, 12),
          decoration: BoxDecoration(
            color: selected ? const Color(0xFFE5F9F5) : Colors.white.withOpacity(.58),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: selected ? setupTeal : setupBorder,
              width: selected ? 2 : 1,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 34,
                    height: 34,
                    decoration: BoxDecoration(
                      color: selected ? const Color(0xFFD1F3EC) : Colors.white.withOpacity(.9),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(icon, color: setupDark, size: 20),
                  ),
                  const SizedBox(width: 9),
                  Expanded(
                    child: Text(
                      title,
                      style: const TextStyle(color: setupDark, fontSize: 13, fontWeight: FontWeight.w800),
                    ),
                  ),
                  _SelectionMark(selected: selected),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                description,
                style: const TextStyle(color: setupMuted, fontSize: 9, height: 1.35),
              ),
              if (tags.isNotEmpty) ...[
                const SizedBox(height: 8),
                Wrap(
                  spacing: 5,
                  runSpacing: 4,
                  children: tags.map((tag) => _RoleTag(data: tag)).toList(),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _SelectionMark extends StatelessWidget {
  const _SelectionMark({required this.selected});

  final bool selected;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 20,
      height: 20,
      decoration: BoxDecoration(
        color: selected ? setupTeal : Colors.transparent,
        shape: BoxShape.circle,
        border: Border.all(color: selected ? setupTeal : setupBorder, width: 1.2),
      ),
      child: selected ? const Icon(Icons.check, color: Colors.white, size: 13) : null,
    );
  }
}

class _RoleTagData {
  const _RoleTagData(this.icon, this.label);

  final IconData icon;
  final String label;
}

class _RoleTag extends StatelessWidget {
  const _RoleTag({required this.data});

  final _RoleTagData data;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(.9),
        borderRadius: BorderRadius.circular(7),
        border: Border.all(color: setupBorder),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(data.icon, color: setupTeal, size: 10),
          const SizedBox(width: 3),
          Text(data.label, style: const TextStyle(color: setupTeal, fontSize: 7, fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}
