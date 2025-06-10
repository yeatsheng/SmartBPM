function applyDoTransaction(data) {
    TOPCO.tempData = data;

    CancelRecordConfirm();

    if (!validation(data)) return false;

    var resultData = TOPCO.ajax('../../Handlers/eForm220.ashx?method=DoTransaction', data['FormData']);

    var formType_Text = data.FormData.FRM220.FormName;
    var period_Text = resultData.earliest_detail_date + ' ' + Common["To"] + ' ' + resultData.latest_detail_date;

    var warningMsg = '';
    if (formType_Text.indexOf('加班') > -1) {
        warningMsg = validateMsg["overtimeWarning"];
    }

    if (warningMsg.length > 0) {
        if (!window.confirm(warningMsg)) {
            return false;
        }
    }

    TOPCO.setFormValue('FRM220', 'DestinationUserA', resultData.DestinationUserA);
    TOPCO.setFormValue('FRM220', 'leave_begin_date', resultData.earliest_detail_date);
    TOPCO.setFormValue('FRM220', 'leave_end_date', resultData.latest_detail_date);
    TOPCO.setFormValue('APP_EFORM_COMMON', 'Folio', Common['FormTitle'] + '-' + data.FormData.APP_EFORM_COMMON.CoAbbv + ' ' + data.FormData.FRM220.EmpName + ' ' + Common["Cancel"] + formType_Text + period_Text);
    if (resultData.DestinationUserA == '') {
        alert(validateMsg["noFormFlow"]);
        return false;
    }

    var bpStation = $("#hidBpStation").val();
    var hfDataTid = $("#hidTaskId").val();

    return true;
}
function afterPostDoTransaction(tempData, data) {
    tempData['FormData'].APP_EFORM_COMMON.FormInstID = data.SN;
    var resultData = TOPCO.ajax('../../Handlers/eForm220.ashx?method=UpdateFormData', tempData['FormData']);
    if (resultData == null) {
        return false;
    }
    return true;
}
function approveDoTransaction(data) {
    TOPCO.tempData = data;

    var resultData = TOPCO.ajax('../../Handlers/eForm220.ashx?method=DoTransaction', data['FormData']);

    if (resultData.CallHRMResult == "N") {
        alert(validateMsg["callHRMFailed"]);
        return false;
    }

    return true;
}
function recedeApplyHandle() {
    var data = {
        FRM220: agent.FormTablesByName['FRM220'].Rows[0],
        FRM220_D1: agent.FormTablesByName['FRM220_D1'].Rows
    };
    var result = TOPCO.ajax('../../Handlers/eForm220.ashx?method=RecedeApplyHandle', data);

    return result;
}


