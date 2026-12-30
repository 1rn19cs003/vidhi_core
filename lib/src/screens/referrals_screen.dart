import 'package:flutter/material.dart';
import '../i18n/vidhi_text.dart';
import 'package:flutter/services.dart';
import '../api/vidhi_api_client.dart';
import '../theme/vidhi_theme.dart';
import '../widgets/atoms.dart';
import '../widgets/notice.dart';

/// Shared Refer & Earn screen backed by `/v1/promotions/referrals/*`.
class VidhiReferralsScreen extends StatefulWidget {
  /// API client used to fetch referral details and apply referral codes.
  final VidhiApiClient api;

  /// Optional active city identifier attached when applying a referral code.
  final String? cityId;

  /// Reward description shown to users.
  final String subtitle;

  /// Creates a [VidhiReferralsScreen].
  const VidhiReferralsScreen({
    super.key,
    required this.api,
    this.cityId,
    this.subtitle =
        'Share your code with friends & family to earn ₹200 credit per completed referral.',
  });

  @override
  State<VidhiReferralsScreen> createState() => _VidhiReferralsScreenState();
}

class _VidhiReferralsScreenState extends State<VidhiReferralsScreen> {
  final _applyCtrl = TextEditingController();
  bool _loading = true;
  bool _applying = false;
  String? _error;
  String? _applyMessage;
  bool _applySuccess = false;

