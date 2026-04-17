package com.example.hnk24cntt3dochunghieuss9.controller;

import com.example.hnk24cntt3dochunghieuss9.model.TaskItem;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.List;

@Controller
@RequestMapping("/tasks")
public class TaskController {

    private List<TaskItem> taskList = new ArrayList<>();

    public TaskController() {
        taskList.add(new TaskItem("T001", "Làm bài tập Java", LocalDate.now().plusDays(3), "HIGH"));
        taskList.add(new TaskItem("T002", "Đọc sách Spring", LocalDate.now().plusDays(5), "MEDIUM"));
        taskList.add(new TaskItem("T003", "Viết báo cáo", LocalDate.now().plusDays(7), "LOW"));
    }

    @GetMapping("")
    public String list(Model model) {
        model.addAttribute("tasks", taskList);
        return "list";
    }

    @GetMapping("/new")
    public String showForm(Model model) {
        model.addAttribute("task", new TaskItem());
        return "form";
    }

    @PostMapping("/create")
    public String create(@ModelAttribute("task") TaskItem task,
                         RedirectAttributes redirectAttributes) {

        if (!task.isValid()) {
            return "form";
        }

        String id = "T" + String.format("%03d", taskList.size() + 1);
        task.setId(id);

        taskList.add(task);

        return "redirect:/tasks";
    }
}