var formId = "FRM065";
function applyDoTransaction(data) {
    debugger;
    TOPCO.tempData = data;

    if (!validation(data)) return false;

    if (data.FormData.FRM065.AcceptDeptName != undefined) {
        let acceptInfo = data.FormData.FRM065.AcceptDeptName.split('_');
        data['FormData']["FRM065"]["AcceptCocode"] = acceptInfo[0];
        data['FormData']["FRM065"]["AcceptDeptNo"] = acceptInfo[1];
        data['FormData']["FRM065"]["AcceptDeptName"] = acceptInfo[2];
        data['FormData']["FRM065"]["AcceptEmpNo"] = acceptInfo[3];
        data['FormData']["FRM065"]["AcceptEmpName"] = acceptInfo[4];
    }
    var resultData = TOPCO.ajax('../../Handlers/eForm065.ashx?method=DoTransaction', data['FormData']);
    TOPCO.setFormValue('FRM065', 'DestinationUserB', resultData.DestinationUserB);
    TOPCO.setFormValue('FRM065', 'DestinationUserC', resultData.DestinationUserC);

    return true;
}
function approveDoTransaction(data) {
    return true;
}

function validation(data) {
    var msg = '';

    if (msg != '') alert(msg);

    return msg == '';
}
//格式化日期字串為yyyy/MM/dd
function formatInputDate(date) {
    var year = date.getFullYear();
    var mon = date.getMonth() + 1;
    var day = date.getDate();

    return year + "/" + (mon < 10 ? ('0' + mon) : mon) + "/" + (day < 10 ? ('0' + day) : day);
}
function DateValueChange(val, e, target) {
    $(target).find('input').val($('#dtpDate input').val());

    return true;
}
function SatisfyValueChange(item) {
    var radioBtnList = $('input[type=radio][name=rblSatisfy' + item + ']')
    for (var i = 0; i < radioBtnList.length; i++) {
        let rBtn = radioBtnList[i];
        if (rBtn.checked == true) {
            if (rBtn.parentElement.children[1].innerHTML == '其他') {
                $('#txtSatisfy' + item + '_Other input').attr('disabled', false);
                $('#txtSatisfy' + item + '_Other div:first').css("background-color", "");
            }
        }else {
            $('#txtSatisfy' + item + '_Other input').attr('disabled', true);
            $('#txtSatisfy' + item + '_Other input').val('');
            $('#txtSatisfy' + item + '_Other div:first').css("background-color", "#ddd");
        }
    }
    return true;
}