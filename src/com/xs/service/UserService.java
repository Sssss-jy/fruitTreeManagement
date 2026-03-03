package com.xs.service;

import com.xs.dao.UserDao;
import com.xs.entity.User;
import com.xs.exception.FruitTreeException;

import java.util.List;

public class UserService {

    private UserDao userDao = new UserDao();

    public User login(String loginName,String password){
        User user = userDao.getUserByLoginName(loginName);

        if(user == null){
            throw new FruitTreeException("用户名不存在");
        }else{
            if(user.getPassword().equals(password)){
                return user;

            }else{
                throw new FruitTreeException("密码错误");
            }
        }
    }

    public int register(User user){
        return userDao.addUser(user);
    }

    public void updateUser(User user) {
        userDao.updateUser(user);
    }

    public void delUser(Integer id) {
        userDao.delUser(id);
    }

    public List<User> userList() {
        return userDao.userList();
    }

    public User getUserById(Integer id) {
        return userDao.getUserById(id);
    }

    public void addUser(User user) {
        userDao.addUser(user);
    }
}
