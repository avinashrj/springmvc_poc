<html>
<head>
<title>Login page</title>
<style>
body { 
        font-family: Arial, sans-serif; 
       
        }
.container{
max-width: 500px; 
margin: 40px; 
margin-top:100px;
margin-left:450px;]
justify-contents:center;
padding:40px; 
background-color:SlateBlue;
border-radius:10px;
text-align:center;
}
input{
padding:10px;
padding-right:50px;
border-radius:5px;
border:none;
}
button{
padding:5px;
padding-left:10px;
padding-right:10px;
border:none;
margin-top:20px;
border-radius:5px;
background-color:yellow;
color:SlateBlue;
font-weight:600;
}
h1{
color: yellow;
margin-bottom:40px;
}
a{
color:white;
}
</style>
</head>
<body>
<div class="container">
<h1>Login</h1>
    <%-- Show error if login failed --%>
    <% if(request.getParameter("error") != null) { %>
        <p style="color:red">Invalid username or password!</p>
    <% } %>
    <% if(request.getParameter("logout") != null) { %>
        <p style="color:white">You have been logged out.</p>
    <% } %>
    <% if(request.getParameter("registered") != null) { %>
        <p style="color:white">Registration successful! Please login.</p>
    <% } %>

    <form action="login" method="post">
        <input type="text" name="username" placeholder="Username"/><br/><br/>
        <input type="password" name="password" placeholder="Password"/><br/><br/>
        <button type="submit">Login</button>
    </form>
    <br/>
    <a href="register">Don't have an account? Register</a>
</div>
</body>
</html>