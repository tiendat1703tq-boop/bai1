package com.poly.utils;

import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.Persistence;

public class JpaUtils {
    private static EntityManagerFactory factory;

    public static EntityManager getEntityManager() {
        if (factory == null || !factory.isOpen()) {
            try {
                // CHÚ Ý: Tên "PolyOE" phải khớp y hệt dòng <persistence-unit name="PolyOE"> trong file persistence.xml
                factory = Persistence.createEntityManagerFactory("Poly1");
            } catch (Exception e) {
                System.out.println("Lỗi kết nối CSDL: " + e.getMessage());
                e.printStackTrace();
                return null;
            }
        }
        return factory.createEntityManager();
    }

    public static void shutdown() {
        if (factory != null && factory.isOpen()) {
            factory.close();
        }
    }
}