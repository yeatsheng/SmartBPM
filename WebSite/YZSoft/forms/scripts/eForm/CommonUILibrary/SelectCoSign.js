function onChange(target, row, text) {
    var grid = agent.findGridFromTableName('', 'APP_EFORM_COSIGN');
    var index = grid.Blocks.length - 1;

    if (index < 0) {
        grid.appendBlock(0);
        index++;
    }

    if (row === undefined) {
        //重新解析字串重塞
        var sourceText = $(target.currentTarget).val();

        //沒有任何會簽人員，清空BPM控件
        if (sourceText == '') {
            grid.deleteBlocks(0, grid.Blocks.length);
            return false;
        }

        var empnos = getEmpnosFromText(sourceText);
        for (var i = 0; i < grid.Blocks.length;) {

            var block = grid.Blocks[i];

            if (empnos.indexOf(block.Eles[1].getValue()) < 0) {
                grid.deleteBlocks(i, 1);
                continue;
            }

            i++;
        }

        return false;
    }

    if (grid.Blocks.filter(function (b) { return b['Eles'][1].getValue() == row['EMPNO'] }).length > 0) {
        var $macCosign = $('#ucSelectCoSign_macCoSign');
        var arr = $macCosign.val().split(';');
        arr.pop();
        arr.pop();
        var distinctEmp = arr.join(';');

        if (!distinctEmp.endsWith(';')) distinctEmp += ';';

        $macCosign.val(distinctEmp);

        return false;
    }

    //新增資料
    if (grid.Blocks[index].Eles[1].getValue() != '') {
        grid.appendBlock(0);
        index++;
    }

    grid.Blocks[index].Eles[1].setValue(row["EMPNO"]);
    grid.Blocks[index].Eles[2].setValue(row["EMPNAMEC"]);

    return false;
}

function getEmpnosFromText(sourceText) {
    var reg = new RegExp('"(.*)"\((.*)\)');
    var emps = sourceText.split(';');
    var empnos = [];

    emps.forEach(function (emp) {
        var ms = emp.match(reg);

        if (ms == null) return;

        empnos.push(ms[2].replace('(', '').replace(')', ''));//不知道為啥JS正則後沒有濾掉括號
    });
    return empnos;
}

function chooseCosign() {
    var $lbSource = $('#ucSelectCoSign_lbSource');
    var $lbSelected = $('#ucSelectCoSign_lbSelected');
    var blanks = agent.findGridFromTableName('', 'APP_EFORM_COSIGN').Blocks;
    var empnos = [];
    for (var i = 0; i < blanks.length; i++) {
        var empno = blanks[i].Eles[1].getValue();
        if (empno == '') continue;
        empnos.push(empno);
    }

    $lbSelected.find('option').remove();
    var $options = $lbSource.find('option');
    $options.show();
    $options.prop('selected', false);

    if (empnos.length == 0) return;

    var options = $lbSource.find('option');
    var matchOptions = options.filter(function (index, option) { return empnos.indexOf(option.value) >= 0 });

    for (var i = 0; i < matchOptions.length; i++) {
        $lbSelected.append(new Option(matchOptions[i].text, matchOptions[i].value));
        $(matchOptions[i]).hide();
    }
}

function filter(obj) {
    var $lbSource = $('#ucSelectCoSign_lbSource');
    var $target = $(obj);
    $lbSource.find('option').hide();

    var matchOptions = $lbSource.find('option');
    if ($target.val().trim() != "") {
        matchOptions = $lbSource.find('option').filter(function (index, option) { return option.text.indexOf($target.val()) >= 0 || option.value.indexOf($target.val()) >= 0 });
    }
    var selectOptions = $('#ucSelectCoSign_lbSelected option');
    for (var i = 0; i < selectOptions.length; i++) {
        var $selectOptions = $(selectOptions[i]);
        matchOptions = matchOptions.filter(function (index, option) { return option.value != $selectOptions.val() });
    }

    $(matchOptions).show();
}

function addCoSign(obj) {
    var $lbSource = $('#ucSelectCoSign_lbSource');
    var $lbSelected = $('#ucSelectCoSign_lbSelected');
    var selectedOptions = $lbSource.find('option:selected');
    for (var i = 0; i < selectedOptions.length; i++) {
        var $option = $(selectedOptions[i]);
        var val = $option.val();
        var text = $option.text();

        if ($lbSelected.find('option[value="' + val + '"]').length > 0) continue;

        $lbSelected.append(new Option(text, val));
        $option.hide();
    }
}

function removeCoSign(obj) {
    var $lbSelected = $('#ucSelectCoSign_lbSelected');
    var options = $lbSelected.find('option:selected');
    for (var i = 0; i < options.length; i++) {
        var $option = $(options[i]);
        $option.remove();
        $('#ucSelectCoSign_lbSource option[value="' + $option.val() + '"]').show();
    }
}

