<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ include file="db.jsp" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>

<%
	String pid = request.getParameter("pid");
	String pname = request.getParameter("pname");
	String pposition = request.getParameter("pposition");
	String pdate = request.getParameter("pdate");
	String pgrade = request.getParameter("pgrade");
	
	System.out.println(pgrade);
	
	String sql = String.format("insert into giants_player values(%d, '%s', '%s', '%s', '%s')", Integer.parseInt(pid), pname, pposition, pdate, pgrade);
	
	PreparedStatement pstmt = con.prepareStatement(sql);
	
	pstmt.executeUpdate();
	
%>
<jsp:forward page="list.jsp"></jsp:forward>

</body>
</html>