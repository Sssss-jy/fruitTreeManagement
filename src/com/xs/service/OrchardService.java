package com.xs.service;

import com.xs.dao.OrchardDao;
import com.xs.entity.Orchard;
import com.xs.exception.FruitTreeException;
import com.xs.vo.OrchardVO;

import java.util.List;

public class OrchardService {

    private OrchardDao orchardDao = new OrchardDao();


    public void updateOrchard(Orchard orchard) {
        orchardDao.update(orchard);
    }

    public void delOrchard(Integer id) {
        orchardDao.del(id);
    }

    public List<Orchard> orchardList() {
        return orchardDao.list();
    }

    public Orchard getOrchardById(Integer id) {
        return orchardDao.getById(id);
    }

    public void addOrchard(Orchard orchard) {
        orchardDao.add(orchard);
    }

    public List<OrchardVO> groupResult(){
        return orchardDao.groupResult();
    }

}
