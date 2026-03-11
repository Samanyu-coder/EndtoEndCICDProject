<%@ page import="com.student.model.Student" %>

<html>

<head>

<title>Registration Successful</title>

<style>

body{
    margin:0;
    padding:0;
    font-family: Arial, Helvetica, sans-serif;
    background: linear-gradient(135deg,#4facfe,#00f2fe);
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
}

.container{
    background:white;
    padding:40px;
    border-radius:10px;
    width:400px;
    box-shadow:0px 10px 25px rgba(0,0,0,0.2);
    text-align:center;
}

h2{
    color:#28a745;
    margin-bottom:20px;
}

.details{
    text-align:left;
    margin-top:20px;
}

.details p{
    font-size:16px;
    margin:8px 0;
}

button{
    margin-top:25px;
    padding:12px 20px;
    border:none;
    border-radius:5px;
    background:#4facfe;
    color:white;
    font-size:15px;
    cursor:pointer;
}

button:hover{
    background:#008cff;
}

</style>

</head>

<body>

<div class="container">

<h2>Student Registered Successfully 🎉</h2>

<%
Student s = (Student)request.getAttribute("student");
%>

<div class="details">

<p><b>Name:</b> <%=s.getName()%></p>
<p><b>Email:</b> <%=s.getEmail()%></p>
<p><b>Course:</b> <%=s.getCourse()%></p>

</div>

<form action="index.jsp">
<button type="submit">Register Another Student</button>
</form>

</div>

</body>

</html>