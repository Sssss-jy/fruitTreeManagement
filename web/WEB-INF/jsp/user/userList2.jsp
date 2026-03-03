<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>用户管理</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f8f9fa;
            padding: 20px;
            margin: 0;
        }

        .page-header {
            margin-bottom: 20px;
            padding-bottom: 15px;
            border-bottom: 2px solid #2e7d32;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .page-title {
            color: #2e7d32;
            font-size: 22px;
            font-weight: bold;
            margin: 0;
        }

        .add-btn {
            background-color: #2e7d32;
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 4px;
            font-size: 14px;
            font-weight: bold;
            cursor: pointer;
            transition: background-color 0.3s;
        }

        .table-container {
            background: white;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            overflow: hidden;
            border: 1px solid #e0e0e0;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            font-size: 14px;
        }

        th {
            background-color: #e8f5e9;
            color: #2e7d32;
            font-weight: bold;
            padding: 15px 10px;
            text-align: left;
            border-bottom: 2px solid #2e7d32;
        }

        td {
            padding: 12px 10px;
            border-bottom: 1px solid #eee;
        }


        .action-buttons {
            display: flex;
            gap: 8px;
        }

        .action-btn {
            padding: 6px 12px;
            border: none;
            border-radius: 4px;
            font-size: 13px;
            font-weight: bold;
            cursor: pointer;
            transition: all 0.3s;
        }

        .edit-btn {
            background-color:  #4caf50;
            color: white;
        }

        .delete-btn {
            background-color: #f57c00;
            color: white;
        }

        .gender-male {
            color: #2196f3;
            font-weight: bold;
        }

        .gender-female {
            color: #e91e63;
            font-weight: bold;
        }

        .gender-unknown {
            color: #9e9e9e;
        }

        .no-data {
            text-align: center;
            padding: 40px;
            color: #999;
            font-size: 16px;
        }
    </style>
    <script>
        window.onload = function (){
            let delBtns = document.getElementsByClassName("delete-btn");
            for(let i = 0 ;i<delBtns.length;i++){
                let delBtn = delBtns[i];
                delBtn.onclick = function (){
                    let b = confirm("是否确认删除该用户？");
                    if(b){
                        let id = this.closest("tr").cells[0].innerText;
                        location.href = "${pageContext.request.contextPath}/user?methodName=delUser&id="+id
                    }
                }
            }

            let editBtns = document.getElementsByClassName("edit-btn");
            for(let i = 0 ;i<editBtns.length;i++){
                let editBtn = editBtns[i];
                editBtn.onclick = function (){
                    let b = confirm("是否修改该用户信息？");
                    if(b){
                        let id = this.closest("tr").cells[0].innerText;
                        location.href = "${pageContext.request.contextPath}/user?methodName=getUserById&id="+id
                    }
                }
            }

            document.getElementById("addBtn").onclick=function (){
                location.href="${pageContext.request.contextPath}/user?methodName=addView"
            }
        }
    </script>
</head>
<body>
<div class="page-header">
    <h1 class="page-title">用户管理</h1>
    <button id="addBtn" class="add-btn">新增用户</button>
</div>

<div class="table-container">
    <table>
        <thead>
        <tr>
            <th width="60">ID</th>
            <th width="120">用户名</th>
            <th width="120">昵称</th>
            <th width="140">联系方式</th>
            <th width="80">性别</th>
            <th width="150">操作</th>
        </tr>
        </thead>
        <tbody>
        <c:forEach items="${userList}" var="user">
            <tr>
                <td>${user.id}</td>
                <td>${user.loginName}</td>
                <td>${user.nickName}</td>
                <td>${user.phone}</td>
                <td>
                    <c:choose>
                        <c:when test="${user.sex == 1}">
                            <span class="gender-male">男</span>
                        </c:when>
                        <c:when test="${user.sex == 2}">
                            <span class="gender-female">女</span>
                        </c:when>
                        <c:otherwise>
                            <span class="gender-unknown">未知</span>
                        </c:otherwise>
                    </c:choose>
                </td>
                <td>
                    <div class="action-buttons">
                        <button class="action-btn edit-btn">修改</button>
                        <button class="action-btn delete-btn">删除</button>
                    </div>
                </td>
            </tr>
        </c:forEach>
        <c:if test="${empty userList}">
            <tr>
                <td colspan="6" class="no-data">暂无用户数据</td>
            </tr>
        </c:if>
        </tbody>
    </table>
</div>

