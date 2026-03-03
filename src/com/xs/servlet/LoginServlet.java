package com.xs.servlet;

import com.xs.dao.UserDao;
import com.xs.entity.User;
import com.xs.exception.FruitTreeException;
import com.xs.service.UserService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.io.UnsupportedEncodingException;
import java.sql.SQLException;

@WebServlet("/login")
public class LoginServlet extends BaseServlet{

    private UserService userService = new UserService();

    //Servelt是MVC设计模式中的C，也就是控制层，控制层只负责从页面接收参数以及向页面传递参数及展示页面
    // MVC   ：  M  Model 模型（数据的载体）    V  View  视图（数据的展示页面）    C  Controller  控制层  （控制什么样的数据向什么页面展示）  Servlet是一个控制层
    //需要进行业务逻辑的代码书写时，不要写在控制层，要写在业务层（Service）
    //Servlet 控制层   Service 业务层   Dao 数据控制层
    public void login(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String loginName = req.getParameter("loginName");
        String password = req.getParameter("password");
        if("".equals(loginName)||loginName == null){
            req.setAttribute("msg","用户名不能为空");
            req.getRequestDispatcher("login.jsp").forward(req,resp);
            return;
        }
        if("".equals(password)||password == null ){
            req.setAttribute("msg","密码不能为空");
            req.getRequestDispatcher("login.jsp").forward(req,resp);
            return;
        }
        try {
            User user = userService.login(loginName, password);
            System.out.println("用户"+loginName+"登陆成功");
//            req.setAttribute("currentUser",user);
            req.getSession().setAttribute("currentUser",user);
//            req.getRequestDispatcher("main.jsp").forward(req,resp);
            resp.sendRedirect(req.getContextPath()+"/frame?methodName=getMain");
        }catch (FruitTreeException e){
//            e.printStackTrace();
            System.out.println(e.getMessage());
            req.setAttribute("msg","用户名或密码错误");
            req.getRequestDispatcher("login.jsp").forward(req,resp);
        }
    }

    public void register(HttpServletRequest req,HttpServletResponse resp) throws IOException, ServletException {
        //存储用户至数据库，当前连接数据库用到的技术是JDBC java Databass Connectvity
        req.setCharacterEncoding("utf-8");

        String loginName = req.getParameter("loginName");
        String password = req.getParameter("password");
        //数据校验  一般情况，数据校验在前端和后端都实现
        if("".equals(loginName)||loginName == null ){
            req.setAttribute("msg","用户名不能为空");
            req.getRequestDispatcher("register.jsp").forward(req,resp);
            return;
        }

        if("".equals(password)||password == null ){
            req.setAttribute("msg","密码不能为空");
            req.getRequestDispatcher("register.jsp").forward(req,resp);
            return;
        }
        String nickName = req.getParameter("nickName");
        String phone = req.getParameter("phone");
        Integer sex = 0;
        String sexStr = req.getParameter("sex");
        if(sexStr != null && !"".equals(sexStr)){
            sex = Integer.parseInt(sexStr);
        }

        User user = new User(loginName,password,nickName,phone,sex);

        System.out.println("loginName:"+loginName+"password:"+password+"nickName:"+nickName+"phone:"+phone+"sex:"+sex);

        userService.register(user);

        resp.setContentType("text/html;charset=utf-8");
        PrintWriter out = resp.getWriter();
        out.println("<script>alert(\"用户注册成功，请登录。\");location.href=\""+req.getContextPath()+"/login.jsp\"</script>");


    }

    public void logout(HttpServletRequest req,HttpServletResponse resp) throws IOException {
        req.getSession().removeAttribute("currentUser");
        resp.setContentType("text/html;charset=utf-8");
        PrintWriter out = resp.getWriter();

        out.println("<script>alert(\"退出成功。\");location.href=\"login.jsp\"</script>");
    }

}
