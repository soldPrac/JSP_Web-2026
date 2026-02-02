<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>ProductLogin</title>
<link rel="stylesheet" type= "text/css" href="../CSS/formcss.css" />
</head>
<body>
	<div align="center">
		<h2>로그인</h2>
		<form method="POST" action="selectProduct.jsp">
			<label>사용자 이름:</label> 
			<input type="text" name="username" placeholder="이름을 입력하세요" required /> <br> <br>
			<label>비밀번호:</label> 
			<input type="password" name="userpassword"/>  <br>
			<input type="submit" value="로그인" />
		</form>
		<button>회원가입</button>
	</div>
</body>
</html>