package com.example.dao;

import com.example.model.Todo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;
import java.util.List;

@Repository
public class TodoDao {

    @Autowired
    private JdbcTemplate jdbcTemplate;

    public List<Todo> findByUserId(int userId) {
        String sql = "SELECT * FROM todos WHERE user_id = ?";
        return jdbcTemplate.query(sql, (rs, rowNum) -> {
            Todo todo = new Todo();
            todo.setId(rs.getInt("id"));
            todo.setTitle(rs.getString("title"));
            todo.setDescription(rs.getString("description"));
            todo.setCompleted(rs.getBoolean("completed"));
            todo.setUserId(rs.getInt("user_id"));
            return todo;
        }, userId);
    }

    public void save(Todo todo) {
        String sql = "INSERT INTO todos (title, description, completed, user_id) VALUES (?, ?, ?, ?)";
        jdbcTemplate.update(sql, todo.getTitle(), todo.getDescription(), false, todo.getUserId());
    }

    public void delete(int id) {
        String sql = "DELETE FROM todos WHERE id = ?";
        jdbcTemplate.update(sql, id);
    }

    public void markComplete(int id) {
        String sql = "UPDATE todos SET completed = TRUE WHERE id = ?";
        jdbcTemplate.update(sql, id);
    }

    public void markIncomplete(int id) {
        String sql = "UPDATE todos SET completed = FALSE WHERE id = ?";
        jdbcTemplate.update(sql, id);
    }
}