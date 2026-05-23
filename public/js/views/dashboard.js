class DashboardView extends View {
  async render() {
    this.renderSkeleton();

    try {
      // Load both stats and courses simultaneously
      const [stats, courses] = await Promise.all([
        API.getUserStats(),
        API.getCourses()
      ]);

      // Filter to courses that are in progress (progress_percent > 0 and < 100) or just active courses
      const activeCourses = courses.filter(c => c.progress_percent > 0);
      const completedCourses = courses.filter(c => c.progress_percent === 100);

      let activeCoursesHtml = '';
      if (activeCourses.length === 0) {
        activeCoursesHtml = `
          <div class="empty-state" style="padding: 24px; border: 1px dashed var(--border); border-radius: 8px;">
            <i data-lucide="compass"></i>
            <h3>${window.t('dashboard.no_active')}</h3>
            <p>${window.t('dashboard.no_active_desc')}</p>
            <a href="#/catalog" class="btn btn-primary" style="margin-top: 12px;">${window.t('dashboard.browse_catalog')}</a>
          </div>
        `;
      } else {
        activeCoursesHtml = activeCourses.map(course => `
          <div class="card" style="display: flex; justify-content: space-between; align-items: center; gap: 20px; padding: 20px; margin-bottom: 12px;">
            <div style="flex: 1;">
              <span class="badge badge-secondary" style="margin-bottom: 8px;">${course.category}</span>
              <h3 style="margin-bottom: 6px; font-family: 'Instrument Serif', Georgia, serif; font-size: 20px; font-weight: normal;">
                <a href="#/course/${course.id}">${course.title}</a>
              </h3>
              <div style="font-size: 12px; color: var(--text-muted); display: flex; gap: 12px; align-items: center;">
                <span>${course.completed_lessons}/${course.total_lessons} ${window.t('dashboard.lessons')}</span>
                <span>•</span>
                <span>${course.progress_percent}% ${window.t('dashboard.complete')}</span>
              </div>
            </div>
            
            <!-- Animated SVG progress ring -->
            <div style="position: relative; width: 50px; height: 50px;">
              <svg class="progress-ring" width="50" height="50">
                <circle class="progress-ring-circle" stroke-width="3" fill="transparent" r="20" cx="25" cy="25"/>
                <circle class="progress-ring-circle progress-ring-circle-fill" stroke-width="3" fill="transparent" r="20" cx="25" cy="25"
                  style="stroke-dasharray: 125.6; stroke-dashoffset: ${125.6 - (125.6 * course.progress_percent) / 100};"/>
              </svg>
              <div style="position: absolute; top: 0; left: 0; width: 50px; height: 50px; display: flex; align-items: center; justify-content: center; font-size: 11px; font-weight: 700; color: var(--text);">
                ${course.progress_percent}%
              </div>
            </div>
          </div>
        `).join('');
      }

      this.container.innerHTML = `
        <div style="margin-bottom: 32px;">
          <h1 style="font-family: 'Instrument Serif', Georgia, serif; font-size: 32px; margin-bottom: 8px;">${window.t('dashboard.welcome', { name: App.currentUser.name })}</h1>
          <p style="color: var(--text-muted);">${window.t('dashboard.keep_learning')}</p>
        </div>

        <!-- Quick Stats Widgets Grid -->
        <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 16px; margin-bottom: 32px;">
          
          <div class="card" style="padding: 16px; display: flex; align-items: center; gap: 16px; margin-bottom: 0;">
            <div style="background-color: rgba(212, 160, 23, 0.15); color: var(--gold); border-radius: 8px; width: 44px; height: 44px; display: flex; align-items: center; justify-content: center;">
              <i data-lucide="award" style="width: 24px; height: 24px;"></i>
            </div>
            <div>
              <div style="font-size: 11px; text-transform: uppercase; font-weight: 700; color: var(--text-muted);">${window.t('dashboard.xp_total')}</div>
              <div style="font-size: 20px; font-weight: 700;">${stats.xp} <span style="font-size: 12px; color: var(--text-muted); font-weight: normal;">XP</span></div>
            </div>
          </div>

          <div class="card" style="padding: 16px; display: flex; align-items: center; gap: 16px; margin-bottom: 0;">
            <div style="background-color: rgba(79, 152, 163, 0.15); color: var(--accent); border-radius: 8px; width: 44px; height: 44px; display: flex; align-items: center; justify-content: center;">
              <i data-lucide="shield" style="width: 24px; height: 24px;"></i>
            </div>
            <div>
              <div style="font-size: 11px; text-transform: uppercase; font-weight: 700; color: var(--text-muted);">${window.t('dashboard.current_rank')}</div>
              <div style="font-size: 18px; font-weight: 700;">${stats.level}</div>
            </div>
          </div>

          <div class="card" style="padding: 16px; display: flex; align-items: center; gap: 16px; margin-bottom: 0;">
            <div style="background-color: rgba(212, 160, 23, 0.15); color: var(--gold); border-radius: 8px; width: 44px; height: 44px; display: flex; align-items: center; justify-content: center;">
              <i data-lucide="flame" style="width: 24px; height: 24px; fill: var(--gold);"></i>
            </div>
            <div>
              <div style="font-size: 11px; text-transform: uppercase; font-weight: 700; color: var(--text-muted);">${window.t('dashboard.study_streak')}</div>
              <div style="font-size: 20px; font-weight: 700;">${stats.current_streak} <span style="font-size: 12px; color: var(--text-muted); font-weight: normal;">${window.t('dashboard.days')}</span></div>
            </div>
          </div>

          <div class="card" style="padding: 16px; display: flex; align-items: center; gap: 16px; margin-bottom: 0;">
            <div style="background-color: rgba(90, 158, 90, 0.15); color: var(--success); border-radius: 8px; width: 44px; height: 44px; display: flex; align-items: center; justify-content: center;">
              <i data-lucide="check-circle" style="width: 24px; height: 24px;"></i>
            </div>
            <div>
              <div style="font-size: 11px; text-transform: uppercase; font-weight: 700; color: var(--text-muted);">${window.t('dashboard.finished')}</div>
              <div style="font-size: 20px; font-weight: 700;">${completedCourses.length} <span style="font-size: 12px; color: var(--text-muted); font-weight: normal;">${window.t('dashboard.courses')}</span></div>
            </div>
          </div>

        </div>

        <div style="display: grid; grid-template-columns: 2fr 1fr; gap: 24px; align-items: start;">
          <div>
            <h2 style="font-family: 'Instrument Serif', Georgia, serif; font-size: 24px; margin-bottom: 16px;">${window.t('dashboard.active_courses')}</h2>
            <div class="active-courses-list">
              ${activeCoursesHtml}
            </div>
          </div>

          <div>
            <h2 style="font-family: 'Instrument Serif', Georgia, serif; font-size: 24px; margin-bottom: 16px;">${window.t('dashboard.streak_calendar')}</h2>
            <div class="card" style="padding: 16px;">
              <div style="font-size: 12px; color: var(--text-muted); display: flex; justify-content: space-between; margin-bottom: 12px;">
                <span>${window.t('dashboard.activity_weeks')}</span>
                <span id="heatmap-legend" style="display: flex; gap: 4px; align-items: center;">
                  <span class="heatmap-cell" style="width:8px; height:8px;" data-count="0"></span>
                  <span class="heatmap-cell" style="width:8px; height:8px;" data-count="1"></span>
                  <span class="heatmap-cell" style="width:8px; height:8px;" data-count="2"></span>
                  <span class="heatmap-cell" style="width:8px; height:8px;" data-count="3"></span>
                  <span class="heatmap-cell" style="width:8px; height:8px;" data-count="4+"></span>
                </span>
              </div>
              
              <div class="heatmap-container">
                <div class="heatmap-grid" id="heatmap-grid">
                  <!-- Generated Heatmap Cells -->
                </div>
              </div>
            </div>

            <!-- Recent Badges Widget -->
            <h2 style="font-family: 'Instrument Serif', Georgia, serif; font-size: 24px; margin-bottom: 16px; margin-top: 24px;">${window.t('dashboard.achievements')}</h2>
            <div class="card" style="padding: 16px;">
              <div style="display: flex; flex-wrap: wrap; gap: 8px;" id="dashboard-badges-list">
                ${stats.badges.length > 0 ? stats.badges.slice(0, 3).map(b => `
                  <div class="badge badge-gold" title="${b.description}" style="display: flex; gap: 6px; padding: 6px 12px; font-size: 11px;">
                    <i data-lucide="${b.icon || 'medal'}" style="width: 13px; height: 13px;"></i>
                    <span>${b.name}</span>
                  </div>
                `).join('') : `<div style="font-size:12px; color:var(--text-muted);">${window.t('dashboard.no_badges')}</div>`}
              </div>
              ${stats.badges.length > 3 ? `<div style="font-size: 12px; color: var(--accent); margin-top: 12px; text-align: right;"><a href="#/profile">${window.t('dashboard.view_all_badges', { count: stats.badges.length })}</a></div>` : ''}
            </div>
          </div>
        </div>
      `;

      // Generate Heatmap cells
      this.generateHeatmap(stats.heatmap);

      if (window.lucide) window.lucide.createIcons();
    } catch (err) {
      App.showToast(window.t('dashboard.failed_load'), 'error');
      console.error(err);
    }
  }

  generateHeatmap(heatmapData) {
    const grid = document.getElementById('heatmap-grid');
    if (!grid) return;

    // We want 12 weeks of data (84 days) ending today
    const cells = [];
    const today = new Date();
    
    // Find the Sunday 11 weeks ago to start the grid perfectly
    const startDate = new Date();
    startDate.setDate(today.getDate() - 83); // 84 days total
    const startDay = startDate.getDay();
    startDate.setDate(startDate.getDate() - startDay); // Shift to nearest preceding Sunday

    const totalDays = 84 + startDay; // include shift

    for (let i = 0; i < totalDays; i++) {
      const current = new Date(startDate);
      current.setDate(startDate.getDate() + i);

      const dateStr = current.toISOString().split('T')[0];
      const count = heatmapData[dateStr] || 0;

      let dataCount = "0";
      if (count === 1) dataCount = "1";
      else if (count === 2) dataCount = "2";
      else if (count === 3) dataCount = "3";
      else if (count >= 4) dataCount = "4+";

      // Formatted tooltip
      const formattedDate = current.toLocaleDateString(undefined, { month: 'short', day: 'numeric', year: 'numeric' });
      const tooltip = window.i18n.getLanguage() === 'ru'
        ? `Активность: ${count} на ${formattedDate}`
        : `${count} activity unit${count === 1 ? '' : 's'} on ${formattedDate}`;

      const cell = document.createElement('span');
      cell.className = 'heatmap-cell';
      cell.setAttribute('data-count', dataCount);
      cell.title = tooltip;
      
      cells.push(cell);
    }

    // Append cells to grid
    cells.forEach(c => grid.appendChild(c));
  }
}
