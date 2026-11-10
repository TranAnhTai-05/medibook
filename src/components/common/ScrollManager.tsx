import React, { useEffect, useRef } from 'react';
import { useLocation, useNavigationType } from 'react-router-dom';

const STORAGE_PREFIX = 'medibook_scroll_';

/**
 * ScrollManager handles intelligent scroll positioning across the entire app:
 * 1. Resets window and inner scroll containers to top when navigating to a new page (via link/menu/push).
 * 2. Restores previous scroll position when using browser Back/Forward (POP navigation).
 * 3. Scrolls to anchor targets smoothly when URL contains a #hash (with offset for sticky headers).
 * 4. Preserves scroll position when changing query params, filters, tabs, or opening popups on the same page.
 * 5. Uses requestAnimationFrame and manual history scroll restoration to prevent jitter and arbitrary timeouts.
 */
export const ScrollManager: React.FC = () => {
  const location = useLocation();
  const navigationType = useNavigationType(); // 'POP' | 'PUSH' | 'REPLACE'

  // References to track previous location across renders
  const prevLocationRef = useRef(location);
  const isInitialMount = useRef(true);

  // Take manual control over browser scroll restoration to prevent native timing conflicts
  useEffect(() => {
    if (typeof window !== 'undefined' && 'scrollRestoration' in window.history) {
      try {
        window.history.scrollRestoration = 'manual';
      } catch {
        // Ignore if restricted in sandboxed environments
      }
    }
    return () => {
      if (typeof window !== 'undefined' && 'scrollRestoration' in window.history) {
        try {
          window.history.scrollRestoration = 'auto';
        } catch {
          // Ignore
        }
      }
    };
  }, []);

  // Continuously record scroll position on scroll (throttled with rAF)
  useEffect(() => {
    let rAFId: number | null = null;

    const handleScroll = () => {
      if (rAFId !== null) return;
      rAFId = window.requestAnimationFrame(() => {
        rAFId = null;
        const x = window.scrollX || document.documentElement.scrollLeft || document.body.scrollLeft || 0;
        const y = window.scrollY || document.documentElement.scrollTop || document.body.scrollTop || 0;

        const pos = { x, y };
        const key = location.key || 'default';

        try {
          sessionStorage.setItem(`${STORAGE_PREFIX}${key}`, JSON.stringify(pos));
          sessionStorage.setItem(`${STORAGE_PREFIX}${location.pathname}${location.search}`, JSON.stringify(pos));
        } catch {
          // Ignore sessionStorage quota / privacy mode exceptions
        }
      });
    };

    window.addEventListener('scroll', handleScroll, { passive: true });
    return () => {
      if (rAFId !== null) window.cancelAnimationFrame(rAFId);
      window.removeEventListener('scroll', handleScroll);
    };
  }, [location.key, location.pathname, location.search]);

  // Main scroll coordinator on route/location change
  useEffect(() => {
    const prevLocation = prevLocationRef.current;
    prevLocationRef.current = location;

    // Helper: Reset scroll on window and all scrollable main containers
    const resetScrollToTop = () => {
      // 1. Reset Window scroll instantly (avoids delayed smooth rolling on page transitions)
      window.scrollTo({ top: 0, left: 0, behavior: 'instant' as ScrollBehavior });
      if (document.documentElement) {
        document.documentElement.scrollTop = 0;
        document.documentElement.scrollLeft = 0;
      }
      if (document.body) {
        document.body.scrollTop = 0;
        document.body.scrollLeft = 0;
      }

      // 2. Reset any main layout content containers that have inner scrollbars
      const mainContainers = document.querySelectorAll<HTMLElement>(
        'main, [data-scroll-container], [role="main"], .scroll-container'
      );
      mainContainers.forEach((el) => {
        if (el.scrollTop > 0) el.scrollTop = 0;
        if (el.scrollLeft > 0) el.scrollLeft = 0;
      });
    };

    // Helper: Smoothly scroll to hash element (with retries for asynchronous components)
    const scrollToHash = (hash: string) => {
      const rawId = hash.replace(/^#/, '');
      if (!rawId) return;

      const targetId = decodeURIComponent(rawId);
      let attempts = 0;
      const maxAttempts = 12; // Check up to 12 frames (~200ms) for dynamically rendered elements

      const tryScroll = () => {
        const safeId = typeof CSS !== 'undefined' && CSS.escape ? CSS.escape(targetId) : targetId;
        const targetElement =
          document.getElementById(targetId) ||
          document.querySelector(`[name="${safeId}"]`) ||
          document.querySelector(hash);

        if (targetElement) {
          const headerOffset = 80; // 72px sticky header + 8px padding
          const elementRect = targetElement.getBoundingClientRect();
          const targetY = elementRect.top + window.pageYOffset - headerOffset;

          window.scrollTo({
            top: Math.max(0, targetY),
            behavior: 'smooth'
          });
        } else if (attempts < maxAttempts) {
          attempts++;
          window.requestAnimationFrame(tryScroll);
        }
      };

      window.requestAnimationFrame(tryScroll);
    };

    const isSamePathname = prevLocation.pathname === location.pathname;
    const isSameHash = prevLocation.hash === location.hash;

    // On initial app mount:
    if (isInitialMount.current) {
      isInitialMount.current = false;
      if (location.hash) {
        scrollToHash(location.hash);
      }
      return;
    }

    // CASE 1: Anchor Hash is present in URL
    // (e.g., clicking on a section jump link like /page#reviews)
    if (location.hash) {
      scrollToHash(location.hash);
      return;
    }

    // CASE 2: Same pathname and no hash:
    // User opened a modal/drawer, switched content tabs, or changed filters/pagination query params.
    // -> DO NOT reset scroll! Maintain user's current reading position.
    if (isSamePathname && isSameHash) {
      return;
    }

    // CASE 3: Browser Back / Forward Button (POP navigation)
    // -> Restore previously recorded scroll position
    if (navigationType === 'POP') {
      const key = location.key || 'default';
      const savedRaw =
        sessionStorage.getItem(`${STORAGE_PREFIX}${key}`) ||
        sessionStorage.getItem(`${STORAGE_PREFIX}${location.pathname}${location.search}`);

      if (savedRaw) {
        try {
          const saved = JSON.parse(savedRaw);
          if (typeof saved.y === 'number') {
            window.requestAnimationFrame(() => {
              window.scrollTo({ left: saved.x || 0, top: saved.y, behavior: 'instant' as ScrollBehavior });
              // Second pass after paint in case async images or layouts shift height
              window.requestAnimationFrame(() => {
                const currentY = window.scrollY || document.documentElement.scrollTop;
                if (Math.abs(currentY - saved.y) > 10 && document.documentElement.scrollHeight > saved.y) {
                  window.scrollTo({ left: saved.x || 0, top: saved.y, behavior: 'instant' as ScrollBehavior });
                }
              });
            });
            return;
          }
        } catch {
          // Fall through if storage corrupted
        }
      }

      // If no recorded position for this history entry, default to top
      resetScrollToTop();
      return;
    }

    // CASE 4: Navigation to a DIFFERENT page via internal link or menu (PUSH or REPLACE)
    // -> Reset scroll to top right after the new route renders
    window.requestAnimationFrame(() => {
      resetScrollToTop();
    });

  }, [location.pathname, location.search, location.hash, location.key, navigationType]);

  return null;
};
