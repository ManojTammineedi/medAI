import 'dart:async';
import 'dart:isolate';

class IsolateManager {
  static final IsolateManager _instance = IsolateManager._internal();
  factory IsolateManager() => _instance;
  IsolateManager._internal();

  Future<T> computeTask<T>(FutureOr<T> Function() task) async {
    final receivePort = ReceivePort();
    
    try {
      await Isolate.spawn(_isolateEntry, _IsolateMessage(task, receivePort.sendPort));
      return await receivePort.first as T;
    } catch (e) {
      throw Exception('Isolate computation failed: $e');
    }
  }

  static void _isolateEntry(_IsolateMessage message) async {
    try {
      final result = await message.task();
      message.sendPort.send(result);
    } catch (e) {
      message.sendPort.send(e);
    }
  }
}

class _IsolateMessage {
  final Function task;
  final SendPort sendPort;

  _IsolateMessage(this.task, this.sendPort);
}
