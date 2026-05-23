class ProfileView extends View {
  constructor(container, id = null) {
    super(container, id);
    this.chart = null;
  }

  async render() {
    this.renderSkeleton();

    try {
      const stats = await API.getUserStats();

      // Lock achievements list to display which are locked/unlocked
      const allAchievements = [
        { id: 1, name: window.t('achievement.1.name'), description: window.t('achievement.1.desc'), icon: 'medal' },
        { id: 2, name: window.t('achievement.2.name'), description: window.t('achievement.2.desc'), icon: 'flame' },
        { id: 3, name: window.t('achievement.3.name'), description: window.t('achievement.3.desc'), icon: 'check-circle' },
        { id: 4, name: window.t('achievement.4.name'), description: window.t('achievement.4.desc'), icon: 'award' }
      ];

      const unlockedIds = stats.badges.map(b => b.id);

      this.container.innerHTML = `
        <div style="margin-bottom: 32px;">
          <h1 style="font-family: 'Instrument Serif', Georgia, serif; font-size: 32px; margin-bottom: 8px;">${window.t('profile.title')}</h1>
          <p style="color: var(--text-muted);">${window.t('profile.subtitle')}</p>
        </div>

        <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 24px; align-items: start; margin-bottom: 32px;">
          
          <!-- Edit Profile card -->
          <div class="card" style="margin-bottom: 0;">
            <h2 style="font-family: 'Instrument Serif', Georgia, serif; font-size: 22px; margin-bottom: 16px;">${window.t('profile.settings')}</h2>
            <form id="profile-update-form">
              <div class="form-group">
                <label class="form-label" for="profile-name">${window.t('profile.name')}</label>
                <input type="text" id="profile-name" class="input" value="${App.currentUser.name}" required>
              </div>
              <div class="form-group">
                <label class="form-label" for="profile-email">${window.t('profile.email')}</label>
                <input type="email" id="profile-email" class="input" value="${App.currentUser.email}" required>
              </div>
              <div class="form-group">
                <label class="form-label" for="profile-password">${window.t('profile.password')}</label>
                <input type="password" id="profile-password" class="input" placeholder="••••••••" autocomplete="new-password">
              </div>
              <button type="submit" class="btn btn-primary" style="margin-top: 8px;">${window.t('profile.save')}</button>
            </form>
          </div>

          <!-- Quick Statistics Summary -->
          <div class="card" style="margin-bottom: 0;">
            <h2 style="font-family: 'Instrument Serif', Georgia, serif; font-size: 22px; margin-bottom: 16px;">${window.t('profile.milestones')}</h2>
            
            <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 16px; margin-bottom: 24px;">
              <div style="background-color: var(--surface-2); border-radius: 6px; padding: 12px; text-align: center;">
                <div style="font-size: 28px; font-weight: 700; color: var(--accent);">${stats.xp}</div>
                <div style="font-size: 11px; text-transform: uppercase; font-weight: 700; color: var(--text-muted);">${window.t('ui.total_xp')}</div>
              </div>
              
              <div style="background-color: var(--surface-2); border-radius: 6px; padding: 12px; text-align: center;">
                <div style="font-size: 28px; font-weight: 700; color: var(--gold);">${stats.current_streak}</div>
                <div style="font-size: 11px; text-transform: uppercase; font-weight: 700; color: var(--text-muted);">${window.t('ui.daily_streak')}</div>
              </div>
            </div>

            <!-- Achievements collection list -->
            <div style="font-size: 11px; text-transform: uppercase; font-weight: 700; color: var(--text-muted); margin-bottom: 12px;">${window.t('profile.badges_showcase')}</div>
            <div style="display: flex; flex-direction: column; gap: 10px;">
              ${allAchievements.map(ach => {
                const isUnlocked = unlockedIds.includes(ach.id);
                return `
                  <div style="display: flex; align-items: center; justify-content: space-between; padding: 10px 12px; border-radius: 6px; background-color: ${isUnlocked ? 'rgba(212, 160, 23, 0.08)' : 'var(--surface-2)'}; border: 1px solid ${isUnlocked ? 'rgba(212, 160, 23, 0.15)' : 'transparent'}">
                    <div style="display: flex; align-items: center; gap: 12px;">
                      <i data-lucide="${ach.icon}" style="width: 18px; height: 18px; color: ${isUnlocked ? 'var(--gold)' : 'var(--text-faint)'}; flex-shrink: 0;"></i>
                      <div>
                        <div style="font-weight: 500; font-size: 13px; color: ${isUnlocked ? 'var(--text)' : 'var(--text-muted)'};">${ach.name}</div>
                        <div style="font-size: 11px; color: var(--text-muted);">${ach.description}</div>
                      </div>
                    </div>
                    <span class="badge ${isUnlocked ? 'badge-gold' : 'badge-secondary'}" style="font-size: 9px;">
                      ${isUnlocked ? window.t('profile.unlocked') : window.t('profile.locked')}
                    </span>
                  </div>
                `;
              }).join('')}
            </div>

          </div>
        </div>

        <!-- 30-Day cumulative line chart -->
        <h2 style="font-family: 'Instrument Serif', Georgia, serif; font-size: 24px; margin-bottom: 16px;">${window.t('profile.xp_trend')}</h2>
        <div class="card" style="padding: 24px; margin-bottom: 32px;">
          <div style="height: 250px; position: relative;">
            <canvas id="xp-trend-chart"></canvas>
          </div>
        </div>

        <!-- Notes archive -->
        <h2 style="font-family: 'Instrument Serif', Georgia, serif; font-size: 24px; margin-bottom: 16px;">${window.t('profile.saved_notes', { count: stats.notes.length })}</h2>
        <div style="display: flex; flex-direction: column; gap: 16px;">
          ${stats.notes.length > 0 ? stats.notes.map(note => `
            <div class="card" style="margin-bottom: 0; padding: 16px 20px;">
              <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 10px;">
                <h4 style="margin: 0; font-family: inherit; font-size: 14px; font-weight: 700;">
                  <a href="#/lesson/${note.lesson_id}">${note.lesson_title}</a>
                </h4>
                <span style="font-size: 11px; color: var(--text-muted);">
                  ${new Date(note.updated_at).toLocaleDateString(window.i18n.getLanguage() === 'ru' ? 'ru-RU' : 'en-US', { month: 'short', day: 'numeric', year: 'numeric' })}
                </span>
              </div>
              <p style="font-size: 13px; color: var(--text-muted); line-height: 1.5; margin: 0; white-space: pre-wrap;">${note.content}</p>
            </div>
          `).join('') : `
            <div class="empty-state" style="border: 1px dashed var(--border); border-radius: 8px;">
              <i data-lucide="edit-3"></i>
              <h3>${window.t('profile.no_notes')}</h3>
              <p>${window.t('profile.no_notes_desc')}</p>
            </div>
          `}
        </div>
      `;

      // Update Form Submit Handler
      document.getElementById('profile-update-form').addEventListener('submit', (e) => this.handleProfileUpdate(e));

      // Draw Chart.js Line Graph
      this.drawChart(stats.xp_trend);

      if (window.lucide) window.lucide.createIcons();
    } catch (err) {
      App.showToast(window.t('profile.failed_load'), 'error');
      console.error(err);
    }
  }

  async handleProfileUpdate(e) {
    e.preventDefault();
    const name = document.getElementById('profile-name').value;
    const email = document.getElementById('profile-email').value;
    const password = document.getElementById('profile-password').value;
    const submitBtn = e.target.querySelector('button[type="submit"]');

    try {
      submitBtn.disabled = true;
      submitBtn.textContent = window.t('profile.saving');

      const payload = { name, email };
      if (password) payload.password = password;

      await API.updateProfile(payload);
      
      // Update local state
      App.currentUser.name = name;
      App.currentUser.email = email;
      API.setUser(App.currentUser);
      
      App.showToast(window.t('profile.success'), 'success');
      submitBtn.disabled = false;
      submitBtn.textContent = window.t('profile.save');
    } catch (err) {
      App.showToast(err.message || window.t('profile.failed_update'), 'error');
      submitBtn.disabled = false;
      submitBtn.textContent = window.t('profile.save');
    }
  }

  drawChart(trendData) {
    const canvas = document.getElementById('xp-trend-chart');
    if (!canvas) return;

    const ctx = canvas.getContext('2d');
    
    // Retrieve colors from CSS variables
    const style = getComputedStyle(document.documentElement);
    const accentColor = style.getPropertyValue('--accent').trim();
    const borderVal = style.getPropertyValue('--border').trim();
    const textMuted = style.getPropertyValue('--text-muted').trim();

    // Chart.js Configuration for sleek minimalist line chart
    this.chart = new Chart(ctx, {
      type: 'line',
      data: {
        labels: trendData.labels.map(l => {
          const d = new Date(l);
          return d.toLocaleDateString(window.i18n.getLanguage() === 'ru' ? 'ru-RU' : 'en-US', { month: 'short', day: 'numeric' });
        }),
        datasets: [{
          label: window.t('profile.chart_label'),
          data: trendData.datasets[1].data, // Cumulative XP dataset
          borderColor: accentColor,
          borderWidth: 2,
          pointBackgroundColor: accentColor,
          pointBorderColor: 'transparent',
          pointHoverRadius: 5,
          tension: 0.25,
          fill: false
        }]
      },
      options: {
        responsive: true,
        maintainAspectRatio: false,
        plugins: {
          legend: { display: false }
        },
        scales: {
          x: {
            grid: { display: false },
            ticks: { color: textMuted, font: { family: 'Satoshi', size: 10 } }
          },
          y: {
            border: { dash: [4, 4] },
            grid: { color: borderVal },
            ticks: { color: textMuted, font: { family: 'Satoshi', size: 10 } }
          }
        }
      }
    });
  }

  destroy() {
    if (this.chart) {
      this.chart.destroy();
    }
  }
}
