import 'dotenv/config';

import { Resend } from 'resend';

import { AppLoggerService } from '../logging/app-logger.service';
import { loadConfig } from '../config/config';
import { EmailSendError } from './email';
import { ResendEmailSender } from './resend-email.sender';

function readOption(args: readonly string[], name: string): string | undefined {
  const prefix = `--${name}=`;
  for (let index = 0; index < args.length; index++) {
    const argument = args[index];
    if (argument === undefined) {
      continue;
    }
    if (argument.startsWith(prefix)) {
      return argument.slice(prefix.length);
    }
    if (argument === `--${name}`) {
      return args[index + 1];
    }
  }
  return undefined;
}

async function main(): Promise<void> {
  const args = process.argv.slice(2);
  const to = readOption(args, 'to');
  if (to === undefined || to.trim() === '') {
    process.stderr.write('Usage: email:test -- --to <address> [--subject <subject>]\n');
    process.exitCode = 64;
    return;
  }

  const config = loadConfig(process.env);
  const logger = new AppLoggerService(config);
  const client = config.email.resendApiKey === null ? null : new Resend(config.email.resendApiKey);
  const sender = new ResendEmailSender(config, client, logger);
  const subject = readOption(args, 'subject') ?? 'ReliabilityOS email provider test';

  try {
    const result = await sender.send({
      to,
      subject,
      text: 'ReliabilityOS email provider is configured.',
      html: '<p>ReliabilityOS email provider is configured.</p>',
    });
    process.stdout.write(
      `Email accepted by ${result.provider} (message id: ${result.messageId})\n`,
    );
  } catch (error) {
    const code = error instanceof EmailSendError ? error.providerCode : 'unexpected_error';
    process.stderr.write(`Email send failed (${code})\n`);
    process.exitCode = 1;
  }
}

void main();
