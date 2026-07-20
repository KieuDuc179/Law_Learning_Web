<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Kết quả của Luna 🌸</title>
    <link href="https://fonts.googleapis.com/css2?family=Comfortaa:wght@400;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        :root {
            --primary-cute: #ff85a1;
            --bg-cute: #fff5f8;
            --text-cute: #4a4a4a;
            --accent-mint: #bbf2db;
        }
        body {
            font-family: 'Comfortaa', cursive;
            background-color: var(--bg-cute);
            margin: 0;
            padding: 20px;
            color: var(--text-cute);
        }
        .header-soft {
            text-align: center;
            padding: 30px 20px;
            background: #ffffff;
            border-radius: 25px;
            border: 2px solid #ffe8ef;
            max-width: 900px;
            margin: 0 auto 25px auto;
        }
        .score-big {
            font-size: 4em;
            font-weight: bold;
            color: var(--primary-cute);
        }
        .result-container {
            max-width: 900px;
            margin: 0 auto;
        }
        .result-card {
            background: white;
            padding: 25px;
            margin-bottom: 15px;
            border-radius: 20px;
            border: 2px solid #ffe8ef;
        }
        .result-card.correct {
            border-color: #bbf2db;
            background: #f0fff8;
        }
        .result-card.wrong {
            border-color: #ffccd5;
            background: #fff5f7;
        }
        .explanation-box {
            margin-top: 12px;
            padding: 10px 14px;
            background: #fffbe8;
            border-left: 3px solid #f5c842;
            border-radius: 0 12px 12px 0;
            font-size: 0.88em;
            color: #5a4a00;
            line-height: 1.7;
        }
        .explanation-box strong {
            display: block;
            margin-bottom: 3px;
            color: #7a6000;
        }
        .badge {
            display: inline-block;
            padding: 4px 12px;
            border-radius: 20px;
            font-size: 0.85em;
            font-weight: bold;
            margin-bottom: 10px;
        }
        .badge.correct { background: var(--accent-mint); color: #2d6a4f; }
        .badge.wrong   { background: #ffccd5; color: #c0392b; }
        .btn-home {
            display: inline-block;
            background: var(--primary-cute);
            color: white;
            text-decoration: none;
            padding: 15px 40px;
            border-radius: 50px;
            font-size: 1.1em;
            font-weight: bold;
            margin-top: 20px;
            margin-bottom: 60px;
            transition: 0.3s;
        }
        .btn-home:hover {
            background: #ff608c;
            transform: scale(1.05);
            color: white;
        }
        .text-center { text-align: center; }
    </style>
</head>
<body>

    <div class="header-soft">
        <p style="color:#aaa; margin:0 0 5px 0;">Kết quả bài thi của Luna 🌸</p>
        <div class="score-big">${score} / 10</div>
        <p style="margin: 10px 0 0 0;">
            Đúng <strong>${correctCount}</strong> / <strong>${totalQuestions}</strong> câu &nbsp;✨
        </p>
    </div>

    <div class="result-container">
        <c:forEach var="r" items="${results}" varStatus="st">
            <div class="result-card ${r.correct ? 'correct' : 'wrong'}">
                <span class="badge ${r.correct ? 'correct' : 'wrong'}">
                    <c:choose>
                        <c:when test="${r.correct}">✅ Đúng rồi!</c:when>
                        <c:otherwise>❌ Sai mất rồi</c:otherwise>
                    </c:choose>
                </span>
                <p><strong>Câu ${st.count}:</strong> ${r.question}</p>
                <%-- ✅ Hiển thị "Đúng" / "Sai" thay vì "A" / "B" --%>
                <p>Bạn chọn:
                    <strong>
                        <c:choose>
                            <c:when test="${r.userAnswer == 'A'}">✔ Đúng</c:when>
                            <c:otherwise>✘ Sai</c:otherwise>
                        </c:choose>
                    </strong>
                </p>
                <c:if test="${!r.correct}">
                    <p style="color:#2d6a4f;">
                        Đáp án đúng:
                        <strong>
                            <c:choose>
                                <c:when test="${r.correctAnswer == 'A'}">✔ Đúng</c:when>
                                <c:otherwise>✘ Sai</c:otherwise>
                            </c:choose>
                        </strong>
                    </p>
                </c:if>
                <%-- ✅ Hiển thị giải thích nếu có, cho cả đúng lẫn sai --%>
                <c:if test="${not empty r.explanation}">
                    <div class="explanation-box">
                        <strong>💡 Giải thích:</strong>
                        ${r.explanation}
                    </div>
                </c:if>
            </div>
        </c:forEach>

        <div class="text-center">
            <c:if test="${not empty category and not empty part}">
                <a href="quiz?category=${category}&part=${part}" class="btn-home" style="margin-right:10px; background:#52b788;">
                    <i class="fas fa-redo"></i> Làm lại phần này
                </a>
            </c:if>
            <a href="weakQuiz" class="btn-home" style="background:#ffc107; color:#333; margin-right:10px;">
                <i class="fas fa-exclamation-triangle"></i> Câu hay sai
            </a>
            <a href="home" class="btn-home">
                <i class="fas fa-home"></i> Về trang chủ
            </a>
        </div>
    </div>

</body>
</html>
