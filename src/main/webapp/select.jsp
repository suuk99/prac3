<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.Connection"%>
<%@page import="prac.DB"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>백신별접종건수</title>
<style>
	section {
		background: ghostwhite;
		height: 600px;
		padding: 40px;
	}
	section h2 {
		text-align: center;
	}
	table {
		margin-left: auto;
		margin-right: auto;
	}
	.width120 {
		width: 120px;
	}
	.width180 {
		width: 180px;
	}
	.width220 {
		width: 220px;
	}
	.center{
		text-align: center;
	}
</style>
</head>
<body>
<%@include file="header.jsp" %>
<section>
	<h2>백신별접종건수</h2>
	<table border="1">
		<tr>
			<th class="width120">백신코드</th>
			<th class="width180">백신주사명</th>
			<th class="width220">백신별총건수</th>
		</tr>
<%
	request.setCharacterEncoding("utf-8");
	Connection conn = null;
	PreparedStatement pstmt = null;
	ResultSet rs = null;
	
	try {
		conn = DB.getConnection();
		String sql = "SELECT o.i_code, i.i_name, COUNT(o.i_code) AS total " + 
					"FROM tbl_order_01 AS o " + 
					"INNER JOIN tbl_injection_01 AS i " + 
					"ON o.i_code = i.i_code " + 
					"GROUP BY o.i_code";
		pstmt = conn.prepareStatement(sql);
		rs = pstmt.executeQuery();
		while (rs.next()) {
			
%>
		<tr>
			<td class="center"><%= rs.getString("i_code") %></td>
			<td class="center"><%= rs.getString("i_name") %></td>
			<td class="center"><%= rs.getString("total") %></td>
		</tr>
<% 
		}
	} catch (Exception e) {
		e.printStackTrace();
	}
%>
	</table>
</section>
<%@include file="footer.jsp" %>
</body>
</html>