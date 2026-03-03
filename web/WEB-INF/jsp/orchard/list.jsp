<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<html>
<head>
    <title>果园管理</title>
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
            text-align: center;
            border-bottom: 2px solid #2e7d32;
        }

        td {
            padding: 12px 10px;
            border-bottom: 1px solid #eee;
            text-align: center;
        }


        .action-buttons {
            display: flex;
            gap: 8px;
            justify-content: center;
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
            background-color: #43a047;
            color: white;
        }


        .delete-btn {
            background-color: #ff7043;
            color: white;
        }


        .area-value {
            color: #2e7d32;
            font-weight: bold;
        }

        .no-data {
            text-align: center;
            padding: 40px;
            color: #999;
            font-size: 16px;
        }
    </style>
    <script>
        window.onload = function(){
            document.getElementById("addBtn").onclick = function (){
                location.href = "${pageContext.request.contextPath}/orchard?methodName=addView"
            }
        }

        function update(id){
            let b = confirm("是否修改该果园信息？");
            if(b){
                location.href = "${pageContext.request.contextPath}/orchard?methodName=updateView&id="+id;
            }
        }

        function del(id){
            let b = confirm("确认删除这条数据么?");
            if(b){
                location.href = "${pageContext.request.contextPath}/orchard?methodName=delOrchard&id="+id;
            }
        }
    </script>
</head>
<body>
<div class="page-header">
    <h1 class="page-title">果园管理</h1>
    <button id="addBtn" class="add-btn">新增果园</button>
</div>

<div class="table-container">
    <table>
        <thead>
        <tr>
            <th width="60">ID</th>
            <th width="120">果园名称</th>
            <th width="100">果园编号</th>
            <th width="100">面积（亩）</th>
            <th width="120">果树类型</th>
            <th width="150">位置</th>
            <th width="150">操作</th>
        </tr>
        </thead>
        <tbody>
        <c:forEach items="${orchardList}" var="orchard">
            <tr>
                <td>${orchard.id}</td>
                <td>${orchard.orchardName}</td>
                <td>${orchard.orchardNum}</td>
                <td><span class="area-value">${orchard.area}</span></td>
                <td>${orchard.typeName}</td>
                <td>${orchard.address}</td>
                <td>
                    <div class="action-buttons">
                        <button class="action-btn edit-btn" onclick="update(${orchard.id})">修改</button>
                        <button class="action-btn delete-btn" onclick="del(${orchard.id})">删除</button>
                    </div>
                </td>
            </tr>
        </c:forEach>
        <c:if test="${empty orchardList}">
            <tr>
                <td colspan="7" class="no-data">暂无果园数据</td>
            </tr>
        </c:if>
        </tbody>
    </table>
</div>
</body>
</html>










<%--<%@ page contentType="text/html;charset=UTF-8" language="java" %>--%>
<%--<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>--%>
<%--<html>--%>
<%--<head>--%>
<%--    <title>Title</title>--%>
<%--    <script>--%>
<%--        window.onload = function(){--%>
<%--            document.getElementById("addBtn").onclick = function (){--%>
<%--                location.href = "${pageContext.request.contextPath}/orchard?methodName=addView"--%>
<%--            }--%>
<%--        }--%>
<%--        function update(id){--%>
<%--            location.href = "${pageContext.request.contextPath}/orchard?methodName=updateView&id="+id;--%>
<%--        }--%>
<%--        function del(id){--%>
<%--            let b = confirm("确认删除这条数据么?");--%>
<%--            if(b){--%>
<%--                location.href = "${pageContext.request.contextPath}/orchard?methodName=delOrchard&id="+id;--%>
<%--            }--%>
<%--        }--%>
<%--    </script>--%>
<%--    <style>--%>
<%--        #addBtn{--%>
<%--            margin-left: 10px;--%>
<%--            font-size: 16px;--%>
<%--            border-radius: 4px;--%>
<%--            color: white;--%>
<%--            border: 0;--%>
<%--            background-color: #3456e7;--%>
<%--        }--%>
<%--        #addBtn:hover {--%>
<%--            background-color: #b7cbf1;--%>
<%--            color: white;--%>
<%--        }--%>
<%--        #addBtn:active{--%>
<%--            box-shadow: 0 2px #666;--%>
<%--            transform: translateY(4px);--%>
<%--        }--%>
<%--        li{--%>
<%--            width: 500px;--%>
<%--            margin-top: 5px;--%>
<%--            /*list-style-type: none;*/--%>
<%--        }--%>
<%--        td{--%>
<%--            text-align:center;--%>
<%--        }--%>


<%--    </style>--%>
<%--</head>--%>
<%--<body>--%>
<%--    <input type="button" id ="addBtn" value="新增">--%>
<%--    <table style="width: 800px ;border: 1px solid #CCC;font-size: 13px;border-collapse: collapse">--%>
<%--        <tr>--%>
<%--            <th>ID</th><th>果园名称</th><th>果园编号</th><th>面积（亩）</th><th>果树类型</th><th>位置</th><th>操作</th>--%>
<%--        </tr>--%>
<%--        <c:forEach items="${orchardList}" var="orchard">--%>
<%--            <tr>--%>
<%--                <td>${orchard.id}</td>--%>
<%--                <td>${orchard.orchardName}</td>--%>
<%--                <td>${orchard.orchardNum}</td>--%>
<%--                <td>${orchard.area}</td>--%>
<%--                <td>${orchard.typeName}</td>--%>
<%--                <td>${orchard.address}</td>--%>

<%--                <td>--%>
<%--                    <input type="button" value="修改" class="button updateBtn" onclick="update(${orchard.id})">--%>
<%--                    <input type="button" value="删除" class="button delBtn" onclick="del(${orchard.id})">--%>
<%--                </td>--%>
<%--            </tr>--%>
<%--        </c:forEach>--%>
<%--    </table>--%>
<%--</body>--%>
<%--</html>--%>
