package dbConnection;


import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.sql.Statement; 


public   class DBconnection {
public	static Connection conn;
	public static Connection giveConnection() throws ClassNotFoundException, SQLException {
		Class.forName("com.mysql.cj.jdbc.Driver");		
		System.out.println("Class Loaded And Registered");
		conn=DriverManager.getConnection("jdbc:mysql://localhost:3306/banking?user=root&password=tiger");
		System.out.println("Established Connection With Database Server");
		
		return conn;
	}
	public static Statement giveStatement() throws ClassNotFoundException, SQLException {
		Statement stmt=conn.createStatement();
		System.out.println("Platform Created");
return stmt;
	}

}
