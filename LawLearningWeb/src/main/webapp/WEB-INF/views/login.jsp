<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Đăng nhập - LunaHocLuat 💖</title>
    <link href="https://fonts.googleapis.com/css2?family=Comfortaa:wght@400;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        :root {
            --primary-cute: #ff85a1;
            --bg-cute: #fff5f8;
            --text-cute: #4a4a4a;
            --accent-mint: #bbf2db;
        }

        * { box-sizing: border-box; margin: 0; padding: 0; }

        body {
            font-family: 'Comfortaa', cursive;
            background-color: var(--bg-cute);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
            color: var(--text-cute);
        }

        /* Các bong bóng trang trí nền */
        body::before {
            content: '';
            position: fixed;
            top: -100px; left: -100px;
            width: 400px; height: 400px;
            background: radial-gradient(circle, #ffd6e3 0%, transparent 70%);
            border-radius: 50%;
            z-index: 0;
        }
        body::after {
            content: '';
            position: fixed;
            bottom: -80px; right: -80px;
            width: 350px; height: 350px;
            background: radial-gradient(circle, #d6f5e8 0%, transparent 70%);
            border-radius: 50%;
            z-index: 0;
        }

        .login-card {
            background: white;
            border-radius: 30px;
            border: 2px solid #ffe8ef;
            padding: 50px 45px;
            width: 100%;
            max-width: 430px;
            box-shadow: 0 20px 60px rgba(255, 133, 161, 0.15);
            position: relative;
            z-index: 1;
        }

        .login-logo {
            text-align: center;
            margin-bottom: 30px;
        }

        .login-logo .icon-wrap {
            width: 80px;
            height: 80px;
            background: linear-gradient(135deg, #ff85a1, #ffb3c6);
            border-radius: 50%;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            margin-bottom: 15px;
            box-shadow: 0 8px 20px rgba(255, 133, 161, 0.35);
        }

        .login-logo .icon-wrap i {
            font-size: 2em;
            color: white;
        }

        .login-logo h1 {
            font-size: 1.6em;
            color: var(--primary-cute);
            margin-bottom: 5px;
        }

        .login-logo p {
            font-size: 0.85em;
            color: #aaa;
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-group label {
            display: block;
            font-size: 0.85em;
            color: #888;
            margin-bottom: 8px;
        }

        .input-wrap {
            position: relative;
        }

        .input-wrap i {
            position: absolute;
            left: 16px;
            top: 50%;
            transform: translateY(-50%);
            color: #ccc;
            transition: 0.3s;
        }

        .input-wrap input {
            width: 100%;
            padding: 14px 14px 14px 44px;
            border: 2px solid #f0f0f0;
            border-radius: 50px;
            font-family: 'Comfortaa', cursive;
            font-size: 0.95em;
            outline: none;
            transition: 0.3s;
            color: var(--text-cute);
        }

        .input-wrap input:focus {
            border-color: var(--primary-cute);
            box-shadow: 0 0 0 4px rgba(255, 133, 161, 0.1);
        }

        .input-wrap input:focus + i,
        .input-wrap:focus-within i {
            color: var(--primary-cute);
        }

        /* Thông báo lỗi */
        .error-msg {
            background: #fff0f3;
            border: 1px solid #ffccd5;
            border-radius: 15px;
            padding: 12px 16px;
            font-size: 0.85em;
            color: #c0392b;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .btn-login {
            width: 100%;
            background: linear-gradient(135deg, #ff85a1, #fd7092);
            color: white;
            border: none;
            padding: 16px;
            border-radius: 50px;
            font-size: 1.05em;
            font-weight: bold;
            font-family: 'Comfortaa', cursive;
            cursor: pointer;
            box-shadow: 0 8px 20px rgba(255, 133, 161, 0.4);
            transition: 0.3s;
            margin-top: 10px;
        }

        .btn-login:hover {
            transform: translateY(-2px);
            box-shadow: 0 12px 25px rgba(255, 133, 161, 0.5);
        }

        .btn-login:active {
            transform: translateY(0);
        }

        .hint-box {
            margin-top: 25px;
            background: var(--bg-cute);
            border-radius: 15px;
            padding: 14px 18px;
            font-size: 0.8em;
            color: #aaa;
            text-align: center;
            line-height: 1.8;
        }

        .hint-box strong { color: var(--primary-cute); }
    </style>
</head>
<body>

    <div class="login-card">
        <div class="login-logo">
            <div class="icon-wrap">
                <i class="fas fa-heart"></i>
            </div>
            <h1>LunaHocLuat.VN</h1>
            <p>Đăng nhập để học cùng Luna nhé! ✨</p>
        </div>

        <%-- Hiện thông báo lỗi nếu có --%>
        <c:if test="${not empty error}">
            <div class="error-msg">
                <i class="fas fa-exclamation-circle"></i>
                ${error}
            </div>
        </c:if>

        <form action="login" method="POST">
            <div class="form-group">
                <label>Tên đăng nhập</label>
                <div class="input-wrap">
                    <i class="fas fa-user"></i>
                    <input type="text" name="username" placeholder="Nhập username..."
                           value="${param.username}" required autofocus>
                </div>
            </div>

            <div class="form-group">
                <label>Mật khẩu</label>
                <div class="input-wrap">
                    <i class="fas fa-lock"></i>
                    <input type="password" name="password" placeholder="Nhập mật khẩu..." required>
                </div>
            </div>

            <button type="submit" class="btn-login">
                <i class="fas fa-sign-in-alt"></i> Đăng nhập thôi!
            </button>
        </form>

        <div class="hint-box">
            Chưa có tài khoản? &nbsp;
            <a href="register" style="color: var(--primary-cute); font-weight: bold; text-decoration: none;">
                Đăng ký ngay 🌸
            </a>
        </div>
    </div>

</body>
</html>
