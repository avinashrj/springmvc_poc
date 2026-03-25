//package com.example.dao;
//
//import com.example.model.User;
//import org.springframework.beans.factory.annotation.Autowired;
//import org.springframework.jdbc.core.JdbcTemplate;
//import org.springframework.stereotype.Repository;
//
//@Repository
//public class UserDao {
//
//    @Autowired
//    private JdbcTemplate jdbcTemplate;
//
//    public void save(User user) {
//        String sql = "INSERT INTO users (username, password, email) VALUES (?, ?, ?)";
//        jdbcTemplate.update(sql, user.getUsername(), user.getPassword(), user.getEmail());
//    }
//
//    public User findByUsername(String username) {
//        String sql = "SELECT * FROM users WHERE username = ?";
//        try {
//            return jdbcTemplate.queryForObject(sql, (rs, rowNum) -> {
//                User u = new User();
//                u.setId(rs.getInt("id"));
//                u.setUsername(rs.getString("username"));
//                u.setPassword(rs.getString("password"));
//                u.setEmail(rs.getString("email"));
//                return u;
//            }, username);
//        } catch (Exception e) {
//            return null;
//        }
//    }
//}

package com.example.dao;

import com.example.model.User;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;
import java.util.List;

@Repository
public class UserDao {

    @Autowired
    private JdbcTemplate jdbcTemplate;

    public void save(User user) {
        String sql = "INSERT INTO users (username, password, email) VALUES (?, ?, ?)";
        jdbcTemplate.update(sql,
            user.getUsername(),
            user.getPassword(),
            user.getEmail());
    }

    public User findByUsername(String username) {
        String sql = "SELECT * FROM users WHERE username = ?";
        List<User> users = jdbcTemplate.query(sql, (rs, rowNum) -> {
            User u = new User();
            u.setId(rs.getInt("id"));
            u.setUsername(rs.getString("username"));
            u.setPassword(rs.getString("password"));
            u.setEmail(rs.getString("email"));
            return u;
        }, username);
        return users.isEmpty() ? null : users.get(0);
    }
}