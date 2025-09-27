import 'package:flutter/material.dart';
import '../utils/constants.dart';

class SoundSelection extends StatelessWidget {
  final String selectedSound;
  final ValueChanged<String> onSoundSelected;

  const SoundSelection({
    super.key,
    required this.selectedSound,
    required this.onSoundSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Alarm Sound',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          value: selectedSound,
          onChanged: (value) => onSoundSelected(value!),
          items: AppConstants.availableSounds.map((sound) {
            return DropdownMenuItem(
              value: sound,
              child: Text(AppConstants.soundNames[sound] ?? sound),
            );
          }).toList(),
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
            contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          ),
        ),
      ],
    );
  }
}