function chkSelect() {
    var $modal = $('#coSignModal');
    var $lbSelected = $('#ucSelectCoSign_lbSelected');
    var $macCoSign = $('#ucSelectCoSign_macCoSign');
    var selectedOptions = $lbSelected.find('option');
    var grid = agent.findGridFromTableName('', 'APP_EFORM_COSIGN');
    var $lbSource = $('#ucSelectCoSign_lbSource');
    var macCosignValue = '';

    if (grid === undefined) return;

    //將這次新增的人員加入
    for (var i = 0; i < selectedOptions.length; i++) {
        var $option = $(selectedOptions[i]);
        var empno = $option.val();
        var matchData = coSignDialogData.filter(function (f) { return f.EmpNo == empno; });
        var empname = '';        
        if (matchData.length > 0) empname = matchData[0].EmpName;

        if ($macCoSign.val().indexOf(empno) >= 0) continue;

        grid.appendBlock(0);
        grid.Blocks[grid.Blocks.length - 1].Eles[0].setValue(i + 1);
        grid.Blocks[grid.Blocks.length - 1].Eles[1].setValue(empno);
        grid.Blocks[grid.Blocks.length - 1].Eles[2].setValue(empname);
    }

    //移除未加入的人員
    for (var i = 0; i < grid.Blocks.length; i++) {
        var empno = grid.Blocks[i].Eles[1].getValue();
        var $option = $lbSource.find('option[value="' + empno + '"]');

        if ($option.length === 0 || $option.is(':visible') === false) continue;
        grid.deleteBlocks(i, 1);
    }

    for (var i = 0; i < grid.Blocks.length; i++) {
        var empno = grid.Blocks[i].Eles[1].getValue();
        var empname = grid.Blocks[i].Eles[2].getValue();
        macCosignValue += '"' + empname + '"(' + empno + ');';
    }

    $macCoSign.val(macCosignValue);
    $modal.modal('hide');
}

TOPCO.FnsReady.push(function () {

    if (agent.FormTablesByName['APP_EFORM_COSIGN'] === undefined) return;

    var rows = agent.FormTablesByName['APP_EFORM_COSIGN'].Rows;
    var grid = agent.findGridFromTableName('', 'APP_EFORM_COSIGN');
    var emps = '';

    if (rows.length === 0 && grid !== undefined) grid.clearBlocks();

    var empnos = rows.map(r => r.CosignUser);

    if (agent.FormTablesByName.APP_EFORM_COMMON.Rows[0].IsCosignByAdd !== true
        && TOPCO.getUrlParams().tid !== undefined) {
        var result = TOPCO.ajax('../../Handlers/Shared.ashx?method=OrderEmp'
            , { empnos: empnos.join(';') });

        if (result != null) empnos = result.empnos.split(';');
    }

    for (var i = 0; i < empnos.length; i++) {
        var empno = empnos[i];
        var matchInfo = rows.filter(function (f) { return f['CosignUser'] == empno });

        if (matchInfo.length === 0) continue;

        emps += ('"' + matchInfo[0].CosignUserName + '"(' + matchInfo[0].CosignUser + ');');
    }

    var $divCoSign = $('#divCoSign');
    var $textarea = $divCoSign.find('textarea');

    if ($textarea.length > 0) {
        $('#divCoSign textarea').val(emps);
        return;
    }

    $divCoSign.addClass("text-start");
    $divCoSign.html('<div class="col-12 ContentA AlignL text-start" style="padding-left: 15px;">' + emps.replaceAll('"', '') + '</div>');
});

$(document).ready(function () {

    $('#ucSelectCoSign_macCoSign').keyup(function (event) {

        if (typeof (IsCoSignTextSelectAll) !== 'undefined' && IsCoSignTextSelectAll === true) {
            IsCoSignTextSelectAll = false;
            TOPCO.clearCosignUsers();
            return true;
        }

        if (event.keyCode != 8) return true;

        var textVal = $(this).val();
        if (textVal.endsWith(';') || textVal == '') {
            var users = textVal.split(';');
            var isIllegal = true;
            for (var i = 0; i < users.length; i++) {
                if (users[i] == "") continue;
                if ((users[i].match(/"/g) || []).length != 2 || (users[i].match(/\(/g) || []).length != 1 || (users[i].match(/\)/g) || []).length != 1) {
                    isIllegal = false;
                    break;
                }
            }

            if (!isIllegal) return true;

            TOPCO.clearCosignUsers();
            users = users.filter(function (u) {
                return u !== '';
            });

            var $macCoSign = $('#ucSelectCoSign_macCoSign');
            var grid = agent.findGridFromTableName('', 'APP_EFORM_COSIGN');
            var cosigns = '';
            for (var i = 0; i < users.length; i++) {
                var user = users[i];
                var name = user.substring(user.indexOf('"') + 1, user.lastIndexOf('"'));
                var empno = user.substring(user.indexOf('(') + 1, user.length - 1);

                grid.appendBlock(0);
                grid.Blocks[i].Eles[1].setValue(empno);
                grid.Blocks[i].Eles[2].setValue(name);

                cosigns += user + ';';
            }

            $macCoSign.val(cosigns);
        }

        return true;
    });

    $('#ucSelectCoSign_macCoSign').attr('onselect', 'onCoSignTextSelect(this);');
});

function onCoSignTextSelect(obj) {
    IsCoSignTextSelectAll = ($(event.target).val().length == (event.target.selectionEnd - event.target.selectionStart));
}