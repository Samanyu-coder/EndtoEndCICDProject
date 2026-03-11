package com.student.servlet;

import java.io.IOException;

import jakarta.servlet.*;
import jakarta.servlet.http.*;

import com.student.model.Student;

public class StudentServlet extends HttpServlet {

protected void doPost(HttpServletRequest request,
HttpServletResponse response)
throws ServletException, IOException {

String name=request.getParameter("name");
String email=request.getParameter("email");
String course=request.getParameter("course");

Student student=new Student(name,email,course);

request.setAttribute("student",student);

RequestDispatcher rd=request.getRequestDispatcher("success.jsp");
rd.forward(request,response);

}

}