<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Câu hay sai của tôi 📝</title>
    <link href="https://fonts.googleapis.com/css2?family=Comfortaa:wght@400;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        :root { --primary-cute: #ff85a1; --bg-cute: #fff5f8; --text-cute: #4a4a4a; }
        body { font-family: 'Comfortaa', cursive; background: var(--bg-cute); margin: 0; padding: 20px; color: var(--text-cute); }
        .header-soft { text-align: center; padding: 28px 20px; background: #fff; border-radius: 25px; border: 2px solid #ffe8ef; max-width: 900px; margin: 0 auto 22px auto; }
        h1 { color: var(--primary-cute); font-size: 1.9em; margin: 0 0 8px; }
        .container { max-width: 900px; margin: 0 auto; }
        .back-link { text-decoration: none; color: #8a8a8a; display: inline-flex; align-items: center; gap: 8px; margin-bottom: 15px; transition: 0.3s; }
        .back-link:hover { color: var(--primary-cute); }

        /* Nút làm lại */
        .practice-btn {
            display: inline-flex; align-items: center; gap: 10px;
            background: linear-gradient(135deg, #ff85a1, #fd7092);
            color: white; text-decoration: none; padding: 14px 35px;
            border-radius: 50px; font-size: 1.05em; font-weight: bold;
            box-shadow: 0 8px 20px rgba(255,133,161,0.4); transition: 0.3s;
            margin-bottom: 25px;
        }
        .practice-btn:hover { transform: scale(1.05); color: white; }

        /* Card từng câu */
        .weak-card {
            background: white; border-radius: 20px; border: 2px solid #ffe8ef;
            margin-bottom: 16px; overflow: hidden;
        }
        .weak-card-header {
            background: #fff5f8; padding: 14px 20px;
            display: flex; justify-content: space-between; align-items: center;
            border-bottom: 1px solid #ffe8ef; cursor: pointer;
        }
        .weak-card-header:hover { background: #ffe8ef; }
        .wrong-badge {
            background: #ffccd5; color: #c0392b;
            padding: 4px 12px; border-radius: 20px; font-size: 0.8em; font-weight: bold;
        }
        .question-preview { font-weight: bold; font-size: 0.95em; flex: 1; margin-right: 15px; }
        .weak-card-body { padding: 18px 20px; display: none; }
        .weak-card-body.open { display: block; }
        .answer-row { display: flex; gap: 15px; margin-top: 12px; flex-wrap: wrap; }
        .answer-tag {
            padding: 6px 16px; border-radius: 20px; font-size: 0.88em; font-weight: bold;
        }
        .answer-correct { background: #e1f5ee; color: #0f6e56; }
        .explanation-box {
            margin-top: 14px; padding: 12px 16px;
            background: #fffbe8; border-left: 3px solid #f5c842;
            border-radius: 0 12px 12px 0; font-size: 0.88em; color: #5a4a00; line-height: 1.7;
        }
        .explanation-box strong { display: block; margin-bottom: 4px; color: #7a6000; }

        /* Trạng thái trống */
        .empty-box { text-align: center; padding: 60px 20px; background: white; border-radius: 20px; border: 2px solid #ffe8ef; }
        .empty-box i { font-size: 3em; color: #bbf2db; margin-bottom: 15px; display: block; }
        .empty-box h3 { color: var(--primary-cute); }

        .toggle-icon { transition: 0.3s; }
        .open .toggle-icon { transform: rotate(180deg); }

        /* Stats tổng */
        .stats-bar {
            background: white; border-radius: 15px; border: 2px solid #ffe8ef;
            padding: 14px 20px; margin-bottom: 20px;
            display: flex; align-items: center; justify-content: space-between; flex-wrap: wrap; gap: 10px;
        }
        .stat-item { text-align: center; }
        .stat-num { font-size: 1.8em; font-weight: bold; color: var(--primary-cute); }
        .stat-label { font-size: 0.75em; color: #aaa; }
    </style>
</head>
<body>

<div style="max-width:900px; margin:0 auto; padding:10px;">
    <a href="home" class="back-link"><i class="fas fa-arrow-left"></i> Về trang chủ</a>
</div>

<div class="header-soft">
    <h1><i class="fas fa-exclamation-triangle" style="color:#ffc107;"></i> Câu hay sai của ${sessionScope.username}</h1>
    <p style="color:#aaa; margin:0;">Xem lại và luyện tập những câu thường xuyên làm sai nhé! 💪</p>
</div>

<div class="container">

    <c:choose>
        <c:when test="${empty weakList}">
            <div class="empty-box">
                <i class="fas fa-star"></i>
                <h3>Xuất sắc! Chưa có câu nào bị đánh dấu 🎉</h3>
                <p style="color:#aaa;">Hãy làm quiz để hệ thống ghi nhận những câu hay sai của bạn.</p>
                <a href="home" style="color:var(--primary-cute); font-weight:bold; text-decoration:none;">
                    <i class="fas fa-home"></i> Về trang chủ làm bài ngay
                </a>
            </div>
        </c:when>
        <c:otherwise>
            <%-- Thống kê --%>
            <div class="stats-bar">
                <div class="stat-item">
                    <div class="stat-num">${weakList.size()}</div>
                    <div class="stat-label">Câu hay sai</div>
                </div>
                <div>
                    <a href="weakQuiz?mode=practice" class="practice-btn">
                        <i class="fas fa-redo"></i> Làm lại tất cả câu hay sai
                    </a>
                </div>
            </div>

            <%-- Danh sách câu --%>
            <c:forEach var="q" items="${weakList}" varStatus="st">
                <div class="weak-card">
                    <div class="weak-card-header" onclick="toggle(${st.index})">
                        <div class="question-preview">${st.count}. ${q.question}</div>
                        <span class="wrong-badge">
                            <i class="fas fa-times"></i> Đã sai
                        </span>
                        <i class="fas fa-chevron-down toggle-icon" style="margin-left:12px; color:#ccc;"></i>
                    </div>
                    <div class="weak-card-body" id="body-${st.index}">
                        <div class="answer-row">
                            <span class="answer-tag answer-correct">
                                ✅ Đáp án đúng:
                                <c:choose>
                                    <c:when test="${q.correctOption == 'A'}">Đúng</c:when>
                                    <c:otherwise>Sai</c:otherwise>
                                </c:choose>
                            </span>
                        </div>
                        <c:if test="${not empty q.explanation}">
                            <div class="explanation-box">
                                <strong>💡 Giải thích:</strong>
                                ${q.explanation}
                            </div>
                        </c:if>
                    </div>
                </div>
            </c:forEach>

        </c:otherwise>
    </c:choose>
</div>

<script>
function toggle(idx) {
    const body   = document.getElementById('body-' + idx);
    const header = body.previousElementSibling;
    const icon   = header.querySelector('.toggle-icon');
    const isOpen = body.classList.contains('open');
    body.classList.toggle('open', !isOpen);
    icon.style.transform = isOpen ? '' : 'rotate(180deg)';
}
</script>
</body>
</html>
