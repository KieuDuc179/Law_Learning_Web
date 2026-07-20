package model;

import jakarta.persistence.*;
import java.util.List;

@Entity
@Table(name = "law_documents")
public class LawDocument {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private String title;

    @Column(columnDefinition = "TEXT")
    private String content;

    // ✅ Sửa lỗi 6: Thêm fetch = LAZY để tránh lỗi LazyInitializationException
    @OneToMany(mappedBy = "lawDocument", cascade = CascadeType.ALL, fetch = FetchType.LAZY)
    private List<Quiz> quizzes;

    // Category phải khớp với giá trị bạn lưu trong DB
    // Ví dụ: "thuongmai", "hinhsu", "honnhan", "sohuutritue"
    private String category;

    public LawDocument() {}

    // ✅ Sửa lỗi 6: Bổ sung setId() và setQuizzes() bị thiếu
    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }

    public String getContent() { return content; }
    public void setContent(String content) { this.content = content; }

    public String getCategory() { return category; }
    public void setCategory(String category) { this.category = category; }

    public List<Quiz> getQuizzes() { return quizzes; }
    public void setQuizzes(List<Quiz> quizzes) { this.quizzes = quizzes; }
}
