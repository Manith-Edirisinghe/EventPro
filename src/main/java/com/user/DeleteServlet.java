package com.user;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import utility.UserDBUtil;

@WebServlet("/UserDeleteServlet")
public class DeleteServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String id = request.getParameter("uid");
		int convertedId = Integer.parseInt(id);
		
		if (UserDBUtil.deleteUser(convertedId)) {
			request.setAttribute("message", "User deleted successfully!");
			request.setAttribute("alertType", "success");
		} else {
			request.setAttribute("message", "Delete failed. Please try again.");
			request.setAttribute("alertType", "error");
		}
		
		RequestDispatcher dispatcher = request.getRequestDispatcher("/userList.jsp");
		dispatcher.forward(request, response);
	}
}



