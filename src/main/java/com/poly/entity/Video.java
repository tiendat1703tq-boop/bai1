package com.poly.entity;

import java.util.List;
import jakarta.persistence.*;

@Entity
@Table(name="Video")
public class Video {
    @Id
    @Column(name="Id")
    private String id;
    
    @Column(name="Title")
    private String title;
    
    @Column(name="Poster")
    private String poster;
    
    @Column(name="Views")
    private Integer views = 0;
    
    @Column(name="Description")
    private String description;
    
    @Column(name="Active")
    private Boolean active = true;

    // === THAY ĐỔI QUAN TRỌNG Ở ĐÂY ===
    // Thêm cascade = CascadeType.ALL để tự động xóa Favorites/Shares khi xóa Video
    @OneToMany(mappedBy="video", cascade = CascadeType.ALL)
    List<Favorite> favorites;
    
    @OneToMany(mappedBy="video", cascade = CascadeType.ALL)
    List<Share> shares;
    // =================================

    @ManyToOne
    @JoinColumn(name = "UserId")
    private User user;

    public User getUser() {
        return user;
    }

    public void setUser(User user) {
        this.user = user;
    }

    // --- GETTERS AND SETTERS ---

    public String getId() {
        return id;
    }

    public void setId(String id) {
        this.id = id;
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public String getPoster() {
        return poster;
    }

    public void setPoster(String poster) {
        this.poster = poster;
    }

    public Integer getViews() {
        return views;
    }

    public void setViews(Integer views) {
        this.views = views;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public Boolean getActive() {
        return active;
    }

    public void setActive(Boolean active) {
        this.active = active;
    }

    public List<Favorite> getFavorites() {
        return favorites;
    }

    public void setFavorites(List<Favorite> favorites) {
        this.favorites = favorites;
    }

    public List<Share> getShares() {
        return shares;
    }

    public void setShares(List<Share> shares) {
        this.shares = shares;
    }
}