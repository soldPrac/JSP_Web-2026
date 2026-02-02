<%@page import="model.MemberDAO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>Insert title here</title>
<link rel="stylesheet" type="text/css" href="../CSS/member.css" />
</head>
<body>
<%
	String id = request.getParameter("id");
%>

	<center>
		<h2>회원 정보 삭제하기</h2>
		<form action="MemberDeleteProc.jsp" method="get">
			<table width="400" border="1">
				<tr height="40">
					<td align="center" width="150">아이디</td>
					<td width="250"><%=id %></td>
				</tr>
				
				<tr height="40">
					<td align="center" width="150">비밀번호</td>
					<td width="250">
						<input type="password" name="pass1" placeholder="비밀번호 확인"/>
					</td>
				</tr>
				
				
				<tr height="40">
					<td align="center" colspan="2">
						<!-- form 안에 있는 id(수정불가)를 가져가고 싶을때는 이렇게 -->
						<!-- 데이터베이스에서 가져온 id 숨겨서 보내기 -->
						<input type="hidden" name="id" value="<%=id%>"/>
						<input type="submit" value="삭제완료"/>
						<p></p>
						<!-- onclick="location.href='MemberList.jsp'" 지정한 특정 페이지로 넘어감 -->
						<input type="button" value="전체회원보기" onclick="location.href='MemberList.jsp'"/>
					</td>
				</tr>
			</table>
		</form>
	</center>
</body>
</html>