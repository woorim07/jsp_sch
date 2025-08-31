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
		<form name="frm">
			<h3>성적입력</h3>
			<table border="1">
				<tr>
					<th>학번</th>
					<td><input type="text" name="sid"></td>
				</tr>
				<tr>
					<th>교과코드</th>
					<td><select name="subcode">
					<option>A001-자바</option>
					<option>A002-C언어</option>
					<option>A003-데이터베이스</option>
					<option>A004-웹프로그래밍</option>
					<option>A005-영어</option>
					</select></td>
				</tr>
				<tr>
					<th>중간</th>
					<td><input type="text" name="midcore"></td>
				</tr>
				<tr>
					<th>기말</th>
					<td><input type="text" name="finalscroe"></td>
				</tr>
				<tr>
					<th>출석</th>
					<td><input type="text" name="attend"></td>
				</tr>
				<tr>
					<th>레포트</th>
					<td><input type="text" name="report"></td>
				</tr>
				<tr>
					<th>기타</th>
					<td><input type="text" name="etc"></td>
				</tr>
				<tr>
					<td colspan="2">
					<input type="submit" value="등록" name="join" style="	margin-left: 86px" onclick="return joinCheck()">
					<input type="button" value="취소" name="back" onclick="look()">
					</td>
				</tr>
			</table>
		</form>
	</section>
	<jsp:include page="footer.jsp"></jsp:include>
	<script type="text/javascript" src="check.js"></script>
</body>
</html>