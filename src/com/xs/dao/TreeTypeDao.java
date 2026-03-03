package com.xs.dao;

import com.sun.source.tree.Tree;
import com.xs.entity.TreeType;
import com.xs.util.JDBCUtil;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class TreeTypeDao {
    public int addTreeType(TreeType treeType){
        String sql = "insert into t_tree_type (type_name,parent_id,is_leaf,level) values(?,?,?,?)";

        Connection conn = null;
        PreparedStatement stmt = null;
        int result = 0;
        try {
            conn = JDBCUtil.getConnection();
            stmt = conn.prepareStatement(sql);
            stmt.setString(1,treeType.getTypeName());
            stmt.setInt(2,treeType.getParentId());
            stmt.setInt(3,treeType.getIsLeaf());
            stmt.setInt(4,treeType.getLevel());

            result = stmt.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }finally {
            JDBCUtil.close(conn,stmt);
        }
        return result;
    }

    public int delTreeType(Integer id){
        String sql = "delete from t_tree_type where id = ?";

        Connection conn = null;
        PreparedStatement stmt = null;
        int result = 0;

        try {
            conn = JDBCUtil.getConnection();
            stmt = conn.prepareStatement(sql);

            stmt.setInt(1,id);

            stmt.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }finally {
            JDBCUtil.close(conn,stmt);
        }
        return result;
    }

    public int updateTreeType(TreeType treeType){
        String sql = "update t_tree_type set type_name = ?,parent_id=?,is_leaf=?,level=? where id = ?";

        Connection conn = null;
        PreparedStatement stmt = null;
        int result = 0;
        try {
            conn = JDBCUtil.getConnection();
            stmt = conn.prepareStatement(sql);
            stmt.setString(1,treeType.getTypeName());
            stmt.setInt(2,treeType.getParentId());
            stmt.setInt(3,treeType.getIsLeaf());
            stmt.setInt(4,treeType.getLevel());
            stmt.setInt(5,treeType.getId());


            result = stmt.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }finally {
            JDBCUtil.close(conn,stmt);
        }
        return result;
    }

    public List<TreeType> treeTypeList(){
        String sql = "select id,type_name,parent_id,is_leaf,level from t_tree_type";

        Connection conn =null;
        PreparedStatement stmt = null;
        ResultSet rs = null;
        List<TreeType> treeTypeList = new ArrayList<>();

        try {
            conn = JDBCUtil.getConnection();
            stmt = conn.prepareStatement(sql);
            rs = stmt.executeQuery();

            while(rs.next()){

                Integer id = rs.getInt("id");
                String typeName = rs.getString("type_name");
                Integer parentId = rs.getInt("parent_id");
                Integer isleaf = rs.getInt("is_leaf");
                Integer level = rs.getInt("level");

                TreeType treeType = new TreeType(id,typeName,parentId,isleaf,level);
                treeTypeList.add(treeType);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }finally {
            JDBCUtil.close(conn,stmt,rs);
        }
        return treeTypeList;
    }

    public TreeType getTreeTypeById(Integer id){
        String sql = "select id,type_name,parent_id,is_leaf,level from t_tree_type where id = ?";

        Connection conn =null;
        PreparedStatement stmt = null;
        ResultSet rs = null;
        TreeType treeType = null;

        try {
            conn = JDBCUtil.getConnection();
            stmt = conn.prepareStatement(sql);
            stmt.setInt(1,id);
            rs = stmt.executeQuery();

            if(rs.next()){
                String typeName = rs.getString("type_name");
                Integer parentId = rs.getInt("parent_id");
                Integer isleaf = rs.getInt("is_leaf");
                Integer level = rs.getInt("level");

                treeType = new TreeType(id,typeName,parentId,isleaf,level);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }finally {
            JDBCUtil.close(conn,stmt,rs);
        }
        return treeType;
    }

    //查询某个父元素下面包含所有的子元素
    public List<TreeType> getTreeTypeByParentId(Integer parentId){
        String sql = "select id,type_name,parent_id,is_leaf,level from t_tree_type where parent_id = ?";

        Connection conn =null;
        PreparedStatement stmt = null;
        ResultSet rs = null;
        List<TreeType> treeTypeList = new ArrayList<>();

        try {
            conn = JDBCUtil.getConnection();
            stmt = conn.prepareStatement(sql);
            stmt.setInt(1,parentId);
            rs = stmt.executeQuery();

            while(rs.next()){
                Integer id = rs.getInt("id");
                String typeName = rs.getString("type_name");
                Integer parentId1 = rs.getInt("parent_id");
                Integer isleaf = rs.getInt("is_leaf");
                Integer level = rs.getInt("level");
                TreeType treeType = new TreeType(id,typeName,parentId1,isleaf,level);
                treeTypeList.add(treeType);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }finally {
            JDBCUtil.close(conn,stmt,rs);
        }
        return treeTypeList;

    }
}
