/* admin-style.css */
<style>
:root {
  --nav-bg: #2f3542;
  --nav-text: #f1f1f1;
  --nav-hover: #57606f;
  --nav-active: #1e90ff;
  --nav-shadow: rgba(0, 0, 0, 0.2);
}

/* Navbar Base */
.navbar-custom {
  background-color: var(--nav-bg);
  box-shadow: 0 2px 10px var(--nav-shadow);
  transition: background-color 0.3s ease;
}

.navbar-custom .navbar-brand {
  color: var(--nav-text);
  font-weight: 600;
  font-size: 1.25rem;
}

.navbar-custom .navbar-brand:hover {
  color: var(--nav-active);
}

.navbar-custom .nav-link {
  color: var(--nav-text);
  transition: color 0.3s ease, background-color 0.2s;
  padding: 0.5rem 1rem;
  border-radius: 8px;
}

.navbar-custom .nav-link:hover {
  background-color: var(--nav-hover);
  color: white;
}

.navbar-custom .nav-link.active {
  background-color: var(--nav-active);
  color: white !important;
}

/* Dropdowns */
.navbar-custom .dropdown-menu {
  background-color: var(--nav-bg);
  border: none;
  box-shadow: 0 0 10px var(--nav-shadow);
}

.navbar-custom .dropdown-item {
  color: var(--nav-text);
}

.navbar-custom .dropdown-item:hover {
  background-color: var(--nav-hover);
  color: white;
}

/* Toggler */
.navbar-toggler {
  border: none;
}

.navbar-toggler-icon {
  background-image: url("data:image/svg+xml;charset=utf8,%3Csvg viewBox='0 0 30 30' xmlns='http://www.w3.org/2000/svg'%3E%3Cpath stroke='rgba%28241,241,241,1%29' stroke-width='2' stroke-linecap='round' stroke-miterlimit='10' d='M4 7h22M4 15h22M4 23h22'/%3E%3C/svg%3E");
}
</style>