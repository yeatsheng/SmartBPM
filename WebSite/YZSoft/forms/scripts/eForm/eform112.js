//var formId = "FRM112";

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
    setValue();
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
                TOPCO.setFormValue('FRM006', 'DestinationUserA', data.DestinationUserA);
                TOPCO.setFormValue('FRM006', 'DestinationUserB', data.DestinationUserB);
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

//049範例
    frm112['FromLocation'] = $('#divAtcSelectCocode div[id *= "ddlFromLocation_xtxt_Value"] input').val();
    if (frm112['FromLocation'] == '') {
        msg += (validateMsg['NOFromLocationValue'] + '\n');
        result = false;
    }


    if (frm112['FromID'] == '') { //寄信人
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
    if (frm112['ToLocation'] == '') { //寄信人所在地
        msg += (validateMsg['ddlToLocationValue'] + '\n');
        result = false;
    }
    
    if (frm112['Pieces'] == '') { //件數
        msg += (validateMsg['txtPiecesValue'] + '\n');
        result = false;
    }
    //if (FromLocation != "" && showFromLocation != "0") {//寄信人所在地
    //    alert(validateMsg["noFromLocation"]);
    //    return false;
    //}
    //if (ToLocation != "" && showToLocation != "0") {//收信人所在地
    //    alert(validateMsg["noToLocation"]);
    //    return false;
    //}



    //if ($('#divCoSign textarea').val() == '') {
    //    msg += (validateMsg['CosignUserValue'] + '\n');
    //    result = false;
    //}


    ////029寫法 提示訊息寫道到spx
    ////if (systemId == "") {
    ////    alert(validateMsg["noSystemName"]);
    ////    return false;
    //}

    if (msg != '') alert(msg);

    return msg == '';

   
}

//載入簽核頁資料
function loadApproveData() {
    var tempData = $("#hfJsonFormData").val();
    var data = Ext.decode(tempData);
    var bpStation = $("#hfBpStation").val();

    if (data.FRM112 == null)
        return;

    changeFromLocation();
    $("input[name = rblMailSource][value=" + data.FRM112.MailSource + "]").prop('checked', true);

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

    changeFromLocation();
    $("input[name = rblMailSource][value=" + data.FRM112.MailSource + "]").prop('checked', true);


}


//選擇寄信人所在地
function changeFromLocation() {

    //var FromLocation = $("#ddlFromLocation").val();//寄信人所在地DropDownList
    //var ToLocation = $("#ddlToLocation").val();//收信人所在地DropDownList
    //TOPCO.setFormValue(formId, "FromLocation", FromLocation);//SetValue(屬性欄位名稱,塞入值)：設定控件屬性
    //TOPCO.setFormValue(formId, "ToLocation", ToLocation);//SetValue(屬性欄位名稱,塞入值)：設定控件屬性

}

//透過HANDLER去呼叫那個mathod，mathod把資料傳回去給JS，JS把他設定給setformValue把他存到資料表裡面
function setValue() {//寫入db
    TOPCO.setFormValue(formId, 'MailSource', $("[name = 'rblMailSource']:checked").val());//radio
    TOPCO.setFormValue(formId, 'MailType', $("[name = 'rblMailType']:checked").val());//radio 郵件類別

    //029範例
    //var systemId = $("#ddlSystemId").val();
    //var showExpDateType = $("#ddlSystemId option:selected").attr("showexpdatetype");//用來判斷下面要顯示什麼欄位
    //TOPCO.setFormValue(formId, "SystemId", systemId);//SetValue(屬性欄位名稱,塞入值)：設定控件屬性

    var FromLocation = $("#ddlFromLocation").val();//寄信人所在地DropDownList
    var ToLocation = $("#ddlToLocation").val();//收信人所在地DropDownList
    var showFromLocation = $("#ddlFromLocation option:selected").attr("showFromLocation");
    var showToLocation = $("#ddlToLocation option:selected").attr("showToLocation");
    TOPCO.setFormValue('FRM112', "FromLocation", FromLocation);//SetValue(屬性欄位名稱,塞入值)：設定控件屬性
    TOPCO.setFormValue('FRM112', "ToLocation", ToLocation);//SetValue(屬性欄位名稱,塞入值)：設定控件屬性



    TOPCO.setFormValue('FRM112', 'FromLocation', $('#ddlFromLocation select').val().trim());

    TOPCO.setFormValue('FRM112', 'AcceptDate', $('#dtpAcceptDate input').val());
    TOPCO.setFormValue('FRM112', 'MailNumber', $('#txtMailNumber input').val());
    TOPCO.setFormValue('FRM112', 'ExpressCompany', $('#txtExpressCompany input').val());
    TOPCO.setFormValue('FRM112', 'Pieces', $('#txtPieces input').val());

    //TOPCO.setFormValue('FRM112', 'FromLocation', $('#ddlFromLocation input').val()); //錯誤 未寫入
    //TOPCO.setFormValue('FRM112', 'FromDescription', $('#txtFromDescription input').val());//錯誤 未寫入


    //TOPCO.setFormValue('FRM049', 'OutDeptno', $('#atcOutDeptno_xtxt_Value input').val());
    //TOPCO.setFormValue('FRM049', 'OutDeptName', $('#atcOutDeptno_txt_Text').val());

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
        url: '../../Handlers/eForm012.ashx?DateFormat=text&method=GetAcEmp&CoCode=' + cocode,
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
    //resultData接回的資料使用下列方法把資料補進去
    //將要寫入的資料補充進去
    //TOPCO.setFormValue('FRM094', 'DestinationUserA', resultData.DestinationUserA);
    //TOPCO.setFormValue('FRM094', 'DestinationUserD', resultData.DestinationUserD);
    //TOPCO.setFormValue('FRM094', 'DestinationUserC', resultData.DestinationUserC);
    //TOPCO.setFormValue('FRM094', 'MailTo', resultData.MailTo);

    return true;
}