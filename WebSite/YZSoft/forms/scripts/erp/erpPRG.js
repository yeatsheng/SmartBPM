function DoTransaction(data) {

    if ($('#ddlDestinationUserE').length === 1) {
        var frm = data['FormData']['ERPPRG'];

        if (frm.DestinationUserE == '') {
            alert(validateMsg01);
            return false;
        }
    }

    return TOPCO.doTransaction("erpPRG", "DoTransaction", data, function (result) {

        for (const [key, value] of Object.entries(result)) {
            if (!TOPCO.IsNullOrEmpty(value)) TOPCO.setFormValue('ERPPRG', key, value);
        }
    });
}
function RecedeTXN(isToApply) {
    isToApply = isToApply === false ? false : true;
    var url = '../../Handlers/erpPRG.ashx?method=RecedeTXN';
    var postData = {
        CoCode: agent.FormTablesByName.APP_EFORM_COMMON.Rows[0].Cocode,
        Forminstid: agent.FormTablesByName.APP_EFORM_COMMON.Rows[0].FormInstID,
        IsToApply: isToApply
    };
    var data = TOPCO.ajax(url, postData);

    return data.success === true;
}

function FinishHandle(taskid) {

    var url = '../../Handlers/erpPRG.ashx?method=FinishHandle';
    var formData = agent.FormTablesByName.ERPPRG.Rows[0];
    var data = TOPCO.ajax(url, formData);

    return data.success === true;
}