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
<title>접종이력조회</title>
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
	<h2>접종이력조회</h2>
	<table border="1">
		<tr>
			<th class="width220">예방접종이력번호</th>
			<th class="width120">고객번호</th>
			<th class="width120">고객명</th>
			<th class="width120">백신코드</th>
			<th class="width180">백신주사명</th>
			<th class="width180">접종일자</th>
		</tr>
<%
	request.setCharacterEncoding("utf-8");
	Connection conn = null;
	PreparedStatement pstmt = null;
	ResultSet rs = null;
	
	String p_seno = "";
	
	try {
		conn = DB.getConnection();
		String sql = "SELECT o.p_seno, o.p_no, c.p_name, o.i_code, i.i_name, o.p_date " + 
					"FROM tbl_cust_01 AS c " + 
					"INNER JOIN tbl_order_01 AS o " + 
					"ON c.p_no = o.p_no " + 
					"INNER JOIN tbl_injection_01 AS i " +
					"ON o.i_code = i.i_code " +
					"ORDER BY o.p_no, o.i_code";
		pstmt = conn.prepareStatement(sql);
		rs = pstmt.executeQuery();
		
		while (rs.next()) {
			p_seno = rs.getString("p_seno");
%>
		<tr>
			<td class="center"><%= p_seno.substring(0,4) + "-" + p_seno.substring(4,8) %></td>
			<td class="center"><%= rs.getString("p_no") %></td>
			<td class="center"><%= rs.getString("p_name") %></td>
			<td class="center"><%= rs.getString("i_code") %></td>
			<td class="center"><%= rs.getString("i_name") %></td>
			<td class="center"><%= rs.getString("p_date") %></td>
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