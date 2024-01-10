function MainitemChange(trigger) {
    let budget = trigger.parentElement.parentElement.firstElementChild.innerHTML;
    let esti = trigger.value;
    if (numeral(esti).value() == null) {
        $(trigger).val('');
        trigger.parentElement.parentElement.lastElementChild.innerHTML = '-';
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
    $mainitemCount = numeral(numeral($mainitemCount).subtract(3)).value();
    for (var i = 0; i < $mainitemCount; i++) {
        let product = document.querySelector('#divMainProduct :nth-child(' + (4 * i + 5) + ')').getAttribute("name");
        let productName = document.querySelector('#divMainProduct :nth-child(' + (4 * i + 5) + ')').innerHTML;
        let year = document.querySelector('#divMainProduct :nth-child(4) :first-child :first-child').innerHTML.substr(0, 4);
        let month = document.querySelector('#divMainProduct :nth-child(4) :first-child :first-child').innerHTML.substr(5, 2);
        let revEsti = document.querySelector('#divMainProduct :nth-child(' + (4 * i + 7) + ') input').value;
        let grossEsti = document.querySelector('#divMainProduct :nth-child(' + (4 * i + 8) + ') input').value;

        agent.findGridFromTableName('', 'FRM210_D1').Blocks[(i + 3)].Eles[1].setValue(product);
        agent.findGridFromTableName('', 'FRM210_D1').Blocks[(i + 3)].Eles[2].setValue(productName);
        agent.findGridFromTableName('', 'FRM210_D1').Blocks[(i + 3)].Eles[3].setValue(year);
        agent.findGridFromTableName('', 'FRM210_D1').Blocks[(i + 3)].Eles[4].setValue(month);
        agent.findGridFromTableName('', 'FRM210_D1').Blocks[(i + 3)].Eles[5].setValue(numeral(revEsti).value());
        agent.findGridFromTableName('', 'FRM210_D1').Blocks[(i + 3)].Eles[6].setValue(numeral(grossEsti).value());
    }
}
function fillD1TableByDeptInfo() {
    for (var i = 0; i < 3; i++) {
        let product = document.querySelector('#divDeptEsti :nth-child(' + (3 * i + 5) + ')').getAttribute("name");
        let productName = document.querySelector('#divDeptEsti :nth-child(' + (3 * i + 5) + ')').innerHTML;
        let year = document.querySelector('#divDeptEsti :nth-child(4)').innerHTML.substr(0, 4);
        let month = document.querySelector('#divDeptEsti :nth-child(4)').innerHTML.substr(5, 2);
        agent.findGridFromTableName('', 'FRM210_D1').Blocks[i].Eles[1].setValue(product);
        agent.findGridFromTableName('', 'FRM210_D1').Blocks[i].Eles[2].setValue(productName);
        agent.findGridFromTableName('', 'FRM210_D1').Blocks[i].Eles[3].setValue(year);
        agent.findGridFromTableName('', 'FRM210_D1').Blocks[i].Eles[4].setValue(month);
        agent.findGridFromTableName('', 'FRM210_D1').Blocks[i].Eles[5].setValue(getRevEsti(i));
        agent.findGridFromTableName('', 'FRM210_D1').Blocks[i].Eles[6].setValue(0);
    }
}
function getRevEsti(i) {
    let returnValue;
    if (i == 0) {
        returnValue = document.querySelector('#txtLeftDeptCostEsti').value;
    }
    if (i == 1) {
        returnValue = document.querySelector('#lblLeftRevEsti').innerHTML;
    }
    if (i == 2) {
        returnValue = document.querySelector('#lblLeftProfitEsti').innerHTML;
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
function doTransaction(data) {

    TOPCO.tempData = data;

    if (!validation(data)) return false;

    var resultData = TOPCO.ajax('../../Handlers/eForm210.ashx?method=DoTransaction', data['FormData']);

    if (resultData == null) {
        return false;
    }
    TOPCO.setFormValue('APP_EFORM_COMMON', 'Folio', data.FormData.FRM210.DeptName + ' ' + Common['FormTitle']);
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