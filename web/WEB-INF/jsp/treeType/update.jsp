<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<html>
<head>
  <title>修改果树类型</title>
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

    .form-input input[type="text"],
    .form-input select {
      width: 100%;
      padding: 8px 12px;
      border: 1px solid #ddd;
      border-radius: 4px;
      box-sizing: border-box;
      font-size: 14px;
    }

    .form-input input:focus,
    .form-input select:focus {
      border-color: #2e7d32;
      outline: none;
      box-shadow: 0 0 0 2px rgba(46, 125, 50, 0.1);
    }

    .form-input select option {
      padding: 5px;
    }

    .form-input select option[disabled] {
      color: #999;
      background-color: #f5f5f5;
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

    .hint-text {
      font-size: 12px;
      color: #666;
      margin-top: 5px;
    }

    .readonly-note {
      font-size: 12px;
      color: #666;
      font-style: italic;
    }
  </style>
</head>
<body>
<div class="form-container">
  <div class="form-title">修改果树类型</div>

  <form action="${pageContext.request.contextPath}/treeType?methodName=update" method="post">
    <input type="hidden" name="id" value="${treeType.id}">

    <div class="form-row">
      <div class="form-label">上级类型：</div>
      <div class="form-input">
        <select name="parentId">
          <option value="0">---请选择类型---</option>
          <c:forEach items="${treeTypeList}" var="level1">
            <c:choose>
              <c:when test="${level1.id == treeType.parentId}">
                <option value="${level1.id}" selected>${level1.typeName}</option>
              </c:when>
              <c:otherwise>
                <option value="${level1.id}">${level1.typeName}</option>
              </c:otherwise>
            </c:choose>
            <c:if test="${level1.child != null}">
              <c:forEach items="${level1.child}" var="level2">
                <c:choose>
                  <c:when test="${level2.id == treeType.parentId}">
                    <option value="${level2.id}" selected>&nbsp;&nbsp;&nbsp;&nbsp;└─ ${level2.typeName}</option>
                  </c:when>
                  <c:otherwise>
                    <option value="${level2.id}">&nbsp;&nbsp;&nbsp;&nbsp;└─ ${level2.typeName}</option>
                  </c:otherwise>
                </c:choose>
                <c:if test="${level2.child != null}">
                  <c:forEach items="${level2.child}" var="level3">
                    <option value="${level3.id}" disabled>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;└─ ${level3.typeName}</option>
                  </c:forEach>
                </c:if>
              </c:forEach>
            </c:if>
          </c:forEach>
        </select>
        <div class="hint-text">选择父级类型，选"---请选择类型---"为一级分类</div>
        <c:if test="${treeType.child != null && !empty treeType.child}">
          <div class="readonly-note">注意：此类型下有子分类，修改上级类型需谨慎</div>
        </c:if>
      </div>
    </div>

    <div class="form-row">
      <div class="form-label">类型名称：</div>
      <div class="form-input">
        <input type="text" name="typeName" value="${treeType.typeName}" required>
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
<%--<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>--%>
<%--<html>--%>
<%--<head>--%>
<%--    <title>Title</title>--%>
<%--</head>--%>
<%--<body>--%>
<%--  <table>--%>
<%--    <form action="${pageContext.request.contextPath}/treeType?methodName=update" method="post">--%>
<%--      <tr>--%>
<%--        <td>上级类型</td>--%>
<%--        <td>--%>
<%--          <select name="parentId">--%>
<%--            <option value="0">---请选择类型---</option>--%>
<%--            <c:forEach items="${treeTypeList}" var="level1">--%>
<%--              <c:choose >--%>
<%--                <c:when test="${level1.id == treeType.parentId}">--%>
<%--                  <option value="${level1.id}" selected>${level1.typeName}</option>--%>
<%--                </c:when>--%>
<%--                <c:otherwise>--%>
<%--                  <option value="${level1.id}" >${level1.typeName}</option>--%>
<%--                </c:otherwise>--%>
<%--              </c:choose>--%>
<%--              <c:if test="${level1.child != null}">--%>
<%--                <c:forEach items="${level1.child}" var="level2">--%>
<%--                  <c:choose >--%>
<%--                    <c:when test="${level2.id == treeType.parentId}">--%>
<%--                      <option value="${level2.id}" selected>&nbsp;&nbsp;&nbsp;&nbsp;${level2.typeName}</option>--%>
<%--                    </c:when>--%>
<%--                    <c:otherwise>--%>
<%--                      <option value="${level2.id}" >&nbsp;&nbsp;&nbsp;&nbsp;${level2.typeName}</option>--%>
<%--                    </c:otherwise>--%>
<%--                  </c:choose>--%>
<%--                  <c:if test="${level2.child != null}">--%>
<%--                    <c:forEach items="${level2.child}" var="level3">--%>
<%--                      <option value="${level3.id}" disabled>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;--${level3.typeName}</option>--%>
<%--                    </c:forEach>--%>
<%--                  </c:if>--%>
<%--                </c:forEach>--%>
<%--              </c:if>--%>
<%--            </c:forEach>--%>
<%--          </select>--%>
<%--        </td>--%>
<%--      </tr>--%>
<%--      <tr>--%>
<%--        <td>类型名称</td>--%>
<%--        <td><input type="text" name="typeName" value="${treeType.typeName}"></td>--%>
<%--      </tr>--%>
<%--      <tr>--%>
<%--        <td colspan="2">--%>
<%--          <input type="hidden" name="id" value="${treeType.id}">--%>
<%--          <input type="submit" value="修改">--%>
<%--        </td>--%>
<%--      </tr>--%>
<%--    </form>--%>
<%--  </table>--%>
<%--</body>--%>
<%--</html>--%>
