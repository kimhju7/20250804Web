<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, javax.sql.*" %>
<%

%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>회원 목록 보기</title>
<style>
table ,th, td{
	border:3px solid #ccc;
	border-collapse : collapse;
}
th, td { padding:10px 20px;}
</style>
</head>
<body>
<h2>- 회원 목록 -</h2>
<%
String id = "root";
String url = "jdbc:mysql://localhost:3305/du08";
String pw = "1234";
Connection conn = null;
Statement stmt = null;
ResultSet rs = null;

String sql = "select * from member";
try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    conn = DriverManager.getConnection(url, id, pw);
    stmt = conn.createStatement();
    rs = stmt.executeQuery(sql);
%>
<table>
<% 
	while(rs.next()) {
		String kname = rs.getString("kname");
		String addr = rs.getString("addr");
		String email = rs.getString("email");
		String phone = rs.getString("phone");
%>
	<tr>
	<td><%=kname %></td>
	<td><%=addr %></td>
	<td><%=email %></td>
	<td><%=phone %></td>
	</tr>
<%
	}
	
%>
</table>
<%
} catch (SQLException e) {
    out.println("데이터베이스 오류: " + e.getMessage());
} catch (ClassNotFoundException e) {
    out.println("드라이버를 찾을 수 없습니다: " + e.getMessage());
} finally {
    try {
        if (stmt != null) stmt.close();
        if (conn != null) conn.close();
    } catch (SQLException e) {
        out.println("리소스를 닫는 도중 오류 발생: " + e.getMessage());
    }
}
%>
</body>
</html>