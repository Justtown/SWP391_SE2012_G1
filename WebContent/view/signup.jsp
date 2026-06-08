<%&@page contentType="text/html; charset=UTF-8" language="java" %>
<!DOCTYPE HTML>
<html>
<head>
    <meta charset="UTF-8">
    <title>Sign Up</title>
    // <link rel="stylesheet" href="css/signup.css">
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