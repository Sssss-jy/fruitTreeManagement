<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>顶部导航</title>
    <style>
        body {
            margin: 0;
            padding: 0;
            font-family: Arial, sans-serif;
            background: #2e7d32; /* 绿色背景 */
            color: white;
            height: 50px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 0 20px;
        }

        .system-title {
            font-size: 20px;
            font-weight: bold;
            letter-spacing: 1px;
        }

        .user-info {
            display: flex;
            align-items: center;
            gap: 20px;
            font-size: 14px;
        }

        .welcome-text {
            color: rgba(255, 255, 255, 0.9);
        }

        .user-name {
            font-weight: bold;
            color: #fff;
        }

        .logout-link {
            background: rgba(255, 255, 255, 0.2);
            color: white;
            text-decoration: none;
            padding: 6px 15px;
            border-radius: 4px;
            font-size: 13px;
            transition: all 0.3s;
            border: 1px solid rgba(255, 255, 255, 0.3);
        }

        /* 响应式调整 */
        @media (max-width: 768px) {
            body {
                flex-direction: column;
                justify-content: center;
                padding: 10px;
            }

            .system-title {
                margin-bottom: 10px;
                font-size: 18px;
            }

            .user-info {
                flex-direction: column;
                gap: 10px;
            }
        }
    </style>
</head>
<body>
<div class="system-title">
    智慧果园管理系统
</div>

<div class="user-info">
    <div class="welcome-text">
        欢迎您，<span class="user-name">${pageContext.request.session.getAttribute("currentUser").nickName}</span>
    </div>
    <a href="${pageContext.request.contextPath}/login?methodName=logout" target="_parent" class="logout-link">
        退出登录
    </a>
</div>
</body>
</html>






<%--<%@ page contentType="text/html;charset=UTF-8" language="java" %>--%>
<%--<!DOCTYPE html>--%>
<%--<html lang="en">--%>
<%--<head>--%>
<%--    <meta charset="UTF-8">--%>
<%--    <title>Title</title>--%>
<%--</head>--%>
<%--<body>--%>
<%--<div style="height: 100%;font-size: 18px;line-height: 21px;color: white">--%>
<%--    智慧果园管理系统--%>
<%--    <div style="width: 180px;float: right;font-size: 13px;margin-top: 10px">--%>
<%--        ${pageContext.request.session.getAttribute("currentUser").nickName}欢迎您!--%>
<%--            <span style="display: inline-block;width: 60px;float: right"><a href="${pageContext.request.contextPath}/login?methodName=logout" target="_parent">退出登录</a></span>--%>
<%--    </div>--%>
<%--</div>--%>
<%--</body>--%>
<%--</html>--%>
