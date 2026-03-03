package com.xs.service;

import com.sun.source.tree.Tree;
import com.xs.dao.TreeTypeDao;
import com.xs.entity.TreeType;
import com.xs.exception.FruitTreeException;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class TreeTypeService {

    private TreeTypeDao treeTypeDao = new TreeTypeDao();
    public List<TreeType> treeTypeList() {
        List<TreeType> treeTypeList =  treeTypeDao.treeTypeList();
        List<TreeType> level1List = new ArrayList<>();
        Map<Integer,List<TreeType>> treeTypeMap = new HashMap<>();

        for(TreeType treeType : treeTypeList){
            //查询所有的一级类型
            if(treeType.getLevel() == 1){
                level1List.add(treeType);
            }
            //为所有的元素进行分组，以parentId作为其分组条件
            if(treeTypeMap.containsKey(treeType.getParentId())){
                List<TreeType> tempList = treeTypeMap.get(treeType.getParentId());
                tempList.add(treeType);
            }else{
                List<TreeType> treeTypes = new ArrayList<>();
                treeTypes.add(treeType);
                treeTypeMap.put(treeType.getParentId(),treeTypes);
            }
        }

        for(TreeType treeType : level1List){
            treeType.setChild(treeTypeMap.get(treeType.getId()));
            if(treeType.getChild() != null){
                for(TreeType level2 : treeType.getChild()){
                    level2.setChild(treeTypeMap.get(level2.getId()));
                    if(level2.getChild() != null){
                        for(TreeType level3 : level2.getChild()){
                            level3.setChild(treeTypeMap.get(level3.getId()));
                        }
                    }
                }
            }
        }
        return level1List;
    }

    public void add(TreeType treeType){
        treeType.setIsLeaf(1);
        Integer parentId = treeType.getParentId();
        if(parentId == 0){
            treeType.setLevel(1);
        }else{
            TreeType parentTreeType = treeTypeDao.getTreeTypeById(parentId);
            if(parentTreeType.getIsLeaf() == 1){
                parentTreeType.setIsLeaf(0);
                treeTypeDao.updateTreeType(parentTreeType);
            }
            if(parentTreeType.getLevel() >= 3){
                throw new FruitTreeException("当前选中的上级分类为3级类型，不允许添加子分类");
            }else{
                treeType.setLevel(parentTreeType.getLevel()+1);
            }
        }
        treeTypeDao.addTreeType(treeType);
    }

    public TreeType getById(Integer id){
        return treeTypeDao.getTreeTypeById(id);
    }

    public static void main(String[] args) {
        TreeTypeService treeTypeService = new TreeTypeService();
        treeTypeService.treeTypeList();
    }

    public void update(TreeType treeType) {
        treeType.setIsLeaf(1);
        TreeType temp = treeTypeDao.getTreeTypeById(treeType.getId());
        TreeType oldOne = treeTypeDao.getTreeTypeById(temp.getParentId());
        if(temp.getParentId() != treeType.getParentId()){
            if(temp.getIsLeaf() == 0){
                throw new FruitTreeException("当前节点下包含着其他子节点,不允许变更父节点");
            }

            if(treeType.getParentId() != 0){
                TreeType newOne = treeTypeDao.getTreeTypeById(treeType.getParentId());
                if(newOne.getIsLeaf() == 1){
                    newOne.setIsLeaf(0);
                    treeTypeDao.updateTreeType(newOne);
                }
                treeType.setLevel(newOne.getLevel()+1);
            }

            List<TreeType> oldOneChild = treeTypeDao.getTreeTypeByParentId(oldOne.getId());
            if(oldOneChild.size() == 1){
                oldOne.setIsLeaf(1);
                treeTypeDao.updateTreeType(oldOne);
            }
        }else{
            treeType.setLevel(oldOne.getLevel()+1);
        }
        treeTypeDao.updateTreeType(treeType);
    }

    public void delTreeType(Integer id) {
        TreeType temp = treeTypeDao.getTreeTypeById(id);
        if(temp.getIsLeaf() != 1){
            throw new FruitTreeException("当前节点下还有子节点，请先处理子节点");
        }else{
            List<TreeType> childList = treeTypeDao.getTreeTypeByParentId(temp.getParentId());
            if(childList.size() == 1 && temp.getParentId() != 0){
                TreeType parentTreeType = treeTypeDao.getTreeTypeById(temp.getParentId());
                parentTreeType.setIsLeaf(1);
                treeTypeDao.updateTreeType(parentTreeType);
            }
            treeTypeDao.delTreeType(id);
        }
    }
}
