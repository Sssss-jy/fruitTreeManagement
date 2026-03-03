<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>左侧菜单</title>
  <style>
    body {
      margin: 0;
      padding: 15px 0;
      background-color: #f8f9fa;
      font-family: Arial, sans-serif;
    }

    ul {
      list-style: none;
      padding: 0;
      margin: 0;
    }

    li {
      margin-bottom: 2px;
    }

    a {
      display: block;
      padding: 12px 20px;
      color: #333;
      text-decoration: none;
      font-size: 14px;
      border-left: 4px solid transparent;
      transition: all 0.2s;
      background-color: white;
      margin: 0 10px;
      border-radius: 0 4px 4px 0;
    }

  </style>
</head>
<body>
<ul>
  <li><a href="${pageContext.request.contextPath}/frame?methodName=index" target="iframeContent">首页</a></li>
  <li><a href="${pageContext.request.contextPath}/user?methodName=userList" target="iframeContent">用户管理</a></li>
  <li><a href="${pageContext.request.contextPath}/treeType?methodName=treeTypeList" target="iframeContent">果树类型管理</a></li>
  <li><a href="${pageContext.request.contextPath}/orchard?methodName=orchardList" target="iframeContent">果园管理</a></li>
</ul>
</body>
</html>









<%-- <%@ page contentType="text/html;charset=UTF-8" language="java" %>--%>
<%--<!DOCTYPE html>--%>
<%--<html lang="en">--%>
<%--<head>--%>
<%--  <meta charset="UTF-8">--%>
<%--  <title>Title</title>--%>
<%--  <style>--%>
<%--    ul{--%>
<%--      list-style-type: none;--%>
<%--      padding-left: 10px;--%>
<%--    }--%>
<%--    li{--%>
<%--      margin-top: 20px;--%>
<%--    }--%>
<%--    a:link {text-decoration:none;}--%>
<%--    a:visited {text-decoration:none;}--%>
<%--    a:hover {text-decoration:none;font-size:130%;background-color: #8383e7}--%>
<%--    a:active {text-decoration:none;}--%>
<%--  </style>--%>
<%--</head>--%>
<%--<body>--%>
<%--  <ul>--%>
<%--    <li><a href="${pageContext.request.contextPath}/frame?methodName=index" target="iframeContent">首页</a></li>--%>
<%--    <li><a href="${pageContext.request.contextPath}/user?methodName=userList" target="iframeContent">用户管理</a></li>--%>
<%--    <li><a href="${pageContext.request.contextPath}/treeType?methodName=treeTypeList" target="iframeContent">果树类型管理</a></li>--%>
<%--    <li><a href="${pageContext.request.contextPath}/orchard?methodName=orchardList" target="iframeContent">果园管理</a></li>--%>
<%--  </ul>--%>
<%--</body>--%>
<%--</html>--%>
