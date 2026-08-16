import 'package:flutter/material.dart';

import '../main.dart';
import '../widgets/setup_widgets.dart';

class OwnerPlaceSetupPage extends StatelessWidget {
  const OwnerPlaceSetupPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SetupPageScaffold(
      child: Column(
        children: [
          const SetupStepHeader(step: 3, total: 4),
          const SizedBox(height: 21),
          const SetupTitle(
            firstLine: 'Tell us about',
            secondLine: 'your place',
            description: 'We\'ll review and approve within 24 hours',
          ),
          const SizedBox(height: 19),
          const _UploadPlacePhoto(),
          const SizedBox(height: 18),
          const SetupField(label: 'Place Name', hint: 'Enter place name', value: 'Pizza Palace', icon: Icons.storefront_outlined),
          const SizedBox(height: 10),
          const SetupField(label: 'Category', hint: 'Select category', value: 'Restaurant', icon: Icons.grid_view_rounded),
          const SizedBox(height: 10),
          const SetupField(label: 'Address', hint: 'Enter address', value: 'Al Haram St, Beni Suef', icon: Icons.location_on_outlined),
          const SizedBox(height: 10),
          const SetupField(label: 'Business Phone', hint: '+20 82 XXX XXXX', icon: Icons.phone_outlined),
          const SizedBox(height: 22),
          Row(
            children: [
              Expanded(child: SetupOutlineButton(label: '← Back', onPressed: () => Navigator.pop(context))),
              const SizedBox(width: 9),
              Expanded(child: SetupPrimaryButton(label: 'Submit for Review', onPressed: () => Navigator.pushNamed(context, AppRoutes.signUp))),
            ],
          ),
        ],
      ),
    );
  }
}

class _UploadPlacePhoto extends StatelessWidget {
  const _UploadPlacePhoto();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 17, horizontal: 12),
        decoration: BoxDecoration(
          color: const Color(0xFFE8FAF6),
          borderRadius: BorderRadius.circular(13),
          border: Border.all(color: setupBorder, width: 1.5),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Icon(Icons.camera_alt_outlined, color: setupTeal, size: 20),
            SizedBox(width: 9),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Upload place photo', style: TextStyle(color: setupTeal, fontSize: 10, fontWeight: FontWeight.w800)),
                SizedBox(height: 2),
                Text('Logo or cover image', style: TextStyle(color: setupMuted, fontSize: 8)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
