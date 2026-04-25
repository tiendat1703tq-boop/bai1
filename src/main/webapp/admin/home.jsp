<%@ page pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<div class="d-flex justify-content-between flex-wrap flex-md-nowrap align-items-center pt-3 pb-2 mb-4 border-bottom">
    <h1 class="h2 text-uppercase fw-bold text-primary">Bảng Điều Khiển</h1>
    <div class="btn-toolbar mb-2 mb-md-0">
        <span class="text-muted">Hệ thống quản trị PolyOE</span>
    </div>
</div>

<div class="row g-4 mb-5">
    
    <div class="col-md-4">
        <div class="card shadow-sm border-0 border-start border-4 border-primary h-100">
            <div class="card-body">
                <div class="d-flex justify-content-between align-items-center">
                    <div>
                        <h6 class="text-muted fw-bold text-uppercase mb-1">Tổng số Video</h6>
                        <h2 class="mb-0 fw-bold text-dark">${videoCount}</h2>
                    </div>
                    <div class="bg-primary bg-opacity-10 p-3 rounded">
                        <i class="fa-solid fa-video fa-2x text-primary"></i>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <div class="col-md-4">
        <div class="card shadow-sm border-0 border-start border-4 border-success h-100">
            <div class="card-body">
                <div class="d-flex justify-content-between align-items-center">
                    <div>
                        <h6 class="text-muted fw-bold text-uppercase mb-1">Tổng Người dùng</h6>
                        <h2 class="mb-0 fw-bold text-dark">${userCount}</h2>
                    </div>
                    <div class="bg-success bg-opacity-10 p-3 rounded">
                        <i class="fa-solid fa-users fa-2x text-success"></i>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <div class="col-md-4">
        <div class="card shadow-sm border-0 border-start border-4 border-warning h-100">
            <div class="card-body">
                <div class="d-flex justify-content-between align-items-center">
                    <div>
                        <h6 class="text-muted fw-bold text-uppercase mb-1">Tổng Lượt xem</h6>
                        <h2 class="mb-0 fw-bold text-dark">
                            <fmt:formatNumber value="${totalViews}" />
                        </h2>
                    </div>
                    <div class="bg-warning bg-opacity-10 p-3 rounded">
                        <i class="fa-solid fa-eye fa-2x text-warning"></i>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<h4 class="mb-3 text-secondary fw-bold">Chức Năng Nhanh</h4>
<div class="row g-3">
    
    <div class="col-md-3">
        <a href="<c:url value='/admin/videos'/>" class="text-decoration-none">
            <div class="card h-100 shadow-sm hover-card text-center py-4">
                <div class="card-body">
                    <i class="fa-solid fa-film fa-3x text-primary mb-3"></i>
                    <h5 class="card-title fw-bold text-dark">Quản Lý Video</h5>
                    <p class="card-text text-muted small">Thêm, sửa, xóa và quản lý kho video.</p>
                </div>
            </div>
        </a>
    </div>

    <div class="col-md-3">
        <a href="<c:url value='/admin/users'/>" class="text-decoration-none">
            <div class="card h-100 shadow-sm hover-card text-center py-4">
                <div class="card-body">
                    <i class="fa-solid fa-user-gear fa-3x text-success mb-3"></i>
                    <h5 class="card-title fw-bold text-dark">Quản Lý Người Dùng</h5>
                    <p class="card-text text-muted small">Quản lý tài khoản và phân quyền.</p>
                </div>
            </div>
        </a>
    </div>

    <div class="col-md-3">
        <a href="<c:url value='/admin/reports'/>" class="text-decoration-none">
            <div class="card h-100 shadow-sm hover-card text-center py-4">
                <div class="card-body">
                    <i class="fa-solid fa-chart-pie fa-3x text-info mb-3"></i>
                    <h5 class="card-title fw-bold text-dark">Xem Báo Cáo</h5>
                    <p class="card-text text-muted small">Thống kê lượt thích và chia sẻ.</p>
                </div>
            </div>
        </a>
    </div>
    
    <div class="col-md-3">
        <a href="<c:url value='/index'/>" class="text-decoration-none">
            <div class="card h-100 shadow-sm hover-card text-center py-4">
                <div class="card-body">
                    <i class="fa-solid fa-globe fa-3x text-secondary mb-3"></i>
                    <h5 class="card-title fw-bold text-dark">Xem Trang Web</h5>
                    <p class="card-text text-muted small">Xem trang web dưới góc độ người dùng.</p>
                </div>
            </div>
        </a>
    </div>
</div>

<style>
    .hover-card {
        transition: transform 0.2s, box-shadow 0.2s;
        cursor: pointer;
    }
    .hover-card:hover {
        transform: translateY(-5px);
        box-shadow: 0 10px 20px rgba(0,0,0,0.1) !important;
        background-color: #f8f9fa;
    }
</style>