<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>修改用户信息</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f8f9fa;
            padding: 20px;
            margin: 0;
            display: flex;
            justify-content: flex-start;
            align-items: flex-start;
            min-height: 100vh;
        }

        .form-container {
            background: white;
            border-radius: 8px;
            padding: 30px;
            width: 400px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            border: 1px solid #e0e0e0;
            margin-top: 20px;
            margin-left: 400px;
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

        .form-input input[type="text"] {
            width: 100%;
            padding: 8px 12px;
            border: 1px solid #ddd;
            border-radius: 4px;
            box-sizing: border-box;
            font-size: 14px;
        }

        .form-input input[readonly] {
            background-color: #f5f5f5;
            color: #666;
            cursor: not-allowed;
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

    </style>
</head>
<body>
<div class="form-container">
    <div class="form-title">修改用户信息</div>
    <form action="${pageContext.request.contextPath}/user?methodName=updateUser" method="post">
        <input type="hidden" name="id" value="${user.id}">

        <div class="form-row">
            <div class="form-label">用户名：</div>
            <div class="form-input">
                <input type="text" value="${user.loginName}" name="loginName">
            </div>
        </div>

        <div class="form-row">
            <div class="form-label">昵称：</div>
            <div class="form-input">
                <input type="text" value="${user.nickName}" name="nickName">
            </div>
        </div>

        <div class="form-row">
            <div class="form-label">联系方式：</div>
            <div class="form-input">
                <input type="text" value="${user.phone}" name="phone">
            </div>
        </div>

        <div class="form-row">
            <div class="form-label">性别：</div>
            <div class="form-input">
                <div class="radio-group">
                    <label>
                        <input type="radio" name="sex" value="1" ${user.sex == 1 ? 'checked' : ''}> 男
                    </label>
                    <label>
                        <input type="radio" name="sex" value="2" ${user.sex == 2 ? 'checked' : ''}> 女
                    </label>
                </div>
            </div>
        </div>

        <div class="form-row" style="margin-top: 25px;">
            <div class="form-input">
                <button type="submit" class="submit-btn">保存修改</button>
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
<%--        .updateBtn{--%>
<%--            width: 200px;--%>
<%--            background: #3456e7;--%>
<%--            border:0;--%>
<%--            color: #fff;--%>
<%--            font-size: 16px;--%>
<%--            font-weight: bold--%>
<%--        }--%>
<%--        .updateBtn:hover {--%>
<%--            background-color: #b7cbf1;--%>
<%--        }--%>
<%--        .updateBtn:active {--%>
<%--            box-shadow: 0 2px #666;--%>
<%--            transform: translateY(4px);--%>
<%--        }--%>
<%--    </style>--%>
<%--</head>--%>
<%--<body>--%>
<%--<form action="${pageContext.request.contextPath}/user?methodName=updateUser" method="post">--%>
<%--  <table style="width: 300px;height: 250px">--%>
<%--    <tr>--%>
<%--      <td>用户名：</td>--%>
<%--      <td><input type="text" value="${user.loginName}" name="loginName" readonly></td>--%>
<%--    </tr>--%>
<%--    <tr>--%>
<%--      <td>昵称：</td>--%>
<%--      <td><input type="text" value="${user.nickName}" name="nickName"></td>--%>
<%--    </tr>--%>
<%--    <tr>--%>
<%--      <td>联系方式：</td>--%>
<%--      <td><input type="text" value="${user.phone}" name="phone"></td>--%>
<%--    </tr>--%>
<%--    <tr>--%>
<%--      <td>性别：</td>--%>
<%--      <td>--%>
<%--        <c:choose>--%>
<%--          <c:when test="${user.sex == 1}">--%>
<%--              男<input type="radio" name="sex" value="1" checked>--%>
<%--              女<input type="radio" name="sex" value="2">--%>
<%--          </c:when>--%>
<%--          <c:when test="${user.sex == 2}">--%>
<%--              男<input type="radio" name="sex" value="1">--%>
<%--              女<input type="radio" name="sex" value="2" checked>--%>
<%--          </c:when>--%>
<%--          <c:otherwise>--%>
<%--              男<input type="radio" name="sex" value="1">--%>
<%--              女<input type="radio" name="sex" value="2">--%>
<%--          </c:otherwise>--%>
<%--        </c:choose>--%>
<%--    </tr>--%>
<%--    <tr>--%>
<%--        <input type="hidden" name="id" value="${user.id}">--%>
<%--        <td colspan="2" style="text-align: center"><input type="submit" value="修改" class="updateBtn" ></td>--%>
<%--    </tr>--%>
<%--  </table>--%>
<%--</form>--%>
<%--</body>--%>
<%--</html>--%>
