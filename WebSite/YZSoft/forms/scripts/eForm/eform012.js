var formId = "FRM012";

$(document).ready(function () {//006

    TOPCO.FnBeforeDraft = function (data) {
        return applyDoTransaction(data);
    }

    TOPCO.FnBeforeSubmit = function (data) {
        return applyDoTransaction(data);
    }
});
TOPCO.FnsReady.push(function () {//006
    TOPCO.lockRejectForm();
});

function applyDoTransaction(data) {//006

    TOPCO.tempData = data;

    if (!validation(data)) return false;

    TOPCO.showLoading();
    $.ajax({
        type: 'Post',
        url: '../../Handlers/eForm012.ashx?method=DoTransaction',
        async: false,
        data: JSON.stringify(data['FormData']),
        success: function (result) {

            try {
                var data = JSON.parse(result);

                //將要寫入的資料補充進去
                //TOPCO.setFormValue('FRM006', 'DestinationUserA', data.DestinationUserA);
                //TOPCO.setFormValue('FRM006', 'DestinationUserB', data.DestinationUserB);
                setValue();
            } catch (e) {
                return false;
            }

            TOPCO.showLoading(false);
        },
        error: function (jqXHR, textStatus, errorThrown) {
            TOPCO.showLoading(false);
            return false;
        }
    });

    return true;
}


function validation(data) { //必填欄位控卡
    var msg = '';
    var frm012 = data['FormData']['FRM012'];
    //if (frm012['Remark'] == '') { //舉例用備註欄位//DB欄位ID
    //    msg += (validateMsg['txtRemarkValue'] + '\n');
    //    result = false;
    //}
    if (frm012['DutyDate'] == '') { 
        msg += (validateMsg['dtpDutyDateValue'] + '\n');
        result = false;
    }
    if (frm012['DutyArea'] == '0') { //value是0 ，未選區域
        msg += (validateMsg['ddlDutyAreaValue'] + '\n');
        result = false;
    }
    if (frm012['ODEmpNo'] == '') { //值星主管
        msg += (validateMsg['atcODValue'] + '\n');
        result = false;
    }
    

    if (msg != '') alert(msg);

    return msg == '';

   
}

function setValue() {//寫入db
    TOPCO.setFormValue('FRM012', 'Remark', $('#txtRemark input').val());
    TOPCO.setFormValue('FRM012', 'DutyDate', $('#dtpDutyDate input').val());
    TOPCO.setFormValue('FRM012', 'DutyArea', $('#ddlDutyArea input').val());
    //TOPCO.setFormValue('FRM049', 'OutDeptno', $('#atcOutDeptno_xtxt_Value input').val());
    //TOPCO.setFormValue('FRM049', 'OutDeptName', $('#atcOutDeptno_txt_Text').val());

    TOPCO.setFormValue('FRM012', 'DelegateEmpNo', $('#atcDelegate_txt_Text').val());
    TOPCO.setFormValue('FRM012', 'DelegateEmpName', $('#hidDelegateEmpName input').val());
    TOPCO.setFormValue('FRM012', 'ODEmpNo', $('#atcODEmpNo_txt_Text').val());
    TOPCO.setFormValue('FRM012', 'ODEmpName', $('#hidODEmpName input').val());



    var changeempno = $('#divAtcSelectCocode div[id *= "atcChangeEmpno_xtxt_Value"] input').val();
    var changeempname = $('#divAtcSelectCocode .ac_input').val();
    var newdeptno = $('#divAtcInCocode div[id *= "atcNewDeptno_xtxt_Value"] input').val();
    var newdeptname = $('#divAtcInCocode .ac_input').val();
    var newleaderempno = $('#divAtcInCocode1 div[id *= "atcNewLeaderEmpno_xtxt_Value"] input').val();
    var newleaderempname = $('#divAtcInCocode1 .ac_input').val();

    TOPCO.setFormValue('FRM012', 'ChangeEmpCocode', $('#atcChangeEmpCocode_xtxt_Value input').val());
    TOPCO.setFormValue('FRM012', 'ChangeEmpno', changeempno);
    TOPCO.setFormValue('FRM012', 'ChangeEmpName', changeempname);

}


function applyDoTransaction(data) {

    TOPCO.tempData = data;

    if (!validation(data)) return false;

    var resultData = TOPCO.ajax('../../Handlers/eForm012.ashx?method=DoTransaction', data['FormData']);

    if (resultData == null) {
        return false;
    }
   
    return true;
}