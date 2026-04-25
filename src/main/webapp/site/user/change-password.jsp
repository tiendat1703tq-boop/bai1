<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<div class="row justify-content-center">
    <div class="col-md-6 col-lg-5">
        <div class="card border-0 shadow-sm mt-4 rounded-3">
            
            <div class="card-header bg-white border-bottom-0 pt-4 pb-0 text-center">
                <h3 class="fw-bold text-uppercase" style="color: #ff6b00;">
                    <i class="fa-solid fa-shield-halved me-2"></i>Đổi Mật Khẩu
                </h3>
                <p class="text-muted small mb-0">Bảo vệ tài khoản của bạn an toàn hơn</p>
            </div>

            <div class="card-body p-4">
                
                <c:if test="${not empty message}">
                    <div class="alert ${error ? 'alert-danger' : 'alert-success'} alert-dismissible fade show shadow-sm" role="alert">
                        <i class="${error ? 'fa-solid fa-circle-exclamation' : 'fa-solid fa-circle-check'} me-2"></i>
                        ${message}
                        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                    </div>
                </c:if>

                <form action="<c:url value='/change-password'/>" method="post">
                    
                    <div class="mb-3">
                        <label for="currentPassword" class="form-label fw-bold text-secondary">
                            <i class="fa-solid fa-key me-1"></i> Mật khẩu hiện tại
                        </label>
                        <input type="password" class="form-control" id="currentPassword" name="currentPassword" required placeholder="Nhập mật khẩu đang dùng...">
                    </div>

                    <div class="mb-3">
                        <label for="newPassword" class="form-label fw-bold text-secondary">
                            <i class="fa-solid fa-lock me-1"></i> Mật khẩu mới
                        </label>
                        <input type="password" class="form-control" id="newPassword" name="newPassword" required placeholder="Nhập mật khẩu mới mong muốn...">
                    </div>

                    <div class="mb-3">
                        <label for="confirmPassword" class="form-label fw-bold text-secondary">
                            <i class="fa-solid fa-check-double me-1"></i> Xác nhận mật khẩu mới
                        </label>
                        <input type="password" class="form-control" id="confirmPassword" name="confirmPassword" required placeholder="Nhập lại mật khẩu mới lần nữa...">
                    </div>

                    <div class="d-grid gap-2 mt-4">
                        <button type="submit" class="btn text-white fw-bold rounded-pill shadow-sm py-2" style="background-color: #ff9900; transition: all 0.3s;">
                            <i class="fa-solid fa-floppy-disk me-2"></i> Lưu Mật Khẩu Mới
                        </button>
                    </div>
                    
                </form>
            </div>
            
            <div class="card-footer bg-white text-center py-3 border-top-0 rounded-bottom-3">
                <a href="<c:url value='/index'/>" class="text-decoration-none text-muted fw-bold hover-link">
                    <i class="fa-solid fa-arrow-left me-1"></i> Quay lại trang chủ
                </a>
            </div>
        </div>
    </div>
</div>