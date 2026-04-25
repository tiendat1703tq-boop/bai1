<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<style>
    /* 1. Nền hồng phấn */
    .footer-soft {
        background-color: #ffe6ea; 
        box-shadow: 0 -5px 20px rgba(255, 117, 140, 0.2); 
        
        /* --- THAY ĐỔI QUAN TRỌNG --- */
        color: #4a0e1c; /* Màu đỏ rượu rất đậm (gần như đen) -> Đọc cực rõ */
        font-weight: 500; /* Tăng độ dày chữ lên một chút cho nét */
    }

    /* 2. Đường viền trên cùng */
    .footer-border-top {
        height: 4px;
        background: linear-gradient(to right, #ff758c, #ff7eb3);
        width: 100%;
    }

    /* 3. Logo chữ */
    .footer-brand {
        font-weight: 800;
        font-size: 1.5rem;
        /* Chuyển sang màu đỏ đậm đơn sắc cho dễ đọc, hoặc gradient đậm */
        background: linear-gradient(to right, #d63384, #dc3545); 
        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
        text-transform: uppercase;
        letter-spacing: 1px;
    }

    /* 4. Link menu */
    .footer-menu a {
        color: #4a0e1c; /* Đồng bộ màu chữ đậm */
        text-decoration: none;
        transition: all 0.3s ease;
        display: block;
        margin-bottom: 8px;
        font-size: 0.95rem;
    }

    .footer-menu a:hover {
        color: #d63384; /* Hover ra màu hồng đậm (hot pink) */
        font-weight: 700; /* Hover thì chữ đậm lên */
        transform: translateX(5px);
    }

    /* 5. Social Icons */
    .social-icon {
        width: 38px;
        height: 38px;
        background-color: #ffffff; 
        color: #dc3545; /* Icon màu đỏ */
        display: inline-flex;
        align-items: center;
        justify-content: center;
        border-radius: 50%;
        text-decoration: none;
        transition: 0.3s;
        box-shadow: 0 2px 5px rgba(0,0,0,0.1);
    }

    .social-icon:hover {
        background: #dc3545; /* Hover thành nền đỏ */
        color: white; /* Icon trắng */
        transform: translateY(-3px);
    }
    
    .footer-title {
        font-weight: 800; /* In đậm tiêu đề */
        color: #880e4f; /* Màu đỏ mận chín (đậm hơn cả chữ thường) */
        margin-bottom: 1.2rem;
        text-transform: uppercase;
        font-size: 0.95rem;
        letter-spacing: 0.5px;
    }
</style>

<footer class="mt-auto">
    <div class="footer-border-top"></div>

    <div class="footer-soft pt-5 pb-4">
        <div class="container">
            <div class="row">
                
                <div class="col-lg-4 col-md-6 mb-4">
                    <div class="footer-brand mb-3">YT Premium</div>
                    <p class="small mb-4" style="color: #777;">
                        Thế giới giải trí ngọt ngào dành riêng cho bạn. 
                        Thưởng thức video chất lượng cao với phong cách trẻ trung.
                    </p>
                    <div class="d-flex gap-2">
                        <a href="#" class="social-icon"><i class="fa-brands fa-facebook-f"></i></a>
                        <a href="#" class="social-icon"><i class="fa-brands fa-youtube"></i></a>
                        <a href="#" class="social-icon"><i class="fa-brands fa-tiktok"></i></a>
                        <a href="#" class="social-icon"><i class="fa-brands fa-instagram"></i></a>
                    </div>
                </div>

                <div class="col-6 col-lg-2 col-md-3 mb-4">
                    <h5 class="footer-title">Khám Phá</h5>
                    <div class="footer-menu">
                        <a href="#">Trang chủ</a>
                        <a href="#">Thịnh hành</a>
                        <a href="#">Mới nhất</a>
                        <a href="#">Yêu thích</a>
                    </div>
                </div>

                <div class="col-6 col-lg-2 col-md-3 mb-4">
                    <h5 class="footer-title">Hỗ Trợ</h5>
                    <div class="footer-menu">
                        <a href="#">Tài khoản</a>
                        <a href="#">Bảo mật</a>
                        <a href="#">Điều khoản</a>
                        <a href="#">Liên hệ</a>
                    </div>
                </div>

                <div class="col-lg-4 col-md-12 mb-4">
                    <h5 class="footer-title">Liên Hệ</h5>
                    <ul class="list-unstyled text-muted small">
                        <li class="mb-2">
                            <i class="fa-solid fa-location-dot me-2" style="color: #ff758c;"></i> 
                            137 Nguyễn Thị Thập, Đà Nẵng
                        </li>
                        <li class="mb-2">
                            <i class="fa-solid fa-envelope me-2" style="color: #ff758c;"></i> 
                            support@polyoe.com
                        </li>
                        <li class="mb-2">
                            <i class="fa-solid fa-phone me-2" style="color: #ff758c;"></i> 
                            0905 123 456
                        </li>
                    </ul>
                </div>

            </div>

            <hr class="my-4" style="opacity: 0.1; border-color: #ff758c;">

            <div class="d-flex flex-column flex-md-row justify-content-between align-items-center">
                <div class="small text-muted">
                    &copy; 2025 <strong>PolyOE</strong>. Designed by <span style="color: #ff758c; font-weight: bold;">Huỳnh Đức Tiến</span>.
                </div>
            </div>
        </div>
    </div>
</footer>