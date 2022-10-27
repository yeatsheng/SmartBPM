function MainitemChange(trigger) {
    let budget = trigger.parentElement.parentElement.firstElementChild.innerHTML;
    budget = parseFloat(budget.replace(/[,]+/g, ""));
    let esti = trigger.value.replace(/[,]+/g, "");
    esti = parseFloat(esti);
    let rate = CalculateRate(budget, esti);
    trigger.parentElement.parentElement.lastElementChild.innerHTML = rate;

    if (trigger.id.indexOf('Rev') > 0) {
        SumDeptRev(trigger.id.replace('txt', ''));
    }
    else if (trigger.id.indexOf('Gross') > 0 || trigger.id.indexOf('DeptCost') > 0) {
        SumDeptGross(trigger.id.replace('txt', ''))
    }
    fillD1Table();
    fillD1TableByDeptInfo();

}
function DeptCostChange(trigger) {
    input = input.toString();
    let esti;
    if (input != '') esti = parseFloat(input.replace(/[,]+/g, ""));
    let id = listener.dom.id;
    let budget = listener.dom.parentElement.parentElement.firstElementChild.innerHTML;
    budget = parseFloat(fixedCurrency(budget));
    $('#' + id).html(CalculateRate(budget, esti))
}
function CalculateRate(budget, esti) {
    budget = parseInt(budget);
    esti = parseInt(esti);
    if (budget != undefined && esti != undefined && budget != NaN && esti != NaN) {
        if (budget == 0 || esti == 0) {
            return '0%';
        } else {
            return (esti / budget * 100).toFixed(0) + '%';
        }
    }
    else {
        return '-';
    }
}
function fixedCurrency(num) {
    let nums = num.split(',');
    let num2 = '';
    for (let i = 0; i < nums.length; i++) {
        num2 += nums[i];
    }
    return num2;
}
function toCurrency(num) {
    let parts = num.toString().split('.');
    parts[0] = parts[0].replace(/\B(?=(\d{3})+(?!\d))/g, ',');
    return parts.join('.');
}
function fillD1Table() {
    let $mainitemCount = $('#mainitemCount').val();
    $mainitemCount = (parseInt($mainitemCount) - 9) / 3;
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
            agent.findGridFromTableName('', 'FRM207_D1').Blocks[(3 * (i + 3) + j)].Eles[5].setValue(fixedCurrency(revEsti));
            agent.findGridFromTableName('', 'FRM207_D1').Blocks[(3 * (i + 3) + j)].Eles[6].setValue(fixedCurrency(grossEsti));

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
        let revEsti;
        for (var j = 0; j < 3; j++) {
            let year = document.querySelector('#divDeptEsti :nth-child(' + (4 + j) + ')').innerHTML.substr(0, 4);
            let month = document.querySelector('#divDeptEsti :nth-child(' + (4 + j) + ')').innerHTML.substr(5, 2);
            if (i == 0) {
                if (j == 0) {
                    revEsti = document.querySelector('#txtLeftDeptCostEsti').value;
                }
                else if (j == 1) {
                    revEsti = document.querySelector('#txtMiddleDeptCostEsti').value;
                }
                else if (j == 2) {
                    revEsti = document.querySelector('#txtRightDeptCostEsti').value;
                }
            }
            else if (i == 1) {
                if (j == 0) {
                    revEsti = document.querySelector('#lblLeftRevEsti').innerHTML;
                }
                else if (j == 1) {
                    revEsti = document.querySelector('#lblMiddleRevEsti').innerHTML;
                }
                else if (j == 2) {
                    revEsti = document.querySelector('#lblRightRevEsti').innerHTML;
                }
            }
            else if (i == 2) {
                if (j == 0) {
                    revEsti = document.querySelector('#lblLeftProfitEsti').innerHTML;
                }
                else if (j == 1) {
                    revEsti = document.querySelector('#lblMiddleProfitEsti').innerHTML;
                }
                else if (j == 2) {
                    revEsti = document.querySelector('#lblRightProfitEsti').innerHTML;
                }
            }
            agent.findGridFromTableName('', 'FRM207_D1').Blocks[(3 * i + j)].Eles[1].setValue(product);
            agent.findGridFromTableName('', 'FRM207_D1').Blocks[(3 * i + j)].Eles[2].setValue(productName);
            agent.findGridFromTableName('', 'FRM207_D1').Blocks[(3 * i + j)].Eles[3].setValue(year);
            agent.findGridFromTableName('', 'FRM207_D1').Blocks[(3 * i + j)].Eles[4].setValue(month);
            agent.findGridFromTableName('', 'FRM207_D1').Blocks[(3 * i + j)].Eles[5].setValue(fixedCurrency(revEsti));
            agent.findGridFromTableName('', 'FRM207_D1').Blocks[(3 * i + j)].Eles[6].setValue(0);
        }
    }
}
function SumDeptRev(id) {
    let inputId = id.replace(id[0], id[0].toLowerCase());
    let total = 0;
    let revs = $('input[name="' + inputId + '"]')
    for (var i = 0; i < revs.length; i++) {
        if (revs[i].value != '') {
            total += parseInt(revs[i].value);
        }
    }
    debugger;
    $('#lbl' + id).html(toCurrency(total));

    let budget = $('#lbl' + id.replace('Esti', 'BG')).html();
    $('#lbl' + id.replace('Esti', 'Rate')).html(CalculateRate(fixedCurrency(budget), total));
}
function SumDeptGross(id) {
    let inputId = id.replace(id[0], id[0].toLowerCase()).replace('DeptCost', 'Gross');
    let total = 0;
    let grosses = $('input[name="' + inputId + '"]')
    for (var i = 0; i < grosses.length; i++) {
        if (grosses[i].value != '') {
            total += parseInt(grosses[i].value);
        }
    }
    let deptCost = $('#txt' + id.replace('Gross', 'DeptCost')).val();
    if (deptCost != "") {
        total -= parseInt(deptCost);
    }

    debugger;
    if (id.indexOf('Gross') > 0) {
        $('#lbl' + id.replace('Gross', 'Profit')).html(total);
        let budget = $('#lbl' + id.replace('GrossEsti', 'ProfitBG')).html();
        $('#lbl' + id.replace('GrossEsti', 'ProfitRate')).html(CalculateRate(fixedCurrency(budget), total));
    }
    else if (id.indexOf('DeptCost') > 0) {
        $('#lbl' + id.replace('DeptCost', 'Profit')).html(total);
        let budget = $('#lbl' + id.replace('DeptCostEsti', 'ProfitBG')).html();
        $('#lbl' + id.replace('DeptCostEsti', 'ProfitRate')).html(CalculateRate(fixedCurrency(budget), total));
    }

}
function doTransaction(data) {

    TOPCO.tempData = data;

    //if (!validation(data)) return false;

    var resultData = TOPCO.ajax('../../Handlers/eForm207.ashx?method=DoTransaction', data['FormData']);

    if (resultData == null) {
        return false;
    }
    return true;
}
function validation(data) {
    let alertMsg = '';

    TOPCO.tempData = data;

    var mainitemInputs = $('#divMainProduct input')
    for (var i = 0; i < mainitemInputs.length; i++) {
        if ($('#' + mainitemInputs[i].id).val().length == 0) {
            alertMsg += '主要產品預估資訊有未填欄位! \r';
            break;
        }
    }
    var deptInputs = $('#divDeptEsti input')
    for (var i = 0; i < deptInputs.length; i++) {
        if ($('#' + deptInputs[i].id).val().length == 0) {
            alertMsg += '部門預估資訊有未填欄位! \r';
            break;
        }
    }
    if (alertMsg.length > 0) {
        alert(alertMsg);
        return false;
    }
    else {
        return true;
    }

}