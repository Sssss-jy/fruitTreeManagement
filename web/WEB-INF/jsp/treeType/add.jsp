<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<html>
<head>
    <title>添加果树类型</title>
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

        .submit-btn:hover {
            background: #1b5e20;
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
    <div class="form-title">添加果树类型</div>

    <form action="${pageContext.request.contextPath}/treeType?methodName=add" method="post">
        <div class="form-row">
            <div class="form-label">上级类型：</div>
            <div class="form-input">
                <select name="parentId">
                    <option value="0">---请选择类型---</option>
                    <c:forEach items="${treeTypeList}" var="level1">
                        <option value="${level1.id}">${level1.typeName}</option>
                        <c:if test="${level1.child != null}">
                            <c:forEach items="${level1.child}" var="level2">
                                <option value="${level2.id}">&nbsp;&nbsp;&nbsp;&nbsp;└─ ${level2.typeName}</option>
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
            </div>
        </div>

        <div class="form-row">
            <div class="form-label">类型名称：</div>
            <div class="form-input">
                <input type="text" name="typeName" placeholder="请输入类型名称" required>
            </div>
        </div>
        <div class="form-row" style="margin-top: 25px;">
            <div class="form-input">
                <button type="submit" class="submit-btn">添加类型</button>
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
<%--    <form action="${pageContext.request.contextPath}/treeType?methodName=add" method="post">--%>
<%--      <tr>--%>
<%--        <td>上级类型</td>--%>
<%--        <td>--%>
<%--          <select name="parentId">--%>
<%--            <option value="0">---请选择类型---</option>--%>
<%--            <c:forEach items="${treeTypeList}" var="level1">--%>
<%--              <option value="${level1.id}">${level1.typeName}</option>--%>
<%--              <c:if test="${level1.child != null}">--%>
<%--                <c:forEach items="${level1.child}" var="level2">--%>
<%--                  <option value="${level2.id}">&nbsp;&nbsp;&nbsp;&nbsp;-${level2.typeName}</option>--%>
<%--                  <c:if test="${level2.child != null}">--%>
<%--                    <c:forEach items="${level2.child}" var="level3">--%>
<%--                      <option value="${level3.id}" disabled>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;--${level3.typeName}</option>--%>
<%--                    </c:forEach>--%>
<%--                  </c:if>--%>
<%--                </c:forEach>--%>
<%--              </c:if>--%>
<%--            </c:forEach>--%>
<%--          </select>--%>
<%--&lt;%&ndash;          <select name="parentId">&ndash;%&gt;--%>
<%--&lt;%&ndash;            <option value="">---请选择类型---</option>&ndash;%&gt;--%>
<%--&lt;%&ndash;            <c:forEach items="${treeTypeList}" var="level1">&ndash;%&gt;--%>
<%--&lt;%&ndash;              <c:choose>&ndash;%&gt;--%>
<%--&lt;%&ndash;                <c:when test="${level1.isLeaf == 1}">&ndash;%&gt;--%>
<%--&lt;%&ndash;                  <option value="${level1.id}">${level1.typeName}</option>&ndash;%&gt;--%>
<%--&lt;%&ndash;                </c:when>&ndash;%&gt;--%>
<%--&lt;%&ndash;                <c:otherwise>&ndash;%&gt;--%>
<%--&lt;%&ndash;                  <optgroup label="${level1.typeName}">&ndash;%&gt;--%>
<%--&lt;%&ndash;                    <c:forEach items="${level1.child}" var="level2">&ndash;%&gt;--%>
<%--&lt;%&ndash;                      <c:choose>&ndash;%&gt;--%>
<%--&lt;%&ndash;                        <c:when test="${level2.isLeaf == 1} ">&ndash;%&gt;--%>
<%--&lt;%&ndash;                          <option value="${level2.id}">&nbsp;&nbsp;&nbsp;&nbsp;${level2.typeName}</option>&ndash;%&gt;--%>
<%--&lt;%&ndash;                        </c:when>&ndash;%&gt;--%>
<%--&lt;%&ndash;                        <c:otherwise>&ndash;%&gt;--%>
<%--&lt;%&ndash;                          <optgroup label="&nbsp;&nbsp;&nbsp;&nbsp;${level2.typeName}">&ndash;%&gt;--%>
<%--&lt;%&ndash;                            <c:forEach items="${level2.child}" var="level3">&ndash;%&gt;--%>
<%--&lt;%&ndash;                              <option value="${level3.id}">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;${level3.typeName}</option>&ndash;%&gt;--%>
<%--&lt;%&ndash;                            </c:forEach>&ndash;%&gt;--%>
<%--&lt;%&ndash;                          </optgroup>&ndash;%&gt;--%>
<%--&lt;%&ndash;                        </c:otherwise>&ndash;%&gt;--%>
<%--&lt;%&ndash;                      </c:choose>&ndash;%&gt;--%>
<%--&lt;%&ndash;                    </c:forEach>&ndash;%&gt;--%>
<%--&lt;%&ndash;                  </optgroup>&ndash;%&gt;--%>
<%--&lt;%&ndash;                </c:otherwise>&ndash;%&gt;--%>
<%--&lt;%&ndash;              </c:choose>&ndash;%&gt;--%>
<%--&lt;%&ndash;            </c:forEach>&ndash;%&gt;--%>

<%--&lt;%&ndash;          </select>&ndash;%&gt;--%>
<%--        </td>--%>
<%--      </tr>--%>
<%--      <tr>--%>
<%--        <td>类型名称</td>--%>
<%--        <td><input type="text" name="typeName"></td>--%>
<%--      </tr>--%>
<%--      <tr>--%>
<%--        <td colspan="2">--%>
<%--          <input type="submit" value="新增">--%>
<%--        </td>--%>
<%--      </tr>--%>
<%--    </form>--%>
<%--  </table>--%>
<%--</body>--%>
<%--</html>--%>
