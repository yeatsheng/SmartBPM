function applyDoTransaction(data, action) {
    var frm020 = data['FormData']['FRM020'];

    TOPCO.tempData = data;

    //取的附加檔案
    var files = TOPCO.getUploadFiles().map(function (file) {
        return file.fileid;
    })

    if (!validation(data)) return false;

    var resultData = TOPCO.ajax('../../Handlers/eForm020.ashx?method=DoTransaction', data['FormData']);

    if (resultData == null) {
        return false;
    }

    //將要寫入的資料補充進去
    if ($('#hidBpStation').val() == '') {
        var yyyyMM = $('#hidYYYY').find('input').val() + '-' + $('#hidMM').find('input').val();
        TOPCO.setFormValue('APP_EFORM_COMMON', 'Folio', yyyyMM + ' ' + data.FormData.APP_EFORM_COMMON.CoAbbv + $('#hidFormName').val());
        TOPCO.setFormValue('FRM020', 'DeptName', $('#hidDeptName input').val());
        TOPCO.setFormValue('FRM020', 'DestinationUserB', resultData.DestinationUserB);
        TOPCO.setFormValue('FRM020', 'DestinationUserA', resultData.DestinationUserA);
        if (files.length == 0) {
            alert(validateMsg['FileLengthValue'] + '\n');
            return false;
        }
    }

    return true;
}
function validation(data) {
    var msg = '';
    var result = true;
    var frm020 = data['FormData']['FRM020'];
    $("div[id=lblDeptTitle]").find('span').removeClass('font-red');
    $("div[id=lblChargeEmpTitle]").find('span').removeClass('font-red');
    $("div[id=lblTopicTitle]").find('span').removeClass('font-red');

    if (frm020['DeptNo'] == '') {
        msg += (validateMsg['DeptNoValue'] + '\n');
        result = false;
        $("div[id=lblDeptTitle]").find('span').addClass('font-red');
    } else if (frm020['ChargeEmp'] == '') {
        msg += (validateMsg['ChargeEmpValue'] + '\n');
        result = false;
        $("div[id=lblChargeEmpTitle]").find('span').addClass('font-red');
    } else if (frm020['Topic'] == '') {
        msg += (validateMsg['TopicValue'] + '\n');
        result = false;
        $("div[id=lblTopicTitle]").find('span').addClass('font-red');
    }

    if (msg != '') alert(msg);
    return result;
}

function YYYYValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    var $selectYYYY = $(target).parent().find('select option:selected').text();
    if (new Date().getFullYear() == $selectYYYY) {
        var now = new Date();
        var mon = now.getMonth() + 1;
        initMM(mon);
    } else if ($selectYYYY != '') {
        var mon = 12;
        initMM(mon);
    }
    if (val != '') { checkPostRPTIsDiff1Test(); }
    //console.log('yyyy:' + $(target).parent().find('select option:selected').text());
    return true;
}
function MMValueChange(val, e, target) {

    $(target).find('input').val($(target).parent().find('select option:selected').text());
    if (val != '') { checkPostRPTIsDiff1Test(); }
    //console.log('mm:' + $(target).parent().find('select option:selected').text());
    return true;
}
function initYYYY(year) {

    $('#ddlAchievementDateByYYYY select').empty();
    for (var i = 0; i < 5; i++) {
        //console.log(year);
        $('#ddlAchievementDateByYYYY select').append($('<option></option>').text(year - i).val(year - i));
        $('#hidYYYY').find('input').val(year);
    }
}
function initMM(mon) {
    $('#ddlAchievementDateByMM select').empty();
    for (var i = 0; i < mon; i++) {
        //console.log(mon);
        var mm = (mon - i).toString().padStart(2, '0');
        $('#ddlAchievementDateByMM select').append($('<option></option>').text(mm).val(mm));
        $('#hidMM').find('input').val(mon.toString().padStart(2, '0'));
    }
}

//function IsImportantDiffValueChange(val, e, target) {
//    if (val == "1") {
//        $(target).find('input').val('1');
//        $('#divIsImportantDiff').removeClass('d-none');
//        //console.log('y:' + val);
//    }
//    else {
//        $('#divIsImportantDiff').addClass('d-none');
//        $(target).find('input').val('0');
//        //console.log('n:' + val);
//        $('#txtTrackingLastItem textarea').val('');
//        $('#txtTrackingItem textarea').val('');
//        $('#txtImprovementContent textarea').val('');
//    }
//    return true;
//}
function IsImportantDiffValueChange(val, e, target) {
    if (val == "1") {
        $(target).find('input').val('1');
        $("input[name = 'chkIsImportantDiff']").prop("checked", true);
        $('#divIsImportantDiff').removeClass('d-none');
    }
    else {
        $('#divIsImportantDiff').addClass('d-none');
        $(target).find('input').val('0');
        $("input[name = 'chkIsImportantDiff']").prop("checked", false);
        $('#txtTrackingLastItem textarea').val('');
        $('#txtTrackingItem textarea').val('');
        $('#txtImprovementContent textarea').val('');
    }
    return true;
}

