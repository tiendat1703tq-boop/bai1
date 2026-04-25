<%@ page pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<style>
    /* 1. Nền trắng và Shadow nhẹ */
    .admin-navbar {
        background-color: #ffffff;
        box-shadow: 0 4px 20px rgba(0,0,0,0.05);
        padding-top: 1rem;
        padding-bottom: 1rem;
    }

    /* 2. Đường viền dưới cùng (Gradient hồng) */
    .admin-border-bottom {
        height: 4px;
        background: linear-gradient(to right, #ff758c, #ff7eb3);
        width: 100%;
    }

    /* 3. Logo Admin (Gradient) */
    .brand-admin {
        font-weight: 800;
        font-size: 1.4rem;
        background: linear-gradient(to right, #d63384, #dc3545); /* Hồng đậm sang Đỏ */
        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
        text-transform: uppercase;
        letter-spacing: 1px;
    }

    /* 4. Link Menu (Màu đỏ rượu vang - Dễ đọc) */
    .nav-link-admin {
        color: #4a0e1c !important; /* Màu đỏ sẫm đồng bộ với footer */
        font-weight: 600;
        margin-left: 15px;
        transition: all 0.3s;
        text-transform: uppercase;
        font-size: 0.9rem;
    }

    .nav-link-admin:hover {
        color: #d63384 !important; /* Hover ra màu hồng tươi */
        transform: translateY(-2px);
    }

    /* 5. Nút "Xem Trang Web" */
    .btn-site-view {
        background: linear-gradient(to right, #ff758c, #ff7eb3);
        color: white;
        border: none;
        border-radius: 20px;
        padding: 6px 20px;
        font-weight: 600;
        box-shadow: 0 4px 10px rgba(255, 117, 140, 0.3);
        transition: 0.3s;
    }

    .btn-site-view:hover {
        background: linear-gradient(to right, #ff5e62, #ff9966); /* Đổi màu khi hover */
        color: white;
        transform: translateY(-2px);
    }
</style>

<nav class="navbar navbar-expand-lg admin-navbar sticky-top">
    <div class="container">
        <a class="navbar-brand brand-admin" href="<c:url value='/admin'/>">
            <i class="fa-solid fa-user-shield me-2" style="background: linear-gradient(to right, #d63384, #dc3545); -webkit-background-clip: text; -webkit-text-fill-color: transparent;"></i>
            Quản Trị Viên
        </a>
        
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#adminNavbar">
            <span class="navbar-toggler-icon" style="filter: invert(1);"></span> </button>

        <div class="collapse navbar-collapse" id="adminNavbar">
            <ul class="navbar-nav ms-auto align-items-center">
                <li class="nav-item">
                    <a class="nav-link nav-link-admin" href="<c:url value='/admin'/>">Trang chủ</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link nav-link-admin" href="<c:url value='/admin/videos'/>">Video</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link nav-link-admin" href="<c:url value='/admin/users'/>">Người dùng</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link nav-link-admin" href="<c:url value='/admin/reports'/>">Báo cáo</a>
                </li>
                
                <li class="nav-item ms-4">
                    <a class="btn btn-site-view btn-sm" href="<c:url value='/index'/>">
                        <i class="fa-solid fa-arrow-right-from-bracket me-1"></i> Về Website
                    </a>
                </li>
            </ul>
        </div>
    </div>
</nav>

<div class="admin-border-bottom"></div>