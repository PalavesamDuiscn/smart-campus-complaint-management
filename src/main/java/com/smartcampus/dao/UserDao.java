package com.smartcampus.dao;
import com.smartcampus.model.*; import com.smartcampus.util.Database; import java.sql.*; import java.util.*;
public class UserDao {
 public Optional<User> findByEmail(String email)throws SQLException{String q="SELECT * FROM users WHERE email=?";try(Connection c=Database.getConnection();PreparedStatement s=c.prepareStatement(q)){s.setString(1,email);try(ResultSet r=s.executeQuery()){return r.next()?Optional.of(map(r)):Optional.empty();}}}
 public void create(String name,String email,String hash)throws SQLException{try(Connection c=Database.getConnection();PreparedStatement s=c.prepareStatement("INSERT INTO users(name,email,password_hash,role) VALUES(?,?,?,'STUDENT')")){s.setString(1,name);s.setString(2,email);s.setString(3,hash);s.executeUpdate();}}
 private User map(ResultSet r)throws SQLException{return new User(r.getLong("id"),r.getString("name"),r.getString("email"),r.getString("password_hash"),Role.valueOf(r.getString("role")));}
}
