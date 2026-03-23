<html>
<body>
    <h2>Login</h2>
    <%-- Show error if login failed --%>
    <% if(request.getParameter("error") != null) { %>
        <p style="color:red">Invalid username or password!</p>
    <% } %>
    <% if(request.getParameter("logout") != null) { %>
        <p style="color:green">You have been logged out.</p>
    <% } %>
    <% if(request.getParameter("registered") != null) { %>
        <p style="color:green">Registration successful! Please login.</p>
    <% } %>

    <form action="login" method="post">
        <input type="text" name="username" placeholder="Username"/><br/><br/>
        <input type="password" name="password" placeholder="Password"/><br/><br/>
        <button type="submit">Login</button>
    </form>
    <br/>
    <a href="register">Don't have an account? Register</a>
</body>
</html>