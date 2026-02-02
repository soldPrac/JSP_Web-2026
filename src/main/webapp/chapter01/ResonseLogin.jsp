<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>ResonseLogin</title>
</head>
<body>
	<%
	//세션 정보 받아오기
	String id = (String) session.getAttribute("id"); //속성을 받아오기
	%>
	<h2><%=id%>님 환영합니다.
	</h2>
</body>
</html>