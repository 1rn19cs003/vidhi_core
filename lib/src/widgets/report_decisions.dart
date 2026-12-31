import 'package:flutter/material.dart';

import '../i18n/vidhi_text.dart';
import 'notice.dart';

/// What our team is checking or has decided about a booking, from the booking the server sent.
class VidhiReportDecisions extends StatelessWidget {
  final Map<String, dynamic> booking;

  const VidhiReportDecisions({super.key, required this.booking});

  @override
  Widget build(BuildContext context) {
    final decided = ((booking['reports'] as List<dynamic>?) ?? const [])
        .whereType<Map<String, dynamic>>()
        .where((r) => r['status'] == 'RESOLVED');
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (booking['openReport'] != null)
          VidhiNotice(
            kind: VidhiNoticeKind.pending,
            text: booking['openReport'] == 'MINE'
                ? tr('You reported a problem. Our team is checking it.')
                : tr('Our team is checking this booking and may call you.'),
            detail: tr('The booking goes on as planned until we tell you.'),
          ),
        for (final report in decided)
          VidhiNotice(
            kind: VidhiNoticeKind.info,
            text: report['mine'] == true
                ? tr('Our decision on the problem you reported')
                : tr('Our decision about this booking'),
            detail: [
              if ((report['decision'] as String?)?.isNotEmpty == true)
                report['decision'],
              if (((report['refundInr'] as num?) ?? 0) > 0)
                tr('₹{0} goes back to you.', [
                  (report['refundInr'] as num).toStringAsFixed(0),
                ]),
            ].join('\n'),
          ),
      ],
    );
  }
}
