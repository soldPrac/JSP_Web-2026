<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@page import="java.util.ArrayList"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>Tweet</title>
<link rel="stylesheet" type= "text/css" href="../CSS/twitter.css" />
</head>
<body>
	<%
	request.setCharacterEncoding("utf-8");/*한글 깨짐 방지 */
	
	//로그인 정보 가져오기(session)
	String id = (String)session.getAttribute("id");
	//트윗 메세지 가져오기(request)
	String msg = request.getParameter("msg");
	
	//메세지 ArrayList의 msgs를 부름
	ArrayList<String> msgs = (ArrayList<String>)application.getAttribute("msgs");

	//msgs == null 일때 msgs 만들어서 applicatioin 영역에 저장
	if(msgs == null){
		msgs = new ArrayList<String>();
		application.setAttribute("msgs", msgs);
	}
	//신규 메세지 추가
	msgs.add(id + ": " + msg);
	
	response.sendRedirect("twitter_List.jsp");

	%>

</body>
</html>