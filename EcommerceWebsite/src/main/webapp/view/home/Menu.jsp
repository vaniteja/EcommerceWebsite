<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ultra Modern Navbar</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.0/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary-gradient: linear-gradient(135deg, #667eea 0%, #764ba2 50%, #f093fb 100%);
            --secondary-gradient: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
            --accent-gradient: linear-gradient(135deg, #fa709a 0%, #fee140 100%);
            --dark-gradient: linear-gradient(135deg, #2c3e50 0%, #3498db 100%);
            --glass-bg: rgba(255, 255, 255, 0.1);
            --glass-border: rgba(255, 255, 255, 0.2);
            --text-primary: #2c3e50;
            --text-light: #ffffff;
            --shadow-light: 0 8px 32px rgba(31, 38, 135, 0.37);
            --shadow-heavy: 0 12px 40px rgba(0, 0, 0, 0.15);
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 50%, #dee2e6 100%);
            min-height: 100vh;
            overflow-x: hidden;
        }

        /* Remove animated background for light theme */
        .bg-animation {
            display: none;
        }

        /* Add body padding to account for fixed navbar */
        body {
            padding-top: 120px;
        }

        /* Ultra modern navbar - Always sticky */
        .ultra-navbar {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(30px);
            -webkit-backdrop-filter: blur(30px);
            border: 1px solid rgba(102, 126, 234, 0.1);
            border-radius: 0 0 25px 25px;
            box-shadow: 0 8px 32px rgba(102, 126, 234, 0.15);
            position: fixed;
            top: 0;
            left: 0;
            right: 0;
            z-index: 1000;
            transition: all 0.4s cubic-bezier(0.4, 0, 0.2, 1);
            margin: 0 15px;
            margin-top: 15px;
        }

        .ultra-navbar::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: var(--primary-gradient);
            opacity: 0;
            border-radius: 0 0 25px 25px;
            transition: opacity 0.4s ease;
            z-index: -1;
        }

        .ultra-navbar:hover::before {
            opacity: 0.05;
        }

        .ultra-navbar.scrolled {
            background: rgba(255, 255, 255, 0.98);
            box-shadow: 0 12px 40px rgba(102, 126, 234, 0.2);
            transform: translateY(0);
            margin: 0;
            border-radius: 0;
        }

        /* Brand with 3D effect */
        .navbar-brand {
            font-size: 2rem;
            font-weight: 800;
            background: var(--primary-gradient);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            text-decoration: none;
            position: relative;
            transition: all 0.4s ease;
            text-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        }

        .navbar-brand::after {
            content: attr(data-text);
            position: absolute;
            top: 2px;
            left: 2px;
            z-index: -1;
            background: rgba(0, 0, 0, 0.1);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .navbar-brand:hover {
            transform: scale(1.1) rotateY(10deg);
            filter: drop-shadow(0 10px 20px rgba(102, 126, 234, 0.4));
        }

        .navbar-brand span {
            background: var(--accent-gradient);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            animation: pulse-glow 2s ease-in-out infinite alternate;
        }

        @keyframes pulse-glow {
            from { filter: brightness(1); }
            to { filter: brightness(1.3); }
        }

        /* Navigation links - adjusted for light background */
        .navbar-nav .nav-link {
            color: #2c3e50 !important;
            font-weight: 600;
            padding: 12px 20px !important;
            border-radius: 15px;
            transition: all 0.4s cubic-bezier(0.4, 0, 0.2, 1);
            position: relative;
            overflow: hidden;
            margin: 0 5px;
            text-shadow: none;
        }

        .navbar-nav .nav-link::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: var(--secondary-gradient);
            transition: all 0.4s cubic-bezier(0.4, 0, 0.2, 1);
            z-index: -1;
            border-radius: 15px;
        }

        .navbar-nav .nav-link:hover::before,
        .navbar-nav .nav-link.active::before {
            left: 0;
        }

        .navbar-nav .nav-link:hover,
        .navbar-nav .nav-link.active {
            color: white !important;
            transform: translateY(-3px) scale(1.05);
            box-shadow: 0 10px 25px rgba(79, 172, 254, 0.4);
            text-shadow: none;
        }

        .navbar-nav .nav-link i {
            margin-right: 8px;
            transition: transform 0.3s ease;
        }

        .navbar-nav .nav-link:hover i {
            transform: scale(1.2) rotate(10deg);
        }

        /* Dropdown for light theme */
        .dropdown-menu {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(30px);
            -webkit-backdrop-filter: blur(30px);
            border: 1px solid rgba(102, 126, 234, 0.1);
            border-radius: 20px;
            box-shadow: 0 10px 40px rgba(102, 126, 234, 0.15);
            padding: 15px;
            margin-top: 10px;
            min-width: 250px;
            animation: dropdown-appear 0.4s cubic-bezier(0.4, 0, 0.2, 1);
        }

        @keyframes dropdown-appear {
            from {
                opacity: 0;
                transform: translateY(-20px) scale(0.95);
            }
            to {
                opacity: 1;
                transform: translateY(0) scale(1);
            }
        }

        .dropdown-item {
            color: #2c3e50;
            border-radius: 12px;
            padding: 12px 18px;
            transition: all 0.3s ease;
            font-weight: 500;
            position: relative;
            overflow: hidden;
        }

        .dropdown-item::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: var(--accent-gradient);
            transition: all 0.3s ease;
            z-index: -1;
        }

        .dropdown-item:hover::before {
            left: 0;
        }

        .dropdown-item:hover {
            color: white;
            transform: translateX(10px) scale(1.02);
            box-shadow: 0 5px 15px rgba(250, 112, 154, 0.3);
        }

        .dropdown-item i {
            width: 20px;
            margin-right: 10px;
            transition: transform 0.3s ease;
        }

        .dropdown-item:hover i {
            transform: rotate(15deg) scale(1.1);
        }

        /* Advanced search bar */
        .search-container {
            position: relative;
            width: 350px;
            max-width: 100%;
        }

        .search-wrapper {
            position: relative;
            overflow: hidden;
            border-radius: 25px;
            background: rgba(102, 126, 234, 0.1);
            backdrop-filter: blur(10px);
            border: 1px solid rgba(102, 126, 234, 0.2);
            transition: all 0.4s ease;
        }

        .search-wrapper:hover,
        .search-wrapper:focus-within {
            background: rgba(102, 126, 234, 0.15);
            border-color: rgba(102, 126, 234, 0.4);
            box-shadow: 0 8px 25px rgba(102, 126, 234, 0.2);
            transform: translateY(-2px);
        }

        .search-input {
            background: transparent;
            border: none;
            padding: 15px 20px 15px 55px;
            color: #2c3e50;
            font-weight: 500;
            width: 100%;
            transition: all 0.3s ease;
        }

        .search-input::placeholder {
            color: rgba(44, 62, 80, 0.6);
        }

        .search-input:focus {
            outline: none;
            color: #2c3e50;
        }

        .search-icon {
            position: absolute;
            left: 20px;
            top: 50%;
            transform: translateY(-50%);
            color: #667eea;
            font-size: 1.1rem;
            transition: all 0.3s ease;
        }

        .search-wrapper:hover .search-icon,
        .search-wrapper:focus-within .search-icon {
            color: #667eea;
            transform: translateY(-50%) scale(1.2) rotate(10deg);
        }

        /* Premium action buttons */
        .action-buttons .btn {
            border-radius: 15px;
            padding: 12px 16px;
            margin: 0 5px;
            transition: all 0.4s cubic-bezier(0.4, 0, 0.2, 1);
            position: relative;
            overflow: hidden;
            font-weight: 600;
            border: 2px solid transparent;
        }

        .btn-glass {
            background: rgba(102, 126, 234, 0.1);
            backdrop-filter: blur(10px);
            color: #2c3e50;
            border: 1px solid rgba(102, 126, 234, 0.2);
        }

        .btn-glass::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: var(--secondary-gradient);
            transition: all 0.4s ease;
            z-index: -1;
        }

        .btn-glass:hover::before {
            left: 0;
        }

        .btn-glass:hover {
            color: white;
            transform: translateY(-5px) scale(1.05);
            box-shadow: 0 12px 30px rgba(79, 172, 254, 0.4);
            border-color: transparent;
        }

        .btn-premium {
            background: var(--accent-gradient);
            color: white;
            border: none;
            box-shadow: 0 8px 25px rgba(250, 112, 154, 0.3);
        }

        .btn-premium:hover {
            color: white;
            transform: translateY(-5px) scale(1.05);
            box-shadow: 0 15px 35px rgba(250, 112, 154, 0.5);
            filter: brightness(1.1);
        }

        /* Animated cart badge */
        .cart-badge {
            background: var(--accent-gradient);
            border: 2px solid white;
            box-shadow: 0 4px 15px rgba(250, 112, 154, 0.4);
            animation: cart-pulse 2s ease-in-out infinite;
            font-weight: 700;
        }

        @keyframes cart-pulse {
            0%, 100% { 
                transform: translate(-50%, -50%) scale(1);
                box-shadow: 0 4px 15px rgba(250, 112, 154, 0.4);
            }
            50% { 
                transform: translate(-50%, -50%) scale(1.15);
                box-shadow: 0 6px 20px rgba(250, 112, 154, 0.6);
            }
        }

        /* Mobile enhancements */
        @media (max-width: 991px) {
            .ultra-navbar {
                margin: 0;
                border-radius: 0;
            }

            .search-container {
                width: 100%;
                margin: 15px 0;
            }

            .action-buttons {
                justify-content: center;
                margin-top: 15px;
                flex-wrap: wrap;
            }

            .navbar-brand {
                font-size: 1.7rem;
            }

            .navbar-nav .nav-link {
                margin: 5px 0;
            }
        }

        /* Enhanced toggler for light theme */
        .navbar-toggler {
            border: 2px solid rgba(102, 126, 234, 0.3);
            border-radius: 12px;
            padding: 8px 12px;
            background: rgba(102, 126, 234, 0.1);
            backdrop-filter: blur(10px);
            transition: all 0.3s ease;
        }

        .navbar-toggler:hover {
            background: rgba(102, 126, 234, 0.2);
            border-color: rgba(102, 126, 234, 0.5);
            transform: scale(1.05);
        }

        .navbar-toggler:focus {
            box-shadow: 0 0 0 0.2rem rgba(102, 126, 234, 0.5);
        }

        .navbar-toggler-icon {
            background-image: url("data:image/svg+xml,%3csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 30 30'%3e%3cpath stroke='rgba%28102, 126, 234, 1%29' stroke-linecap='round' stroke-miterlimit='10' stroke-width='3' d='M4 7h22M4 15h22M4 23h22'/%3e%3c/svg%3e");
        }

        /* Scroll indicator */
        .scroll-indicator {
            position: absolute;
            bottom: -3px;
            left: 0;
            height: 3px;
            background: var(--secondary-gradient);
            border-radius: 0 0 25px 25px;
            transition: width 0.3s ease;
            z-index: 10;
        }

        /* Custom animations */
        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .navbar-nav {
            animation: fadeInUp 0.8s ease-out;
        }

        .search-container {
            animation: fadeInUp 0.8s ease-out 0.2s both;
        }

        .action-buttons {
            animation: fadeInUp 0.8s ease-out 0.4s both;
        }
    </style>
