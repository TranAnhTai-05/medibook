import React, { useState, useEffect } from 'react';
import { HeroSection } from '../components/home/HeroSection';
import { QuickServicesSection } from '../components/home/QuickServicesSection';
import { SpecialtiesSection } from '../components/home/SpecialtiesSection';
import { DoctorCarouselSection } from '../components/home/DoctorCarouselSection';
import { HospitalCarouselSection } from '../components/home/HospitalCarouselSection';
import { ClinicGridSection } from '../components/home/ClinicGridSection';
import { OnlineConsultSection } from '../components/home/OnlineConsultSection';
import { MedicalNewsSection } from '../components/home/MedicalNewsSection';
import { ExpertCouncilSection } from '../components/home/ExpertCouncilSection';
import { AppGuideSection } from '../components/home/AppGuideSection';
import { DataSecuritySection } from '../components/home/DataSecuritySection';
import { PressTrustSection } from '../components/home/PressTrustSection';
import { AppDownloadSection } from '../components/home/AppDownloadSection';

import { Doctor, Facility, Specialty, NewsArticle, MedicalExpert } from '../types';
import {
  DoctorService,
  FacilityService,
  SpecialtyService,
  ArticleService,
  ExpertService,
  StatsService
} from '../services/api';
import { STORAGE_KEYS } from '../services/storage';

export const HomePage: React.FC = () => {
  const [doctors, setDoctors] = useState<Doctor[]>([]);
  const [specialties, setSpecialties] = useState<Specialty[]>([]);
  const [hospitals, setHospitals] = useState<Facility[]>([]);
  const [clinics, setClinics] = useState<Facility[]>([]);
  const [articles, setArticles] = useState<NewsArticle[]>([]);
  const [experts, setExperts] = useState<MedicalExpert[]>([]);
  const [counts, setCounts] = useState({ doctorsCount: 60, hospitalsCount: 12, clinicsCount: 20 });
  const [isLoading, setIsLoading] = useState(true);

  useEffect(() => {
    let isMounted = true;

    async function loadData() {
      try {
        const [docList, specList, hospList, clinList, artList, expList, cnts] = await Promise.all([
          DoctorService.getForHome(),
          SpecialtyService.getHomeSpecialties(),
          FacilityService.getByType('HOSPITAL'),
          FacilityService.getByType('CLINIC'),
          ArticleService.getPublished(),
          ExpertService.getAll(),
          StatsService.getOverviewCounts()
        ]);

        if (isMounted) {
          const featuredHospitals = hospList.filter((h) => h.isFeaturedHome);
          setDoctors(docList);
          setSpecialties(specList);
          setHospitals((featuredHospitals.length > 0 ? featuredHospitals : hospList).slice(0, 12));
          setClinics(clinList);
          setArticles(artList);
          setExperts(expList);
          setCounts({
            doctorsCount: cnts.doctorsCount,
            hospitalsCount: cnts.hospitalsCount,
            clinicsCount: cnts.clinicsCount
          });
          setIsLoading(false);
        }
      } catch (err) {
        console.error('Error loading HomePage data:', err);
        if (isMounted) setIsLoading(false);
      }
    }

    async function refreshOverview() {
      try {
        const [docList, hospList, clinList, cnts] = await Promise.all([
          DoctorService.getForHome(),
          FacilityService.getByType('HOSPITAL'),
          FacilityService.getByType('CLINIC'),
          StatsService.getOverviewCounts()
        ]);
        if (isMounted) {
          const featuredHospitals = hospList.filter((h) => h.isFeaturedHome);
          setDoctors(docList);
          setHospitals((featuredHospitals.length > 0 ? featuredHospitals : hospList).slice(0, 12));
          setClinics(clinList);
          setCounts({
            doctorsCount: cnts.doctorsCount,
            hospitalsCount: cnts.hospitalsCount,
            clinicsCount: cnts.clinicsCount
          });
        }
      } catch (err) {
        console.error('Error refreshing HomePage data:', err);
      }
    }

    loadData();

    const handleCustomStorageUpdate = (e: Event) => {
      const customEvt = e as CustomEvent;
      if (
        customEvt.detail?.key === 'DOCTORS' ||
        customEvt.detail?.key === 'DELETED_DOCTORS' ||
        customEvt.detail?.key === 'FACILITIES'
      ) {
        refreshOverview();
      }
    };

    const handleNativeStorageUpdate = (e: StorageEvent) => {
      if (
        !e.key ||
        e.key === STORAGE_KEYS.DOCTORS ||
        e.key === STORAGE_KEYS.DELETED_DOCTORS ||
        e.key === STORAGE_KEYS.FACILITIES
      ) {
        refreshOverview();
      }
    };

    const handleVisibilityChange = () => {
      if (document.visibilityState === 'visible') {
        refreshOverview();
      }
    };

    const handleWindowFocus = () => {
      refreshOverview();
    };

    window.addEventListener('medibook:storage_updated', handleCustomStorageUpdate);
    window.addEventListener('storage', handleNativeStorageUpdate);
    window.addEventListener('focus', handleWindowFocus);
    document.addEventListener('visibilitychange', handleVisibilityChange);

    return () => {
      isMounted = false;
      window.removeEventListener('medibook:storage_updated', handleCustomStorageUpdate);
      window.removeEventListener('storage', handleNativeStorageUpdate);
      window.removeEventListener('focus', handleWindowFocus);
      document.removeEventListener('visibilitychange', handleVisibilityChange);
    };
  }, []);

  return (
    <div className="flex flex-col gap-10 pb-12">
      <HeroSection
        doctorsCount={counts.doctorsCount}
        hospitalsCount={counts.hospitalsCount}
        clinicsCount={counts.clinicsCount}
      />
      <QuickServicesSection />
      <SpecialtiesSection specialties={specialties} isLoading={isLoading} />
      <DoctorCarouselSection doctors={doctors} isLoading={isLoading} />
      <HospitalCarouselSection hospitals={hospitals} isLoading={isLoading} />
      <ClinicGridSection clinics={clinics} isLoading={isLoading} />
      <OnlineConsultSection doctors={doctors.filter((d) => d.isOnlineConsultAvailable)} />
      <MedicalNewsSection articles={articles} />
      <ExpertCouncilSection experts={experts} />
      <AppGuideSection />
      <DataSecuritySection />
      <PressTrustSection />
      <AppDownloadSection />
    </div>
  );
};
