package com.xs.entity;

import java.util.ArrayList;
import java.util.List;

public class TreeType {
    private Integer id;
    private String typeName;
    private Integer parentId;
    private Integer isLeaf;
    private Integer level;

    private TreeType parent;

    private List<TreeType> child = new ArrayList<>();

    public TreeType() {
    }

    public TreeType( String typeName, Integer parentId, Integer isLeaf, Integer level) {
        this.typeName = typeName;
        this.parentId = parentId;
        this.isLeaf = isLeaf;
        this.level = level;
    }

    public TreeType(Integer id, String typeName, Integer parentId, Integer isLeaf, Integer level) {
        this.id = id;
        this.typeName = typeName;
        this.parentId = parentId;
        this.isLeaf = isLeaf;
        this.level = level;
    }


    public Integer getId() {
        return id;
    }

    public void setId(Integer id) {
        this.id = id;
    }

    public String getTypeName() {
        return typeName;
    }

    public void setTypeName(String typeName) {
        this.typeName = typeName;
    }

    public Integer getParentId() {
        return parentId;
    }

    public void setParentId(Integer parentId) {
        this.parentId = parentId;
    }

    public Integer getIsLeaf() {
        return isLeaf;
    }

    public void setIsLeaf(Integer isLeaf) {
        this.isLeaf = isLeaf;
    }

    public TreeType getParent() {
        return parent;
    }

    public void setParent(TreeType parent) {
        this.parent = parent;
    }

    public List<TreeType> getChild() {
        return child;
    }

    public void setChild(List<TreeType> child) {
        this.child = child;
    }

    public Integer getLevel() {
        return level;
    }

    public void setLevel(Integer level) {
        this.level = level;
    }


    @Override
    public String toString() {
        return "TreeType{" +
                "id=" + id +
                ", typeName='" + typeName + '\'' +
                ", parentId=" + parentId +
                ", isLeaf=" + isLeaf +
                ", level=" + level +
                ", child=" + child +
                '}';
    }
}
