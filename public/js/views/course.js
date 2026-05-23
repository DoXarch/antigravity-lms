class CourseView extends View {
  async render() {
    this.renderSkeleton();

    try {
      const [course, progress] = await Promise.all([
        API.getCourse(this.id),
        API.getCourseProgress(this.id)
      ]);

      const isCompleted = progress.progress_percent === 100;

      this.container.innerHTML = `
        <!-- Breadcrumb navigation -->
        <div style="margin-bottom: 24px; font-size: 13px;">
          <a href="#/catalog" style="color: var(--text-muted); display: inline-flex; align-items: center; gap: 4px;">
            <i data-lucide="chevron-left" style="width: 14px; height: 14px;"></i> ${t('ui.back_to_catalog')}
          </a>
        </div>

        <!-- Course Header Summary Card -->
        <div class="card" style="padding: 24px; display: flex; flex-wrap: wrap; gap: 32px; justify-content: space-between; align-items: center; margin-bottom: 32px;">
          <div style="flex: 1; min-width: 250px;">
            <div style="display: flex; gap: 8px; align-items: center; margin-bottom: 12px;">
              <span class="badge badge-secondary">${course.category}</span>
              <span class="badge badge-secondary">${course.difficulty}</span>
              ${isCompleted ? `<span class="badge badge-success">${t('catalog.completed')}</span>` : ''}
            </div>
            
            <h1 style="font-family: 'Instrument Serif', Georgia, serif; font-size: 32px; margin-bottom: 12px; line-height: 1.2;">
              ${course.title}
            </h1>
            
            <p style="color: var(--text-muted); font-size: 14px; line-height: 1.6; margin-bottom: 0;">
              ${course.description}
            </p>
          </div>

          <!-- Large Progress Ring widget -->
          <div style="display: flex; flex-direction: column; align-items: center; gap: 10px; width: 140px;">
            <div style="position: relative; width: 100px; height: 100px;">
              <svg class="progress-ring" width="100" height="100">
                <circle class="progress-ring-circle" stroke-width="4" fill="transparent" r="45" cx="50" cy="50"/>
                <circle class="progress-ring-circle progress-ring-circle-fill" stroke-width="4" fill="transparent" r="45" cx="50" cy="50"
                  style="stroke-dasharray: 282.7; stroke-dashoffset: ${282.7 - (282.7 * progress.progress_percent) / 100};"/>
              </svg>
              <div style="position: absolute; top: 0; left: 0; width: 100px; height: 100px; display: flex; align-items: center; justify-content: center; font-size: 18px; font-weight: 700;">
                ${progress.progress_percent}%
              </div>
            </div>
            <div style="text-align: center;">
              <div style="font-size: 13px; font-weight: 700;">${progress.completed_lessons} / ${progress.total_lessons} ${t('ui.done')}</div>
              <div style="font-size: 11px; color: var(--text-muted);">${Math.round(progress.completed_duration_minutes)} / ${Math.round(progress.total_duration_minutes)} ${t('ui.mins')}</div>
            </div>
          </div>
        </div>

        <h2 style="font-family: 'Instrument Serif', Georgia, serif; font-size: 24px; margin-bottom: 16px;">${t('course.curriculum')}</h2>
        
        <!-- Accordion Modules Container -->
        <div id="syllabus-accordion" class="accordion-container">
          ${course.modules.map((mod, idx) => {
            const completedCount = mod.lessons.filter(l => l.completed).length;
            const totalCount = mod.lessons.length;
            const allModCompleted = completedCount === totalCount && totalCount > 0;

            return `
              <div class="accordion-item ${idx === 0 ? 'active' : ''}" data-module-id="${mod.id}">
                <button class="accordion-trigger">
                  <div style="display: flex; align-items: center; gap: 12px; flex: 1;">
                    <i data-lucide="${allModCompleted ? 'check-square' : 'square'}" 
                      style="width: 18px; height: 18px; color: ${allModCompleted ? 'var(--success)' : 'var(--text-muted)'};"></i>
                    <div>
                      <div style="font-size: 15px; font-weight: 500;">${mod.title}</div>
                      <div style="font-size: 12px; color: var(--text-muted); font-weight: normal; margin-top: 2px;">
                        ${t('course.lessons_completed', { completed: completedCount, total: totalCount })}
                      </div>
                    </div>
                  </div>
                  <i data-lucide="chevron-down" class="accordion-chevron" style="width: 16px; height: 16px; transition: transform 0.2s;"></i>
                </button>

                <div class="accordion-content">
                  <div style="display: flex; flex-direction: column; gap: 4px; padding: 4px 12px 12px 30px;">
                    ${mod.lessons.map(lesson => {
                      let quizBadge = '';
                      if (lesson.quiz) {
                        if (lesson.quiz.passed) {
                          quizBadge = `<span class="badge badge-success" style="font-size: 9px; padding: 2px 6px;">${t('ui.quiz_passed')}</span>`;
                        } else if (lesson.quiz.score !== null) {
                          quizBadge = `<a href="#/quiz/${lesson.id}" class="badge badge-secondary" style="font-size: 9px; padding: 2px 6px; color: var(--error);">${t('ui.quiz_failed', { score: lesson.quiz.score })}</a>`;
                        } else {
                          quizBadge = `<a href="#/quiz/${lesson.id}" class="badge badge-secondary" style="font-size: 9px; padding: 2px 6px; color: var(--gold);">${t('course.take_quiz')}</a>`;
                        }
                      }

                      return `
                        <div style="display: flex; justify-content: space-between; align-items: center; padding: 10px 12px; border-radius: 6px; border: 1px solid transparent; transition: background 0.15s;" 
                          onmouseover="this.style.background='var(--surface-2)'" onmouseout="this.style.background='transparent'">
                          <div style="display: flex; align-items: center; gap: 12px; flex: 1; min-width: 0;">
                            <i data-lucide="${lesson.completed ? 'check-circle' : 'circle'}" 
                              style="width: 16px; height: 16px; color: ${lesson.completed ? 'var(--success)' : 'var(--text-faint)'}; flex-shrink: 0;"></i>
                            <a href="#/lesson/${lesson.id}" style="font-weight: 500; font-size: 13px; color: var(--text); overflow: hidden; text-overflow: ellipsis; white-space: nowrap;">
                              ${lesson.title}
                            </a>
                          </div>
                          
                          <div style="display: flex; align-items: center; gap: 12px;">
                            ${quizBadge}
                            <span style="font-size: 11px; color: var(--text-muted);">${lesson.duration_minutes}${t('ui.m')}</span>
                          </div>
                        </div>
                      `;
                    }).join('')}
                  </div>
                </div>
              </div>
            `;
          }).join('')}
        </div>
      `;

      // Accordion toggle functionality
      document.getElementById('syllabus-accordion').addEventListener('click', (e) => {
        const trigger = e.target.closest('.accordion-trigger');
        if (!trigger) return;

        const item = trigger.closest('.accordion-item');
        const chevron = trigger.querySelector('.accordion-chevron');

        const isActive = item.classList.contains('active');

        // Close all modules
        document.querySelectorAll('.accordion-item').forEach(el => {
          el.classList.remove('active');
          const ch = el.querySelector('.accordion-chevron');
          if (ch) ch.style.transform = 'rotate(0deg)';
        });

        if (!isActive) {
          item.classList.add('active');
          if (chevron) chevron.style.transform = 'rotate(180deg)';
        }
      });

      // Initial chevrons rotations for default active accordion
      document.querySelectorAll('.accordion-item.active .accordion-chevron').forEach(ch => {
        ch.style.transform = 'rotate(180deg)';
      });

      if (window.lucide) window.lucide.createIcons();
    } catch (err) {
      App.showToast(window.t('course.failed_load'), 'error');
      console.error(err);
    }
  }
}
