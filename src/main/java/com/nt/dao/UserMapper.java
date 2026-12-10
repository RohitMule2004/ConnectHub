/*
 * package com.nt.dao;
 * 
 * import java.sql.ResultSet; import java.sql.SQLException;
 * 
 * import org.springframework.jdbc.core.RowMapper;
 * 
 * 
 * import com.nt.entity.Users;
 * 
 * public class UserMapper implements RowMapper<Users> {
 * 
 * @Override public Users mapRow(ResultSet rs, int rowNum) throws SQLException {
 * 
 * Users user = new Users();
 * 
 * user.setUserId(rs.getLong("user_id"));
 * user.setFullname(rs.getString("full_name"));
 * user.setUsername(rs.getString("username"));
 * user.setEmail(rs.getString("email"));
 * user.setPasswordHash(rs.getString("password_hash"));
 * user.setAccountStatus(rs.getString("account_status"));
 * user.setEmailVerified(rs.getBoolean("email_verified"));
 * user.setSearchable(rs.getBoolean("is_searchable"));
 * 
 * user.setCreatedAt(rs.getTimestamp("created_at").toLocalDateTime());
 * 
 * if (rs.getTimestamp("updated_at") != null) {
 * user.setUpdatedAt(rs.getTimestamp("updated_at").toLocalDateTime()); }
 * 
 * if (rs.getTimestamp("last_login_at") != null) {
 * user.setLastLoginAt(rs.getTimestamp("last_login_at").toLocalDateTime()); }
 * 
 * if (rs.getTimestamp("deleted_at") != null) {
 * user.setDeletedAt(rs.getTimestamp("deleted_at").toLocalDateTime()); }
 * 
 * return user; } }
 * 
 */