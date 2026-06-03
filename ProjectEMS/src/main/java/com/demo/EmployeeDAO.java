package com.demo;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

//import org.springframework.jdbc.core.JdbcTemplate;

public class EmployeeDAO {
	
//	 private JdbcTemplate temp;
//
//	    public void setTemplate(JdbcTemplate temp) {
//	        this.temp = temp;
//	    }

	public static int save(Employee e) {
	    int status = 0;

	    try {
	        Connection con = DBConnection.getConnection();

	        String sql = "INSERT INTO employee_details "
	                + "(photo, emp_name, age, email, password, mobile, gender, department, designation, salary, joining_date, country, state, city, village) "
	                + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

	        PreparedStatement ps = con.prepareStatement(sql);

	        ps.setString(1, e.getPhoto());
	        ps.setString(2, e.getEmpName());
	        ps.setInt(3, e.getAge());
	        ps.setString(4, e.getEmail());
	        ps.setString(5, e.getPassword());
	        ps.setString(6, e.getMobile());
	        ps.setString(7, e.getGender());
	        ps.setString(8, e.getDepartment());
	        ps.setString(9, e.getDesignation());
	        ps.setDouble(10, e.getSalary());
	        ps.setString(11, e.getJoiningDate());
	        ps.setString(12, e.getCountry());
	        ps.setString(13, e.getState());
	        ps.setString(14, e.getCity());
	        ps.setString(15, e.getVillage());

	        status = ps.executeUpdate();

	        con.close();

	    } catch (Exception ex) {
	        ex.printStackTrace();
	    }

	    return status;
	}

	public static List<Employee> getAllEmployees() {
	    List<Employee> list = new ArrayList<>();

	    String sql = "SELECT * FROM employee_details";

	    try (
	        Connection con = DBConnection.getConnection();
	        PreparedStatement ps = con.prepareStatement(sql);
	        ResultSet rs = ps.executeQuery()
	    ) {
	        while (rs.next()) {
	            Employee e = new Employee();

	            e.setEmpId(rs.getInt("emp_id"));
	            e.setPhoto(rs.getString("photo"));
	            e.setEmpName(rs.getString("emp_name"));
	            e.setAge(rs.getInt("age"));
	            e.setEmail(rs.getString("email"));
	            e.setPassword(rs.getString("password"));
	            e.setMobile(rs.getString("mobile"));
	            e.setGender(rs.getString("gender"));
	            e.setDepartment(rs.getString("department"));
	            e.setDesignation(rs.getString("designation"));
	            e.setSalary(rs.getDouble("salary"));
	            e.setJoiningDate(rs.getString("joining_date"));
	            e.setCountry(rs.getString("country"));
	            e.setState(rs.getString("state"));
	            e.setCity(rs.getString("city"));
	            e.setVillage(rs.getString("village"));

	            list.add(e);
	        }

	    } catch (Exception ex) {
	        ex.printStackTrace();
	    }

	    return list;
	}
	
	
	    public static Employee getEmployeeById(int id) {
	        Employee e = new Employee();

	        try {
	            Connection con = DBConnection.getConnection();

	            String sql = "SELECT * FROM employee_details WHERE emp_id=?";
	            PreparedStatement ps = con.prepareStatement(sql);

	            ps.setInt(1, id);

	            ResultSet rs = ps.executeQuery();

	            if (rs.next()) {
	                e.setEmpId(rs.getInt("emp_id"));
	                e.setPhoto(rs.getString("photo"));
	                e.setEmpName(rs.getString("emp_name"));
	                e.setAge(rs.getInt("age"));
	                e.setEmail(rs.getString("email"));
	                e.setPassword(rs.getString("password"));
	                e.setMobile(rs.getString("mobile"));
	                e.setGender(rs.getString("gender"));
	                e.setDepartment(rs.getString("department"));
	                e.setDesignation(rs.getString("designation"));
	                e.setSalary(rs.getDouble("salary"));
	                e.setJoiningDate(rs.getString("joining_date"));
	                e.setCountry(rs.getString("country"));
	                e.setState(rs.getString("state"));
	                e.setCity(rs.getString("city"));
	                e.setVillage(rs.getString("village"));
	            }

	            con.close();

	        } catch (Exception ex) {
	            ex.printStackTrace();
	        }

	        return e;
	    }

	    public static int update(Employee e) {
	        int status = 0;

	        try {
	            Connection con = DBConnection.getConnection();

	            String sql = "UPDATE employee_details SET photo=?, emp_name=?, age=?, email=?, password=?, mobile=?, gender=?, department=?, designation=?, salary=?, joining_date=?, country=?, state=?, city=?, village=? WHERE emp_id=?";

	            PreparedStatement ps = con.prepareStatement(sql);


		        ps.setString(1, e.getPhoto());
		        ps.setString(2, e.getEmpName());
		        ps.setInt(3, e.getAge());
		        ps.setString(4, e.getEmail());
		        ps.setString(5, e.getPassword());
		        ps.setString(6, e.getMobile());
		        ps.setString(7, e.getGender());
		        ps.setString(8, e.getDepartment());
		        ps.setString(9, e.getDesignation());
		        ps.setDouble(10, e.getSalary());
		        ps.setString(11, e.getJoiningDate());
		        ps.setString(12, e.getCountry());
		        ps.setString(13, e.getState());
		        ps.setString(14, e.getCity());
		        ps.setString(15, e.getVillage());
	            ps.setInt(16, e.getEmpId());

	            status = ps.executeUpdate();

	            con.close();

	        } catch (Exception ex) {
	            ex.printStackTrace();
	        }

	        return status;
	    }

