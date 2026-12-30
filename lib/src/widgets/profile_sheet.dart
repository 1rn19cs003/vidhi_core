import 'package:flutter/material.dart';
import '../i18n/vidhi_text.dart';
import '../api/vidhi_api_client.dart';
import '../theme/vidhi_theme.dart';
import 'notice.dart';
import 'atoms.dart';

Future<String?> showVidhiProfileSheet({
  required BuildContext context,
  required VidhiApiClient api,
  required String currentName,
  required String currentPhone,
  required String currentLang,
  required VoidCallback onUpdated,
  required VoidCallback onLogout,
  String? photoUrl,
  bool verified = false,
}) {
  return showModalBottomSheet<String>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (ctx) => _VidhiProfileSheet(
      api: api,
      currentName: currentName,
      currentPhone: currentPhone,
      currentLang: currentLang,
      onUpdated: onUpdated,
      onLogout: onLogout,
      photoUrl: photoUrl,
      verified: verified,
    ),
  );
}

class _VidhiProfileSheet extends StatefulWidget {
  final VidhiApiClient api;
  final String currentName;
  final String currentPhone;
  final String currentLang;
  final VoidCallback onUpdated;
  final VoidCallback onLogout;
  final String? photoUrl;
  final bool verified;

  const _VidhiProfileSheet({
    required this.api,
    required this.currentName,
    required this.currentPhone,
    required this.currentLang,
    required this.onUpdated,
    required this.onLogout,
    this.photoUrl,
    required this.verified,
  });

  @override
  State<_VidhiProfileSheet> createState() => _VidhiProfileSheetState();
}

class _VidhiProfileSheetState extends State<_VidhiProfileSheet> {
  late TextEditingController _nameCtrl;
  bool _saving = false;
  String? _nameError;

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController(text: widget.currentName);
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final trimmed = _nameCtrl.text.trim();
    if (trimmed.length < 2) {
      setState(() => _nameError = tr('Enter your name'));
      return;
    }
    setState(() => _saving = true);
    try {
      await widget.api.patch('/auth/me', {'name': trimmed});
      widget.onUpdated();
      if (mounted) Navigator.pop(context, trimmed);
    } catch (e) {
      if (mounted) {
        showVidhiMessage(context, e);
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: VidhiColors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      padding: EdgeInsets.fromLTRB(
        20,
        16,
        20,
        MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: VidhiColors.border,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              VidhiAvatarButton(
                name: widget.currentName,
                onTap: () {},
                api: widget.api,
                photoUrl: widget.photoUrl,
                verified: widget.verified,
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.currentName.isEmpty
                        ? tr('My Profile')
                        : widget.currentName,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  Text(
                    widget.currentPhone,
                    style: const TextStyle(
                      fontSize: 13,
                      color: VidhiColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 20),
          TextField(
            controller: _nameCtrl,
            textCapitalization: TextCapitalization.words,
            decoration: InputDecoration(
              labelText: tr('Full Name'),
              errorText: _nameError,
            ),
          ),
          const SizedBox(height: 20),
          VidhiButton(
            label: tr('Save Profile'),
            loading: _saving,
            onPressed: _save,
          ),
          const SizedBox(height: 10),
          TextButton.icon(
            onPressed: () {
              Navigator.pop(context);
              widget.onLogout();
            },
            icon: const Icon(Icons.logout, color: VidhiColors.error),
            label: Text(
              tr('Sign Out'),
              style: TextStyle(
                color: VidhiColors.error,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
