<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<div class="row justify-content-center">
    <div class="col-md-8 col-lg-6">
        <div class="card border-0 shadow-sm mt-4 rounded-3">
            
            <div class="card-header bg-white border-bottom-0 pt-4 pb-0 text-center">
                <h3 class="fw-bold text-uppercase" style="color: #ff6b00;">
                    <i class="fa-solid fa-user-pen me-2"></i>Cập Nhật Hồ Sơ
                </h3>
            </div>

            <div class="card-body p-4">
                <c:if test="${not empty message}">
                    <div class="alert ${error ? 'alert-danger' : 'alert-success'} alert-dismissible fade show shadow-sm">
                        <i class="${error ? 'fa-solid fa-circle-exclamation' : 'fa-solid fa-circle-check'} me-2"></i>
                        ${message}
                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                    </div>
                </c:if>

                <form action="<c:url value='/edit-profile'/>" method="post">
                    <div class="row g-3">
                        
                        <div class="col-md-6">
                            <label class="form-label fw-bold text-secondary">
                                <i class="fa-solid fa-user me-1"></i> Tên đăng nhập
                            </label>
                            <input type="text" class="form-control bg-light text-muted" value="${sessionScope.user.id}" readonly>
                        </div>
                        
                        <div class="col-md-6">
                            <label class="form-label fw-bold text-secondary">
                                <i class="fa-solid fa-key me-1"></i> Mật khẩu
                            </label>
                            <input type="password" class="form-control bg-light text-muted" value="${sessionScope.user.password}" readonly>
                            <div class="text-end mt-1">
                                <small>
                                    <a href="<c:url value='/change-password'/>" class="text-decoration-none text-primary fw-bold hover-link">
                                        <i class="fa-solid fa-arrow-rotate-right me-1"></i>Đổi mật khẩu?
                                    </a>
                                </small>
                            </div>
                        </div>

                        <div class="col-12">
                            <label class="form-label fw-bold">
                                <i class="fa-solid fa-id-card me-1"></i> Họ và tên
                            </label>
                            <input type="text" class="form-control" name="fullname" value="${sessionScope.user.fullname}" placeholder="Nhập họ tên của bạn..." required>
                        </div>

                        <div class="col-12">
                            <label class="form-label fw-bold">
                                <i class="fa-solid fa-envelope me-1"></i> Địa chỉ Email
                            </label>
                            <input type="email" class="form-control" name="email" value="${sessionScope.user.email}" placeholder="name@example.com" required>
                        </div>

                        <div class="col-12 text-center mt-4">
                            <button type="submit" class="btn text-white fw-bold px-5 py-2 rounded-pill shadow-sm" style="background-color: #ff9900; transition: all 0.3s;">
                                <i class="fa-solid fa-floppy-disk me-2"></i> Lưu Thay Đổi
                            </button>
                        </div>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>