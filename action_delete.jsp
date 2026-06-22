<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@include file="db.jsp" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<%
	String pid = request.getParameter("pid");
	String sql = String.format("delete from giants_player where PID='%d'", Integer.parseInt(pid));
	
	PreparedStatement pstmt = con.prepareStatement(sql);
	pstmt.executeQuery();
	
	

%>

<jsp:forward page="list.jsp"></jsp:forward>
</body>
</html>

