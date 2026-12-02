import React, { createContext, useContext, useState, useEffect } from 'react';
import {
  signInWithEmailAndPassword,
  createUserWithEmailAndPassword,
  signInWithPopup,
  signOut,
  onAuthStateChanged,
  updatePassword,
  sendPasswordResetEmail,
  User as FirebaseUser
} from 'firebase/auth';
import { doc, getDoc, setDoc, onSnapshot, updateDoc, collection, addDoc } from 'firebase/firestore';
import { auth, db } from '../lib/firebase';
import { GoogleAuthProvider } from 'firebase/auth';
import { User, UserRole } from '../types';
import { getItem, setItem } from '../services/storage';
import { INITIAL_USERS } from '../data/users';

export const BOOTSTRAP_ADMIN_EMAILS = [
  'tai277922@gmail.com',
  ...(import.meta.env.VITE_BOOTSTRAP_ADMIN_EMAILS
    ? (import.meta.env.VITE_BOOTSTRAP_ADMIN_EMAILS as string).split(',').map((e: string) => e.trim().toLowerCase())
    : [])
];

interface AuthContextType {
  user: User | null;
  firebaseUser: FirebaseUser | null;
  role: UserRole;
  isAuthenticated: boolean;
  isLoading: boolean;
  lockedError: string | null;
  mustChangePassword: boolean;
  login: (email: string, pass: string) => Promise<{ success: boolean; message?: string; warning?: string; user?: User }>;
  loginWithGoogle: () => Promise<{ success: boolean; message?: string }>;
  registerPatient: (data: { email: string; pass: string; name: string; phone: string }) => Promise<{ success: boolean; message?: string; warning?: string; user?: User }>;
  register: (email: string, pass: string, name: string) => Promise<{ success: boolean; message?: string; user?: User }>;
  logout: () => Promise<void>;
  updateUserProfile: (updates: Partial<User>) => Promise<void>;
  changePassword: (newPass: string) => Promise<{ success: boolean; message?: string }>;
  sendResetPassword: (email: string) => Promise<{ success: boolean; message?: string }>;
  resetPassword: (email: string) => Promise<{ success: boolean; message?: string }>;
  quickLogin: (role: any) => void;
}

const AuthContext = createContext<AuthContextType | undefined>(undefined);

const googleProvider = new GoogleAuthProvider();
googleProvider.setCustomParameters({ prompt: 'select_account' });

async function syncPatientProfileToSql(
  firebaseUser: FirebaseUser,
  profile: User
): Promise<{ warning: string | null; locked?: boolean }> {
  try {
    const idToken = await firebaseUser.getIdToken();
    const response = await fetch('/api/sql/users', {
      method: 'POST',
      headers: {
        'Content-Type': 'application/json',
        Authorization: `Bearer ${idToken}`
      },
      body: JSON.stringify({
        uid: firebaseUser.uid,
        email: profile.email,
        name: profile.name,
        phone: profile.phone
      })
    });
    const result = await response.json().catch(() => ({})) as {
      message?: string;
      data?: { status?: string };
    };
    if (!response.ok) {
      return { warning: result.message || 'Không thể đồng bộ hồ sơ vào cơ sở dữ liệu.' };
    }
    if (String(result?.data?.status || '').toLowerCase() === 'locked') {
      return { warning: null, locked: true };
    }
    return { warning: null };
  } catch (error) {
    console.error('DB patient profile sync failed:', error);
    return { warning: 'Không thể kết nối để lưu hồ sơ vào cơ sở dữ liệu. Hệ thống sẽ thử đồng bộ lại khi đăng nhập.' };
  }
}

