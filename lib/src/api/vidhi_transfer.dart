import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

/// Follows one request: how much has been sent, and a way to stop it.
class VidhiTransfer {
  /// From 0 to 1. It is 1 once everything has left the phone.
  final ValueNotifier<double> progress = ValueNotifier(0);
  final _stop = Completer<void>();

  bool get cancelled => _stop.isCompleted;
  Future<void> get whenCancelled => _stop.future;

  void cancel() {
    if (!cancelled) _stop.complete();
  }
}

/// A request that sends its body in small pieces, so progress can be shown and it can be stopped.
class VidhiTransferRequest extends http.BaseRequest with http.Abortable {
  static const _pieceBytes = 16 * 1024;

  final List<int> body;
  final void Function(double sent) onProgress;
  @override
  final Future<void>? abortTrigger;

  VidhiTransferRequest(
    super.method,
    super.url, {
    required this.body,
    required this.onProgress,
    this.abortTrigger,
  }) {
    contentLength = body.length;
  }

  @override
  http.ByteStream finalize() {
    super.finalize();
    return http.ByteStream(_pieces());
  }

  Stream<List<int>> _pieces() async* {
    for (var at = 0; at < body.length; at += _pieceBytes) {
      final end = (at + _pieceBytes).clamp(0, body.length);
      yield body.sublist(at, end);
      onProgress(end / body.length);
    }
  }
}
