import nodemailer from 'nodemailer';

function configurationError() {
  return Object.assign(
    new Error('Layanan email belum dikonfigurasi untuk reset password.'),
    { status: 503 },
  );
}

function isDryRunMode() {
  return (
    process.env.SMTP_DRY_RUN?.trim().toLowerCase() === 'true' ||
    process.env.NODE_ENV === 'test'
  );
}

function parseFrontendBaseUrl(rawUrl) {
  let frontendUrl;
  try {
    frontendUrl = new URL(rawUrl);
  } catch {
    throw configurationError();
  }

  const isLocalHttp =
    frontendUrl.protocol === 'http:' &&
    ['localhost', '127.0.0.1', '[::1]'].includes(frontendUrl.hostname);
  if (frontendUrl.protocol !== 'https:' && !isLocalHttp) {
    throw configurationError();
  }

  return frontendUrl.origin;
}

function getEmailConfig() {
  const dryRun = isDryRunMode();
  const rawFrontendBaseUrl = (process.env.FRONTEND_BASE_URL || process.env.APP_PUBLIC_URL)?.trim();
  const frontendBaseUrl = rawFrontendBaseUrl || (dryRun ? 'http://localhost:5175' : '');
  const rawFrom = process.env.SMTP_FROM?.trim();
  const from = rawFrom || (dryRun ? 'Mindora <noreply@mindora.local>' : '');

  if (!frontendBaseUrl || !from) {
    throw configurationError();
  }

  const normalizedFrontendBaseUrl = parseFrontendBaseUrl(frontendBaseUrl);

  if (dryRun) {
    return {
      dryRun: true,
      from,
      frontendBaseUrl: normalizedFrontendBaseUrl,
    };
  }

  const host = process.env.SMTP_HOST?.trim();
  const port = Number(process.env.SMTP_PORT);
  const user = process.env.SMTP_USER?.trim();
  const pass = process.env.SMTP_PASS ?? process.env.SMTP_PASSWORD;
  const secureValue = process.env.SMTP_SECURE?.trim().toLowerCase();
  const isLocalSmtp = ['localhost', '127.0.0.1', '::1'].includes(host);
  const hasSmtpAuth = Boolean(user && pass);

  if (
    !host ||
    !Number.isInteger(port) ||
    port < 1 ||
    port > 65535 ||
    Boolean(user) !== Boolean(pass) ||
    (!hasSmtpAuth && !(process.env.NODE_ENV === 'development' && isLocalSmtp)) ||
    (secureValue && secureValue !== 'true' && secureValue !== 'false')
  ) {
    throw configurationError();
  }

  return {
    dryRun: false,
    host,
    port,
    from,
    frontendBaseUrl: normalizedFrontendBaseUrl,
    user,
    pass,
    secure: secureValue ? secureValue === 'true' : port === 465,
  };
}

export function createPasswordResetMailer() {
  const config = getEmailConfig();
  const transport = config.dryRun
    ? nodemailer.createTransport({ jsonTransport: true })
    : nodemailer.createTransport({
        host: config.host,
        port: config.port,
        secure: config.secure,
        ...(config.user ? { auth: { user: config.user, pass: config.pass } } : {}),
      });

  return async ({ email, token }) => {
    const resetUrl = new URL('/reset-password', config.frontendBaseUrl);
    resetUrl.hash = new URLSearchParams({ token }).toString();

    try {
      return await transport.sendMail({
        from: config.from,
        to: email,
        subject: 'Reset password Mindora',
        text: [
          'Kami menerima permintaan untuk membuat atau mengubah password Mindora.',
          `Gunakan tautan berikut dalam 30 menit: ${resetUrl.toString()}`,
          'Tautan hanya dapat digunakan satu kali. Abaikan email ini jika Anda tidak meminta reset password.',
        ].join('\n\n'),
        html: `<p>Kami menerima permintaan untuk membuat atau mengubah password Mindora.</p><p><a href="${resetUrl.toString()}">Buat password baru</a></p><p>Tautan berlaku 30 menit dan hanya dapat digunakan satu kali. Abaikan email ini jika Anda tidak meminta reset password.</p>`,
      });
    } finally {
      transport.close();
    }
  };
}
