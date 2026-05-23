class CatalogView extends View {
  constructor(container, id = null) {
    super(container, id);
    this.courses = [];
    this.activeCategory = 'All';
    this.activeDifficulty = 'All';
  }

  async render() {
    this.renderSkeleton();

    try {
      this.courses = await API.getCourses();
      this.renderContent();
    } catch (err) {
      App.showToast(window.t('catalog.failed_load'), 'error');
      console.error(err);
    }
  }

  renderContent() {
    // Unique categories and difficulties from loaded courses
    const categories = ['All', ...new Set(this.courses.map(c => c.category))];
    const difficulties = ['All', ...new Set(this.courses.map(c => c.difficulty))];

    // Ensure active filters exist in current lists, otherwise reset to 'All'
    if (!categories.includes(this.activeCategory)) {
      this.activeCategory = 'All';
    }
    if (!difficulties.includes(this.activeDifficulty)) {
      this.activeDifficulty = 'All';
    }

    this.container.innerHTML = `
      <div style="margin-bottom: 32px;">
        <h1 style="font-family: 'Instrument Serif', Georgia, serif; font-size: 32px; margin-bottom: 8px;">${t('catalog.title')}</h1>
        <p style="color: var(--text-muted);">${t('catalog.subtitle')}</p>
      </div>

      <!-- Filter Controls Grid -->
      <div class="card" style="padding: 16px; margin-bottom: 32px; display: flex; flex-wrap: wrap; gap: 20px; align-items: center; justify-content: space-between;">
        
        <!-- Categories Filters -->
        <div>
          <div class="form-label" style="margin-bottom: 8px;">${t('course.category')}</div>
          <div style="display: flex; flex-wrap: wrap; gap: 6px;" id="category-filters-container">
            ${categories.map(cat => `
              <button class="btn btn-secondary filter-btn-cat ${this.activeCategory === cat ? 'btn-primary' : ''}" 
                data-category="${cat}" style="padding: 6px 12px; font-size: 12px;">
                ${cat === 'All' ? t('ui.all') : cat}
              </button>
            `).join('')}
          </div>
        </div>

        <!-- Difficulty Filters -->
        <div>
          <div class="form-label" style="margin-bottom: 8px;">${t('course.difficulty')}</div>
          <div style="display: flex; gap: 6px;" id="difficulty-filters-container">
            ${difficulties.map(diff => `
              <button class="btn btn-secondary filter-btn-diff ${this.activeDifficulty === diff ? 'btn-primary' : ''}" 
                data-difficulty="${diff}" style="padding: 6px 12px; font-size: 12px;">
                ${diff === 'All' ? t('ui.all') : diff}
              </button>
            `).join('')}
          </div>
        </div>

      </div>

      <!-- Courses List Grid -->
      <div id="catalog-courses-grid" style="display: grid; grid-template-columns: repeat(auto-fill, minmax(350px, 1fr)); gap: 24px;">
        <!-- Course Cards will load here -->
      </div>
    `;

    // Event listeners
    document.getElementById('category-filters-container').addEventListener('click', (e) => {
      const btn = e.target.closest('.filter-btn-cat');
      if (!btn) return;
      this.activeCategory = btn.dataset.category;
      this.updateFilters();
    });

    document.getElementById('difficulty-filters-container').addEventListener('click', (e) => {
      const btn = e.target.closest('.filter-btn-diff');
      if (!btn) return;
      this.activeDifficulty = btn.dataset.difficulty;
      this.updateFilters();
    });

    this.filterCourses();
  }

  updateFilters() {
    // Re-render only buttons active state
    document.querySelectorAll('.filter-btn-cat').forEach(btn => {
      btn.className = `btn filter-btn-cat ${btn.dataset.category === this.activeCategory ? 'btn-primary' : 'btn-secondary'}`;
    });
    document.querySelectorAll('.filter-btn-diff').forEach(btn => {
      btn.className = `btn filter-btn-diff ${btn.dataset.difficulty === this.activeDifficulty ? 'btn-primary' : 'btn-secondary'}`;
    });

    this.filterCourses();
  }

  filterCourses() {
    const grid = document.getElementById('catalog-courses-grid');
    if (!grid) return;

    const filtered = this.courses.filter(course => {
      const matchCat = this.activeCategory === 'All' || course.category === this.activeCategory;
      const matchDiff = this.activeDifficulty === 'All' || course.difficulty === this.activeDifficulty;
      return matchCat && matchDiff;
    });

    if (filtered.length === 0) {
      grid.innerHTML = `
        <div class="empty-state" style="grid-column: 1 / -1; width: 100%;">
          <i data-lucide="info"></i>
          <h3>${t('catalog.no_courses')}</h3>
          <p>${t('catalog.no_courses_desc')}</p>
        </div>
      `;
      if (window.lucide) window.lucide.createIcons();
      return;
    }

    grid.innerHTML = filtered.map(course => {
      const isCompleted = course.progress_percent === 100;
      const isStarted = course.progress_percent > 0;
      
      let actionLabel = t('catalog.start_learning');
      if (isCompleted) actionLabel = t('catalog.completed');
      else if (isStarted) actionLabel = t('catalog.continue');

      return `
        <div class="card animate-fade-slide" style="margin-bottom: 0; display: flex; flex-direction: column; justify-content: space-between; height: 100%;">
          <div>
            <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 12px;">
              <span class="badge badge-secondary">${course.category}</span>
              <span style="font-size: 11px; font-weight: 700; color: var(--text-muted); text-transform: uppercase;">
                ${course.difficulty}
              </span>
            </div>
            
            <h2 style="font-family: 'Instrument Serif', Georgia, serif; font-size: 24px; font-weight: normal; margin-bottom: 12px; line-height: 1.3;">
              <a href="#/course/${course.id}">${course.title}</a>
            </h2>
            
            <p style="font-size: 13px; color: var(--text-muted); margin-bottom: 20px; line-height: 1.6;">
              ${course.description}
            </p>
          </div>

          <div>
            <!-- Progress details if started -->
            ${isStarted ? `
              <div style="font-size: 11px; font-weight: 700; color: var(--text-muted); display: flex; justify-content: space-between; align-items: center; margin-bottom: 6px;">
                <span>${t('ui.progress')}</span>
                <span style="color: var(--text);">${course.progress_percent}%</span>
              </div>
              <div class="progress-bar-container" style="margin-bottom: 16px;">
                <div class="progress-bar-fill" style="width: ${course.progress_percent}%;"></div>
              </div>
            ` : ''}

            <div class="card-footer" style="border: none; padding: 0; margin: 0; display: flex; justify-content: space-between; align-items: center;">
              <span style="font-size: 12px; color: var(--text-muted); display: inline-flex; align-items: center; gap: 4px;">
                <i data-lucide="clock" style="width: 14px; height: 14px;"></i>
                ${Math.round(course.duration_minutes / 60)} ${t('ui.hrs')}
              </span>
              <a href="#/course/${course.id}" class="btn ${isCompleted ? 'btn-secondary' : 'btn-primary'}" style="font-size: 12px; padding: 6px 12px;">
                ${actionLabel}
              </a>
            </div>
          </div>
        </div>
      `;
    }).join('');

    if (window.lucide) window.lucide.createIcons();
  }
}
