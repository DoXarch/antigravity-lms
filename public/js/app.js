// Global Application State & Controller
const App = {
  routes: {},
  currentView: null,
  currentUser: null,
  theme: 'dark',

  init() {
    // Check local storage for theme
    const savedTheme = localStorage.getItem('lms_theme') || 'dark';
    this.setTheme(savedTheme);

    // Translate static UI elements
    this.translateStaticUi();

    // Initialize sidebar collapses and focus mode handlers
    this.initLayoutHandlers();

    // Initialize toast container
    this.toastContainer = document.getElementById('toast-container');

    // Register routes
    this.registerRoutes();

    // Check if token exists, verify session, set layout
    this.checkSession().then(() => {
      // Listen for SPA hash changes
      window.addEventListener('hashchange', () => this.handleRouting());
      // Handle initial route
      this.handleRouting();
      // Initialize command palette
      this.initCommandPalette();
    });
  },

  translateStaticUi() {
    document.querySelectorAll('[data-t]').forEach(el => {
      const key = el.getAttribute('data-t');
      if (key) {
        el.textContent = window.t(key);
      }
    });

    const searchInput = document.getElementById('command-search-input');
    if (searchInput) {
      searchInput.placeholder = window.t('ui.search_placeholder');
    }

    const langText = document.getElementById('lang-text');
    if (langText) {
      langText.textContent = window.i18n.getLanguage().toUpperCase();
    }
  },

  async checkSession() {
    const token = API.getToken();
    if (token) {
      try {
        const user = await API.getMe();
        this.currentUser = user;
        this.updateGlobalUserWidgets(user);
        this.toggleLayout(true);
      } catch (err) {
        console.error('Session restore failed:', err);
        API.setToken(null);
        API.setUser(null);
        this.currentUser = null;
        this.toggleLayout(false);
      }
    } else {
      this.toggleLayout(false);
    }
  },

  toggleLayout(isLoggedIn) {
    const appLayout = document.getElementById('app-layout');
    const authLayout = document.getElementById('auth-layout');

    if (isLoggedIn) {
      appLayout.classList.remove('hidden');
      authLayout.classList.add('hidden');
    } else {
      appLayout.classList.add('hidden');
      authLayout.classList.remove('hidden');
    }
  },

  updateGlobalUserWidgets(user) {
    if (!user) return;
    const streakCount = document.getElementById('global-streak-count');
    const xpCount = document.getElementById('global-xp-count');
    
    if (streakCount) streakCount.textContent = user.current_streak || 0;
    if (xpCount) xpCount.textContent = user.xp || 0;
  },

  registerRoutes() {
    // Map URL hashes to View components
    this.routes = {
      '#/login': LoginView,
      '#/register': RegisterView,
      '#/dashboard': DashboardView,
      '#/catalog': CatalogView,
      '#/course': CourseView,   // dynamic e.g. #/course/:id
      '#/lesson': LessonView,   // dynamic e.g. #/lesson/:id
      '#/quiz': QuizView,       // dynamic e.g. #/quiz/:lessonId
      '#/profile': ProfileView,
      '#/leaderboard': LeaderboardView
    };
  },

  handleRouting() {
    const hash = window.location.hash || '#/dashboard';
    
    // Parse dynamic params
    let viewKey = hash;
    let paramId = null;

    if (hash.startsWith('#/course/')) {
      viewKey = '#/course';
      paramId = hash.replace('#/course/', '');
    } else if (hash.startsWith('#/lesson/')) {
      viewKey = '#/lesson';
      paramId = hash.replace('#/lesson/', '');
    } else if (hash.startsWith('#/quiz/')) {
      viewKey = '#/quiz';
      paramId = hash.replace('#/quiz/', '');
    }

    const ViewClass = this.routes[viewKey];

    // Auth gating
    const isAuthRoute = viewKey === '#/login' || viewKey === '#/register';
    if (!API.getToken() && !isAuthRoute) {
      window.location.hash = '#/login';
      return;
    }
    if (API.getToken() && isAuthRoute) {
      window.location.hash = '#/dashboard';
      return;
    }

    if (ViewClass) {
      // Toggle layouts appropriately
      this.toggleLayout(!isAuthRoute);

      // Render view
      const targetContainer = isAuthRoute 
        ? document.getElementById('auth-view') 
        : document.getElementById('app-view');

      // Update sidebar nav active classes
      this.updateActiveNav(viewKey);

      // Reset smooth animations
      targetContainer.classList.remove('animate-fade-slide');
      void targetContainer.offsetWidth; // trigger reflow
      targetContainer.classList.add('animate-fade-slide');

      // Clean up previous view if applicable
      if (this.currentView && typeof this.currentView.destroy === 'function') {
        this.currentView.destroy();
      }

      // Instantiate and render new view
      this.currentView = new ViewClass(targetContainer, paramId);
      this.currentView.render();
    } else {
      // Fallback
      window.location.hash = '#/dashboard';
    }
  },

  updateActiveNav(viewKey) {
    // Clear previous active states
    document.querySelectorAll('.nav-item').forEach(item => item.classList.remove('active'));
    
    // Map view to nav ID
    let navId = null;
    if (viewKey === '#/dashboard') navId = 'nav-dashboard';
    else if (viewKey === '#/catalog' || viewKey === '#/course' || viewKey === '#/lesson' || viewKey === '#/quiz') navId = 'nav-catalog';
    else if (viewKey === '#/leaderboard') navId = 'nav-leaderboard';
    else if (viewKey === '#/profile') navId = 'nav-profile';

    if (navId) {
      const activeNav = document.getElementById(navId);
      if (activeNav) activeNav.classList.add('active');
    }
  },

  setTheme(theme) {
    this.theme = theme;
    document.documentElement.setAttribute('data-theme', theme);
    localStorage.setItem('lms_theme', theme);
    
    // Update icons or styles if necessary
    if (window.lucide) {
      window.lucide.createIcons();
    }
  },

  showToast(message, type = 'success', duration = 4000) {
    const toast = document.createElement('div');
    toast.className = `toast toast-${type}`;
    
    let iconName = 'check-circle';
    if (type === 'error') iconName = 'alert-circle';
    else if (type === 'xp') iconName = 'award';
    else if (type === 'achievement') iconName = 'medal';

    toast.innerHTML = `
      <i data-lucide="${iconName}"></i>
      <div>${message}</div>
    `;

    this.toastContainer.appendChild(toast);
    
    if (window.lucide) {
      window.lucide.createIcons();
    }

    // Slide in
    setTimeout(() => toast.classList.add('show'), 50);

    // Fade out and remove
    setTimeout(() => {
      toast.classList.remove('show');
      setTimeout(() => toast.remove(), 300);
    }, duration);
  },

  initLayoutHandlers() {
    // Theme toggle
    const themeBtn = document.getElementById('theme-toggle');
    if (themeBtn) {
      themeBtn.addEventListener('click', () => {
        const nextTheme = this.theme === 'dark' ? 'light' : 'dark';
        this.setTheme(nextTheme);
      });
    }

    // Language toggle
    const langBtn = document.getElementById('lang-toggle');
    if (langBtn) {
      langBtn.addEventListener('click', () => {
        const currentLang = window.i18n.getLanguage();
        const nextLang = currentLang === 'en' ? 'ru' : 'en';
        window.i18n.setLanguage(nextLang);
        this.translateStaticUi();
        
        // Rerender current view
        if (this.currentView) {
          this.currentView.render();
        }
      });
    }

    // Logout
    const logoutBtn = document.getElementById('logout-btn');
    if (logoutBtn) {
      logoutBtn.addEventListener('click', () => {
        API.setToken(null);
        API.setUser(null);
        this.currentUser = null;
        this.toggleLayout(false);
        window.location.hash = '#/login';
      });
    }

    // Sidebar collapse
    const collapseBtn = document.getElementById('collapse-sidebar-btn');
    if (collapseBtn) {
      collapseBtn.addEventListener('click', () => {
        document.body.classList.toggle('sidebar-collapsed');
      });
    }

    // Focus mode toggle
    const focusBtn = document.getElementById('focus-mode-toggle');
    if (focusBtn) {
      focusBtn.addEventListener('click', () => this.toggleFocusMode());
    }

    // Keyboard shortcut for Focus Mode (Cmd+Shift+F or Ctrl+Shift+F)
    window.addEventListener('keydown', (e) => {
      if ((e.metaKey || e.ctrlKey) && e.shiftKey && e.key.toLowerCase() === 'f') {
        e.preventDefault();
        this.toggleFocusMode();
      }
    });
  },

  toggleFocusMode() {
    document.body.classList.toggle('focus-mode');
    const isFocus = document.body.classList.contains('focus-mode');
    const btn = document.getElementById('focus-mode-toggle');
    if (btn) {
      const labelKey = isFocus ? 'ui.exit_focus' : 'ui.focus_mode';
      btn.querySelector('span').textContent = window.t(labelKey);
      const icon = btn.querySelector('i');
      icon.setAttribute('data-lucide', isFocus ? 'eye-off' : 'eye');
      if (window.lucide) window.lucide.createIcons();
    }
    
    const msg = isFocus 
      ? (window.i18n.getLanguage() === 'ru' ? 'Режим фокуса включен. Нажмите Esc для выхода.' : 'Focus Mode Enabled. Esc to exit.')
      : (window.i18n.getLanguage() === 'ru' ? 'Режим фокуса выключен.' : 'Focus Mode Disabled.');
    this.showToast(msg, 'success');
  },

  // CMD+K Search Palette
  async initCommandPalette() {
    const palette = document.getElementById('command-palette');
    const searchInput = document.getElementById('command-search-input');
    const resultsContainer = document.getElementById('command-results');
    const trigger = document.getElementById('cmd-palette-trigger');
    
    if (!palette) return;

    let searchItems = [];

    const openPalette = async () => {
      palette.classList.remove('hidden');
      searchInput.value = '';
      searchInput.focus();

      // Dynamically load localized global commands
      const globalCommands = [
        { title: window.t('cmd.dashboard.title'), subtitle: window.t('cmd.dashboard.subtitle'), type: window.t('cmd.type.view'), hash: '#/dashboard', icon: 'layout-dashboard' },
        { title: window.t('cmd.catalog.title'), subtitle: window.t('cmd.catalog.subtitle'), type: window.t('cmd.type.view'), hash: '#/catalog', icon: 'book-open' },
        { title: window.t('cmd.leaderboard.title'), subtitle: window.t('cmd.leaderboard.subtitle'), type: window.t('cmd.type.view'), hash: '#/leaderboard', icon: 'trophy' },
        { title: window.t('cmd.profile.title'), subtitle: window.t('cmd.profile.subtitle'), type: window.t('cmd.type.view'), hash: '#/profile', icon: 'user' },
        { title: window.t('cmd.theme.title'), subtitle: window.t('cmd.theme.subtitle'), type: window.t('cmd.type.action'), action: 'toggle-theme', icon: 'sun' },
        { title: window.t('cmd.focus.title'), subtitle: window.t('cmd.focus.subtitle'), type: window.t('cmd.type.action'), action: 'toggle-focus', icon: 'eye' }
      ];
      
      // Index courses and lessons dynamically
      try {
        const courses = await API.getCourses();
        const courseItems = courses.map(c => ({
          title: c.title,
          subtitle: `${window.t('cmd.difficulty')}: ${c.difficulty} | ${window.t('cmd.category')}: ${c.category}`,
          type: window.t('cmd.type.course'),
          hash: `#/course/${c.id}`,
          icon: 'book'
        }));

        searchItems = [...globalCommands, ...courseItems];
        renderResults('');
      } catch (err) {
        searchItems = [...globalCommands];
        renderResults('');
      }
    };

    const closePalette = () => {
      palette.classList.add('hidden');
    };

    const renderResults = (query) => {
      resultsContainer.innerHTML = '';
      const filterQuery = query.toLowerCase();
      
      const filtered = searchItems.filter(item => 
        item.title.toLowerCase().includes(filterQuery) || 
        item.subtitle.toLowerCase().includes(filterQuery) ||
        item.type.toLowerCase().includes(filterQuery)
      );

      if (filtered.length === 0) {
        resultsContainer.innerHTML = `
          <div class="empty-state">
            <i data-lucide="search"></i>
            <h3>${window.t('cmd.no_matched')}</h3>
            <p>${window.t('cmd.try_another')}</p>
          </div>
        `;
        if (window.lucide) window.lucide.createIcons();
        return;
      }

      filtered.forEach((item, index) => {
        const div = document.createElement('div');
        div.className = `command-item ${index === 0 ? 'selected' : ''}`;
        div.dataset.index = index;
        div.innerHTML = `
          <div class="command-item-left">
            <i data-lucide="${item.icon}"></i>
            <div>
              <div style="font-weight: 500; color: var(--text);">${item.title}</div>
              <div style="font-size: 11px;">${item.subtitle}</div>
            </div>
          </div>
          <span class="command-item-type">${item.type}</span>
        `;
        
        div.addEventListener('click', () => triggerItem(item));
        resultsContainer.appendChild(div);
      });

      if (window.lucide) window.lucide.createIcons();
    };

    const triggerItem = (item) => {
      closePalette();
      if (item.hash) {
        window.location.hash = item.hash;
      } else if (item.action === 'toggle-theme') {
        const nextTheme = this.theme === 'dark' ? 'light' : 'dark';
        this.setTheme(nextTheme);
      } else if (item.action === 'toggle-focus') {
        this.toggleFocusMode();
      }
    };

    // Keyboard Listeners
    window.addEventListener('keydown', (e) => {
      if ((e.metaKey || e.ctrlKey) && e.key.toLowerCase() === 'k') {
        e.preventDefault();
        openPalette();
      }
      if (e.key === 'Escape') {
        closePalette();
        if (document.body.classList.contains('focus-mode')) {
          this.toggleFocusMode();
        }
      }
    });

    trigger.addEventListener('click', openPalette);
    
    // Close on click outside modal
    palette.addEventListener('click', (e) => {
      if (e.target === palette) closePalette();
    });

    searchInput.addEventListener('input', (e) => renderResults(e.target.value));

    // Handle key navigation inside palette
    searchInput.addEventListener('keydown', (e) => {
      const items = resultsContainer.querySelectorAll('.command-item');
      if (items.length === 0) return;

      let selectedIndex = Array.from(items).findIndex(el => el.classList.contains('selected'));

      if (e.key === 'ArrowDown') {
        e.preventDefault();
        items[selectedIndex].classList.remove('selected');
        selectedIndex = (selectedIndex + 1) % items.length;
        items[selectedIndex].classList.add('selected');
        items[selectedIndex].scrollIntoView({ block: 'nearest' });
      } else if (e.key === 'ArrowUp') {
        e.preventDefault();
        items[selectedIndex].classList.remove('selected');
        selectedIndex = (selectedIndex - 1 + items.length) % items.length;
        items[selectedIndex].classList.add('selected');
        items[selectedIndex].scrollIntoView({ block: 'nearest' });
      } else if (e.key === 'Enter') {
        e.preventDefault();
        const selectedEl = items[selectedIndex];
        if (selectedEl) {
          const index = parseInt(selectedEl.dataset.index);
          const filterQuery = searchInput.value.toLowerCase();
          const filtered = searchItems.filter(item => 
            item.title.toLowerCase().includes(filterQuery) || 
            item.subtitle.toLowerCase().includes(filterQuery) ||
            item.type.toLowerCase().includes(filterQuery)
          );
          if (filtered[index]) triggerItem(filtered[index]);
        }
      }
    });
  }
};

// Base class for Views
class View {
  constructor(container, id = null) {
    this.container = container;
    this.id = id;
  }

  renderSkeleton() {
    this.container.innerHTML = `
      <div class="skeleton-title skeleton"></div>
      <div class="skeleton-card skeleton" style="height: 200px;"></div>
      <div class="skeleton-card skeleton"></div>
      <div class="skeleton-card skeleton"></div>
    `;
  }

  render() {
    this.container.innerHTML = 'Rendering view...';
  }

  destroy() {
    // Optional teardown
  }
}

// Global bootstrap
window.addEventListener('load', () => App.init());
