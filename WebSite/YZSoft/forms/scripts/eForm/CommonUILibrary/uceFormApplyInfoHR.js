function setHireDate(val) {
    if (val.indexOf('/') < 0) $('#uceFormApplyInfoHR_lblHireDate span').html(val.substring(0, 10).replaceAll('-', '/'));
    return true;
}

function setApplyDate(val) {
    if (val.indexOf('/') < 0) $('#uceFormApplyInfoHR_lblApplyDate span').html(val.substring(0, 10).replaceAll('-', '/'));
    return true;
}

function setDclass(val) {
    $('#uceFormApplyInfoHR_lblDclass').html(TOPCO.getDClassNamec(val));
    return true;
}

function setGHireDate(val) {
    if (val.indexOf('/') < 0) $('#uceFormApplyInfoHR_lblGHireDate span').html(val.substring(0, 10).replaceAll('-', '/'));
    return true;
}

function setApplyDeptNO(val) {

    if (YZSoft.LoginUser.DeptNo !== undefined && YZSoft.LoginUser.DeptNo != val) {
        var url = '../../Handlers/Shared.ashx?method=UserInfo&deptno=' + val;
        $.ajax({
            type: 'GET',
            url: url,
            async: true,
            success: function (result) {
                try {
                    var data = TOPCO.jsonStringToObj(result);
                    if (data.success !== undefined && !data.success) {
                        alert(data.errorMessage);
                        return;
                    }

                    YZSoft.LoginUser.UserDeptFullName = data.UserDeptFullName;
                    YZSoft.LoginUser.UserDeptNameE = data.UserDeptNameE;
                    YZSoft.LoginUser.UserDutyScript = data.UserDutyScript;
                    YZSoft.LoginUser.UserDutyScriptE = data.UserDutyScriptE;
                    YZSoft.LoginUser.UserLevel = parseInt(data.Dclass);

                    switch (data.Estatus) {
                        case "1":
                            data.EstatusName = "正職";
                            break;
                        case "2":
                            data.EstatusName = "約聘";
                            break;
                        default:
                            break;
                    }

                    uceFormApplyInfoHR.$lblGHireDate.html(data.UserGDeptNo);
                    uceFormApplyInfoHR.$lblTitle.html(data.UserDutyScript);
                    uceFormApplyInfoHR.$lblWorkYears.html(data.WorkYears);
                    uceFormApplyInfoHR.$lblDclass.html(data.DclassName);
                    uceFormApplyInfoHR.$lblEStatusName.html(data.EstatusName);
                    uceFormApplyInfoHR.$hidEStatus.html(data.Estatus);

                } catch (e) {
                    TOPCO.log(TOPCO.LogLevel.Information, (errorMessage + '\n' + err.stack));
                    return;
                }
            },
            error: function (jqXHR, textStatus, errorThrown) {
                returnData = null;
                return;
            }
        });
    }

    if (uceFormApplyInfoHR.$ddlApplyDeptNO.length === 0) return true;

    var text = $ddlApplyDeptNO.find('option:selected').text();
    text = text.indexOf('/') > 0 ? text.split('/')[1].trimStart() : text;
    val = val === undefined ? uceFormApplyInfoHR.$ddlApplyDeptNO.val() : val;

    uceFormApplyInfoHR.$hidApplyDeptName.val(text);

    if (YZSoft.LoginUser.DeptNo === undefined) return true;
    YZSoft.LoginUser.DeptNo = val;

    if (multipleDeptInfos !== undefined) {
        var matchInfo = multipleDeptInfos.filter(function (x) { return x.UserDeptNo == val });
        if (matchInfo.length > 0) {
            var info = matchInfo[0];
            info.EstatusName = '';
            info.DclassName = TOPCO.getDClassNamec(info.Dclass);

            switch (info.Estatus) {
                case "1":
                    info.EstatusName = "正職";
                    break;
                case "2":
                    info.EstatusName = "約聘";
                    break;
                default:
                    break;
            }

            uceFormApplyInfoHR.$lblTitle.html(info.UserDutyScript);
            uceFormApplyInfoHR.$lblEStatusName.html(info.EstatusName);
            uceFormApplyInfoHR.$hidEStatus.html(info.Estatus);
            uceFormApplyInfoHR.$lblDclass.html(info.DclassName);
            uceFormApplyInfoHR.$hidDclass.html(info.Dclass);
        }
    }

    if (typeof (uceFormApplyInfoHR.OnClientDeptChange) === 'function') uceFormApplyInfoHR.OnClientDeptChange(text, val);

    return true;
}

TOPCO.FnsReady.push(function () {
    var isHintByPracticeCoCode = isHintByPracticeCoCode();
    TOPCO.LANGS = {
        HintByPracticeCoCode: uceFormApplyInfoHR['HintByPracticeCoCode']
    };

    var $ddlPriority = uceFormApplyInfoHR.$divPriority.find('select');
    if ($ddlPriority.is(':disabled') === true) {
        uceFormApplyInfoHR.$divPriority.hide();
        uceFormApplyInfoHR.$lbPriority.find('span').append(uceFormApplyInfoHR.$divPriority.find("option:selected").text());
    }

    var hidApplyDate = uceFormApplyInfoHR.$hidApplyDate;

    try {
        multipleDeptInfos = JSON.parse(uceFormApplyInfoHR.jsonMultipleDeptInfos);
    }
    catch (ex) {
        multipleDeptInfos = undefined;
    }

    if (isHintByPracticeCoCode === true && YZSoft.LoginUser.Practice_Cocode != "" && YZSoft.LoginUser.CoCode != YZSoft.LoginUser.Practice_Cocode) {
        TOPCO.alert(TOPCO.LANGS.HintByPracticeCoCode, function () { scrollTo(0, 0); }, 'info');
    }

    function isHintByPracticeCoCode() {
        var result = uceFormApplyInfoHR.IsHintByPracticeCoCode.toLowerCase() == true.toString();

        if (result === false) return false;

        if (agent.StepName.indexOf('開始') >= 0) return true;

        return false;
    }
});