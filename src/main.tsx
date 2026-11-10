import {createRoot} from 'react-dom/client';
import App from './App.tsx';
import './index.css';
import { ensureStorageInitialized } from './services/storage';

// Khởi tạo và kiểm tra dữ liệu mẫu MediBook
ensureStorageInitialized();

createRoot(document.getElementById('root')!).render(<App />);
