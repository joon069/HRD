<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@include file="db.jsp" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<link href="style.css" rel="stylesheet">
<title>Insert title here</title>
</head>
<body>

<jsp:include page="header.jsp"></jsp:include>
<section>
<h2>롯데자이언츠 선수 목록</h2>
<form style="text_align: center; justify-content: center; align-items: center; display:flex; " >
	<table border="1">
		<tr>
			<td>코치번호</td>
			<td>코치이름</td>
			<td>코치포지션</td>
			<td>관리선수</td>
			<td>관리선수연봉합계</td>
			<td>관리선수평균연봉</td>
			<td>관리선수최대연봉</td>
			<td>관리선수최소연봉</td>
			
		</tr>
		
		<%
			
				
			String sql = "select C.cid, C.cname, C.cposition, count(*), sum(M.PCOST), avg(M.PCOST), max(M.PCOST), min(M.PCOST) from giants_coach C join giants_money M on (C.cid=M.cid) group by (C.cid, C.cname, C.cposition) order by count(*) desc";
			PreparedStatement pstmt = con.prepareStatement(sql);
			ResultSet rs = pstmt.executeQuery(sql);
			
				while(rs.next()) {
					
					%>
						<tr>
							<td><%=rs.getString(1) %></td>
							<td><%=rs.getString(2) %></td>
							<td><%=rs.getString(3) %></td>
							<td><%=rs.getString(4) %>명</td>
							<td><%=rs.getString(5) %></td>
							<td><%=rs.getString(6) %></td>
							<td><%=rs.getString(7) %></td>
							<td><%=rs.getString(8) %></td>
							
						</tr>
					<%
				
				
			}
		%>
	</table>
</form>

</section>
<jsp:include page="footer.jsp"></jsp:include>

</body>
</html>