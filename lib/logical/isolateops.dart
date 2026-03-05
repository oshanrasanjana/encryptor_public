import 'dart:async';
import 'dart:isolate';
import 'package:flutter/services.dart';

class IsolationManager {
  static IsolationManager? _instance; // No permanent singleton
  SendPort? _sendPort;
  ReceivePort? _receivePort;
  Isolate? _isolate;
  final Map<int, Completer<dynamic>> _pendingRequests = {};
  int _nextRequestId = 0;
  bool _isInitializing = false;

  IsolationManager._();

  /// Public factory — ensures only one instance per isolate at a time
  factory IsolationManager() {
    return _instance ??= IsolationManager._();
  }

  /// Ensure isolate is running
  Future<void> _ensureIsolate() async {
    if (_sendPort != null || _isInitializing) return;
    _isInitializing = true;

    _receivePort = ReceivePort();
    _receivePort!.listen(_handleResponse);

    final initPort = ReceivePort();
    _isolate = await Isolate.spawn(_processOnIso, initPort.sendPort);

    // Wait for child isolate to send back its sendPort
    _sendPort = (await initPort.first as List)[0] as SendPort;
    _isInitializing = false;
  }

  /// Submit a task — starts isolate if not running
  Future<T?> run<T>({
    required Future<T> Function(dynamic) operation,
    required dynamic data,
    RootIsolateToken? token,
  }) async {
    await _ensureIsolate();
    if (_sendPort == null) throw StateError("Failed to start isolate");

    final requestId = _nextRequestId++;
    final completer = Completer<T?>();
    _pendingRequests[requestId] = completer;

    _sendPort!.send([
      requestId,
      _receivePort!.sendPort,
      token,
      operation,
      data,
    ]);

    final result = await completer.future;
    _checkAutoDispose();
    return result;
  }

  /// Handle incoming isolate responses
  void _handleResponse(dynamic message) {
    final responseId = (message as List)[0] as int;
    final data = message[1];
    final completer = _pendingRequests.remove(responseId);
    completer?.complete(data);
  }

  /// Kill isolate and free memory if no pending requests
  void _checkAutoDispose() {
    if (_pendingRequests.isEmpty) {
      dispose();
    }
  }

  /// Full cleanup
  void dispose() {
    _receivePort?.close();
    _isolate?.kill(priority: Isolate.immediate);
    _receivePort = null;
    _sendPort = null;
    _isolate = null;
    _instance = null;
    _pendingRequests.clear();
    _nextRequestId = 0;
    _isInitializing = false;
  }

  /// Static isolate entry
  @pragma('vm:entry-point')
  static Future<void> _processOnIso(SendPort sendPort) async {
    final receivePort = ReceivePort();
    sendPort.send([receivePort.sendPort]);

    await for (final message in receivePort) {
      final requestId = message[0] as int;
      final replyTo = message[1] as SendPort;
      final token = message[2] as RootIsolateToken?;
      final operation = message[3] as Future<dynamic> Function(dynamic);
      final data = message[4];

      try {
        if (token != null) {
          BackgroundIsolateBinaryMessenger.ensureInitialized(token);
        }
        final result = await operation(data);
        replyTo.send([requestId, result]);
      } catch (_) {
        replyTo.send([requestId, null]);
      }
    }
  }
}
