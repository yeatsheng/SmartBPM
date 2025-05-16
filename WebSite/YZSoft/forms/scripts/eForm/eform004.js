function applyDoTransaction(data) {

    TOPCO.tempData = data;

    if (!validation(data)) return false;

    

    return true;
}
function validation(data) {
    var msg = '';
    

    if (msg != '') alert(msg);

    return msg == '';
}

function ProjectValueChange(val, e, target) {
    var smempdata = TOPCO.ajax('../../Handlers/eForm004.ashx?method=getSmemp&ProjNo=' + val);
    if (smempdata.length === 0) return;
    $(target).parent().find('#lblSmempname span').text(smempdata[0].EMPNAMEC);
    $(target).parent().find('#hidSmempno input').val(smempdata[0].EMPNO);
    var pmempdata = TOPCO.ajax('../../Handlers/eForm004.ashx?method=getPmemp&ProjNo=' + val);
    if (pmempdata.length === 0) retun;
    $(target).parent().parent().find('#lblPmempname span').text(pmempdata[0].EMPNAMEC);
    $(target).parent().parent().find('#hidPmempno input').val(pmempdata[0].EMPNO);
    return false;
}
function ReplaceEmpValueChange(val, e, target) {
    if (val === YZSoft.LoginUser.Account)
        return true;
    else return false;
}