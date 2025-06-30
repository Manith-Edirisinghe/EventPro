package utility;

import model.Event;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class EventDBUtil {
    private Connection connection;

    public EventDBUtil(Connection connection) {
        this.connection = connection;
    }

    // Create Event
    public void createEvent(Event event) throws SQLException {
        String sql = "INSERT INTO event (title, description, location, category, ogName, ogEmail, ogContact, budget, audience, goals) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        try (PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setString(1, event.getTitle());
            stmt.setString(2, event.getDescription());
            stmt.setString(3, event.getLocation());
            stmt.setString(4, event.getCategory());
            stmt.setString(5, event.getOgName());
            stmt.setString(6, event.getOgEmail());
            stmt.setString(7, event.getOgContact());
            stmt.setString(8, event.getBudget());
            stmt.setString(9, event.getAudience());
            stmt.setString(10, event.getGoals());
            stmt.executeUpdate();
        }
    }

    // Read all Events
    public List<Event> getAllEvents() throws SQLException {
        List<Event> events = new ArrayList<>();
        String sql = "SELECT * FROM event";
        try (Statement stmt = connection.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                Event event = new Event(
                    rs.getInt("id"),
                    rs.getString("title"),
                    rs.getString("description"),
                    rs.getString("location"),
                    rs.getString("category"),
                    rs.getString("ogName"),
                    rs.getString("ogEmail"),
                    rs.getString("ogContact"),
                    rs.getString("budget"),
                    rs.getString("audience"),
                    rs.getString("goals")
                );
                events.add(event);
            }
        }
        return events;
    }

    // Read Event by ID
    public Event getEventById(int id) throws SQLException {
        Event event = null;
        String sql = "SELECT * FROM event WHERE id = ?";
        try (PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setInt(1, id);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    event = new Event(
                        rs.getInt("id"),
                        rs.getString("title"),
                        rs.getString("description"),
                        rs.getString("location"),
                        rs.getString("category"),
                        rs.getString("ogName"),
                        rs.getString("ogEmail"),
                        rs.getString("ogContact"),
                        rs.getString("budget"),
                        rs.getString("audience"),
                        rs.getString("goals")
                    );
                }
            }
        }
        return event;
    }

    // Update Event
    public void updateEvent(Event event) throws SQLException {
        String sql = "UPDATE event SET title = ?, description = ?, location = ?, category = ?, ogName = ?, ogEmail = ?, ogContact = ?, budget = ?, audience = ?, goals = ? WHERE id = ?";
        try (PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setString(1, event.getTitle());
            stmt.setString(2, event.getDescription());
            stmt.setString(3, event.getLocation());
            stmt.setString(4, event.getCategory());
            stmt.setString(5, event.getOgName());
            stmt.setString(6, event.getOgEmail());
            stmt.setString(7, event.getOgContact());
            stmt.setString(8, event.getBudget());
            stmt.setString(9, event.getAudience());
            stmt.setString(10, event.getGoals());
            stmt.setInt(11, event.getId());
            stmt.executeUpdate();
        }
    }

    // Delete Event
    public void deleteEvent(int id) throws SQLException {
        String sql = "DELETE FROM event WHERE id = ?";
        try (PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setInt(1, id);
            stmt.executeUpdate();
        }
    }
}
