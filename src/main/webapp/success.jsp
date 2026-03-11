<%@ page import="com.student.model.Student" %>

<html>

<body>

<h2>Student Registered Successfully</h2>

<%

Student s=(Student)request.getAttribute("student");

%>

Name: <%=s.getName()%> <br>
Email: <%=s.getEmail()%> <br>
Course: <%=s.getCourse()%>

</body>

</html>