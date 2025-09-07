
    <nav class="navbar navbar-expand-lg navbar-light bg-dark sticky-top mt-0">
        <div class="container">
            <a class="navbar-brand" href="#">E<span>commerce</span></a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarSupportedContent">
                <span class="navbar-toggler-icon"></span>
            </button>
            
            <div class="collapse navbar-collapse" id="navbarSupportedContent">
                <ul class="navbar-nav me-auto mb-0 mb-lg-0">
                    <li class="nav-item">
                        <a class="nav-link active" href="index.jsp">Home</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="Products.jsp">Product</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="CustomerLogin.jsp">Customer</a>
                    </li>
                    <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle" href="#" id="navbarDropdown" role="button" data-bs-toggle="dropdown">
                            More
                        </a>
                        <ul class="dropdown-menu">
                            <li><a class="dropdown-item" href="#">About Us</a></li>
                            <li><a class="dropdown-item" href="#">Contact</a></li>
                            <li><hr class="dropdown-divider"></li>
                            <li><a class="dropdown-item" href="#">FAQ</a></li>
                        </ul>
                    </li>
                </ul>
                
                <div class="search-box">
                    <i class="fas fa-search search-icon"></i>
                    <input class="form-control search-input" type="search" placeholder="Search products...">
                </div>
                
                <div class="ms-3 d-flex">
                    <a href="WishList.jsp" class="btn btn-outline-white bg-white me-2"><i class="fas fa-heart"></i></a>
                    <a href="/EcommerceWebsite/CustomerLogin.jsp" class="btn btn-outline-white bg-white me-2"><i class="fas fa-user"></i></a>
                    <a href="showCart.jsp" class="btn btn-outline-white bg-white position-relative">
                        <i class="fas fa-shopping-cart"></i>
                        <span class="position-absolute top-0 start-100 translate-middle badge rounded-pill bg-danger">
                            3
                        </span>
                    </a>
                </div>
            </div>
        </div>
    </nav>
