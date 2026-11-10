import { Vaccine } from '../types';

export const INITIAL_VACCINES: Vaccine[] = [
  {
    id: 'vac-1',
    name: 'Vaxigrip Tetra (Pháp)',
    diseasePrevention: 'Phòng 4 chủng cúm mùa nguy hiểm (A/H1N1, A/H3N2, B/Yamagata, B/Victoria)',
    originCountry: 'Sanofi Pasteur (Pháp)',
    targetAge: 'Trẻ từ 6 tháng tuổi & người lớn mọi lứa tuổi',
    price: 350000,
    stockByCenter: {
      'tc-medivac-tan-binh': 120,
      'tc-medivac-cau-giay': 95,
      'tc-medivac-hai-chau': 80
    }
  },
  {
    id: 'vac-2',
    name: 'Gardasil 9 (Mỹ)',
    diseasePrevention: 'Phòng ung thư cổ tử cung, âm đạo, hậu môn, mụn cóc sinh dục do 9 tuýp HPV (6, 11, 16, 18, 31, 33, 45, 52, 58)',
    originCountry: 'MSD (Mỹ)',
    targetAge: 'Nam và nữ từ 9 đến 45 tuổi',
    price: 2950000,
    stockByCenter: {
      'tc-medivac-tan-binh': 210,
      'tc-medivac-cau-giay': 180,
      'tc-medivac-hai-chau': 140
    }
  },
  {
    id: 'vac-3',
    name: 'Prevenar 13 (Bỉ)',
    diseasePrevention: 'Phòng viêm phổi, viêm màng não, nhiễm trùng huyết và viêm tai giữa do phế cầu khuẩn Streptococcus pneumoniae',
    originCountry: 'Pfizer (Bỉ)',
    targetAge: 'Trẻ từ 6 tuần tuổi & người lớn suy giảm miễn dịch, người cao tuổi',
    price: 1290000,
    stockByCenter: {
      'tc-medivac-tan-binh': 150,
      'tc-medivac-cau-giay': 110,
      'tc-medivac-hai-chau': 90
    }
  },
  {
    id: 'vac-4',
    name: 'Infanrix Hexa 6 trong 1 (Bỉ)',
    diseasePrevention: 'Bạch hầu, ho gà, uốn ván, bại liệt, viêm gan B và viêm màng não do Hib',
    originCountry: 'GSK (Bỉ)',
    targetAge: 'Trẻ từ 2 tháng đến 24 tháng tuổi',
    price: 1050000,
    stockByCenter: {
      'tc-medivac-tan-binh': 85,
      'tc-medivac-cau-giay': 90,
      'tc-medivac-hai-chau': 60
    }
  },
  {
    id: 'vac-5',
    name: 'Rotarix (Bỉ)',
    diseasePrevention: 'Phòng viêm dạ dày ruột cấp, tiêu chảy cấp do Rotavirus gây ra',
    originCountry: 'GSK (Bỉ)',
    targetAge: 'Trẻ sơ sinh từ 6 đến 24 tuần tuổi',
    price: 820000,
    stockByCenter: {
      'tc-medivac-tan-binh': 60,
      'tc-medivac-cau-giay': 75,
      'tc-medivac-hai-chau': 50
    }
  },
  {
    id: 'vac-6',
    name: 'Engerix B 1ml (Bỉ)',
    diseasePrevention: 'Phòng bệnh viêm gan B và các biến chứng xơ gan, ung thư gan',
    originCountry: 'GSK (Bỉ)',
    targetAge: 'Thanh thiếu niên từ 19 tuổi & người lớn',
    price: 240000,
    stockByCenter: {
      'tc-medivac-tan-binh': 300,
      'tc-medivac-cau-giay': 250,
      'tc-medivac-hai-chau': 200
    }
  },
  {
    id: 'vac-7',
    name: 'Meningo BC (Cuba)',
    diseasePrevention: 'Phòng bệnh viêm màng não mô cầu nhóm B và C',
    originCountry: 'Finlay Institute (Cuba)',
    targetAge: 'Trẻ từ 3 tháng tuổi & người lớn đến 45 tuổi',
    price: 290000,
    stockByCenter: {
      'tc-medivac-tan-binh': 140,
      'tc-medivac-cau-giay': 100,
      'tc-medivac-hai-chau': 75
    }
  },
  {
    id: 'vac-8',
    name: 'Varilrix (Bỉ)',
    diseasePrevention: 'Phòng bệnh thủy đậu (trái rạ) và các biến chứng bội nhiễm da, viêm phổi',
    originCountry: 'GSK (Bỉ)',
    targetAge: 'Trẻ từ 9 tháng tuổi & người lớn chưa từng mắc',
    price: 940000,
    stockByCenter: {
      'tc-medivac-tan-binh': 110,
      'tc-medivac-cau-giay': 95,
      'tc-medivac-hai-chau': 70
    }
  }
];
