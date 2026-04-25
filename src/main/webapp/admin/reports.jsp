<%@ page pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<h3 class="mb-3 text-uppercase text-primary fw-bold">Báo Cáo & Thống Kê</h3>

<ul class="nav nav-tabs" id="myTab" role="tablist">
    <li class="nav-item">
        <button class="nav-link ${empty tab ? 'active' : ''}" id="fav-tab" data-bs-toggle="tab" data-bs-target="#fav" type="button">THỐNG KÊ LƯỢT THÍCH</button>
    </li>
    <li class="nav-item">
        <button class="nav-link ${tab == 'tab2' ? 'active' : ''}" id="fav-user-tab" data-bs-toggle="tab" data-bs-target="#fav-user" type="button">NGƯỜI DÙNG YÊU THÍCH</button>
    </li>
    <li class="nav-item">
        <button class="nav-link ${tab == 'tab3' ? 'active' : ''}" id="share-tab" data-bs-toggle="tab" data-bs-target="#share" type="button">LƯỢT CHIA SẺ</button>
    </li>
</ul>

<div class="tab-content p-4 border border-top-0 bg-white shadow-sm rounded-bottom" id="myTabContent">
    
    <div class="tab-pane fade ${empty tab ? 'show active' : ''}" id="fav" role="tabpanel">
        <table class="table table-bordered table-hover text-center shadow-sm align-middle">
            <thead class="table-dark">
                <tr>
                    <th>Tiêu đề Video</th>
                    <th>Tổng lượt thích</th>
                    <th>Mới nhất</th>
                    <th>Cũ nhất</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="item" items="${favStats}">
                    <tr>
                        <td class="text-start fw-bold text-primary">${item[0]}</td> 
                        <td class="fw-bold fs-5">${item[1]}</td> 
                        <td><fmt:formatDate value="${item[2]}" pattern="dd-MM-yyyy"/></td> 
                        <td><fmt:formatDate value="${item[3]}" pattern="dd-MM-yyyy"/></td> 
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>

    <div class="tab-pane fade ${tab == 'tab2' ? 'show active' : ''}" id="fav-user" role="tabpanel">
        
        <form action="<c:url value='/admin/reports'/>" method="get" class="row g-3 mb-4 align-items-center bg-light p-3 rounded border">
            <div class="col-auto">
                <label class="col-form-label fw-bold"><i class="fa-solid fa-filter me-2"></i>Chọn Video:</label>
            </div>
            <div class="col-auto flex-grow-1">
                <select name="vid" class="form-select" onchange="this.form.submit()">
                    <option value="">-- Vui lòng chọn một video --</option>
                    <c:forEach var="v" items="${vidList}">
                        <option value="${v.id}" ${v.id == vidSelected ? 'selected' : ''}>${v.title}</option>
                    </c:forEach>
                </select>
            </div>
        </form>

        <table class="table table-bordered table-hover shadow-sm align-middle">
            <thead class="table-dark text-center">
                <tr>
                    <th>Tên đăng nhập</th>
                    <th>Họ và tên</th>
                    <th>Email</th>
                    <th>Ngày thích</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="fav" items="${favUsers}">
                    <tr>
                        <td class="fw-bold text-center">${fav.user.id}</td>
                        <td>${fav.user.fullname}</td>
                        <td>${fav.user.email}</td>
                        <td class="text-center"><fmt:formatDate value="${fav.likeDate}" pattern="dd-MM-yyyy"/></td>
                    </tr>
                </c:forEach>
                <c:if test="${empty favUsers && not empty vidSelected}">
                    <tr><td colspan="4" class="text-center text-muted fst-italic py-3">Chưa có ai thích video này.</td></tr>
                </c:if>
                <c:if test="${empty vidSelected}">
                     <tr><td colspan="4" class="text-center text-muted fst-italic py-3">Vui lòng chọn video để xem danh sách.</td></tr>
                </c:if>
            </tbody>
        </table>
    </div>

    <div class="tab-pane fade ${tab == 'tab3' ? 'show active' : ''}" id="share" role="tabpanel">
        
        <form action="<c:url value='/admin/reports'/>" method="get" class="row g-3 mb-4 align-items-center bg-light p-3 rounded border">
            <div class="col-auto">
                <label class="col-form-label fw-bold"><i class="fa-solid fa-filter me-2"></i>Chọn Video:</label>
            </div>
            <div class="col-auto flex-grow-1">
                <select name="vidShare" class="form-select" onchange="this.form.submit()">
                    <option value="">-- Vui lòng chọn một video --</option>
                    <c:forEach var="v" items="${vidList}">
                        <option value="${v.id}" ${v.id == vidShareSelected ? 'selected' : ''}>${v.title}</option>
                    </c:forEach>
                </select>
            </div>
        </form>

        <table class="table table-bordered table-hover shadow-sm align-middle">
            <thead class="table-dark text-center">
                <tr>
                    <th>Người gửi</th>
                    <th>Email người gửi</th>
                    <th>Email người nhận</th>
                    <th>Ngày gửi</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="share" items="${shareList}">
                    <tr>
                        <td class="fw-bold">${share.user.fullname}</td>
                        <td>${share.user.email}</td>
                        <td>${share.emails}</td>
                        <td class="text-center"><fmt:formatDate value="${share.shareDate}" pattern="dd-MM-yyyy"/></td>
                    </tr>
                </c:forEach>
                 <c:if test="${empty shareList && not empty vidShareSelected}">
                    <tr><td colspan="4" class="text-center text-muted fst-italic py-3">Chưa có lượt chia sẻ nào cho video này.</td></tr>
                </c:if>
                 <c:if test="${empty vidShareSelected}">
                     <tr><td colspan="4" class="text-center text-muted fst-italic py-3">Vui lòng chọn video để xem danh sách.</td></tr>
                </c:if>
            </tbody>
        </table>
    </div>
</div>