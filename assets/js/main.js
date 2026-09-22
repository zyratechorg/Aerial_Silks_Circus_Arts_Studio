/**
 * VERTEX AERIAL ARTS — Master JavaScript
 * Handles Theme Toggling, Sticky Nav, Filters, Lightbox, Form Validation,
 * Modals, GSAP Animations, and Countdown.
 */

document.addEventListener('DOMContentLoaded', () => {
  'use strict';

  /* ==========================================================================
     1. THEME SWITCHER (Light / Dark Mode with Persistence)
     ========================================================================== */
  const initTheme = () => {
    const savedTheme = localStorage.getItem('vertex-theme');
    const prefersDark = window.matchMedia('(prefers-color-scheme: dark)').matches;
    const initialTheme = savedTheme || (prefersDark ? 'dark' : 'dark'); // Default to dark theatrical atmosphere

    setTheme(initialTheme);

    const toggleBtns = document.querySelectorAll('.btn-theme-toggle');
    toggleBtns.forEach(btn => {
      btn.addEventListener('click', (e) => {
        e.preventDefault();
        const currentTheme = document.documentElement.getAttribute('data-bs-theme') || 'dark';
        const newTheme = currentTheme === 'dark' ? 'light' : 'dark';
        setTheme(newTheme);
      });
    });

    // Listen for OS system theme changes
    window.matchMedia('(prefers-color-scheme: dark)').addEventListener('change', (e) => {
      if (!localStorage.getItem('vertex-theme')) {
        setTheme(e.matches ? 'dark' : 'light');
      }
    });
  };

  const setTheme = (theme) => {
    document.documentElement.setAttribute('data-bs-theme', theme);
    localStorage.setItem('vertex-theme', theme);

    const toggleBtns = document.querySelectorAll('.btn-theme-toggle');
    toggleBtns.forEach(btn => {
      const icon = btn.querySelector('i');
      if (icon) {
        if (theme === 'dark') {
          icon.className = 'bi bi-sun';
          btn.setAttribute('aria-label', 'Switch to Light Mode');
        } else {
          icon.className = 'bi bi-moon-stars';
          btn.setAttribute('aria-label', 'Switch to Dark Mode');
        }
      }
    });
  };

  initTheme();

  /* ==========================================================================
     1b. RTL LAYOUT TOGGLE (RTL / LTR with Persistence)
     ========================================================================== */
  const initRTL = () => {
    const savedDir = localStorage.getItem('vertex-direction') || 'ltr';
    setDirection(savedDir);

    const rtlBtns = document.querySelectorAll('.btn-rtl-toggle');
    rtlBtns.forEach(btn => {
      btn.addEventListener('click', (e) => {
        e.preventDefault();
        const currentDir = document.documentElement.getAttribute('dir') || 'ltr';
        const newDir = currentDir === 'rtl' ? 'ltr' : 'rtl';
        setDirection(newDir);
      });
    });
  };

  const setDirection = (dir) => {
    document.documentElement.setAttribute('dir', dir);
    localStorage.setItem('vertex-direction', dir);

    // Swap bootstrap stylesheet between LTR and RTL
    const bsLink = document.getElementById('bootstrapCss');
    if (bsLink) {
      if (dir === 'rtl') {
        bsLink.setAttribute('href', 'assets/css/bootstrap.rtl.min.css');
      } else {
        bsLink.setAttribute('href', 'assets/css/bootstrap.min.css');
      }
    }

    // Toggle active state on all RTL buttons (text remains "RTL")
    const rtlBtns = document.querySelectorAll('.btn-rtl-toggle');
    rtlBtns.forEach(btn => {
      if (dir === 'rtl') {
        btn.classList.add('active');
        btn.setAttribute('aria-pressed', 'true');
        btn.setAttribute('title', 'Switch to LTR');
      } else {
        btn.classList.remove('active');
        btn.setAttribute('aria-pressed', 'false');
        btn.setAttribute('title', 'Switch to RTL');
      }
    });

    // Dispatch direction change event
    window.dispatchEvent(new CustomEvent('vertex-direction-change', { detail: { direction: dir } }));
  };

  initRTL();

  /* ==========================================================================
     2. STICKY NAVBAR & SCROLL BEHAVIOR
     ========================================================================== */
  const navbar = document.querySelector('.navbar-vertex');
  const backToTopBtn = document.querySelector('.back-to-top');

  window.addEventListener('scroll', () => {
    const scrollPos = window.scrollY;

    if (navbar) {
      if (scrollPos > 40) {
        navbar.classList.add('scrolled');
      } else {
        navbar.classList.remove('scrolled');
      }
    }

    if (backToTopBtn) {
      if (scrollPos > 350) {
        backToTopBtn.classList.add('visible');
      } else {
        backToTopBtn.classList.remove('visible');
      }
    }
  });

  if (backToTopBtn) {
    backToTopBtn.addEventListener('click', (e) => {
      e.preventDefault();
      window.scrollTo({ top: 0, behavior: 'smooth' });
    });
  }

  // Active Link Highlighting
  const currentPath = window.location.pathname.split('/').pop() || 'index.html';
  const navLinks = document.querySelectorAll('.nav-link-vertex, .dropdown-item-vertex, .mobile-nav-link, .mobile-sub-link');
  navLinks.forEach(link => {
    const href = link.getAttribute('href');
    if (href === currentPath || (currentPath === '' && href === 'index.html')) {
      link.classList.add('active');
      // If inside dropdown, highlight parent
      const parentDropdown = link.closest('.dropdown');
      if (parentDropdown) {
        const toggle = parentDropdown.querySelector('.dropdown-toggle');
        if (toggle) toggle.classList.add('active');
      }
    }
  });

  // Close offcanvas menu on navigation link click (mobile)
  const mobileLinks = document.querySelectorAll('.offcanvas-vertex a:not(.dropdown-toggle)');
  const offcanvasEl = document.getElementById('vertexMobileNav');
  if (offcanvasEl && typeof bootstrap !== 'undefined') {
    mobileLinks.forEach(link => {
      link.addEventListener('click', () => {
        const bsOffcanvas = bootstrap.Offcanvas.getInstance(offcanvasEl);
        if (bsOffcanvas) bsOffcanvas.hide();
      });
    });
  }

  /* ==========================================================================
     3. PASSWORD VISIBILITY TOGGLE
     ========================================================================== */
  const pwdToggles = document.querySelectorAll('.password-toggle-btn');
  pwdToggles.forEach(btn => {
    btn.addEventListener('click', () => {
      const input = btn.closest('.password-input-group').querySelector('input');
      const icon = btn.querySelector('i');
      if (input.type === 'password') {
        input.type = 'text';
        icon.className = 'bi bi-eye-slash';
        btn.setAttribute('aria-label', 'Hide password');
      } else {
        input.type = 'password';
        icon.className = 'bi bi-eye';
        btn.setAttribute('aria-label', 'Show password');
      }
    });
  });

  /* ==========================================================================
     4. CLASS DIRECTORY MULTI-CRITERIA FILTERING (classes.html)
     ========================================================================== */
  const classFilterContainer = document.getElementById('classDirectoryFilters');
  if (classFilterContainer) {
    const classCards = document.querySelectorAll('.class-card-item');
    const emptyState = document.getElementById('classEmptyState');

    let activeDiscipline = 'all';
    let activeLevel = 'all';
    let activeFormat = 'all';

    const disciplineBtns = document.querySelectorAll('[data-filter-discipline]');
    const levelBtns = document.querySelectorAll('[data-filter-level]');
    const formatBtns = document.querySelectorAll('[data-filter-format]');

    const applyFilters = () => {
      let visibleCount = 0;

      classCards.forEach(card => {
        const discipline = card.dataset.discipline;
        const level = card.dataset.level;
        const format = card.dataset.format;

        const matchDiscipline = activeDiscipline === 'all' || discipline === activeDiscipline;
        const matchLevel = activeLevel === 'all' || level === activeLevel;
        const matchFormat = activeFormat === 'all' || format === activeFormat;

        if (matchDiscipline && matchLevel && matchFormat) {
          card.classList.remove('d-none');
          visibleCount++;
        } else {
          card.classList.add('d-none');
        }
      });

      if (emptyState) {
        if (visibleCount === 0) {
          emptyState.classList.remove('d-none');
        } else {
          emptyState.classList.add('d-none');
        }
      }
    };

    disciplineBtns.forEach(btn => {
      btn.addEventListener('click', () => {
        disciplineBtns.forEach(b => b.classList.remove('active'));
        btn.classList.add('active');
        activeDiscipline = btn.dataset.filterDiscipline;
        applyFilters();
      });
    });

    levelBtns.forEach(btn => {
      btn.addEventListener('click', () => {
        levelBtns.forEach(b => b.classList.remove('active'));
        btn.classList.add('active');
        activeLevel = btn.dataset.filterLevel;
        applyFilters();
      });
    });

    formatBtns.forEach(btn => {
      btn.addEventListener('click', () => {
        formatBtns.forEach(b => b.classList.remove('active'));
        btn.classList.add('active');
        activeFormat = btn.dataset.filterFormat;
        applyFilters();
      });
    });
  }

  /* ==========================================================================
     5. INSTRUCTOR DIRECTORY FILTERING (instructors.html)
     ========================================================================== */
  const instructorFilters = document.querySelectorAll('[data-filter-instructor]');
  if (instructorFilters.length > 0) {
    const instructorCards = document.querySelectorAll('.instructor-card-item');

    instructorFilters.forEach(btn => {
      btn.addEventListener('click', () => {
        instructorFilters.forEach(b => b.classList.remove('active'));
        btn.classList.add('active');
        const filterVal = btn.dataset.filterInstructor;

        instructorCards.forEach(card => {
          const disciplines = card.dataset.disciplines ? card.dataset.disciplines.split(' ') : [];
          if (filterVal === 'all' || disciplines.includes(filterVal)) {
            card.classList.remove('d-none');
          } else {
            card.classList.add('d-none');
          }
        });
      });
    });
  }

  /* ==========================================================================
     6. SHOWCASE ARCHIVE FILTERING & LIGHTBOX (showcases.html)
     ========================================================================== */
  const showcaseFilters = document.querySelectorAll('[data-filter-showcase]');
  if (showcaseFilters.length > 0) {
    const showcaseCards = document.querySelectorAll('.showcase-card-item');

    showcaseFilters.forEach(btn => {
      btn.addEventListener('click', () => {
        showcaseFilters.forEach(b => b.classList.remove('active'));
        btn.classList.add('active');
        const filterVal = btn.dataset.filterShowcase;

        showcaseCards.forEach(card => {
          const category = card.dataset.category;
          if (filterVal === 'all' || category === filterVal) {
            card.classList.remove('d-none');
          } else {
            card.classList.add('d-none');
          }
        });
      });
    });
  }

  // Lightbox Implementation
  const lightbox = document.getElementById('vertexLightbox');
  if (lightbox) {
    const lightboxImg = lightbox.querySelector('.lightbox-content img');
    const lightboxCap = lightbox.querySelector('.lightbox-caption');
    const closeBtn = lightbox.querySelector('.lightbox-close');
    const prevBtn = lightbox.querySelector('.lightbox-prev');
    const nextBtn = lightbox.querySelector('.lightbox-next');

    let currentItems = [];
    let currentIndex = 0;

    const openLightbox = (items, index) => {
      currentItems = items;
      currentIndex = index;
      updateLightboxImage();
      lightbox.classList.add('active');
      document.body.style.overflow = 'hidden';
      if (closeBtn) closeBtn.focus();
    };

    const updateLightboxImage = () => {
      if (currentItems.length === 0) return;
      const current = currentItems[currentIndex];
      lightboxImg.src = current.src;
      lightboxImg.alt = current.caption || 'Vertex Aerial Showcase';
      lightboxCap.textContent = current.caption || '';
    };

    const closeLightbox = () => {
      lightbox.classList.remove('active');
      document.body.style.overflow = '';
    };

    const nextImage = () => {
      currentIndex = (currentIndex + 1) % currentItems.length;
      updateLightboxImage();
    };

    const prevImage = () => {
      currentIndex = (currentIndex - 1 + currentItems.length) % currentItems.length;
      updateLightboxImage();
    };

    // Attach click triggers to all lightbox triggers
    const triggerElements = document.querySelectorAll('[data-lightbox-src]');
    triggerElements.forEach((el, index) => {
      el.addEventListener('click', (e) => {
        e.preventDefault();
        const galleryItems = Array.from(triggerElements).map(item => ({
          src: item.getAttribute('data-lightbox-src') || item.src,
          caption: item.getAttribute('data-lightbox-caption') || item.alt
        }));
        openLightbox(galleryItems, index);
      });
    });

    if (closeBtn) closeBtn.addEventListener('click', closeLightbox);
    if (nextBtn) nextBtn.addEventListener('click', nextImage);
    if (prevBtn) prevBtn.addEventListener('click', prevImage);

    // Lightbox Backdrop Click
    lightbox.addEventListener('click', (e) => {
      if (e.target === lightbox) closeLightbox();
    });

    // Keyboard navigation
    window.addEventListener('keydown', (e) => {
      if (!lightbox.classList.contains('active')) return;
      if (e.key === 'Escape') closeLightbox();
      if (e.key === 'ArrowRight') nextImage();
      if (e.key === 'ArrowLeft') prevImage();
    });
  }

  /* ==========================================================================
     7. FORM VALIDATION & INTERACTIVE STATUS ALERTS
     ========================================================================== */
  // Generic Form Validator Helper
  const validateForm = (form, rules, onSuccess) => {
    let isValid = true;

    for (const [fieldName, rule] of Object.entries(rules)) {
      const field = form.elements[fieldName];
      if (!field) continue;

      let fieldValid = true;
      const val = field.value ? field.value.trim() : '';

      if (rule.required && !val) {
        fieldValid = false;
      }
      if (rule.email && val && !/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(val)) {
        fieldValid = false;
      }
      if (rule.minLength && val.length < rule.minLength) {
        fieldValid = false;
      }
      if (rule.matches) {
        const otherField = form.elements[rule.matches];
        if (otherField && val !== otherField.value.trim()) {
          fieldValid = false;
        }
      }
      if (rule.checked && !field.checked) {
        fieldValid = false;
      }

      if (!fieldValid) {
        field.classList.add('is-invalid');
        isValid = false;
      } else {
        field.classList.remove('is-invalid');
      }
    }

    if (isValid && onSuccess) {
      onSuccess();
    }
  };

  // Contact Form
  const contactForm = document.getElementById('vertexContactForm');
  if (contactForm) {
    contactForm.addEventListener('submit', (e) => {
      e.preventDefault();
      validateForm(contactForm, {
        fullName: { required: true, minLength: 2 },
        email: { required: true, email: true },
        phone: { required: true, minLength: 7 },
        enquiryType: { required: true },
        discipline: { required: true },
        message: { required: true, minLength: 10 }
      }, () => {
        const statusBox = document.getElementById('contactFormStatus');
        if (statusBox) {
          statusBox.innerHTML = `
            <div class="alert alert-success d-flex align-items-center gap-2" role="alert">
              <i class="bi bi-check-circle-fill fs-5"></i>
              <div>
                <strong>Thank you!</strong> Your enquiry has been received. Our studio team will contact you within 24 hours.
              </div>
            </div>`;
          statusBox.classList.remove('d-none');
        }
        contactForm.reset();
      });
    });
  }

  // Login Form
  const loginForm = document.getElementById('vertexLoginForm');
  if (loginForm) {
    loginForm.addEventListener('submit', (e) => {
      e.preventDefault();
      validateForm(loginForm, {
        email: { required: true, email: true },
        password: { required: true, minLength: 6 }
      }, () => {
        const statusBox = document.getElementById('loginFormStatus');
        if (statusBox) {
          statusBox.innerHTML = `
            <div class="alert alert-success d-flex align-items-center justify-content-between flex-wrap gap-2" role="alert">
              <div class="d-flex align-items-center gap-2">
                <i class="bi bi-check-circle-fill fs-5 text-success"></i>
                <div>
                  <strong>Credentials Verified!</strong> Welcome to your student portal.
                </div>
              </div>
              <a href="dashboard.html" class="btn btn-vertex btn-vertex-primary btn-sm">Enter Dashboard <i class="bi bi-arrow-right ms-1"></i></a>
            </div>`;
          statusBox.classList.remove('d-none');
        }
      });
    });
  }

  // Signup Form
  const signupForm = document.getElementById('vertexSignupForm');
  if (signupForm) {
    signupForm.addEventListener('submit', (e) => {
      e.preventDefault();
      validateForm(signupForm, {
        fullName: { required: true, minLength: 2 },
        email: { required: true, email: true },
        phone: { required: true, minLength: 7 },
        password: { required: true, minLength: 6 },
        confirmPassword: { required: true, matches: 'password' },
        agreeTerms: { checked: true }
      }, () => {
        const statusBox = document.getElementById('signupFormStatus');
        if (statusBox) {
          statusBox.innerHTML = `
            <div class="alert alert-success d-flex align-items-center gap-2" role="alert">
              <i class="bi bi-check-circle-fill fs-5"></i>
              <div>
                <strong>Account Registered!</strong> Registration validated. This is a front-end UI demonstration with no database redirect.
              </div>
            </div>`;
          statusBox.classList.remove('d-none');
        }
        signupForm.reset();
      });
    });
  }

  // Forgot Password Form
  const forgotForm = document.getElementById('vertexForgotForm');
  if (forgotForm) {
    forgotForm.addEventListener('submit', (e) => {
      e.preventDefault();
      validateForm(forgotForm, {
        email: { required: true, email: true }
      }, () => {
        const emailVal = forgotForm.elements['email'].value;
        const statusBox = document.getElementById('forgotFormStatus');
        if (statusBox) {
          statusBox.innerHTML = `
            <div class="alert alert-success d-flex align-items-center gap-2" role="alert">
              <i class="bi bi-check-circle-fill fs-5"></i>
              <div>
                <strong>Reset Link Sent:</strong> Demo recovery instructions have been dispatched to <em>${emailVal}</em>.
              </div>
            </div>`;
          statusBox.classList.remove('d-none');
        }
        forgotForm.reset();
      });
    });
  }

  // Newsletter Subscription Form
  const newsletterForms = document.querySelectorAll('.vertex-newsletter-form');
  newsletterForms.forEach(form => {
    form.addEventListener('submit', (e) => {
      e.preventDefault();
      const emailField = form.querySelector('input[type="email"]');
      if (emailField && /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(emailField.value.trim())) {
        const alertBox = form.nextElementSibling;
        if (alertBox && alertBox.classList.contains('newsletter-status')) {
          alertBox.innerHTML = '<span class="text-success small"><i class="bi bi-check-circle me-1"></i>Thank you for subscribing to Vertex updates!</span>';
          alertBox.classList.remove('d-none');
        }
        form.reset();
      } else if (emailField) {
        emailField.classList.add('is-invalid');
      }
    });
  });

  /* ==========================================================================
     8. QUICK BOOKING MODAL INTERACTION
     ========================================================================== */
  const bookingModal = document.getElementById('bookingModal');
  if (bookingModal) {
    bookingModal.addEventListener('show.bs.modal', (e) => {
      const triggerBtn = e.relatedTarget;
      if (triggerBtn) {
        const className = triggerBtn.getAttribute('data-class-name');
        const disciplineSelect = bookingModal.querySelector('#modalDisciplineSelect');
        if (className && disciplineSelect) {
          for (let option of disciplineSelect.options) {
            if (option.text.toLowerCase().includes(className.toLowerCase())) {
              option.selected = true;
              break;
            }
          }
        }
      }
    });

    const bookingModalForm = document.getElementById('bookingModalForm');
    if (bookingModalForm) {
      bookingModalForm.addEventListener('submit', (e) => {
        e.preventDefault();
        validateForm(bookingModalForm, {
          modalName: { required: true, minLength: 2 },
          modalEmail: { required: true, email: true },
          modalPhone: { required: true },
          modalDiscipline: { required: true },
          modalLevel: { required: true }
        }, () => {
          const statusBox = document.getElementById('bookingModalStatus');
          if (statusBox) {
            statusBox.innerHTML = `
              <div class="alert alert-success d-flex align-items-center gap-2" role="alert">
                <i class="bi bi-check-circle-fill"></i>
                <div>Your class booking request has been confirmed! We will send placement notes to your email.</div>
              </div>`;
            statusBox.classList.remove('d-none');
          }
          bookingModalForm.reset();
        });
      });
    }
  }

  /* ==========================================================================
     9. COUNTDOWN TIMER (coming-soon.html)
     ========================================================================== */
  const countdownEl = document.getElementById('vertexCountdown');
  if (countdownEl) {
    // Set target date 45 days from today
    const targetDate = new Date();
    targetDate.setDate(targetDate.getDate() + 45);

    const updateCountdown = () => {
      const now = new Date().getTime();
      const diff = targetDate.getTime() - now;

      if (diff <= 0) {
        countdownEl.innerHTML = '<div class="h3 text-gold">The Season Has Begun!</div>';
        return;
      }

      const days = Math.floor(diff / (1000 * 60 * 60 * 24));
      const hours = Math.floor((diff % (1000 * 60 * 60 * 24)) / (1000 * 60 * 60));
      const minutes = Math.floor((diff % (1000 * 60 * 60)) / (1000 * 60));
      const seconds = Math.floor((diff % (1000 * 60)) / 1000);

      const dEl = document.getElementById('cdDays');
      const hEl = document.getElementById('cdHours');
      const mEl = document.getElementById('cdMinutes');
      const sEl = document.getElementById('cdSeconds');

      if (dEl) dEl.textContent = String(days).padStart(2, '0');
      if (hEl) hEl.textContent = String(hours).padStart(2, '0');
      if (mEl) mEl.textContent = String(minutes).padStart(2, '0');
      if (sEl) sEl.textContent = String(seconds).padStart(2, '0');
    };

    updateCountdown();
    setInterval(updateCountdown, 1000);
  }

  /* ==========================================================================
     10. GSAP PERFORMANCE ANIMATIONS & SCROLL REVEALS
     ========================================================================== */
  const prefersReducedMotion = window.matchMedia('(prefers-reduced-motion: reduce)').matches;

  if (typeof gsap !== 'undefined' && !prefersReducedMotion) {
    // Hero Entrance
    const heroContent = document.querySelector('.hero-cinematic .hero-content');
    if (heroContent) {
      gsap.from(heroContent.children, {
        duration: 1.1,
        y: 35,
        opacity: 0,
        stagger: 0.15,
        ease: 'power3.out',
        delay: 0.2
      });
    }

    const splitHero = document.querySelector('.hero-split');
    if (splitHero) {
      gsap.from('.split-left > *', {
        duration: 1,
        x: -40,
        opacity: 0,
        stagger: 0.15,
        ease: 'power3.out'
      });
      gsap.from('.split-right', {
        duration: 1.2,
        scale: 0.95,
        opacity: 0,
        ease: 'power2.out',
        delay: 0.3
      });
    }

    // ScrollTrigger reveal animations if plugin is loaded
    if (typeof ScrollTrigger !== 'undefined') {
      gsap.registerPlugin(ScrollTrigger);

      gsap.utils.toArray('.reveal-up').forEach(elem => {
        gsap.from(elem, {
          scrollTrigger: {
            trigger: elem,
            start: 'top 85%',
            toggleActions: 'play none none none'
          },
          duration: 0.8,
          y: 40,
          opacity: 0,
          ease: 'power2.out'
        });
      });

      // Animated Stats Counters
      document.querySelectorAll('.stat-number[data-counter]').forEach(counter => {
        const target = parseInt(counter.getAttribute('data-counter'), 10) || 0;
        const suffix = counter.getAttribute('data-suffix') || '';
        ScrollTrigger.create({
          trigger: counter,
          start: 'top 90%',
          once: true,
          onEnter: () => {
            gsap.to({ val: 0 }, {
              val: target,
              duration: 2,
              ease: 'power2.out',
              onUpdate: function() {
                counter.textContent = Math.floor(this.targets()[0].val) + suffix;
              }
            });
          }
        });
      });
    }
  }

  /* ==========================================================================
     11. STUDENT DASHBOARD INTERACTIONS
     ========================================================================== */
  const initDashboard = () => {
    // 1. Skill Level Slot Filter
    const levelBtns = document.querySelectorAll('[data-dash-filter-level]');
    const slotCards = document.querySelectorAll('.dash-slot-item');

    levelBtns.forEach(btn => {
      btn.addEventListener('click', () => {
        levelBtns.forEach(b => b.classList.remove('active'));
        btn.classList.add('active');

        const level = btn.getAttribute('data-dash-filter-level');
        slotCards.forEach(card => {
          const cardLevel = card.getAttribute('data-level');
          if (level === 'all' || cardLevel === level) {
            card.classList.remove('d-none');
          } else {
            card.classList.add('d-none');
          }
        });
      });
    });

    // 2. Interactive Slot Booking
    const bookSlotBtns = document.querySelectorAll('.btn-book-slot');
    const creditCounters = document.querySelectorAll('.dash-credits-val');
    let currentCredits = 8;

    bookSlotBtns.forEach(btn => {
      btn.addEventListener('click', (e) => {
        e.preventDefault();
        const className = btn.getAttribute('data-class-name') || 'Aerial Session';
        const spotBadge = btn.closest('.slot-card')?.querySelector('.slot-capacity');

        if (btn.classList.contains('btn-booked')) {
          return;
        }

        if (currentCredits > 0) {
          currentCredits--;
          creditCounters.forEach(c => c.textContent = currentCredits);
          
          btn.classList.remove('btn-vertex-primary');
          btn.classList.add('btn-secondary', 'btn-booked');
          btn.innerHTML = '<i class="bi bi-check2-circle"></i> Reserved';

          if (spotBadge) {
            spotBadge.textContent = 'Spot Reserved (You)';
            spotBadge.className = 'slot-capacity badge bg-success';
          }

          // Show floating confirmation alert
          const alertBox = document.getElementById('dashAlert');
          if (alertBox) {
            alertBox.className = 'alert alert-success alert-dismissible fade show mb-4';
            alertBox.innerHTML = `<strong>Spot Confirmed!</strong> You have reserved 1 slot for <strong>${className}</strong>. 1 class credit was deducted. Remaining credits: <strong>${currentCredits}</strong>. <button type="button" class="btn-close" data-bs-dismiss="alert"></button>`;
            alertBox.scrollIntoView({ behavior: 'smooth', block: 'center' });
          }
        } else {
          alert('You have 0 pass credits remaining. Please top up your pass credits in the Payment section below.');
        }
      });
    });

    // 3. Cancel Booked Session
    const cancelBtns = document.querySelectorAll('.btn-cancel-session');
    cancelBtns.forEach(btn => {
      btn.addEventListener('click', (e) => {
        e.preventDefault();
        if (confirm('Are you sure you want to cancel this reservation? 1 credit will be refunded to your account.')) {
          const card = btn.closest('.session-booked-card');
          if (card) {
            card.style.opacity = '0.4';
            card.style.pointerEvents = 'none';
            btn.textContent = 'Cancelled (Refunded)';
          }
          currentCredits++;
          creditCounters.forEach(c => c.textContent = currentCredits);

          const alertBox = document.getElementById('dashAlert');
          if (alertBox) {
            alertBox.className = 'alert alert-info alert-dismissible fade show mb-4';
            alertBox.innerHTML = `<strong>Reservation Cancelled:</strong> 1 class credit was restored to your account. Current balance: <strong>${currentCredits} credits</strong>. <button type="button" class="btn-close" data-bs-dismiss="alert"></button>`;
          }
        }
      });
    });

    // 4. Showcase Proposal Form Submission
    const showcaseForm = document.getElementById('showcaseRegistrationForm');
    if (showcaseForm) {
      showcaseForm.addEventListener('submit', (e) => {
        e.preventDefault();
        const statusBox = document.getElementById('showcaseFormStatus');
        if (statusBox) {
          statusBox.className = 'alert alert-success mt-3';
          statusBox.innerHTML = '<i class="bi bi-check-circle-fill me-2"></i> <strong>Showcase Application Submitted!</strong> Your rehearsal proposal has been sent to Artistic Director Elena Vance for staging review. You will receive an audition rehearsal time by email within 3 business days.';
          showcaseForm.reset();
        }
      });
    }
    // 5. Mobile & Tablet (<= 1024px) Sidebar Drawer Toggle
    const toggleSidebarBtn = document.getElementById('toggleMobileSidebarBtn');
    const closeSidebarBtn = document.getElementById('closeSidebarBtn');
    const dashSidebar = document.getElementById('dashboardSidebar');
    const dashBackdrop = document.getElementById('dashboardBackdrop');

    const openSidebar = () => {
      if (dashSidebar) dashSidebar.classList.add('show');
      if (dashBackdrop) dashBackdrop.classList.add('show');
    };

    const closeSidebar = () => {
      if (dashSidebar) dashSidebar.classList.remove('show');
      if (dashBackdrop) dashBackdrop.classList.remove('show');
    };

    if (toggleSidebarBtn && dashSidebar) {
      toggleSidebarBtn.addEventListener('click', () => {
        if (dashSidebar.classList.contains('show')) {
          closeSidebar();
        } else {
          openSidebar();
        }
      });
    }

    if (closeSidebarBtn) {
      closeSidebarBtn.addEventListener('click', closeSidebar);
    }

    if (dashBackdrop) {
      dashBackdrop.addEventListener('click', closeSidebar);
    }

    // Auto-close sidebar on mobile/tablet after clicking a tab link
    document.querySelectorAll('.dash-side-nav .nav-link').forEach(link => {
      link.addEventListener('click', () => {
        if (window.innerWidth <= 1025 && dashSidebar) {
          closeSidebar();
        }
      });
    });

    // Close on Escape key press
    window.addEventListener('keydown', (e) => {
      if (e.key === 'Escape' && dashSidebar && dashSidebar.classList.contains('show')) {
        closeSidebar();
      }
    });
  };

  initDashboard();
});
