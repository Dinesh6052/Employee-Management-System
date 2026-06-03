package com.demo;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class AdminDAO {

    public static boolean registerAdmin(Admin admin) {
        boolean status = false;

        String sql = "INSERT INTO admin_details(admin_name, email, password, mobile, role) VALUES (?, ?, ?, ?, ?)";

        try (
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql)
        ) {
            ps.setString(1, admin.getAdminName());
            ps.setString(2, admin.getEmail());
            ps.setString(3, admin.getPassword());
            ps.setString(4, admin.getMobile());
            ps.setString(5, admin.getRole());

            int i = ps.executeUpdate();
            if (i > 0) {
                status = true;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }

    public static boolean checkEmailExists(String email) {
        boolean exists = false;

        String sql = "SELECT email FROM admin_details WHERE email = ?";

        try (
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql)
        ) {
            ps.setString(1, email);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    exists = true;
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return exists;
    }

    public static Admin login(String email, String password) {
        Admin admin = null;

        String sql = "SELECT * FROM admin_details WHERE email = ? AND password = ?";

        try (
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql)
        ) {
            ps.setString(1, email);
            ps.setString(2, password);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    admin = new Admin();
                    admin.setAdminId(rs.getInt("admin_id"));
                    admin.setAdminName(rs.getString("admin_name"));
                    admin.setEmail(rs.getString("email"));
                    admin.setPassword(rs.getString("password"));
                    admin.setMobile(rs.getString("mobile"));
                    admin.setRole(rs.getString("role"));
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return admin;
    }
    
    
    
    
    public static Admin getAdminById(int adminId) {
        Admin admin = null;

        String sql = "SELECT * FROM admin_details WHERE admin_id = ?";

        try (
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql)
        ) {
            ps.setInt(1, adminId);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    admin = new Admin();

                    admin.setAdminId(rs.getInt("admin_id"));
                    admin.setAdminName(rs.getString("admin_name"));
                    admin.setEmail(rs.getString("email"));
                    admin.setPassword(rs.getString("password"));
                    admin.setMobile(rs.getString("mobile"));
                    admin.setRole(rs.getString("role"));
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return admin;
    }

    public static boolean updateAdmin(Admin admin) {
        boolean status = false;

        String sql = "UPDATE admin_details SET admin_name=?, email=?, password=?, mobile=?, role=? WHERE admin_id=?";

        try (
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql)
        ) {
            ps.setString(1, admin.getAdminName());
            ps.setString(2, admin.getEmail());
            ps.setString(3, admin.getPassword());
            ps.setString(4, admin.getMobile());
            ps.setString(5, admin.getRole());
            ps.setInt(6, admin.getAdminId());

            int i = ps.executeUpdate();

            if (i > 0) {
                status = true;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }
    
    
    
     
}
