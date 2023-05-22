//合約類表單額外權限處理
function handleContractForm() {
    var tid = TOPCO.getUrlParams().tid;

    if (tid === undefined) return;

    var applyempno = ''; //發起人
    var owner = []; //原本簽核人
    var cosign = [];//加簽的人
    var agent = [];//代理人
    var allowcopy = YZSoft.TOPCO.AllowCopy;
    var allowprint = YZSoft.TOPCO.AllowPrint;
    var allowreadfile = YZSoft.TOPCO.AllowReadFile;
    var allowreadform = YZSoft.TOPCO.AllowReadForm;
    var postData = { taskid: tid };
    $.ajax({
        type: 'Post',
        url: '../../Handlers/Shared.ashx?method=SignHistory',
        async: true,
        data: JSON.stringify(postData),
        success: function (result) {
            try {
                var data = TOPCO.jsonStringToObj(result);
                if (data.success !== undefined && !data.success) {
                    alert(data.errorMessage);
                    return;
                }
                $.each(data, function (k, v) {
                    if (v.NodeName.indexOf('開始') !== -1)
                        applyempno = v.OwnerAccount;
                    //所有節點簽核人收件匣都有權限
                    if (v.HandlerAccount === null) {
                         //原本簽核人和代理人
                        if (v.ConSignBy === null) {
                            owner.push(v.OwnerAccount);
                            agent.push(v.AgentAccount);
                        }
                        //加簽的人
                        else {
                            cosign.push(v.OwnerAccount);
                        }
                    }
                    //階層主管簽核人收件匣和經辦匣都有權限
                    if (v.NodeName.indexOf('階層主管') !== -1) {
                        //原本簽核人和代理人
                        if (v.ConSignBy === null) {
                            owner.push(v.OwnerAccount);
                            agent.push(v.AgentAccount);                                
                        }
                        //加簽的人
                        else
                            cosign.push(v.OwnerAccount);
                    }

                    //以上的工號是登入者開放權限
                    if ((applyempno === YZSoft.LoginUser.Account) || (owner.indexOf(YZSoft.LoginUser.Account) !== -1) || (cosign.indexOf(YZSoft.LoginUser.Account) !== -1) || (agent.indexOf(YZSoft.LoginUser.Account) !== -1)) {
                        //權限開放
                        allowcopy = 'Y';
                        allowprint = 'Y';
                        allowreadfile = 'Y';
                        allowreadform = 'Y';
                    }
                });
                if (allowcopy == 'Y') TOPCO.allowFormCopy(true);
                if (allowprint == 'Y') TOPCO.allowFormPrint(true);
                if (allowreadfile == 'Y') TOPCO.allowFormReadFiles(true);
                if (allowreadform == 'Y') TOPCO.allowFormReadForm(true);

            } catch (e) {
                console.log(e);
                return;
            }
        },
        error: function (jqXHR, textStatus, errorThrown) {
            returnData = null;
            return;
        }
    });
}