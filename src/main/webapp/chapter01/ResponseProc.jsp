<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>ResponseProc</title>
</head>
<body>
	<%
	//오라클에 저장된 데이터로 가설
	//JAVA 영역
	String dbid = "soldesk";
	String dbpass = "12345";

	//request객체 id, pass받아오기
	String id = request.getParameter("id");
	String pass = request.getParameter("pass");

	if (dbid.equals(id) && dbpass.equals(pass)) {
		//세션영역에 저장 (브라우저가 바뀌면 정보 없어짐)
		session.setAttribute("id", id); //key:value
		session.setAttribute("pass", pass); 
		response.sendRedirect("ResonseLogin.jsp"); //세션영역에 담아두면 리다이렉트여도 정보가 넘어감
	} else {
	%>
	<script>
		alert("아이디와 비밀번호가 일치하지 않습니다.")
		history.go(-1); /* 이전페이지로 돌아가기 */
	</script>
	<%
	}
	%>
</body>
</html>