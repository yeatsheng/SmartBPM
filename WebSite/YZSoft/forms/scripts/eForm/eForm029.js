
$(document).ready(function () {

    TOPCO.FnsReady.push(showCoCodeColumns);

    TOPCO.FnBeforeDraft = function (data) {
        setValue(data);

        return true;
    }

    TOPCO.FnBeforeSubmit = function (data) {
        if (!validation(data)) return false;

        return true;
    }

    function validation(data) {

        var msg = "";
        var formData = TOPCO.getFormValue();
        var systemId = formData["SystemId"];

        if (systemId == '') {
            alert('<%=string.Format(PageLangs.GetText("EForm_Msg_PleaseSelect", "請選擇{0}!"), PageLangs.GetText("EForm029_SystemName", "系統名稱"))%>');
            return false;
        }

        if (systemId == '007') {

            if (formData["ApplyType"] == '') {
                alert('<%=string.Format(PageLangs.GetText("EForm_Msg_PleaseSelect", "請選擇{0}!"), PageLangs.GetText("EForm029_ApplyType", "申請類別"))%>');
                return false;
            }
        }
        else {

            if (formData["MoreAccounts"] == '') {
                alert('<%=string.Format(PageLangs.GetText("EForm_Msg_PleaseSelect", "請選擇{0}!"), PageLangs.GetText("EForm029_MoreAccounts", "跨公司帳號"))%>');
                return false;
            }

            if (formData["ExpStartDate"] != '' && formData["ExpEndDate"] != '') {
                var expStartDate = new Date(formData["ExpStartDate"]);
                var expEndDate = new Date(formData["ExpEndDate"]);

                if (expStartDate > expEndDate) {
                    alert('<%=PageLangs.GetText("EForm029_ExpDate", "使用期限的開始日期不得大於結束日期")%>');
                    return false;
                }

                var maxExpmonths = parseInt($("#ddlSystemId").find("option:selected").attr("maxExpmonths"), 10);
                var maxDate = expStartDate.setMonth(expStartDate.getMonth() + maxExpmonths + 1);
                if (expEndDate > maxDate) {
                    msg = '<%=PageLangs.GetText("EForm029_OverMaxExpDate", "使用期限最長為{0}個月")%>';
                    alert(msg.replace("{0}", maxExpmonths));
                    return false;
                }
            }

            if (formData["UsageUsers"] == '') {
                alert('<%=string.Format(PageLangs.GetText("EForm_Msg_RequiredInput", "{0} : 必要輸入值欄位"), PageLangs.GetText("EForm029_UsageUsers", "使用人員名單"))%>');
                return false;
            }

            if (formData["Reason"] == '') {
                alert('<%=string.Format(PageLangs.GetText("EForm_Msg_RequiredInput", "{0} : 必要輸入值欄位"), PageLangs.GetText("EForm029_Reason", "簡述申請/取消的內容及理由"))%>');
                return false;
            }
        }

        return true;
    }
});

//系統負責單位選取後動作
function acDeptClientSelectedValueChanged(e, row, text) {
    TOPCO.showLoading();
    var deptNo = row.DEPTNO;
    $.ajax({
        type: 'Get',
        url: '../../Handlers/eForm029.ashx?DateFormat=text&method=GetAmsSystem&deptno=' + deptNo,
        success: function (result) {

            try {

                if (result.indexOf('errorMessage') < 0) {
                    var $thAcSysName = $('#thAcSysName');
                    $thAcSysName.html(TOPCO.convertToHTML(result));
                    TOPCO.showLoading(false);
                    return;
                }

                //當handler處理過程中如果有例外錯誤，BPM會接手回傳對應格式錯誤資訊，這部分也可以自己try catch後自訂
                var data = JSON.parse(result);
                if (typeof (JSON.parse(result)) == 'object') {
                    alert(data.errorMessage);
                    TOPCO.showLoading(false);
                    return;
                }

            } catch (e) {
                console.log(result);
            }

            TOPCO.showLoading(false);
        },
        error: function (jqXHR, textStatus, errorThrown) {
            TOPCO.showLoading(false);
            alert(queryFormError);
        }
    });
}

function addUsager() {
    var usagerNo = $("#ccEmpList_txt_Value").val();
    var usagerName = $("#ccEmpList_txt_Text").val();

    if (usagerNo != null && usagerNo != "") {
        if ($("#usagerTable td:contains('" + usagerNo + "')").length > 0) {
            alert($("#hasUsager").text());
            $("#ccEmpList_txt_Value").val("");
            $("#ccEmpList_txt_Text").val("");
            $("#ccEmpList input").focus();
            return;
        }

        appendUsage(usagerNo, usagerName);

        $("#ccEmpList_txt_Value").val("");
        $("#ccEmpList_txt_Text").val("");
        $("#ccEmpList input").focus();
    }
}

