<%@ page pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<div class="row justify-content-center">
    <div class="col-md-8">
        <div class="card shadow-sm border-0 mt-4" style="border-radius: 15px;">
            <div class="card-header bg-white border-0 pt-4 pb-0">
                <h4 class="fw-bold text-primary"><i class="fa-solid fa-cloud-arrow-up me-2"></i>Đăng Video Mới</h4>
                <p class="text-muted small">Chia sẻ video yêu thích của bạn với cộng đồng PolyOE.</p>
            </div>
            
            <div class="card-body p-4">
                <c:if test="${not empty message}">
                    <div class="alert alert-success alert-dismissible fade show">
                        ${message}
                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                    </div>
                </c:if>
                <c:if test="${not empty error}">
                    <div class="alert alert-danger alert-dismissible fade show">
                        ${error}
                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                    </div>
                </c:if>

                <form action="<c:url value='/upload-video'/>" method="post">
                    
                    <div class="mb-3">
                        <label class="form-label fw-bold">Mã Video (Youtube ID) <span class="text-danger">*</span></label>
                        <input type="text" class="form-control bg-light" name="id" placeholder="Ví dụ: dQw4w9WgXcQ" required>
                        <div class="form-text">Mã nằm sau dấu "v=" trên link Youtube.</div>
                    </div>

                    <div class="mb-3">
                        <label class="form-label fw-bold">Tiêu đề Video <span class="text-danger">*</span></label>
                        <input type="text" class="form-control" name="title" placeholder="Nhập tiêu đề video..." required>
                    </div>

                    <div class="mb-3">
                        <label class="form-label fw-bold">Link Ảnh bìa (Poster)</label>
                        <input type="text" class="form-control" name="poster" placeholder="Để trống để tự động lấy ảnh từ Youtube">
                    </div>

                    <div class="mb-3">
                        <label class="form-label fw-bold">Mô tả</label>
                        <textarea class="form-control" name="description" rows="4" placeholder="Viết gì đó về video này..."></textarea>
                    </div>

                    <div class="text-end">
                        <a href="<c:url value='/index'/>" class="btn btn-light me-2">Hủy bỏ</a>
                        <button type="submit" class="btn btn-primary px-4 fw-bold">
                            <i class="fa-solid fa-paper-plane me-2"></i>Đăng Ngay
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>