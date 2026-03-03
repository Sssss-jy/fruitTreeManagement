package com.xs.filter;

import javax.servlet.*;
import javax.servlet.annotation.WebFilter;
import java.io.IOException;

@WebFilter(urlPatterns = "/*")
public class MyCharacterEncodingFilter implements Filter {
    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
        Filter.super.init(filterConfig);
    }

    @Override
    public void doFilter(ServletRequest servletRequest, ServletResponse servletResponse, FilterChain filterChain) throws IOException, ServletException {
        //HttpServletRequest   ServeletRequest
//        System.out.println("字符编码集过滤器的Filter方法被执行了。");
//        HttpServletRequest req = (HttpServletRequest) servletRequest;
////        req.setCharacterEncoding("utf-8");
        servletRequest.setCharacterEncoding("utf-8");
        //doFilter方法表示当前过滤器继续向后执行，若下一个还是过滤器则执行过滤器中的doFilter方法，若没有过滤器，则去访问目标Servlet
        filterChain.doFilter(servletRequest,servletResponse);
    }

    @Override
    public void destroy() {
        Filter.super.destroy();
    }
}
