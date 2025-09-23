var formId = "FRMInternalClass";

function applyDoTransaction(data) {
    TOPCO.tempData = data;//固定用法，將區域變數指定給全域，這樣在AJAX呼叫後才指定的到(call by ref)

    if (!validation(data)) return false;
    var frmInternalClass = data['FormData']['FRMInternalClass'];
   
    var resultData = TOPCO.ajax('../../Handlers/eFormInternalClass.ashx?method=DoTransaction', data['FormData']);
    TOPCO.setFormValue('FRMInternalClass', 'DestinationUserA', resultData.DestinationUserA);

    return true;
}

function approveDoTransaction(data) {
    TOPCO.tempData = data;//固定用法，將區域變數指定給全域，這樣在AJAX呼叫後才指定的到(call by ref)

    if (!validation(data)) return false;

    return true;
}

function validation(data) {
    debugger;
    var bpStation = $("#hfBpStation").val();
    //if (validateMsg === undefined) return true;
    var msg = '';
    var msgTRUE = '';
    var RegisterLimit = '';
    var frmInternalClass = data['FormData']['FRMInternalClass'];
    debugger;
    $.ajax({
        type: 'Post',
        url: '../../Handlers/eFormInternalClass.ashx?method=CheckRegisterLimitClass&ClassID=' + frmInternalClass['ClassID'],
        async: false,
        success: function (result) {
            var data = JSON.parse(result);
            RegisterLimit = data;
            return data.success;
        },
        error: function (jqXHR, textStatus, errorThrown) {
        }
    });
    debugger;

    if (RegisterLimit == 'false') {
        msg += (validateMsg['txtRegisterLimitValue'] + '\n');
    }
    debugger;
    if (RegisterLimit == 'true') {
        debugger;
        $.ajax({
            type: 'Post',
            url: '../../Handlers/eFormInternalClass.ashx?method=RefreshRegisterInfo&ClassID=' + frmInternalClass['ClassID'] + '&empNo=' + data['FormData']['APP_EFORM_COMMON']['ApplyEmpNo'],
            async: false,
            success: function (result) {
                var data = JSON.parse(result);
                return data.success;
            },
            error: function (jqXHR, textStatus, errorThrown) {
            }
        });
    }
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
        url: '../../Handlers/eFormInternalClass.ashx?method=GetClass&ClassID=' + val,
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



