import 'package:flutter/material.dart';
import '../models/notification_settings.dart';
import '../services/notification_service.dart';
import '../widgets/volume_slider.dart';
import '../widgets/sound_selection.dart';
import '../services/audio_service.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  late NotificationSettings _settings;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final settings = await NotificationService().getSettings();
    setState(() {
      _settings = settings;
      _isLoading = false;
    });
  }

  Future<void> _saveSettings() async {
    await NotificationService().saveSettings(_settings);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Settings saved!')),
    );
  }

  Future<void> _testSound() async {
    await AudioService().playSound(_settings.selectedSound, _settings.volume);
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notification Settings'),
        actions: [
          IconButton(
            icon: const Icon(Icons.save),
            onPressed: _saveSettings,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Enable/Disable Switch
            SwitchListTile(
              title: const Text('Enable Notifications'),
              value: _settings.isEnabled,
              onChanged: (value) {
                setState(() {
                  _settings = _settings.copyWith(isEnabled: value);
                });
              },
            ),
            const Divider(height: 32),

            // Sound Selection
            SoundSelection(
              selectedSound: _settings.selectedSound,
              onSoundSelected: (sound) {
                setState(() {
                  _settings = _settings.copyWith(selectedSound: sound);
                });
              },
            ),
            const SizedBox(height: 24),

            // Volume Control
            VolumeSlider(
              volume: _settings.volume,
              onVolumeChanged: (volume) {
                setState(() {
                  _settings = _settings.copyWith(volume: volume);
                });
              },
            ),
            const SizedBox(height: 32),

            // Test Sound Button
            Center(
              child: ElevatedButton.icon(
                onPressed: _testSound,
                icon: const Icon(Icons.volume_up),
                label: const Text('Test Sound'),
                style: ElevatedButton.styleFrom(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Information Text
            const Card(
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Note:',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'When a notification is triggered, the selected alarm sound will play '
                      'at the configured volume level. Make sure your device volume is turned up.',
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
