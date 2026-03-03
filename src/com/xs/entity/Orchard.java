package com.xs.entity;

public class Orchard {
    private Integer id;
    private String orchardName;
    private String orchardNum;
    private Double area;
    private Integer typeId;
    private String address;
    private String typeName;


    public Orchard(){}

    public Orchard(String orchardName, String orchardNum, Double area, Integer typeId, String address, String typeName) {
        this.orchardName = orchardName;
        this.orchardNum = orchardNum;
        this.area = area;
        this.typeId = typeId;
        this.address = address;
        this.typeName = typeName;
    }

    public Orchard(Integer id, String orchardName, String orchardNum, Double area, Integer typeId, String address, String typeName) {
        this.id = id;
        this.orchardName = orchardName;
        this.orchardNum = orchardNum;
        this.area = area;
        this.typeId = typeId;
        this.address = address;
        this.typeName = typeName;
    }

    public Integer getId() {
        return id;
    }

    public void setId(Integer id) {
        this.id = id;
    }

    public String getOrchardName() {
        return orchardName;
    }

    public void setOrchardName(String orchardName) {
        this.orchardName = orchardName;
    }

    public String getOrchardNum() {
        return orchardNum;
    }

    public void setOrchardNum(String orchardNum) {
        this.orchardNum = orchardNum;
    }

    public Double getArea() {
        return area;
    }

    public void setArea(Double area) {
        this.area = area;
    }

    public Integer getTypeId() {
        return typeId;
    }

    public void setTypeId(Integer typeId) {
        this.typeId = typeId;
    }

    public String getAddress() {
        return address;
    }

    public void setAddress(String address) {
        this.address = address;
    }

    public String getTypeName() {
        return typeName;
    }

    public void setTypeName(String typeName) {
        this.typeName = typeName;
    }

    @Override
    public String toString() {
        return "Orchard{" +
                "id=" + id +
                ", orchardName='" + orchardName + '\'' +
                ", orchardNum='" + orchardNum + '\'' +
                ", area=" + area +
                ", typeId=" + typeId +
                ", address='" + address + '\'' +
                ", typeName='" + typeName + '\'' +
                '}';
    }
}
