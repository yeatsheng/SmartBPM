function applyDoTransaction(data) {

    TOPCO.tempData = data;

    if (!validation(data)) return false;

    var resultData = TOPCO.ajax('../../Handlers/eForm123.ashx?method=DoTransaction', data['FormData']);

    if (resultData == null) {
        return false;
    }
    //將要寫入的資料補充進去
    for (var i = 0; i < Object.keys(resultData).length; i++) {
        var key = Object.keys(resultData)[i];
        var val = resultData[key];

        if (val !== null)
            TOPCO.setFormValue('FRM123', key, val);
    }
    return true;
}
function validation(data) {
    
}
function atcRecomEmpOnChange(e, row, text) {
    if (row === undefined || row === '') {
        $('#lblRecomDeptName span').text('');
        return;
    } 
    $('#lblRecomDeptName span').text(row.DEPTABBV);
    $('#hidRecomEmpNo input').val(row.EMPNO);
    $('#hidRecomEmpName input').val(row.EMPNAMEC);
    $('#hidlRecomDeptNo input').val(row.DEPTNO);
}
function atcNewEmpOnChange(e, row, text) {
    if (row === undefined || row === '') {
        return;
    }
    TOPCO.showLoading();
    var cocode = row.COCODE;
    $('#hidNewCoCode input').val(cocode);
    var empno = row.EMPNO;
    $('#hidNewEmpNo input').val(empno);
    $('#hidNewEmpName input').val(row.EMPNAMEC);
    $('#hidNewDeptNo input').val(row.DEPTNO);
    GetHighEducation(empno);
    $.ajax({
        type: 'GET',
        url: '../../Handlers/eForm123.ashx?method=getTSC&EmpNo=' + empno,
        success: function (data) {
            var result = parseXmlToJson(JSON.parse(data));
            var coabbv = result['DirectDeptShortName'];
            var dept = result['DepartmentShortName'];
            var position = result['PositionName'];
            var leader = result['DirectorCode'];
            var leadername = result['DirectorCnName'];
            var dclass = result['Grade'];
            var hiredate = formatInputDate(new Date(result['Date']));
            var soprolename = result['sop_roleName'];
            $('#lblNewCoCodeName span').text(coabbv);
            $('#lblNewDeptName span').text(dept);
            $('#lblNewDutyName span').text(position);
            $('#hidNewLeaderNo input').val(leader);
            $('#lblNewLeaderName span').text(leadername);
            $('#lblNewDClass span').text(dclass);
            $('#lblNewHireDate span').text(hiredate);
            GetRecomType(cocode,soprolename);
            TOPCO.showLoading(false);
        },
        error: function (jqXHR, textStatus, errorThrown) {
            TOPCO.showLoading(false);
            alert(queryFormError);
        }
    });    
}
function GetHighEducation(empno) {
    $.ajax({
        type: 'GET',
        url: '../../Handlers/eForm123.ashx?method=getHighEducation&EmpNo=' + empno,
        success: function (data) {
            var result = parseXmlToJson(JSON.parse(data));
            var education = result['Education'];
            var educationschool = result['EducationSchool'];
            var major = result['Major'];
            $('#lblNewEduName span').text('(' + education + ') ' + educationschool + ' ' + major);
        },
        error: function (jqXHR, textStatus, errorThrown) {
            TOPCO.showLoading(false);
            alert(queryFormError);
        }
    });
}
function GetRecomType(cocode, soprolename) {
    $('#ddlRecomType select').empty();
    if (cocode === 'H' || cocode === 'H01') {
        if (soprolename.indexOf('業務主管') != -1 || soprolename.indexOf('一般業務') != -1 || soprolename.indexOf('設備業務') != -1 || soprolename.indexOf('工程業務') != -1)
        $('#ddlRecomType select').append($('<option>').val('3').text('業務、運輸'));
        else if (soprolename.indexOf('工程主管') != -1 || soprolename.indexOf('技術同仁') != -1)
            $('#ddlRecomType select').append($('<option>').val('4').text('工程師'));
        else if (soprolename.indexOf('秘書') != -1 || soprolename.indexOf('幕僚') != -1 || soprolename.indexOf('其他') != -1 || soprolename.indexOf('行政幕僚主管') != -1)
            $('#ddlRecomType select').append($('<option>').val('6').text('營運幕僚'));
    }
    else if (cocode === 'J23') {
        if (soprolename.indexOf('工程主管') != -1 || soprolename.indexOf('技術同仁') != -1)
        $('#ddlRecomType select').append($('<option>').val('4').text('工程師'));
        else if (soprolename.indexOf('秘書') != -1 || soprolename.indexOf('幕僚') != -1 || soprolename.indexOf('其他') != -1 || soprolename.indexOf('行政幕僚主管') != -1)
        $('#ddlRecomType select').append($('<option>').val('6').text('營運幕僚'));
    }
    else {
        if (soprolename.indexOf('業務主管') != -1 || soprolename.indexOf('一般業務') != -1 || soprolename.indexOf('設備業務') != -1 || soprolename.indexOf('工程業務') != -1)
            $('#ddlRecomType select').append($('<option>').val('3').text('業務銷售'));
        else if (soprolename.indexOf('工程主管') != -1)
            $('#ddlRecomType select').append($('<option>').val('4').text('環工工程師'));
        else if (soprolename.indexOf('技術同仁') != -1)
            $('#ddlRecomType select').append($('<option>').val('5').text('設備工程師'));
        else if (soprolename.indexOf('秘書') != -1 || soprolename.indexOf('幕僚') != -1 || soprolename.indexOf('其他') != -1 || soprolename.indexOf('行政幕僚主管') != -1)
            $('#ddlRecomType select').append($('<option>').val('6').text('營運幕僚'));
    }
}
function showAmt(val, str, el) {
    if (val === undefined || val === '') return;
    var cocode = $('#hidNewCoCode input').val();
    var recomtype = $('#ddlRecomType select').val();
    var newdclass = $('#lblNewDClass span').text();
    if (cocode === 'J07' || cocode === 'J10' || cocode === 'J17') {
        $('#txtRecomAmt input').val('1000');
    }
    else if (cocode === 'J18' || cocode === 'A01') {
        switch (val) {
            case 'A':
                $('#txtRecomAmt input').val('0');
                break;
            case 'B':
                $('#txtRecomAmt input').val('1000');
                break;
            case 'C':
                $('#txtRecomAmt input').val('2000');
                break;
        }
    }
    else if (cocode === 'H' || cocode === 'H01') {
        if (val === 'A') {
            $('#txtRecomAmt input').val('3000');
        }
        else if (val === 'B') {
            if (recomtype === '3') {
                if (newdclass <= '03')
                    $('#txtRecomAmt input').val('3000');
                else if ('04' <= newdclass <= '06')
                    $('#txtRecomAmt input').val('4000');
                else if ('07' <= newdclass <= '08')
                    $('#txtRecomAmt input').val('8000');
                else if (newdclass >= '09')
                    $('#txtRecomAmt input').val('10000');
            }
            else if (recomtype === '4') {
                if (newdclass <= '03')
                    $('#txtRecomAmt input').val('5000');
                else if ('04' <= newdclass <= '06')
                    $('#txtRecomAmt input').val('8000');
                else if ('07' <= newdclass <= '08')
                    $('#txtRecomAmt input').val('15000');
                else if (newdclass >= '09')
                    $('#txtRecomAmt input').val('20000');
            }
            else if (recomtype === '6') {
                if (newdclass <= '03')
                    $('#txtRecomAmt input').val('0');
                else if ('04' <= newdclass <= '06')
                    $('#txtRecomAmt input').val('2000');
                else if ('07' <= newdclass <= '08')
                    $('#txtRecomAmt input').val('6000');
                else if (newdclass >= '09')
                    $('#txtRecomAmt input').val('10000');
            }
        }
        else if (val === 'C') {
            if (recomtype === '3') {
                if (newdclass <= '03')
                    $('#txtRecomAmt input').val('3000');
                else if (newdclass === '04')
                    $('#txtRecomAmt input').val('4000');
                else if (newdclass === '05')
                    $('#txtRecomAmt input').val('5000');
                else if (newdclass === '06')
                    $('#txtRecomAmt input').val('6000');
                else if ('07' <= newdclass <= '08')
                    $('#txtRecomAmt input').val('8000');
                else if (newdclass >= '09')
                    $('#txtRecomAmt input').val('10000');
            }
            else if (recomtype === '4') {
                if (newdclass <= '03')
                    $('#txtRecomAmt input').val('7000');
                else if (newdclass === '04')
                    $('#txtRecomAmt input').val('8000');
                else if (newdclass === '05')
                    $('#txtRecomAmt input').val('9000');
                else if (newdclass === '06')
                    $('#txtRecomAmt input').val('10000');
                else if ('07' <= newdclass <= '08')
                    $('#txtRecomAmt input').val('15000');
                else if (newdclass >= '09')
                    $('#txtRecomAmt input').val('20000');
            }
            else if (recomtype === '6') {
                if (newdclass <= '03')
                    $('#txtRecomAmt input').val('0');
                else if (newdclass === '04')
                    $('#txtRecomAmt input').val('2000');
                else if (newdclass === '05')
                    $('#txtRecomAmt input').val('3000');
                else if (newdclass === '06')
                    $('#txtRecomAmt input').val('4000');
                else if ('07' <= newdclass <= '08')
                    $('#txtRecomAmt input').val('6000');
                else if (newdclass >= '09')
                    $('#txtRecomAmt input').val('10000');
            }
        }
    }
    else if (cocode === 'J23') {
        if (val === 'A')
            $('#txtRecomAmt input').val('2000');
        else if (val === 'B') {
            if (recomtype === '04') {
                if (newdclass === '01')
                    $('#txtRecomAmt input').val('3000');
                else if (newdclass === '02')
                    $('#txtRecomAmt input').val('5000');
                else if (newdclass === '03')
                    $('#txtRecomAmt input').val('7000');
                else if (newdclass === '04')
                    $('#txtRecomAmt input').val('8000');
                else if ('05' <= newdclass <= '06')
                    $('#txtRecomAmt input').val('15000');
                else if (newdclass >= 07)
                    $('#txtRecomAmt input').val('20000');
            }
            else if (recomtype === '06') {
                if ('01' <= newdclass <= '02')
                    $('#txtRecomAmt input').val('2000');
                else if (newdclass === '03')
                    $('#txtRecomAmt input').val('3000');
                else if (newdclass === '04')
                    $('#txtRecomAmt input').val('4000');
                else if ('05' <= newdclass <= '06')
                    $('#txtRecomAmt input').val('5000');
                else if (newdclass >= 07)
                    $('#txtRecomAmt input').val('10000');
            }
        }
        else if (val === 'C') {
            if (recomtype === '04') {
                if (newdclass === '01')
                    $('#txtRecomAmt input').val('5000');
                else if (newdclass === '02')
                    $('#txtRecomAmt input').val('7000');
                else if (newdclass === '03')
                    $('#txtRecomAmt input').val('9000');
                else if (newdclass === '04')
                    $('#txtRecomAmt input').val('10000');
                else if ('05' <= newdclass <= '06')
                    $('#txtRecomAmt input').val('15000');
                else if (newdclass >= 07)
                    $('#txtRecomAmt input').val('20000');
            }
            else if (recomtype === '06') {
                if (newdclass === '01')
                    $('#txtRecomAmt input').val('3000');
                else if (newdclass === '02')
                    $('#txtRecomAmt input').val('4000');
                else if (newdclass === '03')
                    $('#txtRecomAmt input').val('5000');
                else if (newdclass === '04')
                    $('#txtRecomAmt input').val('6000');
                else if ('05' <= newdclass <= '06')
                    $('#txtRecomAmt input').val('7000');
                else if (newdclass >= 07)
                    $('#txtRecomAmt input').val('10000');
            }
        }
    }
    else {
        if (val === 'A')
            $('#txtRecomAmt input').val('1000');
        else if (val === 'B' || val === 'C') {
            if (recomtype === '3' || recomtype === '5') {
                if (newdclass <= '03')
                    $('#txtRecomAmt input').val('2000');
                else if ('03' < newdclass <= '06')
                    $('#txtRecomAmt input').val('4000');
                else if ('06' < newdclass <= '08')
                    $('#txtRecomAmt input').val('8000');
                else if (newdclass > '08')
                    $('#txtRecomAmt input').val('10000');
            }
            else if (recomtype === '4') {
                if (newdclass <= '03')
                    $('#txtRecomAmt input').val('3000');
                else if ('03' < newdclass <= '06')
                    $('#txtRecomAmt input').val('8000');
                else if ('06' < newdclass <= '08')
                    $('#txtRecomAmt input').val('15000');
                else if (newdclass > '08')
                    $('#txtRecomAmt input').val('20000');
            }
            else if (recomtype === '6') {
                if (newdclass <= '03')
                    $('#txtRecomAmt input').val('0');
                else if ('03' < newdclass <= '06')
                    $('#txtRecomAmt input').val('2000');
                else if ('06' < newdclass <= '08')
                    $('#txtRecomAmt input').val('6000');
                else if (newdclass > '08')
                    $('#txtRecomAmt input').val('10000');
            }
        }
    }
    return false;
}
function RecomTypeValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}
function RecomClassValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}
//XML字串轉JSON
function parseXmlToJson(xml) {
    var json = {};
    for (var res of xml.matchAll(/(?:<(\w*)(?:\s[^>]*)*>)((?:(?!<\1).)*)(?:<\/\1>)|<(\w*)(?:\s*)*\/>/gm)) {
        var key = res[1] || res[3];
        var value = res[2] && parseXmlToJson(res[2]);
        json[key] = ((value && Object.keys(value).length) ? value : res[2]) || null;
    }
    return json;
}
//格式化日期字串為yyyy/MM/dd
function formatInputDate(date) {
    var year = date.getFullYear();
    var mon = date.getMonth() + 1;
    var day = date.getDate();

    return year + "/" + (mon < 10 ? ('0' + mon) : mon) + "/" + (day < 10 ? ('0' + day) : day);
}