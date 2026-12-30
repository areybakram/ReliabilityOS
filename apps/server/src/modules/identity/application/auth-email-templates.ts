import type { OutboxEmailPayload } from '../../../platform/outbox/outbox';

function escapeHtml(value: string): string {
  return value
    .replaceAll('&', '&amp;')
    .replaceAll('<', '&lt;')
    .replaceAll('>', '&gt;')
    .replaceAll('"', '&quot;')
    .replaceAll("'", '&#39;');
}

export function buildAuthLink(baseUrl: string, token: string): string {
  const url = new URL(baseUrl);
  url.searchParams.set('token', token);
  return url.toString();
}

export function buildInvitationEmail(input: {
  to: string;
  organizationName: string;
  inviterName: string;
  role: string;
  link: string;
  expiresAt: Date;
}): OutboxEmailPayload {
  const expires = input.expiresAt.toUTCString();
  const subject = `You have been invited to ${input.organizationName} on ReliabilityOS`;
  const text = [
    `${input.inviterName} invited you to join ${input.organizationName} as ${input.role}.`,
    '',
    `Accept the invitation: ${input.link}`,
    `This link expires on ${expires}.`,
  ].join('\n');
  const html = [
    `<p>${escapeHtml(input.inviterName)} invited you to join ` +
      `<strong>${escapeHtml(input.organizationName)}</strong> as ${escapeHtml(input.role)}.</p>`,
    `<p><a href="${escapeHtml(input.link)}">Accept the invitation</a></p>`,
    `<p>This link expires on ${escapeHtml(expires)}.</p>`,
  ].join('\n');
  return { to: input.to, subject, html, text };
}

export function buildPasswordResetEmail(input: {
  to: string;
  link: string;
  expiresAt: Date;
}): OutboxEmailPayload {
  const expires = input.expiresAt.toUTCString();
  const subject = 'Reset your ReliabilityOS password';
  const text = [
    'A password reset was requested for your ReliabilityOS account.',
    '',
    `Reset your password: ${input.link}`,
    `This link works once and expires on ${expires}.`,
    'If you did not request this, you can ignore this message.',
  ].join('\n');
  const html = [
    '<p>A password reset was requested for your ReliabilityOS account.</p>',
    `<p><a href="${escapeHtml(input.link)}">Reset your password</a></p>`,
    `<p>This link works once and expires on ${escapeHtml(expires)}.</p>`,
    '<p>If you did not request this, you can ignore this message.</p>',
  ].join('\n');
  return { to: input.to, subject, html, text };
}
