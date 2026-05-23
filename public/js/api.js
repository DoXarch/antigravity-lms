const API = {
  getToken() {
    return localStorage.getItem('lms_token');
  },

  setToken(token) {
    if (token) {
      localStorage.setItem('lms_token', token);
    } else {
      localStorage.removeItem('lms_token');
    }
  },

  getUser() {
    const userStr = localStorage.getItem('lms_user');
    return userStr ? JSON.parse(userStr) : null;
  },

  setUser(user) {
    if (user) {
      localStorage.setItem('lms_user', JSON.stringify(user));
    } else {
      localStorage.removeItem('lms_user');
    }
  },

  async request(endpoint, options = {}) {
    const token = this.getToken();
    const lang = localStorage.getItem('lms_lang') || 'en';
    const headers = {
      'Content-Type': 'application/json',
      'Accept-Language': lang,
      ...options.headers
    };

    if (token) {
      headers['Authorization'] = `Bearer ${token}`;
    }

    const config = {
      ...options,
      headers
    };

    try {
      const response = await fetch(`/api${endpoint}`, config);
      
      // Auto-logout on unauthorized
      if (response.status === 401) {
        this.setToken(null);
        this.setUser(null);
        window.location.hash = '#/login';
        throw new Error('Session expired. Please log in again.');
      }

      const envelope = await response.json();
      
      if (!envelope.success) {
        throw new Error(envelope.error || 'Something went wrong.');
      }

      return envelope.data;
    } catch (err) {
      console.error(`API Request [${endpoint}] Error:`, err.message);
      throw err;
    }
  },

  // Auth Methods
  async login(email, password) {
    const res = await this.request('/auth/login', {
      method: 'POST',
      body: JSON.stringify({ email, password })
    });
    this.setToken(res.token);
    this.setUser(res.user);
    return res.user;
  },

  async register(name, email, password) {
    const res = await this.request('/auth/register', {
      method: 'POST',
      body: JSON.stringify({ name, email, password })
    });
    this.setToken(res.token);
    this.setUser(res.user);
    return res.user;
  },

  async getMe() {
    const user = await this.request('/auth/me');
    this.setUser(user);
    return user;
  },

  // Courses Methods
  async getCourses() {
    return this.request('/courses');
  },

  async getCourse(id) {
    return this.request(`/courses/${id}`);
  },

  async getCourseProgress(id) {
    return this.request(`/courses/${id}/progress`);
  },

  // Lessons Methods
  async getLesson(id) {
    return this.request(`/lessons/${id}`);
  },

  async completeLesson(id) {
    return this.request(`/lessons/${id}/complete`, {
      method: 'POST'
    });
  },

  async saveNote(id, content) {
    return this.request(`/lessons/${id}/notes`, {
      method: 'POST',
      body: JSON.stringify({ content })
    });
  },

  // Quizzes Methods
  async getQuiz(lessonId) {
    return this.request(`/quizzes/${lessonId}`);
  },

  async submitQuiz(lessonId, answers) {
    return this.request(`/quizzes/${lessonId}/submit`, {
      method: 'POST',
      body: JSON.stringify({ answers })
    });
  },

  // User Stats & Settings Methods
  async getUserStats() {
    return this.request('/users/me/stats');
  },

  async getLeaderboard() {
    return this.request('/users/leaderboard');
  },

  async updateProfile(profileData) {
    return this.request('/users/me', {
      method: 'PATCH',
      body: JSON.stringify(profileData)
    });
  }
};
