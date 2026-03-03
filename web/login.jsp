<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>用户登录 - 智慧果园</title>
    <style>
        body {
            margin: 0;
            padding: 0;
            font-family: Arial, sans-serif;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            background-image: url("./static/img/背景.jpg");
            background-size: cover; /* 完全覆盖页面 */
            background-position: center;
            background-repeat: no-repeat;
            background-attachment: fixed; /* 固定背景 */
        }

        /* 调整遮罩层透明度 */
        body::before {
            content: '';
            position: fixed;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background-color: rgba(255, 255, 255, 0.85); /* 增加透明度让背景更清晰 */
            z-index: 0;
        }

        .login-box {
            width: 400px;
            background: white;
            border-radius: 8px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.2);
            z-index: 1;
            position: relative;
            border: 1px solid #e0e0e0;
        }

        .login-header {
            background: #2e7d32; /* 绿色主题 */
            color: white;
            padding: 25px;
            text-align: center;
            border-radius: 8px 8px 0 0;
        }

        .login-header h1 {
            margin: 0;
            font-size: 26px;
            font-weight: bold;
        }

        .login-body {
            padding: 35px;
        }

        .form-group {
            margin-bottom: 24px;
        }

        .form-group label {
            display: block;
            margin-bottom: 8px;
            font-weight: bold;
            color: #333;
            font-size: 14px;
        }

        .form-group input {
            width: 100%;
            padding: 12px;
            border: 1px solid #ddd;
            border-radius: 4px;
            box-sizing: border-box;
            font-size: 14px;
            transition: border-color 0.3s;
        }

        .form-group input:focus {
            border-color: #2e7d32; /* 绿色边框 */
            outline: none;
            box-shadow: 0 0 0 2px rgba(46, 125, 50, 0.1);
        }

        .login-btn {
            width: 100%;
            padding: 14px;
            background: #2e7d32; /* 绿色按钮 */
            color: white;
            border: none;
            border-radius: 4px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            margin-top: 10px;
            transition: background-color 0.3s;
        }

        .register-link {
            text-align: center;
            margin-top: 25px;
            padding-top: 20px;
            border-top: 1px solid #eee;
            font-size: 14px;
            color: #666;
        }

        .register-link a {
            color: #2e7d32; /* 绿色链接 */
            text-decoration: none;
            font-weight: bold;
            margin-left: 5px;
        }

    </style>
</head>
<body>
<div class="login-box">
    <div class="login-header">
        <h1>智慧果园管理系统</h1>
    </div>

    <div class="login-body">
        <form action="${pageContext.request.contextPath}/login?methodName=login" method="post">
            <div class="form-group">
                <label>用户名</label>
                <input type="text" name="loginName" placeholder="请输入用户名" required>
            </div>

            <div class="form-group">
                <label>密码</label>
                <input type="password" name="password" placeholder="请输入密码" required>
            </div>


            <button type="submit" class="login-btn">登录</button>
        </form>

        <div class="register-link">
            没有账号？请先<a href="register.jsp">注册</a>
        </div>
    </div>
</div>
</body>
</html>





