package com.poly.dao;

import com.poly.entity.Video;
import com.poly.utils.JpaUtils; // Import class tiện ích kết nối

import java.util.List;
import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityTransaction;
import jakarta.persistence.TypedQuery;

public class VideoDAO extends AbstractDAO<Video> {
    
    public VideoDAO() {
        super();
    }

    // ================================================================
    // HÀM MỚI: Xóa Video theo ID (Khắc phục lỗi không xóa được)
    // ================================================================
    public void deleteById(String id) {
        // Tự tạo EntityManager mới để đảm bảo Video nằm trong Transaction hiện tại
        EntityManager em = JpaUtils.getEntityManager();
        EntityTransaction trans = em.getTransaction();
        try {
            trans.begin();
            
            // Tìm video trong transaction này (Video sẽ ở trạng thái Managed)
            Video video = em.find(Video.class, id);
            
            if (video != null) {
                em.remove(video); // Lệnh này sẽ kích hoạt Cascade xóa luôn Like/Share
            }
            
            trans.commit();
        } catch (Exception e) {
            trans.rollback();
            throw new RuntimeException(e);
        } finally {
            em.close();
        }
    }
    // ================================================================

    // 1. Hàm lấy danh sách video có phân trang
    public List<Video> findAll(int pageNumber, int pageSize) {
        // Xóa bộ nhớ đệm để số Views luôn mới nhất
        em.clear(); 
        
        String jsql = "SELECT o FROM Video o WHERE o.active = true ORDER BY o.views DESC";
        TypedQuery<Video> query = em.createQuery(jsql, Video.class);
        
        query.setFirstResult((pageNumber - 1) * pageSize);
        query.setMaxResults(pageSize);
        
        return query.getResultList();
    }

    // 2. Hàm đếm tổng số video đang hoạt động
    public long count() {
        String jsql = "SELECT count(o) FROM Video o WHERE o.active = true";
        TypedQuery<Long> query = em.createQuery(jsql, Long.class);
        return query.getSingleResult();
    }
    
    // 3. Lấy 6 video nhiều view nhất
    public List<Video> findTop6ByViews() {
        String jsql = "SELECT o FROM Video o WHERE o.active = true ORDER BY o.views DESC";
        TypedQuery<Video> query = em.createQuery(jsql, Video.class);
        query.setMaxResults(6);
        return query.getResultList();
    }

    // 4. Tìm kiếm theo tiêu đề
    public List<Video> findByTitle(String keyword) {
        String jsql = "SELECT o FROM Video o WHERE o.title LIKE :keyword AND o.active = true";
        TypedQuery<Video> query = em.createQuery(jsql, Video.class);
        
        query.setParameter("keyword", "%" + keyword + "%");
        
        return query.getResultList();
    }
}