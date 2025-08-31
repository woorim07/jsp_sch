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
	height: calc(100vh - 110px);
	width: 100%;
}

section h3 {
	text-align: center;
	padding: 10px;
}
.cen{
	display: flex;
	justify-content: center;
}

</style>
</head>
<body>
	<jsp:include page="header.jsp"></jsp:include>
	<jsp:include page="nav.jsp"></jsp:include>
	<section>
		<h3>학생정보현황</h3>
		<div class="cen">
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
					
					//여기다 java로 하는 방법
					
					String stuid = rs.getString("stuid");
					String sname = rs.getString("sname");
					String jumin = rs.getString("jumin");
					String dpt_name = rs.getString("dpt_name");
					String phone = rs.getString("phone");
					String email = rs.getString("email");
					
					
					
					//jumin.substring(시작 인덱스, 끝나는 인덱스); 0 1 2
					//jumin이라는 스트링를 시작 인데스 부터 끝나는 인데스 까지만 가져올거야
					String new_jumin = jumin.substring(0, 6) + "-" + jumin.substring(6); 
				
					String mg = jumin.substring(6,7);//문자열 취급
					if(mg.equals("3")){//자바에서 문자열을 비교할때는 equals를 사용한다
						mg = "남자";
					}else{
						mg = "여자";
					}
					
					
					System.out.println(mg);
					
					
					
					%>
					<tr>
						<td><%=stuid %></td>
						<td><%=sname %></td>
						<td><%=new_jumin %></td>
						<td><%=dpt_name %></td>
						<td><%=mg %></td>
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
		</div>
		
	</section>
	<jsp:include page="footer.jsp"></jsp:include>
</body>
</html>