<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Học Luật Cùng Luna 💖</title>
    <link href="https://fonts.googleapis.com/css2?family=Comfortaa:wght@400;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    
    <style>
        :root {
            --primary-cute: #ff85a1;
            --bg-cute: #fff5f8;
            --text-cute: #5a4a4d;
            --header-pink: #ffb3c6;
            --card-border: #ffe1e9;
        }

        body {
            font-family: 'Comfortaa', cursive;
            background-color: var(--bg-cute);
            margin: 0;
            padding: 0;
            color: var(--text-cute);
        }

        /* --- HEADER & NAVIGATION --- */
        .top-nav {
            background-color: var(--header-pink);
            padding: 10px 0;
            box-shadow: 0 4px 10px rgba(255, 133, 161, 0.2);
        }

        .nav-container {
            max-width: 1100px;
            margin: 0 auto;
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 0 20px;
        }

        .logo-cute {
            color: white;
            font-size: 24px;
            font-weight: bold;
            text-decoration: none;
            display: flex;
            align-items: center;
        }

        .search-box {
            position: relative;
            width: 280px;
        }

        .search-box input {
            width: 100%;
            padding: 10px 15px;
            border-radius: 25px;
            border: none;
            outline: none;
            font-family: 'Comfortaa';
        }

        .search-box i {
            position: absolute;
            right: 15px;
            top: 10px;
            color: #ff85a1;
        }

        /* ✅ Khu vực user + logout góc phải */
        .user-area {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .user-name {
            color: white;
            font-size: 0.9em;
            display: flex;
            align-items: center;
            gap: 6px;
        }

        .btn-logout {
            background: rgba(255, 255, 255, 0.25);
            color: white;
            padding: 7px 18px;
            border-radius: 20px;
            text-decoration: none;
            font-size: 0.85em;
            border: 1px solid rgba(255, 255, 255, 0.4);
            transition: 0.3s;
            display: flex;
            align-items: center;
            gap: 6px;
            font-family: 'Comfortaa', cursive;
        }

        .btn-logout:hover {
            background: rgba(255, 255, 255, 0.45);
            color: white;
        }

        /* Menu ngang */
        .main-menu {
            background: white;
            display: flex;
            justify-content: center;
            list-style: none;
            margin: 0;
            padding: 0;
            border-bottom: 2px solid var(--card-border);
        }

        .main-menu > li {
            position: relative;
        }

        .main-menu > li > a {
            display: block;
            padding: 15px 20px;
            text-decoration: none;
            color: var(--text-cute);
            font-weight: bold;
            transition: 0.3s;
        }

        .main-menu > li:hover > a {
            background-color: var(--bg-cute);
            color: var(--primary-cute);
            border-radius: 10px 10px 0 0;
        }

        /* Dropdown menu */
        .dropdown {
            display: none;
            position: absolute;
            top: 100%;
            left: 0;
            background: white;
            min-width: 250px;
            box-shadow: 0 8px 15px rgba(255, 133, 161, 0.1);
            border-radius: 0 0 15px 15px;
            z-index: 100;
            list-style: none;
            padding: 10px 0;
            border: 1px solid var(--card-border);
        }

        .main-menu > li:hover .dropdown {
            display: block;
            animation: fadeIn 0.3s;
        }

        .dropdown li a {
            padding: 10px 20px;
            display: block;
            text-decoration: none;
            color: #777;
            font-size: 0.9em;
        }

        .dropdown li a:hover {
            background: var(--bg-cute);
            color: var(--primary-cute);
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(10px); }
            to   { opacity: 1; transform: translateY(0); }
        }

        /* --- PHẦN NỘI DUNG --- */
        .content-body {
            padding: 30px 20px;
            max-width: 1000px;
            margin: 0 auto;
        }

        .law-soft-card {
            background: white;
            padding: 20px;
            margin-bottom: 15px;
            border-radius: 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            border: 2px solid var(--card-border);
            transition: 0.3s;
        }

        .law-soft-card:hover {
            transform: translateY(-5px);
            border-color: var(--primary-cute);
            box-shadow: 0 5px 15px rgba(255, 133, 161, 0.15);
        }

        .cute-btn {
            background: var(--primary-cute);
            color: white;
            border: none;
            padding: 10px 25px;
            border-radius: 20px;
            cursor: pointer;
            font-weight: bold;
            font-family: 'Comfortaa', cursive;
            transition: 0.3s;
        }

        .cute-btn:hover {
            background: #ff5c8a;
            transform: scale(1.05);
        }
    </style>
