import nodemailer from 'nodemailer';

function configurationError() {
  return Object.assign(
    new Error('Layanan email belum dikonfigurasi untuk reset password.'),
    { status: 503 },
  );
}

function getEmailConfig() {
  const host = process.env.SMTP_HOST?.trim();
  const port = Number(process.env.SMTP_PORT);
  const from = process.env.SMTP_FROM?.trim();
  const frontendBaseUrl = (process.env.FRONTEND_BASE_URL || process.env.APP_PUBLIC_URL)?.trim();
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
    !from ||
    !frontendBaseUrl ||
    Boolean(user) !== Boolean(pass) ||
    (!hasSmtpAuth && !(process.env.NODE_ENV === 'development' && isLocalSmtp)) ||
    (secureValue && secureValue !== 'true' && secureValue !== 'false')
  ) {
    throw configurationError();
  }

  let frontendUrl;
  try {
    frontendUrl = new URL(frontendBaseUrl);
  } catch {
    throw configurationError();
  }

  const isLocalHttp =
    frontendUrl.protocol === 'http:' &&
    ['localhost', '127.0.0.1', '[::1]'].includes(frontendUrl.hostname);
  if (frontendUrl.protocol !== 'https:' && !isLocalHttp) {
    throw configurationError();
  }

  return {
    host,
    port,
    from,
    frontendBaseUrl: frontendUrl.origin,
    user,
    pass,
    secure: secureValue ? secureValue === 'true' : port === 465,
  };
}

export function createPasswordResetMailer() {
  const config = getEmailConfig();
  const transport = nodemailer.createTransport({
    host: config.host,
    port: config.port,
    secure: config.secure,
    ...(config.user ? { auth: { user: config.user, pass: config.pass } } : {}),
  });

  return async ({ email, token }) => {
    const resetUrl = new URL('/reset-password', config.frontendBaseUrl);
    resetUrl.hash = new URLSearchParams({ token }).toString();

    try {
      await transport.sendMail({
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
