function DoTransaction(data) {
    debugger;
    return false;
}
function RecedeTXN(isToApply) {
    isToApply = isToApply === false ? false : true;
    var url = '../../Handlers/eFormPRG.ashx?method=RecedeTXN';
    var postData = {
        CoCode: agent.FormTablesByName.APP_EFORM_COMMON.Rows[0].Cocode,
        Forminstid: agent.FormTablesByName.APP_EFORM_COMMON.Rows[0].FormInstID,
        IsToApply: isToApply
    };
    var data = TOPCO.ajax(url, postData);
   
    return data.success === true;
}

function FinishHandle(taskid) {
    var url = '../../Handlers/eFormPRG.ashx?method=FinishHandle';
    var postData = {
        taskid: taskid
    };
    var data = TOPCO.ajax(url, postData);

    return data.success === true;
}