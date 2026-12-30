export type Severity = 'SEV1' | 'SEV2' | 'SEV3' | 'SEV4';

export const severities: readonly Severity[] = ['SEV1', 'SEV2', 'SEV3', 'SEV4'];

export function isSeverity(value: string): value is Severity {
  return value === 'SEV1' || value === 'SEV2' || value === 'SEV3' || value === 'SEV4';
}
