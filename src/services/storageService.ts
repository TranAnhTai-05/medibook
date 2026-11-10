import { ref, uploadBytes, getDownloadURL, uploadString } from 'firebase/storage';
import { storage } from '../lib/firebase';

export interface StorageProvider {
  uploadImage(path: string, fileOrDataUrl: File | Blob | string): Promise<string>;
  deleteImage?(path: string): Promise<boolean>;
}

export class FirebaseStorageProvider implements StorageProvider {
  async uploadImage(path: string, fileOrDataUrl: File | Blob | string): Promise<string> {
    try {
      const storageRef = ref(storage, path);
      if (typeof fileOrDataUrl === 'string') {
        if (fileOrDataUrl.startsWith('data:')) {
          const snapshot = await uploadString(storageRef, fileOrDataUrl, 'data_url');
          return await getDownloadURL(snapshot.ref);
        } else if (fileOrDataUrl.startsWith('http')) {
          // Already an external URL (e.g. Unsplash)
          return fileOrDataUrl;
        }
      }
      const snapshot = await uploadBytes(storageRef, fileOrDataUrl as Blob | File);
      return await getDownloadURL(snapshot.ref);
    } catch (error) {
      console.warn('Firebase Storage upload warning, falling back to local/inline data URL:', error);
      // In case Firebase Storage rules or bucket permissions fail, preserve dataUrl so user is not blocked
      if (typeof fileOrDataUrl === 'string') return fileOrDataUrl;
      return URL.createObjectURL(fileOrDataUrl as Blob);
    }
  }
}

export const defaultStorageProvider: StorageProvider = new FirebaseStorageProvider();
