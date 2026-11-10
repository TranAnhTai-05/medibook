import React from 'react';
import { Outlet } from 'react-router-dom';
import { Header } from '../components/site/Header';
import { Footer } from '../components/site/Footer';
import { FloatingActions } from '../components/site/FloatingActions';
import { PatientOnboardingModal } from '../components/patient/PatientOnboardingModal';

export const SiteLayout: React.FC = () => {
  return (
    <div className="min-h-screen flex flex-col bg-[#F5F8FC]">
      <Header />
      <main className="flex-1">
        <Outlet />
      </main>
      <Footer />
      <FloatingActions />
      <PatientOnboardingModal />
    </div>
  );
};
