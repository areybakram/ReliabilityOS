import { Injectable } from '@nestjs/common';
import { Secret, TOTP } from 'otpauth';

const issuer = 'ReliabilityOS';

@Injectable()
export class TotpService {
  generateSecret(): string {
    return new Secret({ size: 20 }).base32;
  }

  otpauthUri(secretBase32: string, email: string): string {
    return this.totp(secretBase32, email).toString();
  }

  verify(secretBase32: string, email: string, token: string): boolean {
    const delta = this.totp(secretBase32, email).validate({ token, window: 1 });
    return delta !== null;
  }

  private totp(secretBase32: string, email: string): TOTP {
    return new TOTP({
      issuer,
      label: email,
      algorithm: 'SHA1',
      digits: 6,
      period: 30,
      secret: Secret.fromBase32(secretBase32),
    });
  }
}
