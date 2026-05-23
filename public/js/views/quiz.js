class QuizView extends View {
  constructor(container, id = null) {
    super(container, id);
    this.questions = [];
    this.currentIndex = 0;
    this.submissions = []; // array of { questionId, selectedIndex }
    this.lesson = null;
  }

  async render() {
    this.renderSkeleton();

    try {
      // Get quiz questions and lesson metadata
      const [questions, lesson] = await Promise.all([
        API.getQuiz(this.id),
        API.getLesson(this.id)
      ]);

      this.questions = questions;
      this.lesson = lesson;

      if (this.questions.length === 0) {
        this.container.innerHTML = `
          <div class="empty-state">
            <i data-lucide="help-circle"></i>
            <h3>${window.t('quiz.not_found')}</h3>
            <p>${window.t('quiz.not_found_desc')}</p>
            <a href="#/course/${lesson.course_id}" class="btn btn-primary" style="margin-top:16px;">${window.t('lesson.back_to_course')}</a>
          </div>
        `;
        if (window.lucide) window.lucide.createIcons();
        return;
      }

      this.currentIndex = 0;
      this.submissions = [];
      this.renderQuestion();
    } catch (err) {
      App.showToast(window.t('quiz.failed_load'), 'error');
      console.error(err);
    }
  }

  renderQuestion() {
    const q = this.questions[this.currentIndex];
    const progressPercent = Math.round((this.currentIndex / this.questions.length) * 100);

    this.container.innerHTML = `
      <div style="margin-bottom: 24px; font-size: 13px;">
        <a href="#/lesson/${this.id}" style="color: var(--text-muted); display: inline-flex; align-items: center; gap: 4px;">
          <i data-lucide="chevron-left" style="width: 14px; height: 14px;"></i> ${window.t('quiz.back_to_lesson')}
        </a>
      </div>

      <div class="card animate-fade-slide" style="max-width: 600px; margin: 0 auto;">
        
        <!-- Quiz progress info -->
        <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 12px; font-size: 12px; font-weight: 700; color: var(--text-muted);">
          <span>${window.t('quiz.question_of', { current: this.currentIndex + 1, total: this.questions.length }).toUpperCase()}</span>
          <span>${window.t('quiz.percent_complete', { percent: progressPercent })}</span>
        </div>
        
        <div class="progress-bar-container" style="margin-bottom: 24px;">
          <div class="progress-bar-fill" style="width: ${progressPercent}%;"></div>
        </div>

        <!-- Question text -->
        <h2 style="font-family: inherit; font-size: 16px; font-weight: 700; color: var(--text); line-height: 1.5; margin-bottom: 24px;">
          ${q.question}
        </h2>

        <!-- Options list -->
        <div class="quiz-options" id="quiz-options-list">
          ${q.options.map((opt, idx) => `
            <button class="quiz-option" data-index="${idx}">
              <span class="option-letter" style="font-weight:700; color:var(--text-muted); min-width: 18px;">
                ${String.fromCharCode(65 + idx)}.
              </span>
              <span>${opt}</span>
            </button>
          `).join('')}
        </div>

        <div class="card-footer" style="padding-top:20px; border-top: 1px solid var(--border); display: flex; justify-content: flex-end;">
          <button id="next-question-btn" class="btn btn-primary" disabled>
            ${this.currentIndex === this.questions.length - 1 ? window.t('quiz.submit') : window.t('quiz.next_question')}
          </button>
        </div>

      </div>
    `;

    // Options click selection handler
    const optionsList = document.getElementById('quiz-options-list');
    let selectedOptionIndex = null;

    optionsList.addEventListener('click', (e) => {
      const btn = e.target.closest('.quiz-option');
      if (!btn) return;

      // Reset selection styles
      document.querySelectorAll('.quiz-option').forEach(el => el.classList.remove('selected'));
      
      btn.classList.add('selected');
      selectedOptionIndex = parseInt(btn.dataset.index);

      // Enable Next button
      document.getElementById('next-question-btn').disabled = false;
    });

    // Next button click handler
    document.getElementById('next-question-btn').addEventListener('click', () => {
      this.submissions.push({
        questionId: q.id,
        selectedIndex: selectedOptionIndex
      });

      if (this.currentIndex === this.questions.length - 1) {
        this.submitQuizResults();
      } else {
        this.currentIndex++;
        this.renderQuestion();
      }
    });

    if (window.lucide) window.lucide.createIcons();
  }

  async submitQuizResults() {
    this.container.innerHTML = `
      <div class="card animate-fade-slide" style="max-width: 600px; margin: 0 auto; text-align: center; padding: 48px 24px;">
        <div class="skeleton" style="width: 48px; height: 48px; margin: 0 auto 16px; border-radius: 50%;"></div>
        <h3>${window.t('quiz.evaluating')}</h3>
        <p>${window.t('quiz.grading_desc')}</p>
      </div>
    `;

    try {
      const results = await API.submitQuiz(this.id, this.submissions);
      this.renderGrading(results);
    } catch (err) {
      App.showToast(window.t('quiz.failed_grade'), 'error');
      console.error(err);
      this.render(); // Reset quiz
    }
  }

  renderGrading(results) {
    const isPassed = results.passed;

    let scoreColor = 'var(--error)';
    if (results.score >= 90) scoreColor = 'var(--success)';
    else if (results.score >= 70) scoreColor = 'var(--accent)';

    let feedbackHeaderHtml = '';
    if (isPassed) {
      feedbackHeaderHtml = `
        <div style="background-color: rgba(90, 158, 90, 0.15); border: 1px solid var(--success); border-radius: 8px; padding: 24px; text-align: center; margin-bottom: 32px;">
          <i data-lucide="check-circle" style="width: 44px; height: 44px; color: var(--success); margin-bottom: 12px;"></i>
          <h2 style="font-family: inherit; font-size: 20px; font-weight: 700; color: var(--success); margin-bottom: 6px;">${window.t('quiz.passed_title')}</h2>
          <p style="font-size: 13px; color: var(--text); margin-bottom: 0;">
            ${window.t('quiz.congrats')} ${results.xp_gained > 0 ? `<strong>${window.t('quiz.xp_earned', { xp: results.xp_gained })}</strong>` : ''}
          </p>
        </div>
      `;
    } else {
      feedbackHeaderHtml = `
        <div style="background-color: rgba(196, 92, 92, 0.15); border: 1px solid var(--error); border-radius: 8px; padding: 24px; text-align: center; margin-bottom: 32px;">
          <i data-lucide="alert-circle" style="width: 44px; height: 44px; color: var(--error); margin-bottom: 12px;"></i>
          <h2 style="font-family: inherit; font-size: 20px; font-weight: 700; color: var(--error); margin-bottom: 6px;">${window.t('quiz.failed_title')}</h2>
          <p style="font-size: 13px; color: var(--text); margin-bottom: 0;">
            ${window.t('quiz.failed_desc')}
          </p>
        </div>
      `;
    }

    this.container.innerHTML = `
      <div style="margin-bottom: 24px; font-size: 13px;">
        <a href="#/course/${this.lesson.course_id}" style="color: var(--text-muted); display: inline-flex; align-items: center; gap: 4px;">
          <i data-lucide="chevron-left" style="width: 14px; height: 14px;"></i> ${window.t('lesson.back_to_course')}
        </a>
      </div>

      <div style="max-width: 650px; margin: 0 auto;">
        
        <!-- Grading Badge Header -->
        ${feedbackHeaderHtml}

        <!-- General stats card -->
        <div class="card" style="padding: 20px; display: flex; justify-content: space-between; align-items: center; margin-bottom: 32px;">
          <div>
            <div style="font-size: 11px; text-transform: uppercase; font-weight: 700; color: var(--text-muted);">${window.t('quiz.results_score')}</div>
            <div style="font-size: 32px; font-weight: 700; color: ${scoreColor};">${results.score}%</div>
          </div>
          <div style="text-align: right;">
            <div style="font-size: 13px; font-weight: 500;">${window.t('quiz.correct_count', { correct: results.correct_count, total: results.total_questions })}</div>
            <div style="font-size: 11px; color: var(--text-muted); margin-top: 4px;">${window.t('quiz.threshold')}</div>
          </div>
        </div>

        <h3 style="font-family: 'Instrument Serif', Georgia, serif; font-size: 22px; font-weight: normal; margin-bottom: 16px;">${window.t('quiz.explanations_title')}</h3>

        <!-- Questions detailed explanations list -->
        <div style="display: flex; flex-direction: column; gap: 24px; margin-bottom: 40px;">
          ${this.questions.map((q, idx) => {
            const sub = this.submissions.find(s => s.questionId === q.id);
            const grading = results.feedback[q.id];
            
            const isCorrect = grading.isCorrect;

            return `
              <div class="card" style="margin-bottom:0; border-left: 3px solid ${isCorrect ? 'var(--success)' : 'var(--error)'}; padding: 18px 24px;">
                <div style="display: flex; justify-content: space-between; align-items: flex-start; gap: 12px; margin-bottom: 12px;">
                  <div style="font-weight: 700; font-size: 13px;">${window.t('quiz.question_num', { num: idx + 1 })}</div>
                  <span class="badge ${isCorrect ? 'badge-success' : 'badge-gold'}" style="font-size: 10px; background-color: ${isCorrect ? 'rgba(90, 158, 90, 0.15)' : 'rgba(196, 92, 92, 0.15)'}; color: ${isCorrect ? 'var(--success)' : 'var(--error)'}">
                    ${isCorrect ? window.t('quiz.correct_status') : window.t('quiz.incorrect_status')}
                  </span>
                </div>
                
                <p style="font-weight: 500; font-size: 13px; color: var(--text); margin-bottom: 16px;">${q.question}</p>
                
                <!-- Display option choices with correct markings -->
                <div style="display: flex; flex-direction: column; gap: 6px; margin-bottom: 16px;">
                  ${q.options.map((opt, optIdx) => {
                    let optStyle = 'color: var(--text-muted);';
                    let optMark = '';

                    if (optIdx === grading.correctIndex) {
                      optStyle = 'color: var(--success); font-weight: 700;';
                      optMark = ' <i data-lucide="check" style="width: 13px; height: 13px; display: inline; vertical-align: middle;"></i>';
                    } else if (sub && optIdx === sub.selectedIndex && !isCorrect) {
                      optStyle = 'color: var(--error); text-decoration: line-through;';
                      optMark = ' <i data-lucide="x" style="width: 13px; height: 13px; display: inline; vertical-align: middle;"></i>';
                    }

                    return `
                      <div style="font-size: 12px; ${optStyle}">
                        <span>${String.fromCharCode(65 + optIdx)}. ${opt}</span>
                        ${optMark}
                      </div>
                    `;
                  }).join('')}
                </div>

                <!-- Explanation block -->
                <div class="explanation-card" style="margin: 0; background-color: var(--surface-2); font-size: 12px; line-height: 1.5;">
                  <strong>${window.t('quiz.explanation')}</strong> ${grading.explanation}
                </div>
              </div>
            `;
          }).join('')}
        </div>

        <!-- Grade footer buttons -->
        <div style="display: flex; gap: 12px; justify-content: center;">
          ${!isPassed ? `<button id="retry-quiz-btn" class="btn btn-primary">${window.t('quiz.btn_retry')}</button>` : ''}
          <a href="#/course/${this.lesson.course_id}" class="btn btn-secondary">${window.t('lesson.back_to_course')}</a>
        </div>

      </div>
    `;

    // Toasts for XP & Badges
    if (results.xp_gained > 0) {
      App.showToast(window.t('quiz.passed_toast', { xp: results.xp_gained }), 'xp');
      
      // Update global user
      App.currentUser.xp = results.new_xp;
      App.currentUser.level = results.new_level;
      App.updateGlobalUserWidgets(App.currentUser);
    }

    if (results.unlocked_achievements && results.unlocked_achievements.length > 0) {
      results.unlocked_achievements.forEach(ach => {
        App.showToast(window.t('lesson.achievement_unlocked', { name: ach.name }), 'achievement', 5000);
      });
    }

    const retryBtn = document.getElementById('retry-quiz-btn');
    if (retryBtn) {
      retryBtn.addEventListener('click', () => this.render());
    }

    if (window.lucide) window.lucide.createIcons();
  }
}
