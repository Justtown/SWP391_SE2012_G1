<%&@page contentType="text/html; charset=UTF-8" language="java" %>
<!DOCTYPE HTML>
<html>
<head>
    <meta charset="UTF-8">
    <title>Sign Up</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f4;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }
        .signup-container {
            background-color: #fff;
            padding: 20px;
            border-radius: 5px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            width: 300px;
        }
        .signup-container h1 {
            text-align: center;
            margin-bottom: 20px;
        }
        .signup-form label {
            display: block;
            margin-bottom: 5px;
        }
        .signup-form input {
            width: 100%;
            padding: 8px;
            margin-bottom: 15px;
            border: 1px solid #ccc;
            border-radius: 4px;
        }
        .signup-form button {
            width: 100%;
            padding: 10px;
            background-color: #28a745;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
        }
        .signup-form button:hover {
            background-color: #218838;
        }
    </style>
</head>
<body>
    <div class="signup-container">
        <h1>Tạo tài khoản của bạn</h1>
        <div class="signup-form">
            <%
                String emailAddress = request.getParameter("email");
                String fullName = request.getParameter("fullName");
                String phone = request.getParameter("phone");
                String password = request.getParameter("password");
            %>
            <form action="${pageContext.request.contextPath}/signup" method="post">
                <label for="email">Địa chỉ email:</label>
                <input type="email" id="email" name="email" value="<%= emailAddress != null ? emailAddress : "" %>" required>

                <label for="fullName">Họ và tên:</label>
                <input type="text" id="fullName" name="fullName" value="<%= fullName != null ? fullName : "" %>" required>

                <label for="phone">Số điện thoại:</label>
                <input type="text" id="phone" name="phone" value="<%= phone != null ? phone : "" %>" required>

                <label for="password">Mật khẩu:</label>
                <input type="password" id="password" name="password" required>

                <button type="submit">Đăng ký</button>
            </form>
        </div>
    </div>
</body>
</html>