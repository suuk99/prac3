<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Connection"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="prac.DB"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>고객조회</title>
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
	.width200 {
		width: 200px;
	}
	.center {
		text-align: center;
	}
</style>
</head>
<body>
<%@include file="header.jsp" %>
<section>
	<h2>고객조회</h2>
	<table border="1">
		<tr>
			<th class="width200">고객번호</th>
			<th class="width200">고객명</th>
			<th class="width200">고객생년월일</th>
			<th class="width200">성별</th>
			<th class="width200">전화번호</th>
			<th class="width200">지역</th>
		</tr>
<%
	request.setCharacterEncoding("utf-8");
	Connection conn = null;
	PreparedStatement pstmt = null;
	ResultSet rs = null;
	String p_gender = "";
	String p_city = "";
	
	try {
		conn = DB.getConnection();
		String sql = "SELECT * FROM tbl_cust_01";
		pstmt = conn.prepareStatement(sql);
		rs = pstmt.executeQuery();
		
		while (rs.next()) {
			String p_bday = rs.getString("p_bday");
			int p_year = Integer.parseInt(p_bday.substring(0,4));
			int age = 2026 - p_year;
			
			p_gender = rs.getString("p_gender");
			if (p_gender.equals("M")) {
				p_gender = "남";
			}
			if (p_gender.equals("F")) {
				p_gender = "여";
			}
			
			p_city = rs.getString("p_city");
			if (p_city.equals("10")) {
				p_city = "서울";
			}
			if (p_city.equals("20")) {
				p_city = "경기";
			}
			if (p_city.equals("30")) {
				p_city = "강원";
			}
			if (p_city.equals("40")) {
				p_city = "대구";
			}
%>
		<tr>
			<td class="center"><%= rs.getString("p_no") %></td>
			<td class="center"><%= rs.getString("p_name") %></td>
			<td class="center"><%= p_bday.substring(0,4) + "년" + p_bday.substring(4,6) + "월" + p_bday.substring(6,8) + "일" + "(" + age + ")" %></td>
			<td class="center"><%= p_gender %></td>
			<td class="center"><%= rs.getString("p_tel1")+"-"+rs.getString("p_tel2")+"-"+rs.getString("p_tel3") %></td>
			<td class="center"><%= p_city %></td>
		</tr>
<%
		}
	} catch(Exception e) {
		e.printStackTrace();
	}
%>
	</table>
</section>
<%@include file="footer.jsp" %>
</body>
</html>