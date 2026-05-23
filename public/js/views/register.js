class RegisterView extends View {
  render() {
    this.container.innerHTML = `
      <div class="auth-box card animate-fade-slide" style="margin: 0 auto;">
        <h1 style="text-align: center; margin-bottom: 24px;">${window.t('register.title')}</h1>
        <form id="register-form">
          <div class="form-group">
            <label class="form-label" for="register-name">${window.t('register.name')}</label>
            <input type="text" id="register-name" class="input" placeholder="Alex Morgan" required autocomplete="name">
          </div>
          <div class="form-group">
            <label class="form-label" for="register-email">${window.t('register.email')}</label>
            <input type="email" id="register-email" class="input" placeholder="you@lms.com" required autocomplete="email">
          </div>
          <div class="form-group" style="margin-bottom: 24px;">
            <label class="form-label" for="register-password">${window.t('register.password')}</label>
            <input type="password" id="register-password" class="input" placeholder="Min. 8 characters" required autocomplete="new-password">
          </div>
          <button type="submit" class="btn btn-primary" style="width: 100%; height: 42px;">${window.t('register.btn')}</button>
        </form>
        <div style="margin-top: 20px; text-align: center; font-size: 13px; color: var(--text-muted);">
          ${window.t('register.have_account')} <a href="#/login">${window.t('register.login_here')}</a>
        </div>
      </div>
    `;

    document.getElementById('register-form').addEventListener('submit', (e) => this.handleSubmit(e));
  }

  async handleSubmit(e) {
    e.preventDefault();
    const name = document.getElementById('register-name').value;
    const email = document.getElementById('register-email').value;
    const password = document.getElementById('register-password').value;
    const submitBtn = e.target.querySelector('button[type="submit"]');

    try {
      submitBtn.disabled = true;
      submitBtn.textContent = window.t('register.registering') || 'Registering...';

      const user = await API.register(name, email, password);
      
      App.currentUser = user;
      App.updateGlobalUserWidgets(user);
      App.showToast(window.t('register.welcome', { name: user.name }) || `Welcome, ${user.name}!`, 'success');
      
      window.location.hash = '#/dashboard';
    } catch (err) {
      App.showToast(window.t('register.failed') || err.message || 'Registration failed.', 'error');
      submitBtn.disabled = false;
      submitBtn.textContent = window.t('register.btn');
    }
  }
}
