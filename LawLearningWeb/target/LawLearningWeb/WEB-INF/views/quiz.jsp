<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${subjectTitle} - Test Luna ✨</title>
    <link href="https://fonts.googleapis.com/css2?family=Comfortaa:wght@400;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        :root { --primary-cute: #ff85a1; --bg-cute: #fff5f8; --text-cute: #4a4a4a; --accent-mint: #bbf2db; }
        body { font-family: 'Comfortaa', cursive; background-color: var(--bg-cute); margin: 0; padding: 20px; color: var(--text-cute); }
        .header-soft { text-align: center; padding: 28px 20px; background: #fff; border-radius: 25px; border: 2px solid #ffe8ef; max-width: 900px; margin: 0 auto 22px auto; }
        h1 { color: var(--primary-cute); font-size: 1.9em; margin: 0; display: flex; align-items: center; justify-content: center; gap: 12px; }
        .subject-badge { display: inline-block; padding: 5px 15px; background: var(--accent-mint); border-radius: 15px; font-size: 0.8em; margin-bottom: 10px; color: #2d6a4f; }
        .quiz-container { max-width: 900px; margin: 0 auto; }
        .part-select-grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(150px, 1fr)); gap: 14px; margin-top: 12px; }
        .part-card { background: white; border: 2px solid #ffe8ef; border-radius: 20px; padding: 22px 14px; text-align: center; text-decoration: none; color: var(--text-cute); transition: 0.3s; display: block; }
        .part-card:hover { border-color: var(--primary-cute); transform: translateY(-4px); box-shadow: 0 8px 20px rgba(255,133,161,0.2); color: var(--primary-cute); }
        .part-num { font-size: 2em; font-weight: bold; color: var(--primary-cute); }
        .part-range { font-size: 0.75em; color: #aaa; margin-top: 5px; }
        .section-title { font-size: 1.05em; color: var(--primary-cute); margin-bottom: 14px; font-weight: bold; }
        .quiz-card { background: #fff; padding: 26px; margin-bottom: 16px; border-radius: 22px; border: 2px solid #ffe8ef; }
        .question-count { display: inline-block; padding: 3px 12px; background: #ffe8ef; border-radius: 10px; font-size: 0.78em; color: var(--primary-cute); margin-bottom: 14px; }
        .question-text { font-size: 1.08em; font-weight: bold; margin-bottom: 18px; line-height: 1.7; display: flex; gap: 12px; }
        .question-text i { color: var(--primary-cute); margin-top: 4px; flex-shrink: 0; }
        .options-two { display: grid; grid-template-columns: 1fr 1fr; gap: 14px; }
        .option-item { display: flex; align-items: center; justify-content: center; border: 2px solid #f0f0f0; background: #fcfcfc; padding: 14px 18px; border-radius: 50px; cursor: pointer; transition: 0.3s; font-size: 1em; font-weight: bold; gap: 10px; }
        .option-item.dung:hover { border-color: #52b788; background: #f0fff8; color: #2d6a4f; }
        .option-item.sai:hover  { border-color: #ff85a1; background: #fff5f8; color: #c0392b; }
        .option-item input[type="radio"] { accent-color: var(--primary-cute); transform: scale(1.3); }
        .submit-container { text-align: center; margin: 35px 0 60px; }
        .btn-submit { background: linear-gradient(135deg, #ff85a1, #fd7092); color: white; border: none; padding: 16px 48px; font-size: 1.1em; font-weight: bold; border-radius: 50px; cursor: pointer; box-shadow: 0 8px 20px rgba(255,133,161,0.4); transition: 0.3s; font-family: 'Comfortaa', cursive; }
        .btn-submit:hover { transform: scale(1.05) translateY(-3px); }
        .back-link { text-decoration: none; color: #8a8a8a; display: inline-flex; align-items: center; gap: 8px; margin-bottom: 15px; transition: 0.3s; }
        .back-link:hover { color: var(--primary-cute); }
        .weak-btn { display: inline-flex; align-items: center; gap: 8px; background: #fff3cd; color: #856404; border: 2px solid #ffc107; border-radius: 20px; padding: 8px 18px; text-decoration: none; font-size: 0.88em; font-weight: bold; transition: 0.3s; margin-left: 10px; }
        .weak-btn:hover { background: #ffc107; color: white; }
        .info-bar { background: white; border-radius: 15px; border: 2px solid #ffe8ef; padding: 10px 18px; margin-bottom: 18px; display: flex; align-items: center; justify-content: space-between; font-size: 0.88em; color: #888; }
        .info-bar a { color: var(--primary-cute); text-decoration: none; font-weight: bold; }
        .info-bar a:hover { text-decoration: underline; }

        /* ✅ Nút tài liệu đề cương cố định góc dưới trái */
        .doc-floating {
            position: fixed;
            bottom: 24px;
            left: 24px;
            z-index: 999;
            display: flex;
            align-items: center;
            gap: 10px;
            background: white;
            border: 2px solid #ffe8ef;
            border-radius: 50px;
            padding: 12px 20px;
            box-shadow: 0 8px 25px rgba(255, 133, 161, 0.2);
            text-decoration: none;
            color: var(--text-cute);
            font-size: 0.88em;
            font-weight: bold;
            transition: 0.3s;
            max-width: 220px;
        }
        .doc-floating:hover {
            background: var(--primary-cute);
            color: white;
            border-color: var(--primary-cute);
            transform: translateY(-3px);
            box-shadow: 0 12px 30px rgba(255, 133, 161, 0.35);
        }
        .doc-floating .doc-icon {
            width: 36px; height: 36px;
            background: #ffe8ef;
            border-radius: 50%;
            display: flex; align-items: center; justify-content: center;
            flex-shrink: 0;
            transition: 0.3s;
        }
        .doc-floating:hover .doc-icon {
            background: rgba(255,255,255,0.25);
        }
        .doc-floating .doc-icon i { color: var(--primary-cute); font-size: 1em; }
        .doc-floating:hover .doc-icon i { color: white; }
    </style>
</head>
<body>

<div style="max-width:900px; margin:0 auto; padding:10px; display:flex; align-items:center; flex-wrap:wrap; gap:8px;">
    <a href="home" class="back-link"><i class="fas fa-arrow-left"></i> Về nhà thôi!</a>
    <a href="weakQuiz" class="weak-btn"><i class="fas fa-exclamation-triangle"></i> Câu hay sai của tôi</a>
</div>

<div class="header-soft">
    <div class="subject-badge">Đang học: ${subjectTitle}</div>
    <h1><i class="fas fa-heart"></i> 10 điểm hoặc bị đánh đòn <i class="fas fa-magic"></i></h1>
</div>

<div class="quiz-container">

    <%-- ===== CHỌN PHẦN ===== --%>
    <c:if test="${showPartSelect == true}">
        <div class="quiz-card">
            <div class="section-title"><i class="fas fa-layer-group"></i> Chọn phần muốn làm (mỗi phần 25 câu):</div>
            <c:choose>
                <c:when test="${totalParts == 0}">
                    <p style="color:#aaa; text-align:center;">Chưa có câu hỏi nào cho môn này!</p>
                </c:when>
                <c:otherwise>
                    <div class="part-select-grid">
                        <c:forEach begin="1" end="${totalParts}" var="p">
                            <c:set var="from" value="${(p-1)*25 + 1}" />
                            <c:set var="to"   value="${p*25}" />
                            <a href="quiz?category=${category}&part=${p}" class="part-card">
                                <div class="part-num">Phần ${p}</div>
                                <div class="part-range">Câu ${from} – ${to}</div>
                            </a>
                        </c:forEach>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </c:if>

    <%-- ===== LÀM BÀI ===== --%>
    <c:if test="${showPartSelect != true}">

        <%-- Thanh điều hướng phần --%>
        <c:if test="${totalParts > 1}">
            <div class="info-bar">
                <span>Phần <strong>${selectedPart}</strong> / ${totalParts}</span>
                <span>
                    <c:if test="${selectedPart > 1}">
                        <a href="quiz?category=${category}&part=${selectedPart-1}">◀ Phần trước</a> &nbsp;|&nbsp;
                    </c:if>
                    <a href="quiz?category=${category}">Chọn phần khác</a>
                    <c:if test="${selectedPart < totalParts}">
                        &nbsp;|&nbsp; <a href="quiz?category=${category}&part=${selectedPart+1}">Phần sau ▶</a>
                    </c:if>
                </span>
            </div>
        </c:if>

        <c:if test="${empty quizList}">
            <div class="quiz-card" style="text-align:center; padding:50px;">
                <i class="fas fa-search" style="font-size:3em; color:#ddd; display:block; margin-bottom:15px;"></i>
                <p>Chưa có câu hỏi nào cho phần này!</p>
            </div>
        </c:if>

        <form action="SubmitQuiz" method="POST">
            <input type="hidden" name="category"    value="${category}">
            <input type="hidden" name="part"        value="${selectedPart}">

            <c:forEach var="quiz" items="${quizList}" varStatus="status">
                <div class="quiz-card">
                    <div class="question-count">Câu ${status.count} / ${quizList.size()}</div>
                    <div class="question-text">
                        <i class="fas fa-balance-scale"></i>
                        ${quiz.question}
                    </div>
                    <div class="options-two">
                        <label class="option-item dung">
                            <input type="radio" name="answer_${quiz.quizID}" value="A" required>
                            <i class="fas fa-check-circle"></i> A. Đúng
                        </label>
                        <label class="option-item sai">
                            <input type="radio" name="answer_${quiz.quizID}" value="B">
                            <i class="fas fa-times-circle"></i> B. Sai
                        </label>
                    </div>
                </div>
            </c:forEach>

            <c:if test="${not empty quizList}">
                <div class="submit-container">
                    <button type="submit" class="btn-submit">
                        Nộp bài cho máy chấm nè! <i class="fas fa-paper-plane"></i>
                    </button>
                </div>
            </c:if>
        </form>
    </c:if>

</div>
<%-- ✅ Nút tài liệu đề cương cố định góc dưới trái --%>
<a href="https://fdvn.vn/wp-content/uploads/2025/04/tong-hop-de-thi-va-de-cuong-on-tap-mon-luat-thuong-mai-danh-cho-sinh-vien-luat-7.pdf"
   target="_blank" class="doc-floating">
    <div class="doc-icon">
        <i class="fas fa-file-pdf"></i>
    </div>
    <span>Tài liệu đề cương</span>
</a>

</body>
</html>
