<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<nav class="navbar navbar-expand-lg navbar-dark fixed-top" id="custom-header">
    <div class="container-fluid">
        <a class="navbar-brand custom-brand" href="<c:url value='/index'/>">
             YT Premium
        </a>
        
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav ms-auto align-items-center">
                
                <c:if test="${sessionScope.user.admin}">
                    <li class="nav-item me-2">
                        <a href="<c:url value='/admin'/>" class="btn btn-danger btn-sm fw-bold shadow-sm px-3 rounded-pill">
                            <i class="fa-solid fa-screwdriver-wrench me-1"></i> Quản Trị
                        </a>
                    </li>
                </c:if>

                <c:if test="${not empty sessionScope.user}">
                    
                    <li class="nav-item me-2">
                        <a href="<c:url value='/upload-video'/>" class="btn btn-outline-primary btn-sm fw-bold shadow-sm px-3 rounded-pill" style="border-width: 2px;">
                            <i class="fa-solid fa-cloud-arrow-up me-1"></i> Đăng Video
                        </a>
                    </li>

                    <li class="nav-item">
                        <a class="nav-link custom-link" href="<c:url value='/favorites'/>">
                            Yêu Thích
                        </a>
                    </li>
                </c:if>

                <li class="nav-item dropdown ms-2">
                    <a class="nav-link dropdown-toggle custom-link" href="#" role="button" data-bs-toggle="dropdown">
                        <c:out value="${sessionScope.user.fullname}" default="Tài Khoản" />
                    </a>
                    <ul class="dropdown-menu custom-dropdown dropdown-menu-end">
                        
                        <c:if test="${empty sessionScope.user}">
                            <li><a class="dropdown-item" href="<c:url value='/login'/>">Đăng Nhập</a></li>
                            <li><a class="dropdown-item" href="<c:url value='/forgot-password'/>">Quên mật khẩu</a></li>
                            <li><a class="dropdown-item" href="<c:url value='/register'/>">Đăng Ký</a></li>
                        </c:if>
                        
                        <c:if test="${not empty sessionScope.user}">
                            <li><a class="dropdown-item" href="<c:url value='/change-password'/>">Đổi mật khẩu</a></li>
                            <li><a class="dropdown-item" href="<c:url value='/edit-profile'/>">Hồ Sơ cá nhân</a></li>
                            <li><hr class="dropdown-divider"></li>
                            <li><a class="dropdown-item text-danger fw-bold" href="<c:url value='/logout'/>">Đăng xuất</a></li>
                        </c:if>
                    </ul>
                </li>
            </ul>
        </div>
    </div>
</nav>