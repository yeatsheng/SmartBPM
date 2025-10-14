var formId = "FRM223";

function draftDoTransaction(data) {
    debugger;
    data['FormData']['FRM223']['ClassID'] = $('#lblClassID .yz-xform-field-label').val;
    data['FormData']['FRM223']['ClassContent'] = $('#lblClassContent .yz-xform-field-label').val;
    data['FormData']['FRM223']['ClassTime'] = $('#lblClassTime .yz-xform-field-label').val;
    data['FormData']['FRM223']['ClassLimit'] = $('#lblClassLimit .yz-xform-field-label').val;
    TOPCO.tempData = data;//固定用法，將區域變數指定給全域，這樣在AJAX呼叫後才指定的到(call by ref)
    return true;
}
function applyDoTransaction(data) {
    TOPCO.tempData = data;//固定用法，將區域變數指定給全域，這樣在AJAX呼叫後才指定的到(call by ref)

    if (!validation(data)) return false;
    var frm223 = data['FormData']['FRM223'];
   
    var resultData = TOPCO.ajax('../../Handlers/eForm223.ashx?method=DoTransaction', data['FormData']);
    TOPCO.setFormValue('FRM223', 'DestinationUserA', resultData.DestinationUserA);

    $.ajax({
        type: 'Post',
        url: '../../Handlers/eForm223.ashx?method=RefreshRegisterInfo&ClassID=' + frm223['ClassID'] + '&empNo=' + data['FormData']['APP_EFORM_COMMON']['ApplyEmpNo'] + '&empName=' + data['FormData']['APP_EFORM_COMMON']['ApplyEmpName'] + '&ClassName=' + frm223['ClassContent'],
        async: false,
        success: function (result) {
            var data = JSON.parse(result);
            return data.success;
        },
        error: function (jqXHR, textStatus, errorThrown) {
        }
    });
    return true;
}

function approveDoTransaction(data) {
    TOPCO.tempData = data;//固定用法，將區域變數指定給全域，這樣在AJAX呼叫後才指定的到(call by ref)

    return true;
}

function validation(data) {
    debugger;
    var bpStation = $("#hfBpStation").val();
    //if (validateMsg === undefined) return true;
    var msg = '';
    var msgTRUE = '';
    var RegisterLimit = '';
    var RegisterAgain = '';
    var frm223 = data['FormData']['FRM223'];
    debugger;
    // Regex檢查是否有選擇課程(ClassID是否合法)
    var ClassIDRegex = /^[0-9]{4}(0[1-9]|1[0-2])[0-9]{3}$/;
    if (!ClassIDRegex.test(frm223['ClassID'])) {
        msg += (validateMsg['txtChooseClassValue'] + '\n');
        // 沒選擇直接跳提醒
        alert(msg + msgTRUE);
        return msg == '';
    }
    debugger;
    // 檢查是否報名過
    $.ajax({
        type: 'Post',
        url: '../../Handlers/eForm223.ashx?method=CheckRegisterAgain&EmpNo=' + YZSoft.LoginUser.Account + '&ClassID=' + frm223['ClassID'],
        async: false,
        success: function (result) {
            var data = JSON.parse(result);
            RegisterAgain = data;
            return data.success;
        },
        error: function (jqXHR, textStatus, errorThrown) {
        }
    });

    if (RegisterAgain == 'false') {
        msg += (validateMsg['txtRegisterAgainValue'] + '\n');
    }
    debugger;

    // 檢查是否超出報名上限
    $.ajax({
        type: 'Post',
        url: '../../Handlers/eForm223.ashx?method=CheckRegisterLimitClass&ClassID=' + frm223['ClassID'],
        async: false,
        success: function (result) {
            var data = JSON.parse(result);
            RegisterLimit = data;
            return data.success;
        },
        error: function (jqXHR, textStatus, errorThrown) {
        }
    });

    if (RegisterLimit == 'false') {
        msg += (validateMsg['txtRegisterLimitValue'] + '\n');
    }
    debugger;

    if (msg != '') alert(msg + msgTRUE);

    return msg == '' ;
}
function ClassContentChange(val) {
    var ClassContentList = '';
    if (val == '') {
        return val;
    }
    $.ajax({
        type: 'Post',
        url: '../../Handlers/eForm223.ashx?method=GetClass&ClassID=' + val,
        async: false,
        success: function (result) {
            console.log('success', result);
            var data = JSON.parse(result);
            ClassContentList = data;
            return data.success;
        },
        error: function (jqXHR, textStatus, errorThrown) {
        }
    });
    var GetClassContent = ClassContentList.split("§");

    var GetClassdetail = '';
    GetClassdetail = GetClassContent[0].split("Φ");
    $('#lblClassID .yz-xform-field-label').text(val);
    $('#lblClassContent .yz-xform-field-label').text(GetClassdetail[0]);
    $('#lblClassTime .yz-xform-field-label').text(GetClassdetail[1]);
    $('#lblClassLimit .yz-xform-field-label').text(GetClassdetail[2]);
    return "";
}

function addD2Row() {
    debugger;
    var grid = agent.findGridFromTableName('', 'FRM223_D1');
    grid.appendBlock(0);
}

function deleteD2Row(obj) {
    var $btn = $(obj);
    debugger;
}