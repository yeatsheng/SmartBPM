var formId = "FRM001";
debugger;
$(document).ready(function () { 
    TOPCO.FnBeforeDraft = function (data) {
        //暫存前事件
        return DoTransaction(data);
    }
    
    TOPCO.FnBeforeSubmit = function (data) {
        //送件前事件
        return DoTransaction(data);
    }
});
TOPCO.FnsReady.push(function () {
    TOPCO.lockRejectForm();
});

function DoTransaction(data) {
    TOPCO.tempData = data;

    if (!validation(data)) return false;
    
    //TOPCO.showLoading();
    var resultData = TOPCO.ajax('../../Handlers/eForm001.ashx?method=DoTransaction', data['FormData']);
    TOPCO.setFormValue('FRM001', 'DestinationUserA', resultData.DestinationUserA);
    TOPCO.setFormValue('FRM001', 'DestinationUserB', resultData.cosignusers);

    
    //$.ajax({
    //    type: 'Post',
    //    url: '../../Handlers/eForm001.ashx?DateFormat=text&method=DoTransaction',
    //    async: false,
    //    data: JSON.stringify(data['FormData']),
    //    success: function (result) {

    //        try {
    //            var data = JSON.parse(result);
    //            //將要寫入的資料補充進去

    //            var resultData = TOPCO.ajax('../../Handlers/eForm001.ashx?method=DoTransaction', data['FormData']);
    //            TOPCO.setFormValue('FRM001', 'DestinationUserA', resultData.DestinationUserA);
    //            TOPCO.setFormValue('FRM001', 'DestinationUserB', resultData.cosignusers);

    //        } catch (e) {
    //            return false;
    //        }

    //        TOPCO.showLoading(false);
    //    },
    //    error: function (jqXHR, textStatus, errorThrown) {
    //        TOPCO.showLoading(false);
    //        return false;
    //    }
    //});
    return true;
}


function validation(data) {

    var bpStation = $("#hfBpStation").val();
   
    if (validateMsg === undefined) return true;

    debugger;
    var msg = '';
    var frm001 = data['FormData']['FRM001'];

      
    



    if (msg != '') alert(msg);

    return msg == '';
}
debugger;

function genBuisnessTripDate(val, stre, el) {
    //if (val == '') return false;
    //var $eDate = $('#hidEBuisnessTripDate input').val().substring(0, 10).replace(/-/g, '/');


    //$(el).parent().append($eDate);

    //return true;

    var sDate = $('#hidSBuisnessTripDate input').val().substring(0, 10).replace(/-/g, '/');
    var eDate = $('#hidEBuisnessTripDate input').val().substring(0, 10).replace(/-/g, '/');

    $(el).parent().append(sDate + '~' + eDate);

    return true;
}

debugger;
function UsereFormHistory028OnChange(e, row, text) {
    alert(row);
    //$('#<%= hidAttachFormUrl.ClientID %> input').val(row['ITEMCLIENT']);
    //    <% if (!string.IsNullOrEmpty(OnClientSelectedValueChanged)) { %>
    //    "<%= OnClientSelectedValueChanged %>(e, row, text)";
    //    <% } %>


    }

//附加表單出差申請
function atcAttachListOnChange(obj, cols, val) {
    debugger;
    alert(cols);
    //var cocode = row.COCODE;
    //var EMPNAMEC = cols.EMPNAMEC;

    //alert(EMPNAMEC);

    //$('#txtFrom_txt_Text').val(data.EMPNAMEC);
    //$("#txtFromName input").val(EMPNAMEC);

    //網址的部分，需要在自動完成設定跟建立JS事件，當觸發時把所選的URL存到隱藏欄位去
    atcAttachList_txt_Text_parameter.onClientSelectedValueChanged = atcAttachListOnChange;
}
//atcAttachList_txt_Text_parameter.onClientSelectedValueChanged = atcAttachListOnChange;






//格式化日期字串為yyyy-MM-dd
function formatInputDate(date) {
    var year = date.getFullYear();
    var mon = date.getMonth() + 1;
    var day = date.getDate();

    return year + "-" + (mon < 10 ? ('0' + mon) : mon) + "-" + (day < 10 ? ('0' + day) : day);
}
function GetFormatDate(val, stre, el) {
    $(el).find('span').append(val.substring(0, 10).replace(/-/g, '/'));
    return false;
}

debugger;
function UsereFormHistory028001OnChange(e, row, text) {

    alert('JS001');
    var rblAreaId = row.Area;
    var SbookingDate = row.SbookingDate;
    var EbookingDate = row.EbookingDate;

    $('#dptSBuisnessTripDate input').val(SbookingDate);
    $('#dptEBuisnessTripDate input').val(EbookingDate);
}

function AreaIdValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return true;
}