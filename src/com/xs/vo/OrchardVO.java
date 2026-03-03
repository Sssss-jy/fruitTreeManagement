package com.xs.vo;

public class OrchardVO {
    private Integer typeId;
    private String typeName;
    private Integer count;
    private Double sum;

    public OrchardVO(){}

    public OrchardVO(Integer typeId,String typeName,Integer count,Double sum){
        this.typeId=typeId;
        this.typeName=typeName;
        this.count=count;
        this.sum=sum;
    }

    public Integer getTypeId(){
        return typeId;
    }

    public void setTypeId(Integer typeId) {
        this.typeId = typeId;
    }

    public String getTypeName() {
        return typeName;
    }

    public void setTypeName(String typeName) {
        this.typeName = typeName;
    }

    public Integer getCount() {
        return count;
    }

    public void setCount(Integer count) {
        this.count = count;
    }

    public Double getSum() {
        return sum;
    }

    public void setSum(Double sum) {
        this.sum = sum;
    }
}
