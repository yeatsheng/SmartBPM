function applyDoTransaction(data, action) {
    var frm033 = data['FormData']['FRM033'];

    TOPCO.tempData = data;

    if (!validation(data)) return false

    var resultData = TOPCO.ajax('../../Handlers/eForm033.ashx?method=DoTransaction', data['FormData']);

    if (resultData == null) {
        return false;
    }
    //更新各節點簽核人員
    for (let i = 0; i < Object.keys(resultData).length; i++) {
        var key = Object.keys(resultData)[i];
        var val = resultData[key];
        if (val != null && typeof (val) == 'string') {
            TOPCO.setFormValue('FRM033', key, val);
        }
    }

    return true;
}
//// 追加FINISH抄寫功能 測試
function UpdataHandle(d, topcoData) {
    var data = false;
    data = TOPCO.ajax('../../Handlers/eForm033.ashx?method=UpdateProposalNo', topcoData['FormData']);
    return data.checkType;
}
function validation(data) {
    var msg = '';
    var result = true;
    var frm033 = data['FormData']['FRM033'];
    $("div[id=lblSubjectDescTitle]").find('span').removeClass('font-red');
    $("div[id=lblPracticeDescTitle]").find('span').removeClass('font-red');
    $("div[id=lblImproveDescTitle]").find('span').removeClass('font-red');
    $("div[id=lblBenefitDescTitle1]").find('span').removeClass('font-red');
    $("div[id=lblBenefitDescTitle2]").find('span').removeClass('font-red');



    if (frm033['SubjectDesc'] == '') {//主題描述為必填！
        msg += (validateMsg['txtSubjectDescValue'] + '\n');
        result = false;
        $("div[id=lblSubjectDescTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if (frm033['PracticeDesc'] == '') {//現行做法為必填！
        msg += (validateMsg['txtPracticeDescValue'] + '\n');
        result = false;
        $("div[id=lblPracticeDescTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if (frm033['ImproveDesc'] == '') {//改善內容為必填！
        msg += (validateMsg['txtImproveDescValue'] + '\n');
        result = false;
        $("div[id=lblImproveDescTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if (frm033['BenefitDesc'] == '') {//預估成本效益分析為必填！
        msg += (validateMsg['txtBenefitDescValue'] + '\n');
        result = false;
        $("div[id=lblBenefitDescTitle1]").find('span').addClass('font-red');
        $("div[id=lblBenefitDescTitle2").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    }

    if (msg != '') alert(msg);

    return result;
}


//格式化日期字串為yyyy/MM/dd
function formatInputDate(date) {
    var year = date.getFullYear();
    var mon = date.getMonth() + 1;
    var day = date.getDate();

    return year + "/" + (mon < 10 ? ('0' + mon) : mon) + "/" + (day < 10 ? ('0' + day) : day);
}
function GetFormatDate(val, stre, el) {
    $(el).find('span').append(val.substring(0, 10).replace(/-/g, '/'));
    return false;
}