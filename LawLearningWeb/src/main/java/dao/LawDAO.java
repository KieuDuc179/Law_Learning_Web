package dao;

import jakarta.persistence.*;
import model.LawDocument;
import model.Quiz;

import java.util.ArrayList;
import java.util.List;

public class LawDAO {

    private EntityManagerFactory emf = Persistence.createEntityManagerFactory("LuatVN_PU");

    public List<LawDocument> findAll() {
        try (EntityManager em = emf.createEntityManager()) {
            return em.createQuery("SELECT l FROM LawDocument l", LawDocument.class)
                     .getResultList();
        }
    }

    public List<LawDocument> search(String keyword) {
        try (EntityManager em = emf.createEntityManager()) {
            return em.createQuery(
                    "SELECT l FROM LawDocument l WHERE l.title LIKE :k", LawDocument.class)
                     .setParameter("k", "%" + keyword + "%")
                     .getResultList();
        }
    }

    public LawDocument findById(Long id) {
        try (EntityManager em = emf.createEntityManager()) {
            return em.find(LawDocument.class, id);
        }
    }

    // ✅ Category phải lưu trong DB khớp với code gọi:
    //    "thuongmai", "hinhsu", "honnhan", "sohuutritue"
    public List<LawDocument> findByCategory(String category) {
        try (EntityManager em = emf.createEntityManager()) {
            return em.createQuery(
                    "SELECT l FROM LawDocument l WHERE l.category = :cat", LawDocument.class)
                     .setParameter("cat", category)
                     .getResultList();
        }
    }

    public List<Quiz> findQuizzesByLawId(Long lawId) {
        try (EntityManager em = emf.createEntityManager()) {
            return em.createQuery(
                    "SELECT q FROM Quiz q WHERE q.lawDocument.id = :lid", Quiz.class)
                     .setParameter("lid", lawId)
                     .getResultList();
        }
    }

    public List<Quiz> findQuizzesByMultipleLawIds(List<Long> lawIds) {
        if (lawIds == null || lawIds.isEmpty()) return new ArrayList<>();
        try (EntityManager em = emf.createEntityManager()) {
            return em.createQuery(
                    "SELECT q FROM Quiz q WHERE q.lawDocument.id IN :lids", Quiz.class)
                     .setParameter("lids", lawIds)
                     .getResultList();
        }
    }

    // ✅ Thêm mới: dùng trong SubmitQuizServlet để chấm bài
    public Quiz findQuizById(int quizId) {
        try (EntityManager em = emf.createEntityManager()) {
            return em.find(Quiz.class, quizId);
        }
    }
    public List<Quiz> findQuizzesByCategory(String category) {
    try (EntityManager em = emf.createEntityManager()) {
        return em.createQuery(
            "SELECT q FROM Quiz q WHERE q.lawDocument.category = :cat", Quiz.class)
            .setParameter("cat", category)
            .getResultList();
    }
}


}
