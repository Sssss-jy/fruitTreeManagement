package com.xs.dao;

import com.xs.entity.Orchard;
import com.xs.entity.User;
import com.xs.util.JDBCUtil;
import com.xs.vo.OrchardVO;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class OrchardDao {
    public int add(Orchard orchard) {
        String sql = "insert into t_orchard (orchard_name,orchard_num,area,type_id,address) values (?,?,?,?,?)";
        Connection conn = null;
        PreparedStatement stmt = null;
        int result = 0;
        try{
            conn = JDBCUtil.getConnection();

            stmt = conn.prepareStatement(sql);
            stmt.setString(1, orchard.getOrchardName());
            stmt.setString(2, orchard.getOrchardNum());
            stmt.setDouble(3,orchard.getArea());
            stmt.setInt(4,orchard.getTypeId());
            stmt.setString(5,orchard.getAddress());

            result = stmt.executeUpdate();
        }catch(SQLException e){
            e.printStackTrace();
        }finally {
            JDBCUtil.close(conn,stmt);
        }
        return result;
    }

    public int update(Orchard orchard) {
        String sql = "update t_orchard set orchard_name=?,orchard_num=?,area=?,type_id=?,address=? where id = ?";
        Connection conn = null;
        PreparedStatement stmt = null;
        int result = 0;
        try{
            conn = JDBCUtil.getConnection();

            stmt = conn.prepareStatement(sql);
            stmt.setString(1,orchard.getOrchardName());
            stmt.setString(2,orchard.getOrchardNum());
            stmt.setDouble(3,orchard.getArea());
            stmt.setInt(4,orchard.getTypeId());
            stmt.setString(5,orchard.getAddress());
            stmt.setInt(6,orchard.getId());

            result = stmt.executeUpdate();
            return result;
        }catch(SQLException e){
            e.printStackTrace();
        }finally {
            JDBCUtil.close(conn,stmt);
        }
        return result;
    }

    public List<Orchard> list() {
        String sql = "select o.id,o.orchard_name,o.orchard_num,o.area,o.type_id,o.address,t.type_name from t_orchard o left join t_tree_type t on o.type_id = t.id";
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet resultSet = null;
        List<Orchard> list = new ArrayList<>();
        try{
            conn = JDBCUtil.getConnection();

            stmt = conn.prepareStatement(sql);

            resultSet = stmt.executeQuery();
            while(resultSet.next()){
                Integer id = resultSet.getInt("id");
                String orchardName = resultSet.getString("orchard_name");
                String orchardNum = resultSet.getString("orchard_num");
                Double area = resultSet.getDouble("area");
                Integer typeId = resultSet.getInt("type_id");
                String address = resultSet.getString("address");
                String typeName = resultSet.getString("type_name");
                Orchard orchard = new Orchard(id,orchardName,orchardNum,area,typeId,address,typeName);
                list.add(orchard);
            }
        }catch(SQLException e){
            e.printStackTrace();
        }finally {
            JDBCUtil.close(conn,stmt,resultSet);
        }
        return list;
    }

    public Orchard getById(Integer id) {
        String sql = "select o.id,o.orchard_name,o.orchard_num,o.area,o.type_id,o.address,t.type_name from t_orchard o left join t_tree_type t on o.type_id = t.id where o.id = ?";
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet resultSet = null;
        Orchard orchard= null;
        try{
            conn = JDBCUtil.getConnection();
            stmt = conn.prepareStatement(sql);
            stmt.setInt(1,id);
            resultSet = stmt.executeQuery();
            if(resultSet.next()){
                String orchardName = resultSet.getString("orchard_name");
                String orchardNum = resultSet.getString("orchard_num");
                Double area = resultSet.getDouble("area");
                Integer typeId = resultSet.getInt("type_id");
                String address = resultSet.getString("address");
                String typeName = resultSet.getString("type_name");
                orchard = new Orchard(id,orchardName,orchardNum,area,typeId,address,typeName);
            }
        }catch(SQLException e){
            e.printStackTrace();
        }finally {
            JDBCUtil.close(conn,stmt,resultSet);
        }
        return orchard;
    }
    public int del(Integer id){
        String sql = "delete from t_orchard where id = ?";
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

    public List<OrchardVO> groupResult(){
        String sql ="select t.type_name,t.id,IFNULL(temp.count,0)count,IFNULL(temp.sum,0)sum from t_tree_type t left join (select type_id typeId,count(type_id)count,sum(area)sum from t_orchard group by type_id) temp on temp.typeId = t.id where t.is_leaf=1";
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet resultSet = null;
        Orchard orchard= null;
        List<OrchardVO> orchardVOList = new ArrayList<>();
        try{
            conn = JDBCUtil.getConnection();
            stmt = conn.prepareStatement(sql);
            resultSet = stmt.executeQuery();
            while(resultSet.next()){
                String typeName = resultSet.getString("type_name");
                Integer typeId = resultSet.getInt("id");
                Integer count = resultSet.getInt("count");
                Double sum = resultSet.getDouble("sum");

                OrchardVO orchardVO = new OrchardVO(typeId,typeName,count,sum);
                orchardVOList.add(orchardVO);
            }
        }catch(SQLException e){
            e.printStackTrace();
        }finally {
            JDBCUtil.close(conn,stmt,resultSet);
        }
        return orchardVOList;

    }
}