  String _code = '';
  int _totalReferrals = 0;
  int _rewardedCount = 0;
  num _totalRewardInr = 0;
  List<Map<String, dynamic>> _referrals = const [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _applyCtrl.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final res =
          await widget.api.get('/promotions/referrals/me?limit=20')
              as Map<String, dynamic>;
      final refPage = res['referrals'] as Map<String, dynamic>?;
      final items = (refPage?['items'] as List<dynamic>? ?? const [])
          .map((e) => Map<String, dynamic>.from(e as Map))
          .toList();
      if (!mounted) return;
      setState(() {
        _code = (res['code'] as String?) ?? '';
        _totalReferrals = (res['totalReferrals'] as num?)?.toInt() ?? 0;
        _rewardedCount = (res['rewardedCount'] as num?)?.toInt() ?? 0;
        _totalRewardInr = (res['totalRewardInr'] as num?) ?? 0;
        _referrals = items;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = e.toString();
        _loading = false;
      });
    }
  }

  Future<void> _copyCode() async {
    if (_code.isEmpty) return;
    await Clipboard.setData(
      ClipboardData(
        text: tr(
          'Use my Vidhi referral code {0} when booking your next puja!',
          [_code],
        ),
      ),
    );
    if (!mounted) return;
    showVidhiMessage(context, tr('Referral code {0} copied!', [_code]));
  }

  Future<void> _applyCode() async {
    final trimmed = _applyCtrl.text.trim().toUpperCase();
    if (trimmed.length < 4) {
      setState(() {
        _applySuccess = false;
        _applyMessage = tr('Please enter a valid referral code.');
      });
      return;
    }
    setState(() {
      _applying = true;
      _applyMessage = null;
    });
    try {
      await widget.api.post('/promotions/referrals/apply', {
        'code': trimmed,
        if (widget.cityId != null && widget.cityId!.isNotEmpty)
          'cityId': widget.cityId,
      });
      _applyCtrl.clear();
      if (!mounted) return;
      setState(() {
        _applySuccess = true;
        _applyMessage = tr('Referral code applied successfully!');
      });
      await _load();
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _applySuccess = false;
        _applyMessage = e.toString();
      });
    } finally {
      if (mounted) setState(() => _applying = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: VidhiColors.whiteOff,
      appBar: AppBar(title: Text(tr('Refer & Earn'))),
      body: _loading
          ? const Padding(
              padding: EdgeInsets.all(16),
              child: VidhiSkeletonList(count: 3),
            )
          : _error != null
          ? VidhiStateView(
              icon: Icons.error_outline_rounded,
              title: tr('Could not load referrals'),
              subtitle: _error,
              actionLabel: tr('Retry'),
              onAction: _load,
            )
          : RefreshIndicator(
              onRefresh: _load,
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  VidhiCard(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.card_giftcard_rounded,
                              color: VidhiColors.primary,
                            ),
                            SizedBox(width: 8),
                            Text(
                              tr('Your Referral Code'),
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(
                          tr(widget.subtitle),
                          style: const TextStyle(
                            fontSize: 13,
                            color: VidhiColors.textSecondary,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 14,
                          ),
                          decoration: BoxDecoration(
                            color: VidhiColors.primaryBg,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: VidhiColors.primary.withValues(alpha: 0.3),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              SelectableText(
                                _code.isEmpty ? '—' : _code,
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: 1.5,
                                  color: VidhiColors.primaryDark,
                                ),
                              ),
                              TextButton.icon(
                                onPressed: _copyCode,
                                icon: const Icon(Icons.copy_rounded, size: 18),
                                label: Text(tr('Copy')),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: _StatBox(
                          label: tr('Invited'),
                          value: '$_totalReferrals',
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _StatBox(
                          label: tr('Rewarded'),
                          value: '$_rewardedCount',
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _StatBox(
                          label: tr('Earned'),
                          value: '₹$_totalRewardInr',
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  VidhiCard(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          tr('Have a Referral Code?'),
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 8),
                        if (_applyMessage != null) ...[
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: _applySuccess
                                  ? VidhiColors.successBg
                                  : VidhiColors.errorBg,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              _applyMessage!,
                              style: TextStyle(
                                fontSize: 12,
                                color: _applySuccess
                                    ? VidhiColors.success
                                    : VidhiColors.error,
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),
                        ],
                        Row(
                          children: [
                            Expanded(
                              child: TextField(
                                controller: _applyCtrl,
                                textCapitalization:
                                    TextCapitalization.characters,
                                decoration: InputDecoration(
                                  labelText: tr('Friend’s Code'),
                                  hintText: tr('VDH-ABC123'),
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            SizedBox(
                              height: 48,
                              child: ElevatedButton(
                                onPressed: _applying ? null : _applyCode,
                                child: Text(_applying ? '...' : tr('Apply')),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    tr('Your Referrals'),
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 8),
                  if (_referrals.isEmpty)
                    VidhiCard(
                      padding: EdgeInsets.all(20),
                      child: Center(
                        child: Text(
                          tr(
                            'No referrals yet. Share your code above to get started!',
                          ),
                          style: TextStyle(
                            fontSize: 13,
                            color: VidhiColors.textSecondary,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    )
                  else ...[
                    ..._referrals.map((r) {
                      final status = (r['status'] as String?) ?? 'PENDING';
                      final reward = r['rewardInr'] ?? 200;
                      final isRewarded = status == 'REWARDED';
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: VidhiCard(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 12,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    tr('Referral Reward: ₹{0}', [reward]),
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w700,
                                      fontSize: 14,
                                    ),
                                  ),
                                  Text(
                                    ((r['createdAt'] as String?) ?? '')
                                        .split('T')
                                        .first,
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: VidhiColors.textSecondary,
                                    ),
                                  ),
                                ],
                              ),
                              VidhiBadge(
                                label: tr(status),
                                bgColor: isRewarded
                                    ? VidhiColors.successBg
                                    : VidhiColors.warningBg,
                                textColor: isRewarded
                                    ? VidhiColors.success
                                    : VidhiColors.warningText,
                              ),
                            ],
                          ),
                        ),
                      );
                    }),
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 12),
                      child: Center(
                        child: Text(
                          tr("You've reached the end of your referrals"),
                          style: TextStyle(
                            fontSize: 12,
                            color: VidhiColors.textSecondary,
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
    );
  }
}

class _StatBox extends StatelessWidget {
  final String label;
  final String value;

  const _StatBox({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return VidhiCard(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w900,
              color: VidhiColors.primaryDark,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              color: VidhiColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
