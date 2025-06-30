package com.user;

import utility.EventDBUtil;
import model.Event;
import utility.DBUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.sql.SQLException;
import java.util.List;

@WebServlet("/event")
public class EventServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private EventDBUtil eventDAO;

    @Override
    public void init() throws ServletException {
        Connection connection = DBUtil.getConnection();
		eventDAO = new EventDBUtil(connection);
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");

        try {
            if (action == null) {
                List<Event> events = eventDAO.getAllEvents();
                request.setAttribute("events", events);
                request.getRequestDispatcher("viewEvents.jsp").forward(request, response);
            } else if (action.equals("edit")) {
                int id = Integer.parseInt(request.getParameter("id"));
                Event event = eventDAO.getEventById(id);
                request.setAttribute("event", event);
                request.getRequestDispatcher("editEvent.jsp").forward(request, response);
            } else if (action.equals("delete")) {
                int id = Integer.parseInt(request.getParameter("id"));
                eventDAO.deleteEvent(id);
                response.sendRedirect("event");
            }
        } catch (SQLException e) {
            throw new ServletException("Database error", e);
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");

        try {
            if (action.equals("create")) {
                Event event = new Event();
                event.setTitle(request.getParameter("title"));
                event.setDescription(request.getParameter("description"));
                event.setLocation(request.getParameter("location"));
                event.setCategory(request.getParameter("category"));
                event.setOgName(request.getParameter("ogName"));
                event.setOgEmail(request.getParameter("ogEmail"));
                event.setOgContact(request.getParameter("ogContact"));
                event.setBudget(request.getParameter("budget"));
                event.setAudience(request.getParameter("audience"));
                event.setGoals(request.getParameter("goals"));

                eventDAO.createEvent(event);
                response.sendRedirect("event");
            } else if (action.equals("update")) {
                int id = Integer.parseInt(request.getParameter("id"));
                Event event = new Event();
                event.setId(id);
                event.setTitle(request.getParameter("title"));
                event.setDescription(request.getParameter("description"));
                event.setLocation(request.getParameter("location"));
                event.setCategory(request.getParameter("category"));
                event.setOgName(request.getParameter("ogName"));
                event.setOgEmail(request.getParameter("ogEmail"));
                event.setOgContact(request.getParameter("ogContact"));
                event.setBudget(request.getParameter("budget"));
                event.setAudience(request.getParameter("audience"));
                event.setGoals(request.getParameter("goals"));

                eventDAO.updateEvent(event);
                response.sendRedirect("event");
            }
        } catch (SQLException e) {
            throw new ServletException("Database error", e);
        }
    }
}
