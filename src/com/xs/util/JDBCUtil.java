package com.xs.util;

import com.mysql.cj.jdbc.ConnectionGroup;

import java.sql.*;

public class JDBCUtil {
    //静态块的代码，只有当前第一次被加载到ClassLoader中的时候才会执行
    static {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
        }
    }

    public static Connection getConnection() throws SQLException {
        String uri = "jdbc:mysql://localhost:3306/fruit_tree?useUnicode=true&characterEncoding=utf8";
        String user = "root";
        String password = "12345678";
        return DriverManager.getConnection(uri,user,password);
    }

    public static void close(Connection conn , PreparedStatement stmt, ResultSet resultSet){
        try{
            if (resultSet != null){
                resultSet.close();
            }
            if(stmt != null){
                stmt.close();
            }
            if(conn != null){
                conn.close();
            }
        }catch (SQLException e){
            e.printStackTrace();
        }
    }
    public static void close(Connection conn,PreparedStatement stmt){
        close(conn,stmt,null);
    }
}
