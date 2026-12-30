enum Severity {
  sev1('SEV1'),
  sev2('SEV2'),
  sev3('SEV3'),
  sev4('SEV4');

  const Severity(this.wireName);

  final String wireName;

  static Severity? tryParse(String? value) {
    for (final severity in Severity.values) {
      if (severity.wireName == value) {
        return severity;
      }
    }
    return null;
  }
}

enum IncidentStatus {
  triggered('triggered'),
  investigating('investigating'),
  monitoring('monitoring'),
  resolved('resolved');

  const IncidentStatus(this.wireName);

  final String wireName;

  bool get isOpen => this != IncidentStatus.resolved;

  static IncidentStatus? tryParse(String? value) {
    for (final status in IncidentStatus.values) {
      if (status.wireName == value) {
        return status;
      }
    }
    return null;
  }
}
