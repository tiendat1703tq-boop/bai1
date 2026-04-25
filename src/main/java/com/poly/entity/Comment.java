package com.poly.entity;

import java.util.Date;
import jakarta.persistence.*;

@Entity
@Table(name = "Comment")
public class Comment {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "Id")
    private Long id;

    @Column(name = "Content")
    private String content;

    @Column(name = "CommentDate")
    @Temporal(TemporalType.TIMESTAMP)
    private Date commentDate = new Date(); // Tự động lấy ngày giờ hiện tại

    // --- LIÊN KẾT VỚI BẢNG USER ---
    @ManyToOne
    @JoinColumn(name = "UserId")
    private User user;

    // --- LIÊN KẾT VỚI BẢNG VIDEO ---
    @ManyToOne
    @JoinColumn(name = "VideoId")
    private Video video;

    // ==========================================
    // GETTER & SETTER (Bắt buộc phải có đủ)
    // ==========================================

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getContent() {
        return content;
    }

    public void setContent(String content) {
        this.content = content;
    }

    public Date getCommentDate() {
        return commentDate;
    }

    public void setCommentDate(Date commentDate) {
        this.commentDate = commentDate;
    }

    public User getUser() {
        return user;
    }

    public void setUser(User user) {
        this.user = user;
    }

    public Video getVideo() {
        return video;
    }

    public void setVideo(Video video) {
        this.video = video;
    }
}