<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<html>
<head>
  <title>修改果园信息</title>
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
      width: 450px;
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
      align-items: flex-start;
    }

    .form-label {
      width: 100px;
      text-align: right;
      padding-right: 15px;
      font-weight: bold;
      color: #333;
      padding-top: 8px;
    }

    .form-input {
      flex: 1;
    }

    .form-input input[type="text"],
    .form-input select,
    .form-input textarea {
      width: 100%;
      padding: 8px 12px;
      border: 1px solid #ddd;
      border-radius: 4px;
      box-sizing: border-box;
      font-size: 14px;
    }

    .form-input textarea {
      resize: vertical;
      min-height: 80px;
      font-family: Arial, sans-serif;
    }

    .form-input input:focus,
    .form-input select:focus,
    .form-input textarea:focus {
      border-color: #2e7d32;
      outline: none;
      box-shadow: 0 0 0 2px rgba(46, 125, 50, 0.1);
    }

    .form-input select option {
      padding: 5px;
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
  <div class="form-title">修改果园信息</div>

  <form action="${pageContext.request.contextPath}/orchard?methodName=updateOrchard" method="post">
    <input type="hidden" name="id" value="${orchard.id}">

    <div class="form-row">
      <div class="form-label"><span>果园名称</span></div>
      <div class="form-input">
        <input type="text" name="orchardName" value="${orchard.orchardName}" required>
      </div>
    </div>

    <div class="form-row">
      <div class="form-label"><span>果园编号</span></div>
      <div class="form-input">
        <input type="text" name="orchardNum" value="${orchard.orchardNum}" required>
      </div>
    </div>

    <div class="form-row">
      <div class="form-label"><span>面积</span></div>
      <div class="form-input">
        <input type="text" name="area" value="${orchard.area}" required>
        <div class="hint-text">单位：亩</div>
      </div>
    </div>

    <div class="form-row">
      <div class="form-label"><span>果树类型</span></div>
      <div class="form-input">
        <select name="typeId" required>
          <option value="">---请选择类型---</option>
          <c:forEach items="${treeTypeList}" var="level1">
            <c:choose>
              <c:when test="${level1.isLeaf == 1}">
                <c:choose>
                  <c:when test="${level1.id == orchard.typeId}">
                    <option value="${level1.id}" selected>${level1.typeName}</option>
                  </c:when>
                  <c:otherwise>
                    <option value="${level1.id}">${level1.typeName}</option>
                  </c:otherwise>
                </c:choose>
              </c:when>
              <c:otherwise>
                <optgroup label="${level1.typeName}">
                <c:forEach items="${level1.child}" var="level2">
                  <c:choose>
                    <c:when test="${level2.isLeaf == 1}">
                      <c:choose>
                        <c:when test="${level2.id == orchard.typeId}">
                          <option value="${level2.id}" selected>&nbsp;&nbsp;&nbsp;&nbsp;└─ ${level2.typeName}</option>
                        </c:when>
                        <c:otherwise>
                          <option value="${level2.id}">&nbsp;&nbsp;&nbsp;&nbsp;└─ ${level2.typeName}</option>
                        </c:otherwise>
                      </c:choose>
                    </c:when>
                    <c:otherwise>
                      <optgroup label="&nbsp;&nbsp;&nbsp;&nbsp;${level2.typeName}">
                        <c:forEach items="${level2.child}" var="level3">
                          <c:choose>
                            <c:when test="${level3.id == orchard.typeId}">
                              <option value="${level3.id}" selected>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;└─ ${level3.typeName}</option>
                            </c:when>
                            <c:otherwise>
                              <option value="${level3.id}">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;└─ ${level3.typeName}</option>
                            </c:otherwise>
                          </c:choose>
                        </c:forEach>
                      </optgroup>
                    </c:otherwise>
                  </c:choose>
                </c:forEach>
                </optgroup>
              </c:otherwise>
            </c:choose>
          </c:forEach>
        </select>
      </div>
    </div>

    <div class="form-row">
      <div class="form-label">位置</div>
      <div class="form-input">
        <textarea name="address" placeholder="请输入果园详细位置描述（可选）">${orchard.address}</textarea>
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
<%--  <title>Title</title>--%>
<%--</head>--%>
<%--<body>--%>
<%--<table>--%>
<%--  <form action="${pageContext.request.contextPath}/orchard?methodName=updateOrchard" method="post">--%>
<%--    <tr>--%>
<%--      <td>果园名称</td>--%>
<%--      <td><input type="text" name="orchardName" value="${orchard.orchardName}"></td>--%>
<%--    </tr>--%>
<%--    <tr>--%>
<%--      <td>果园编号</td>--%>
<%--      <td><input type="text" name="orchardNum" value="${orchard.orchardNum}"></td>--%>
<%--    </tr>--%>
<%--    <tr>--%>
<%--      <td>面积</td>--%>
<%--      <td><input type="text" name="area" value="${orchard.area}"></td>--%>
<%--    </tr>--%>
<%--    <tr>--%>
<%--      <td>果树类型</td>--%>
<%--      <td>--%>
<%--        <select name="typeId">--%>
<%--          <option value="">---请选择类型---</option>--%>
<%--          <c:forEach items="${treeTypeList}" var="level1">--%>
<%--            <c:choose>--%>
<%--              <c:when test="${level1.isLeaf == 1}">--%>
<%--                <c:choose>--%>
<%--                  <c:when test="${level1.id == orchard.typeId}">--%>
<%--                    <option value="${level1.id}" selected>${level1.typeName}</option>--%>
<%--                  </c:when>--%>
<%--                  <c:otherwise>--%>
<%--                    <option value="${level1.id}" >${level1.typeName}</option>--%>
<%--                  </c:otherwise>--%>
<%--                </c:choose>--%>
<%--              </c:when>--%>
<%--              <c:otherwise>--%>
<%--                <optgroup label="${level1.typeName}">--%>
<%--                <c:forEach items="${level1.child}" var="level2">--%>
<%--                  <c:choose>--%>
<%--                    <c:when test="${level2.isLeaf == 1}">--%>
<%--                      <c:choose>--%>
<%--                        <c:when test="${level2.id == orchard.typeId}">--%>
<%--                          <option value="${level2.id}" selected>&nbsp;&nbsp;&nbsp;&nbsp;${level2.typeName}</option>--%>
<%--                        </c:when>--%>
<%--                        <c:otherwise>--%>
<%--                          <option value="${level2.id}">&nbsp;&nbsp;&nbsp;&nbsp;${level2.typeName}</option>--%>
<%--                        </c:otherwise>--%>
<%--                      </c:choose>--%>
<%--                    </c:when>--%>
<%--                    <c:otherwise>--%>
<%--                      <optgroup label="&nbsp;&nbsp;&nbsp;&nbsp;${level2.typeName}">--%>
<%--                        <c:forEach items="${level2.child}" var="level3">--%>
<%--                          <c:choose>--%>
<%--                            <c:when test="${level3.id == orchard.typeId}">--%>
<%--                              <option value="${level3.id}" selected>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;${level3.typeName}</option>--%>
<%--                            </c:when>--%>
<%--                            <c:otherwise>--%>
<%--                              <option value="${level3.id}">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;${level3.typeName}</option>--%>
<%--                            </c:otherwise>--%>
<%--                          </c:choose>--%>

<%--                        </c:forEach>--%>
<%--                      </optgroup>--%>
<%--                    </c:otherwise>--%>
<%--                  </c:choose>--%>
<%--                </c:forEach>--%>
<%--                </optgroup>--%>
<%--              </c:otherwise>--%>
<%--            </c:choose>--%>
<%--          </c:forEach>--%>

<%--        </select>--%>
<%--      </td>--%>
<%--    </tr>--%>
<%--    <tr>--%>
<%--      <td>位置</td>--%>
<%--      <td><textarea name="address" cols="80" rows="5" >${orchard.address}</textarea></td>--%>
<%--    </tr>--%>
<%--    <tr>--%>
<%--      <td colspan="2">--%>
<%--        <input type="hidden" name="id" value="${orchard.id}">--%>
<%--        <input type="submit" value="修改">--%>
<%--      </td>--%>
<%--    </tr>--%>
<%--  </form>--%>
<%--</table>--%>
<%--</body>--%>
<%--</html>--%>
