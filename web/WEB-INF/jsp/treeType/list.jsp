<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<html>
<head>
    <title>果树类型管理</title>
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

        .add-btn:hover {
            background-color: #1b5e20;
        }

        .type-container {
            background: white;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            padding: 20px;
            border: 1px solid #e0e0e0;
        }

        .type-list {
            list-style: none;
            padding: 0;
            margin: 0;
        }

        .type-item {
            margin-bottom: 5px;
            padding: 15px;
            background-color: white;
            border-radius: 4px;
            border-left: 4px solid #2e7d32;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }


        .level-1 {
            margin-left: 0;
            border-left-color: #2e7d32;
            font-size: 16px;
            font-weight: bold;
        }

        .level-2 {
            margin-left: 30px;
            border-left-color: #4caf50;
            font-size: 15px;
        }

        .level-3 {
            margin-left: 60px;
            border-left-color: #81c784;
            font-size: 14px;
        }

        .type-name {
            color: #333;
            font-weight: bold;
        }

        .action-links {
            display: flex;
            gap: 15px;
        }

        .action-link {
            color: #666;
            text-decoration: none;
            font-size: 13px;
            padding: 4px 8px;
            border-radius: 3px;
            transition: all 0.3s;
        }

        .edit-link {
            color: #2196f3;
        }

        .delete-link {
            color: #f44336;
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
                location.href = "${pageContext.request.contextPath}/treeType?methodName=addView"
            }
        }

        function update(id){
            location.href = "${pageContext.request.contextPath}/treeType?methodName=updateView&id="+id;
        }

        function del(id){
            let b = confirm("确认删除这条数据么?");
            if(b){
                location.href = "${pageContext.request.contextPath}/treeType?methodName=del&id="+id;
            }
        }
    </script>
</head>
<body>
<div class="page-header">
    <h1 class="page-title">果树类型管理</h1>
    <button id="addBtn" class="add-btn">新增类型</button>
</div>

<div class="type-container">
    <div class="type-list">
        <c:forEach items="${treeTypeList}" var="type">
            <!-- 一级分类 -->
            <div class="type-item level-1">
                <div class="type-name">${type.typeName}</div>
                <div class="action-links">
                    <a href="javascript:void(0)" onclick="update(${type.id})" class="action-link edit-link">修改</a>
                    <a href="javascript:void(0)" onclick="del(${type.id})" class="action-link delete-link">删除</a>
                </div>
            </div>

            <!-- 二级分类 -->
            <c:if test="${type.child != null}">
                <c:forEach items="${type.child}" var="level2Type">
                    <div class="type-item level-2">
                        <div class="type-name">${level2Type.typeName}</div>
                        <div class="action-links">
                            <a href="javascript:void(0)" onclick="update(${level2Type.id})" class="action-link edit-link">修改</a>
                            <a href="javascript:void(0)" onclick="del(${level2Type.id})" class="action-link delete-link">删除</a>
                        </div>
                    </div>

                    <!-- 三级分类 -->
                    <c:if test="${level2Type.child != null}">
                        <c:forEach items="${level2Type.child}" var="level3Type">
                            <div class="type-item level-3">
                                <div class="type-name">${level3Type.typeName}</div>
                                <div class="action-links">
                                    <a href="javascript:void(0)" onclick="update(${level3Type.id})" class="action-link edit-link">修改</a>
                                    <a href="javascript:void(0)" onclick="del(${level3Type.id})" class="action-link delete-link">删除</a>
                                </div>
                            </div>
                        </c:forEach>
                    </c:if>
                </c:forEach>
            </c:if>
        </c:forEach>

        <c:if test="${empty treeTypeList}">
            <div class="no-data">暂无果树类型数据</div>
        </c:if>
    </div>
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
<%--                location.href = "${pageContext.request.contextPath}/treeType?methodName=addView"--%>
<%--            }--%>
<%--        }--%>
<%--        function update(id){--%>
<%--            location.href = "${pageContext.request.contextPath}/treeType?methodName=updateView&id="+id;--%>
<%--        }--%>
<%--        function del(id){--%>
<%--            let b = confirm("确认删除这条数据么?");--%>
<%--            if(b){--%>
<%--                location.href = "${pageContext.request.contextPath}/treeType?methodName=del&id="+id;--%>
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
<%--        .li-left{--%>
<%--            float: left;--%>
<%--        }--%>

<%--        .li-right{--%>
<%--            float: right;--%>
<%--            font-size: 12px;--%>
<%--        }--%>
<%--        li{--%>
<%--            width: 500px;--%>
<%--            margin-top: 5px;--%>
<%--            /*list-style-type: none;*/--%>
<%--        }--%>
<%--        #hr1{--%>
<%--            border: none;          /* 清除默认边框 */--%>
<%--            height: 5px;           /* 分割线高度 */--%>
<%--            background-color: #e70a0a;/* 分割线颜色 */--%>
<%--            margin: 10px 0;        /* 上下间距，避免和内容紧贴 */--%>
<%--        }--%>
<%--        #hr2{--%>
<%--            border: none;          /* 清除默认边框 */--%>
<%--            height: 1px;           /* 分割线高度 */--%>
<%--            background-color: #ea7f7f;/* 分割线颜色 */--%>
<%--            margin: 8px 0;        /* 上下间距，避免和内容紧贴 */--%>
<%--        }--%>
<%--    </style>--%>
<%--</head>--%>
<%--<body>--%>
<%--    <input type="button" id="addBtn" value="新增">--%>
<%--    <ul>--%>
<%--        <c:forEach items="${treeTypeList}" var="type"><hr id="hr1">--%>
<%--            <li><div class="li-left" >${type.typeName}</div>--%>
<%--                <div class="li-right">--%>
<%--                    <a href="javascript:void(0)" onclick="update(${type.id})">修改</a>&nbsp;&nbsp;&nbsp;&nbsp;--%>
<%--                    <a href="javascript:void(0)" onclick="del(${type.id})">删除</a>--%>
<%--                </div>--%>
<%--            </li>--%>
<%--            <c:if test="${type.child != null}">--%>
<%--                <ul>--%>
<%--                    <c:forEach items="${type.child}" var="level2Type"><hr id="hr2">--%>
<%--                        <li><div class="li-left" >${level2Type.typeName}</div>--%>
<%--                            <div class="li-right">--%>
<%--                                <a href="javascript:void(0)" onclick="update(${level2Type.id})">修改</a>&nbsp;&nbsp;&nbsp;&nbsp;--%>
<%--                                <a href="javascript:void(0)" onclick="del(${level2Type.id})">删除</a>--%>
<%--                            </div>--%>
<%--                        </li>--%>
<%--                        <c:if test="${level2Type.child != null}">--%>
<%--                            <ul>--%>
<%--                            <c:forEach items="${level2Type.child}" var="level3Type">--%>
<%--                                <li><div class="li-left" >${level3Type.typeName}</div>--%>
<%--                                    <div class="li-right">--%>
<%--                                        <a href="javascript:void(0)" onclick="update(${level3Type.id})">修改</a>&nbsp;&nbsp;&nbsp;&nbsp;--%>
<%--                                        <a href="javascript:void(0)" onclick="del(${level3Type.id})">删除</a>--%>
<%--                                    </div>--%>
<%--                                </li>--%>
<%--                            </c:forEach>--%>
<%--                            </ul>--%>
<%--                        </c:if>--%>
<%--                    </c:forEach>--%>
<%--                </ul>--%>

<%--            </c:if>--%>
<%--        </c:forEach>--%>
<%--    </ul>--%>
<%--</body>--%>
<%--</html>--%>
