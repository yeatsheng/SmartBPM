function UcSelectCoSignOnChange(target, row, text) {
    var targetId = $(target.currentTarget).attr('id');
    var prefix = targetId.split('_')[0];
    var xDataBindTable = $('#' + prefix + '_tableCoSign').attr('xdatasource').split(';')[1].split(':')[1];

    var grid = agent.findGridFromTableName('', xDataBindTable);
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
        var $macCosign = $('#' + targetId);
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
}

function UcSelectCoSignAddCoSign(obj) {
    var targetId = $(obj).attr('id');
    if (targetId === undefined) targetId = $(obj).attr('onclick');
    var prefix = targetId.split('_')[0];
    var $lbSource = $('#' + prefix + '_lbSource');
    var $lbSelected = $('#' + prefix + '_lbSelected');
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

function UcSelectCoSignRemoveCoSign(obj) {
    var targetId = $(obj).attr('id');
    if (targetId === undefined) targetId = $(obj).attr('onclick');
    var prefix = targetId.split('_')[0];
    var $lbSelected = $('#' + prefix + '_lbSelected');
    var options = $lbSelected.find('option:selected');
    for (var i = 0; i < options.length; i++) {
        var $option = $(options[i]);
        $option.remove();
        $('#' + prefix + '_lbSource option[value="' + $option.val() + '"]').show();
    }
}

function UcSelectCoSignChkSelect(obj) {
    var prefix = $(obj).attr('onclick').split('_')[0];
    var $modal = $('#' + prefix + '_coSignModal');
    var $lbSelected = $('#' + prefix + '_lbSelected');
    var $macCoSign = $('#' + prefix + '_macCoSign');
    var selectedOptions = $lbSelected.find('option');
    var grid = agent.findGridFromTableName('', $('#' + prefix + '_tableCoSign').attr('xdatasource').split(';')[1].split(':')[1]);
    var $lbSource = $('#' + prefix + '_lbSource');
    var macCosignValue = '';
    
    if (grid === undefined) return;

    //將這次新增的人員加入
    for (var i = 0; i < selectedOptions.length; i++) {
        var $option = $(selectedOptions[i]);
        var empno = $option.val();
        var matchData = window[prefix + '_coSignDialogData'].filter(function (f) { return f.EmpNo == empno; });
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

function UcSelectCoSignOnCoSignTextSelect() {
    IsCoSignTextSelectAll = ($(event.target).val().length == (event.target.selectionEnd - event.target.selectionStart));
}

function UcSelectCoSignClearCosignUsers(obj) {
    var prefix = $(obj).attr('id').split('_')[0];
    var coSignUserGrid = agent.findGridFromTableName('', $('#' + prefix + '_tableCoSign').attr('xdatasource').split(';')[1].split(':')[1]);
    if (coSignUserGrid === undefined) return;
    coSignUserGrid.clearBlocks();
    $('#' + prefix + '_macCoSign').val('');
}

function UcSelectCoSignOnKeyUpMacCoSign(event) {
    var prefix = $(event.currentTarget).attr('id').split('_')[0];
    if (typeof (IsCoSignTextSelectAll) !== 'undefined' && IsCoSignTextSelectAll === true) {
        IsCoSignTextSelectAll = false;
        window[prefix + '_clearCosignUsers'](event.currentTarget);
        return true;
    }

    if (event.keyCode != 8) return true;

    var textVal = $(event.currentTarget).val();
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

        window[prefix + '_clearCosignUsers'](event.currentTarget);
        users = users.filter(function (u) {
            return u !== '';
        });

        var $macCoSign = $('#' + prefix + '_macCoSign');
        var grid = agent.findGridFromTableName('', $('#' + prefix + '_tableCoSign').attr('xdatasource').split(';')[1].split(':')[1]);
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
}

function UcSelectCoSignOnKeyUpTxtFilter(event) {
    var prefix = $(event.currentTarget).attr('id').split('_')[0];
    var $lbSource = $('#' + prefix + '_lbSource');
    var $target = $(event.currentTarget);
    $lbSource.find('option').hide();

    var matchOptions = $lbSource.find('option');
    if ($target.val().trim() != "") {
        matchOptions = $lbSource.find('option').filter(function (index, option) { return option.text.indexOf($target.val()) >= 0 || option.value.indexOf($target.val()) >= 0 });
    }
    var selectOptions = $('#' + prefix + '_lbSelected option');
    for (var i = 0; i < selectOptions.length; i++) {
        var $selectOptions = $(selectOptions[i]);
        matchOptions = matchOptions.filter(function (index, option) { return option.value != $selectOptions.val() });
    }

    $(matchOptions).show();
}

function UcSelectCoSignOnClickBtnShowModal(event) {
    var prefix = $(event.currentTarget).attr('id').split('_')[0];
    var $lbSource = $('#' + prefix + '_lbSource');
    var $lbSelected = $('#' + prefix + '_lbSelected');
    var blanks = agent.findGridFromTableName('', $('#' + prefix + '_tableCoSign').attr('xdatasource').split(';')[1].split(':')[1]).Blocks;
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