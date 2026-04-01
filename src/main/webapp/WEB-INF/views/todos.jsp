<%@ page import="java.util.List" %>
<%@ page import="com.example.model.Todo" %> <!-- change to your actual package -->

<html>
<head>
    <title>My Todo List</title>
    <style>
        body { 
        font-family: Arial, sans-serif; 
        max-width: 700px; 
        margin: 40px auto; 
        padding: 0 20px; 
        }
        h1 { color: #333; }
        .todo-item { 
        display: flex;
         align-items: center; 
         justify-content: space-between; 
         padding: 12px; 
         border: 1px solid grey; 
         border-radius: 6px; 
         margin-bottom: 8px; 
         background-color:SlateBlue;
         }
        .todo-item.done { 
        background: SlateBlue; 
        opacity: 0.7; 
        }
        .todo-title { 
        font-size: 15px; 
        font-weight: 500; 
        }
        .todo-title.done { 
        text-decoration: line-through; 
        color: grey; 
        }
        .todo-desc {
         font-size: 12px; 
         color: grey; 
         margin-top: 3px;
          }
        .actions a { 
        margin-left: 8px; 
        font-size: 12px; 
        text-decoration: none;
         padding: 5px 10px; 
         border-radius: 4px; 
         color: white; }
        .btn-complete {
         background: black; 
         }
        .btn-undo { 
        background: yellow; 
        }
        .btn-delete { 
        background: red; 
        }
        .top-bar { 
        display: flex; 
        justify-content: space-between; 
        align-items: center; 
        margin-bottom: 20px; 
        }
        .empty { 
        color: white;
        background-color:SlateBlue;
         text-align: center; 
         padding: 40px; 
         border: none; 
         border-radius: 8px; }
        .container{ 
margin: 40px; 
margin-top:40px;
padding:40px; 
background-color:SlateBlue;
border-radius:10px;
text-align:center;

}
input{
padding:10px;
padding-right:40px;
margin:10px;
border-radius:5px;
border:none;
}
button{
padding:5px;
padding-left:10px;
padding-right:10px;
border:none;
border-radius:5px;
background-color:yellow;
}
    </style>
</head>
<body>

<%
List<?> todos = (List<?>) request.getAttribute("todos");
    String username = (String) request.getAttribute("username");
%>

<div class="top-bar">
    <h1>My Todos</h1>
    <div>
        <span style="font-size:13px;color:#666;">
            Hello, <b><%= username %></b>
        </span>
        &nbsp;|&nbsp;
        <a href="<%= request.getContextPath() %>/logout" style="font-size:13px;color:#f44336;">Logout</a>
    </div>
</div>

<div class="container">
    <h3 style="margin-bottom:10px;">Add New Todo</h3>
   
    <form action="<%= request.getContextPath() %>/todos/add" method="post">
        <div>
            <input type="text" name="title" placeholder="What needs to be done? *" required/>
        </div>
        <div>
            <input type="text" name="description" placeholder="Description (optional)"/>
        </div>
        <div>
            <button type="submit">Add Todo</button>
        </div>
    </form>
</div>

<%
    if (todos == null || todos.isEmpty()) {
%>
        <div class="empty">No todos yet! Add one above.</div>
<%
    } else {
    	for (Object obj : todos) {
    	    Todo todo = (Todo) obj;
%>

    <div class="todo-item <%= todo.isCompleted() ? "done" : "" %>">
        <div>
            <div class="todo-title <%= todo.isCompleted() ? "done" : "" %>">
                <%= todo.getTitle() %>
            </div>
            <div class="todo-desc">
                <%= todo.getDescription() %>
            </div>
        </div>

        <div class="actions">

            <% if (!todo.isCompleted()) { %>
                <a href="<%= request.getContextPath() %>/todos/complete/<%= todo.getId() %>" class="btn-complete">Done</a>
            <% } %>

            <% if (todo.isCompleted()) { %>
                <a href="<%= request.getContextPath() %>/todos/incomplete/<%= todo.getId() %>" class="btn-undo">Undo</a>
            <% } %>

            <a href="<%= request.getContextPath() %>/todos/delete/<%= todo.getId() %>" class="btn-delete">Delete</a>

        </div>
    </div>

<%
        }
    }
%>

</body>
</html>