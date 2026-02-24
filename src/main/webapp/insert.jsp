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
<title>예방접종등록</title>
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
	.width400 {
		width: 400px;
	}
</style>
<script>
	function insert() {
		let p_seno = document.form.p_seno;
		let p_no = document.form.p_no;
		let i_code = document.form.i_code;
		let p_date = document.form.p_date;
		
		if (p_seno.value.length == 0) {
			alert("예방접종이력번호가 입력되지 않았습니다!");
			p_seno.focus();
			return;
		}
		if (p_no.value.length == 0) {
			alert("고객번호가 입력되지 않았습니다!");
			p_no.focus();
			return;
		}
		if (i_code.value.length == 0) {
			alert("백신코드가 입력되지 않았습니다!");
			i_code.focus();
			return;
		}
		if (p_date.value.length == 0) {
			alert("접종일자가 입력되지 않았습니다!");
			p_date.focus();
			return;
		}
		
		alert("예방접종등록 정보가 정삭적으로 등록되었습니다!");
		document.form.submit();
	}
</script>
</head>
<body>
<%@include file="header.jsp" %>
<%
	request.setCharacterEncoding("utf-8");
	Connection conn = null;
	PreparedStatement pstmt = null;
	ResultSet rs = null;
	
	try {
		conn = DB.getConnection();
		String sql = "INSERT INTO tbl_order_01 VALUES (?,?,?,?)";
		pstmt = conn.prepareStatement(sql);
		
		pstmt.setString(1, request.getParameter("p_seno"));
		pstmt.setString(2, request.getParameter("p_no"));
		pstmt.setString(3, request.getParameter("i_code"));
		pstmt.setString(4, request.getParameter("p_date"));
		
		pstmt.executeUpdate();
		response.sendRedirect("index.jsp");
	} catch (Exception e) {
		e.printStackTrace();
	}
%>
<section>
	<h2>예방접종등록</h2>
	<form method="post" name="form" action="insert.jsp">
	<table border="1">
		<tr>
			<th>예방접종이력번호</th>
			<td class="width400"><input type="text" name="p_seno"> 예)20200001</td>
		</tr>
		<tr>
			<th>고객번호</th>
			<td><input type="text" name="p_no"></td>
		</tr>
		<tr>
			<th>백신코드</th>
			<td><input type="text" name="i_code"></td>
		</tr>
		<tr>
			<th>접종일자</th>
			<td><input type="text" name="p_date"></td>
		</tr>
		<tr>
			<th colspan="2">
				<input type="button" value="예방접종등록" onclick="insert()">
				<input type="reset" value="다시쓰기">
			</th>
		</tr>
	</table>
	</form>
</section>
<%@include file="footer.jsp" %>
</body>
</html>