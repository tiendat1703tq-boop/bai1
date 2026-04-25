package com.poly.controller;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.apache.commons.beanutils.BeanUtils;
import com.poly.dao.VideoDAO;
import com.poly.entity.User;
import com.poly.entity.Video;

@WebServlet("/upload-video")
public class UserVideoServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private VideoDAO videoDAO = new VideoDAO();

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        // Kiểm tra đăng nhập
        if (request.getSession().getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login?message=Vui long dang nhap de dang video!");
            return;
        }
        request.setAttribute("view", "/site/user/upload.jsp");
        request.getRequestDispatcher("/site/layout.jsp").forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        
        try {
            User user = (User) request.getSession().getAttribute("user");
            if (user == null) {
                response.sendRedirect("login"); 
                return;
            }

            Video video = new Video();
            BeanUtils.populate(video, request.getParameterMap());
            
            // Xử lý logic tự động
            video.setUser(user); // Gán người đăng là user hiện tại
            video.setViews(0);   // Lượt xem ban đầu là 0
            video.setActive(true); // Mặc định cho hiện luôn (hoặc false nếu cần duyệt)
            
            // Nếu người dùng không nhập Poster, tự tạo link từ Youtube ID
            if (video.getPoster() == null || video.getPoster().trim().isEmpty()) {
                video.setPoster("https://img.youtube.com/vi/" + video.getId() + "/maxresdefault.jpg");
            }

            // Kiểm tra trùng ID
            if (videoDAO.findById(Video.class, video.getId()) == null) {
                videoDAO.create(video);
                request.setAttribute("message", "Đăng video thành công! Cảm ơn đóng góp của bạn.");
            } else {
                request.setAttribute("error", "Video này đã tồn tại trên hệ thống!");
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Lỗi: " + e.getMessage());
        }

        request.setAttribute("view", "/site/user/upload.jsp");
        request.getRequestDispatcher("/site/layout.jsp").forward(request, response);
    }
}