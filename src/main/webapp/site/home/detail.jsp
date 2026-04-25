<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<div class="row">

    <div class="col-md-8">
        
        <div class="card video-detail-card border-0 shadow-sm mb-4">
            
            <div class="video-player-box ratio ratio-16x9 bg-dark">
                <iframe 
                    src="https://www.youtube.com/embed/${video.id}?autoplay=1&rel=0" 
                    title="${video.title}" 
                    allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture" 
                    allowfullscreen>
                </iframe>
            </div>
            
            <div class="card-body p-4">
                <h4 class="fw-bold text-uppercase text-dark mb-2">${video.title}</h4>
                
                <div class="d-flex justify-content-between align-items-center mb-3">
                    <span class="text-muted">
                        <i class="fa-solid fa-eye me-1"></i> 
                        <fmt:formatNumber value="${video.views}" /> lượt xem
                    </span>
                    <span class="text-muted small">
                        Mã Video: <span class="fw-bold text-primary">${video.id}</span>
                    </span>
                </div>

                <div class="d-flex gap-2 pb-3 border-bottom">
                    
                    <%-- LOGIC LIKE/UNLIKE --%>
                    <c:choose>
                        <c:when test="${not empty sessionScope.user and likedVideoIds.contains(video.id)}">
                            <a href="<c:url value='/unlike?id=${video.id}'/>" class="btn btn-danger fw-bold px-4 rounded-pill">
                                <i class="fa-solid fa-heart-crack me-1"></i> Bỏ thích
                            </a>
                        </c:when>
                        <c:otherwise>
                            <a href="<c:url value='/like?id=${video.id}'/>" class="btn btn-primary fw-bold px-4 rounded-pill" style="background-color: #0d6efd;">
                                <i class="fa-regular fa-thumbs-up me-1"></i> Thích
                            </a>
                        </c:otherwise>
                    </c:choose>

                    <a href="<c:url value='/share?id=${video.id}'/>" class="btn btn-warning fw-bold px-4 text-white rounded-pill">
                        <i class="fa-solid fa-share me-1"></i> Chia sẻ
                    </a>
                </div>
                
                <div class="mt-3">
                    <h6 class="fw-bold text-secondary text-uppercase small">Mô tả video</h6>
                    <p class="text-dark" style="white-space: pre-line;">${video.description}</p>
                </div>
            </div>
        </div>

        <div class="card border-0 shadow-sm">
            <div class="card-body p-4">
                <h5 class="fw-bold text-uppercase text-primary mb-3">
                    <i class="fa-regular fa-comments me-2"></i>Bình luận
                </h5>

                <c:choose>
                    <c:when test="${not empty sessionScope.user}">
                        <form action="<c:url value='/comment'/>" method="post" class="mb-4">
                            <input type="hidden" name="videoId" value="${video.id}">
                            <div class="d-flex align-items-start gap-3">
                                <div class="bg-light rounded-circle d-flex justify-content-center align-items-center flex-shrink-0" style="width: 40px; height: 40px;">
                                    <i class="fa-solid fa-user text-secondary"></i>
                                </div>
                                <div class="flex-grow-1">
                                    <div class="input-group">
                                        <input type="text" name="content" class="form-control" placeholder="Viết bình luận công khai..." required autocomplete="off">
                                        <button class="btn btn-primary fw-bold px-3" type="submit">
                                            <i class="fa-solid fa-paper-plane me-1"></i> Gửi
                                        </button>
                                    </div>
                                    <div class="form-text text-muted small ps-1">
                                        Bình luận với tư cách: <strong>${sessionScope.user.fullname}</strong>
                                    </div>
                                </div>
                            </div>
                        </form>
                    </c:when>
                    <c:otherwise>
                        <div class="alert alert-warning d-flex align-items-center mb-4" role="alert">
                            <i class="fa-solid fa-triangle-exclamation me-2"></i>
                            <div>
                                Vui lòng <a href="<c:url value='/login'/>" class="alert-link fw-bold">Đăng nhập</a> để tham gia bình luận video này.
                            </div>
                        </div>
                    </c:otherwise>
                </c:choose>

                <div class="comment-list">
                    <c:forEach var="cmt" items="${comments}">
                        <div class="d-flex gap-3 mb-3 border-bottom pb-3">
                            <div class="bg-secondary bg-opacity-10 rounded-circle d-flex justify-content-center align-items-center flex-shrink-0" style="width: 40px; height: 40px;">
                                <i class="fa-solid fa-user text-primary"></i>
                            </div>
                            
                            <div>
                                <div class="d-flex align-items-center gap-2">
                                    <h6 class="fw-bold mb-0 text-dark">${cmt.user.fullname}</h6>
                                    <small class="text-muted" style="font-size: 0.75rem;">
                                        <fmt:formatDate value="${cmt.commentDate}" pattern="dd/MM/yyyy HH:mm" />
                                    </small>
                                </div>
                                <p class="mb-0 text-secondary mt-1">${cmt.content}</p>
                            </div>
                        </div>
                    </c:forEach>

                    <c:if test="${empty comments}">
                        <div class="text-center py-4 text-muted">
                            <i class="fa-regular fa-comment-dots fa-2x mb-2 opacity-50"></i>
                            <p class="mb-0">Chưa có bình luận nào. Hãy là người đầu tiên!</p>
                        </div>
                    </c:if>
                </div>

            </div>
        </div>

    </div>

    <div class="col-md-4">
        <div class="bg-white p-3 rounded shadow-sm border sticky-top" style="top: 80px; z-index: 1;">
            <h5 class="fw-bold text-uppercase text-warning mb-3 border-bottom pb-2">
                Video liên quan
            </h5>
            
            <c:forEach var="related" items="${relatedVideos}">
                <a href="<c:url value='/detail?id=${related.id}'/>" class="text-decoration-none">
                    <div class="d-flex align-items-center mb-3 p-2 rounded hover-effect" style="transition: 0.3s;">
                        <div class="flex-shrink-0 position-relative" style="width: 120px;">
                            <img src="${related.poster}" class="img-fluid rounded" alt="${related.title}"
                                 onerror="this.src='https://placehold.co/120x70?text=No+Image'">
                            <div class="position-absolute top-50 start-50 translate-middle text-white small opacity-75">
                                <i class="fa-solid fa-play"></i>
                            </div>
                        </div>
                        <div class="flex-grow-1 ms-3">
                            <h6 class="mb-1 text-dark fw-bold" style="font-size: 0.9rem; display: -webkit-box; -webkit-line-clamp: 2; -webkit-box-orient: vertical; overflow: hidden;">
                                ${related.title}
                            </h6>
                            <small class="text-muted">
                                <i class="fa-solid fa-eye me-1"></i> <fmt:formatNumber value="${related.views}" />
                            </small>
                        </div>
                    </div>
                </a>
            </c:forEach>
            
            <c:if test="${empty relatedVideos}">
                <p class="text-muted text-center small">Không tìm thấy video liên quan.</p>
            </c:if>
        </div>
    </div>

</div>

<style>
    .hover-effect:hover {
        background-color: #f8f9fa;
        transform: translateX(5px);
    }
    /* Style cho iframe responsive */
    .video-player-box iframe {
        width: 100%;
        height: 100%;
    }
</style>