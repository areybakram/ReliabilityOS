import 'package:reliabilityos_mobile/core/cache/pending_ack_store.dart';
import 'package:reliabilityos_mobile/features/auth/domain/auth_environment_ports.dart';

final class AppPendingActionGuard implements PendingActionGuard {
  const AppPendingActionGuard(this._store);

  final PendingAckStore _store;

  @override
  Future<bool> hasPendingActions() => _store.hasAnyPending();
}
