class LessonView extends View {
  constructor(container, id = null) {
    super(container, id);
    this.debounceTimer = null;
  }

  async render() {
    this.renderSkeleton();

    try {
      const lesson = await API.getLesson(this.id);
      
      const nextBtnHtml = lesson.next_lesson_id 
        ? `<a href="#/lesson/${lesson.next_lesson_id}" class="btn btn-secondary">${window.t('lesson.next')} <i data-lucide="chevron-right" style="width: 14px; height: 14px;"></i></a>`
        : '';
        
      const prevBtnHtml = lesson.prev_lesson_id
        ? `<a href="#/lesson/${lesson.prev_lesson_id}" class="btn btn-secondary"><i data-lucide="chevron-left" style="width: 14px; height: 14px;"></i> ${window.t('lesson.previous')}</a>`
        : '';

      let completeBtnHtml = '';
      if (lesson.completed) {
        completeBtnHtml = `<span class="badge badge-success" style="padding: 8px 16px; font-size: 13px; font-weight: normal; display: inline-flex; align-items: center; gap: 6px;">
          <i data-lucide="check-circle" style="width: 16px; height: 16px;"></i> ${window.t('catalog.completed')}
        </span>`;
      } else {
        completeBtnHtml = `<button id="complete-lesson-btn" class="btn btn-primary">${window.t('lesson.mark_complete')}</button>`;
      }

      this.container.innerHTML = `
        <div style="margin-bottom: 24px; font-size: 13px;">
          <a href="#/course/${lesson.course_id}" style="color: var(--text-muted); display: inline-flex; align-items: center; gap: 4px;">
            <i data-lucide="chevron-left" style="width: 14px; height: 14px;"></i> ${window.t('lesson.back_to_course')}
          </a>
        </div>

        <div class="lesson-split-layout">
          
          <!-- Lesson Reader Area -->
          <div class="lesson-content-area animate-fade-slide">
            <h1 style="font-family: 'Instrument Serif', Georgia, serif; font-size: 32px; margin-bottom: 6px;">${lesson.title}</h1>
            <div style="font-size: 12px; color: var(--text-muted); margin-bottom: 24px; display: flex; gap: 12px;">
              <span>${window.t('lesson.estimated_duration', { duration: lesson.duration_minutes })}</span>
            </div>

            <!-- Content Area Body -->
            <article style="line-height: 1.7; font-size: 15px; color: var(--text); margin-bottom: 40px;">
              ${lesson.content}
            </article>

            <!-- Complete and Navigations footer -->
            <div style="border-top: 1px solid var(--border); padding-top: 24px; display: flex; flex-direction: column; gap: 20px;">
              <div style="display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap; gap: 16px;">
                ${completeBtnHtml}
                
                <div style="display: flex; gap: 8px;">
                  ${prevBtnHtml}
                  ${nextBtnHtml}
                </div>
              </div>

              <div id="quiz-upsell-container" style="margin-top: 8px;">
                <!-- Take Quiz upsell will load dynamically if incomplete -->
              </div>
            </div>
          </div>

          <!-- Debounced Lesson Notes Editor Column -->
          <aside class="notes-side-panel">
            <h3 style="font-family: inherit; font-size: 14px; font-weight: 700; margin-bottom: 8px; display: flex; align-items: center; gap: 6px; color: var(--text);">
              <i data-lucide="edit-3" style="width: 14px; height: 14px; color: var(--accent);"></i> ${window.t('lesson.notes')}
            </h3>
            <p style="font-size: 11px; color: var(--text-muted); margin-bottom: 12px; line-height: 1.4;">
              ${window.t('lesson.notes_desc')}
            </p>
            <textarea id="lesson-notes-textarea" class="notes-editor" placeholder="${window.t('lesson.notes_placeholder')}">${lesson.note || ''}</textarea>
            <div id="notes-save-status" class="notes-status">${window.t('lesson.notes_status_saved')}</div>
          </aside>

        </div>
      `;

      // Complete button action listener
      const completeBtn = document.getElementById('complete-lesson-btn');
      if (completeBtn) {
        completeBtn.addEventListener('click', () => this.handleComplete(lesson.id));
      }

      // Quiz upsell logic
      this.renderQuizUpsell(lesson);

      // Notes Debounce autosave listener
      const textarea = document.getElementById('lesson-notes-textarea');
      if (textarea) {
        textarea.addEventListener('input', (e) => this.handleNotesInput(lesson.id, e.target.value));
      }

      if (window.lucide) window.lucide.createIcons();
    } catch (err) {
      App.showToast(window.t('lesson.failed_load'), 'error');
      console.error(err);
    }
  }

