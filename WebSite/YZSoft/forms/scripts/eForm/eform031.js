function applyDoTransaction(data, action) {
    var bpStation = $("#hidBpStation").val();
    TOPCO.tempData = data;

    //取得會簽人員
    var cosignusers = TOPCO.getCosignUsers().map(function (cos) {
        return cos.CosignUser;
    })

    if (!validation(data, action)) return false;

    if (bpStation == "C") {
        setCValue(data);
    }

    doTransactionresult = false;

    TOPCO.showLoading();
    $.ajax({
        type: 'Post',
        url: '../../Handlers/eForm031.ashx' + window.location.search + '&method=DoTransaction',
        async: false,
        data: JSON.stringify(data['FormData']),
        success: function (result) {

            try {
                var data = JSON.parse(result);

                //將要寫入的資料補充進去
                if (data.BpStation == "") {
                    //會簽人員包含階層主管
                    //TOPCO.confirm在這邊第一次applyDoTransaction判斷後還要再次進applyDoTransaction，較麻煩
                    //直接使用一般的confirm
                    var arrB = data.DestinationUserB.split(';'); //取階層主管轉陣列
                    var intersection = $(cosignusers).filter(arrB).toArray() //取會簽人員和階層主管的交集，有交集就是重複
                    if (cosignusers.length > 0 && data.DestinationUserB != null && intersection.length > 0) {
                        var isConfirm = confirm(validateMsg['CosignUserIndexOfValue']);
                        if (!isConfirm) return;
                    }
                    setValue();
                }
                var resultData = JSON.parse(result);
                if (resultData == null) {
                    doTransactionresult = false;
                    return;
                }
                //更新各節點簽核人員
                for (let i = 0; i < Object.keys(resultData).length; i++) {
                    var key = Object.keys(resultData)[i];
                    var val = resultData[key];
                    if (val != null) {
                        TOPCO.setFormValue('FRM031', key, val);
                    }
                }

                if (bpStation == "D") {
                    //多位接案人狀況
                    //var disposelist = [];
                    //if ($('#hidDisposeList input').val() != '') {
                    //    disposelist.push($('#hidDisposeList input').val());
                    //}
                    //var newdisposelist = $("#txtDisposeList textarea").val();
                    //if (newdisposelist != '') {
                    //    disposelist.push(newdisposelist);
                    //}
                    //TOPCO.setFormValue('FRM031', 'DisposeList', disposelist.join("<br><br>"));
                    TOPCO.setFormValue('FRM031', 'ExpfinishDate', $("div[id=lblExpfinishDateD]").eq(0).find('span').text());
                    if ($("div[id=lblActfinishDateD]").eq(0).find('span').text() != '') {
                        TOPCO.setFormValue('FRM031', 'ActfinishDate', $("div[id=lblActfinishDateD]").eq(0).find('span').text());
                    }
                    if ($("div[id=lblDeliveryDateD]").eq(0).find('span').text() != '') {
                        TOPCO.setFormValue('FRM031', 'DeliveryDate', $("div[id=lblDeliveryDateD]").eq(0).find('span').text());
                    }
                }
                if (bpStation == "G" || bpStation == "FINISH") {
                    setGValue();
                    if (bpStation == "FINISH") {
                        var empNo = $("#atcProgramManager_txt_Value").val();
                        var empName = $("#atcProgramManager_txt_Text").val();
                        if (empNo != '' && empName != '') {
                            TOPCO.setFormValue('FRM031', 'HasProgramManager', 'Y');
                        }
                        else {
                            TOPCO.setFormValue('FRM031', 'HasProgramManager', 'N');
                        }
                    }
                }
            } catch (e) {
                doTransactionresult = false;
                return;
            }

            TOPCO.showLoading(false);
            doTransactionresult = true;
        },
        error: function (jqXHR, textStatus, errorThrown) {
            TOPCO.showLoading(false);
            doTransactionresult = false;
            return;
        }
    });

    return doTransactionresult;
}
function validation(data, action) {
    var msg = '';
    var frm031 = data['FormData']['FRM031'];
    frm031['DisposeList'] = $("#txtDisposeList textarea").val();
    frm031["ReceiveEmpNo"] = $("#atcReceiver_txt_Value").val();
    frm031["ProgramManager"] = $("#atcProgramManager_txt_Value").val();

    $("div[id=lblSystemTitle]").find('span').removeClass('font-red');
    $("div[id=lblrblRequireClassTitle]").find('span').removeClass('font-red');
    $("div[id=lblFrequencyTitle]").find('span').removeClass('font-red');
    $("div[id=lblGistTitle]").find('span').removeClass('font-red');
    $("div[id=lblRequireListTitle]").find('span').removeClass('font-red');
    $("div[id=lblBenefitTitle]").find('span').removeClass('font-red');
    if ($('#hidBpStation').val() == '') {
        if (frm031['SystemId'] == '') {
            msg += (validateMsg['ddlSystemValue'] + '\n');
            result = false;
            $("div[id=lblSystemTitle]").find('span').addClass('font-red');
            if (msg != '') alert(msg);
            return false;
        }
        if (frm031['RequireClass'] == '') {
            msg += (validateMsg['rblRequireClassValue'] + '\n');
            result = false;
            $("div[id=lblrblRequireClassTitle]").find('span').addClass('font-red');
            if (msg != '') alert(msg);
            return false;
        }
        if (frm031['FrequencyType'] == '') {
            msg += (validateMsg['ddlFrequencyValue'] + '\n');
            result = false;
            $("div[id=lblFrequencyTitle]").find('span').addClass('font-red');
            if (msg != '') alert(msg);
            return false;
        }
        else {
            if (frm031['FrequencyType'] == '5' && (frm031['Frequency'] == '' || frm031['Frequency'].replace(/(^\s*)|(\s*$)/g, "").length == 0)) {
                msg += (validateMsg['txtFrequencyValue'] + '\n');
                result = false;
                $("div[id=lblFrequencyTitle]").find('span').addClass('font-red');
                if (msg != '') alert(msg);
                return false;
            }
        }
        if (frm031['Gist'] == '' || frm031['Gist'].replace(/(^\s*)|(\s*$)/g, "").length == 0) {
            msg += (validateMsg['txtGistValue'] + '\n');
            result = false;
            $("div[id=lblGistTitle]").find('span').addClass('font-red');
            if (msg != '') alert(msg);
            return false;
        }
        if (frm031['Gist'].length > 100) {
            msg += (validateMsg['gistMaxLen'] + frm031['Gist'].length + '\n');
            result = false;
            $("div[id=lblGistTitle]").find('span').addClass('font-red');
            if (msg != '') alert(msg);
            return false;
        }
        if (frm031['RequireList'] == '' || frm031['RequireList'].replace(/(^\s*)|(\s*$)/g, "").length == 0) {
            msg += (validateMsg['txtRequireListValue'] + '\n');
            result = false;
            $("div[id=lblRequireListTitle]").find('span').addClass('font-red');
            if (msg != '') alert(msg);
            return false;
        }
        if (frm031['RequireList'].length > 1000) {
            msg += (validateMsg['requireListMaxLen'] + frm031['RequireList'].length +'\n');
            result = false;
            $("div[id=lblRequireListTitle]").find('span').addClass('font-red');
            if (msg != '') alert(msg);
            return false;
        }
        if (frm031['Benefit'] == '' || frm031['Benefit'].replace(/(^\s*)|(\s*$)/g, "").length == 0) {
            msg += (validateMsg['txtBenefitValue'] + '\n');
            result = false;
            $("div[id=lblBenefitTitle]").find('span').addClass('font-red');
            if (msg != '') alert(msg);
            return false;
        }
    }
    if ($('#hidBpStation').val() == 'C') {
        if (frm031['ForwardEmpNo'] == '' && frm031["ReceiveEmpNo"] == '') {
            msg += (validateMsg['atcReceiverValue'] + '\n');
            if (msg != '') alert(msg);
            return false;
        }
        if (frm031['ForwardEmpNo'] != '' && frm031['ForwardEmpNo'] == YZSoft.LoginUser.Account && frm031["ReceiveEmpNo"] == '') {
            msg += (validateMsg['atcReceiverValue'] + '\n');
            if (msg != '') alert(msg);
            return false;
        }
    }
    if ($('#hidBpStation').val() == 'D' && action != '存檔') {
        var grid = agent.findGridFromTableName('', 'FRM031_D1');//取得BPM明細物件
        var length = agent.findGridFromTableName('', 'FRM031_D1').getBlockCountDom();//獲取當前明細表總行數
        if (length < 1) {
            msg += (validateMsg['d1NoDataValue'] + '\n');
            if (msg != '') alert(msg);
            return false;
        }
        else {
            var actfinishdate = [];
            var deliverydate = [];
            for (var i = 0; i < grid.Blocks.length; i++) {
                if ($("div[id=lblActfinishDateD]").eq(i).find('span').text() != '') {
                    actfinishdate.push($("div[id=lblActfinishDateD]").eq(i).find('span').text());
                }
                if ($("div[id=lblDeliveryDateD]").eq(i).find('span').text() != '') {
                    deliverydate.push($("div[id=lblDeliveryDateD]").eq(i).find('span').text());
                }
            }
            if (actfinishdate.length == 0) {
                msg += (validateMsg['lblActfinishDateDValue'] + '\n');
                if (msg != '') alert(msg);
                return false;
            }
            if (deliverydate.length == 0) {
                msg += (validateMsg['lblDeliveryDateDValue'] + '\n');
                if (msg != '') alert(msg);
                return false;
            }
        }
        if (frm031['DisposeList'] == '' || frm031['DisposeList'].replace(/(^\s*)|(\s*$)/g, "").length == 0) {
            msg += (validateMsg['txtDisposeListValue'] + '\n');
            if (msg != '') alert(msg);
            return false;
        }
    }
    if ($('#hidBpStation').val() == 'E') {
        frm031["CheckDate"] = $('#dtpCheckDate input').val();
        if (frm031["CheckList"] == '' || frm031['CheckList'].replace(/(^\s*)|(\s*$)/g, "").length == 0) {
            msg += (validateMsg['txtCheckListValue'] + '\n');
            if (msg != '') alert(msg);
            return false;
        }
        if (frm031["CheckDate"] == '') {
            msg += (validateMsg['dtpCheckDateValue'] + '\n');
            if (msg != '') alert(msg);
            return false;
        }
    }
    if ($('#hidBpStation').val() == 'G') {
        if (frm031["ProgramManager"] == '') {
            msg += (validateMsg['atcProgramManagerValue'] + '\n');
            if (msg != '') alert(msg);
            return false;
        }
    }
    if ($('#hidBpStation').val() == 'FINISH' && frm031["ProgramManager"] == YZSoft.LoginUser.Account) {
        //送出表單即可，無需再次選取相同程式管理人!
        msg += (validateMsg['atcProgramManagerErrValue'] + '\n');
        if (msg != '') alert(msg);
        return false;
    }

    if (msg != '') alert(msg);

    return msg == '';
}

