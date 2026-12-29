final class VersionNumber implements Comparable<VersionNumber> {
  const VersionNumber({
    required this.major,
    required this.minor,
    required this.patch,
    this.preRelease,
  });

  factory VersionNumber.parse(String value) {
    final match = _pattern.firstMatch(value.trim());
    if (match == null) {
      throw FormatException('Invalid semantic version', value);
    }
    return VersionNumber(
      major: int.parse(match.group(1)!),
      minor: int.parse(match.group(2)!),
      patch: int.parse(match.group(3)!),
      preRelease: match.group(4),
    );
  }

  static final RegExp _pattern = RegExp(
    r'^(\d+)\.(\d+)\.(\d+)(?:-([0-9A-Za-z.-]+))?(?:\+[0-9A-Za-z.-]+)?$',
  );

  final int major;
  final int minor;
  final int patch;
  final String? preRelease;

  @override
  int compareTo(VersionNumber other) {
    final coreComparison = _compareCore(other);
    if (coreComparison != 0) {
      return coreComparison;
    }
    if (preRelease == null && other.preRelease == null) {
      return 0;
    }
    if (preRelease == null) {
      return 1;
    }
    if (other.preRelease == null) {
      return -1;
    }
    return preRelease!.compareTo(other.preRelease!);
  }

  int _compareCore(VersionNumber other) {
    final majorComparison = major.compareTo(other.major);
    if (majorComparison != 0) {
      return majorComparison;
    }
    final minorComparison = minor.compareTo(other.minor);
    if (minorComparison != 0) {
      return minorComparison;
    }
    return patch.compareTo(other.patch);
  }

  @override
  bool operator ==(Object other) {
    return other is VersionNumber && compareTo(other) == 0;
  }

  @override
  int get hashCode => Object.hash(major, minor, patch, preRelease);

  @override
  String toString() {
    final core = '$major.$minor.$patch';
    return preRelease == null ? core : '$core-$preRelease';
  }
}
