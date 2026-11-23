import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:touchstone/core/log/log.dart';

enum MutationState { idle, loading }

/// Tracks whether an async action is in flight. Each `key` gets its own
/// state, so several mutations can run side by side (e.g. one per list item).
class MutationController extends Notifier<MutationState> {
  MutationController(this.key);

  static final provider = NotifierProvider.autoDispose
      .family<MutationController, MutationState, int>(MutationController.new);

  final int key;

  @override
  MutationState build() => MutationState.idle;

  Future<void> action<T>({
    required Future<T> Function() mutation,
    void Function(T result)? onSuccess,
    VoidCallback? onError,
  }) async {
    state = MutationState.loading;
    try {
      final result = await mutation();
      onSuccess?.call(result);
    } catch (error, stackTrace) {
      'Mutation $key failed'.logError(error: error, stackTrace: stackTrace);
      onError?.call();
    }
    if (ref.mounted) {
      state = MutationState.idle;
    }
  }
}
