class LoginView extends View {
  render() {
    this.container.innerHTML = `
      <div class="auth-box card animate-fade-slide" style="margin: 0 auto;">
        <h1 style="text-align: center; margin-bottom: 24px;">${window.t('login.title')}</h1>
        <form id="login-form">
          <div class="form-group">
            <label class="form-label" for="login-email">${window.t('login.email')}</label>
            <input type="email" id="login-email" class="input" placeholder="you@lms.com" required autocomplete="email">
          </div>
          <div class="form-group" style="margin-bottom: 24px;">
            <label class="form-label" for="login-password">${window.t('login.password')}</label>
            <input type="password" id="login-password" class="input" placeholder="••••••••" required autocomplete="current-password">
          </div>
          <button type="submit" class="btn btn-primary" style="width: 100%; height: 42px;">${window.t('login.btn')}</button>
        </form>
        <div style="margin-top: 20px; text-align: center; font-size: 13px; color: var(--text-muted);">
          ${window.t('login.no_account')} <a href="#/register">${window.t('login.register_here')}</a>
        </div>
        <div style="margin-top: 16px; border-top: 1px solid var(--border); padding-top: 16px; font-size: 12px; color: var(--text-muted); text-align: center;">
          <strong>${window.t('login.demo') || 'Demo credentials:'}</strong><br>
          demo@lms.com / demo1234
        </div>
      </div>
    `;

    document.getElementById('login-form').addEventListener('submit', (e) => this.handleSubmit(e));
  }

  async handleSubmit(e) {
    e.preventDefault();
    const email = document.getElementById('login-email').value;
    const password = document.getElementById('login-password').value;
    const submitBtn = e.target.querySelector('button[type="submit"]');

    try {
      submitBtn.disabled = true;
      submitBtn.textContent = window.t('login.signing_in') || 'Signing in...';

      const user = await API.login(email, password);
      
      App.currentUser = user;
      App.updateGlobalUserWidgets(user);
      App.showToast(window.t('login.welcome', { name: user.name }) || `Welcome back, ${user.name}!`, 'success');
      
      window.location.hash = '#/dashboard';
    } catch (err) {
      App.showToast(window.t('login.failed') || err.message || 'Login failed. Please check credentials.', 'error');
      submitBtn.disabled = false;
      submitBtn.textContent = window.t('login.btn');
    }
  }
}