<%--<%@ page contentType="text/html;charset=UTF-8" language="java" %>--%>
<%--<!DOCTYPE html>--%>
<%--<html lang="en">--%>
<%--<head>--%>
<%--    <meta charset="UTF-8">--%>
<%--    <title>Title</title>--%>
<%--    <style>--%>
<%--        *{--%>
<%--            margin: 0;--%>
<%--            padding: 0;--%>
<%--        }--%>
<%--        body{--%>
<%--            background-color: #00ffff22;--%>
<%--        }--%>
<%--        #body{--%>
<%--            width: 460px;--%>
<%--            height: 600px;--%>
<%--            background-color: #ffffff99;--%>
<%--            border:2px solid #0000ff ;--%>
<%--            border-radius: 20px;--%>
<%--            margin: 80px auto 0;--%>
<%--        }--%>
<%--        #body-head{--%>
<%--            width: 360px;--%>
<%--            height: 100px;--%>
<%--            background-color: rgb(104, 226, 253);--%>
<%--            border-radius: 20px;--%>
<%--            margin: 50px auto 0;--%>
<%--            text-align: center;--%>
<%--            line-height: 100px;--%>
<%--            font-size: 32px;--%>
<%--            font-weight: bolder;--%>
<%--            color: white;--%>
<%--        }--%>
<%--        #body-content{--%>
<%--            width: 360px;--%>
<%--            height: 360px;--%>
<%--            background-color: rgb(172, 214, 246);--%>
<%--            border: 1px solid rgb(173, 214, 243);--%>
<%--            border-radius: 20px;--%>
<%--            margin: 50px auto 0;--%>
<%--        }--%>
<%--        .form-input{--%>
<%--            margin:27px auto 0  ;--%>
<%--            width: 320px;--%>
<%--            height: 80px;--%>
<%--            line-height: 80px;--%>
<%--        }--%>
<%--        .form-label{--%>
<%--            float: left;--%>
<%--            width: 80px;--%>
<%--            text-align: right;--%>
<%--            font-size: 18px;--%>
<%--            font-weight: bolder;--%>
<%--            color: black;--%>
<%--        }--%>
<%--        .form-value{--%>
<%--            float: left;--%>
<%--            width: 240px;--%>
<%--        }--%>
<%--        .form-value input{--%>
<%--            width: 220px;--%>
<%--            height: 28px;--%>
<%--            padding-left: 10px ;--%>
<%--        }--%>
<%--        .clear{--%>
<%--            clear: both;--%>
<%--        }--%>
<%--        .form-submit{--%>
<%--            margin:27px auto 0  ;--%>
<%--            width: 320px;--%>
<%--            height: 80px;--%>
<%--            line-height: 80px;--%>
<%--        }--%>
<%--        .form-submit input{--%>
<%--            width: 320px;--%>
<%--            height: 40px;--%>
<%--            background-color: rgb(104, 226, 253);--%>
<%--            border: 0;--%>
<%--            font-size: 20px;--%>
<%--            font-weight:bolder ;--%>
<%--            color: white;--%>
<%--            border-radius: 10px;--%>
<%--        }--%>
<%--    </style>--%>
<%--</head>--%>
<%--<body>--%>
<%--<!----%>
<%--    get和post提交方式的区别：get提交方式会将参数拼接到url地址后，POST提交方式的参数会封装到请求体（requeset Body）--%>
<%--    由于地址栏的长度是有限的，所以get提交方式的参数长度不能超过1000 post提交方式理论上没有限制的--%>
<%---->--%>
<%--    <div id="body">--%>
<%--        <div id="body-head">--%>
<%--            用户管理系统--%>
<%--        </div>--%>
<%--        <div id="body-content">--%>
<%--            <form action="${pageContext.request.contextPath}/login?methodName=login" method="post">--%>
<%--                <div class="form-input">--%>
<%--                    <div class="form-label">--%>
<%--                        <label>用户名:</label>--%>
<%--                    </div>--%>
<%--                    <div class="form-value">--%>
<%--                        <input type="text" name="loginName"><br/>--%>
<%--                    </div>--%>
<%--                    <div class="clear"></div>--%>
<%--                </div>--%>
<%--                <div class="form-input">--%>
<%--                    <div class="form-label">--%>
<%--                        <label>密码:</label>--%>
<%--                    </div>--%>
<%--                    <div class="form-value">--%>
<%--                        <input type="password" name="password"><br>--%>
<%--                    </div>--%>
<%--                    <div class="clear"></div>--%>
<%--                </div>--%>
<%--                <div class="form-submit">--%>
<%--                    <input type="submit" value="登录">--%>
<%--                    <div style="font-size: 12px;color: red ;text-align: center">${msg}</div>--%>
<%--                </div>--%>

<%--            </form>--%>
<%--            <div style="" align="center">--%>
<%--                没有账号？请先<a href="register.jsp">注册</a>--%>
<%--            </div>--%>
<%--        </div>--%>

<%--    </div>--%>


<%--</body>--%>
<%--</html>--%>