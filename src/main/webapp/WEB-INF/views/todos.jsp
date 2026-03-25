<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>My Todo List</title>
    <style>
        body { font-family: Arial, sans-serif; max-width: 700px; margin: 40px auto; padding: 0 20px; }
        h1 { color: #333; }
        .add-form { background: #f5f5f5; padding: 20px; border-radius: 8px; margin-bottom: 30px; }
        .add-form input[type=text] { width: 100%; padding: 8px; margin: 6px 0; border: 1px solid #ddd; border-radius: 4px; box-sizing: border-box; }
        .add-form button { background: #4CAF50; color: white; padding: 10px 20px; border: none; border-radius: 4px; cursor: pointer; margin-top: 6px; }
        .todo-item { display: flex; align-items: center; justify-content: space-between; padding: 12px; border: 1px solid #ddd; border-radius: 6px; margin-bottom: 8px; }
        .todo-item.done { background: #f9f9f9; opacity: 0.7; }
        .todo-title { font-size: 15px; font-weight: 500; }
        .todo-title.done { text-decoration: line-through; color: #999; }
        .todo-desc { font-size: 12px; color: #999; margin-top: 3px; }
        .actions a { margin-left: 8px; font-size: 12px; text-decoration: none; padding: 5px 10px; border-radius: 4px; color: white; }
        .btn-complete { background: #2196F3; }
        .btn-undo { background: #FF9800; }
        .btn-delete { background: #f44336; }
        .top-bar { display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px; }
        .empty { color: #999; text-align: center; padding: 40px; border: 1px dashed #ddd; border-radius: 8px; }
    </style>
</head>
<body>

    <div class="top-bar">
        <h1>My Todos</h1>
        <div>
            <span style="font-size:13px;color:#666;">Hello, <b>${username}</b></span>
            &nbsp;|&nbsp;
            <a href="${pageContext.request.contextPath}/logout" style="font-size:13px;color:#f44336;">Logout</a>
        </div>
    </div>

    <div class="add-form">
        <h3 style="margin-bottom:10px;">Add New Todo</h3>
        <form action="${pageContext.request.contextPath}/todos/add" method="post">
            <input type="text" name="title" placeholder="What needs to be done? *" required/>
            <input type="text" name="description" placeholder="Description (optional)"/>
            <button type="submit">Add Todo</button>
        </form>
    </div>

    <c:choose>
        <c:when test="${empty todos}">
            <div class="empty">No todos yet! Add one above.</div>
        </c:when>
        <c:otherwise>
            <c:forEach var="todo" items="${todos}">
                <div class="todo-item ${todo.completed ? 'done' : ''}">
                    <div>
                        <div class="todo-title ${todo.completed ? 'done' : ''}">${todo.title}</div>
                        <div class="todo-desc">${todo.description}</div>
                    </div>
                    <div class="actions">
                        <c:if test="${!todo.completed}">
                            <a href="${pageContext.request.contextPath}/todos/complete/${todo.id}" class="btn-complete">Done</a>
                        </c:if>
                        <c:if test="${todo.completed}">
                            <a href="${pageContext.request.contextPath}/todos/incomplete/${todo.id}" class="btn-undo">Undo</a>
                        </c:if>
                        <a href="${pageContext.request.contextPath}/todos/delete/${todo.id}" class="btn-delete">Delete</a>
                    </div>
                </div>
            </c:forEach>
        </c:otherwise>
    </c:choose>

</body>
</html>