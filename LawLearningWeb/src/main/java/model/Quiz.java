package model;

import jakarta.persistence.*;
import java.io.Serializable;

@Entity
@Table(name = "LawQuizzes")
public class Quiz implements Serializable {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "QuizID")
    private int quizID;

    @Column(name = "Question", columnDefinition = "nvarchar(max)")
    private String question;

    @Column(name = "OptionA", columnDefinition = "nvarchar(max)")
    private String optionA;

    @Column(name = "OptionB", columnDefinition = "nvarchar(max)")
    private String optionB;

    @Column(name = "OptionC", columnDefinition = "nvarchar(max)")
    private String optionC;

    @Column(name = "OptionD", columnDefinition = "nvarchar(max)")
    private String optionD;

    @Column(name = "CorrectOption", length = 10)
    private String correctOption;

    // ✅ Thêm mới: cột giải thích đáp án
    @Column(name = "Explanation", columnDefinition = "nvarchar(max)")
    private String explanation;

    @ManyToOne
    @JoinColumn(name = "LawID")
    private LawDocument lawDocument;

    public Quiz() {}

    public Quiz(String question, String optionA, String optionB, String optionC,
                String optionD, String correctOption, String explanation, LawDocument lawDocument) {
        this.question      = question;
        this.optionA       = optionA;
        this.optionB       = optionB;
        this.optionC       = optionC;
        this.optionD       = optionD;
        this.correctOption = correctOption;
        this.explanation   = explanation;
        this.lawDocument   = lawDocument;
    }

    public int getQuizID() { return quizID; }
    public void setQuizID(int quizID) { this.quizID = quizID; }

    public String getQuestion() { return question; }
    public void setQuestion(String question) { this.question = question; }

    public String getOptionA() { return optionA; }
    public void setOptionA(String optionA) { this.optionA = optionA; }

    public String getOptionB() { return optionB; }
    public void setOptionB(String optionB) { this.optionB = optionB; }

    public String getOptionC() { return optionC; }
    public void setOptionC(String optionC) { this.optionC = optionC; }

    public String getOptionD() { return optionD; }
    public void setOptionD(String optionD) { this.optionD = optionD; }

    public String getCorrectOption() { return correctOption; }
    public void setCorrectOption(String correctOption) { this.correctOption = correctOption; }

    // ✅ Getter/Setter cho explanation
    public String getExplanation() { return explanation; }
    public void setExplanation(String explanation) { this.explanation = explanation; }

    public LawDocument getLawDocument() { return lawDocument; }
    public void setLawDocument(LawDocument lawDocument) { this.lawDocument = lawDocument; }
}