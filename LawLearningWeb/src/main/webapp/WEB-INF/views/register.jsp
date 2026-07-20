<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Đăng ký - LunaHocLuat 💖</title>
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
        .register-card {
            background: white;
            border-radius: 30px;
            border: 2px solid #ffe8ef;
            padding: 45px 45px;
            width: 100%;
            max-width: 450px;
            box-shadow: 0 20px 60px rgba(255, 133, 161, 0.15);
            position: relative;
            z-index: 1;
        }
        .card-logo {
            text-align: center;
            margin-bottom: 28px;
        }
        .icon-wrap {
            width: 70px; height: 70px;
            background: linear-gradient(135deg, #ff85a1, #ffb3c6);
            border-radius: 50%;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            margin-bottom: 12px;
            box-shadow: 0 8px 20px rgba(255, 133, 161, 0.35);
        }
        .icon-wrap i { font-size: 1.8em; color: white; }
        .card-logo h1 { font-size: 1.5em; color: var(--primary-cute); margin-bottom: 4px; }
        .card-logo p  { font-size: 0.82em; color: #aaa; }

        .form-group { margin-bottom: 16px; }
        .form-group label {
            display: block;
            font-size: 0.82em;
            color: #999;
            margin-bottom: 7px;
        }
        .input-wrap { position: relative; }
        .input-wrap i {
            position: absolute;
            left: 16px; top: 50%;
            transform: translateY(-50%);
            color: #ddd;
            transition: 0.3s;
            font-size: 0.95em;
        }
        .input-wrap input {
            width: 100%;
            padding: 13px 14px 13px 42px;
            border: 2px solid #f0f0f0;
            border-radius: 50px;
            font-family: 'Comfortaa', cursive;
            font-size: 0.93em;
            outline: none;
            transition: 0.3s;
            color: var(--text-cute);
        }
        .input-wrap input:focus {
            border-color: var(--primary-cute);
            box-shadow: 0 0 0 4px rgba(255, 133, 161, 0.1);
        }
        .input-wrap:focus-within i { color: var(--primary-cute); }

        .error-msg {
            background: #fff0f3;
            border: 1px solid #ffccd5;
            border-radius: 15px;
            padding: 11px 16px;
            font-size: 0.83em;
            color: #c0392b;
            margin-bottom: 16px;
            display: flex;
            align-items: center;
            gap: 8px;
        }
        .btn-register {
            width: 100%;
            background: linear-gradient(135deg, #ff85a1, #fd7092);
            color: white;
            border: none;
            padding: 15px;
            border-radius: 50px;
            font-size: 1em;
            font-weight: bold;
            font-family: 'Comfortaa', cursive;
            cursor: pointer;
            box-shadow: 0 8px 20px rgba(255, 133, 161, 0.4);
            transition: 0.3s;
            margin-top: 8px;
        }
        .btn-register:hover {
            transform: translateY(-2px);
            box-shadow: 0 12px 25px rgba(255, 133, 161, 0.5);
        }
        .login-link {
            text-align: center;
            margin-top: 20px;
            font-size: 0.85em;
            color: #bbb;
        }
        .login-link a {
            color: var(--primary-cute);
            text-decoration: none;
            font-weight: bold;
        }
        .login-link a:hover { text-decoration: underline; }
        .hint { font-size: 0.75em; color: #ccc; margin-top: 5px; padding-left: 15px; }
    </style>
</head>
<body>
    <div class="register-card">
        <div class="card-logo">
            <div class="icon-wrap">
                <i class="fas fa-user-plus"></i>
            </div>
            <h1>Tạo tài khoản mới</h1>
            <p>Tham gia học luật cùng Luna nhé! 🌸</p>
        </div>

        <c:if test="${not empty error}">
            <div class="error-msg">
                <i class="fas fa-exclamation-circle"></i> ${error}
            </div>
        </c:if>

        <form action="register" method="POST">

            <div class="form-group">
                <label>Họ và tên</label>
                <div class="input-wrap">
                    <i class="fas fa-id-card"></i>
                    <input type="text" name="fullName" placeholder="Nguyễn Thị Luna..."
                           value="${param.fullName}">
                </div>
            </div>

            <div class="form-group">
                <label>Tên đăng nhập <span style="color:#ff85a1">*</span></label>
                <div class="input-wrap">
                    <i class="fas fa-user"></i>
                    <input type="text" name="username" placeholder="Chọn username..."
                           value="${param.username}" required>
                </div>
                <p class="hint">Chỉ dùng chữ cái, số, không dấu cách</p>
            </div>

            <div class="form-group">
                <label>Mật khẩu <span style="color:#ff85a1">*</span></label>
                <div class="input-wrap">
                    <i class="fas fa-lock"></i>
                    <input type="password" name="password" placeholder="Ít nhất 6 ký tự..." required>
                </div>
            </div>

            <div class="form-group">
                <label>Nhập lại mật khẩu <span style="color:#ff85a1">*</span></label>
                <div class="input-wrap">
                    <i class="fas fa-lock"></i>
                    <input type="password" name="password2" placeholder="Nhập lại mật khẩu..." required>
                </div>
            </div>

            <button type="submit" class="btn-register">
                <i class="fas fa-heart"></i> Đăng ký ngay!
            </button>
        </form>

        <div class="login-link">
            Đã có tài khoản? <a href="login">Đăng nhập tại đây</a>
        </div>
    </div>
</body>
</html>
