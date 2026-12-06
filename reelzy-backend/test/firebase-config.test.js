const test = require('node:test');
const assert = require('node:assert/strict');

test('push notifications fail safely when Firebase Admin credentials are absent', async () => {
  const previousCredentials = process.env.FIREBASE_SERVICE_ACCOUNT_JSON;
  delete process.env.FIREBASE_SERVICE_ACCOUNT_JSON;

  try {
    const sendPushNotification = require('../src/utils/sendPush');
    const result = await sendPushNotification({
      token: 'test-token',
      title: 'Test',
      body: 'Test message',
    });

    assert.deepEqual(result, {
      success: false,
      reason: 'firebase_admin_not_configured',
    });
  } finally {
    if (previousCredentials === undefined) {
      delete process.env.FIREBASE_SERVICE_ACCOUNT_JSON;
    } else {
      process.env.FIREBASE_SERVICE_ACCOUNT_JSON = previousCredentials;
    }
  }
});
