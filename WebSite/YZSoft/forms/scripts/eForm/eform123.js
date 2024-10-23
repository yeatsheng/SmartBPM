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
}
function atcNewEmpOnChange(e, row, text) {
    if (row === undefined || row === '') {
        return;
    }
    TOPCO.showLoading();
    var empno = row.EMPNO;
    GetHighEducation(empno);
    $.ajax({
        type: 'GET',
        url: '../../Handlers/eForm123.ashx?method=getTSC&EmpNo=' + empno,
        success: function (data) {
            var result = parseXmlToJson(JSON.parse(data));
            var cocode = result['DirectDeptShortName'];
            var dept = result['DepartmentShortName'];
            var position = result['PositionName'];
            var leader = result['DirectorCnName'];
            var dclass = result['Grade'];
            var hiredate = formatInputDate(new Date(result['Date']));
            $('#lblNewCoCodeName span').text(cocode);
            $('#lblNewDeptName span').text(dept);
            $('#lblNewDutyName span').text(position);
            $('#lblNewLeaderName span').text(leader);
            $('#lblNewDClass span').text(dclass);
            $('#lblNewHireDate span').text(hiredate);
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