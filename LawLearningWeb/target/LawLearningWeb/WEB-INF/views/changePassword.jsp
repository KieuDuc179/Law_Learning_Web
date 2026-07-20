<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Đổi mật khẩu - LunaHocLuat 💖</title>
    <link href="https://fonts.googleapis.com/css2?family=Comfortaa:wght@400;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        :root {
            --primary-cute: #ff85a1;
            --bg-cute: #fff5f8;
            --text-cute: #4a4a4a;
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
        .card {
            background: white;
            border-radius: 30px;
            border: 2px solid #ffe8ef;
            padding: 45px;
            width: 100%;
            max-width: 440px;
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
        .input-wrap i.icon-left {
            position: absolute;
            left: 16px; top: 50%;
            transform: translateY(-50%);
            color: #ddd;
            transition: 0.3s;
        }
        .input-wrap:focus-within i.icon-left { color: var(--primary-cute); }

        /* Nút toggle hiện/ẩn password */
        .input-wrap .toggle-pw {
            position: absolute;
            right: 16px; top: 50%;
            transform: translateY(-50%);
            color: #ccc;
            cursor: pointer;
            border: none;
            background: none;
            padding: 0;
            transition: 0.3s;
        }
        .input-wrap .toggle-pw:hover { color: var(--primary-cute); }

        .input-wrap input {
            width: 100%;
            padding: 13px 42px 13px 42px;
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

        /* Thanh độ mạnh password */
        .strength-bar {
            height: 4px;
            border-radius: 10px;
            background: #f0f0f0;
            margin-top: 8px;
            overflow: hidden;
        }
        .strength-fill {
            height: 100%;
            border-radius: 10px;
            width: 0%;
            transition: 0.4s;
        }
        .strength-label {
            font-size: 0.75em;
            margin-top: 4px;
            padding-left: 8px;
            color: #bbb;
        }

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
        .success-msg {
            background: #f0fff8;
            border: 1px solid #bbf2db;
            border-radius: 15px;
            padding: 11px 16px;
            font-size: 0.83em;
            color: #2d6a4f;
            margin-bottom: 16px;
            display: flex;
            align-items: center;
            gap: 8px;
        }
        .btn-submit {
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
        .btn-submit:hover {
            transform: translateY(-2px);
            box-shadow: 0 12px 25px rgba(255, 133, 161, 0.5);
        }
        .back-link {
            text-align: center;
            margin-top: 20px;
            font-size: 0.85em;
        }
        .back-link a {
            color: var(--primary-cute);
            text-decoration: none;
            font-weight: bold;
        }
        .back-link a:hover { text-decoration: underline; }
    </style>
</head>
<body>
    <div class="card">
        <div class="card-logo">
            <div class="icon-wrap">
                <i class="fas fa-key"></i>
            </div>
            <h1>Đổi mật khẩu</h1>
            <p>Xin chào <strong style="color:var(--primary-cute)">${sessionScope.username}</strong>! 🌸</p>
        </div>

        <c:if test="${not empty error}">
            <div class="error-msg">
                <i class="fas fa-exclamation-circle"></i> ${error}
            </div>
        </c:if>
        <c:if test="${not empty success}">
            <div class="success-msg">
                <i class="fas fa-check-circle"></i> ${success}
            </div>
        </c:if>

        <form action="changePassword" method="POST">

            <div class="form-group">
                <label>Mật khẩu hiện tại <span style="color:#ff85a1">*</span></label>
                <div class="input-wrap">
                    <i class="fas fa-lock icon-left"></i>
                    <input type="password" id="oldPw" name="oldPassword" placeholder="Nhập mật khẩu hiện tại..." required>
                    <button type="button" class="toggle-pw" onclick="togglePw('oldPw', this)">
                        <i class="fas fa-eye"></i>
                    </button>
                </div>
            </div>

            <div class="form-group">
                <label>Mật khẩu mới <span style="color:#ff85a1">*</span></label>
                <div class="input-wrap">
                    <i class="fas fa-lock icon-left"></i>
                    <input type="password" id="newPw" name="newPassword"
                           placeholder="Ít nhất 6 ký tự..." required
                           oninput="checkStrength(this.value)">
                    <button type="button" class="toggle-pw" onclick="togglePw('newPw', this)">
                        <i class="fas fa-eye"></i>
                    </button>
                </div>
                <div class="strength-bar">
                    <div class="strength-fill" id="strengthFill"></div>
                </div>
                <div class="strength-label" id="strengthLabel"></div>
            </div>

            <div class="form-group">
                <label>Nhập lại mật khẩu mới <span style="color:#ff85a1">*</span></label>
                <div class="input-wrap">
                    <i class="fas fa-lock icon-left"></i>
                    <input type="password" id="newPw2" name="newPassword2"
                           placeholder="Nhập lại mật khẩu mới..." required
                           oninput="checkMatch()">
                    <button type="button" class="toggle-pw" onclick="togglePw('newPw2', this)">
                        <i class="fas fa-eye"></i>
                    </button>
                </div>
                <div class="strength-label" id="matchLabel"></div>
            </div>

            <button type="submit" class="btn-submit">
                <i class="fas fa-save"></i> Lưu mật khẩu mới
            </button>
        </form>

        <div class="back-link">
            <a href="home"><i class="fas fa-home"></i> Về trang chủ</a>
        </div>
    </div>

    <script>
        function togglePw(id, btn) {
            const input = document.getElementById(id);
            const icon  = btn.querySelector('i');
            if (input.type === 'password') {
                input.type = 'text';
                icon.className = 'fas fa-eye-slash';
            } else {
                input.type = 'password';
                icon.className = 'fas fa-eye';
            }
        }

        function checkStrength(val) {
            const fill  = document.getElementById('strengthFill');
            const label = document.getElementById('strengthLabel');
            let score = 0;
            if (val.length >= 6)  score++;
            if (val.length >= 10) score++;
            if (/[A-Z]/.test(val)) score++;
            if (/[0-9]/.test(val)) score++;
            if (/[^A-Za-z0-9]/.test(val)) score++;

            const levels = [
                { w: '20%',  color: '#ff4d6d', text: 'Rất yếu 😬' },
                { w: '40%',  color: '#ff85a1', text: 'Yếu 🥺' },
                { w: '60%',  color: '#f4a261', text: 'Trung bình 😊' },
                { w: '80%',  color: '#52b788', text: 'Mạnh 💪' },
                { w: '100%', color: '#2d6a4f', text: 'Rất mạnh 🔒' },
            ];
            const lv = levels[Math.min(score, 4)];
            fill.style.width = val.length === 0 ? '0%' : lv.w;
            fill.style.background = lv.color;
            label.textContent = val.length === 0 ? '' : lv.text;
            label.style.color = lv.color;
        }

        function checkMatch() {
            const pw1   = document.getElementById('newPw').value;
            const pw2   = document.getElementById('newPw2').value;
            const label = document.getElementById('matchLabel');
            if (pw2.length === 0) { label.textContent = ''; return; }
            if (pw1 === pw2) {
                label.textContent = '✅ Mật khẩu khớp!';
                label.style.color = '#2d6a4f';
            } else {
                label.textContent = '❌ Chưa khớp...';
                label.style.color = '#c0392b';
            }
        }
    </script>
</body>
</html>
