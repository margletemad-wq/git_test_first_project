import 'package:flutter/material.dart';

import '../main.dart';
import '../widgets/setup_widgets.dart';

class ProfileSetupPage extends StatefulWidget {
  const ProfileSetupPage({super.key});

  @override
  State<ProfileSetupPage> createState() => _ProfileSetupPageState();
}

class _ProfileSetupPageState extends State<ProfileSetupPage> {
  final selectedInterests = <String>{'Restaurants', 'Cafes'};

  void _toggleInterest(String interest) {
    setState(() {
      if (!selectedInterests.add(interest)) selectedInterests.remove(interest);
    });
  }

  @override
  Widget build(BuildContext context) {
    return SetupPageScaffold(
      child: Column(
        children: [
          const SetupStepHeader(step: 3, total: 4),
          const SizedBox(height: 21),
          const SetupTitle(
            firstLine: 'Set up your',
            secondLine: 'profile',
            description: 'Help us personalise your experience',
          ),
          const SizedBox(height: 17),
          const _ProfileAvatar(),
          const SizedBox(height: 5),
          const Text('Tap to add photo', style: TextStyle(color: setupTeal, fontSize: 8, fontWeight: FontWeight.w700)),
          const SizedBox(height: 18),
          const SetupField(label: 'Full Name', hint: 'Enter your full name', value: 'Mazen Maher', icon: Icons.person_outline_rounded),
          const SizedBox(height: 10),
          const SetupField(label: 'Phone Number', hint: '+20 1XX XXX XXXX', icon: Icons.phone_outlined),
          const SizedBox(height: 10),
          const SetupField(label: 'Your District', hint: 'Select your area', icon: Icons.location_on_outlined),
          const SizedBox(height: 13),
          const Align(
            alignment: Alignment.centerLeft,
            child: Text('Interests (optional)', style: TextStyle(color: setupDark, fontSize: 9, fontWeight: FontWeight.w800)),
          ),
          const SizedBox(height: 7),
          Align(
            alignment: Alignment.centerLeft,
            child: Wrap(
              spacing: 6,
              runSpacing: 6,
              children: ['Restaurants', 'Cafes', 'Bakeries', 'Pharmacies'].map((interest) {
                return _InterestChip(
                  label: interest,
                  selected: selectedInterests.contains(interest),
                  onTap: () => _toggleInterest(interest),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 22),
          Row(
            children: [
              Expanded(child: SetupOutlineButton(label: '← Back', onPressed: () => Navigator.pop(context))),
              const SizedBox(width: 9),
              Expanded(child: SetupPrimaryButton(label: 'Next →', onPressed: () => Navigator.pushNamed(context, AppRoutes.signUp))),
            ],
          ),
        ],
      ),
    );
  }
}

class _ProfileAvatar extends StatelessWidget {
  const _ProfileAvatar();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        width: 62,
        height: 62,
        decoration: const BoxDecoration(color: setupTeal, shape: BoxShape.circle),
        alignment: Alignment.center,
        child: const Text('MZ', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w800)),
      ),
    );
  }
}

class _InterestChip extends StatelessWidget {
  const _InterestChip({required this.label, required this.selected, required this.onTap});

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFFE1F8F3) : Colors.white.withOpacity(.65),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: selected ? setupTeal : setupBorder),
        ),
        child: Text(
          label,
          style: TextStyle(color: selected ? setupTeal : setupMuted, fontSize: 8, fontWeight: FontWeight.w700),
        ),
      ),
    );
  }
}
