class LeaderboardView extends View {
  async render() {
    this.renderSkeleton();

    try {
      const leaderboard = await API.getLeaderboard();

      this.container.innerHTML = `
        <div style="margin-bottom: 32px;">
          <h1 style="font-family: 'Instrument Serif', Georgia, serif; font-size: 32px; margin-bottom: 8px;">${window.t('leaderboard.title')}</h1>
          <p style="color: var(--text-muted);">${window.t('leaderboard.subtitle')}</p>
        </div>

        <!-- Leaderboard Table card -->
        <div class="card" style="padding: 0; overflow: hidden;">
          <table class="leaderboard-table">
            <thead>
              <tr>
                <th>${window.t('leaderboard.rank')}</th>
                <th>${window.t('leaderboard.user')}</th>
                <th>${window.t('leaderboard.badge')}</th>
                <th>${window.t('leaderboard.streak')}</th>
                <th style="text-align: right;">${window.t('leaderboard.xp')}</th>
              </tr>
            </thead>
            <tbody>
              ${leaderboard.map((user, index) => {
                const rank = index + 1;
                const isCurrentUser = user.id === App.currentUser.id;

                let rankIcon = '';
                if (rank === 1) rankIcon = '🥇';
                else if (rank === 2) rankIcon = '🥈';
                else if (rank === 3) rankIcon = '🥉';

                return `
                  <tr class="leaderboard-row" style="${isCurrentUser ? 'background-color: rgba(79, 152, 163, 0.08); font-weight: 700;' : ''}">
                    <td class="leaderboard-rank rank-${rank}">
                      ${rankIcon ? `${rankIcon} ` : `${rank}`}
                    </td>
                    <td>
                      <div style="display: flex; align-items: center; gap: 10px;">
                        <!-- Mock Letter Avatar -->
                        <div style="background-color: var(--surface-2); border: 1px solid var(--border); border-radius: 50%; width: 28px; height: 28px; display: flex; align-items: center; justify-content: center; font-size: 11px; font-weight: 700; color: var(--accent);">
                          ${user.name.charAt(0).toUpperCase()}
                        </div>
                        <div>
                          <span>${user.name}</span>
                          ${isCurrentUser ? ` <span style="font-size: 10px; color: var(--accent);">${window.t('leaderboard.you')}</span>` : ''}
                        </div>
                      </div>
                    </td>
                    <td>
                      <span class="badge ${rank <= 3 ? 'badge-gold' : 'badge-secondary'}" style="font-size: 9px; padding: 2px 6px;">
                        ${user.level}
                      </span>
                    </td>
                    <td>
                      <div style="display: flex; align-items: center; gap: 4px; font-size: 12px;">
                        <i data-lucide="flame" style="width: 14px; height: 14px; color: var(--gold); fill: var(--gold);"></i>
                        <span>${window.t('leaderboard.days_count', { count: user.current_streak })}</span>
                      </div>
                    </td>
                    <td style="text-align: right; font-weight: 700; color: var(--accent);">
                      ${user.xp} <span style="font-size: 11px; color: var(--text-muted); font-weight: normal;">${window.t('leaderboard.xp_unit')}</span>
                    </td>
                  </tr>
                `;
              }).join('')}
            </tbody>
          </table>
        </div>
      `;

      if (window.lucide) window.lucide.createIcons();
    } catch (err) {
      App.showToast(window.t('leaderboard.failed_load'), 'error');
      console.error(err);
    }
  }
}

