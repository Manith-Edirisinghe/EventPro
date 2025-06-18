package com.user;

import java.io.IOException;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import utility.UserDBUtil;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    // Admin credentials
    private static final String unameA = "admin";
    private static final String upassA = "admin123";

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String uname = request.getParameter("uname");
        String passwd = request.getParameter("passwd");

        // For admin
        if (unameA.equals(uname) && upassA.equals(passwd)) {
            HttpSession session = request.getSession();
            session.setAttribute("role", "admin");
            session.setAttribute("uname", uname);
            session.setAttribute("message", "Login successful!");  // Setting success message
            RequestDispatcher dispatcher = request.getRequestDispatcher("/adminProfile.jsp");
            dispatcher.forward(request, response);
        }
        // For user
        else if (UserDBUtil.login(uname, passwd)) {
            HttpSession session = request.getSession();
            session.setAttribute("uname", uname);
            session.setAttribute("message", "Login successful!");  // Setting success message
            RequestDispatcher dispatcher = request.getRequestDispatcher("/index.jsp");
            dispatcher.forward(request, response);
        } else {
            // Handle invalid credentials
            request.setAttribute("errorMessage", "Invalid credentials. Please try again.");
            RequestDispatcher dispatcher = request.getRequestDispatcher("/login.jsp");
            dispatcher.forward(request, response);
        }
    }
}
