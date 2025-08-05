function DoTransaction(data) {

    //if ($('#ddlDestinationUserE').length === 1) {
    //    var frm = data['FormData']['SAPPOG'];

    //    if (frm.DestinationUserE == '') {
    //        alert(validateMsg01);
    //        return false;
    //    }
    //}

    return TOPCO.doTransaction("sapPOG", "DoTransaction", data, function (result) {
        debugger
        for (const [key, value] of Object.entries(result)) {
            if (!TOPCO.IsNullOrEmpty(value)) TOPCO.setFormValue('SAPPOG', key, value);
        }
    });
}

function RecedeTXN(isToApply) {
    isToApply = isToApply === false ? false : true;
    var url = '../../Handlers/sapPOG.ashx?method=RecedeTXN';
    var postData = {
        CoCode: agent.FormTablesByName.APP_EFORM_COMMON.Rows[0].Cocode,
        Forminstid: agent.FormTablesByName.APP_EFORM_COMMON.Rows[0].FormInstID,
        IsToApply: isToApply
    };
    var data = TOPCO.ajax(url, postData);

    try {
        return data['success'] === true;
    } catch (e) {
        TOPCO.log(TOPCO.LogLevel.Warning, '表單退件同步更新ERP狀況失敗:' + JSON.stringify(e) + JSON.stringify(postData));
        return false;
    }
}

function FinishHandle(taskid) {

    var url = '../../Handlers/sapPOG.ashx?method=FinishHandle';
    var formData = agent.FormTablesByName.SAPPOG.Rows[0];
    var data = TOPCO.ajax(url, formData);

    try {
        return data['success'] === true;
    } catch (e) {
        TOPCO.log(TOPCO.LogLevel.Warning, '表單歸檔同步更新ERP狀況失敗:' + JSON.stringify(e) + JSON.stringify(formData));
        return false;
    }
}