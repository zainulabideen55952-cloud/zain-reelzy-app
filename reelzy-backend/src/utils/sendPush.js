const { getFirebaseAdmin } = require('./firebase');

async function sendPushNotification({ token, title, body, data = {} }) {
  if (!token) {
    return { success: false, reason: 'no_token' };
  }

  const admin = getFirebaseAdmin();
  if (!admin) {
    return { success: false, reason: 'firebase_admin_not_configured' };
  }

  try {
    const response = await admin.messaging().send({
      token,
      notification: { title, body },
      data: Object.fromEntries(
        Object.entries(data).map(([key, value]) => [key, String(value)])
      ),
      android: { priority: 'high' },
    });

    return { success: true, messageId: response };
  } catch (error) {
    console.error('Push notification failed:', error.code, error.message);

    if (
      error.code === 'messaging/registration-token-not-registered' ||
      error.code === 'messaging/invalid-registration-token'
    ) {
      return { success: false, reason: 'invalid_token', shouldDelete: true };
    }

    return { success: false, reason: error.code || 'send_failed' };
  }
}

module.exports = sendPushNotification;
