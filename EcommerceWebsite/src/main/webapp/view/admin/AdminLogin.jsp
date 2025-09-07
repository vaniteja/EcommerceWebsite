<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Admin Portal | EcommerceWebsite</title>

<!-- Bootstrap 5 CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
<!-- Font Awesome -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
<!-- Google Fonts -->
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">

<style>
:root {
  --primary-gradient: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  --secondary-gradient: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
  --success-gradient: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
  --dark-gradient: linear-gradient(135deg, #2c3e50 0%, #34495e 100%);
  --glass-bg: rgba(255, 255, 255, 0.15);
  --glass-border: rgba(255, 255, 255, 0.2);
  --text-primary: #2d3748;
  --text-secondary: #4a5568;
  --shadow-primary: 0 20px 40px rgba(0, 0, 0, 0.1);
  --shadow-elevated: 0 25px 50px rgba(0, 0, 0, 0.15);
  --border-radius: 20px;
  --transition: all 0.4s cubic-bezier(0.25, 0.8, 0.25, 1);
}

* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
}

body {
  font-family: 'Inter', sans-serif;
  height: 100vh;
  overflow: hidden;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 50%, #f093fb 100%);
  background-size: 400% 400%;
  animation: gradientShift 15s ease infinite;
  position: relative;
}

body::before {
  content: '';
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  background: 
    radial-gradient(circle at 20% 80%, rgba(120, 119, 198, 0.3) 0%, transparent 50%),
    radial-gradient(circle at 80% 20%, rgba(255, 119, 198, 0.3) 0%, transparent 50%),
    radial-gradient(circle at 40% 40%, rgba(120, 219, 255, 0.2) 0%, transparent 50%);
  pointer-events: none;
}

@keyframes gradientShift {
  0% { background-position: 0% 50%; }
  50% { background-position: 100% 50%; }
  100% { background-position: 0% 50%; }
}

.floating-shapes {
  position: absolute;
  width: 100%;
  height: 100%;
  overflow: hidden;
  pointer-events: none;
}

.shape {
  position: absolute;
  background: rgba(255, 255, 255, 0.1);
  backdrop-filter: blur(10px);
  border-radius: 50%;
  animation: float 20s infinite linear;
}

.shape:nth-child(1) {
  width: 80px;
  height: 80px;
  left: 10%;
  animation-delay: 0s;
}

.shape:nth-child(2) {
  width: 120px;
  height: 120px;
  left: 20%;
  animation-delay: 2s;
}

.shape:nth-child(3) {
  width: 60px;
  height: 60px;
  left: 70%;
  animation-delay: 4s;
}

.shape:nth-child(4) {
  width: 100px;
  height: 100px;
  left: 80%;
  animation-delay: 6s;
}

@keyframes float {
  0% {
    transform: translateY(100vh) rotate(0deg);
    opacity: 0;
  }
  10% {
    opacity: 1;
  }
  90% {
    opacity: 1;
  }
  100% {
    transform: translateY(-100px) rotate(360deg);
    opacity: 0;
  }
}

.login-container {
  position: relative;
  z-index: 10;
  height: 100vh;
  display: flex;
  align-items: center;
  justify-content: center;
  padding: 20px;
}

.login-wrapper {
  display: flex;
  background: var(--glass-bg);
  backdrop-filter: blur(25px);
  border-radius: var(--border-radius);
  border: 1px solid var(--glass-border);
  box-shadow: var(--shadow-elevated);
  overflow: hidden;
  max-width: 900px;
  width: 100%;
  min-height: 600px;
  animation: slideIn 1s ease-out;
}

@keyframes slideIn {
  0% {
    opacity: 0;
    transform: translateY(50px) scale(0.9);
  }
  100% {
    opacity: 1;
    transform: translateY(0) scale(1);
  }
}

.login-left {
  flex: 1;
  background: var(--primary-gradient);
  display: flex;
  flex-direction: column;
  justify-content: center;
  align-items: center;
  padding: 3rem;
  color: white;
  position: relative;
  overflow: hidden;
}

.login-left::before {
  content: '';
  position: absolute;
  top: -50%;
  left: -50%;
  width: 200%;
  height: 200%;
  background: radial-gradient(circle, rgba(255, 255, 255, 0.1) 0%, transparent 70%);
  animation: rotate 20s linear infinite;
}

@keyframes rotate {
  0% { transform: rotate(0deg); }
  100% { transform: rotate(360deg); }
}

.welcome-content {
  text-align: center;
  position: relative;
  z-index: 2;
}