export const AuthProvider: React.FC<{ children: React.ReactNode }> = ({ children }) => {
  const [firebaseUser, setFirebaseUser] = useState<FirebaseUser | null>(null);
  const [user, setUser] = useState<User | null>(null);
  const [isLoading, setIsLoading] = useState<boolean>(true);
  const [lockedError, setLockedError] = useState<string | null>(null);
  const [mustChangePassword, setMustChangePassword] = useState<boolean>(false);

  useEffect(() => {
    let unsubscribeDoc: (() => void) | null = null;

    const unsubscribeAuth = onAuthStateChanged(auth, async (fbUser) => {
      setFirebaseUser(fbUser);
      setLockedError(null);

      if (!fbUser) {
        const storedDemo = localStorage.getItem('medibook_demo_user');
        if (storedDemo) {
          try {
            const parsed = JSON.parse(storedDemo);
            setUser(parsed);
            setIsLoading(false);
            if (unsubscribeDoc) unsubscribeDoc();
            return;
          } catch {
            localStorage.removeItem('medibook_demo_user');
          }
        }
        setUser(null);
        setIsLoading(false);
        if (unsubscribeDoc) unsubscribeDoc();
        return;
      }

      const email = fbUser.email?.toLowerCase() || '';
      localStorage.removeItem('medibook_demo_user');
      const isBootstrapAdmin = BOOTSTRAP_ADMIN_EMAILS.some((adminEmail) => adminEmail.toLowerCase() === email);

      const userDocRef = doc(db, 'users', fbUser.uid);

      try {
        const snap = await getDoc(userDocRef);

        if (!snap.exists()) {
          const initialRole: UserRole = isBootstrapAdmin ? 'SUPER_ADMIN' : 'PATIENT';
          const newUser: User = {
            id: fbUser.uid,
            email: fbUser.email || '',
            name: fbUser.displayName || email.split('@')[0] || 'Người dùng',
            phone: fbUser.phoneNumber || '',
            role: initialRole,
            avatar: fbUser.photoURL || '',
            createdAt: new Date().toISOString()
          };

          await setDoc(userDocRef, {
            ...newUser,
            status: 'active',
            mustChangePassword: false
          });

          // Send welcome notification for new patient
          if (initialRole === 'PATIENT') {
            try {
              await addDoc(collection(db, 'notifications'), {
                toUid: fbUser.uid,
                type: 'WELCOME',
                title: 'Chào mừng bạn đến với MediBook!',
                body: 'Nền tảng đặt lịch khám và tư vấn y tế trực tuyến. Hãy hoàn tất hồ sơ để trải nghiệm dịch vụ tiện lợi nhất.',
                link: '/tai-khoan/ho-so',
                read: false,
                createdAt: new Date().toISOString()
              });
            } catch (err) {
              console.warn('Could not add welcome notification:', err);
            }
          }

          setUser(newUser);
          if (initialRole === 'PATIENT') {
            syncPatientProfileToSql(fbUser, newUser).then((syncRes) => {
              if (syncRes.locked) {
                setLockedError('Tài khoản của bạn đã bị khóa bởi quản trị viên.');
                signOut(auth);
                setUser(null);
              }
            });
          }
        } else {
          const data = snap.data();

          if (isBootstrapAdmin && data.role !== 'SUPER_ADMIN') {
            await updateDoc(userDocRef, { role: 'SUPER_ADMIN', status: 'active' });
            data.role = 'SUPER_ADMIN';
            data.status = 'active';
          }

          if (data.status === 'locked') {
            setLockedError('Tài khoản của bạn đã bị khóa. Vui lòng liên hệ quản trị viên hoặc hotline MediBook.');
            await signOut(auth);
            setUser(null);
            setIsLoading(false);
            return;
          }

          setMustChangePassword(!!data.mustChangePassword);

          const resolvedUser: User = {
            id: fbUser.uid,
            email: data.email || fbUser.email || '',
            name: data.name || data.displayName || fbUser.displayName || 'Người dùng',
            phone: data.phone || '',
            role: (data.role?.toUpperCase() || 'PATIENT') as UserRole,
            avatar: data.avatar || data.avatarUrl || fbUser.photoURL || '',
            facilityId: data.facilityId,
            doctorId: data.doctorId,
            createdAt: data.createdAt || new Date().toISOString()
          };
          setUser(resolvedUser);
          if (resolvedUser.role === 'PATIENT') {
            syncPatientProfileToSql(fbUser, resolvedUser).then((syncRes) => {
              if (syncRes.locked) {
                setLockedError('Tài khoản của bạn đã bị khóa bởi quản trị viên.');
                signOut(auth);
                setUser(null);
              }
            });
          }
        }

        // Live updates listener
        if (unsubscribeDoc) unsubscribeDoc();
        unsubscribeDoc = onSnapshot(userDocRef, (docSnap) => {
          if (docSnap.exists()) {
            const liveData = docSnap.data();
            if (liveData.status === 'locked') {
              setLockedError('Tài khoản của bạn đã bị khóa bởi quản trị viên.');
              signOut(auth);
              setUser(null);
              return;
            }
            setMustChangePassword(!!liveData.mustChangePassword);
            setUser({
              id: fbUser.uid,
              email: liveData.email || fbUser.email || '',
              name: liveData.name || liveData.displayName || fbUser.displayName || 'Người dùng',
              phone: liveData.phone || '',
              role: (liveData.role?.toUpperCase() || 'PATIENT') as UserRole,
              avatar: liveData.avatar || liveData.avatarUrl || fbUser.photoURL || '',
              facilityId: liveData.facilityId,
              doctorId: liveData.doctorId,
              createdAt: liveData.createdAt || new Date().toISOString()
            });
          }
        });
      } catch (err) {
        console.error('Error fetching user profile from Firestore:', err);
        const fallbackUser: User = {
          id: fbUser.uid,
          email: fbUser.email || '',
          name: fbUser.displayName || fbUser.email?.split('@')[0] || 'Người dùng',
          phone: '',
          role: 'PATIENT',
          avatar: fbUser.photoURL || '',
          createdAt: new Date().toISOString()
        };
        setUser(fallbackUser);
        syncPatientProfileToSql(fbUser, fallbackUser).then((syncRes) => {
          if (syncRes.locked) {
            setLockedError('Tài khoản của bạn đã bị khóa bởi quản trị viên.');
            signOut(auth);
            setUser(null);
          }
        });
      } finally {
        setIsLoading(false);
      }
    });

    return () => {
      unsubscribeAuth();
      if (unsubscribeDoc) unsubscribeDoc();
    };
  }, []);

  const quickLogin = (role: UserRole): User => {
    let mockUser: User;
    if (role === 'SUPER_ADMIN') {
      mockUser = {
        id: 'user-admin-demo',
        email: 'admin@demo.vn',
        name: 'Quản Trị Viên Hệ Thống (Super Admin)',
        phone: '0909999999',
        role: 'SUPER_ADMIN',
        avatar: 'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=150&auto=format&fit=crop&q=80',
        createdAt: new Date().toISOString()
      };
    } else if (role === 'DOCTOR') {
      mockUser = {
        id: 'user-doctor-demo',
        email: 'bacsi@demo.vn',
        name: 'PGS. TS. BS Nguyễn Văn An',
        phone: '0987654321',
        role: 'DOCTOR',
        avatar: 'https://images.unsplash.com/photo-1622253692010-333f2da6031d?w=150&auto=format&fit=crop&q=80',
        doctorId: 'bs-nguyen-van-an',
        facilityId: 'bv-medicare-saigon',
        createdAt: new Date().toISOString()
      };
    } else if (role === 'FACILITY_ADMIN') {
      mockUser = {
        id: 'user-facility-demo',
        email: 'coso@demo.vn',
        name: 'Ban Quản Trị MediCare Sài Gòn',
        phone: '0901234567',
        role: 'FACILITY_ADMIN',
        facilityId: 'bv-medicare-saigon',
        avatar: 'https://images.unsplash.com/photo-1519494026892-80bbd2d6fd0d?w=150&auto=format&fit=crop&q=80',
        createdAt: new Date().toISOString()
      };
    } else if (role === 'EDITOR') {
      mockUser = {
        id: 'user-editor-demo',
        email: 'bientap@demo.vn',
        name: 'Trần Bích Thủy (Biên tập viên)',
        phone: '0933445566',
        role: 'EDITOR',
        avatar: 'https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?w=150&auto=format&fit=crop&q=80',
        createdAt: new Date().toISOString()
      };
    } else {
      mockUser = {
        id: 'user-patient-demo',
        email: 'benhnhan@demo.vn',
        name: 'Nguyễn Thanh Tùng',
        phone: '0912345678',
        role: 'PATIENT',
        avatar: 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=150&auto=format&fit=crop&q=80',
        createdAt: new Date().toISOString()
      };
    }
    setUser(mockUser);
    localStorage.setItem('medibook_demo_user', JSON.stringify(mockUser));
    return mockUser;
  };

  const login = async (email: string, pass: string): Promise<{ success: boolean; message?: string; warning?: string; user?: User }> => {
    const cleanEmail = email.trim().toLowerCase();
    const cleanPassword = pass;
    const demoRoles: Record<string, UserRole> = {
      'admin@demo.vn': 'SUPER_ADMIN',
      'bacsi@demo.vn': 'DOCTOR',
      'coso@demo.vn': 'FACILITY_ADMIN',
      'bientap@demo.vn': 'EDITOR',
      'benhnhan@demo.vn': 'PATIENT'
    };
    if (demoRoles[cleanEmail]) {
      if (auth.currentUser) {
        try {
          await signOut(auth);
        } catch {
          // ignore firebase signout error
        }
      }
      const demoUser = quickLogin(demoRoles[cleanEmail]);
      return { success: true, user: demoUser };
    }

    // 1. Authenticate against MS SQL Server (/api/sql/auth/login) first (Doctors, Staff, SQL Users)
    try {
      const sqlResp = await fetch('/api/sql/auth/login', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ email: cleanEmail, password: cleanPassword })
      });
      const sqlPayload = await sqlResp.json().catch(() => ({})) as {
        success?: boolean;
        data?: User;
        error?: string;
        message?: string;
      };

      if (sqlResp.ok && sqlPayload?.success && sqlPayload.data) {
        const sqlUser: User = {
          ...sqlPayload.data,
          role: (sqlPayload.data.role?.toUpperCase() || 'PATIENT') as UserRole
        };
        localStorage.setItem('medibook_demo_user', JSON.stringify(sqlUser));
        if (auth.currentUser) {
          try {
            await signOut(auth);
          } catch {
            // ignore firebase signout error
          }
        }
        setLockedError(null);
        setUser(sqlUser);
        setIsLoading(false);
        return { success: true, user: sqlUser };
      }

      if (sqlResp.status === 403 && sqlPayload?.error === 'ACCOUNT_LOCKED') {
        const msg = sqlPayload.message || 'Tài khoản của bạn đã bị khóa. Vui lòng liên hệ quản trị viên.';
        setLockedError(msg);
        return { success: false, message: msg };
      }
    } catch (sqlErr) {
      console.warn('SQL login check unavailable, falling back to local/Firebase auth:', sqlErr);
    }

    // 2. Check local demo/offline user catalog
    const localUsers = getItem<User[]>('USERS', INITIAL_USERS);
    const localUser = localUsers.find((candidate) =>
      candidate.email.toLowerCase() === cleanEmail &&
      (
        candidate.password === cleanPassword ||
        candidate.tempPassword === cleanPassword ||
        (candidate.password && candidate.password.trim() === cleanPassword.trim()) ||
        (candidate.tempPassword && candidate.tempPassword.trim() === cleanPassword.trim())
      )
    );

    if (localUser) {
      if (localUser.status === 'locked') {
        setLockedError('Tài khoản của bạn đã bị khóa. Vui lòng liên hệ quản trị viên.');
        return { success: false, message: 'Tài khoản của bạn đã bị khóa.' };
      }

      localStorage.setItem('medibook_demo_user', JSON.stringify(localUser));
      if (auth.currentUser) {
        try {
          await signOut(auth);
        } catch {
          // ignore
        }
      }
      setLockedError(null);
      setUser(localUser);
      setIsLoading(false);
      return { success: true, user: localUser };
    }

    // 3. Fallback to Firebase Auth (e.g. patient accounts registered via Firebase)
    try {
      setLockedError(null);
      setIsLoading(true);
      const cred = await signInWithEmailAndPassword(auth, cleanEmail, cleanPassword);
      localStorage.removeItem('medibook_demo_user');
      setFirebaseUser(cred.user);

      // Immediately fetch user doc so user state is available before login() resolves
      const userDocRef = doc(db, 'users', cred.user.uid);
      let targetUser: User;

      try {
        const snap = await getDoc(userDocRef);

        if (snap.exists()) {
          const data = snap.data();
          if (data.status === 'locked') {
            setLockedError('Tài khoản của bạn đã bị khóa. Vui lòng liên hệ quản trị viên hoặc hotline MediBook.');
            await signOut(auth);
            setUser(null);
            setIsLoading(false);
            return { success: false, message: 'Tài khoản của bạn đã bị khóa.' };
          }

          targetUser = {
            id: cred.user.uid,
            email: data.email || cred.user.email || '',
            name: data.name || data.displayName || cred.user.displayName || 'Người dùng',
            phone: data.phone || '',
            role: (data.role?.toUpperCase() || 'PATIENT') as UserRole,
            avatar: data.avatar || data.avatarUrl || cred.user.photoURL || '',
            facilityId: data.facilityId,
            doctorId: data.doctorId,
            createdAt: data.createdAt || new Date().toISOString()
          };
        } else {
          const isBootstrapAdmin = BOOTSTRAP_ADMIN_EMAILS.some((adminEmail) => adminEmail.toLowerCase() === cleanEmail);
          const initialRole: UserRole = isBootstrapAdmin ? 'SUPER_ADMIN' : 'PATIENT';
          targetUser = {
            id: cred.user.uid,
            email: cred.user.email || cleanEmail,
            name: cred.user.displayName || cleanEmail.split('@')[0] || 'Người dùng',
            phone: cred.user.phoneNumber || '',
            role: initialRole,
            avatar: cred.user.photoURL || '',
            createdAt: new Date().toISOString()
          };
          await setDoc(userDocRef, {
            ...targetUser,
            status: 'active',
            mustChangePassword: false
          });
        }
      } catch (profileError: any) {
        console.warn('Could not fetch user profile after login:', profileError);
        targetUser = {
          id: cred.user.uid,
          email: cred.user.email || cleanEmail,
          name: cred.user.displayName || cleanEmail.split('@')[0] || 'Người dùng',
          phone: cred.user.phoneNumber || '',
          role: 'PATIENT',
          avatar: cred.user.photoURL || '',
          createdAt: new Date().toISOString()
        };
      }

      const syncRes = targetUser.role === 'PATIENT'
        ? await syncPatientProfileToSql(cred.user, targetUser)
        : { warning: null, locked: false };
      if (syncRes.locked) {
        const lockedMsg = 'Tài khoản của bạn đã bị khóa. Vui lòng liên hệ quản trị viên hoặc hotline MediBook.';
        setLockedError(lockedMsg);
        await signOut(auth);
        setUser(null);
        setIsLoading(false);
        return { success: false, message: lockedMsg };
      }
      setUser(targetUser);
      setIsLoading(false);
      return { success: true, user: targetUser, warning: syncRes.warning || undefined };
    } catch (error: any) {
      setIsLoading(false);
      console.error('Firebase login error:', error);
      const localUsers = getItem<User[]>('USERS', INITIAL_USERS);
      const localUser = localUsers.find((candidate) =>
        candidate.email.toLowerCase() === cleanEmail &&
        (candidate.password === cleanPassword || candidate.tempPassword === cleanPassword)
      );
      if (localUser) {
        if (localUser.status === 'locked') {
          setLockedError('Tài khoản của bạn đã bị khóa. Vui lòng liên hệ quản trị viên.');
          return { success: false, message: 'Tài khoản của bạn đã bị khóa.' };
        }
        setUser(localUser);
        localStorage.setItem('medibook_demo_user', JSON.stringify(localUser));
        return { success: true, user: localUser };
      }
      let message = 'Đăng nhập không thành công. Vui lòng kiểm tra lại email hoặc mật khẩu.';
      if (error.code === 'auth/invalid-email') {
        message = 'Địa chỉ email không hợp lệ.';
      } else if (
        error.code === 'auth/user-not-found' ||
        error.code === 'auth/wrong-password' ||
        error.code === 'auth/invalid-credential'
      ) {
        message = 'Email hoặc mật khẩu không chính xác.';
      } else if (error.code === 'auth/too-many-requests') {
        message = 'Tài khoản tạm thời bị giới hạn do đăng nhập sai nhiều lần. Vui lòng thử lại sau ít phút.';
      } else if (error.code === 'auth/network-request-failed') {
        message = 'Không thể kết nối Firebase. Vui lòng kiểm tra mạng và thử lại.';
      } else if (error.code === 'auth/operation-not-allowed') {
        message = 'Phương thức đăng nhập Email/Mật khẩu chưa được bật trên Firebase.';
      }
      return { success: false, message };
    }
  };

  const loginWithGoogle = async () => {
    try {
      setLockedError(null);
      await signInWithPopup(auth, googleProvider);
      return { success: true };
    } catch (error: any) {
      console.error('Google login error:', error);
      return {
        success: false,
        message: error.message || 'Không thể đăng nhập bằng Google. Vui lòng thử lại.'
      };
    }
  };

  const registerPatient = async (data: { email: string; pass: string; name: string; phone: string }): Promise<{ success: boolean; message?: string; warning?: string; user?: User }> => {
    try {
      setLockedError(null);
      setIsLoading(true);
      const cleanEmail = data.email.trim().toLowerCase();
      const cleanPassword = data.pass;
      const res = await createUserWithEmailAndPassword(auth, cleanEmail, cleanPassword);
      const uid = res.user.uid;
      localStorage.removeItem('medibook_demo_user');
      setFirebaseUser(res.user);

      const newUser: User = {
        id: uid,
        email: cleanEmail,
        name: data.name.trim(),
        phone: data.phone.trim(),
        role: 'PATIENT',
        avatar: '',
        createdAt: new Date().toISOString()
      };

      await setDoc(doc(db, 'users', uid), {
        ...newUser,
        status: 'active',
        mustChangePassword: false
      });

      // Do NOT pre-create fake placeholder patient profiles; PatientOnboardingModal prompts user to fill or skip.

      // Send initial welcome notification safely
      try {
        await addDoc(collection(db, 'notifications'), {
          toUid: uid,
          type: 'WELCOME',
          title: 'Chào mừng bạn đến với MediBook!',
          body: 'Tài khoản của bạn đã được khởi tạo thành công. Hãy bắt đầu bằng việc đặt lịch khám hoặc tìm bác sĩ phù hợp.',
          link: '/tai-khoan/ho-so',
          read: false,
          createdAt: new Date().toISOString()
        });
      } catch (notifErr) {
        console.warn('Welcome notification warning:', notifErr);
      }

      setUser(newUser);
      const syncRes = await syncPatientProfileToSql(res.user, newUser);
      const localUsers = getItem<User[]>('USERS', INITIAL_USERS);
      setItem('USERS', [
        {
          ...newUser,
          status: 'active'
        },
        ...localUsers.filter((candidate) =>
          candidate.email.toLowerCase() !== newUser.email.toLowerCase()
        )
      ]);
      setIsLoading(false);
      return { success: true, user: newUser, warning: syncRes.warning || undefined };
    } catch (error: any) {
      setIsLoading(false);
      console.error('Register patient error:', error);
      let message = 'Đăng ký không thành công. Vui lòng thử lại.';
      if (error.code === 'auth/email-already-in-use') {
        message = 'Email này đã được sử dụng. Vui lòng đăng nhập hoặc dùng email khác.';
      } else if (error.code === 'auth/weak-password') {
        message = 'Mật khẩu quá ngắn (tối thiểu 6 ký tự).';
      } else if (error.code === 'auth/invalid-email') {
        message = 'Địa chỉ email không hợp lệ.';
      } else if (error.code === 'auth/network-request-failed') {
        message = 'Không thể kết nối Firebase. Vui lòng kiểm tra mạng và thử lại.';
      } else if (error.code === 'auth/operation-not-allowed') {
        message = 'Phương thức đăng ký Email/Mật khẩu chưa được bật trên Firebase.';
      }
      return { success: false, message };
    }
  };

  const register = async (email: string, pass: string, name: string) => {
    return registerPatient({ email, pass, name, phone: '' });
  };

  const logout = async () => {
    localStorage.removeItem('medibook_demo_user');
    setUser(null);
    try {
      await signOut(auth);
    } catch (err) {
      console.warn('Error signing out:', err);
    }
  };

  const updateUserProfile = async (updates: Partial<User>) => {
    const allowedUpdates: Partial<User> = {};
    if (updates.name !== undefined) allowedUpdates.name = updates.name;
    if (updates.phone !== undefined) allowedUpdates.phone = updates.phone;
    if (updates.avatar !== undefined) allowedUpdates.avatar = updates.avatar;

    if (!auth.currentUser) {
      if (!user) throw new Error('Chưa đăng nhập');
      const nextUser = { ...user, ...allowedUpdates };
      setUser(nextUser);
      localStorage.setItem('medibook_demo_user', JSON.stringify(nextUser));
      return;
    }

    const userRef = doc(db, 'users', auth.currentUser.uid);
    try {
      await updateDoc(userRef, allowedUpdates as Record<string, any>);
    } catch (err) {
      console.warn('Firestore updateUserProfile failed:', err);
    }
    if (user) {
      const nextUser = { ...user, ...allowedUpdates };
      setUser(nextUser);
      if (nextUser.role === 'PATIENT') {
        await syncPatientProfileToSql(auth.currentUser, nextUser);
      }
    }
  };

  const changePassword = async (newPass: string) => {
    if (!auth.currentUser) {
      if (user) {
        return { success: false, message: 'Tài khoản demo không hỗ trợ đổi mật khẩu Firebase. Vui lòng đăng ký tài khoản thật.' };
      }
      return { success: false, message: 'Chưa đăng nhập' };
    }
    try {
      await updatePassword(auth.currentUser, newPass);
      await updateDoc(doc(db, 'users', auth.currentUser.uid), {
        mustChangePassword: false
      });
      setMustChangePassword(false);
      return { success: true };
    } catch (err: any) {
      return { success: false, message: err.message || 'Không thể đổi mật khẩu' };
    }
  };

  const sendResetPassword = async (email: string) => {
    try {
      await sendPasswordResetEmail(auth, email);
      return { success: true };
    } catch (err: any) {
      return { success: false, message: err.message || 'Không thể gửi email đặt lại mật khẩu' };
    }
  };

  return (
    <AuthContext.Provider
      value={{
        user,
        firebaseUser,
        role: user ? user.role : 'PATIENT',
        isAuthenticated: !!user,
        isLoading,
        lockedError,
        mustChangePassword,
        login,
        loginWithGoogle,
        registerPatient,
        register,
        logout,
        updateUserProfile,
        changePassword,
        sendResetPassword,
        resetPassword: sendResetPassword,
        quickLogin
      }}
    >
      {children}
    </AuthContext.Provider>
  );
};

export const useAuth = () => {
  const ctx = useContext(AuthContext);
  if (!ctx) throw new Error('useAuth must be used within AuthProvider');
  return ctx;
};
