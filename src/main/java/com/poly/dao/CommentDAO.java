package com.poly.dao;

import com.poly.entity.Comment;
import jakarta.persistence.TypedQuery;
import java.util.List;

public class CommentDAO extends AbstractDAO<Comment> {
    
    // Lấy danh sách bình luận của 1 video cụ thể (Mới nhất lên đầu)
    public List<Comment> findAllByVideoId(String videoId) {
        String jpql = "SELECT c FROM Comment c WHERE c.video.id = :videoId ORDER BY c.commentDate DESC";
        TypedQuery<Comment> query = em.createQuery(jpql, Comment.class);
        query.setParameter("videoId", videoId);
        return query.getResultList();
    }
}