<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ include file="db.jsp"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>123</title>

<style>
* {
	margin: 0;
	padding: 0;
}

section {
	background-color: #dddd;
	height: calc(100vh - 250px);
	width: 100%;
	display: flex;
	flex-direction: column;
	align-items: center;
}

section h3 {
	text-align: center;
	padding: 10px;
}
</style>
</head>
<body>
	<jsp:include page="header.jsp"></jsp:include>
	<jsp:include page="nav.jsp"></jsp:include>
	<section>
		<h3>학생정보현황</h3>
		<table border="1">
			<tr>
				<th>학번</th>
				<th>이름</th>
				<th>주민번호</th>
				<th>학과명</th>
				<th>성별</th>
				<th>전화번호</th>
				<th>이메일</th>
			</tr>
			<%
			try{
				String sql = "select * from TBL_STUDENT_202210";
				PreparedStatement pstmt = con.prepareStatement(sql);
				//pstmt.executeUpdate(); //sql을 보내기만 할 때. ex) insert Udate delete
				ResultSet rs = pstmt.executeQuery(); //Resultset과 executeQ는 sql을 보내고 그 sql의 값을 가져와야 할때.ex)select

				while (rs.next()) {
					String stuid = rs.getString("stuid");
					String sname = rs.getString("sname");
					String jumin = rs.getString("jumin");
					String dpt_name = rs.getString("dpt_name");
					String phone = rs.getString("phone");
					String email = rs.getString("email");
					
					
					System.out.println(stuid);
					System.out.println(sname);
					System.out.println(jumin);
					System.out.println(dpt_name);
					System.out.println(phone);
					System.out.println(email);
					
					
					%>
					<tr>
						<td><%=stuid %></td>
						<td><%=sname %></td>
						<td><%=jumin %></td>
						<td><%=dpt_name %></td>
						<td><%= %></td>
						<td><%=phone %></td>
						<td><%=email %></td>
					</tr>
					<%
				}	
				
			}catch(Exception e){
				//e.printStackTrace();
			}
			
			%>
		</table>
	</section>
	<jsp:include page="footer.jsp"></jsp:include>
</body>
</html>