.welcome-icon {
  font-size: 4rem;
  margin-bottom: 1.5rem;
  animation: pulse 3s ease-in-out infinite;
}

@keyframes pulse {
  0%, 100% { transform: scale(1); opacity: 1; }
  50% { transform: scale(1.1); opacity: 0.8; }
}

.welcome-title {
  font-size: 2.5rem;
  font-weight: 700;
  margin-bottom: 1rem;
  font-family: 'Poppins', sans-serif;
}

.welcome-subtitle {
  font-size: 1.1rem;
  opacity: 0.9;
  line-height: 1.6;
  font-weight: 300;
}

.login-right {
  flex: 1;
  padding: 3rem;
  display: flex;
  flex-direction: column;
  justify-content: center;
  background: rgba(255, 255, 255, 0.95);
  backdrop-filter: blur(10px);
}

.login-header {
  text-align: center;
  margin-bottom: 2.5rem;
}

.login-header h2 {
  font-size: 2rem;
  font-weight: 600;
  color: var(--text-primary);
  margin-bottom: 0.5rem;
  font-family: 'Poppins', sans-serif;
}

.login-header p {
  color: var(--text-secondary);
  font-size: 1rem;
  font-weight: 400;
}

.form-group {
  margin-bottom: 1.5rem;
  position: relative;
}

.form-label {
  font-weight: 500;
  color: var(--text-primary);
  margin-bottom: 0.5rem;
  display: flex;
  align-items: center;
  gap: 0.5rem;
}

.form-control, .form-select {
  height: 55px;
  border: 2px solid rgba(0, 0, 0, 0.1);
  border-radius: 12px;
  padding: 0 1rem;
  font-size: 1rem;
  transition: var(--transition);
  background: rgba(255, 255, 255, 0.8);
  backdrop-filter: blur(10px);
}

.form-control:focus, .form-select:focus {
  border-color: #667eea;
  box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
  background: rgba(255, 255, 255, 0.95);
  transform: translateY(-2px);
}

.form-floating {
  position: relative;
}

.form-floating > .form-control {
  padding: 1rem 1rem 1rem 3rem;
}

.form-floating > label {
  left: 3rem;
  color: var(--text-secondary);
  font-weight: 400;
}

.input-icon {
  position: absolute;
  left: 1rem;
  top: 50%;
  transform: translateY(-50%);
  color: var(--text-secondary);
  z-index: 10;
}

.form-select {
  padding-left: 3rem;
  cursor: pointer;
}

.checkbox-wrapper {
  display: flex;
  align-items: center;
  gap: 0.75rem;
  margin: 1.5rem 0;
}

.custom-checkbox {
  position: relative;
  width: 20px;
  height: 20px;
}

.custom-checkbox input {
  position: absolute;
  opacity: 0;
  cursor: pointer;
}

.checkmark {
  position: absolute;
  top: 0;
  left: 0;
  height: 20px;
  width: 20px;
  background: rgba(0, 0, 0, 0.1);
  border-radius: 4px;
  transition: var(--transition);
}

.custom-checkbox input:checked ~ .checkmark {
  background: var(--primary-gradient);
}

.checkmark:after {
  content: "";
  position: absolute;
  display: none;
}

.custom-checkbox input:checked ~ .checkmark:after {
  display: block;
}

.custom-checkbox .checkmark:after {
  left: 7px;
  top: 3px;
  width: 5px;
  height: 10px;
  border: solid white;
  border-width: 0 2px 2px 0;
  transform: rotate(45deg);
}

.btn-login {
  height: 55px;
  background: var(--primary-gradient);
  border: none;
  border-radius: 12px;
  color: white;
  font-size: 1.1rem;
  font-weight: 600;
  cursor: pointer;
  transition: var(--transition);
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 0.5rem;
  position: relative;
  overflow: hidden;
}

.btn-login::before {
  content: '';
  position: absolute;
  top: 0;
  left: -100%;
  width: 100%;
  height: 100%;
  background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.2), transparent);
  transition: var(--transition);
}

.btn-login:hover {
  transform: translateY(-2px);
  box-shadow: 0 10px 25px rgba(102, 126, 234, 0.3);
}

.btn-login:hover::before {
  left: 100%;
}

.btn-login:active {
  transform: translateY(0);
}

.forgot-password {
  text-align: center;
  margin-top: 1.5rem;
}

.forgot-password a {
  color: var(--text-secondary);
  text-decoration: none;
  font-weight: 500;
  transition: var(--transition);
}

