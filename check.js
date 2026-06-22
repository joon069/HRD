function modify()
{
        if(!frm.pname.value)
        {
                alert("선수의 이름이 입력되지 않았습니다.");
                frm.pname.focus();
                return false;
        }
        if(!frm.pposition.value)
        {
                alert("선수의 포지션이 선택 되지 않았습니다.");
                frm.pposition.focus();
                return false;
        }
        if(!frm.pdate.value)
        {
                alert("선수의 등록일이 입력되지 않았습니다.");
                frm.pdate.focus();
                return false;
        }
        if(!frm.pgrade.value)
        {
                alert("선수의 등급이 선택 되지 않았습니다.");
                frm.pgrade.focus();
                return false;
        }
        alert("선수수정이 완료되었습니다.");
        return true;
}
function doon(){
	alert("선수등록이 완료되었습니다.");
	return true;
}

function resettt()
{
        alert("정보를 지우고 처음부터 다시 입력합니다");
        window.location = 'list.jsp';
}
function resett()
{
        alert("?뺣뺣낫낫瑜瑜?吏吏?곌곌퀬퀬 泥泥섏섏쓬쓬遺遺???ㅼㅼ떆떆 ?낅낅젰젰?⑸⑸땲땲?");
        document.frm.reset();
}