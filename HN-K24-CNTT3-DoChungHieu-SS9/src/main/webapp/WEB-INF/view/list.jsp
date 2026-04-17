<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Danh sách công việc</title>
    <style>
        body { font-family: Arial; margin: 20px; }
        table { border-collapse: collapse; width: 100%; margin-top: 20px; }
        th, td { border: 1px solid #ddd; padding: 10px; text-align: left; }
        th { background-color: #4CAF50; color: white; }
        .add-btn {
            background-color: #4CAF50;
            color: white;
            padding: 10px 20px;
            text-decoration: none;
            display: inline-block;
        }
        .high { color: red; font-weight: bold; }
        .medium { color: orange; font-weight: bold; }
        .low { color: green; font-weight: bold; }
        h1 { color: #333; }
    </style>
</head>
<body>
<h1>Danh sách công việc</h1>
<a href="/tasks/new" class="add-btn">+ Thêm công việc</a>

<table>
    <thead>
    <tr>
        <th>Mã</th>
        <th>Tên công việc</th>
        <th>Hạn hoàn thành</th>
        <th>Ưu tiên</th>
    </tr>
    </thead>
    <tbody>
    <c:forEach items="${tasks}" var="task">
        <tr>
            <td>${task.id}</td>
            <td>${task.title}</td>
            <td>${task.deadline}</td>
            <td class="${task.priority.toLowerCase()}">${task.priority}</td>
        </tr>
    </c:forEach>
    <c:if test="${empty tasks}">
        <tr>
            <td colspan="4" style="text-align:center">Chưa có công việc nào</td>
        </tr>
    </c:if>
    </tbody>
</table>
</body>
</html>