function validation(data) {
    var msg = '';
    var common = data['FormData']['APP_EFORM_COMMON'];
    var frm220 = data['FormData']['FRM220'];
    var frm220d1 = data['FormData']['FRM220_D1'];
    var validResult = TOPCO.ajax('../../Handlers/eForm220.ashx?method=ValidateFormData', data['FormData']);
    $('.notFilled').removeClass('notFilled');

    //員工檢核
    var empno = frm220.EmpCode;
    if (empno == '') {
        alert(validateMsg["empnoEmpty"]);
        $('#empnoTitle').addClass('notFilled');
        return false;
    }
    //銷假表單
    var essno = frm220.EssNo;
    if (essno == '') {
        alert(validateMsg["essnoEmpty"]);
        return false;
    }
    //銷假紀錄
    var detailCount = frm220d1.length;
    if (detailCount == 0) {
        alert(validateMsg["noCheckedDetail"]);
        return false;
    }
    //銷假事由
    var remark = frm220.remark;
    if (remark == '') {
        alert(validateMsg["remarkEmpty"]);
        $('#remarkTitle').addClass('notFilled');
        return false;
    }

    //判斷考勤是否關帳
    var closed = validResult.attendanceClosed;
    if (closed == "N") {
        alert(validateMsg["attendanceClosed"]);
        return false;
    }

    //檢核[員工]所屬公司別
    if (validResult.MathchedCorp != "Y") {
        alert(validateMsg["corpNotMatched"].replace('{0}', validResult.apply_corp).replace('{1}', validResult.form_corp));
        return false;
    }

    return true;
}
function empnoChange(e, row, val) {
    var empno = row.EMPNO;
    var applier = $('#hidEmpno').val();
    if (applier != empno) {
        $('#divIsAgent').show();
    }
    else {
        $('#divIsAgent').hide();
    }
    SearchCancelForms();
    agent.findGridFromTableName('', 'FRM220_D1').clearBlocks();
}
//撈取可銷假表單
function SearchCancelForms() {
    TOPCO.showLoading(true);
    var empno = $("#atcEmpNo_xtxt_Value input").val();
    getCancelForms(empno, "All");
    TOPCO.showLoading(false);
}
//選取銷假類別
function CancelTypeChange() {
    TOPCO.showLoading(true);
    $('#divCancelRecords').hide();
    agent.findGridFromTableName('', 'FRM220_D1').clearBlocks();
    let selectedType = getSelectedCancelType();
    var empno = $("#atcEmpNo_xtxt_Value input").val();
    getCancelForms(empno, selectedType);
    TOPCO.showLoading(false);
}
//選擇銷假表單
function CancelFormSelected(trigger) {
    TOPCO.showLoading(true);
    agent.findGridFromTableName('', 'FRM220_D1').clearBlocks();
    $('#divCancelRecords').show();
    getCancelRecords(trigger);
    TOPCO.showLoading(false);
}
//選擇銷假紀錄
function CancelRecordConfirm() {
    selectedForm();
    selectedFormRecords();
}
function toggleSelectAll(element) {
    $('.leave-record').prop('checked', element.checked);
    CancelRecordConfirm();
}
function getSelectedCancelType() {
    let selectedType = $('input[name="rblCancelType"]:checked').val();
    return selectedType || '';
}
//取得銷假表單內容
function getCancelForms(empno, formType) {
    let forms = TOPCO.ajax('../../Handlers/eForm220.ashx?method=GetCancelForms&empno=' + empno + '&formtype=' + formType);
    let tbody = $('#tableCancelForm tbody');
    tbody.empty(); // 清空現有內容
    $('#tableCancelRecord tbody').empty(); // 清空現有內容
    $('#tableCancelRecord_FRM008 tbody').empty(); // 清空現有內容
    let isLocked = $('#hidLocked').val() == "Y";
    if (isLocked) {
        $('input[name="rblCancelType"]').prop('disabled', true);
    }
    $.each(forms, function (index, item) {
        let row = $('<tr>');
        let radio = $('<input type="radio" name="formCheck" value="' + item.formType + '" onclick="CancelFormSelected(this)">');

        // 如果只有一筆資料，設定為選中
        let triggerClick = forms.length === 1;

        if ($('#hidEssNo_Draft').val() != '') {
            if (item.formInstID == $('#hidEssNo_Draft').val()) {
                triggerClick = true;
            }
        }

        if (triggerClick) {
            radio.prop('checked', true);
        }

        if (isLocked) {
            radio.prop('disabled', true);
        }

        // 新增各個欄位
        row.append($('<td>').html(radio).css({
            'text-align': 'center',
            'vertical-align': 'middle'
        }));
        row.append($('<td>').text(item.formName));
        row.append($('<td>').text(item.formInstID));
        row.append($('<td>').text(item.startDate));
        row.append($('<td>').text(item.endDate));
        row.append($('<td>').text(item.reason));

        // 為每一行新增點擊事件
        if (!isLocked) {
            row.find('td:not(:first-child)').css('cursor', 'pointer').click(function () {
                let radio = row.find('input[type="radio"]');
                radio.prop('checked', true);
                CancelFormSelected(radio[0]);
            });
        }

        // 將新行加入tbody
        tbody.append(row);

        // 如果只有一筆資料，觸發 CancelFormSelected
        if (triggerClick) {
            CancelFormSelected(radio);
        };
    });

}
function getCancelRecords(selectedRadio) {
    let tr = $(selectedRadio).closest('tr');
    let formType = $(selectedRadio).val();
    let formName = tr.find('td:eq(1)').text();
    let formInstID = tr.find('td:eq(2)').text();
    let forms = TOPCO.ajax('../../Handlers/eForm220.ashx?method=GetCancelRecords&formname=' + formName + '&forminstid=' + formInstID);

    // 根據表單類型選擇要顯示的表格
    let tableId = formType === '008' ? '#tableCancelRecord_FRM008' : '#tableCancelRecord';
    $('#tableCancelRecord, #tableCancelRecord_FRM008').hide();
    $('#tableCancelRecord tbody, #tableCancelRecord_FRM008 tbody').empty();
    $(tableId).show();

    let tbody = $(tableId + ' tbody');
    let isLocked = $('#hidLocked').val() == "Y";
    if (isLocked) {
        $('input[name="selectAll"]').prop('disabled', true);
        $('input[name="rblCancelType"]').prop('disabled', true);
    }
    $.each(forms, function (index, item) {
        let row = $('<tr>');
        let checkbox = $('<input type="checkbox" name="recordCheckbox" class="leave-record" onclick="CancelRecordConfirm()">');

        // 如果只有一筆資料，設定為選中
        let triggerClick = forms.length === 1;

        //暫存顯示之前選的明細
        if ($('#hidDetailId_Draft').val() != '') {
            if ($('#hidDetailId_Draft').val().indexOf(item.hrm_source_form_detail_id) > -1) {
                triggerClick = true;
            }
        }

        if (triggerClick) {
            checkbox.prop('checked', true);
        }
        if (isLocked) {
            checkbox.prop('disabled', true);
        }

        // 新增各個欄位
        row.append($('<td>').html(checkbox).css({
            'text-align': 'center',
            'vertical-align': 'middle'
        }));
        row.append($('<td>').text(item.EmpCode).addClass('d-none')); // 工號(隱藏)
        row.append($('<td>')
            .text(item.EmpCode + ' ' + item.EmpNamec)
            .attr('data-empcode', item.EmpCode)
            .attr('data-empname', item.EmpNamec)); // 工號+姓名(顯示)

        if (formType === '008') {
            row.append($('<td>').text(item.class_code_text)); // 補登類型
            row.append($('<td>')
                .text(item.leave_date + "(" + item.week + ")")
                .attr('data-date', item.leave_date)
                .attr('data-week', item.week)); // 日期(星期)
            row.append($('<td>').text(item.begin_time)); // 開始時間
            row.append($('<td>').text(item.at_type_name)); // 補登原因
            row.append($('<td>').text(item.hours).addClass('d-none')); // 時數(隱藏)
            row.append($('<td>').text(item.leave_unit).addClass('d-none')); // 單位(隱藏)
        } else {
            row.append($('<td>').text(item.at_type_name)); // 假別
            row.append($('<td>')
                .text(item.leave_date + "(" + item.week + ")")
                .attr('data-date', item.leave_date)
                .attr('data-week', item.week)); // 日期(星期)
            row.append($('<td>').text(item.begin_time)); // 開始時間
            row.append($('<td>').text(item.end_time)); // 結束時間
            row.append($('<td>').text(item.hours)); // 時數
            row.append($('<td>').text(item.leave_unit)); // 單位
        }
        row.append($('<td>').text(item.week).addClass('d-none')); // 星期(隱藏)
        row.append($('<td>').text(item.class_code).addClass('d-none')); // 班別(隱藏)
        row.append($('<td>').text(item.hrm_source_form_id).addClass('d-none')); // 表單ID(隱藏)
        row.append($('<td>').text(item.hrm_source_form_detail_id).addClass('d-none')); // 明細ID(隱藏)
        row.append($('<td>').text(item.hrm_at_type_id).addClass('d-none')); // 假別ID(隱藏)
        row.append($('<td>').text(item.Employeeid).addClass('d-none')); // 員工ID(隱藏)

        // 為每一行新增點擊事件
        if (!isLocked) {
            row.find('td:not(:first-child)').css('cursor', 'pointer').click(function () {
                let checkbox = row.find('input[type="checkbox"]');
                checkbox.prop('checked', !checkbox.prop('checked'));
                CancelRecordConfirm();
            });
        }

        // 將新行加入tbody
        tbody.append(row);

        if (triggerClick) {
            CancelRecordConfirm();
        }
    });
}
function selectedForm() {
    let selectedRow = $('#tableCancelForm input[name="formCheck"]:checked').closest('tr');
    if (selectedRow.length > 0) {
        let selectedData = {
            id: selectedRow.find('input[name="formCheck"]').val(),
            formName: selectedRow.find('td:eq(1)').text(),
            formInstID: selectedRow.find('td:eq(2)').text(),
            startDate: selectedRow.find('td:eq(3)').text(),
            endDate: selectedRow.find('td:eq(4)').text(),
            reason: selectedRow.find('td:eq(5)').text()
        };

        TOPCO.setFormValue('FRM220', "EssNo", selectedData.formInstID);
        TOPCO.setFormValue('FRM220', "FormName", selectedData.formName);
        TOPCO.setFormValue('FRM220', "leave_begin_date", selectedData.startDate);
        TOPCO.setFormValue('FRM220', "leave_end_date", selectedData.endDate);
    }
}
function selectedFormRecords() {
    let selectedRecords = [];

    // 確定當前使用的表格
    let currentTableId = $('#tableCancelRecord:visible').length > 0 ? 'tableCancelRecord' : 'tableCancelRecord_FRM008';

    // 找到勾選的項目
    $('#' + currentTableId + ' input.leave-record:checked').each(function () {
        let row = $(this).closest('tr');
        let nameCell = row.find('td:eq(2)');
        let dateCell = row.find('td:eq(4)');
        let record = {
            EmpCode: nameCell.attr('data-empcode'),        // 從data屬性取得工號
            EmpName: nameCell.attr('data-empname'),       // 從data屬性取得姓名
            leave_date: dateCell.attr('data-date'),       // 日期
            begin_time: row.find('td:eq(5)').text()        // 開始時間
        };

        if (currentTableId === 'tableCancelRecord_FRM008') {
            record.at_type_name = row.find('td:eq(6)').text(),     // 假別/補登類型
                record.end_time = '';  // 補登不需要結束時間
            record.reason = row.find('td:eq(5)').text();   // 補登原因
            record.hours = '';    // 補登不需要時數
            record.leave_unit = row.find('td:eq(8)').text();  // 單位(隱藏)
        } else {
            record.at_type_name = row.find('td:eq(3)').text(),     // 假別/補登類型
                record.end_time = row.find('td:eq(6)').text();    // 結束時間
            record.reason = '';                               // 一般資料沒有原因欄位
            record.hours = row.find('td:eq(7)').text();       // 時數
            record.leave_unit = row.find('td:eq(8)').text();  // 單位
        }

        // 共同的隱藏欄位
        record.week = dateCell.attr('data-week');                // 星期
        record.class_code = row.find('td:eq(10)').text();         // 班別代碼
        record.hrm_source_form_id = row.find('td:eq(11)').text(); // 表單ID
        record.hrm_source_form_detail_id = row.find('td:eq(12)').text(); // 明細ID
        record.hrm_at_type_id = row.find('td:eq(13)').text();     // 假別ID
        record.Employeeid = row.find('td:eq(14)').text();         // 員工ID

        selectedRecords.push(record);
    });

    // 填寫到 FRM220_D1
    let grid = agent.findGridFromTableName('', 'FRM220_D1');
    agent.findGridFromTableName('', 'FRM220_D1').clearBlocks();

    // 先確保有足夠的行數
    while (grid.Blocks.length < selectedRecords.length) {
        grid.appendBlock(0); // 增加一行明細
    }

    // 填寫數據
    $.each(selectedRecords, function (i, item) {
        grid.Blocks[i].Eles[1].setValue(item.EmpCode);       // 工號
        grid.Blocks[i].Eles[2].setValue(item.EmpName);      // 姓名
        grid.Blocks[i].Eles[3].setValue(item.at_type_name);  // 銷假假別
        grid.Blocks[i].Eles[4].setValue(item.leave_date);    // 銷假日期
        grid.Blocks[i].Eles[5].setValue(item.begin_time);    // 開始時間
        grid.Blocks[i].Eles[6].setValue(item.end_time);      // 結束時間
        grid.Blocks[i].Eles[7].setValue(item.hours);         // 銷假時間
        grid.Blocks[i].Eles[8].setValue(item.leave_unit);    // 單位
        grid.Blocks[i].Eles[9].setValue(item.week);          // 星期
        grid.Blocks[i].Eles[10].setValue(item.class_code);   // 班別
        grid.Blocks[i].Eles[11].setValue(item.hrm_source_form_id);        // 表單ID
        grid.Blocks[i].Eles[12].setValue(item.hrm_source_form_detail_id); // 明細ID
        grid.Blocks[i].Eles[13].setValue(item.hrm_at_type_id);           // 假別ID
        grid.Blocks[i].Eles[14].setValue(item.Employeeid);               // 員工ID
    });
}
function ConvertGridClassCode() {
    debugger;
    var tableD2 = $('#tableD2 tr');
    $.each(tableD2, function (index, item) {
        let row = $(item).closest('tr');
        if (index > 0) {
            for (var i = 1; i <= 4; i++) {
                if (row.find('td:eq(3)')[0].innerText == i) {
                    row.find('td:eq(3)')[0].innerText = Common["RegClass_" + i];
                }
            }
        }
    });
}