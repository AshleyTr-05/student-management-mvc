<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Student List - MVC</title>
        <style>
            * {
                margin: 0;
                padding: 0;
                box-sizing: border-box;
            }

            body {
                font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
                background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
                min-height: 100vh;
                padding: 20px;
            }

            .container {
                max-width: 1200px;
                margin: 0 auto;
                background: white;
                border-radius: 10px;
                padding: 30px;
                box-shadow: 0 10px 40px rgba(0,0,0,0.2);
            }

            h1 {
                color: #333;
                margin-bottom: 10px;
                font-size: 32px;
            }

            .subtitle {
                color: #666;
                margin-bottom: 30px;
                font-style: italic;
            }

            .message {
                padding: 15px;
                margin-bottom: 20px;
                border-radius: 5px;
                font-weight: 500;
            }

            .success {
                background-color: #d4edda;
                color: #155724;
                border: 1px solid #c3e6cb;
            }

            .error {
                background-color: #f8d7da;
                color: #721c24;
                border: 1px solid #f5c6cb;
            }

            .btn {
                display: inline-block;
                padding: 12px 24px;
                text-decoration: none;
                border-radius: 5px;
                font-weight: 500;
                transition: all 0.3s;
                border: none;
                cursor: pointer;
                font-size: 14px;
            }

            .btn-primary {
                background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
                color: white;
            }

            .btn-primary:hover {
                transform: translateY(-2px);
                box-shadow: 0 5px 15px rgba(102, 126, 234, 0.4);
            }

            .btn-secondary {
                background-color: #6c757d;
                color: white;
            }

            .btn-danger {
                background-color: #dc3545;
                color: white;
                padding: 8px 16px;
                font-size: 13px;
            }

            .btn-danger:hover {
                background-color: #c82333;
            }

            table {
                width: 100%;
                border-collapse: collapse;
                margin-top: 20px;
            }

            thead {
                background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
                color: white;
            }

            th, td {
                padding: 15px;
                text-align: left;
                border-bottom: 1px solid #ddd;
            }

            th {
                font-weight: 600;
                text-transform: uppercase;
                font-size: 13px;
                letter-spacing: 0.5px;
            }

            tbody tr {
                transition: background-color 0.2s;
            }

            tbody tr:hover {
                background-color: #f8f9fa;
            }

            .actions {
                display: flex;
                gap: 10px;
            }

            .empty-state {
                text-align: center;
                padding: 60px 20px;
                color: #999;
            }

            .empty-state-icon {
                font-size: 64px;
                margin-bottom: 20px;
            }

            .search-container {
                display: flex;
                justify-content: space-between;
                align-items: center;
                margin-bottom: 15px;
                gap: 10px;
                flex-wrap: wrap;
            }

            .search-box {
                display: flex;
                gap: 10px;
                align-items: center;
            }

            .search-input {
                padding: 8px 12px;
                border-radius: 5px;
                border: 1px solid #ccc;
                min-width: 260px;
            }

            .search-button {
                padding: 8px 16px;
                border-radius: 5px;
                border: none;
                background: #667eea;
                color: white;
                cursor: pointer;
                font-weight: 500;
                transition: background 0.2s, transform 0.1s;
            }

            .search-button:hover {
                background: #5566d6;
                transform: translateY(-1px);
            }

            .filter-box {
                margin-bottom: 10px;
            }

            .filter-box form {
                display: flex;
                align-items: center;
                gap: 10px;
                flex-wrap: wrap;
            }

            .filter-label {
                font-weight: 500;
                color: #555;
            }

            .filter-select {
                padding: 8px 12px;
                border-radius: 5px;
                border: 1px solid #ccc;
            }

            .filter-button {
                padding: 8px 16px;
                border-radius: 5px;
                border: none;
                background: #667eea;
                color: white;
                cursor: pointer;
                font-weight: 500;
                transition: background 0.2s, transform 0.1s;
            }

            .filter-button:hover {
                background: #5566d6;
                transform: translateY(-1px);
            }

            th a {
                color: white;
                text-decoration: none;
            }

            th a:hover {
                text-decoration: underline;
            }

            .pagination {
                margin: 20px 0;
                text-align: center;
            }

            .pagination a {
                padding: 8px 12px;
                margin: 0 4px;
                border: 1px solid #ddd;
                text-decoration: none;
                color: #333;
                border-radius: 4px;
            }

            .pagination a:hover {
                background-color: #f0f0f0;
            }

            .pagination strong {
                padding: 8px 12px;
                margin: 0 4px;
                background-color: #667eea;
                color: white;
                border: 1px solid #667eea;
                border-radius: 4px;
            }

        </style>
    </head>
    <body>
        <div class="container">
            <h1>📚 Student Management System</h1>
            <p class="subtitle">MVC Pattern with Jakarta EE & JSTL</p>

            <!-- Success Message -->
            <c:if test="${not empty param.message}">
                <div class="message success">
                    ✅ ${param.message}
                </div>
            </c:if>

            <!-- Error Message -->
            <c:if test="${not empty param.error}">
                <div class="message error">
                    ❌ ${param.error}
                </div>
            </c:if>

            <!-- Search + Add New Student -->
            <div class="search-container">
                <!-- Search Form -->
                <form action="Student" method="get" class="search-box">
                    <input type="hidden" name="action" value="search">

                    <input type="text"
                           name="keyword"
                           class="search-input"
                           placeholder="Search by code, name, or email"
                           value="${not empty keyword ? keyword : ''}">

                    <button type="submit" class="search-button">🔍 Search</button>

                    <a href="Student" class="btn btn-secondary">Reset</a>
                </form>

                <!-- Add New Student Button -->
                <a href="Student?action=new" class="btn btn-primary">
                    ➕ Add New Student
                </a>
            </div>

            <!-- Filter by Major -->
            <div class="filter-box">
                <form action="Student" method="get">
                    <input type="hidden" name="action" value="filter">
                    <span class="filter-label">Filter by Major:</span>
                    <select name="major" class="filter-select">
                        <option value="">All Majors</option>
                        <option value="Computer Science"
                                <c:if test="${selectedMajor == 'Computer Science'}">selected</c:if>>
                                    Computer Science
                                </option>
                                <option value="Information Technology"
                                <c:if test="${selectedMajor == 'Information Technology'}">selected</c:if>>
                                    Information Technology
                                </option>
                                <option value="Software Engineering"
                                <c:if test="${selectedMajor == 'Software Engineering'}">selected</c:if>>
                                    Software Engineering
                                </option>
                                <option value="Business Administration"
                                <c:if test="${selectedMajor == 'Business Administration'}">selected</c:if>>
                                    Business Administration
                                </option>
                        </select>
                        <button type="submit" class="filter-button">Apply Filter</button>

                    <c:if test="${not empty selectedMajor}">
                        <a href="Student?action=list" class="btn btn-secondary">Clear Filter</a>
                    </c:if>
                </form>
            </div>

            <!-- Prepare sort variables -->
            <c:set var="currentSortBy" value="${empty sortBy ? 'id' : sortBy}" />
            <c:set var="currentOrder" value="${empty order ? 'asc' : order}" />

            <!-- Student Table -->
            <c:choose>
                <c:when test="${not empty students}">
                    <table>
                        <thead>
                            <tr>
                                <th>
                                    <a href="Student?action=sort&sortBy=id&order=${currentSortBy == 'id' and currentOrder == 'asc' ? 'desc' : 'asc'}">
                                        ID
                                        <c:if test="${currentSortBy == 'id'}">
                                            ${currentOrder == 'asc' ? '▲' : '▼'}
                                        </c:if>
                                    </a>
                                </th>
                                <th>
                                    <a href="Student?action=sort&sortBy=student_code&order=${currentSortBy == 'student_code' and currentOrder == 'asc' ? 'desc' : 'asc'}">
                                        Student Code
                                        <c:if test="${currentSortBy == 'student_code'}">
                                            ${currentOrder == 'asc' ? '▲' : '▼'}
                                        </c:if>
                                    </a>
                                </th>
                                <th>
                                    <a href="Student?action=sort&sortBy=full_name&order=${currentSortBy == 'full_name' and currentOrder == 'asc' ? 'desc' : 'asc'}">
                                        Full Name
                                        <c:if test="${currentSortBy == 'full_name'}">
                                            ${currentOrder == 'asc' ? '▲' : '▼'}
                                        </c:if>
                                    </a>
                                </th>
                                <th>
                                    <a href="Student?action=sort&sortBy=email&order=${currentSortBy == 'email' and currentOrder == 'asc' ? 'desc' : 'asc'}">
                                        Email
                                        <c:if test="${currentSortBy == 'email'}">
                                            ${currentOrder == 'asc' ? '▲' : '▼'}
                                        </c:if>
                                    </a>
                                </th>
                                <th>
                                    <a href="Student?action=sort&sortBy=major&order=${currentSortBy == 'major' and currentOrder == 'asc' ? 'desc' : 'asc'}">
                                        Major
                                        <c:if test="${currentSortBy == 'major'}">
                                            ${currentOrder == 'asc' ? '▲' : '▼'}
                                        </c:if>
                                    </a>
                                </th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="student" items="${students}">
                                <tr>
                                    <td>${student.id}</td>
                                    <td><strong>${student.studentCode}</strong></td>
                                    <td>${student.fullName}</td>
                                    <td>${student.email}</td>
                                    <td>${student.major}</td>
                                    <td>
                                        <div class="actions">
                                            <a href="Student?action=edit&id=${student.id}" class="btn btn-secondary">
                                                ✏️ Edit
                                            </a>
                                            <a href="Student?action=delete&id=${student.id}"
                                               class="btn btn-danger"
                                               onclick="return confirm('Are you sure you want to delete this student?')">
                                                🗑️ Delete
                                            </a>
                                        </div>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                    <!-- Pagination Controls -->
                    <c:if test="${not empty totalPages}">
                        <div class="pagination">
                            <!-- Previous button -->
                            <c:if test="${currentPage > 1}">
                                <a href="Student?action=list&page=${currentPage - 1}">&laquo; Previous</a>
                            </c:if>

                            <!-- Page numbers -->
                            <c:forEach begin="1" end="${totalPages}" var="i">
                                <c:choose>
                                    <c:when test="${i == currentPage}">
                                        <strong>${i}</strong>
                                    </c:when>
                                    <c:otherwise>
                                        <a href="Student?action=list&page=${i}">${i}</a>
                                    </c:otherwise>
                                </c:choose>
                            </c:forEach>

                            <!-- Next button -->
                            <c:if test="${currentPage < totalPages}">
                                <a href="Student?action=list&page=${currentPage + 1}">Next &raquo;</a>
                            </c:if>
                        </div>

                        <p style="text-align:center; margin-top: 5px;">
                            Showing page ${currentPage} of ${totalPages}
                        </p>
                    </c:if>      

                </c:when>
                <c:otherwise>
                    <div class="empty-state">
                        <div class="empty-state-icon">📭</div>
                        <h3>No students found</h3>
                        <p>Try adjusting your search or filter, or add a new student.</p>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </body>
</html>
