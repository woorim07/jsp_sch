function joinCheck() {
	if (document.frm.sid.value.length == 0) {
		document.frm.sid.focus();
		alert("학번이 입력되지 않았습니다!");

		return false;
	}	
	if (document.frm.midcore.value.length == 0 || isNaN(document.frm.midcore.value)) {
		document.frm.midcore.focus();
		alert("중간고사는 숫자가 아니거나 입력하지 않았습니다!");

		return false;
	}
	if (document.frm.finalscroe.value.length == 0 || isNaN(document.frm.finalscroe.value)) {
		document.frm.finalscroe.focus();
		alert("기말고사는 숫자가 아니거나 입력하지 않았습니다!");

		return false;
	}
	if (document.frm.attend.value.length == 0 || isNaN(document.frm.midcore.value)) {
		document.frm.attend.focus();
		alert("출석은 숫자가 아니거나 입력하지 않았습니다!");

		return false;
	}
	if (document.frm.report.value.length == 0 || isNaN(document.frm.attend.value)) {
		document.frm.report.focus();
		alert("레포트는 숫자가 아니거나 입력하지 않았습니다!");

		return false;
	}
	if (document.frm.etc.value.length == 0 || isNaN(document.frm.etc.value)) {
		document.frm.etc.focus();
		alert("기타는 숫자가 아니거나 입력하지 않았습니다!");

		return false;
	}

	success();

	return true;
}

function success() {
	alert("성적정보가 정상적으로 등록되었습니다!");
}

function look() {
	alert("모든 것을 초기화하고 다시");
	document.frm.sid.value ="";
	document.frm.midcore.value ="";
	document.frm.finalscroe.value ="";
	document.frm.attend.value ="";
	document.frm.report.value ="";
	document.frm.etc.value ="";
}