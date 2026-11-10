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
          DoctorService.getFeatured(),
          SpecialtyService.getHomeSpecialties(),
          FacilityService.getByType('HOSPITAL'),
          FacilityService.getByType('CLINIC'),
          ArticleService.getPublished(),
          ExpertService.getAll(),
          StatsService.getOverviewCounts()
        ]);

        if (isMounted) {
          setDoctors(docList);
          setSpecialties(specList);
          setHospitals(hospList);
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

    loadData();

    return () => {
      isMounted = false;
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
