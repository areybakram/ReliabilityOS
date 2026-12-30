import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/clock/app_clock.dart';
import '../../../core/errors/api_failure.dart';
import '../domain/incident_models.dart';
import '../domain/incident_repository.dart';

final incidentClockProvider = Provider<AppClock>((ref) {
  return const SystemClock();
});

final incidentRepositoryProvider = Provider<IncidentRepository>((ref) {
  throw UnimplementedError('incidentRepositoryProvider must be overridden.');
});

final idempotencyKeyGeneratorProvider = Provider<IdempotencyKeyGenerator>((
  ref,
) {
  return RandomIdempotencyKeyGenerator();
});

final class IncidentActor {
  const IncidentActor({
    required this.orgId,
    required this.userId,
    required this.userName,
    required this.canRespond,
    required this.canDeclare,
  });

  final String orgId;
  final String userId;
  final String userName;
  final bool canRespond;
  final bool canDeclare;

  bool get isObserver => !canRespond;
}

IncidentFailureKind classifyIncidentFailure(ApiFailure failure) {
  if (failure.isOffline) {
    return IncidentFailureKind.offline;
  }
  if (failure.isAccessRemoved) {
    return IncidentFailureKind.accessRemoved;
  }
  if (failure.isForbidden) {
    return IncidentFailureKind.forbidden;
  }
  if (failure.isNotFound) {
    return IncidentFailureKind.notFound;
  }
  if (failure.isVersionConflict) {
    return IncidentFailureKind.versionConflict;
  }
  if (failure.isValidation) {
    return IncidentFailureKind.validation;
  }
  return IncidentFailureKind.unknown;
}
