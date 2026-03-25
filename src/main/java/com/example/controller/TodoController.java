package com.example.controller;

import com.example.model.Todo;
import com.example.service.TodoService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.Authentication;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/todos")
public class TodoController {

    @Autowired
    private TodoService todoService;

    @GetMapping
    public String listTodos(Authentication auth, Model model) {
        String username = auth.getName();
        model.addAttribute("todos", todoService.getTodosForUser(username));
        model.addAttribute("newTodo", new Todo());
        model.addAttribute("username", username);
        return "todos";
    }

    @PostMapping("/add")
    public String addTodo(@ModelAttribute Todo newTodo, Authentication auth) {
        todoService.addTodo(auth.getName(), newTodo);
        return "redirect:/todos";
    }

    @GetMapping("/delete/{id}")
    public String deleteTodo(@PathVariable int id) {
        todoService.deleteTodo(id);
        return "redirect:/todos";
    }

    @GetMapping("/complete/{id}")
    public String completeTodo(@PathVariable int id) {
        todoService.markComplete(id);
        return "redirect:/todos";
    }

    @GetMapping("/incomplete/{id}")
    public String incompleteTodo(@PathVariable int id) {
        todoService.markIncomplete(id);
        return "redirect:/todos";
    }
}