<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>用户注册 - 智慧果园</title>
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
      background-size: cover;
      background-position: center;
      background-repeat: no-repeat;
      background-attachment: fixed;
    }

    body::before {
      content: '';
      position: fixed;
      top: 0;
      left: 0;
      right: 0;
      bottom: 0;
      background-color: rgba(255, 255, 255, 0.85);
      z-index: 0;
    }

    .register-box {
      width: 450px;
      background: white;
      border-radius: 8px;
      box-shadow: 0 4px 20px rgba(0,0,0,0.2);
      z-index: 1;
      position: relative;
      border: 1px solid #e0e0e0;
      margin: 20px;
    }

    .register-header {
      background: #2e7d32;
      color: white;
      padding: 25px;
      text-align: center;
      border-radius: 8px 8px 0 0;
    }

    .register-header h1 {
      margin: 0;
      font-size: 26px;
      font-weight: bold;
    }

    .register-body {
      padding: 30px;
    }

    .form-row {
      margin-bottom: 20px;
      display: flex;
      align-items: center;
    }

    .form-label {
      width: 100px;
      text-align: right;
      font-weight: bold;
      color: #333;
      font-size: 14px;
      padding-right: 15px;
    }

    .form-input {
      flex: 1;
    }

    .form-input input[type="text"],
    .form-input input[type="password"] {
      width: 100%;
      padding: 10px;
      border: 1px solid #ddd;
      border-radius: 4px;
      box-sizing: border-box;
      font-size: 14px;
      transition: border-color 0.3s;
    }

    .form-input input:focus {
      border-color: #2e7d32;
      outline: none;
      box-shadow: 0 0 0 2px rgba(46, 125, 50, 0.1);
    }

    .radio-group {
      display: flex;
      gap: 20px;
      align-items: center;
    }

    .radio-group label {
      display: flex;
      align-items: center;
      font-size: 14px;
      cursor: pointer;
    }

    .radio-group input[type="radio"] {
      margin-right: 5px;
      cursor: pointer;
    }

    .register-btn {
      width: 100%;
      padding: 14px;
      background: #2e7d32;
      color: white;
      border: none;
      border-radius: 4px;
      font-size: 16px;
      font-weight: bold;
      cursor: pointer;
      margin-top: 15px;
      transition: background-color 0.3s;
    }

    .login-link {
      text-align: center;
      margin-top: 20px;
      font-size: 14px;
      color: #666;
    }

    .login-link a {
      color: #2e7d32;
      text-decoration: none;
      font-weight: bold;
      margin-left: 5px;
    }
  </style>

<%-- --%>
</head>
<body>
<div class="register-box">
  <div class="register-header">
    <h1>智慧果园管理系统</h1>
  </div>

  <div class="register-body">
    <form action="/fruitTree/login?methodName=register" method="post" >
      <div class="form-row">
        <div class="form-label">
          用户名：
        </div>
        <div class="form-input">
          <input type="text" name="loginName" placeholder="请输入用户名" >
        </div>
      </div>

      <div class="form-row">
        <div class="form-label">
          密码：
        </div>
        <div class="form-input">
          <input type="password" name="password" placeholder="请输入密码" required autocomplete="new-password">
        </div>
      </div>

      <div class="form-row">
        <div class="form-label">
          昵称：
        </div>
        <div class="form-input">
          <input type="text" name="nickName" placeholder="请输入昵称">
        </div>
      </div>

      <div class="form-row">
        <div class="form-label">
          联系方式：
        </div>
        <div class="form-input">
          <input type="text" name="phone" placeholder="请输入手机号">
        </div>
      </div>

      <div class="form-row">
        <div class="form-label">
          性别：
        </div>
        <div class="form-input">
          <div class="radio-group">
            <label>
              <input type="radio" name="sex" value="1"> 男
            </label>
            <label>
              <input type="radio" name="sex" value="2"> 女
            </label>
          </div>
        </div>
      </div>

      <button type="submit" class="register-btn">注册</button>
    </form>

    <div class="login-link">
      已有账号？<a href="login.jsp">立即登录</a>
    </div>
  </div>
</div>
</body>
</html>