</head>
<body>

    <nav class="top-nav">
        <div class="nav-container">

            <a href="home" class="logo-cute">
                <i class="fas fa-heart"></i> &nbsp; LunaHocLuat.VN
            </a>

            <div class="search-box">
                <form action="search" method="GET">
                    <input type="text" name="query" placeholder="Tìm kiếm luật...">
                    <i class="fas fa-search"></i>
                </form>
            </div>

            <%-- ✅ Hiện tên user đang đăng nhập + nút đăng xuất --%>
            <div class="user-area">
                <span class="user-name">
                    <i class="fas fa-user-circle"></i>
                    ${sessionScope.username}
                </span>
                <a href="changePassword" class="btn-logout" style="background:rgba(255,255,255,0.15);">
                    <i class="fas fa-key"></i> Đổi mật khẩu
                </a>
                <a href="logout" class="btn-logout">
                    <i class="fas fa-sign-out-alt"></i> Đăng xuất
                </a>
            </div>

        </div>
    </nav>

    <ul class="main-menu">
        <li><a href="home">Trang chủ <i class="fas fa-home"></i></a></li>

        <li>
            <a href="quiz?category=thuongmai">Thương mại <i class="fas fa-briefcase"></i></a>
            <ul class="dropdown">
                <c:forEach var="item" items="${thuongMaiList}">
                    <li><a href="detail?id=${item.id}">${item.title}</a></li>
                </c:forEach>
            </ul>
        </li>

        <li>
            <a href="quiz?category=hinhsu">Tố tụng Hình sự <i class="fas fa-gavel"></i></a>
            <ul class="dropdown">
                <c:forEach var="item" items="${toTungHinhSuList}">
                    <li><a href="detail?id=${item.id}">${item.title}</a></li>
                </c:forEach>
            </ul>
        </li>

        <li>
            <a href="quiz?category=honnhan">Hôn nhân Gia đình <i class="fas fa-heart"></i></a>
            <ul class="dropdown">
                <c:forEach var="item" items="${honNhanList}">
                    <li><a href="detail?id=${item.id}">${item.title}</a></li>
                </c:forEach>
            </ul>
        </li>

        <li>
            <a href="quiz?category=sohuutritue">Sở hữu trí tuệ <i class="fas fa-lightbulb"></i></a>
            <ul class="dropdown">
                <c:forEach var="item" items="${soHuuTriTueList}">
                    <li><a href="detail?id=${item.id}">${item.title}</a></li>
                </c:forEach>
            </ul>
        </li>
    </ul>

    <div class="content-body">
        <h2 style="color: var(--primary-cute); text-align: center; margin-bottom: 30px;">
            💖 Thư viện bài học của Luna 💖
        </h2>

        <c:forEach var="law" items="${laws}">
            <div class="law-soft-card">
                <div>
                    <strong style="font-size: 1.2em;">${law.title}</strong>
                    <p style="font-size: 0.8em; color: #a18a8e; margin: 5px 0 0 0;">
                        Cập nhật mới nhất dành cho Luna 🌸
                    </p>
                </div>
                <button class="cute-btn" onclick="location.href='detail?id=${law.id}'">
                    Học ngay ✨
                </button>
            </div>
        </c:forEach>
    </div>

</body>
</html>
