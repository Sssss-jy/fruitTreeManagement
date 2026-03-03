package com.xs.dao;

import com.xs.entity.User;
import com.xs.util.JDBCUtil;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class UserDao {
    public int addUser(User user) {
        String sql = "insert into t_user (login_name,password,nick_name,phone,sex) values (?,?,?,?,?)";
        Connection conn = null;
        PreparedStatement stmt = null;
        int result = 0;
        try{
            conn = JDBCUtil.getConnection();

            stmt = conn.prepareStatement(sql);
            stmt.setString(1,user.getLoginName());
            stmt.setString(2,user.getPassword());
            stmt.setString(3,user.getNickName());
            stmt.setString(4,user.getPhone());
            stmt.setInt(5,user.getSex());

            result = stmt.executeUpdate();
        }catch(SQLException e){
            e.printStackTrace();
        }finally {
            JDBCUtil.close(conn,stmt);
        }
        return result;
    }

    public int updateUser(User user) {
        String sql = "update t_user set nick_name=?,phone=?,sex=? where id = ?";
        Connection conn = null;
        PreparedStatement stmt = null;
        int result = 0;
        try{
            conn = JDBCUtil.getConnection();

            stmt = conn.prepareStatement(sql);
            stmt.setString(1,user.getNickName());
            stmt.setString(2,user.getPhone());
            stmt.setInt(3,user.getSex());
            stmt.setInt(4,user.getId());

            result = stmt.executeUpdate();
            return result;
        }catch(SQLException e){
            e.printStackTrace();
        }finally {
            JDBCUtil.close(conn,stmt);
        }
        return result;
    }

    public List<User> userList() {
        String sql = "select id,login_name,password,nick_name,phone,sex from t_user";
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet resultSet = null;
        List<User> userList = new ArrayList<>();
        try{
            conn = JDBCUtil.getConnection();

            stmt = conn.prepareStatement(sql);

            resultSet = stmt.executeQuery();
            while(resultSet.next()){
                Integer id = resultSet.getInt("id");
                String loginName1 = resultSet.getString("login_name");
                String password1 = resultSet.getString("password");
                String nickName = resultSet.getString("nick_name");
                String phone = resultSet.getString("phone");
                Integer sex = resultSet.getInt("sex");
                User user = new User(id,loginName1,password1,nickName,phone,sex);
                userList.add(user);
            }

        }catch(SQLException e){
            e.printStackTrace();
        }finally {
            JDBCUtil.close(conn,stmt,resultSet);
        }
        return userList;
    }

    public User getUserById(Integer id) {
        String sql = "select id,login_name,password,nick_name,phone,sex from t_user where id = ?";
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet resultSet = null;
        User user = null;
        try{
            conn = JDBCUtil.getConnection();

            stmt = conn.prepareStatement(sql);
            stmt.setInt(1,id);
            resultSet = stmt.executeQuery();
            if(resultSet.next()){
                String loginName1 = resultSet.getString("login_name");
                String password1 = resultSet.getString("password");
                String nickName = resultSet.getString("nick_name");
                String phone = resultSet.getString("phone");
                Integer sex = resultSet.getInt("sex");
                user = new User(id,loginName1,password1,nickName,phone,sex);
            }

        }catch(SQLException e){
            e.printStackTrace();
        }finally {
            JDBCUtil.close(conn,stmt,resultSet);
        }
        return user;
    }

    public User getUserByLoginName(String loginName) {
        String sql = "select id,login_name,password,nick_name,phone,sex from t_user where login_name = ?";
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet resultSet = null;
        User user = null;
        try{
            conn = JDBCUtil.getConnection();
            stmt = conn.prepareStatement(sql);
            stmt.setString(1,loginName);
            resultSet = stmt.executeQuery();
            if(resultSet.next()){
                Integer id = resultSet.getInt("id");
                String loginName1 = resultSet.getString("login_name");
                String password1 = resultSet.getString("password");
                String nickName = resultSet.getString("nick_name");
                String phone = resultSet.getString("phone");
                Integer sex = resultSet.getInt("sex");
                user = new User(id,loginName1,password1,nickName,phone,sex);
            }

        }catch(SQLException e){
            e.printStackTrace();
        }finally {
            JDBCUtil.close(conn,stmt,resultSet);
        }
        return user;
    }

    public int delUser(Integer id){
        String sql = "delete from t_user where id = ?";
        Connection conn = null;
        PreparedStatement stmt = null;
        int result = 0;
        try{
            conn = JDBCUtil.getConnection();

            stmt = conn.prepareStatement(sql);
            stmt.setInt(1,id);

            result = stmt.executeUpdate();
            return result;
        }catch(SQLException e){
            e.printStackTrace();
        }finally {
            JDBCUtil.close(conn,stmt);
        }
        return result;
    }
}
