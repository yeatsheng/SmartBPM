function applyBPMReady() {
    var data = agent.FormTablesByName.APP_EFORM_COMMON.Rows[0];
    if (TOPCO.getUrlParams().did === undefined) {
        var url = '/WebERP2/post.Gate.wgx?plugin=Topco.WebGUI.WebERP.PJ.PJ_PU.PJ_PU007_E,Topco.WebGUI.WebERP&cocode=' + data.Cocode + '&FormInstSN=' + data.FormInstID + '&doc_type=' + data.DocType + '&sn=' + TOPCO.getUrlParams().pid;
        TOPCO.gotoWebGUI(url);
        return;
    }
    var params = {
        cocode: data.Cocode,
        forminstid: data.FormInstID,
        docType: data.DocType,
    };
    TOPCO.showLoading(true);

    $.ajax({
        type: 'Get',
        url: '../../Handlers/erpPJPSC.ashx?DateFormat=text&method=View',
        async: true,
        data: params,
        success: function (data) {
            var $target = $('div#divResult');
            $target.html('');
            $target.html($(TOPCO.convertToHTML(data)));
            TOPCO.showLoading(false);
            $('#divZone').removeClass('d-none');
        },
        error: function (jqXHR, textStatus, errorThrown) {
            console.log(errorThrown);
            TOPCO.log(TOPCO.LogLevel.Information, errorThrown);
            TOPCO.showLoading(false);
        }
    });
}
function DoTransaction(data) {
    return TOPCO.doTransaction("erpPJPSC", "DoTransaction", data, function (result) {
        for (const [key, value] of Object.entries(result)) {
            if (!TOPCO.IsNullOrEmpty(value)) TOPCO.setFormValue('ERPPJPSC', key, value);
        }
    });
}
function RecedeHandle() {    
    var url = '../../Handlers/erpPJPSC.ashx?method=RecedeHandle';
    var postData = {
        CoCode: agent.FormTablesByName.APP_EFORM_COMMON.Rows[0].Cocode,
        Forminstid: agent.FormTablesByName.APP_EFORM_COMMON.Rows[0].FormInstID,
        DocType: agent.FormTablesByName.APP_EFORM_COMMON.Rows[0].DocType
    };
    var data = TOPCO.ajax(url, postData);

    return data.success === true;
}
function FinishHandle(taskid) {

    var url = '../../Handlers/erpPJPSC.ashx?method=FinishHandle';
    var formData = agent.FormTablesByName.ERPPJPSC.Rows[0];
    var data = TOPCO.ajax(url, formData);

    return data.success === true;
}