<%--<%@ page contentType="text/html;charset=UTF-8" language="java" %>--%>
<%--<!DOCTYPE html>--%>
<%--<html lang="en">--%>
<%--<head>--%>
<%--  <meta charset="UTF-8">--%>
<%--  <title>Title</title>--%>
<%--  <style>--%>
<%--    *{--%>
<%--      margin: 0;--%>
<%--      padding: 0;--%>
<%--    }--%>
<%--    body{--%>
<%--      background-color: #00ffff22;--%>
<%--    }--%>
<%--    #body{--%>
<%--      width: 460px;--%>
<%--      height: 600px;--%>
<%--      background-color: #ffffff99;--%>
<%--      border:2px solid #0000ff ;--%>
<%--      border-radius: 20px;--%>
<%--      margin: 80px auto 0;--%>
<%--    }--%>
<%--    #body-head{--%>
<%--      width: 360px;--%>
<%--      height: 100px;--%>
<%--      background-color:rgb(104, 226, 253) ;--%>
<%--      border-radius: 20px;--%>
<%--      margin: 50px auto 0;--%>
<%--      text-align: center;--%>
<%--      line-height: 100px;--%>
<%--      font-size: 32px;--%>
<%--      font-weight: bolder;--%>
<%--      color: white;--%>
<%--    }--%>
<%--    #body-content{--%>
<%--      width: 360px;--%>
<%--      height: 360px;--%>
<%--      background-color: rgb(172, 214, 246);--%>
<%--      border: 1px solid rgb(173, 214, 243);--%>
<%--      border-radius: 20px;--%>
<%--      margin: 50px auto 0;--%>
<%--    }--%>
<%--    .form-input{--%>
<%--      margin:23px auto 0  ;--%>
<%--      width: 320px;--%>
<%--      height: 30px;--%>
<%--      line-height: 30px;--%>
<%--    }--%>
<%--    .form-label{--%>
<%--      float: left;--%>
<%--      width: 80px;--%>
<%--      text-align: right;--%>
<%--      font-size: 16px;--%>
<%--      font-weight: bolder;--%>
<%--      color: black;--%>
<%--    }--%>
<%--    .form-value{--%>
<%--      float: left;--%>
<%--      width: 240px;--%>
<%--    }--%>
<%--    .form-value-radio{--%>
<%--      float: left;--%>
<%--      width: 240px;--%>
<%--    }--%>
<%--    .form-value-radio label{--%>
<%--      font-size: 16px;--%>
<%--    }--%>
<%--    .form-value-radio input{--%>
<%--      width: 50px;--%>
<%--      height: 16px;--%>
<%--    }--%>
<%--    .form-value input{--%>
<%--      width: 220px;--%>
<%--      height: 24px;--%>
<%--      margin-left: 5px ;--%>
<%--      padding-left:10px;--%>
<%--    }--%>
<%--    .clear{--%>
<%--      clear: both;--%>
<%--    }--%>
<%--    .form-submit{--%>
<%--      margin:18px auto 0  ;--%>
<%--      width: 320px;--%>
<%--      height: 22px;--%>
<%--      line-height: 80px;--%>
<%--    }--%>
<%--    .form-submit input{--%>
<%--      width: 320px;--%>
<%--      height: 40px;--%>
<%--      background-color: rgb(104, 226, 253);--%>
<%--      border: 0;--%>
<%--      font-size: 20px;--%>
<%--      font-weight:bolder ;--%>
<%--      border-radius: 10px;--%>
<%--      color: white;--%>
<%--    }--%>
<%--    .required{--%>
<%--      color: red;--%>
<%--      font-size: 12px;--%>
<%--    }--%>

<%--  </style>--%>
<%--</head>--%>
<%--<body>--%>
<%--<!----%>
<%--    get和post提交方式的区别：get提交方式会将参数拼接到url地址后，POST提交方式的参数会封装到请求体（requeset Body）--%>
<%--    由于地址栏的长度是有限的，所以get提交方式的参数长度不能超过1000 post提交方式理论上没有限制的--%>
<%---->--%>
<%--<div id="body">--%>
<%--  <div id="body-head">--%>
<%--    用户管理系统--%>
<%--  </div>--%>
<%--  <div id="body-content">--%>
<%--    <form action="/fruitTree/login?methodName=register" method="post">--%>
<%--      <div class="form-input">--%>
<%--        <div class="form-label">--%>
<%--          <label><span class="required">*</span></span>用户名：</label>--%>
<%--        </div>--%>
<%--        <div class="form-value">--%>
<%--          <input type="text" name="loginName" required>--%>
<%--        </div>--%>
<%--        <div class="clear"></div>--%>
<%--      </div>--%>

<%--      <div class="form-input">--%>
<%--        <div class="form-label">--%>
<%--          <label><span class="required">*</span>密码</label>--%>
<%--        </div>--%>
<%--        <div class="form-value">--%>
<%--          <input type="password" name="password" required>--%>
<%--        </div>--%>
<%--        <div class="clear"></div>--%>
<%--      </div>--%>

<%--      <div class="form-input">--%>
<%--        <div class="form-label">--%>
<%--          <label>昵称：</label>--%>
<%--        </div>--%>
<%--        <div class="form-value">--%>
<%--          <input type="text" name="nickName">--%>
<%--        </div>--%>
<%--        <div class="clear"></div>--%>
<%--      </div>--%>

<%--      <div class="form-input">--%>
<%--        <div class="form-label">--%>
<%--          <label>联系方式：</label>--%>
<%--        </div>--%>
<%--        <div class="form-value">--%>
<%--          <input type="text" name="phone">--%>
<%--        </div>--%>
<%--        <div class="clear"></div>--%>
<%--      </div>--%>

<%--      <div class="form-input">--%>
<%--        <div class="form-label">--%>
<%--          <label>性别：</label>--%>
<%--        </div>--%>
<%--        <div class="form-value-radio">--%>
<%--          <label for="nan">--%>
<%--            男：<input id="nan" type="radio" name="sex" value="1">--%>
<%--          </label>--%>
<%--          <label for="nv">--%>
<%--            女：<input id="nv" type="radio" name="sex" value="2">--%>
<%--          </label>--%>
<%--        </div>--%>
<%--        <div class="clear"></div>--%>
<%--      </div>--%>
<%--      <div class="form-submit">--%>
<%--        <input type="submit" value="注册" />--%>
<%--        <div style="font-size: 12px;color: red;text-align: center">${msg}</div>--%>
<%--      </div>--%>
<%--    </form>--%>
<%--  </div>--%>

<%--</div>--%>

<%--</body>--%>
<%--</html>--%>


