package com.example.service;

import com.example.dao.TodoDao;
import com.example.dao.UserDao;
import com.example.model.Todo;
import com.example.model.User;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.List;

@Service
public class TodoService {

    @Autowired
    private TodoDao todoDao;

    @Autowired
    private UserDao userDao;

    public List<Todo> getTodosForUser(String username) {
        User user = userDao.findByUsername(username);
        return todoDao.findByUserId(user.getId());
    }

    public void addTodo(String username, Todo todo) {
        User user = userDao.findByUsername(username);
        todo.setUserId(user.getId());
        todoDao.save(todo);
    }

    public void deleteTodo(int id) {
        todoDao.delete(id);
    }

    public void markComplete(int id) {
        todoDao.markComplete(id);
    }

    public void markIncomplete(int id) {
        todoDao.markIncomplete(id);
    }
}