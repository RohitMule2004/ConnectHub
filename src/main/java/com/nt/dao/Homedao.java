package com.nt.dao;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.dao.EmptyResultDataAccessException;
import org.springframework.jdbc.core.BeanPropertyRowMapper;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import com.nt.entity.Users;

@Repository
public class Homedao {

	@Autowired
	private JdbcTemplate jdbcTemplate;
	// first add the dependancy , configuration in spring-servlet
	
	public void userRegister(Users u) {
		 String sql = "INSERT INTO users "
                 + "(full_name, username, email, password_hash) "
                 + "VALUES (?, ?, ?, ?)";

      Object[] argsObjects = {
          u.getFullname(),
          u.getUsername(),
          u.getEmail(),
          u.getPasswordHash()
      };

     int result =  jdbcTemplate.update(sql, argsObjects);

     if(result>1) {
    	 
    	 System.out.println("data added succesfully");
     }
    	 
}
	
	
//	 to get the email
	public Users findByEmail(String email) {

        String sql = "SELECT * FROM users WHERE email = ?";

        try {
	        //return jdbcTemplate.queryForObject(sql, new EmployeeMapper(), empid);

           /*
        	 return jdbcTemplate.queryForObject(
                     sql,
                     new UserMapper(),
                     email
                     
*/          return jdbcTemplate.queryForObject(
        	sql,
        	new BeanPropertyRowMapper<>(Users.class),
        	email);

        } catch (EmptyResultDataAccessException e) {

            return null;
        }
    }
}





















/* return jdbcTemplate.queryForObject(
sql,
new BeanPropertyRowMapper<>(Users.class),
email*/