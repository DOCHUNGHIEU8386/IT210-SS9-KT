<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Thêm công việc</title>
    <style>
        body { font-family: Arial; margin: 20px; }
        .container { max-width: 500px; margin: auto; padding: 20px; border: 1px solid #ddd; }
        .form-group { margin-bottom: 15px; }
        label { display: block; font-weight: bold; margin-bottom: 5px; }
        input, select { width: 100%; padding: 8px; box-sizing: border-box; }
        .error { color: red; font-size: 12px; margin-top: 5px; }
        button { background-color: #4CAF50; color: white; padding: 10px 20px; border: none; cursor: pointer; }
        button:hover { background-color: #45a049; }
        .back { display: inline-block; margin-top: 10px; color: #666; text-decoration: none; }
        h2 { text-align: center; }
    </style>
</head>
<body>
<div class="container">
    <h2>Thêm công việc mới</h2>

    <form action="/tasks/create" method="post">
        <div class="form-group">
            <label>Tên công việc:</label>
            <input type="text" name="title" value="${task.title}">
            <c:if test="${not empty task.titleError}">
                <div class="error">${task.titleError}</div>
            </c:if>
        </div>

        <div class="form-group">
            <label>Hạn hoàn thành (YYYY-MM-DD):</label>
            <input type="date" name="deadline" value="${task.deadline}">
            <c:if test="${not empty task.deadlineError}">
                <div class="error">${task.deadlineError}</div>
            </c:if>
        </div>

        <div class="form-group">
            <label>Mức độ ưu tiên:</label>
            <select name="priority">
                <option value="">Chọn...</option>
                <option value="HIGH" ${task.priority == 'HIGH' ? 'selected' : ''}>HIGH</option>
                <option value="MEDIUM" ${task.priority == 'MEDIUM' ? 'selected' : ''}>MEDIUM</option>
                <option value="LOW" ${task.priority == 'LOW' ? 'selected' : ''}>LOW</option>
            </select>
            <c:if test="${not empty task.priorityError}">
                <div class="error">${task.priorityError}</div>
            </c:if>
        </div>

        <button type="submit">Lưu công việc</button>
    </form>

    <a href="/tasks" class="back">← Quay lại danh sách</a>
</div>
</body>
</html>