function appendUsage(usagerNo, usagerName) {
    var usagerHtml = "<tr>";
    usagerHtml += "<td><a onclick='removeUsager(this);' style='cursor: pointer;'><img src='../../images/eform/trash.gif' style='border-width: 0px;'><span style='padding-left: 2px;'>刪除</span></a></td>";
    usagerHtml += "<td>" + usagerNo + "</td>";
    usagerHtml += "<td>" + usagerName + "</td>";
    usagerHtml += "</tr>";

    $('#usagerTable > tbody:last-child').append(usagerHtml);
}

function removeUsager(target)
{
    $(target).parents("tr").remove();
}


//切換系統名稱
function changeSystemId() {
    var systemId = $("#ddlSystemId").val();

    //系統名稱 - 資訊安全策略
    if (systemId == '007') {

        $(".not007").hide();

        $(".is007").show();

        $("#ddlApplyType").val("");
        $("#divApplyTypeContent").empty();
        $("#divApplyTypeRemark").empty();
    }
    else {
        $("#divApplyTypeContent").html();

        $(".not007").show();

        $(".is007").hide();

        showExpDateRow();

        showCoCodeColumns();

        $("#divSelectCoSign").show();
        $("#divFormFileUpload").show();
        $("#divUsereFormHistory").show();
    }
}

//使用期限欄位的開始日期變更後處理
function expStartDateChanged() {
    var showExpDateType = $("#ddlSystemId").find("option:selected").attr("showexpdatetype");
    var defaultmonth = parseInt($("#ddlSystemId").find("option:selected").attr("defaultexpmonths"), 10);
    if (showExpDateType == "2")
        setExpDate(defaultmonth);
}

//格式化日期字串為yyyy-MM-dd
function formatInputDate(date) {
    var year = date.getFullYear();
    var mon = date.getMonth() + 1;
    var day = date.getDate();

    return year + "-" + (mon < 10 ? ('0' + mon) : mon) + "-" + (day < 10 ? ('0' + day) : day);
}

//設定使用期限欄位的結束日期
function setExpDate(addMonth) {
    var now = new Date($("#cpExpStartDate").val());
    var ds = new Date(now.setMonth(now.getMonth() + addMonth));

    var formattedDate = formatInputDate(ds);

    $("#cpExpEndDate").val(formattedDate);
}

//切換申請類別
function showApplyTypeContent() {
    var coCode = YZSoft.LoginUser.CoCode;
    var applyType = $("#ddlApplyType").val();

    TOPCO.showLoading();
    $.ajax({
        type: 'Get',
        url: '../../Handlers/eForm029.ashx?method=GetApplyTypeContent&coCode=' + coCode + '&applyType=' + applyType,
        success: function (result) {
            var data = JSON.parse(result);
            if (data.success != true) {
                TOPCO.showLoading(false);
                alert(data.msg);
                return;
            }
            else {
                $("#divApplyTypeContent").html(data.content);
                $("#divApplyTypeRemark").html(data.remark);

                if (data.coSignuservisible == "Y") {
                    $("#divSelectCoSign").show();
                }
                else {
                    $("#divSelectCoSign").hide();
                }

                if (data.fileuploadvisible == "Y") {
                    $("#divFormFileUpload").show();
                }
                else {
                    $("#divFormFileUpload").hide();
                }

                if (data.attacklistvisible == "Y") {
                    $("#divUsereFormHistory").show();
                }
                else {
                    $("#divUsereFormHistory").hide();
                }

                $("input[name='HasScan']").click(function () {
                    if ($(this).val() == "2") {
                        $("input[name='ScanResult']").attr('disabled', false);
                    }
                    else {
                        $("input[name='ScanResult']").prop('checked', false);
                        $("input[name='ScanResult']").attr('disabled', true);
                    }
                });

                TOPCO.showLoading(false);
            }
        },
        error: function (jqXHR, textStatus, errorThrown) {
            TOPCO.showLoading(false);
            alert(queryFormError);
        }
    });
}

