function applyDoTransaction(data, action) {
    var approvetype = null;
    var frm021 = data['FormData']['FRM021'];
    if (frm021 != null) {
        frm021['ProjNo'] = $('#uctApproveType_ddlProjNo select').val();
        frm021['ProjName'] = $('#uctApproveType_ddlProjNo select :selected').text();
        frm021['GroupForm'] = $('#hidGroupForm input').val();
        if (frm021['ApproveType'] == 'PRJ')
            approvetype = $('#uctApproveType_ddlProjNo select :selected').text();
    }

    TOPCO.tempData = data;

    if (!validation(data)) return false;

    setD1ToValue(data);

    TOPCO.showLoading();
    $.ajax({
        type: 'Post',
        url: '../../Handlers/eForm021.ashx' + window.location.search + '&method=DoTransaction',
        async: false,
        data: JSON.stringify(data['FormData']),
        success: function (result) {

            try {
                var data = JSON.parse(result);

                //將要寫入的資料補充進去
                if (data.BpStation == "") {
                    TOPCO.setFormValue('FRM021', 'ProjNo', $('#uctApproveType_ddlProjNo select').val());
                    TOPCO.setFormValue('FRM021', 'ProjName', approvetype);
                    TOPCO.setFormValue('FRM021', 'GroupForm', $('#hidGroupForm input').val());
                    TOPCO.setFormValue('FRM021', 'IsShowDocClass', $('#hidIsShowDocClass input').val());
                    TOPCO.setFormValue('FRM021', 'DocClassOptions', $('#hidDocClassOptions input').val());
                    TOPCO.setFormValue('FRM021', 'DestinationUserP', data.DestinationUserP);
                    TOPCO.setFormValue('FRM021', 'DestinationUserH', data.DestinationUserH);
                    TOPCO.setFormValue('FRM021', 'DestinationUserA', data.DestinationUserA);
                    TOPCO.setFormValue('FRM021', 'AccountingLeader', data.AccountingLeader);
                }
                //action為送件則略過集董簽核
                if ($('#hidIsReportToChairman').val() == 'NO') {
                    var groupChairman = $('#hidGroupChairman').val();
                    var destinationuserA = $("#hidDestinationUserA").val();
                    if (action == '送件' && destinationuserA.indexOf(groupChairman) >= 0)
                        destinationuserA = destinationuserA.replace(';' + groupChairman, '');
                    TOPCO.setFormValue('FRM021', 'DestinationUserA', destinationuserA);
                }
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
function validation(data) {
    var now = new Date(); //當前日期
    var today = formatInputDate(now);
    var msg = '';
    var frm021 = data['FormData']['FRM021'];
    var frm021_d1 = data['FormData']['FRM021_D1'];

    $('#uctApproveType_divApproveType').parent().parent().find('div:nth-child(1)').removeClass('font-red');
    $('#ddlDocNo').parent().parent().find('div:nth-child(1)').removeClass('font-red');
    //有專案簽核時
    if ($('#hidIsShowApproveType').val() == '') {
        if (msg == '' && frm021['ApproveType'] == '') {
            msg += (validateMsg['uctApproveTypeValue'] + '\n');
            $('#uctApproveType_divApproveType').parent().parent().find('div:nth-child(1)').addClass('font-red');
            if (msg != '') alert(msg);
            result = false;
        }
        else if (msg == '' && frm021['ApproveType'] == 'PRJ' && frm021['ProjNo'] == '') {
            msg += (validateMsg['uctProjValue'] + '\n');
            $('#uctApproveType_divApproveType').parent().parent().find('div:nth-child(1)').addClass('font-red');
            if (msg != '') alert(msg);
            result = false;
        }
        else {
            var index = 1;
            if ($('#hidIsShowApproveType').val() == '')
                index = index + 1;
            for (var i = 0; i < frm021_d1.length; i++) {
                frm021_d1[i]['LendDate'] = $("div[id=dtpLendDate]").eq(i).find('input').val();
                frm021_d1[i]['RealReturnDate'] = $("div[id=dtpRealReturnDate]").eq(i).find('input').val();
                $('#tableD1 tr:eq(' + index + ') #divDocClass').find('div:nth-child(1)').removeClass('font-red');
                $('#tableD1 tr:eq(' + index + ') #ddlDocNo').parent().parent().find('div:nth-child(1)').removeClass('font-red');
                $('#tableD1 tr:eq(' + index + ') #txtQty').parent().parent().find('div:nth-child(3)').removeClass('font-red');
                $("div[id=lblNeedDateTitle]").eq(i).find('span').removeClass('font-red');
                $("div[id=lblReturnDateTitle]").eq(i).find('span').removeClass('font-red');
                $('#tableD1 tr:eq(' + index + ') #txtRemark').parent().parent().find('div:nth-child(1)').removeClass('font-red');
                $("div[id=lblLendDateTitle]").eq(i).find('span').removeClass('font-red');
                $("div[id=lblRealReturnDateTitle]").eq(i).find('span').removeClass('font-red');
                if (msg == '' && $('#hidIsShowDocClass input').val() == 'Y' && frm021_d1[i]['DocClass'] == '') {
                    msg += (validateMsg['rblDocClassValue'] + '\n');
                    result = false;
                    $('#tableD1 tr:eq(' + index + ') #divDocClass').find('div:nth-child(1)').addClass('font-red');
                    if (msg != '') alert(msg);
                    return false;
                }
                if (msg == '' && frm021_d1[i]['DocNo'] == '') {
                    msg += (validateMsg['ddlDocNoValue'] + '\n');
                    result = false;
                    $('#tableD1 tr:eq(' + index + ') #ddlDocNo').parent().parent().find('div:nth-child(1)').addClass('font-red');
                    if (msg != '') alert(msg);
                    return false;
                }
                if (msg == '' && frm021_d1[i]['Qty'] == '') {
                    msg += (validateMsg['txtQtyValue'] + '\n');
                    result = false;
                    $('#tableD1 tr:eq(' + index + ') #txtQty').parent().parent().find('div:nth-child(3)').addClass('font-red');
                    if (msg != '') alert(msg);
                    return false;
                }
                if (msg == '' && frm021_d1[i]['Qty'] < 1) {
                    msg += (validateMsg['txtQtyErrorValue'] + '\n');
                    result = false;
                    $('#tableD1 tr:eq(' + index + ') #txtQty').parent().parent().find('div:nth-child(3)').addClass('font-red');
                    if (msg != '') alert(msg);
                    return false;
                }
                if (msg == '' && frm021_d1[i]['NeedDate'] == '') {
                    msg += (validateMsg['dtpNeedDateValue'] + '\n');
                    result = false;
                    $("div[id=lblNeedDateTitle]").eq(i).find('span').addClass('font-red');
                    if (msg != '') alert(msg);
                    return false;
                }
                if (msg == '' && msg == '' && $('#hidBpStation').val() == '' && frm021_d1[i]['NeedDate'] < today) {
                    msg += (validateMsg['dtpNeedDateErrorValue'] + '\n');
                    result = false;
                    $("div[id=lblNeedDateTitle]").eq(i).find('span').addClass('font-red');
                    if (msg != '') alert(msg);
                    return false;
                }
                if (msg == '' && $('#hidBpStation').val() == '' && frm021_d1[i]['DocClass'] == '0' && frm021_d1[i]['DocNo'] != '28') {
                    if (frm021_d1[i]['ReturnDate'] == '') {
                        msg += (validateMsg['dtpReturnDateValue'] + '\n');
                        result = false;
                        $("div[id=lblReturnDateTitle]").eq(i).find('span').addClass('font-red');
                        if (msg != '') alert(msg);
                        return false;
                    }
                    if (msg == '' && frm021_d1[i]['ReturnDate'] < today) {
                        msg += (validateMsg['dtpReturnDateErrorValue'] + '\n');
                        result = false;
                        $("div[id=lblReturnDateTitle]").eq(i).find('span').addClass('font-red');
                        if (msg != '') alert(msg);
                        return false;
                    }
                }
                if (msg == '' && frm021_d1[i]['Remark'] == '') {
                    msg += (validateMsg['txtRemarkValue'] + '\n');
                    result = false;
                    $('#tableD1 tr:eq(' + index + ') #txtRemark').parent().parent().find('div:nth-child(1)').addClass('font-red');
                    if (msg != '') alert(msg);
                    return false;
                }
                if (msg == '' && $('#hidBpStation').val() == 'B' && frm021_d1[i]['DocClass'] == '0' && frm021_d1[i]['DocNo'] != '28') {
                    if (frm021_d1[i]['LendDate'] == '') {
                        msg += (validateMsg['dtpLendDateValue'] + '\n');
                        result = false;
                        $("div[id=lblLendDateTitle]").eq(i).find('span').addClass('font-red');
                        if (msg != '') alert(msg);
                        return false;
                    }
                    if (msg == '' && frm021_d1[i]['LendDate'] < today) {
                        msg += (validateMsg['dtpLendDateErrorValue'] + '\n');
                        result = false;
                        $("div[id=lblLendDateTitle]").eq(i).find('span').addClass('font-red');
                        if (msg != '') alert(msg);
                        return false;
                    }
                    if (msg == '' && frm021_d1[i]['RealReturnDate'] == '') {
                        msg += (validateMsg['dtpRealReturnDateValue'] + '\n');
                        result = false;
                        $("div[id=lblRealReturnDateTitle]").eq(i).find('span').addClass('font-red');
                        if (msg != '') alert(msg);
                        return false;
                    }
                    if (msg == '' && frm021_d1[i]['RealReturnDate'] < today) {
                        msg += (validateMsg['dtpRealReturnDateErrorValue'] + '\n');
                        result = false;
                        $("div[id=lblRealReturnDateTitle]").eq(i).find('span').addClass('font-red');
                        if (msg != '') alert(msg);
                        return false;
                    }
                }

                if ($('#hidIsShowApproveType').val() == '' || $('#hidIsShowDocClass input').val() == 'N')
                    index = index + 1;
                else
                    index = index + 2;
            }

            var set = new Set();
            var result = frm021_d1.filter(item => !set.has(item.DocNo) ? set.add(item.DocNo) : false);
            for (var i = 0; i < result.length; i++) {
                if (msg == '' && result[i]['DocType'] == 'E' && result.length > 1) {
                    msg += (validateMsg['DocTypeValue'] + '\n');
                    result = false;
                }
            }
        }
    }
    //無專案簽核時
    else {
        var index = 1;
        if ($('#hidIsShowApproveType').val() == '')
            index = index + 1;
        for (var i = 0; i < frm021_d1.length; i++) {
            frm021_d1[i]['LendDate'] = $("div[id=dtpLendDate]").eq(i).find('input').val();
            frm021_d1[i]['RealReturnDate'] = $("div[id=dtpRealReturnDate]").eq(i).find('input').val();
            $('#tableD1 tr:eq(' + index + ') #divDocClass').find('div:nth-child(1)').removeClass('font-red');
            $('#tableD1 tr:eq(' + index + ') #ddlDocNo').parent().parent().find('div:nth-child(1)').removeClass('font-red');
            $('#tableD1 tr:eq(' + index + ') #txtQty').parent().parent().find('div:nth-child(3)').removeClass('font-red');
            $("div[id=lblNeedDateTitle]").eq(i).find('span').removeClass('font-red');
            $("div[id=lblReturnDateTitle]").eq(i).find('span').removeClass('font-red');
            $('#tableD1 tr:eq(' + index + ') #txtRemark').parent().parent().find('div:nth-child(1)').removeClass('font-red');
            $("div[id=lblLendDateTitle]").eq(i).find('span').removeClass('font-red');
            $("div[id=lblRealReturnDateTitle]").eq(i).find('span').removeClass('font-red');
            if (msg == '' && $('#hidIsShowDocClass input').val() == 'Y' && frm021_d1[i]['DocClass'] == '') {
                msg += (validateMsg['rblDocClassValue'] + '\n');
                result = false;
                $('#tableD1 tr:eq(' + index + ') #divDocClass').find('div:nth-child(1)').addClass('font-red');
                if (msg != '') alert(msg);
                return false;
            }
            if (msg == '' && frm021_d1[i]['DocNo'] == '') {
                msg += (validateMsg['ddlDocNoValue'] + '\n');
                result = false;
                $('#tableD1 tr:eq(' + index + ') #ddlDocNo').parent().parent().find('div:nth-child(1)').addClass('font-red');
                if (msg != '') alert(msg);
                return false;
            }
            if (msg == '' && frm021_d1[i]['Qty'] == '') {
                msg += (validateMsg['txtQtyValue'] + '\n');
                result = false;
                $('#tableD1 tr:eq(' + index + ') #txtQty').parent().parent().find('div:nth-child(3)').addClass('font-red');
                if (msg != '') alert(msg);
                return false;
            }
            if (msg == '' && frm021_d1[i]['Qty'] < 1) {
                msg += (validateMsg['txtQtyErrorValue'] + '\n');
                result = false;
                $('#tableD1 tr:eq(' + index + ') #txtQty').parent().parent().find('div:nth-child(3)').addClass('font-red');
                if (msg != '') alert(msg);
                return false;
            }
            if (msg == '' && frm021_d1[i]['NeedDate'] == '') {
                msg += (validateMsg['dtpNeedDateValue'] + '\n');
                result = false;
                $("div[id=lblNeedDateTitle]").eq(i).find('span').addClass('font-red');
                if (msg != '') alert(msg);
                return false;
            }
            if (msg == '' && msg == '' && $('#hidBpStation').val() == '' && frm021_d1[i]['NeedDate'] < today) {
                msg += (validateMsg['dtpNeedDateErrorValue'] + '\n');
                result = false;
                $("div[id=lblNeedDateTitle]").eq(i).find('span').addClass('font-red');
                if (msg != '') alert(msg);
                return false;
            }
            if (msg == '' && $('#hidBpStation').val() == '' && frm021_d1[i]['DocClass'] == '0' && frm021_d1[i]['DocNo'] != '28') {
                if (frm021_d1[i]['ReturnDate'] == '') {
                    msg += (validateMsg['dtpReturnDateValue'] + '\n');
                    result = false;
                    $("div[id=lblReturnDateTitle]").eq(i).find('span').addClass('font-red');
                    if (msg != '') alert(msg);
                    return false;
                }
                if (msg == '' && frm021_d1[i]['ReturnDate'] < today) {
                    msg += (validateMsg['dtpReturnDateErrorValue'] + '\n');
                    result = false;
                    $("div[id=lblReturnDateTitle]").eq(i).find('span').addClass('font-red');
                    if (msg != '') alert(msg);
                    return false;
                }
            }
            if (msg == '' && frm021_d1[i]['Remark'] == '') {
                msg += (validateMsg['txtRemarkValue'] + '\n');
                result = false;
                $('#tableD1 tr:eq(' + index + ') #txtRemark').parent().parent().find('div:nth-child(1)').addClass('font-red');
                if (msg != '') alert(msg);
                return false;
            }
            if (msg == '' && $('#hidBpStation').val() == 'B' && frm021_d1[i]['DocClass'] == '0' && frm021_d1[i]['DocNo'] != '28') {
                if (frm021_d1[i]['LendDate'] == '') {
                    msg += (validateMsg['dtpLendDateValue'] + '\n');
                    result = false;
                    $("div[id=lblLendDateTitle]").eq(i).find('span').addClass('font-red');
                    if (msg != '') alert(msg);
                    return false;
                }
                if (msg == '' && frm021_d1[i]['LendDate'] < today) {
                    msg += (validateMsg['dtpLendDateErrorValue'] + '\n');
                    result = false;
                    $("div[id=lblLendDateTitle]").eq(i).find('span').addClass('font-red');
                    if (msg != '') alert(msg);
                    return false;
                }
                if (msg == '' && frm021_d1[i]['RealReturnDate'] == '') {
                    msg += (validateMsg['dtpRealReturnDateValue'] + '\n');
                    result = false;
                    $("div[id=lblRealReturnDateTitle]").eq(i).find('span').addClass('font-red');
                    if (msg != '') alert(msg);
                    return false;
                }
                if (msg == '' && frm021_d1[i]['RealReturnDate'] < today) {
                    msg += (validateMsg['dtpRealReturnDateErrorValue'] + '\n');
                    result = false;
                    $("div[id=lblRealReturnDateTitle]").eq(i).find('span').addClass('font-red');
                    if (msg != '') alert(msg);
                    return false;
                }
            }
           
            if ($('#hidIsShowApproveType').val() == '' || $('#hidIsShowDocClass input').val() == 'N')
                index = index + 1;
            else
                index = index + 2;
        }

        var set = new Set();
        var result = frm021_d1.filter(item => !set.has(item.DocNo) ? set.add(item.DocNo) : false);
        for (var i = 0; i < result.length; i++) {
            if (msg == '' && result[i]['DocType'] == 'E' && result.length > 1) {
                msg += (validateMsg['DocTypeValue'] + '\n');
                result = false;
            }
        }
    }
    
    
    if (msg != '') alert(msg);

    return msg == '';
}
function setD1ToValue(data) {
    //取得頁面上明細的資料
    var frm021_d1 = data['FormData']["FRM021_D1"];
    var set = new Set();
    //比對明細資料不重複的部分，出現1筆以上，就表示有兩筆不同的資料
    var result = frm021_d1.filter(item => !set.has(item.IsPersonal) ? set.add(item.IsPersonal) : false);
    //若明細資料筆數大於1筆，DcoType和DocNo都存入空值到主表
    if (frm021_d1.length > 1) {
        TOPCO.setFormValue('FRM021', 'DocType', '');
        TOPCO.setFormValue('FRM021', 'DocNo', '');
        //IsPersonal兩筆此欄位值不同，存入'N'到主表
        if (result.length > 1) {
            TOPCO.setFormValue('FRM021', 'IsPersonal', 'N');
        }
        //IsPersonal都相同，直接撈取第1筆的資料存入主表
        else {
            TOPCO.setFormValue('FRM021', 'IsPersonal', result[0]['IsPersonal']);
        }
    }
    //若明細資料筆數等於1筆，直接撈取第1筆的資料存入主表
    else {
        TOPCO.setFormValue('FRM021', 'DocType', frm021_d1[0]['DocType']);
        TOPCO.setFormValue('FRM021', 'DocNo', frm021_d1[0]['DocNo']);
        TOPCO.setFormValue('FRM021', 'IsPersonal', result[0]['IsPersonal']);
    }
}

function addD1Row() {
    var grid = agent.findGridFromTableName('', 'FRM021_D1');//取得BPM明細物件
    grid.appendBlock(0);//增加一行明細
    //無專案簽核時的設定
    $('#tableD1 tr:eq(1) div button').parent().parent().removeClass('d-none');
    $('#tableD1 tr:eq(1) div button').addClass('d-none');
    $('#tableD1 tr:eq(1) div button').parent().parent().parent().find('td').first().removeClass('d-none');
    //有專案簽核時的設定
    if ($('#hidIsShowApproveType').val() == '') {
        $('#thDelete').removeClass('d-none');
        $('#tableD1 tr:eq(2) div button').parent().parent().removeClass('d-none');
        $('#tableD1 tr:eq(2) div button').addClass('d-none');
        $('#thGno').removeClass('d-none');
        $('#tableD1 tr:eq(2) div button').parent().parent().parent().find('td').first().removeClass('d-none');
    }        
}
function delD1Row(obj) {
    var index = parseInt($(obj).parent().parent().parent().find('td span').first().html());
    if (isNaN(index)) return;
    var grid = agent.findGridFromTableName('', 'FRM021_D1');
    grid.deleteBlocks(index - 1, 1);

    var rowcount = $('#tableD1 >tbody >tr').length;

    if (rowcount === 3)
        showdelBtn();
}

//預設明細第一筆資料刪除欄位不顯示
function showdelBtn() {
    //無專案簽核時的設定
    $('#tableD1 tr:eq(1) div button').parent().parent().addClass('d-none');
    $('#tableD1 tr:eq(1) div button').parent().parent().parent().find('td').first().addClass('d-none');
    //有專案簽核時的設定
    if ($('#hidIsShowApproveType').val() == '') {
        $('#thDelete').addClass('d-none'); 
        $('#tableD1 tr:eq(2) div button').parent().parent().addClass('d-none'); 
        $('#thGno').addClass('d-none');
        $('#tableD1 tr:eq(2) div button').parent().parent().parent().find('td').first().addClass('d-none');
    }       
}

function showReturnDate(val, docno, str, el) {
    //若選取為"原件"且文件種類代碼 <>"28"則顯示
    if (val == '0' && docno != '28') {
        $(el).parent().closest('.col-2').addClass('bg-gray');
        return false;
    }
    //否則隱藏且清空欄位值
    else {
        $(el).parent().closest('.col-2').removeClass('bg-gray');
        $(el).parent().closest('.col-4').find('input').val('');
        return true;
    }
}

function showQty(val, str, el) {
    //否則清空欄位且開啟可修改
    if (val != '0') {
        $(el).parent().closest('.col-4').find('input').val('');
        return false;
    }
    //若選取"原件"，則設定為1且設為唯讀
    else {
        $(el).parent().closest('.col-4').find('input').val('1'); 
        return true;
    }
}
//判斷是否為數字
function IsNaN(val, str, el) {
    if (isNaN(val) == true) {
        alert(validateMsg['txtQtyIsNaNValue'] + '\n');
        $(el).find('input').val('');
    }
    return false;
}

function DocNoValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}
function DocTypeValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').attr('doctype'));
    return true;
}
function IsPersonalValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').attr('ispersonal'));
    return true;
}
function FormatTypeValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}

//格式化日期字串為yyyy-MM-dd
function formatInputDate(date) {
    var year = date.getFullYear();
    var mon = date.getMonth() + 1;
    var day = date.getDate();

    return year + "-" + (mon < 10 ? ('0' + mon) : mon) + "-" + (day < 10 ? ('0' + day) : day);
}

function GetFormatDate(val, stre, el) {
    $(el).find('span').append(val.substring(0, 10).replace(/-/g, '/'));
    return false;
}

//JS Filter並組成下拉選項的作法(先保留)
//function showDoc(val, doc, str, el) {
//    var options = "<option value=''></option>";
//    var data = JSON.parse(doc);
//    var docno = data.filter(function (obj) {
//        return obj.DocClass === val;
//    }).map(obj => { return obj.DocNo });
//    var docname = data.filter(function (obj) {
//        return obj.DocClass === val;
//    }).map(obj => { return obj.DocName });
//    for (var i = 0; i < docno.length; i++) {
//        options += "<option value='" + docno[i] + "'>" + docname[i] + "</option>";
//    }
//    $(el).find('select').html(options);
//    return false;
//}