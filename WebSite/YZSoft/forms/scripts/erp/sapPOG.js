// 取得 BPStation 的函數
function getBPStation() {
    // 從隱藏欄位取得 bpStation
    var bpStation = '';
    
    try {
        
        var hiddenField = document.getElementById('hidBpStation');
        if (hiddenField) {
            bpStation = hiddenField.value || hiddenField.getAttribute('data-bpstation') || '';
        }
               
        if (!bpStation) {
            var formElement = document.querySelector('[data-bpstation]');
            if (formElement) {
                bpStation = formElement.getAttribute('data-bpstation');
            }
        }
    } catch (e) {
        console.log('無法從表單獲取 BPStation:', e);
    }
    
    console.log('獲取到的 BPStation:', bpStation);
    return bpStation;
}

function DoTransaction(data, action) {
    debugger
    TOPCO.tempData = data;
    TOPCO.showLoading();
    var coCode = YZSoft.LoginUser.CoCode;
    
    // 取得 BPStation 值
    var bpStation = getBPStation();
    
    console.log('發送給 sapPOG.ashx 的數據:', {
        FormData: data['FormData'],
        bpStation: bpStation
    });
    
    $.ajax({
        type: 'Post',
        url: '../../Handlers/sapPOG.ashx?DateFormat=text&method=DoTransaction&cocode=' + coCode + '&bpStation=' + encodeURIComponent(bpStation),
        async: false,
        data: JSON.stringify(data['FormData']),
        success: function (result) {

            try {

                var data = JSON.parse(result);

                if (data.success !== undefined && !data.success) {
                    alert(data.errorMessage);
                    doTransactionresult = false;
                    return;
                }
                TOPCO.setFormValue('SAPPOG', 'DestinationUserB', data.DestinationUserB);
                TOPCO.setFormValue('SAPPOG', 'DestinationUserA', data.DestinationUserA);            

            } catch (e) {
                return false;
            }
            debugger
            TOPCO.showLoading(false);
        },
        error: function (jqXHR, textStatus, errorThrown) {
            TOPCO.showLoading(false);
            return false;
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
    debugger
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