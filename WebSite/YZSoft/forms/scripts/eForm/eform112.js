//var formId = "FRM112";
$(document).ready(function () {//006

    TOPCO.FnBeforeDraft = function (data) {
        return applyDoTransaction(data);
    }

    TOPCO.FnBeforeSubmit = function (data) {
        return applyDoTransaction(data);
    }
});
TOPCO.FnsReady.push(function () {//所有資料載完才跑
    //表單載入後事件
    //$("#ddlFromLocation").change(function () {
    //    // 获取所选值
    //    var selectedValue = $(this).val();

    //    // 在控制台输出所选值
    //    console.log(selectedValue);

    //    // 将所选值赋值给另一个元素
    //    $('#txtFromLocation input').val(selectedValue);
    //});

    TOPCO.lockRejectForm();
});

function applyDoTransaction(data) {//049
    var frm112 = data['FormData']['FRM112'];
    //frm049['NewLeaderEmpno'] = $('#divAtcInCocode1 div[id *= "atcNewLeaderEmpno_xtxt_Value"] input').val();

    TOPCO.tempData = data;

    if (!validation(data)) return false;

    TOPCO.showLoading();
    $.ajax({
        type: 'Post',
        url: '../../Handlers/eForm112.ashx?method=DoTransaction',
        async: false,
        data: JSON.stringify(data['FormData']),
        success: function (result) {

            try {
                var data = JSON.parse(result);

                //將要寫入的資料補充進去
                TOPCO.setFormValue('FRM112', 'DestinationUserA', data.DestinationUserA);
                TOPCO.setFormValue('FRM112', 'DestinationUserB', data.DestinationUserB);
                TOPCO.setFormValue('FRM112', 'DestinationUserC', data.DestinationUserC);
                TOPCO.setFormValue('FRM112', 'DestinationUserD', data.DestinationUserD);
                TOPCO.setFormValue('FRM112', 'DestinationUserE', data.DestinationUserE);
                TOPCO.setFormValue('FRM112', 'IsGoToGPChairman', data.IsGoToGPChairman);
                TOPCO.setFormValue('FRM112', 'ReportToPreSigner', data.ReportToPreSigner);
                TOPCO.setFormValue('FRM112', 'HasReportToBtn', data.HasReportToBtn);
                debugger;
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
    var frm112 = data['FormData']['FRM112'];

    if (frm112['MailSource'] == '') { //郵件來源
        msg += (validateMsg['rblMailSourceValue'] + '\n');
        result = false;
    }
    //郵件類別rblMailType(MailType)
    if (frm112['MailType'] == '') {
        msg += (validateMsg['rblMailTypeValue'] + '\n');
        result = false;
    }

    if (frm112['MailType'] == '2') {
        if (frm112['MailNumber'] == '') { //掛號請填郵件號碼
            msg += (validateMsg['txtMailNumberValue'] + '\n');
            result = false;
        }
    }


    //if (frm112['FromID'] == '') { //寄信人
    //    msg += (validateMsg['atcFromValue'] + '\n');
    //    result = false;
    //}
    if (frm112['FromName'] == '') { //寄信人
        msg += (validateMsg['atcFromValue'] + '\n');
        result = false;
    }
    if (frm112['ToID'] == '') { //收信人
        msg += (validateMsg['atcToIDValue'] + '\n');
        result = false;
    }
    
    if (frm112['FromLocation'] == '') { //寄信人所在地
        msg += (validateMsg['ddlFromLocationValue'] + '\n');
        result = false;
    } 
    if (frm112['ToLocation'] == '') { //收信人所在地
        msg += (validateMsg['ddlToLocationValue'] + '\n');
        result = false;
    }

    //if (frm112['Pieces'] == '') { //件數
    //    msg += (validateMsg['txtPiecesValue'] + '\n');
    //    result = false;
    //}

    //$('#txtPieces input')
    if (frm112['Pieces'] != '') { //件數
        if (!isNaN($('#txtPieces input'))) {
            msg += (validateMsg['checkrblMailSource2'] + '\n');
            result = false;
        }
    }
  
    

    //if (frm112['MailType'] == '') { //郵件類別
    //    msg += (validateMsg['rblMailTypeValue'] + '\n');
    //    result = false;
    //}
    

    if (msg != '') alert(msg);

    return msg == '';

   
}

//載入簽核頁資料
function loadApproveData() {
    var tempData = $("#hfJsonFormData").val();
    var data = Ext.decode(tempData);
    var bpStation = $("#hfBpStation").val();

    $("input[name = rblMailType][value=" + data.FRM112.MailType + "]").prop('checked', true);//郵件類別

    if (data.FRM112 == null)
        return;

    changeFromLocation();
    $("input[name = rblMailSource][value=" + data.FRM112.MailSource + "]").prop('checked', true);


    //var MailSourceVal = $("#MailSource").val();
    //if (MailSourceVal === "1") {
    //    rblMailType.Enabled = false;
    //}

}

//載入暫存資料
function loadTempData() {
    var tempData = $("#hfTempData").val();
    var data;
    if ($("#hfTempDataDid").val() != "" && $("#hfTempDataDid").val() != undefined) {
        data = JSON.parse(tempData);
    }
    else if ($("#hfDataTid").val() != "" && $("#hfDataTid").val() != undefined) {
        //退件的處理方式
        data = Ext.decode(tempData);
    }
    if (data.FRM112 == null)
        return;

    $("input[name = rblMailType][value=" + data.FRM112.MailType + "]").prop('checked', true);//郵件類別

    changeFromLocation();
    $("input[name = rblMailSource][value=" + data.FRM112.MailSource + "]").prop('checked', true);


}



//透過HANDLER去呼叫那個mathod，mathod把資料傳回去給JS，JS把他設定給setformValue把他存到資料表裡面
function setValue() {//寫入db

    debugger;
    TOPCO.setFormValue('FRM112', 'MailSource', $("input:radio[name='rblMailSource']:checked").val());
    TOPCO.setFormValue('FRM112', 'MailType', $("input:radio[name='rblMailType']:checked").val());
    //TOPCO.setFormValue('FRM112', 'FromLocation', $('#ddlFromLocation select').val().trim());//寄信人所在地
    TOPCO.setFormValue('FRM112', 'FromLocation', $('#txtFromLocation input').val());
    //新增 $(obj).find('select').val();
    TOPCO.setFormValue('FRM112', 'FromLocation', $('#ddlFromLocation select').val());

    TOPCO.setFormValue('FRM112', 'ToLocation', $('#ddlToLocation select').val().trim());//收信人所在地
    TOPCO.setFormValue('FRM112', 'AcceptDate', $('#dtpAcceptDate input').val());
    TOPCO.setFormValue('FRM112', 'MailNumber', $('#txtMailNumber input').val());
    TOPCO.setFormValue('FRM112', 'ExpressCompany', $('#txtExpressCompany input').val());
    TOPCO.setFormValue('FRM112', 'Pieces', $('#txtPieces input').val());
    TOPCO.setFormValue('FRM112', 'FromID', $('#atcFromID_txt_Text').val());
    TOPCO.setFormValue('FRM112', 'FromName', $('#hidFromName input').val());
    TOPCO.setFormValue('FRM112', 'ToID', $('#atcToID_txt_Text').val());
    TOPCO.setFormValue('FRM112', 'ToName', $('#hidToName input').val());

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

//暫時無用
function atcSelectCocodeOnChange(e, row, text) {
    var cocode = row.COCODE;
    var $hfCacheName = $('#hfAcSelectCocodeCacheName');

    if (cocode == "") return;

    TOPCO.showLoading();
    $.ajax({
        type: 'Get',
        url: '../../Handlers/eForm112.ashx?DateFormat=text&method=GetAcEmp&CoCode=' + cocode,
        success: function (result) {
            try {

                if (result.indexOf('errorMessage') < 0) {
                    var $divAtcSelectCocode = $('#divAtcSelectCocode');
                    $divAtcSelectCocode.html(TOPCO.convertToHTML(result));
                    TOPCO.showLoading(false);
                    return;
                }

                //當handler處理過程中如果有例外錯誤，BPM會接手回傳對應格式錯誤資訊，這部分也可以自己try catch後自訂
                var data = JSON.parse(result);
                if (typeof (JSON.parse(result)) == 'object') {
                    alert(data.errorMessage);
                    TOPCO.showLoading(false);
                    return;
                }

            } catch (e) {
                console.log(result);
            }

            TOPCO.showLoading(false);
        },
        error: function (jqXHR, textStatus, errorThrown) {
            TOPCO.showLoading(false);
            alert(queryFormError);
        }
    });
}

function applyDoTransaction(data) {

    TOPCO.tempData = data;

    if (!validation(data)) return false;

    var resultData = TOPCO.ajax('../../Handlers/eForm112.ashx?method=DoTransaction', data['FormData']);

    if (resultData == null) {
        return false;
    }
    return true;
}


function genDateLabel(val, stre, el) {//094
    if (val == '') return false;

    var $sDate = $('#hidSignDate input').val().substring(0, 10).replace(/-/g, '/');
    $(el).parent().append($sDate);

    return true;
}
function genAcceptDate(val, stre, el) {//094
    if (val == '') return false;
    var $sDate = $('#hidAcceptDate input').val().substring(0, 10).replace(/-/g, '/');

    $(el).parent().append($sDate);

    return true;
}
function isNumeric(val) {//數值
    return /^-?\d+$/.test(val);
}


function MailsourceSelectChange123(val) {

    //alert("123");
    var data;
    if (val === 1) {
        //$("#rblMailType_1").show()
        //$("#rblMailType_2").hide()
        //$("#rblMailType_3").hide()
        //$("#rblMailType_4").hide()
    }
    if (val === 2) { 
        //$("#rblMailType_1").hide()
        //$("#rblMailType_2").show()
        //$("#rblMailType_3").show()
        //$("#rblMailType_4").show()
    }

    return true;
}


function MailTypeOpen(val) {
    if (val == "1") {
        $('#rblMailType_1 input').prop('checked', true);
        $('#rblMailType_2 input').attr('disabled', true);
        $('#rblMailType_3 input').attr('disabled', true);
        $('#rblMailType_4 input').attr('disabled', true);
    }
    if (val == "2") {
        $('#rblMailType_1 input').attr('disabled', true);
        $('#rblMailType_1 input').prop('checked', false);
        $('#rblMailType_2 input').prop('checked', true);
        $('#rblMailType_2 input').attr('disabled', false);
        $('#rblMailType_3 input').attr('disabled', false);
        $('#rblMailType_4 input').attr('disabled', false);       
    }
}

function atcSelectEmpOnChange(obj, cols, val) {
    debugger;
    //var cocode = row.COCODE;
    var EMPNAMEC = cols.EMPNAMEC;

   //alert(EMPNAMEC);

    //$('#txtFrom_txt_Text').val(data.EMPNAMEC);
    $("#txtFromName input").val(EMPNAMEC);

}
function ddlSelectFromLocation(obj) {
    debugger;
    var selectValue = $(obj).find('select').val();

    //$('#txtFromLocation').val(selectValue);
    $('#txtFromLocation input').val(selectValue);

}
