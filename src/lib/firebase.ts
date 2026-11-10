import { initializeApp, getApps, getApp, FirebaseApp } from 'firebase/app';
import { getAuth, GoogleAuthProvider, Auth } from 'firebase/auth';
import { getFirestore, Firestore } from 'firebase/firestore';
import { getStorage, FirebaseStorage } from 'firebase/storage';
import rawConfig from '../../firebase-applet-config.json';

export const firebaseConfig = {
  apiKey: import.meta.env.VITE_FIREBASE_API_KEY || rawConfig.apiKey,
  authDomain: import.meta.env.VITE_FIREBASE_AUTH_DOMAIN || rawConfig.authDomain,
  projectId: import.meta.env.VITE_FIREBASE_PROJECT_ID || rawConfig.projectId,
  storageBucket: import.meta.env.VITE_FIREBASE_STORAGE_BUCKET || rawConfig.storageBucket,
  messagingSenderId: import.meta.env.VITE_FIREBASE_MESSAGING_SENDER_ID || rawConfig.messagingSenderId,
  appId: import.meta.env.VITE_FIREBASE_APP_ID || rawConfig.appId,
  firestoreDatabaseId: import.meta.env.VITE_FIREBASE_DATABASE_ID || rawConfig.firestoreDatabaseId || '(default)'
};

export const app: FirebaseApp = !getApps().length
  ? initializeApp(firebaseConfig)
  : getApp();

export const auth: Auth = getAuth(app);
export const googleProvider = new GoogleAuthProvider();
googleProvider.setCustomParameters({ prompt: 'select_account' });

export const db: Firestore = getFirestore(
  app,
  firebaseConfig.firestoreDatabaseId && firebaseConfig.firestoreDatabaseId !== '(default)'
    ? firebaseConfig.firestoreDatabaseId
    : undefined
);

export const storage: FirebaseStorage = getStorage(app);

// Secondary Auth instance to provision personnel accounts without logging out admin
let secondaryApp: FirebaseApp | null = null;
export function getSecondaryAuth(): Auth {
  if (!secondaryApp) {
    const existing = getApps().find((a) => a.name === 'SecondaryAuth');
    secondaryApp = existing || initializeApp(firebaseConfig, 'SecondaryAuth');
  }
  return getAuth(secondaryApp);
}

export const BOOTSTRAP_ADMIN_EMAILS = [
  'tai277922@gmail.com',
  ...(import.meta.env.VITE_BOOTSTRAP_ADMIN_EMAILS
    ? (import.meta.env.VITE_BOOTSTRAP_ADMIN_EMAILS as string).split(',').map((e: string) => e.trim().toLowerCase())
    : [])
];