  async handleComplete(lessonId) {
    const completeBtn = document.getElementById('complete-lesson-btn');
    if (!completeBtn) return;

    try {
      completeBtn.disabled = true;
      completeBtn.textContent = window.t('lesson.completing');

      const res = await API.completeLesson(lessonId);
      
      // Update global user stats
      if (res.new_xp) {
        App.currentUser.xp = res.new_xp;
        App.currentUser.level = res.new_level;
        App.currentUser.current_streak = res.new_streak;
        App.updateGlobalUserWidgets(App.currentUser);
      }

      // Success Toast
      App.showToast(window.t('lesson.completed_toast', { xp: res.xp_gained }), 'xp');

      // Achievement unlock Toasts
      if (res.unlocked_achievements && res.unlocked_achievements.length > 0) {
        res.unlocked_achievements.forEach(ach => {
          App.showToast(window.t('lesson.achievement_unlocked', { name: ach.name }), 'achievement', 5000);
        });
      }

      // Re-render only completed button
      const parent = completeBtn.parentNode;
      completeBtn.remove();
      parent.insertAdjacentHTML('afterbegin', `<span class="badge badge-success" style="padding: 8px 16px; font-size: 13px; font-weight: normal; display: inline-flex; align-items: center; gap: 6px;">
        <i data-lucide="check-circle" style="width: 16px; height: 16px;"></i> ${window.t('catalog.completed')}
      </span>`);
      
      // Update quiz upsell container instantly
      const lesson = await API.getLesson(lessonId);
      this.renderQuizUpsell(lesson);

      if (window.lucide) window.lucide.createIcons();
    } catch (err) {
      App.showToast(window.t('lesson.failed_complete'), 'error');
      completeBtn.disabled = false;
      completeBtn.textContent = window.t('lesson.mark_complete');
    }
  }

  renderQuizUpsell(lesson) {
    const container = document.getElementById('quiz-upsell-container');
    if (!container) return;

    // Check if there is a quiz
    API.getQuiz(lesson.id).then(questions => {
      if (questions.length > 0) {
        container.innerHTML = `
          <div class="card" style="padding: 16px; margin: 8px 0; background-color: var(--surface-2); display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap; gap: 12px;">
            <div>
              <div style="font-weight: 700; font-size: 13px; color: var(--text);">${window.t('lesson.quiz_upsell_title')}</div>
              <div style="font-size: 11px; color: var(--text-muted);">${window.t('lesson.quiz_upsell_desc', { title: lesson.title })}</div>
            </div>
            <a href="#/quiz/${lesson.id}" class="btn btn-primary" style="font-size: 12px; padding: 6px 12px;">
              ${window.t('lesson.quiz_upsell_btn')}
            </a>
          </div>
        `;
        if (window.lucide) window.lucide.createIcons();
      }
    }).catch(() => {
      // Omit silently if no quiz questions are available
    });
  }

  handleNotesInput(lessonId, content) {
    const status = document.getElementById('notes-save-status');
    if (status) {
      status.textContent = window.t('lesson.notes_status_saving');
      status.style.color = 'var(--gold)';
    }

    clearTimeout(this.debounceTimer);
    this.debounceTimer = setTimeout(async () => {
      try {
        await API.saveNote(lessonId, content);
        if (status) {
          status.textContent = window.t('lesson.notes_status_saved');
          status.style.color = 'var(--text-muted)';
        }
      } catch (err) {
        if (status) {
          status.textContent = window.t('lesson.notes_status_error');
          status.style.color = 'var(--error)';
        }
      }
    }, 500);
  }

  destroy() {
    clearTimeout(this.debounceTimer);
  }
}
