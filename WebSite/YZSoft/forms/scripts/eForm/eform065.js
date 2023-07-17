var formId = "FRM065";
function applyDoTransaction(data) {
    TOPCO.tempData = data;

    if (!validation(data, 'apply')) return false;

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

    if (!validation(data, 'approve')) return false;

    return true;
}

function validation(data, action) {
    var bpStation = $("#hidBpStation").val();
    var msg = '';
    var frm065 = data['FormData']['FRM065'];

    if (action == 'apply') {
        //受理人員
        if (frm065['AcceptEmpNo'] == '') {
            msg += validateMsg["atcAcceptorNo"] + '\r\n';
        }
        //客戶公司
        if (frm065['Company'] == '' || frm065['Company'].replace(/(^\s*)|(\s*$)/g, "").length == 0) {
            msg += validateMsg["txtCompany"] + '\r\n';
        }
        //客戶部門
        if (frm065['Department'] == '' || frm065['Department'].replace(/(^\s*)|(\s*$)/g, "").length == 0) {
            msg += validateMsg["txtDepartment"] + '\r\n';
        }
        //產品別
        if (frm065['Product'] == '' || frm065['Product'].replace(/(^\s*)|(\s*$)/g, "").length == 0) {
            msg += validateMsg["txtProduct"] + '\r\n';
        }
        //客戶姓名
        if (frm065['Customer'] == '' || frm065['Customer'].replace(/(^\s*)|(\s*$)/g, "").length == 0) {
            msg += validateMsg["txtCustomer"] + '\r\n';
        }
        //人員素質
        if (frm065['Satisfy1'] == '') {
            msg += validateMsg["rblSatisfy1"] + '\r\n';
        }
        else if (frm065['Satisfy1'] == '6' && (frm065['SatisfyList1'] == '' || frm065['SatisfyList1'].replace(/(^\s*)|(\s*$)/g, "").length == 0)) {
            msg += validateMsg["txtSatisfy1_Other"] + '\r\n';
        }
        //供貨環境
        if (frm065['Satisfy2'] == '') {
            msg += validateMsg["rblSatisfy2"] + '\r\n';
        }
        else if (frm065['Satisfy2'] == '4' && (frm065['SatisfyList2'] == '' || frm065['SatisfyList2'].replace(/(^\s*)|(\s*$)/g, "").length == 0)) {
            msg += validateMsg["txtSatisfy2_Other"] + '\r\n';
        }
        //實體產品
        if (frm065['Satisfy3'] == '') {
            msg += validateMsg["rblSatisfy3"] + '\r\n';
        }
        else if (frm065['Satisfy3'] == '4' && (frm065['SatisfyList3'] == '' || frm065['SatisfyList3'].replace(/(^\s*)|(\s*$)/g, "").length == 0)) {
            msg += validateMsg["txtSatisfy3_Other"] + '\r\n';
        }
        //銷售服務
        if (frm065['Satisfy4'] == '') {
            msg += validateMsg["rblSatisfy4"] + '\r\n';
        }
        else if (frm065['Satisfy4'] == '5' && (frm065['SatisfyList4'] == '' || frm065['SatisfyList4'].replace(/(^\s*)|(\s*$)/g, "").length == 0)) {
            msg += validateMsg["txtSatisfy4_Other"] + '\r\n';
        }
        //資訊提供
        if (frm065['Satisfy5'] == '') {
            msg += validateMsg["rblSatisfy5"] + '\r\n';
        }
        else if (frm065['Satisfy5'] == '4' && (frm065['SatisfyList5'] == '' || frm065['SatisfyList5'].replace(/(^\s*)|(\s*$)/g, "").length == 0)) {
            msg += validateMsg["txtSatisfy5_Other"] + '\r\n';
        }
        //客戶具體建議
        if (frm065['Suggest'] == '' || frm065['Suggest'].replace(/(^\s*)|(\s*$)/g, "").length == 0) {
            msg += validateMsg["txtSuggest"] + '\r\n';
        }
    }
    if (action == 'approve' && bpStation == 'A') {
        //改善措施
        if (frm065['Method'] == '' || frm065['Method'].replace(/(^\s*)|(\s*$)/g, "").length == 0) {
            msg += validateMsg["txtMethod"] + '\r\n';
        }
    }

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
function SatisfyValueChange(val, cons, dom, d) {
    var id = dom.id.replace('txtSatisfy', '').replace('_Other', '')
    var radioBtnList = $('input[type=radio][name=rblSatisfy' + id + ']')
    for (var i = 0; i < radioBtnList.length; i++) {
        let rBtn = radioBtnList[i];
        if (rBtn.checked == true) {
            if (rBtn.parentElement.children[1].innerHTML == '其他') {
                $('#' + dom.id + ' input').attr('disabled', false);
                $('#' + dom.id + ' div:first').css("background-color", "");
            }
        } else {
            $('#' + dom.id + ' input').attr('disabled', true);
            $('#' + dom.id + ' input').val('');
            $('#' + dom.id + ' div:first').css("background-color", "#ddd");
        }
    }
    return '';
}