function showCoCodeColumns() {
    if (YZSoft.LoginUser.CoCode == "T") {
        $("#divMoreAccounts").hide();
        $("#defaultInstalSoftWare").hide();
        $("#coCodeTInstalSoftWare").show();
    }
    else if (YZSoft.LoginUser.CoCode == "M") {
        $("#divMoreAccounts").hide();
        $("#coCodeTInstalSoftWare").hide();
    }
    else {
        $("#divMoreAccounts").show();
        $("#defaultInstalSoftWare").show();
        $("#coCodeTInstalSoftWare").hide();
    }

    appendUsage(YZSoft.LoginUser.Account, YZSoft.LoginUser.DisplayName);
}

//顯示使用期限欄位
function showExpDateRow() {
    var systemId = $("#ddlSystemId").val();
    var showExpDateType = $("#ddlSystemId").find("option:selected").attr("showexpdatetype");
    var showExpDateTitleKey = $("#ddlSystemId").find("option:selected").attr("expdatetitlekey");
    var defaultmonth = parseInt($("#ddlSystemId").find("option:selected").attr("defaultexpmonths"), 10);
    var maxExpmonths = parseInt($("#ddlSystemId").find("option:selected").attr("maxExpmonths"), 10);

    if (systemId == "" || showExpDateType == "0") {
        $("#divExpDate").hide();
        $("#cpExpStartDate").val('');
        $("#cpExpEndDate").val('');
    }
    else {
        var now = new Date();

        var formatedDate = formatInputDate(now);

        $("#cpExpStartDate").val(formatedDate);
        setExpDate(defaultmonth);
        $("#divExpDate").show();

        if (showExpDateTitleKey == "0") {
            $("#lblExp_Note").hide();
        }
        else {
            $("#lblExp_Note").show();
        }

        if (showExpDateType == "2") {
            $("#btnThreeMonth").hide();
            $("#btnHalfYear").hide();
            $("#btnOneYear").hide();
            $("#cpExpEndDate").prop("readonly", true);
        }
        else {
            $("#cpExpEndDate").prop("readonly", false);

            if (maxExpmonths == 0 || maxExpmonths >= 3)
                $("#btnThreeMonth").show();
            else
                $("#btnThreeMonth").hide();

            if (maxExpmonths == 0 || maxExpmonths >= 6)
                $("#btnHalfYear").show();
            else
                $("#btnHalfYear").hide();

            if (maxExpmonths == 0 || maxExpmonths >= 12)
                $("#btnOneYear").show();
            else
                $("#btnOneYear").hide();
        }
    }
}

function setValue(data) {
    var formId = "FRM029";
    var systemId = $("#ddlSystemId").val();
    var showExpDateType = $("#ddlSystemId").find("option:selected").attr("showexpdatetype");

    data["FormData"]["SystemId"] = systemId;
    data["FormData"]["SystemName"] = $('#ddlSystemId').text();

    if (systemId == "007") {
        var applyType = $("#ddlApplyType").val();
        TOPCO.setFormValue(formId, 'ApplyType', applyType);
        TOPCO.setFormValue(formId, 'ApplyTypeName', $("#ddlApplyType").text());


    }
    else {

        TOPCO.setFormValue(formId, 'UseYN', $("[name = 'rblUseYN']:checked").val());
        TOPCO.setFormValue(formId, 'UserNo', $('#txtUserNo').val());

        if (YZSoft.LoginUser.CoCode == "T") {
            TOPCO.setFormValue(formId, 'InstalSoftWare', $("[name = 'coCodeTInstalSoftWare']:checked").val());
        }
        else {
            TOPCO.setFormValue(formId, 'InstalSoftWare', $("[name = 'instalSoftWareOptions']:checked").val());
        }

        if (YZSoft.LoginUser.CoCode != "M" && YZSoft.LoginUser.CoCode != "T") {
            TOPCO.setFormValue(formId, 'MoreAccounts', $("[name = 'moreAccounts']:checked").val());
        }

        TOPCO.setFormValue(formId, 'Reason', $('#txtReason').val());

        var usagers = [];
        $('#usagerTable tr td:eq(1)').each(function () {
            debugger;
            //usagers.push($(this).val());
        });

        TOPCO.setFormValue(formId, 'UsageUsers', usagers.join(";"));

        if (showExpDateType != "0") {

        }
    }

    var userList = [];
    userList.push({ CoCode: 'A', EmpNo: '04076', EmpNamec: 'AAA' });//屬性名稱要與資料表名稱一致
    userList.push({ CoCode: 'A', EmpNo: '04077', EmpNamec: 'BBB' });
    TOPCO.setFormValues('FRM029_D1', userList);//多筆範例
}




