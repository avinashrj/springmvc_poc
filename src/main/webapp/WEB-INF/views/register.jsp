<html>
<head>
<title>Register page</title>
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
<div class = "container">
<h1>Register</h1>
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
    <a href="login" style="color:white">Already have an account? Login</a>
</div>
</body>
</html>