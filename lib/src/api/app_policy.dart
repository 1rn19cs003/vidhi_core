import 'package:flutter/foundation.dart';

/// How people reach Vidhi, as set on the server. Anything not set is null.
class VidhiSupport {
  final String? phone;
  final String? whatsapp;
  final String? email;

  const VidhiSupport({this.phone, this.whatsapp, this.email});

  factory VidhiSupport.fromJson(Map<String, dynamic>? json) => VidhiSupport(
    phone: json?['phone'] as String?,
    whatsapp: json?['whatsapp'] as String?,
    email: json?['email'] as String?,
  );

  bool get isEmpty => phone == null && whatsapp == null && email == null;
}

/// The support contact for every screen that says "contact support".
final ValueNotifier<VidhiSupport> vidhiSupport = ValueNotifier(
  const VidhiSupport(),
);

/// A suspended account: why, in the words our team wrote for the person. Null when they gave none.
class VidhiSuspension {
  final String? reason;

  const VidhiSuspension(this.reason);
}

/// Whether version [current] is older than [minimum], such as `1.2.0` and `1.10.0`.
bool isVidhiVersionOutdated(String current, String minimum) {
  List<int> parts(String version) => [
    for (final part in version.split('.')) int.tryParse(part) ?? 0,
  ];
  final have = parts(current), need = parts(minimum);
  for (var i = 0; i < 3; i++) {
    final a = i < have.length ? have[i] : 0;
    final b = i < need.length ? need[i] : 0;
    if (a != b) return a < b;
  }
  return false;
}
