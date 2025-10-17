var formId = "FRM223";

function draftDoTransaction(data) {
    debugger;
    data['FormData']['FRM223']['ClassID'] = $('#lblClassID .yz-xform-field-label')[0].textContent;
    data['FormData']['FRM223']['ClassContent'] = $('#lblClassContent .yz-xform-field-label')[0].textContent;
    data['FormData']['FRM223']['ClassTime'] = $('#lblClassTime .yz-xform-field-label')[0].textContent;
    data['FormData']['FRM223']['ClassLimit'] = $('#lblClassLimit .yz-xform-field-label')[0].textContent;
    TOPCO.tempData = data;//固定用法，將區域變數指定給全域，這樣在AJAX呼叫後才指定的到(call by ref)
    return true;
}
function applyDoTransaction(data) {
    TOPCO.tempData = data;//固定用法，將區域變數指定給全域，這樣在AJAX呼叫後才指定的到(call by ref)
    debugger;
    if (!validation(data)) return false;
    var frm223 = data['FormData']['FRM223'];
    var grid = agent.findGridFromTableName('', 'FRM223_D1');
   
    var resultData = TOPCO.ajax('../../Handlers/eForm223.ashx?method=DoTransaction', data['FormData']);
    TOPCO.setFormValue('FRM223', 'DestinationUserA', resultData.DestinationUserA);

    // 加入所有d1中的課程
    for (let i = 0; i < grid.Blocks.length; i++) {
        $.ajax({
            type: 'Post',
            url: '../../Handlers/eForm223.ashx?method=RefreshRegisterInfo&ClassID=' + grid.Blocks[i].Eles[3]._value,
            async: false,
            success: function (result) {
                var data = JSON.parse(result);
                return data.success;
            },
            error: function (jqXHR, textStatus, errorThrown) {
            }
        });
    }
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
    var frm223 = data['FormData']['FRM223'];
    var grid = agent.findGridFromTableName('', 'FRM223_D1');
    debugger;
    // 檢查grid中有沒有資料
    if (grid.Blocks.length == 0) {
        msg += (validateMsg['txtChooseClassValue'] + '\n');
        // 沒資料直接跳提醒
        alert(msg + msgTRUE);
        return msg == '';
    }
    debugger;
    for (let i = 0; i < grid.Blocks.length; i++) {
        // 檢查是否報名過 改為去d1檢查
        var RegisterLimit = '';
        var RegisterAgain = '';
        $.ajax({
            type: 'Post',
            url: '../../Handlers/eForm223.ashx?method=CheckRegisterAgain&EmpNo=' + YZSoft.LoginUser.Account + '&ClassID=' + grid.Blocks[i].Eles[3]._value,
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
            msg += (validateMsg['txtRegisterAgainValue'] + ' ' + grid.Blocks[i].Eles[4]._value + '\n');
        }

        // 檢查報名的課程是否超出報名上限
        $.ajax({
            type: 'Post',
            url: '../../Handlers/eForm223.ashx?method=CheckRegisterLimitClass&ClassID=' + grid.Blocks[i].Eles[3]._value,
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
            msg += (grid.Blocks[i].Eles[4]._value + ' ' + validateMsg['txtRegisterLimitValue'] + '\n');
        }
        debugger;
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
    var msg = '';
    var msgTRUE = '';
    var grid = agent.findGridFromTableName('', 'FRM223_D1');
    var t = grid.Blocks.length;
    var ddlID = $('#ddlClassName select')[0].options.selectedIndex;
    var classID = parseInt($('#lblClassID .yz-xform-field-label')[0].textContent);
    var className = $('#ddlClassName select')[0].options[ddlID].innerText;
    // 檢查未選擇課程
    if (ddlID == 0) {
        msg += (validateMsg['txtChooseClassValue'] + '\n');
        alert(msg + msgTRUE);
        return;
    }
    // 檢查是否選擇到重複課程
    for (let i = 0; i < t;i++) {
        if (classID == grid.Blocks[i].Eles[3]._value) {
            msg += (validateMsg['txtChoosedAgainValue'] + '\n');
            alert(msg + msgTRUE);
            return;
        }
    }
    // 檢查完畢新增選擇課程
    grid.appendBlock(0);
    grid.Blocks[t].Eles[1].setValue(YZSoft.LoginUser.Account);
    grid.Blocks[t].Eles[2].setValue(YZSoft.LoginUser.UserName);
    grid.Blocks[t].Eles[3].setValue(classID);
    grid.Blocks[t].Eles[4].setValue(className);
    return;
}

function deleteD2Row(obj) {
    debugger;
    var $btn = $(obj);
    var grid = agent.findGridFromTableName('', 'FRM223_D1');
    grid.deleteBlocks(parseInt($btn.parent().parent().find('td').first().find('span').html()) - 1, 1);
    return;

}

function deleteFirstRow() {
    var grid = agent.findGridFromTableName('', 'FRM223_D1');
    grid.deleteBlocks(0);
    return;
}