package com.xs.servlet;

import com.xs.entity.User;
import com.xs.service.UserService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/user")
public class UserServlet extends BaseServlet {

    private UserService userService = new UserService();

    public void addView(HttpServletRequest req,HttpServletResponse resp) throws ServletException, IOException {
        req.getRequestDispatcher("/WEB-INF/jsp/user/addUser.jsp").forward(req,resp);
    }


    public void addUser(HttpServletRequest req, HttpServletResponse resp) throws IOException, ServletException {

        String loginName = req.getParameter("loginName");
        String password = req.getParameter("password");

        if("".equals(loginName)||loginName == null){
            req.setAttribute("msg","用户名不能为空");
            //jsp页面放到WEB-INF文件夹后从外界就不能对其进行访问了。如果需要进入当前界面，需要通过Servlet进行进行请求转发
            req.getRequestDispatcher("/WEB-INF/jsp/user/addUser.jsp").forward(req,resp);
            return;
        }
        if("".equals(password)||password == null ){
            req.setAttribute("msg","密码不能为空");
            req.getRequestDispatcher("/WEB-INF/jsp/user/addUser.jsp").forward(req,resp);
            return;
        }

        String phone = req.getParameter("phone");

        String nickName = req.getParameter("nickName");

        String sexStr = req.getParameter("sex");
        Integer sex = 0;
        if(!"".equals(sexStr) && sexStr != null){
            sex = Integer.parseInt(sexStr);
        }

        User user = new User(loginName,password,nickName,phone,sex);

        userService.addUser(user);
        resp.sendRedirect(req.getContextPath()+"/user?methodName=userList");

    }

    public void updateUser(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        Integer id = Integer.parseInt(req.getParameter("id"));
        String loginName = req.getParameter("loginName");
        String phone = req.getParameter("phone");
        Integer sex =Integer.parseInt(req.getParameter("sex")) ;
        String nickName = req.getParameter("nickName");

        System.out.println(id+":"+loginName+":"+phone+":"+sex+":"+nickName);

        User user = new User(id,loginName,null,nickName,phone,sex);

        userService.updateUser(user);
        //重定向
        //问题1：若今后在线上的时候，修改了当前的项目根路径（fruitTree） 所有带项目路径的请求地址都会失效
        //      不要在项目的任何位置将当前的项目路径写死
        //    解决方法：1.在java代码中，使用request.getContextPath获取当前项目的根路径
        //            2.在jsp页面中使用${pageContext.request.contextPath}获取项目路径
        resp.sendRedirect(req.getContextPath()+"/user?methodName=userList");

    }

    public void delUser(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        Integer id =Integer.parseInt(req.getParameter("id")) ;
        userService.delUser(id);
        resp.sendRedirect(req.getContextPath()+"/user?methodName=userList");  //重定向

    }

    public void userList(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
//        System.out.println("userList方法被执行了");
        List<User> userList = userService.userList();
        req.setAttribute("userList",userList);    //将userList存入HttpServletRequest，并取名为userList
        req.getRequestDispatcher("/WEB-INF/jsp/user/userList2.jsp").forward(req,resp);   //当前方法为请求状发  ，将当前的请求转发到userList.jsp页面，forward是实际跳转动作
    }

    public void getUserById(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        Integer id = Integer.parseInt(req.getParameter("id"));


        User user = userService.getUserById(id);
        req.setAttribute("user",user);
        req.getRequestDispatcher("/WEB-INF/jsp/user/userUpdate.jsp").forward(req,resp);

    }
}
