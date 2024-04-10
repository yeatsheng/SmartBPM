function MainitemChange(trigger) {
    let budget = trigger.parentElement.parentElement.firstElementChild.innerHTML;
    let esti = trigger.value;
    if (numeral(esti).value() == null) {
        $(trigger).val('');
        return false;
    }
    trigger.parentElement.parentElement.lastElementChild.innerHTML = CalculateRate(budget, esti);

    if (trigger.id.indexOf('Rev') > 0) {
        SumDeptRev(trigger.id.replace('txt', ''));
    }
    else if (trigger.id.indexOf('Gross') > 0 || trigger.id.indexOf('DeptCost') > 0) {
        SumDeptGross(trigger.id.replace('txt', ''))
    }
    fillD1Table();
    fillD1TableByDeptInfo();
}
function CalculateRate(budget, esti) {
    budget = numeral(budget);
    esti = numeral(esti);
    if (budget._value != null && esti._value != null) {
        if (budget.value() > 0 && esti.value() > 0) {
            return esti.divide(budget.value()).format('0%');
        }
    }
    return '-';
}
function fillD1Table() {
    let $mainitemCount = $('#mainitemCount').val();
    $mainitemCount = numeral(numeral($mainitemCount).subtract(9).divide(3).format('0')).value();
    for (var i = 0; i < $mainitemCount; i++) {
        // row
        // 3 * i
        // 3 * i + 1
        // 3 * i + 2
        // col
        // 1 & 2 => 產品 產品名稱
        // 3 & 4 => 年份 月份
        // 5 & 6 => 預估營收 預估毛利

        var product = document.querySelector('#divMainProduct :nth-child(' + (8 * i + 7) + ')').getAttribute("name");
        var productName = document.querySelector('#divMainProduct :nth-child(' + (8 * i + 7) + ')').innerHTML;
        let revEsti;
        let grossEsti;
        for (var j = 0; j < 3; j++) {
            var year = document.querySelector('#divMainProduct :nth-child(' + (4 + j) + ') :first-child :first-child').innerHTML.substr(0, 4);
            var month = document.querySelector('#divMainProduct :nth-child(' + (4 + j) + ') :first-child :first-child').innerHTML.substr(5, 2);
            if (j == 0) {
                revEsti = document.querySelector('#divMainProduct :nth-child(' + (8 * i + 9) + ') input').value;
                grossEsti = document.querySelector('#divMainProduct :nth-child(' + (8 * i + 10) + ') input').value;
            }
            else if (j == 1) {
                revEsti = document.querySelector('#divMainProduct :nth-child(' + (8 * i + 11) + ') input').value;
                grossEsti = document.querySelector('#divMainProduct :nth-child(' + (8 * i + 12) + ') input').value;
            }
            else if (j == 2) {
                revEsti = document.querySelector('#divMainProduct :nth-child(' + (8 * i + 13) + ') input').value;
                grossEsti = document.querySelector('#divMainProduct :nth-child(' + (8 * i + 14) + ') input').value;
            }
            agent.findGridFromTableName('', 'FRM207_D1').Blocks[(3 * (i + 3) + j)].Eles[1].setValue(product);
            agent.findGridFromTableName('', 'FRM207_D1').Blocks[(3 * (i + 3) + j)].Eles[2].setValue(productName);
            agent.findGridFromTableName('', 'FRM207_D1').Blocks[(3 * (i + 3) + j)].Eles[3].setValue(year);
            agent.findGridFromTableName('', 'FRM207_D1').Blocks[(3 * (i + 3) + j)].Eles[4].setValue(month);
            agent.findGridFromTableName('', 'FRM207_D1').Blocks[(3 * (i + 3) + j)].Eles[5].setValue(numeral(revEsti).value());
            agent.findGridFromTableName('', 'FRM207_D1').Blocks[(3 * (i + 3) + j)].Eles[6].setValue(numeral(grossEsti).value());

        }
    }
}
function fillD1TableByDeptInfo() {
    for (var i = 0; i < 3; i++) {
        // row
        // 3 * i
        // 3 * i + 1
        // 3 * i + 2
        // col
        // 1 & 2 => 產品 產品名稱
        // 3 & 4 => 年份 月份
        // 5 & 6 => 預估營收 預估毛利

        let product = document.querySelector('#divDeptEsti :nth-child(' + (5 * i + 7) + ')').getAttribute("name");
        let productName = document.querySelector('#divDeptEsti :nth-child(' + (5 * i + 7) + ')').innerHTML;
        for (var j = 0; j < 3; j++) {
            let year = document.querySelector('#divDeptEsti :nth-child(' + (4 + j) + ')').innerHTML.substr(0, 4);
            let month = document.querySelector('#divDeptEsti :nth-child(' + (4 + j) + ')').innerHTML.substr(5, 2);

            agent.findGridFromTableName('', 'FRM207_D1').Blocks[(3 * i + j)].Eles[1].setValue(product);
            agent.findGridFromTableName('', 'FRM207_D1').Blocks[(3 * i + j)].Eles[2].setValue(productName);
            agent.findGridFromTableName('', 'FRM207_D1').Blocks[(3 * i + j)].Eles[3].setValue(year);
            agent.findGridFromTableName('', 'FRM207_D1').Blocks[(3 * i + j)].Eles[4].setValue(month);
            agent.findGridFromTableName('', 'FRM207_D1').Blocks[(3 * i + j)].Eles[5].setValue(getRevEsti(i, j));
            agent.findGridFromTableName('', 'FRM207_D1').Blocks[(3 * i + j)].Eles[6].setValue(0);
        }
    }
}
function getRevEsti(i, j) {
    let returnValue;
    if (i == 0) {
        if (j == 0) returnValue = document.querySelector('#txtLeftDeptCostEsti').value;
        if (j == 1) returnValue = document.querySelector('#txtMiddleDeptCostEsti').value;
        if (j == 2) returnValue = document.querySelector('#txtRightDeptCostEsti').value;
    }
    if (i == 1) {
        if (j == 0) returnValue = document.querySelector('#lblLeftRevEsti').innerHTML;
        if (j == 1) returnValue = document.querySelector('#lblMiddleRevEsti').innerHTML;
        if (j == 2) returnValue = document.querySelector('#lblRightRevEsti').innerHTML;
    }
    if (i == 2) {
        if (j == 0) returnValue = document.querySelector('#lblLeftProfitEsti').innerHTML;
        if (j == 1) returnValue = document.querySelector('#lblMiddleProfitEsti').innerHTML;
        if (j == 2) returnValue = document.querySelector('#lblRightProfitEsti').innerHTML;
    }
    return numeral(returnValue).value();
}
function SumDeptRev(id) {
    let inputId = id.replace(id[0], id[0].toLowerCase());
    let total = numeral(0);
    let revs = $('input[name="' + inputId + '"]')
    for (var i = 0; i < revs.length; i++) {
        if (revs[i].value != '') {
            total = total.add(numeral(revs[i].value).value());
        }
    }
    $('#lbl' + id).html(total.format('0,0'));

    let budget = $('#lbl' + id.replace('Esti', 'BG')).html();
    $('#lbl' + id.replace('Esti', 'Rate')).html(CalculateRate(budget, total));
}
function SumDeptGross(id) {
    let inputId = id.replace(id[0], id[0].toLowerCase()).replace('DeptCost', 'Gross');
    let total = numeral(0);
    let grosses = $('input[name="' + inputId + '"]')
    for (var i = 0; i < grosses.length; i++) {
        if (grosses[i].value != '') {
            total = total.add(numeral(grosses[i].value).value());
        }
    }
    let deptCost = $('#txt' + id.replace('Gross', 'DeptCost')).val();
    if (deptCost != "") {
        total = total.subtract(numeral(deptCost).value());
    }
    total = total.value();
    if (id.indexOf('Gross') > 0) {
        $('#lbl' + id.replace('Gross', 'Profit')).html(total);
        let budget = $('#lbl' + id.replace('GrossEsti', 'ProfitBG')).html();
        $('#lbl' + id.replace('GrossEsti', 'ProfitRate')).html(CalculateRate(budget, total));
    }
    else if (id.indexOf('DeptCost') > 0) {
        $('#lbl' + id.replace('DeptCost', 'Profit')).html(total);
        let budget = $('#lbl' + id.replace('DeptCostEsti', 'ProfitBG')).html();
        $('#lbl' + id.replace('DeptCostEsti', 'ProfitRate')).html(CalculateRate(budget, total));
    }

}
function applyDoTransaction(data) {

    TOPCO.tempData = data;

    if (!validation(data)) return false;

    var resultData = TOPCO.ajax('../../Handlers/eForm207.ashx?method=DoTransaction', data['FormData']);
    TOPCO.setFormValue('FRM207', 'DestinationUserB', resultData.DestinationUserB);

    if (resultData == null) {
        return false;
    }
    TOPCO.setFormValue('APP_EFORM_COMMON', 'Folio', data.FormData.FRM207.DeptName + ' ' + Common['FormTitle']);
    return true;
}
function approveDoTransaction(data) {
    TOPCO.tempData = data;

    var resultData = TOPCO.ajax('../../Handlers/eForm207.ashx?method=DoTransaction', data['FormData']);

    if (resultData == null) {
        return false;
    }

    TOPCO.setFormValue('APP_EFORM_COMMON', 'Folio', data.FormData.FRM207.DeptName + ' ' + Common['FormTitle']);
    return true;
}
function validation(data) {
    let alertMsg = '';

    TOPCO.tempData = data;

    var mainitemInputs = $('#divMainProduct input')
    for (var i = 0; i < mainitemInputs.length; i++) {
        if ($('#' + mainitemInputs[i].id).val().length == 0) {
            alertMsg += (validateMsg['mainitem_empty_msg'] + '\n');
            break;
        }
    }
    var deptInputs = $('#divDeptEsti input')
    for (var i = 0; i < deptInputs.length; i++) {
        if ($('#' + deptInputs[i].id).val().length == 0) {
            alertMsg += (validateMsg['deptinfo_empty_msg'] + '\n');
            break;
        }
    }
    if (alertMsg.length > 0) {
        alert(alertMsg);
        return false;
    }
    return true;
}