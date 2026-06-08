package dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.Timestamp;
import model.User;

public class UserDAO {
    private static final String DB_URL = "jdbc:mysql://localhost:3306/CourtBookingDB";
    private static final String DB_USER = "root";
    private static final String DB_PASSWORD = "tung1805";

    public boolean registerUser(User user) {
        String sql = "INSERT INTO users (role_id, email, phone_number, password_hash, full_name, status, created_at, updated_at) "
                   + "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
                   
        boolean isSuccess = false;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            
            try (Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);
                 PreparedStatement stmt = conn.prepareStatement(sql)) {
                
                // Mặc định cho User mới
                int roleId = 4; 
                String status = "ACTIVE"; 
                Timestamp currentTime = new Timestamp(System.currentTimeMillis());

                stmt.setInt(1, roleId);
                stmt.setString(2, user.getEmail());
                stmt.setString(3, user.getPhoneNumber());
                stmt.setString(4, user.getPassword());
                stmt.setString(5, user.getFullName());
                stmt.setString(6, status);
                stmt.setTimestamp(7, currentTime);
                stmt.setTimestamp(8, currentTime);

                int rowsInserted = stmt.executeUpdate();
                if (rowsInserted > 0) {
                    isSuccess = true;
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return isSuccess;
    }
}