.forgot-password a:hover {
  color: #667eea;
}

.alert {
  position: fixed;
  top: 20px;
  right: 20px;
  z-index: 9999;
  border: none;
  border-radius: 12px;
  backdrop-filter: blur(10px);
  animation: slideInRight 0.5s ease-out;
}

@keyframes slideInRight {
  0% {
    opacity: 0;
    transform: translateX(100%);
  }
  100% {
    opacity: 1;
    transform: translateX(0);
  }
}

.alert-success {
  background: rgba(34, 197, 94, 0.9);
  color: white;
}

/* Responsive Design */
@media (max-width: 768px) {
  .login-wrapper {
    flex-direction: column;
    max-width: 400px;
    min-height: auto;
  }
  
  .login-left {
    padding: 2rem;
    min-height: 200px;
  }
  
  .welcome-title {
    font-size: 1.8rem;
  }
  
  .welcome-icon {
    font-size: 3rem;
  }
  
  .login-right {
    padding: 2rem;
  }
  
  .login-header h2 {
    font-size: 1.5rem;
  }
}

@media (max-width: 480px) {
  .login-container {
    padding: 10px;
  }
  
  .login-right {
    padding: 1.5rem;
  }
  
  .form-control, .form-select, .btn-login {
    height: 50px;
  }
}

/* Loading Animation */
.btn-login.loading {
  pointer-events: none;
}

.btn-login.loading .btn-text {
  opacity: 0;
}

.btn-login .spinner {
  display: none;
  width: 20px;
  height: 20px;
  border: 2px solid rgba(255, 255, 255, 0.3);
  border-radius: 50%;
  border-top-color: white;
  animation: spin 1s ease-in-out infinite;
}

.btn-login.loading .spinner {
  display: block;
}

@keyframes spin {
  to { transform: rotate(360deg); }
}
</style>

</head>

<%
	if (request.getParameter("res") != null) {
		int res = Integer.parseInt(request.getParameter("res"));
		if (res == 1) {
%>
<div class="alert alert-success alert-dismissible fade show" role="alert">
  <i class="fas fa-check-circle me-2"></i>
  <strong>Logout Successful!</strong> You have been logged out securely.
  <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
</div>
<%
	}
	}
%>

<body>

<!-- Floating Background Shapes -->
<div class="floating-shapes">
  <div class="shape"></div>
  <div class="shape"></div>
  <div class="shape"></div>
  <div class="shape"></div>
</div>

<div class="login-container">
  <div class="login-wrapper">
    <!-- Left Side - Welcome Section -->
    <div class="login-left">
      <div class="welcome-content">
        <div class="welcome-icon">
          <i class="fas fa-shield-alt"></i>
        </div>
        <h1 class="welcome-title">Welcome Back</h1>
        <p class="welcome-subtitle">
          Access your admin dashboard and manage your ecommerce platform with advanced tools and analytics.
        </p>
      </div>
    </div>

    <!-- Right Side - Login Form -->
    <div class="login-right">
      <div class="login-header">
        <h2>Sign In</h2>
        <p>Enter your credentials to access the admin panel</p>
      </div>

      <form action="/EcommerceWebsite/AdminLoginValidate" method="POST" id="loginForm">
        <div class="form-group">
          <label for="userRole" class="form-label">
            <i class="fas fa-user-tag"></i>
            Select Role
          </label>
          <div style="position: relative;">
            <i class="fas fa-users input-icon"></i>
            <select class="form-select" id="userRole" name="userRole" required>
              <option value="" selected disabled>Choose your role</option>
              <option value="admin">👨‍💼 Admin</option>
              <option value="employee">👩‍💻 Employee</option>
              <option value="customer">👤 Customer</option>
            </select>
          </div>
        </div>

        <div class="form-group">
          <label for="username" class="form-label">
            <i class="fas fa-user"></i>
            Username
          </label>
          <div class="form-floating">
            <i class="fas fa-user input-icon"></i>
            <input type="text" class="form-control" id="username" name="username" placeholder="Enter username" required>
            <label for="username">Enter your username</label>
          </div>
        </div>

        <div class="form-group">
          <label for="password" class="form-label">
            <i class="fas fa-lock"></i>
            Password
          </label>
          <div class="form-floating">
            <i class="fas fa-lock input-icon"></i>
            <input type="password" class="form-control" id="password" name="password" placeholder="Enter password" required>
            <label for="password">Enter your password</label>
          </div>
        </div>

        <div class="checkbox-wrapper">
          <label class="custom-checkbox">
            <input type="checkbox" id="rememberMe">
            <span class="checkmark"></span>
          </label>
          <label for="rememberMe" style="cursor: pointer; color: var(--text-secondary);">
            Remember me for 30 days
          </label>
        </div>

        <button type="submit" class="btn btn-login w-100">
          <span class="btn-text">
            <i class="fas fa-sign-in-alt me-2"></i>
            Sign In to Dashboard
          </span>
          <div class="spinner"></div>
        </button>

        <div class="forgot-password">
          <a href="#" id="forgotPasswordLink">
            <i class="fas fa-question-circle me-1"></i>
            Forgot your password?
          </a>
        </div>
      </form>
    </div>
  </div>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>

