package com.example.hnk24cntt3dochunghieuss9.model;

import java.time.LocalDate;

public class TaskItem {
    private String id;
    private String title;
    private LocalDate deadline;
    private String priority;

    private String titleError;
    private String deadlineError;
    private String priorityError;

    public TaskItem() {}

    public TaskItem(String id, String title, LocalDate deadline, String priority) {
        this.id = id;
        this.title = title;
        this.deadline = deadline;
        this.priority = priority;
    }

    public boolean isValid() {
        boolean valid = true;

        if (title == null || title.trim().isEmpty()) {
            titleError = "Tên công việc không được để trống";
            valid = false;
        } else if (title.length() < 5) {
            titleError = "Tên công việc phải có ít nhất 5 ký tự";
            valid = false;
        } else {
            titleError = null;
        }

        if (deadline == null) {
            deadlineError = "Hạn hoàn thành không được để trống";
            valid = false;
        } else if (!deadline.isAfter(LocalDate.now())) {
            deadlineError = "Hạn hoàn thành phải là ngày trong tương lai";
            valid = false;
        } else {
            deadlineError = null;
        }

        if (priority == null || priority.trim().isEmpty()) {
            priorityError = "Mức độ ưu tiên không được để trống";
            valid = false;
        } else if (!priority.equals("HIGH") && !priority.equals("MEDIUM") && !priority.equals("LOW")) {
            priorityError = "Mức độ ưu tiên phải là HIGH, MEDIUM hoặc LOW";
            valid = false;
        } else {
            priorityError = null;
        }

        return valid;
    }

    public String getId() { return id; }
    public void setId(String id) { this.id = id; }

    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }

    public LocalDate getDeadline() { return deadline; }
    public void setDeadline(LocalDate deadline) { this.deadline = deadline; }

    public String getPriority() { return priority; }
    public void setPriority(String priority) { this.priority = priority; }

    public String getTitleError() { return titleError; }
    public String getDeadlineError() { return deadlineError; }
    public String getPriorityError() { return priorityError; }
}