function isHidetxtFrequency(val) {
    var $div = $('div.txtFrequency');//抓取需要顯示或隱藏的物件
    $('#txtFrequency input').val('');//清空原先輸入資料
    if (val == '5') {
        $div.removeClass('d-none');//移除隱藏樣式
        return false;
    }
    $div.addClass('d-none');//設定隱藏樣式
    return true;
}

function SystemValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}
function RequireClassValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return true;
}
function FrequencyTypeValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}

//新增接案人
function addReceiver() {
    var receiver = $("#atcReceiver_txt_Value").val();
    var receiverName = $("#atcReceiver_txt_Text").val();

    if (receiver != null && receiver != "") {
        if ($("#receiverTable td:contains('" + receiverName + "')").length > 0) {
            alert(validateMsg["hasReceiver"]);
            $("#atcReceiver_txt_Text").val("");
            setTimeout(function () { $("#atcReceiver input").focus(); }, 3000);
            return;
        }

        appendUsage($("#receiverTable > tbody:last-child"), receiver, receiverName);

        $("#atcReceiver_txt_Value").val("");
        $("#atcReceiver_txt_Text").val("");
        $("#atcReceiver input").focus();

        return;
    }
}
//附加新增人員至使用人員名單列表
function appendUsage(selectedTable, usagerNo, usagerName) {

    selectedTable.append(getAppendUsageHtml(usagerNo, usagerName));
}
//取得附加新增人員至使用人員名單列表的HTML
function getAppendUsageHtml(usagerNo, usagerName) {
    var usagerHtml = "<tr>";
    if ($("#hfIsReject").val() != "Y") {
        usagerHtml += "<td><a onclick='removeUsager(this);' style='cursor: pointer;'><img src='../../images/eform/trash.gif' style='border-width: 0px;'><span>" + $("#lblDeleteButton").text() + "</span></a></td>";
    }
    else {
        usagerHtml += "<td></td>";
    }
    usagerHtml += "<td>" + usagerNo + "</td>";
    usagerHtml += "<td>" + usagerName + "</td>";
    usagerHtml += "</tr>";

    return usagerHtml;
}
//按下使用人員名單列表的人員刪除按鈕
function removeUsager(target) {
    $(target).closest("tr").remove();
}