<script>
// Auto-dismiss alerts with smooth animation
setTimeout(() => {
  const alerts = document.querySelectorAll('.alert');
  alerts.forEach(alert => {
    alert.style.animation = 'slideInRight 0.5s ease-out reverse';
    setTimeout(() => alert.remove(), 500);
  });
}, 4000);

// Form submission with loading state
document.getElementById('loginForm').addEventListener('submit', function(e) {
  const submitBtn = this.querySelector('.btn-login');
  submitBtn.classList.add('loading');
  
  // Remove loading state after 3 seconds (in case of no redirect)
  setTimeout(() => {
    submitBtn.classList.remove('loading');
  }, 3000);
});

// Add input focus animations
document.querySelectorAll('.form-control, .form-select').forEach(input => {
  input.addEventListener('focus', function() {
    this.parentElement.style.transform = 'translateY(-2px)';
  });
  
  input.addEventListener('blur', function() {
    this.parentElement.style.transform = 'translateY(0)';
  });
});

// Password visibility toggle (optional enhancement)
function togglePasswordVisibility() {
  const passwordInput = document.getElementById('password');
  const icon = passwordInput.nextElementSibling;
  
  if (passwordInput.type === 'password') {
    passwordInput.type = 'text';
    icon.classList.replace('fa-lock', 'fa-unlock');
  } else {
    passwordInput.type = 'password';
    icon.classList.replace('fa-unlock', 'fa-lock');
  }
}

// Add double-click to toggle password visibility
document.getElementById('password').addEventListener('dblclick', togglePasswordVisibility);

// Smooth form validation feedback
document.querySelectorAll('input[required], select[required]').forEach(field => {
  field.addEventListener('invalid', function(e) {
    e.preventDefault();
    this.style.borderColor = '#ef4444';
    this.style.boxShadow = '0 0 0 3px rgba(239, 68, 68, 0.1)';
    
    setTimeout(() => {
      this.style.borderColor = '';
      this.style.boxShadow = '';
    }, 2000);
  });
});

// Forgot password modal (placeholder)
document.getElementById('forgotPasswordLink').addEventListener('click', function(e) {
  e.preventDefault();
  alert('Password reset functionality will be implemented soon!\n\nFor now, please contact your system administrator.');
});

// Add some interactive sparkle effects on successful interactions
function createSparkle(x, y) {
  const sparkle = document.createElement('div');
  sparkle.style.position = 'fixed';
  sparkle.style.left = x + 'px';
  sparkle.style.top = y + 'px';
  sparkle.style.width = '4px';
  sparkle.style.height = '4px';
  sparkle.style.background = '#667eea';
  sparkle.style.borderRadius = '50%';
  sparkle.style.pointerEvents = 'none';
  sparkle.style.zIndex = '9999';
  sparkle.style.animation = 'sparkle 1s ease-out forwards';
  
  document.body.appendChild(sparkle);
  
  setTimeout(() => sparkle.remove(), 1000);
}

// Add sparkle animation CSS
const sparkleCSS = `
@keyframes sparkle {
  0% { transform: scale(0) translateY(0); opacity: 1; }
  50% { transform: scale(1) translateY(-10px); opacity: 1; }
  100% { transform: scale(0) translateY(-20px); opacity: 0; }
}
`;

const style = document.createElement('style');
style.textContent = sparkleCSS;
document.head.appendChild(style);

// Add sparkles on button hover
document.querySelector('.btn-login').addEventListener('mouseenter', function(e) {
  const rect = this.getBoundingClientRect();
  for (let i = 0; i < 3; i++) {
    setTimeout(() => {
      createSparkle(
        rect.left + Math.random() * rect.width,
        rect.top + Math.random() * rect.height
      );
    }, i * 100);
  }
});
</script>

</body>
</html>