<%@ page pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<h3 class="mb-3 text-uppercase text-primary fw-bold">Quản Lý Người Dùng</h3>

<c:if test="${not empty message}">
    <div class="alert alert-info alert-dismissible fade show">
        ${message}
        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
</c:if>

<ul class="nav nav-tabs" id="myTab" role="tablist">
    <li class="nav-item">
        <button class="nav-link ${not empty formUser.id ? 'active' : ''}" id="edit-tab" data-bs-toggle="tab" data-bs-target="#edit" type="button">CẬP NHẬT NGƯỜI DÙNG</button>
    </li>
    <li class="nav-item">
        <button class="nav-link ${empty formUser.id ? 'active' : ''}" id="list-tab" data-bs-toggle="tab" data-bs-target="#list" type="button">DANH SÁCH NGƯỜI DÙNG</button>
    </li>
</ul>

<div class="tab-content p-4 border border-top-0 bg-white shadow-sm rounded-bottom">
    
    <div class="tab-pane fade ${not empty formUser.id ? 'show active' : ''}" id="edit">
        <form method="post" class="row g-3">
            <div class="col-md-6">
                <label class="form-label fw-bold">Tên đăng nhập</label>
                <input type="text" class="form-control" name="id" value="${formUser.id}" placeholder="Nhập tên đăng nhập..." required>
            </div>
            <div class="col-md-6">
                <label class="form-label fw-bold">Mật khẩu</label>
                <input type="text" class="form-control" name="password" value="${formUser.password}" placeholder="Nhập mật khẩu..." required>
            </div>
            <div class="col-md-6">
                <label class="form-label fw-bold">Họ và tên</label>
                <input type="text" class="form-control" name="fullname" value="${formUser.fullname}" placeholder="Nhập họ và tên đầy đủ...">
            </div>
            <div class="col-md-6">
                <label class="form-label fw-bold">Địa chỉ Email</label>
                <input type="email" class="form-control" name="email" value="${formUser.email}" placeholder="example@email.com">
            </div>
            
            <div class="col-12">
                <label class="form-label fw-bold">Vai trò</label> <br>
                <div class="form-check form-check-inline">
                    <input class="form-check-input" type="radio" name="admin" value="true" ${formUser.admin ? 'checked' : ''}>
                    <label class="form-check-label text-danger fw-bold">Quản trị viên (Admin)</label>
                </div>
                <div class="form-check form-check-inline">
                    <input class="form-check-input" type="radio" name="admin" value="false" ${!formUser.admin ? 'checked' : ''} checked>
                    <label class="form-check-label text-primary fw-bold">Người dùng (User)</label>
                </div>
            </div>
            
            <div class="col-12 text-end mt-3">
                <button formaction="<c:url value='/admin/user/create'/>" class="btn btn-primary px-4 fw-bold">
                    <i class="fa-solid fa-plus me-1"></i> Thêm mới
                </button>
                <button formaction="<c:url value='/admin/user/update'/>" class="btn btn-success px-4 fw-bold">
                    <i class="fa-solid fa-floppy-disk me-1"></i> Cập nhật
                </button>
                <button formaction="<c:url value='/admin/user/delete'/>" class="btn btn-danger px-4 fw-bold" onclick="return confirm('Bạn có chắc muốn xóa người dùng này không?');">
                    <i class="fa-solid fa-trash me-1"></i> Xóa
                </button>
                <button formaction="<c:url value='/admin/user/reset'/>" class="btn btn-secondary px-4 fw-bold">
                    <i class="fa-solid fa-rotate-right me-1"></i> Làm mới
                </button>
            </div>
        </form>
    </div>

    <div class="tab-pane fade ${empty formUser.id ? 'show active' : ''}" id="list">
        <table class="table table-hover table-bordered align-middle shadow-sm">
            <thead class="table-dark text-center">
                <tr>
                    <th>Tên đăng nhập</th>
                    <th>Họ và tên</th>
                    <th>Email</th>
                    <th>Vai trò</th>
                    <th>Hành động</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="u" items="${users}">
                    <tr>
                        <td class="fw-bold text-primary">${u.id}</td>
                        <td>${u.fullname}</td>
                        <td>${u.email}</td>
                        <td class="text-center">
                            <span class="badge ${u.admin ? 'bg-danger' : 'bg-primary'}">
                                ${u.admin ? 'Quản trị viên' : 'Người dùng'}
                            </span>
                        </td>
                        <td class="text-center">
                            <a href="<c:url value='/admin/user/edit?id=${u.id}'/>" class="btn btn-sm btn-warning fw-bold">
                                <i class="fa-solid fa-pen-to-square"></i> Sửa
                            </a>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
</div>