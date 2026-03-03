package com.xs.servlet;

import com.xs.entity.TreeType;
import com.xs.exception.FruitTreeException;
import com.xs.service.TreeTypeService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;

@WebServlet("/treeType")
public class TreeTypeServlet extends BaseServlet{

    private TreeTypeService treeTypeService = new TreeTypeService();

    public void treeTypeList(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        List<TreeType> treeTypeList = treeTypeService.treeTypeList();
        request.setAttribute("treeTypeList",treeTypeList);
        request.getRequestDispatcher("/WEB-INF/jsp/treeType/list.jsp").forward(request,response);
    }

    public void addView(HttpServletRequest request,HttpServletResponse response) throws ServletException, IOException {
        List<TreeType> treeTypeList = treeTypeService.treeTypeList();
        request.setAttribute("treeTypeList",treeTypeList);
        request.getRequestDispatcher("/WEB-INF/jsp/treeType/add.jsp").forward(request,response);
    }

    public void add(HttpServletRequest request,HttpServletResponse response) throws IOException {
        Integer parentId = Integer.parseInt(request.getParameter("parentId"));
        String typeName = request.getParameter("typeName");

        TreeType treeType = new TreeType();
        treeType.setParentId(parentId);
        treeType.setTypeName(typeName);

        treeTypeService.add(treeType);

        response.sendRedirect(request.getContextPath()+"/treeType?methodName=treeTypeList");
    }

    public void updateView(HttpServletRequest request,HttpServletResponse response) throws IOException, ServletException {
        Integer id = Integer.parseInt(request.getParameter("id"));
        TreeType treeType = treeTypeService.getById(id);
        request.setAttribute("treeType",treeType);

        List<TreeType> treeTypeList = treeTypeService.treeTypeList();
        request.setAttribute("treeTypeList",treeTypeList);

        request.getRequestDispatcher("/WEB-INF/jsp/treeType/update.jsp").forward(request,response);
    }

    public void update(HttpServletRequest request,HttpServletResponse response) throws IOException {
        Integer parentId = Integer.parseInt(request.getParameter("parentId"));
        String typeName = request.getParameter("typeName");
        Integer id = Integer.parseInt(request.getParameter("id"));

        TreeType treeType = new TreeType();
        treeType.setParentId(parentId);
        treeType.setTypeName(typeName);
        treeType.setId(id);
        try {
            treeTypeService.update(treeType);

            response.sendRedirect(request.getContextPath() + "/treeType?methodName=treeTypeList");
        }catch (FruitTreeException e){
            e.printStackTrace();
            response.setContentType("text/html;charset=utf-8");
            PrintWriter out = response.getWriter();
            out.print("<script>alert(\""+e.getMessage()+"\");location.href=\""+request.getContextPath()+"/treeType?methodName=updateView&id="+id+"\"</script>");
        }
    }

    public void del(HttpServletRequest request,HttpServletResponse response) throws IOException {

        Integer id = Integer.parseInt(request.getParameter("id"));
        try {
            treeTypeService.delTreeType(id);
            response.sendRedirect(request.getContextPath() + "/treeType?methodName=treeTypeList");
        }catch (FruitTreeException e){
            e.printStackTrace();
            response.setContentType("text/html;charset=utf-8");
            PrintWriter out = response.getWriter();
            out.print("<script>alert(\""+e.getMessage()+"\");location.href=\""+request.getContextPath()+"/treeType?methodName=treeTypeList\";</script>");
        }

    }
}
