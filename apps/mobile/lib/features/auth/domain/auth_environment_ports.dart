import 'auth_models.dart';

abstract interface class DeviceInfoProvider {
  Future<DeviceInfo> currentDevice();
}

abstract interface class OrgScopedDataCleaner {
  Future<void> clearOrganisationScopedData();
}

abstract interface class PendingActionGuard {
  Future<bool> hasPendingActions();
}

abstract interface class AuthClock {
  DateTime now();
}
