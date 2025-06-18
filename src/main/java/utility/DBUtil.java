package utility;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBUtil {

	private static final String url = "jdbc:mysql://localhost:3306/EventManagment"; 
	private static final String username = "root";	// username
   	private static final String password = "Ghkkrj@453";	// password
   	private static Connection conn;
    
    	public static Connection getConnection() {
    		try {
    			Class.forName("com.mysql.jdbc.Driver");
            		conn = DriverManager.getConnection(url, username, password);
		} catch (ClassNotFoundException | SQLException e) {
			e.printStackTrace();
		}
    	
    		return conn;
    	}
	
}
