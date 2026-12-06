import { OAuth2Client } from 'google-auth-library';

const EMAIL_PATTERN = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;

function httpError(status, message) {
  return Object.assign(new Error(message), { status });
}

function getOAuthConfig() {
  const clientId = process.env.GOOGLE_CLIENT_ID;
  const clientSecret = process.env.GOOGLE_CLIENT_SECRET;
  const redirectUri = process.env.GOOGLE_REDIRECT_URI;

  if (!clientId || !clientSecret || !redirectUri) {
    throw new Error(
      'GOOGLE_CLIENT_ID, GOOGLE_CLIENT_SECRET, and GOOGLE_REDIRECT_URI must be configured on the backend.',
    );
  }

  return { clientId, clientSecret, redirectUri };
}

export async function verifyGoogleAuthorizationCode(code) {
  if (typeof code !== 'string' || !code.trim()) {
    throw httpError(400, 'Authorization code Google wajib diisi.');
  }

  const { clientId, clientSecret, redirectUri } = getOAuthConfig();
  const client = new OAuth2Client(clientId, clientSecret, redirectUri);

  let tokens;
  try {
    ({ tokens } = await client.getToken(code));
  } catch (error) {
    if (error.response?.data?.error === 'redirect_uri_mismatch') {
      throw httpError(
        500,
        'Konfigurasi redirect URI Google tidak cocok dengan origin frontend.',
      );
    }
    if (error.response?.status === 400 || error.response?.status === 401) {
      throw httpError(401, 'Authorization code Google tidak valid atau sudah digunakan.');
    }
    throw httpError(502, 'Tidak dapat menghubungi layanan Google.');
  }

  if (!tokens.id_token) {
    throw httpError(401, 'Google tidak mengembalikan identitas yang valid.');
  }

  let profile;
  try {
    const ticket = await client.verifyIdToken({
      idToken: tokens.id_token,
      audience: clientId,
    });
    profile = ticket.getPayload();
  } catch {
    throw httpError(401, 'Identitas Google tidak valid.');
  }

  const subject = profile?.sub;
  const email = String(profile?.email || '').trim().toLowerCase();
  const profileName = String(profile?.name || '').trim().replace(/\s+/g, ' ');
  const name = profileName || email.split('@')[0];

  if (
    typeof subject !== 'string' ||
    !subject ||
    subject.length > 255 ||
    profile?.email_verified !== true ||
    !EMAIL_PATTERN.test(email)
  ) {
    throw httpError(401, 'Google harus mengembalikan email terverifikasi dan subject yang valid.');
  }
  if (email.length > 160 || !name || name.length > 80) {
    throw httpError(400, 'Profil Google melebihi batas data akun Mindora.');
  }

  return { provider: 'google', subject, email, name };
}
