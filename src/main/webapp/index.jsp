<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>index</title>
<style>
*{
	margin: 0;
	padding: 0;
}

section{
background-color: #dddd;
height: calc(100vh - 130px);
width: 100%;
}
section h3{
	text-align: center;
	padding: 10px;
}
p{
padding: 10px;
}
</style>
</head>
<body>
<jsp:include page="header.jsp"></jsp:include>
<jsp:include page="nav.jsp"></jsp:include>
	<section>
	<h3>과정평가형 자격 CBQ</h3>
	<p>국가직무능력표준(NCS:National Competency Standards)으로 설계된 교육훈련과정을 충실히 이수한 후,내부/외부 평가를 거쳐 일정 합격기준을 충족하는 교육훈련생에게 국가기술자격을 부여하는 제도<br>
	산업현장 중심의 교육평가 더 커지는 능력!<br>
	알고 있는 것에 할 수 있는 것을 더하는<br>
	과정 평가형 자격은<br>
	현장 중심형 인재육성을 지원합니다.
	</p>
	</section>
	<jsp:include page="footer.jsp"></jsp:include>
</body>
</html>