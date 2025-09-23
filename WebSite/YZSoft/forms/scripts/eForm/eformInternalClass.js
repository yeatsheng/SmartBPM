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
    $.ajax({
        type: 'Post',
        url: '../../Handlers/eFormInternalClass.ashx?method=CheckRegisterLimit&ClassID=' + frmInternalClass['ClassID'],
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
    if (RegisterLimit == 'true') {
        $.ajax({
            type: 'Post',
            url: '../../Handlers/eFormInternalClass.ashx?method=RefreshRegisterInfo&ClassID=' + frmInternalClass['ClassID'] + '&empNo=' + frmInternalClass['RegisterUser'],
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
    debugger;
    var ClassContentList = '';
    if (val == '') {
        return val;
    }
    $.ajax({
        type: 'Post',
        url: '../../Handlers/eFormInternalClass.ashx?method=GetClass&ClassID=' + val,
        async: false,
        data: JSON.stringify(data['FormData']),
        success: function (result) {
            var data = JSON.parse(result);
            ClassContentList = data;
            return data.success;
        },
        error: function (jqXHR, textStatus, errorThrown) {
        }
    });
    debugger;
    var GetClassContent = ClassContentList.split("§");

    debugger;
    var GetClassdetail = '';
    GetClassdetail = GetClassContent[0].split("Φ");
    $('#lblClassContent .yz-xform-field-label').text(GetClassdetail[0]);
    $('#lblClassTime .yz-xform-field-label').text(GetClassdetail[1]);
    $('#lblClassLimit .yz-xform-field-label').text(GetClassdetail[2]);
    return "";
}



