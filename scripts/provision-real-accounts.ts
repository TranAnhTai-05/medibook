import { initializeApp } from 'firebase/app';
import { getAuth, signInWithEmailAndPassword, createUserWithEmailAndPassword, updatePassword } from 'firebase/auth';
import { getFirestore, doc, setDoc } from 'firebase/firestore';
import rawConfig from '../firebase-applet-config.json';

const app = initializeApp({
  apiKey: rawConfig.apiKey,
  authDomain: rawConfig.authDomain,
  projectId: rawConfig.projectId,
  storageBucket: rawConfig.storageBucket,
  messagingSenderId: rawConfig.messagingSenderId,
  appId: rawConfig.appId
});

const auth = getAuth(app);
const db = getFirestore(app, rawConfig.firestoreDatabaseId || '(default)');

const accounts = [
  {
    email: 'admin@medibook.vn',
    password: 'Admin@123456',
    role: 'SUPER_ADMIN',
    name: 'Quản Trị Viên Hệ Thống (Super Admin)',
    phone: '0909999999'
  },
  {
    email: 'editor@medibook.vn',
    password: 'Editor@123456',
    role: 'EDITOR',
    name: 'Biên Tập Viên Y Khoa (Editor)',
    phone: '0933445566'
  },
  {
    email: 'bacsi@medibook.vn',
    password: 'Bacsi@123456',
    role: 'DOCTOR',
    name: 'PGS. TS. BS Nguyễn Văn An',
    phone: '0987654321',
    doctorId: 'bs-nguyen-van-an',
    facilityId: 'bv-medicare-saigon'
  }
];

async function provision() {
  for (const acc of accounts) {
    let uid = '';
    try {
      console.log(`[Provision] Đang tạo tài khoản ${acc.email}...`);
      const cred = await createUserWithEmailAndPassword(auth, acc.email, acc.password);
      uid = cred.user.uid;
      console.log(`[Provision] Đã tạo mới tài khoản ${acc.email} thành công! UID: ${uid}`);
    } catch (e: any) {
      if (e.code === 'auth/email-already-in-use') {
        console.log(`[Provision] Tài khoản ${acc.email} đã tồn tại, tiến hành đăng nhập và cập nhật mật khẩu...`);
        try {
          const cred = await signInWithEmailAndPassword(auth, acc.email, acc.password);
          uid = cred.user.uid;
          console.log(`[Provision] Đăng nhập thành công với mật khẩu hiện tại. UID: ${uid}`);
        } catch (signInErr: any) {
          console.log(`[Provision] Không thể đăng nhập bằng pass mới: ${signInErr.message}`);
        }
      } else {
        console.error(`[Provision] Lỗi khi tạo ${acc.email}:`, e.message);
      }
    }

    if (uid) {
      const userDoc = {
        id: uid,
        email: acc.email,
        name: acc.name,
        phone: acc.phone,
        role: acc.role,
        status: 'active',
        mustChangePassword: false,
        createdAt: new Date().toISOString(),
        ...(acc.doctorId ? { doctorId: acc.doctorId } : {}),
        ...(acc.facilityId ? { facilityId: acc.facilityId } : {})
      };
      await setDoc(doc(db, 'users', uid), userDoc, { merge: true });
      console.log(`[Provision] Đã cập nhật quyền ${acc.role} trong Firestore cho ${acc.email}!`);
    }
  }
  console.log('--- HOÀN TẤT KHỞI TẠO TÀI KHOẢN THẬT ---');
  process.exit(0);
}

provision();
