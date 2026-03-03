package com.xs.servlet;

import com.fasterxml.jackson.databind.ObjectMapper;
import com.xs.entity.Orchard;
import com.xs.entity.TreeType;
import com.xs.service.OrchardService;
import com.xs.service.TreeTypeService;
import com.xs.vo.OrchardVO;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;
import java.util.function.IntBinaryOperator;

@WebServlet("/orchard")
public class OrchardServlet extends BaseServlet {

    private OrchardService orchardService = new OrchardService();
    private TreeTypeService treeTypeService = new TreeTypeService();

    public void addView(HttpServletRequest req,HttpServletResponse resp) throws ServletException, IOException {
        List<TreeType> treeTypeList = treeTypeService.treeTypeList();
        req.setAttribute("treeTypeList",treeTypeList);

        req.getRequestDispatcher("/WEB-INF/jsp/orchard/add.jsp").forward(req,resp);
    }


    public void addOrchard(HttpServletRequest req, HttpServletResponse resp) throws IOException, ServletException {

        String orchardName = req.getParameter("orchardName");
        String orchardNum = req.getParameter("orchardNum");
        String areaStr = req.getParameter("area");
        Double area =null;
        if(areaStr != null){
            area = Double.parseDouble(areaStr);
        }
        String typeIdStr = req.getParameter("typeId");
        Integer typeId = null;
        if(typeIdStr != null ){
            typeId = Integer.parseInt(typeIdStr);
        }
        String address = req.getParameter("address");

        Orchard orchard = new Orchard(orchardName,orchardNum,area,typeId,address,null);

        orchardService.addOrchard(orchard);
        resp.sendRedirect(req.getContextPath()+"/orchard?methodName=orchardList");

    }

    public void updateOrchard(HttpServletRequest req, HttpServletResponse resp) throws IOException {

        Integer id =Integer.parseInt(req.getParameter("id"));
        String orchardName = req.getParameter("orchardName");
        String orchardNum = req.getParameter("orchardNum");
        String areaStr = req.getParameter("area");
        Double area =null;
        if(areaStr != null){
            area = Double.parseDouble(areaStr);
        }
        String typeIdStr = req.getParameter("typeId");
        Integer typeId = null;
        if(typeIdStr != null){
            typeId = Integer.parseInt(typeIdStr);
        }
        String address = req.getParameter("address");

        Orchard orchard = new Orchard(id,orchardName,orchardNum,area,typeId,address,null);

        orchardService.updateOrchard(orchard);
        resp.sendRedirect(req.getContextPath()+"/orchard?methodName=orchardList");

    }

    public void delOrchard(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        Integer id =Integer.parseInt(req.getParameter("id")) ;
        orchardService.delOrchard(id);
        resp.sendRedirect(req.getContextPath()+"/orchard?methodName=orchardList");  //重定向

    }

    public void orchardList(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        List<Orchard> orchardList = orchardService.orchardList();
        req.setAttribute("orchardList",orchardList);
        req.getRequestDispatcher("/WEB-INF/jsp/orchard/list.jsp").forward(req,resp);
    }

    public void updateView(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        Integer id = Integer.parseInt(req.getParameter("id"));


        Orchard orchard = orchardService.getOrchardById(id);
        req.setAttribute("orchard",orchard);

        List<TreeType> treeTypeList = treeTypeService.treeTypeList();
        req.setAttribute("treeTypeList",treeTypeList);
        req.getRequestDispatcher("/WEB-INF/jsp/orchard/update.jsp").forward(req,resp);

    }

    public void groupResult(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        resp.setContentType("text/html;charset=utf-8");
        PrintWriter out = resp.getWriter();

        List<OrchardVO> orchardVOList = orchardService.groupResult();

        ObjectMapper objectMapper = new ObjectMapper();
        String json = objectMapper.writeValueAsString(orchardVOList);
        System.out.println(json);
        out.println(json);
    }
}
