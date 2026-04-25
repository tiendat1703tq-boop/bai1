package com.poly.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

import com.poly.dao.CommentDAO;
import com.poly.dao.VideoDAO;
import com.poly.entity.Comment;
import com.poly.entity.User;
import com.poly.entity.Video;

/**
 * Servlet implementation class CommentServlet
 */
@WebServlet("/comment") // Đường dẫn URL khớp với form action
public class CommentServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    // Khởi tạo DAO
    private VideoDAO videoDAO = new VideoDAO();
    private CommentDAO commentDAO = new CommentDAO();

    public CommentServlet() {
        super();
    }

    /**
     * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
     */
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Nếu người dùng cố truy cập trực tiếp bằng link /comment, đẩy về trang chủ
        response.sendRedirect("index");
    }

    /**
     * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
     */
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // 1. Xử lý tiếng Việt
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        // 2. Kiểm tra đăng nhập (Bắt buộc phải đăng nhập mới được comment)
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        // Lấy ID video để nếu lỗi thì vẫn redirect về đúng video đó
        String videoId = request.getParameter("videoId");

        if (user == null) {
            // Nếu chưa đăng nhập, chuyển hướng sang trang login
            response.sendRedirect("login");
            return;
        }

        // 3. Lấy dữ liệu từ Form
        String content = request.getParameter("content");

        try {
            // Chỉ lưu nếu có nội dung và ID video hợp lệ
            if (videoId != null && content != null && !content.trim().isEmpty()) {
                
                // Tìm đối tượng Video từ ID
                Video video = videoDAO.findById(Video.class, videoId);
                
                if (video != null) {
                    // Tạo đối tượng Comment mới
                    Comment comment = new Comment();
                    comment.setContent(content); // Nội dung bình luận
                    comment.setUser(user);       // Người bình luận (Lấy từ Session)
                    comment.setVideo(video);     // Video đang xem
                    // Ngày giờ đã được set mặc định là new Date() trong Entity Comment
                    
                    // Gọi DAO để lưu vào Database
                    commentDAO.create(comment);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        // 4. Điều hướng quay lại trang chi tiết Video
        // (Để người dùng nhìn thấy bình luận vừa đăng)
        response.sendRedirect("detail?id=" + videoId);
    }

}