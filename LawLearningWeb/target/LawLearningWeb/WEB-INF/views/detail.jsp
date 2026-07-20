<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Bí kíp luật cho Luna 💖</title>
    
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Comfortaa:wght@400;700&display=swap" rel="stylesheet">
    
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    
    <style>
        :root {
            --primary-cute: #ff85a1; /* Hồng baby */
            --bg-cute: #fff5f8;      /* Xanh mint cực nhạt */
            --text-cute: #4a4a4a;   /* Xám đậm vừa phải */
            --accent-mint: #bbf2db;  /* Xanh mint */
        }

        body {
            font-family: 'Comfortaa', cursive;
            background-color: var(--bg-cute);
            margin: 0;
            padding: 20px;
            color: var(--text-cute);
        }

        /* Nút quay lại cute */
        .back-soft-btn {
            background-color: transparent;
            color: #8a8a8a;
            border: 2px solid transparent;
            padding: 10px 20px;
            border-radius: 50px;
            cursor: pointer;
            transition: all 0.3s ease;
            font-family: 'Comfortaa', cursive;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            margin-bottom: 15px;
        }

        .back-soft-btn:hover {
            color: var(--primary-cute);
            border-color: #ffe8ef;
            background-color: #fff;
            transform: translateX(-5px);
        }

        /* Khung tiêu đề chính bo tròn mềm mại */
        .header-soft {
            text-align: center;
            padding: 30px 20px;
            background: #ffffff;
            border-radius: 25px;
            box-shadow: 0 10px 20px rgba(0,0,0,0.03);
            margin-bottom: 25px;
            border: 2px solid #ffe8ef;
            max-width: 900px;
            margin-left: auto;
            margin-right: auto;
        }

        h1 {
            color: var(--primary-cute);
            font-size: 2.2em;
            margin: 0;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        h1 i {
            margin: 0 10px;
            color: var(--accent-mint);
        }

        /* Khung nội dung chi tiết luật */
        .content-soft {
            background-color: #ffffff;
            padding: 40px;
            margin-bottom: 30px;
            border-radius: 25px;
            border: 2px solid #ffe8ef;
            max-width: 900px;
            margin-left: auto;
            margin-right: auto;
            line-height: 1.8;
            box-shadow: 0 5px 15px rgba(0,0,0,0.01);
        }

        /* Nút Quiz rực rỡ */
        .quiz-go-btn {
            background-color: var(--primary-cute);
            color: white;
            text-decoration: none;
            padding: 18px 45px;
            border-radius: 50px;
            font-size: 1.2em;
            font-weight: bold;
            display: inline-flex;
            align-items: center;
            box-shadow: 0 8px 20px rgba(255,133,161,0.3);
            transition: all 0.3s ease;
            border: none;
        }

        .quiz-go-btn i {
            margin-right: 12px;
            font-size: 1.3em;
        }

        .quiz-go-btn:hover {
            transform: scale(1.1) rotate(-2deg);
            background-color: #ff608c;
            box-shadow: 0 12px 25px rgba(255,133,161,0.5);
            color: white;
        }

        .btn-container {
            text-align: center;
            margin: 20px 0 60px 0;
        }
    </style>
</head>
<body>

    <div style="max-width: 900px; margin: 0 auto; padding: 10px;">
        <a href="home" class="back-soft-btn">
            <i class="fas fa-arrow-left"></i>
            Về nhà thôi!
        </a>
    </div>

    <div class="header-soft">
        <h1>
            <i class="fas fa-book"></i>
            Tài Liệu: ${law.title}
        </h1>
    </div>

    <div class="content-soft">
        ${law.content}
    </div>

    <div class="btn-container">
        <a href="quiz?id=${law.id}" class="quiz-go-btn">
            <i class="fas fa-magic"></i>
            Làm bài để tôi kiểm tra!
        </a>
    </div>

</body>
</html>