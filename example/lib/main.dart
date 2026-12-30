import 'package:flutter/material.dart';
import 'package:vidhi_core/vidhi_core.dart';

void main() {
  runApp(const VidhiCoreExampleApp());
}

/// Minimal example showcasing `vidhi_core` theme, atoms, and map picker.
class VidhiCoreExampleApp extends StatefulWidget {
  /// Creates a [VidhiCoreExampleApp].
  const VidhiCoreExampleApp({super.key});

  @override
  State<VidhiCoreExampleApp> createState() => _VidhiCoreExampleAppState();
}

class _VidhiCoreExampleAppState extends State<VidhiCoreExampleApp> {
  String _lang = 'en';
  bool _notifications = true;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'vidhi_core Example',
      theme: VidhiTheme.customerTheme(),
      home: Scaffold(
        appBar: AppBar(title: const Text('vidhi_core Example')),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            VidhiCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Language Selector',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 8),
                  VidhiDropdown<String>(
                    value: _lang,
                    leadingIcon: Icons.translate_rounded,
                    options: const [
                      VidhiDropdownOption(value: 'en', label: 'English'),
                      VidhiDropdownOption(value: 'hi', label: 'हिन्दी'),
                      VidhiDropdownOption(value: 'kn', label: 'ಕನ್ನಡ'),
                    ],
                    onChanged: (v) => setState(() => _lang = v),
                  ),
                  const SizedBox(height: 12),
                  VidhiSettingTile(
                    icon: Icons.notifications_active_rounded,
                    title: 'Notifications',
                    subtitle: 'Enable ritual reminders',
                    value: _notifications,
                    onChanged: (v) => setState(() => _notifications = v),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Builder(
              builder: (ctx) => VidhiButton(
                label: 'Select Location on Map',
                icon: Icons.map_rounded,
                onPressed: () => showVidhiMapPickerSheet(ctx),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
