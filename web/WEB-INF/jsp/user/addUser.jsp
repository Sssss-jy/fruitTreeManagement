<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>添加用户</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f8f9fa;
            padding: 20px;
        }

        .form-container {
            background: white;
            border-radius: 8px;
            padding: 30px;
            width: 400px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            border: 1px solid #e0e0e0;
            margin-top: 20px;
            margin-left: 400px; /* 向左偏移30px */
        }

        .form-title {
            text-align: center;
            color: #2e7d32;
            margin-bottom: 25px;
            font-size: 20px;
            font-weight: bold;
        }

        .form-row {
            margin-bottom: 20px;
            display: flex;
            align-items: center;
        }

        .form-label {
            width: 100px;
            text-align: right;
            padding-right: 15px;
            font-weight: bold;
            color: #333;
        }

        .form-input {
            flex: 1;
        }

        .form-input input[type="text"],
        .form-input input[type="password"] {
            width: 100%;
            padding: 8px 12px;
            border: 1px solid #ddd;
            border-radius: 4px;
            box-sizing: border-box;
            font-size: 14px;
        }

        .form-input input:focus {
            border-color: #2e7d32;
            outline: none;
            box-shadow: 0 0 0 2px rgba(46, 125, 50, 0.1);
        }

        .radio-group {
            display: flex;
            gap: 20px;
        }

        .radio-group label {
            display: flex;
            align-items: center;
            cursor: pointer;
        }

        .radio-group input[type="radio"] {
            margin-right: 5px;
        }

        .submit-btn {
            width: 100%;
            padding: 12px;
            background: #2e7d32;
            color: white;
            border: none;
            border-radius: 4px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            transition: background-color 0.3s;
        }

        .submit-btn:hover {
            background: #1b5e20;
        }

        .error-msg {
            color: #d32f2f;
            text-align: center;
            margin: 10px 0;
            font-size: 14px;
            font-weight: bold;
        }

        .hint-text {
            font-size: 12px;
            color: #666;
            margin-top: 5px;
        }
    </style>
</head>
<body>
<div class="form-container">
    <div class="form-title">添加新用户</div>

    <form action="${pageContext.request.contextPath}/user?methodName=addUser" method="post">
        <div class="form-row">
            <div class="form-label">用户名：</div>
            <div class="form-input">
                <input type="text" name="loginName" placeholder="请输入用户名" required>
            </div>
        </div>

        <div class="form-row">
            <div class="form-label">昵称：</div>
            <div class="form-input">
                <input type="text" name="nickName" placeholder="请输入昵称">
            </div>
        </div>

        <div class="form-row">
            <div class="form-label">密码：</div>
            <div class="form-input">
                <input type="password" value="123456" name="password" required>
                <div class="hint-text">默认密码：123456</div>
            </div>
        </div>

        <div class="form-row">
            <div class="form-label">联系方式：</div>
            <div class="form-input">
                <input type="text" name="phone" placeholder="请输入手机号（可选）">
            </div>
        </div>

        <div class="form-row">
            <div class="form-label">性别：</div>
            <div class="form-input">
                <div class="radio-group">
                    <label>
                        <input type="radio" name="sex" value="1"> 男
                    </label>
                    <label>
                        <input type="radio" name="sex" value="2"> 女
                    </label>
                </div>
            </div>
        </div>

        <div class="error-msg">
            ${msg}
        </div>

        <div class="form-row" style="margin-top: 25px;">
            <div class="form-input">
                <button type="submit" class="submit-btn">添加用户</button>
            </div>
        </div>
    </form>
</div>
</body>
</html>










<%--<%@ page contentType="text/html;charset=UTF-8" language="java" %>--%>
<%--<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>--%>
<%--<html>--%>
<%--<head>--%>
<%--    <title>Title</title>--%>
<%--    <style>--%>
<%--        .addBtn{--%>
<%--            width: 200px;--%>
<%--            background: #3456e7;--%>
<%--            border:0;--%>
<%--            color: #fff;--%>
<%--            font-size: 16px;--%>
<%--            font-weight: bold--%>
<%--        }--%>
<%--        .addBtn:hover {--%>
<%--            background-color: #b7cbf1;--%>
<%--        }--%>
<%--        .addBtn:active {--%>
<%--            box-shadow: 0 2px #666;--%>
<%--            transform: translateY(4px);--%>
<%--        }--%>
<%--    </style>--%>
<%--</head>--%>
<%--<body>--%>
<%--<form action="${pageContext.request.contextPath}/user?methodName=addUser" method="post">--%>
<%--  <table style="width: 300px;height: 250px">--%>
<%--    <tr>--%>
<%--      <td>用户名：</td>--%>
<%--      <td><input type="text"  name="loginName" required></td>--%>
<%--    </tr>--%>
<%--    <tr>--%>
<%--      <td>昵称：</td>--%>
<%--      <td><input type="text" name="nickName"></td>--%>
<%--    </tr>--%>
<%--      <tr>--%>
<%--          <td>昵称：</td>--%>
<%--          <td><input type="password" value="123456" name="password" required><span style="font-size: 12px"><br>默认密码：123456</span></td>--%>
<%--      </tr>--%>
<%--    <tr>--%>
<%--      <td>联系方式：</td>--%>
<%--      <td><input type="text" name="phone"></td>--%>
<%--    </tr>--%>
<%--    <tr>--%>
<%--      <td>性别：</td>--%>
<%--      <td>--%>
<%--          男<input type="radio" name="sex" value="1">--%>
<%--          女<input type="radio" name="sex" value="2">--%>
<%--    </tr>--%>
<%--    <tr>--%>
<%--        <td colspan="2" style="text-align: center">--%>
<%--            <input type="submit" value="添加" class="addBtn" >--%>
<%--            <div style="font-size: 12px;color: red ;text-align: center">${msg}</div>--%>
<%--        </td>--%>
<%--    </tr>--%>
<%--  </table>--%>
<%--</form>--%>
<%--</body>--%>
<%--</html>--%>
