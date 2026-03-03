<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>智慧果园管理系统</title>
  <style>
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
    }

    body {
      height: 100vh; /* 使用视口高度 */
      width: 100vw;  /* 使用视口宽度 */
      overflow: hidden; /* 隐藏页面滚动条 */
      font-family: Arial, sans-serif;
    }

    .top-frame {
      width: 100%;
      height: 50px; /* 增加一点高度 */
      border: 0;
      position: absolute;
      top: 0;
      left: 0;
      z-index: 1000;
      background-color: #2e7d32; /* 绿色主题 */
    }

    .left-frame {
      width: 200px; /* 增加宽度 */
      height: calc(100% - 50px); /* 减去顶部高度 */
      border: 0;
      position: absolute;
      top: 50px;
      left: 0;
      background-color: #f8f9fa; /* 浅灰色背景 */
      z-index: 999;
      border-right: 1px solid #e0e0e0; /* 添加右边框 */
    }

    .content-frame {
      width: calc(100% - 200px); /* 减去左侧菜单宽度 */
      height: calc(100% - 50px); /* 减去顶部高度 */
      border: 0;
      position: absolute;
      top: 50px;
      left: 200px;
      background-color: #ffffff; /* 白色内容区域背景 */
      overflow: auto; /* 内容区域可以滚动 */
    }
  </style>
</head>
<body>
<iframe src="${pageContext.request.contextPath}/frame?methodName=getTop" class="top-frame"></iframe>
<iframe src="${pageContext.request.contextPath}/frame?methodName=getContentLeft" class="left-frame"></iframe>
<iframe src="${pageContext.request.contextPath}/frame?methodName=index" class="content-frame" name="iframeContent"></iframe>
</body>
</html>










<%--<%@ page contentType="text/html;charset=UTF-8" language="java" %>--%>
<%--<!DOCTYPE html>--%>
<%--<html lang="en">--%>
<%--<head>--%>
<%--  <meta charset="UTF-8">--%>
<%--  <title>智慧果园管理系统</title>--%>
<%--  <style>--%>
<%--    * {--%>
<%--      margin: 0;--%>
<%--      padding: 0;--%>
<%--      box-sizing: border-box;--%>
<%--    }--%>

<%--    body {--%>
<%--      height: 100vh; /* 使用视口高度 */--%>
<%--      width: 100vw;  /* 使用视口宽度 */--%>
<%--      overflow: hidden; /* 隐藏页面滚动条 */--%>
<%--    }--%>

<%--    .top-frame {--%>
<%--      width: 100%;--%>
<%--      height: 42px;--%>
<%--      border: 0;--%>
<%--      position: absolute;--%>
<%--      top: 0;--%>
<%--      left: 0;--%>
<%--      z-index: 1000;--%>
<%--      background: white;--%>
<%--    }--%>

<%--    .left-frame {--%>
<%--      width: 180px;--%>
<%--      height: calc(100% - 42px); /* 减去顶部高度 */--%>
<%--      border: 0;--%>
<%--      position: absolute;--%>
<%--      top: 42px;--%>
<%--      left: 0;--%>
<%--      background-color: #cddef5;--%>
<%--      z-index: 999;--%>
<%--    }--%>

<%--    .content-frame {--%>
<%--      width: calc(100% - 180px); /* 减去左侧菜单宽度 */--%>
<%--      height: calc(100% - 42px); /* 减去顶部高度 */--%>
<%--      border: 0;--%>
<%--      position: absolute;--%>
<%--      top: 42px;--%>
<%--      left: 180px;--%>
<%--      min-width: 1950px; /* 最小宽度设为图表需要的宽度 */--%>
<%--    }--%>
<%--  </style>--%>
<%--</head>--%>
<%--<body>--%>
<%--<iframe src="${pageContext.request.contextPath}/frame?methodName=getTop" class="top-frame"></iframe>--%>
<%--<iframe src="${pageContext.request.contextPath}/frame?methodName=getContentLeft" class="left-frame"></iframe>--%>
<%--<iframe src="${pageContext.request.contextPath}/frame?methodName=index" class="content-frame" name="iframeContent"></iframe>--%>
<%--</body>--%>
<%--</html>--%>






<%--<%@ page contentType="text/html;charset=UTF-8" language="java" %>--%>
<%--<!DOCTYPE html>--%>
<%--<html lang="en">--%>
<%--<head>--%>
<%--  <meta charset="UTF-8">--%>
<%--  <title>Title</title>--%>
<%--</head>--%>
<%--<body style="height: 700px">--%>
<%--<iframe src="${pageContext.request.contextPath}/frame?methodName=getTop" width="100%" height="42px" style="position: absolute;top:0;left:0;border: 0"></iframe>--%>
<%--<iframe src="${pageContext.request.contextPath}/frame?methodName=getContentLeft" width="180px" style="position: absolute ;top: 42px;left:0 ;border: 0;height: calc(100% - 42px) ; background-color: #cddef5"></iframe>--%>
<%--<iframe src="${pageContext.request.contextPath}/frame?methodName=index" width="87%" style="position: absolute ;top: 42px;left:200px ;border: 0;width: calc(100% - 180px);height: calc(100% - 42px)" name="iframeContent"></iframe>--%>
<%--</body>--%>
<%--</html>--%>