function addD1Row() {
    var now = new Date(); //當前日期
    var today = formatInputDate(now);
    var grid = agent.findGridFromTableName('', 'FRM031_D1');//取得BPM明細物件
    var length = agent.findGridFromTableName('', 'FRM031_D1').getBlockCountDom();//獲取當前明細表總行數
    //檢核必填欄位：若預計完成日、工時估算及更新說明欄位未填寫
    if ($('#dtpExpfinishDate input').val() == '' || $('#txtExpfinishHour input').val() == '' || $('#txtUpdateList textarea').val() == '') {
        alert(validateMsg['d1Value']);
        return;
    }
    if ($('#txtUpdateList textarea').val().replace(/(^\s*)|(\s*$)/g, "").length == 0) {
        alert(validateMsg['d1Value']);
        return;
    }
    //若預計完成日小於接單日期
    if (formatInputDate(new Date($('#dtpExpfinishDate input').val())) < formatInputDate(new Date($('#lblAcceptDate span').text()))) {
        alert(validateMsg['dtpExpfinishDateValue']);
        return;
    }
    //若實際完成日不為空 且 實際完成日小於接單日期
    if ($('#dtpActfinishDate input').val() != '' && formatInputDate(new Date($('#dtpActfinishDate input').val())) < formatInputDate(new Date($('#lblAcceptDate span').text()))) {
        alert(validateMsg['dtpActfinishDateValue']);
        return;
    }
    //若交付驗收日不為空 且 交付驗收日小於接單日期
    if ($('#dtpDeliveryDate input').val() != '' && formatInputDate(new Date($('#dtpDeliveryDate input').val())) < formatInputDate(new Date($('#lblAcceptDate span').text()))) {
        alert(validateMsg['dtpDeliveryDateValue']);
        return;
    }
    var text = $('#txtUpdateList textarea').val();
    text = text.replaceAll(' ', '');
    text = text.replaceAll('\r\n', '');
    text = text.replaceAll('\n', '');
    text = text.replaceAll('\n\r', '');
    text = text.replaceAll('\r', '');
    //檢核輸入資料與前一筆資料是否相同。若更新歷程的明細有資料，最後一筆欄位有值的資料與目前輸入欄位的值相同時
    if (length > 0 &&
        (formatInputDate(new Date($('#dtpExpfinishDate input').val())) == formatInputDate(new Date($("div[id=lblExpfinishDateD]").eq(0).find('span').text())))
        && (formatInputDate(new Date($('#dtpActfinishDate input').val())) == formatInputDate(new Date($("div[id=lblActfinishDateD]").eq(0).find('span').text())))
        && (formatInputDate(new Date($('#dtpDeliveryDate input').val())) == formatInputDate(new Date($("div[id=lblDeliveryDateD]").eq(0).find('span').text())))
        && ($('#txtExpfinishHour input').val() == $("div[id=lblExpfinishHourD]").eq(0).find('span').text())
        && (text == $("div[id=uctUpdateList_lblData]").eq(0).text())
    ) {
        alert(validateMsg['d1SameValue']);
        return;
    }
    grid.insertBlockAbove(0, 1);//在第一行前面添加一行
    $("div[id=lblExpfinishDateD]").eq(0).find('span').text(formatInputDate(new Date($('#dtpExpfinishDate input').val())));
    $("div[id=hidExpfinishDateD]").eq(0).find('input').val(formatInputDate(new Date($('#dtpExpfinishDate input').val())));
    $("div[id=lblExpfinishHourD]").eq(0).find('span').text($('#txtExpfinishHour input').val());
    if ($('#dtpActfinishDate input').val() != '') {
        $("div[id=lblActfinishDateD]").eq(0).find('span').text(formatInputDate(new Date($('#dtpActfinishDate input').val())));
        $("div[id=hidActfinishDateD]").eq(0).find('input').val(formatInputDate(new Date($('#dtpActfinishDate input').val())));
    }
    if ($('#dtpDeliveryDate input').val() != '') {
        $("div[id=lblDeliveryDateD]").eq(0).find('span').text(formatInputDate(new Date($('#dtpDeliveryDate input').val())));
        $("div[id=hidDeliveryDateD]").eq(0).find('input').val(formatInputDate(new Date($('#dtpDeliveryDate input').val())));
    }

    var $uctUpdateList_hidData = $("div[id=uctUpdateList_hidData]").eq(0).find('textarea');
    $uctUpdateList_hidData.val($('#txtUpdateList textarea').val());
    XFormOnChange(document.getElementById('uctUpdateList_hidData'));

    $("div[id=lblExpfinishDateD]").eq(0).find('span').addClass('text-primary');
    $("div[id=lblExpfinishHourD]").eq(0).find('span').addClass('text-primary');
    $("div[id=lblActfinishDateD]").eq(0).find('span').addClass('text-primary');
    $("div[id=lblDeliveryDateD]").eq(0).find('span').addClass('text-primary');
    $("div[id=lblUpdateList]").eq(0).find('span').addClass('text-primary');
    $("div[id=uctUpdateList_lblData]").eq(0).addClass('text-primary');
    $("div[id=lblXDateTime]").eq(0).find('span').text(today);
    $("div[id=hidXDateTime]").eq(0).find('input').val(today);
    $("div[id=hidDocSeq]").eq(0).find('input').val($('#hidDataTid').val() + '_' + length);
    for (var i = 1; i < grid.Blocks.length; i++) {
        $("div[id=lblExpfinishDateD]").eq(i).find('span').removeClass('text-primary');
        $("div[id=lblExpfinishHourD]").eq(i).find('span').removeClass('text-primary');
        $("div[id=lblActfinishDateD]").eq(i).find('span').removeClass('text-primary');
        $("div[id=lblDeliveryDateD]").eq(i).find('span').removeClass('text-primary');
        $("div[id=lblUpdateList]").eq(i).find('span').removeClass('text-primary');
        $("div[id=uctUpdateList_lblData]").eq(i).removeClass('text-primary');
    }
    //$('#dtpExpfinishDate input').val('');
    //$('#txtExpfinishHour input').val('');
    //$('#dtpActfinishDate input').val('');
    //$('#dtpDeliveryDate input').val('');
    $('#txtUpdateList textarea').val('');

    PostSave(this, false);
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
function setValue() {
    if ($('#ddlFrequencyType select').val() == '5') {
        TOPCO.setFormValue('FRM031', 'Frequency', $('#txtFrequency input').val());
    }
    else {
        TOPCO.setFormValue('FRM031', 'Frequency', $('#hidFrequency input').val());
    }
}
function setCValue(data) {
    var receivers = [];
    var receiversDetail = [];

    //單位接案人狀況
    var empNo = $("#atcReceiver_txt_Value").val();
    var empName = $("#atcReceiver_txt_Text").val();
    if (empNo != '' && empName != '') {
        receivers.push(empNo);
        receiversDetail.push(empNo + "_" + empName);
    }

    //多位接案人狀況
    //$("#receiverTable tbody tr").each(function () {
    //    var empNo = $(this).find("td:nth-child(2)").text();
    //    var empName = $(this).find("td:nth-child(3)").text();


    //    if (receivers.indexOf(empNo) < 0) {
    //        receivers.push(empNo);
    //        receiversDetail.push(empNo + "_" + empName);
    //    }
    //});

    var frm031 = data['FormData']['FRM031'];
    TOPCO.setFormValue('FRM031', 'HasForward ', "N");
    if (frm031["ForwardBpRoleName"] != '') {
        if (frm031["ForwardEmpNo"] != YZSoft.LoginUser.Account) {
            TOPCO.setFormValue('FRM031', 'MisAdminBpRoleId', $('#ddlForwardBpRole select').val());
            TOPCO.setFormValue('FRM031', 'HasForward ', "Y");
        }
    }
    else {
        if (receivers.length != 0) {
            var id = '#ddlForwardBpRole [value=\"' + frm031["MisAdminBpRoleId"] + '\"]';
            var bprolename = $(id).text();
            TOPCO.setFormValue('FRM031', 'ForwardEmpNo', YZSoft.LoginUser.Account);
            TOPCO.setFormValue('FRM031', 'ForwardBpRoleName', bprolename);
        }
    }

    TOPCO.setFormValue('FRM031', 'ReceiveEmpNo', receivers.join(";"));
    TOPCO.setFormValue('FRM031', 'ReceiveEmpDetail', receiversDetail.join(";"));
}

function setGValue() {
    var programanagers = [];
    var programanagersDetail = [];
    if ($('#hidProgramManager input').val() != '') {
        programanagers.push($('#hidProgramManager input').val());
    }
    if ($('#hidProgramManagerDetail input').val() != '') {
        programanagersDetail.push($('#hidProgramManagerDetail input').val());
    }
    var empNo = $("#atcProgramManager_txt_Value").val();
    var empName = $("#atcProgramManager_txt_Text").val();
    if (empNo != '' && empName != '' && programanagers.indexOf(empNo) < 0) {
        programanagers.push(empNo);
        programanagersDetail.push(empNo + "_" + empName);
    }

    TOPCO.setFormValue('FRM031', 'ProgramManager', programanagers.join(";"));
    TOPCO.setFormValue('FRM031', 'ProgramManagerDetail', programanagersDetail.join(";"));
}

function ForwardValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').attr('memberempno'));
    return true;
}
function ForwardBpRoleValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}
function EnabledatcReceiver(val, e, target) {
    if (val === '' || val === YZSoft.LoginUser.Account) {
        $('#atcReceiver_txt_Text').attr('disabled', false);
    }
    else {
        $('#atcReceiver_txt_Text').val('');
        $("#atcReceiver_txt_Value").val('');
        $('#atcReceiver_txt_Text').attr('disabled', true);
    }
}
function GetEmpName(val, e, target) {
    if (val.indexOf(";") != -1) {
        var strAry = val.split(';');
        var str = [];
        for (var i = 0; i < strAry.length; i++) {
            var name = strAry[i].split('_');
            str.push(name[1]);
        }
        str = str.join(";");
        $(target).find('span').append(str);
    }
    else {
        var name = val.split('_');
        $(target).find('span').append(name[1]);
    }
    return false;
}

function SendMail() {
    var tid = $("#hidDataTid").val();

    if (tid != "" && tid != undefined) {
        param = "&tid=" + tid;

        $.ajax({
            type: 'Get',
            url: '../../Handlers/eForm031.ashx?method=SendRemindEmail' + param,
            async: false,
            success: function (result) {
                var data = JSON.parse(result);

                return data.success;
            },
            error: function (jqXHR, textStatus, errorThrown) {
            }
        });
    }
}

//判斷是否為數字
function IsNaN(val, str, el) {
    if (isNaN($(el).find('input').val())) {
        alert(validateMsg['IsNaNValue'] + '\n');
        $(el).find('input').val('');
    }
    else {
        $(el).find('input').val($(el).find('input').val().replace(/\D/g, ''));
    }
    return false;
}