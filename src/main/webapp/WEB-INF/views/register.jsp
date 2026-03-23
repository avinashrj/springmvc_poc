<html>
<body>
    <h2>Register</h2>
    <% if(request.getAttribute("error") != null) { %>
        <p style="color:red">${error}</p>
    <% } %>

    <form action="signup" method="post">
        <input type="text" name="username" placeholder="Username"/><br/><br/>
        <input type="email" name="email" placeholder="Email"/><br/><br/>
        <input type="password" name="password" placeholder="Password"/><br/><br/>
        <button type="submit">Register</button>
    </form>
    <br/>
    <a href="login">Already have an account? Login</a>
</body>
</html>