</body>
</html>






<%--<%@ page contentType="text/html;charset=UTF-8" language="java" %>--%>
<%--<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>--%>
<%--<html>--%>
<%--<head>--%>
<%--    <title>Title</title>--%>
<%--    <style>--%>
<%--        th,td{--%>
<%--            border: 1px solid #ccc;--%>
<%--        }--%>
<%--        .button{--%>
<%--            margin-left: 10px;--%>
<%--            font-size: 16px;--%>
<%--            border-radius: 4px;--%>
<%--            color: white;--%>
<%--            border: 0;--%>
<%--        }--%>
<%--        .updateBtn{--%>
<%--            background-color: #3456e7;--%>
<%--        }--%>
<%--        .delBtn{--%>
<%--            background: red;--%>
<%--        }--%>
<%--        .updateBtn:hover {--%>
<%--            background-color: #b7cbf1;--%>
<%--            color: white;--%>
<%--        }--%>
<%--        .delBtn:hover {--%>
<%--             background-color: #f37b7b;--%>
<%--             color: white;--%>
<%--         }--%>
<%--        .button:active{--%>
<%--            box-shadow: 0 2px #666;--%>
<%--            transform: translateY(4px);--%>
<%--        }--%>
<%--    </style>--%>
<%--    <!---  JSTL/EL    文档流 -->--%>
<%--    <script>--%>
<%--        //dom document Object--%>
<%--        window.onload = function (){--%>
<%--            let delBtns = document.getElementsByClassName("delBtn");--%>
<%--            for(let i = 0 ;i<delBtns.length;i++){--%>
<%--                let delBtn = delBtns[i];--%>
<%--                delBtn.onclick = function (){--%>
<%--                    let b = confirm("是否确认删除");--%>
<%--                    if(b){--%>
<%--                        let id = this.parentNode.parentNode.children[0].innerText;--%>
<%--                        location.href = "${pageContext.request.contextPath}/user?methodName=delUser&id="+id--%>
<%--                    }--%>
<%--                }--%>
<%--            }--%>

<%--            let updateBtns = document.getElementsByClassName("updateBtn");--%>
<%--            for(let i = 0 ;i<updateBtns.length;i++){--%>
<%--                let updateBtn = updateBtns[i];--%>
<%--                updateBtn.onclick = function (){--%>
<%--                    let b = confirm("是否进行修改");--%>
<%--                    if(b){--%>
<%--                        let id = this.parentNode.parentNode.children[0].innerText;--%>
<%--                        location.href = "${pageContext.request.contextPath}/user?methodName=getUserById&id="+id--%>
<%--                    }--%>
<%--                }--%>
<%--            }--%>
<%--            document.getElementById("addBtn").onclick=function (){--%>
<%--                location.href="${pageContext.request.contextPath}/user?methodName=addView"--%>
<%--            }--%>
<%--        }--%>

<%--    </script>--%>
<%--</head>--%>
<%--<body>--%>
<%--<input type="button" value="新增" id="addBtn">--%>
<%--    <table style="width: 800px ;border: 1px solid #CCC;font-size: 13px;border-collapse: collapse">--%>
<%--        <tr>--%>
<%--            <th>ID</th><th>用户名</th><th>昵称</th><th>联系方式</th><th>性别</th><th>操作</th>--%>
<%--        </tr>--%>
<%--        <c:forEach items="${userList}" var="user">--%>
<%--            <tr>--%>
<%--                <td>${user.id}</td>--%>
<%--                <td>${user.loginName}</td>--%>
<%--                <td>${user.nickName}</td>--%>
<%--                <td>${user.phone}</td>--%>
<%--                <td>--%>
<%--                        <c:choose>--%>
<%--                            <c:when test="${user.sex == 1}">--%>
<%--                                男--%>
<%--                            </c:when>--%>
<%--                            <c:when test="${user.sex == 2}">--%>
<%--                                女--%>
<%--                            </c:when>--%>
<%--                            <c:otherwise>--%>
<%--                                未知--%>
<%--                            </c:otherwise>--%>
<%--                        </c:choose>--%>
<%--                </td>--%>
<%--                <td>--%>
<%--                    <input type="button" value="修改" class="button updateBtn">--%>
<%--                    <input type="button" value="删除" class="button delBtn">--%>
<%--                </td>--%>
<%--            </tr>--%>
<%--        </c:forEach>--%>
<%--    </table>--%>

<%--</body>--%>
<%--</html>--%>
