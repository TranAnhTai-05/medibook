import { doc, writeBatch } from 'firebase/firestore';
import { db } from '../lib/firebase';
import { INITIAL_FACILITIES } from '../data/facilities';
import { INITIAL_DOCTORS } from '../data/doctors';
import { INITIAL_SPECIALTIES } from '../data/specialties';
import { INITIAL_ARTICLES } from '../data/articles';
import { INITIAL_EXPERTS } from '../data/experts';
import { INITIAL_VACCINES } from '../data/vaccines';
import { INITIAL_SYSTEM_SETTINGS, INITIAL_HOME_SECTIONS } from '../data/system';

export interface MigrationProgress {
  total: number;
  completed: number;
  currentStep: string;
  isDone: boolean;
  error?: string;
}

export async function migrateDataToFirestore(
  onProgress?: (p: MigrationProgress) => void
): Promise<void> {
  const steps = [
    { name: 'Chuyên khoa y tế', items: INITIAL_SPECIALTIES, collection: 'specialties' },
    { name: 'Cơ sở y tế & Bệnh viện', items: INITIAL_FACILITIES, collection: 'facilities' },
    { name: 'Bác sĩ chuyên khoa', items: INITIAL_DOCTORS, collection: 'doctors' },
    { name: 'Tin tức & Y học', items: INITIAL_ARTICLES, collection: 'posts' },
    { name: 'Chuyên gia y tế', items: INITIAL_EXPERTS, collection: 'experts' },
    { name: 'Vắc xin', items: INITIAL_VACCINES, collection: 'vaccines' },
    { name: 'Bố cục trang chủ', items: INITIAL_HOME_SECTIONS, collection: 'homeSections' }
  ];

  const totalItems = steps.reduce((sum, s) => sum + s.items.length, 0) + 1; // +1 for settings
  let completedItems = 0;

  for (const step of steps) {
    onProgress?.({
      total: totalItems,
      completed: completedItems,
      currentStep: `Đang lưu ${step.name} (${step.items.length} mục)...`,
      isDone: false
    });

    // Firestore batch supports up to 500 writes
    const chunkSize = 400;
    for (let i = 0; i < step.items.length; i += chunkSize) {
      const chunk = step.items.slice(i, i + chunkSize);
      const batch = writeBatch(db);

      for (const item of chunk) {
        const itemDoc = { ...item };
        // Doctors initially have no linked userId until granted
        if (step.collection === 'doctors') {
          (itemDoc as any).userId = (itemDoc as any).userId || null;
          (itemDoc as any).status = (itemDoc as any).status || 'ACTIVE';
        }
        const ref = doc(db, step.collection, item.id);
        batch.set(ref, itemDoc, { merge: true });
      }

      await batch.commit();
      completedItems += chunk.length;

      onProgress?.({
        total: totalItems,
        completed: completedItems,
        currentStep: `Đã lưu ${step.name}: ${completedItems}/${totalItems}`,
        isDone: false
      });
    }
  }

  // Save System Settings
  onProgress?.({
    total: totalItems,
    completed: completedItems,
    currentStep: 'Lưu cài đặt hệ thống...',
    isDone: false
  });

  const settingsBatch = writeBatch(db);
  settingsBatch.set(doc(db, 'settings', 'global'), INITIAL_SYSTEM_SETTINGS, { merge: true });
  await settingsBatch.commit();
  completedItems += 1;

  onProgress?.({
    total: totalItems,
    completed: completedItems,
    currentStep: 'Hoàn tất chuyển đổi dữ liệu lên Firestore thành công!',
    isDone: true
  });
}
