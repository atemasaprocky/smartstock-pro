// SmartStock Pro — Netlify Functions API Client
const API_BASE = '/api';

window.SmartStockAPI = {
  getToken() {
    return localStorage.getItem('ss_token');
  },
  setToken(token) {
    if (token) localStorage.setItem('ss_token', token);
    else localStorage.removeItem('ss_token');
  },
  async request(path, options = {}) {
    const token = this.getToken();
    const res = await fetch(API_BASE + path, {
      ...options,
      headers: {
        'Content-Type': 'application/json',
        ...(token ? { Authorization: 'Bearer ' + token } : {}),
        ...(options.headers || {})
      }
    });
    const data = await res.json().catch(() => ({}));
    if (!res.ok) throw new Error(data.error || 'Request failed');
    return data;
  },
  signup(payload) {
    return this.request('/auth/signup', { method: 'POST', body: JSON.stringify(payload) });
  },
  login(shopNo, role, phone, password) {
    return this.request('/auth/login', { method: 'POST', body: JSON.stringify({ shopNo, role, phone, password }) });
  },
  getState() {
    return this.request('/state');
  },
  addProduct(product) {
    return this.request('/products', { method: 'POST', body: JSON.stringify(product) });
  },
  updateStock(id, body) {
    return this.request(`/products/${id}/stock`, { method: 'PATCH', body: JSON.stringify(body) });
  },
  addAliases(id, aliases) {
    return this.request(`/products/${id}/aliases`, { method: 'POST', body: JSON.stringify({ aliases }) });
  },
  createTransaction(tx) {
    return this.request('/transactions', { method: 'POST', body: JSON.stringify(tx) });
  },
  addExpense(exp) {
    return this.request('/expenditures', { method: 'POST', body: JSON.stringify(exp) });
  },
  addSupplier(sup) {
    return this.request('/suppliers', { method: 'POST', body: JSON.stringify(sup) });
  },
  addCustomer(cust) {
    return this.request('/customers', { method: 'POST', body: JSON.stringify(cust) });
  },
  settleDebt(id, amount) {
    return this.request(`/customers/${id}/settle`, { method: 'POST', body: JSON.stringify({ amount }) });
  },
  sendMessage(text) {
    return this.request('/messages', { method: 'POST', body: JSON.stringify({ text }) });
  },
  createStaff(staff) {
    return this.request('/staff', { method: 'POST', body: JSON.stringify(staff) });
  }
};