//業務部門
function atcDempNoValueChange(e, row, text) {
    if (row != null) {
        //$('#hidDeptNo input').val(row.DEPTNO);
        //$('#hidDeptName input').val(row.DEPTABBV);
        $('#hidGroupDeptNo input').val(row.GROUPNO);
        $('#hidGroupDeptName input').val(row.GROUPNAME);
        $('#hidLeader input').val(row.LEADER);
        $('#hidLeaderName input').val(row.LEADERNAME);
        checkPostRPTIsDiff1Test();
    }
}
//負責人員
function atcChargeEmpValueChange(e, row, text) {
    if (row != null) {
        $('#hidChargeEmp input').val(row.EMPNO);
        $('#hidChargeEmpName input').val(row.EMPNAMEC);
    }

}

function GetFormatDate(val, stre, el) {
    $(el).find('span').append(val.substring(0, 7).replace(/-/g, '/'));
    return false;
}
//取得損益數據資料
function checkPostRPTIsDiff1Test() {
    $('#hidAchievementDate input').val($('#hidYYYY').find('input').val() + '-' + $('#hidMM').find('input').val() + '-' + '01');
    var strYM = $('#hidYYYY').find('input').val() + $('#hidMM').find('input').val();
    var deptno = $('#atcDept_txt_Value').val();
    if (strYM != '' && deptno != '') {
        var data = { FRM020_RPTIsDiff: { CoCode: YZSoft.LoginUser.CoCode, DeptNo: deptno, YM: strYM } };
        TOPCO.showLoading();
        var resultData = TOPCO.ajax('../../Handlers/eForm020.ashx?method=GetRPTIsDiff', data);

        agent.findGridFromTableName('', 'FRM020_D1').clearBlocks();
        $('#trNoData').remove();

        if (resultData.length > 0) {
            //console.log(resultData)
            for (var i = 0; i < resultData.length; i++) {
                agent.findGridFromTableName('', 'FRM020_D1').appendBlock(0);
                var Acct_Attr_name = resultData[i].Acct_Attr_name;
                var ACTUAL_AMT = resultData[i].ACTUAL_AMT;
                var BG_AMT = resultData[i].BG_AMT;
                var Diff_Amt = resultData[i].Diff_Amt;
                var Diff_Rate = resultData[i].Diff_Rate;
                var ACH_Rate = resultData[i].ACH_Rate;
                var DifferenceDesc = resultData[i].DifferenceDesc;

                var YM = resultData[i].YM;
                var DeptNo = resultData[i].DeptNo;
                var DeptName = resultData[i].DeptName;
                var BI_RPT_ID = resultData[i].BI_RPT_ID;
                var Acct_Attr_id = resultData[i].Acct_Attr_id;

                agent.findGridFromTableName('', 'FRM020_D1').Blocks[i].Eles[0].setValue(Acct_Attr_name);
                agent.findGridFromTableName('', 'FRM020_D1').Blocks[i].Eles[1].setValue(formatNum(ACTUAL_AMT));
                agent.findGridFromTableName('', 'FRM020_D1').Blocks[i].Eles[2].setValue(formatNum(BG_AMT));
                agent.findGridFromTableName('', 'FRM020_D1').Blocks[i].Eles[3].setValue(formatNum(Diff_Amt));
                agent.findGridFromTableName('', 'FRM020_D1').Blocks[i].Eles[4].setValue(formatPer(Diff_Rate));
                agent.findGridFromTableName('', 'FRM020_D1').Blocks[i].Eles[5].setValue(formatPer(ACH_Rate));
                agent.findGridFromTableName('', 'FRM020_D1').Blocks[i].Eles[6].setValue(DifferenceDesc);

                agent.findGridFromTableName('', 'FRM020_D1').Blocks[i].Eles[7].setValue(ACTUAL_AMT);
                agent.findGridFromTableName('', 'FRM020_D1').Blocks[i].Eles[8].setValue(BG_AMT);
                agent.findGridFromTableName('', 'FRM020_D1').Blocks[i].Eles[9].setValue(Diff_Amt);
                agent.findGridFromTableName('', 'FRM020_D1').Blocks[i].Eles[10].setValue(Diff_Rate);
                agent.findGridFromTableName('', 'FRM020_D1').Blocks[i].Eles[11].setValue(ACH_Rate);

                agent.findGridFromTableName('', 'FRM020_D1').Blocks[i].Eles[12].setValue(YM);
                agent.findGridFromTableName('', 'FRM020_D1').Blocks[i].Eles[13].setValue(DeptNo);
                agent.findGridFromTableName('', 'FRM020_D1').Blocks[i].Eles[14].setValue(DeptName);
                agent.findGridFromTableName('', 'FRM020_D1').Blocks[i].Eles[15].setValue(BI_RPT_ID);
                agent.findGridFromTableName('', 'FRM020_D1').Blocks[i].Eles[16].setValue(Acct_Attr_id);

            }
            TOPCO.showLoading(false);
        } else {
            $('#tableD1 tbody').append($('<tr></tr>').attr('id', 'trNoData').addClass('BorderedLR').append($('<td></td>').attr('colspan', '8')));
            $('#trData').addClass('d-none');
            TOPCO.showLoading(false);
        }
    }
    return true;
}
function GetFormatNumber(val, stre, el) {
    $(el).find('span').append(formatNum(val));
    return false;
}
function formatNum(number) {
    return numeral(number).format('0,0');
}
function GetFormatPer(val, stre, el) {
    $(el).find('span').append(formatPer(val));
    return false;
}
function formatPer(number) {
    return number + '%';
}
