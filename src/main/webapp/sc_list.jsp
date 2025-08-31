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

body {
	overflow: hidden;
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
		<h3>성적현황</h3>
		<div class="cen">
			<table border="1">
				<tr>
					<th>학번</th>
					<th>성명</th>
					<th>교과목</th>
					<th>교과목코드</th>
					<th>담당교수</th>
					<th>중간</th>
					<th>기말</th>
					<th>출석</th>
					<th>레포트</th>
					<th>기타</th>
					<th>평균</th>
					<th>총점</th>
					<th>학점</th>
				</tr>
				<%
				try {
					String sql = "SELECT st.stuid, st.sname, su.subname, su.subcode, su.proname, sc.midcore, sc.finalscroe, sc.attend, sc.report, sc.etc "
					+ "FROM TBL_STUDENT_202210 st " + "JOIN TBL_SCORE_202210 sc " + "ON st.stuid = sc.sid "
					+ "JOIN TBL_SUBJECT_202210 su " + "ON sc.subcode = su.subcode " + "order by  st.sname ASC";
					PreparedStatement pstmt = con.prepareStatement(sql);
					//pstmt.executeUpdate(); //sql을 보내기만 할 때. ex) insert Udate delete
					ResultSet rs = pstmt.executeQuery(); //Resultset과 executeQ는 sql을 보내고 그 sql의 값을 가져와야 할때.ex)select

					while (rs.next()) {

						//여기다 java로 하는 방법

						String stuid = rs.getString("stuid");
						String sname = rs.getString("sname");
						String subname = rs.getString("subname");
						String subcode = rs.getString("subcode");
						String proname = rs.getString("proname");
						int midcore = rs.getInt("midcore");
						int finalscroe = rs.getInt("finalscroe");
						int attend = rs.getInt("attend");
						int report = rs.getInt("report");
						int etc = rs.getInt("etc");

						int avg = (midcore + finalscroe + attend + report + etc) / 5;

						double sum = midcore * 0.3 + finalscroe * 0.3 + attend * 0.2 + report * 0.1 + etc * 0.1;
						String csum = "";
						if (sum >= 95) {
					csum = "A+";
						} else if (sum >= 90) {
					csum = "A";
						} else if (sum >= 85) {
					csum = "B+";
						} else if (sum >= 80) {
					csum = "B";
						} else if (sum >= 75) {
					csum = "C+";
						} else if (sum >= 70) {
					csum = "C";
						} else if (sum >= 65) {
					csum = "D+";
						} else if (sum >= 60) {
					csum = "D";
						} else {
					csum = "F";
						}
				%>
				<tr>
					<td><%=stuid%></td>
					<td><%=sname%></td>
					<td><%=subname%></td>
					<td><%=subcode%></td>
					<td><%=proname%></td>
					<td><%=midcore%></td>
					<td><%=finalscroe%></td>
					<td><%=attend%></td>
					<td><%=report%></td>
					<td><%=etc%></td>
					<td><%=avg%></td>
					<td><%=sum%></td>
					<td><%=csum%></td>
				</tr>
				<%
				}

				} catch (Exception e) {
				e.printStackTrace();
				}
				%>
			</table>
		</div>

	</section>
	<jsp:include page="footer.jsp"></jsp:include>
</body>
</html>