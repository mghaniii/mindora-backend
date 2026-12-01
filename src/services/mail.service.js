import nodemailer from 'nodemailer';
import { httpError } from '../utils/activityValidation.js';

const getResetUrl = (token) => {
  const baseUrl = process.env.APP_PUBLIC_URL || 'http://localhost:5173';
  let url;
  try {
    url = new URL('/reset-password', baseUrl);
  } catch {
    throw httpError(500, 'APP_PUBLIC_URL tidak valid.');
  }
  if (!['http:', 'https:'].includes(url.protocol)) {
    throw httpError(500, 'APP_PUBLIC_URL harus menggunakan HTTP atau HTTPS.');
  }
  url.searchParams.set('token', token);
  return url.toString();
};

export const sendPasswordResetEmail = async ({ email, name, token }) => {
  const resetUrl = getResetUrl(token);
  const host = process.env.SMTP_HOST;
  if (!host) {
    if (process.env.NODE_ENV === 'production') {
      throw httpError(503, 'Layanan email belum dikonfigurasi.');
    }
    console.warn(`[Auth][DEV] Tautan reset ${name}: ${resetUrl}`);
    return 'console';
  }

  const from = process.env.SMTP_FROM;
  if (!from) throw httpError(500, 'SMTP_FROM wajib diisi.');

  const port = Number(process.env.SMTP_PORT) || 587;
  const transport = nodemailer.createTransport({
    host,
    port,
    secure: process.env.SMTP_SECURE === 'true',
    auth: process.env.SMTP_USER
      ? { user: process.env.SMTP_USER, pass: process.env.SMTP_PASSWORD || '' }
      : undefined,
  });

  await transport.sendMail({
    from,
    to: email,
    subject: 'Reset password Mindora',
    text: `Halo ${name},\n\nGunakan tautan berikut untuk membuat password baru (berlaku 30 menit):\n${resetUrl}\n\nJika Anda tidak meminta reset password, abaikan email ini.`,
  });
  return 'email';
};
