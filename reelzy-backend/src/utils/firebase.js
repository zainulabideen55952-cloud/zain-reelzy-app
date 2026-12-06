const admin = require('firebase-admin');

let firebaseAdmin = null;

function getFirebaseAdmin() {
  if (firebaseAdmin) return firebaseAdmin;

  const serviceAccountJson = process.env.FIREBASE_SERVICE_ACCOUNT_JSON;
  if (!serviceAccountJson) {
    console.warn('Firebase Admin is not configured; push notifications are disabled.');
    return null;
  }

  try {
    const serviceAccount = JSON.parse(serviceAccountJson);
    if (!serviceAccount.project_id || !serviceAccount.client_email || !serviceAccount.private_key) {
      throw new Error('FIREBASE_SERVICE_ACCOUNT_JSON is missing required service-account fields.');
    }

    firebaseAdmin = admin.apps.length
      ? admin.app()
      : admin.initializeApp({ credential: admin.credential.cert(serviceAccount) });

    return firebaseAdmin;
  } catch (error) {
    console.error('Firebase Admin configuration error:', error.message);
    return null;
  }
}

module.exports = { getFirebaseAdmin };