</head>
<body>
    <div class="bg-animation"></div>
    
    <nav class="navbar navbar-expand-lg ultra-navbar" id="mainNavbar">
        <div class="scroll-indicator" id="scrollIndicator"></div>
        <div class="container-fluid px-4">
            <a class="navbar-brand" href="#" data-text="Ecommerce">
                E<span>commerce</span>
            </a>
            
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarContent">
                <span class="navbar-toggler-icon"></span>
            </button>

            <div class="collapse navbar-collapse" id="navbarContent">
                <ul class="navbar-nav me-auto mb-0 mb-lg-0">
                    <li class="nav-item">
                        <a class="nav-link active" href="index.jsp">
                            <i class="fas fa-home"></i>Home
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="Products.jsp">
                            <i class="fas fa-box-open"></i>Products
                        </a>
                    </li>
                    <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown">
                            <i class="fas fa-sign-in-alt"></i>Logins
                        </a>
                        <ul class="dropdown-menu">
                            <li>
                                <a class="dropdown-item" href="/EcommerceWebsite/view/customer/CustomerLogin.jsp">
                                    <i class="fas fa-user"></i>Customer
                                </a>
                            </li>
                            <li>
                                <a class="dropdown-item" href="/EcommerceWebsite/view/employee/EmployeeLogin.jsp">
                                    <i class="fas fa-briefcase"></i>Employee
                                </a>
                            </li>
                            <li><hr class="dropdown-divider"></li>
                            <li>
                                <a class="dropdown-item" href="/EcommerceWebsite/view/admin/AdminLogin.jsp">
                                    <i class="fas fa-user-shield"></i>Admin
                                </a>
                            </li>
                        </ul>
                    </li>
                    <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown">
                            <i class="fas fa-ellipsis-h"></i>More
                        </a>
                        <ul class="dropdown-menu">
                            <li><a class="dropdown-item" href="#">
                                <i class="fas fa-info-circle"></i>About Us
                            </a></li>
                            <li><a class="dropdown-item" href="#">
                                <i class="fas fa-phone"></i>Contact
                            </a></li>
                            <li><hr class="dropdown-divider"></li>
                            <li><a class="dropdown-item" href="#">
                                <i class="fas fa-question-circle"></i>FAQ
                            </a></li>
                        </ul>
                    </li>
                </ul>

                <div class="search-container me-4">
                    <div class="search-wrapper">
                        <i class="fas fa-search search-icon"></i>
                        <input class="search-input" type="search" placeholder="Search amazing products...">
                    </div>
                </div>

                <div class="action-buttons d-flex align-items-center">
                    <a href="WishList.jsp" class="btn btn-glass" title="Wishlist">
                        <i class="fas fa-heart"></i>
                    </a>
                    <a href="/EcommerceWebsite/view/admin/AdminLogin.jsp" class="btn btn-glass">
                        <i class="fas fa-user-shield me-1"></i>Admin
                    </a>
                    <a href="/EcommerceWebsite/view/customer/showCart.jsp" class="btn btn-premium position-relative">
                        <i class="fas fa-shopping-cart me-1"></i>Cart
                        <span class="position-absolute top-0 start-100 translate-middle badge rounded-pill cart-badge">
                            3
                        </span>
                    </a>
                </div>
            </div>
        </div>
    </nav>

    <script src="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.0/js/bootstrap.bundle.min.js"></script>
    <script>
        // Advanced navbar scroll effects
        let lastScrollTop = 0;
        const navbar = document.getElementById('mainNavbar');
        const scrollIndicator = document.getElementById('scrollIndicator');

        window.addEventListener('scroll', () => {
            const scrollTop = window.pageYOffset || document.documentElement.scrollTop;
            const windowHeight = document.documentElement.scrollHeight - document.documentElement.clientHeight;
            const scrolled = (scrollTop / windowHeight) * 100;

            // Update scroll indicator
            scrollIndicator.style.width = scrolled + '%';

            // Navbar appearance changes
            if (scrollTop > 100) {
                navbar.classList.add('scrolled');
            } else {
                navbar.classList.remove('scrolled');
            }

            // Hide/show navbar on scroll - removed for always sticky
            // if (scrollTop > lastScrollTop && scrollTop > 300) {
            //     navbar.style.transform = 'translateY(-100%)';
            // } else {
            //     navbar.style.transform = 'translateY(0)';
            // }
            lastScrollTop = scrollTop;
        });

        // Magnetic effect for nav links
        document.querySelectorAll('.nav-link').forEach(link => {
            link.addEventListener('mousemove', (e) => {
                const rect = link.getBoundingClientRect();
                const x = e.clientX - rect.left - rect.width / 2;
                const y = e.clientY - rect.top - rect.height / 2;
                
                link.style.transform = `translate(${x * 0.1}px, ${y * 0.1}px) scale(1.05)`;
            });

            link.addEventListener('mouseleave', () => {
                link.style.transform = '';
            });
        });

        // Enhanced ripple effect
        document.querySelectorAll('.btn').forEach(button => {
            button.addEventListener('click', function(e) {
                const ripple = document.createElement('span');
                const rect = this.getBoundingClientRect();
                const size = Math.max(rect.width, rect.height);
                const x = e.clientX - rect.left - size / 2;
                const y = e.clientY - rect.top - size / 2;
                
                ripple.style.cssText = `
                    position: absolute;
                    border-radius: 50%;
                    background: rgba(255, 255, 255, 0.6);
                    width: ${size}px;
                    height: ${size}px;
                    left: ${x}px;
                    top: ${y}px;
                    transform: scale(0);
                    animation: ripple-animation 0.6s ease-out;
                    pointer-events: none;
                `;
                
                this.appendChild(ripple);
                setTimeout(() => ripple.remove(), 600);
            });
        });

        // Search input focus effects for light theme
        const searchInput = document.querySelector('.search-input');
        searchInput.addEventListener('focus', () => {
            searchInput.parentElement.style.background = 'rgba(102, 126, 234, 0.2)';
        });

        searchInput.addEventListener('blur', () => {
            searchInput.parentElement.style.background = 'rgba(102, 126, 234, 0.1)';
        });
    </script>

    <style>
        @keyframes ripple-animation {
            to {
                transform: scale(4);
                opacity: 0;
            }
        }
    </style>
</body>
</html>