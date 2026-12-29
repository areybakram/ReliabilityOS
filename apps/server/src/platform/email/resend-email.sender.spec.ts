import type { Resend } from 'resend';
import { describe, expect, it, vi } from 'vitest';

import { loadConfig } from '../config/config';
import { AppLoggerService } from '../logging/app-logger.service';
import { EmailSendError } from './email';
import { ResendEmailSender } from './resend-email.sender';

function configWithEmail() {
  return loadConfig({
    NODE_ENV: 'test',
    LOG_LEVEL: 'silent',
    RESEND_API_KEY: 're_test_placeholder',
    EMAIL_FROM: 'ReliabilityOS <notifications@example.test>',
  });
}

function senderWith(send: ReturnType<typeof vi.fn>, config = configWithEmail()) {
  const client = { emails: { send } } as unknown as Resend;
  return new ResendEmailSender(config, client, new AppLoggerService(config));
}

describe('ResendEmailSender', () => {
  it('sends an HTML email and uses the idempotency key', async () => {
    const send = vi.fn().mockResolvedValue({
      data: { id: 'email_123' },
      error: null,
      headers: null,
    });
    const sender = senderWith(send);

    const result = await sender.send({
      to: 'person@example.test',
      subject: 'Hello',
      html: '<p>Hello</p>',
      text: 'Hello',
      idempotencyKey: 'outbox-message-1',
    });

    expect(result).toEqual({ provider: 'resend', messageId: 'email_123' });
    expect(send).toHaveBeenCalledWith(
      {
        from: 'ReliabilityOS <notifications@example.test>',
        to: 'person@example.test',
        subject: 'Hello',
        html: '<p>Hello</p>',
        text: 'Hello',
      },
      { idempotencyKey: 'outbox-message-1' },
    );
  });

  it('maps Resend validation errors to non-retryable email errors', async () => {
    const send = vi.fn().mockResolvedValue({
      data: null,
      error: { name: 'validation_error', message: 'bad from', statusCode: 422 },
      headers: null,
    });
    const sender = senderWith(send);

    await expect(
      sender.send({ to: 'person@example.test', subject: 'Hello', html: '<p>Hello</p>' }),
    ).rejects.toMatchObject({
      name: 'EmailSendError',
      providerCode: 'validation_error',
      retryable: false,
    });
  });

  it('marks rate limits and provider failures as retryable', async () => {
    const limited = senderWith(
      vi.fn().mockResolvedValue({
        data: null,
        error: { name: 'rate_limit_exceeded', message: 'slow down', statusCode: 429 },
        headers: null,
      }),
    );
    await expect(
      limited.send({ to: 'person@example.test', subject: 'Hello', html: '<p>Hello</p>' }),
    ).rejects.toMatchObject({ retryable: true, providerCode: 'rate_limit_exceeded' });

    const network = senderWith(vi.fn().mockRejectedValue(new Error('socket closed')));
    await expect(
      network.send({ to: 'person@example.test', subject: 'Hello', html: '<p>Hello</p>' }),
    ).rejects.toMatchObject({ retryable: true, providerCode: 'provider_request_failed' });
  });

  it('refuses to send when the provider key is missing', async () => {
    const config = loadConfig({ NODE_ENV: 'test', LOG_LEVEL: 'silent' });
    const sender = new ResendEmailSender(config, null, new AppLoggerService(config));

    const error = await sender
      .send({ to: 'person@example.test', subject: 'Hello', html: '<p>Hello</p>' })
      .catch((caught: unknown) => caught);
    expect(error).toBeInstanceOf(EmailSendError);
    expect(error).toMatchObject({ providerCode: 'email_not_configured', retryable: false });
  });
});
