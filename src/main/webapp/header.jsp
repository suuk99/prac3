<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>header</title>
<style>
	body {
		margin: 0;
		padding: 0;
	}
	header {
		background: blue;
		padding: 10px;
		color: white;
		text-align: center;
	}
	nav {
		background: pink;
		padding: 0.1px;
	}
	ul li {
		list-style: none;
		display: inline-block;
	}
	ul li a {
		color: purple;
		margin-right: 40px;
		font-size: 1.1rem;
		font-weight: bold;
		text-decoration: none;
	}
</style>
</head>
<body>
	<header>
		<h1>예방접종 프로그램 ver 2020-04</h1>
	</header>
	<nav>
		<ul>
			<li><a href="list.jsp">고객조회</a></li>
			<li><a href="insert.jsp">예방접종등록</a></li>
			<li><a href="list1.jsp">접종이력조회</a></li>
			<li><a href="select.jsp">백신별접종건수</a></li>
			<li><a href="index.jsp">홈으로</a></li>
		</ul>
	</nav>
</body>
</html>