	    public static int delete(int id) {
	        int status = 0;

	        try {
	            Connection con = DBConnection.getConnection();

	            String sql = "DELETE FROM employee_details WHERE emp_id=?";
	            PreparedStatement ps = con.prepareStatement(sql);

	            ps.setInt(1, id);

	            status = ps.executeUpdate();

	            con.close();

	        } catch (Exception ex) {
	            ex.printStackTrace();
	        }

	        return status;
	    }
	    
	    public static Employee login(String email, String password) {
	        Employee e = null;

	        try {
	            Connection con = DBConnection.getConnection();

	            String sql = "SELECT * FROM employee_details WHERE email=? AND password=?";
	            PreparedStatement ps = con.prepareStatement(sql);

	            ps.setString(1, email);
	            ps.setString(2, password);

	            ResultSet rs = ps.executeQuery();

	            if (rs.next()) {
	                e = new Employee();

	                e.setEmpId(rs.getInt("emp_id"));
	                e.setPhoto(rs.getString("photo"));
	                e.setEmpName(rs.getString("emp_name"));
	                e.setAge(rs.getInt("age"));
	                e.setEmail(rs.getString("email"));
	                e.setPassword(rs.getString("password"));
	                e.setMobile(rs.getString("mobile"));
	                e.setGender(rs.getString("gender"));
	                e.setDepartment(rs.getString("department"));
	                e.setDesignation(rs.getString("designation"));
	                e.setSalary(rs.getDouble("salary"));
	                e.setJoiningDate(rs.getString("joining_date"));
	                e.setCountry(rs.getString("country"));
	                e.setState(rs.getString("state"));
	                e.setCity(rs.getString("city"));
	                e.setVillage(rs.getString("village"));
	            }

	            con.close();

	        } catch (Exception ex) {
	            ex.printStackTrace();
	        }

	        return e;
	    }
	    
	    public static int updateEmployeeProfile(Employee e) {
	        int status = 0;

	        try {
	            Connection con = DBConnection.getConnection();

	            String sql = "UPDATE employee_details SET "
	                    + "photo=?, emp_name=?, age=?, email=?, password=?, mobile=?, gender=?, "
	                    + "country=?, state=?, city=?, village=? "
	                    + "WHERE emp_id=?";

	            PreparedStatement ps = con.prepareStatement(sql);

	            ps.setString(1, e.getPhoto());
	            ps.setString(2, e.getEmpName());
	            ps.setInt(3, e.getAge());
	            ps.setString(4, e.getEmail());
	            ps.setString(5, e.getPassword());
	            ps.setString(6, e.getMobile());
	            ps.setString(7, e.getGender());
	            ps.setString(8, e.getCountry());
	            ps.setString(9, e.getState());
	            ps.setString(10, e.getCity());
	            ps.setString(11, e.getVillage());
	            ps.setInt(12, e.getEmpId());

	            status = ps.executeUpdate();

	            con.close();

	        } catch (Exception ex) {
	            ex.printStackTrace();
	        }

	        return status;
	    }
	    
	    
	    public static Employee getEmployeeByEmail(String email) {
	        Employee e = null;

	        String sql = "SELECT * FROM employee_details WHERE email=?";

	        try (
	            Connection con = DBConnection.getConnection();
	            PreparedStatement ps = con.prepareStatement(sql)
	        ) {
	            ps.setString(1, email);

	            try (ResultSet rs = ps.executeQuery()) {
	                if (rs.next()) {
	                    e = new Employee();

	                    e.setEmpId(rs.getInt("emp_id"));
	                    e.setPhoto(rs.getString("photo"));
	                    e.setEmpName(rs.getString("emp_name"));
	                    e.setAge(rs.getInt("age"));
	                    e.setEmail(rs.getString("email"));
	                    e.setPassword(rs.getString("password"));
	                    e.setMobile(rs.getString("mobile"));
	                    e.setGender(rs.getString("gender"));
	                    e.setDepartment(rs.getString("department"));
	                    e.setDesignation(rs.getString("designation"));
	                    e.setSalary(rs.getDouble("salary"));
	                    e.setJoiningDate(rs.getString("joining_date"));
	                    e.setCountry(rs.getString("country"));
	                    e.setState(rs.getString("state"));
	                    e.setCity(rs.getString("city"));
	                    e.setVillage(rs.getString("village"));
	                }
	            }

	        } catch (Exception ex) {
	            ex.printStackTrace();
	        }

	        return e;
	    }
	    
	    
	    public static boolean emailExists(String email) {
	        boolean exists = false;

	        String sql = "SELECT 1 FROM employee_details WHERE email=? LIMIT 1";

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
	    
	    
	    public int getTotalDepartments() {
	        int count = 0;

	        try {
	            Connection con = DBConnection.getConnection();

	            String sql = "SELECT COUNT(DISTINCT department) FROM employee_details";
	            PreparedStatement ps = con.prepareStatement(sql);

	            ResultSet rs = ps.executeQuery();

	            if (rs.next()) {
	                count = rs.getInt(1);
	            }

	        } catch (Exception e) {
	            e.printStackTrace();
	        }

	        return count;
	    }

	    
	    public int getTotalEmployees() {
	        int count = 0;

	        try {
	            Connection con = DBConnection.getConnection();

	            String sql = "SELECT COUNT(*) FROM employee";
	            PreparedStatement ps = con.prepareStatement(sql);

	            ResultSet rs = ps.executeQuery();

	            if (rs.next()) {
	                count = rs.getInt(1);
	            }

	        } catch (Exception e) {
	            e.printStackTrace();
	        }

	        return count;
	    }
	    
	    
}
