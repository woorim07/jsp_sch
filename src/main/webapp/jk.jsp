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
		<h3>과목별 성적 조회</h3>

		<form action="jk.jsp">

			<table border="1" style="margin-bottom: 50px">
				<tr>
					<th>과목코드</th>
					<td><input type="text" name="subcode"> <input
						type="submit" value="조회"></td>
				</tr>
			</table>
		</form>


		<table border="1">
			<tr>
				<th>학번</th>
				<th>성명</th>
				<th>학과</th>
				<th>과목</th>
				<th>중간</th>
				<th>기말</th>
				<th>출석</th>
				<th>레포트</th>
				<th>기타</th>
				<th>총점</th>
				<th>학점</th>
			</tr>
			<%
			String subcode = request.getParameter("subcode");
			try {
				String sql = "SELECT st.stuid, st.sname,st.dpt_name, su.subname, sc.midcore, sc.finalscroe, sc.attend, sc.report, sc.etc "
				+ "FROM TBL_STUDENT_202210 st " + "JOIN TBL_SCORE_202210 sc " + "ON st.stuid = sc.sid "
				+ "JOIN TBL_SUBJECT_202210 su " + "ON sc.subcode = su.subcode and su.subcode = ? "
				+ "order by  st.sname ASC";
				PreparedStatement pstmt = con.prepareStatement(sql);
				pstmt.setString(1, subcode);
				ResultSet rs = pstmt.executeQuery();

				while (rs.next()) {

					//여기다 java로 하는 방법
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
				<td><%=rs.getString(1)%></td>
				<td><%=rs.getString(2)%></td>
				<td><%=rs.getString(3)%></td>
				<td><%=rs.getString(4)%></td>
				<td><%=rs.getString(5)%></td>
				<td><%=rs.getString(6)%></td>
				<td><%=rs.getString(7)%></td>
				<td><%=rs.getString(8)%></td>
				<td><%=rs.getString(9)%></td>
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
	</section>
	<jsp:include page="footer.jsp"></jsp:include>
</body>
</html>