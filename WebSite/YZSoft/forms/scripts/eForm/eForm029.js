var formId = "FRM029";
var amsprocess = [];

TOPCO.FnsReady.push(function () {
    showCoCodeColumns();

    if ($("#hfTempData").val() != "" && $("#hfTempData").val() != undefined) {
        loadTempData();

        TOPCO.lockRejectForm();
    }

    if ($("#hfJsonFormData").val() != "" && $("#hfJsonFormData").val() != undefined) {
        loadApproveData();
    }
});

$(document).ready(function () {
   
    TOPCO.FnBeforeDraft = function (data) {
        return doTrasaction(data);
    }

    TOPCO.FnBeforeSubmit = function (data) {
        return doTrasaction(data);
    }

    TOPCO.FnAfterPost = function (info) {
        if (info.success == true) {
            var bpStation = $("#hfBpStation").val();
            var loadedData = TOPCO.tempData["FormData"];

            if (bpStation === "B" || (bpStation === "G" && loadedData.FRM029.HasReceiver === "Y"))  {
                sendReceiverReminder();
            }
        }
    }

    function doTrasaction(data) {
        TOPCO.tempData = data;//固定用法，將區域變數指定給全域，這樣在AJAX呼叫後才指定的到(call by ref)
        var bpStation = $("#hfBpStation").val();
        var isReject = $("#hfIsReject").val();

        if (data.FormData.APP_EFORM_COMMON.FormInstID == "" || data.FormData.APP_EFORM_COMMON.FormInstID == undefined
            || isReject === "Y") {
            setValue();
        }
        else {
            var tempData = $("#hfJsonFormData").val();
            var loadedData = Ext.decode(tempData);
            loadedData.FRM029.HasReceiver = "N";
            loadedData.FRM029.AssignReceivers = "";
            loadedData.FRM029.ReceiverAttachFiles = data.FormData.FRM029.ReceiverAttachFiles;

            if (data.FormData.FRM029 != null)
                loadedData.FRM029.ReceiverAttachFiles = data.FormData.FRM029.ReceiverAttachFiles;

            if (bpStation == "B" || bpStation == "G") {
                var assignReceivers = [];
                var receivers = [];
                var receiversDetail = [];

                if (loadedData.FRM029.ReceiveEmpNo != null) {
                    receivers = loadedData.FRM029.ReceiveEmpNo.split(";");
                    receiversDetail = loadedData.FRM029.ReceiveEmpDetail.split(";");
                }

                $("#receiverTable tbody tr").each(function () {
                    var empNo = $(this).find("td:nth-child(2)").text();
                    var empName = $(this).find("td:nth-child(3)").text();

                    assignReceivers.push(empNo);

                    if (receivers.indexOf(empNo) < 0) {
                        receivers.push(empNo);
                        receiversDetail.push(empNo + "_" + empName);
                    }
                });

                loadedData.FRM029.AssignReceivers = assignReceivers.join(";");
                loadedData.FRM029.ReceiveEmpNo = receivers.join(";");
                loadedData.FRM029.ReceiveEmpDetail = receiversDetail.join(";");

                if (assignReceivers.length > 0) {
                    loadedData.FRM029.HasReceiver = "Y";
                }
            }

            if (bpStation == "F") {

                if (loadedData.FRM029.SystemId == "007") {
                    var applyTypeValues = JSON.parse(loadedData.FRM029.ContentValue);
                    var contentValue = getContentValue(bpStation, applyTypeValues);
                    loadedData.FRM029.ContentValue = JSON.stringify(contentValue);

                    if (loadedData.FRM029.ApplyType == "3") {
                        loadedData.FRM029.ReceiverAttachFiles = data.FormData.FRM029.ReceiverAttachFiles;
                    }
                }
                else {
                    var setupUsagers = [];
                    var setupUsagersDetail = [];
                    $("[id^='amsTable_']").each(function () {
                        var id = $(this).attr("id");
                        var deptNo = "";
                        var amsId = "";
                        var ids = id.split("_");
                        if (ids.length == 4 && ids[2].length != "") {
                            deptNo = ids[1];
                            amsId = ids[2];
                            var isReuired = ids[3];
                            var usagers = [];
                            var usagersDetail = [];
                            $("#" + id + " tbody tr").each(function () {
                                var empNo = $(this).find("td:nth-child(2)").text();
                                var empName = $(this).find("td:nth-child(3)").text();
                                usagers.push(empNo);
                                usagersDetail.push(empNo + "_" + empName);
                            });

                            //若AMS系統使用人員名單為空且非必填的AMS系統，則不會被加入
                            if (usagers.length != 0 || isReuired != "N") {
                                var amsNameId = "amsName_" + amsId;
                                var amsName = $("#" + amsNameId).text().trim();
                                var deptNameId = "amsDept_" + deptNo;
                                var deptName = $("#" + deptNameId).text().trim();
                                setupUsagers.push(amsId + ":" + usagers.join(","));
                                setupUsagersDetail.push(deptNo + "_" + deptName + "-" + amsId + "_" + amsName + "_" + isReuired + ":" + usagersDetail.join(","));
                            }
                        }
                    });
                    loadedData.FRM029.SetupUsageUsers = setupUsagers.join(";");
                    loadedData.FRM029.SetupUsageUsersDetail = setupUsagersDetail.join(";");
                }
            }

            TOPCO.tempData["FormData"] = loadedData;
        }

        if (!validation(data)) return false;

        var url = '../../Handlers/eForm029.ashx' + window.location.search + '&method=DoTransaction';
        doTransactionresult = false;

        $.ajax({
            type: 'Post',
            url: url,
            async: false,
            data: JSON.stringify(data['FormData']),
            success: function (result) {

                try {
                    var data = JSON.parse(result);

                    if (data.success !== undefined && !data.success) {
                        alert(data.errorMessage);
                        doTransactionresult = false;
                        return;
                    }

                    //將要寫入的資料補充進去
                    if (data.BpStation == "") {
                                               
                    }   
                    var resultData = JSON.parse(result);
                    if (resultData == null) {
                        doTransactionresult = false;
                        return;
                    }
                    //更新各節點簽核人員
                    for (let i = 0; i < Object.keys(resultData).length; i++) {
                        var key = Object.keys(resultData)[i];
                        var val = resultData[key];
                        if (val != null) {
                            TOPCO.setFormValue(formId, key, val);
                        }
                    }

                } catch (e) {
                    doTransactionresult = false;
                    return;
                }

                doTransactionresult = true;
            },
            error: function (jqXHR, textStatus, errorThrown) {
                doTransactionresult = false;
                return;
            }
        });

        TOPCO.showLoading(false);
        return doTransactionresult;
    }

    function validation(data) {

        var msg = "";
        var formData = data.FormData.FRM029;
        var systemId = formData.SystemId;
        var bpStation = $("#hfBpStation").val();

        if (systemId == "") {
            alert(validateMsg["noSystemName"]);
            return false;
        }

        if (systemId == "007") {
            var applyType = formData["ApplyType"];
            if (applyType == "") {
                alert(validateMsg["noApplyType"]);
                return false;
            }

            if (bpStation == "" || bpStation == undefined) {
                bpStation = "Apply";
            }

            var result = getApplyTypeValues(YZSoft.LoginUser.CoCode, applyType);
            var contentValue = JSON.parse(formData.ContentValue);
            var msg = "";
            var hasScanValue = "";
            var scanExceptionDirValue = "";
            var scanExceptionFileValue = "";
            var copyStartDate = "";
            var copyStartTime = "";
            var copyEndDate = "";
            var copyEndTime = "";
            $(result.applytypevalues).each(function () {
                var headerName = this["HeaderName"];
                var rowIndex = this["Row_Idx"];
                var cellIndex = this["Cell_Idx"];
                var idx = this["Idx"];
                var isRequired = this["Required"];

                $(contentValue).each(function () {
                    if (rowIndex == this.Row_Idx && cellIndex == this.Cell_Idx && idx == this.Idx) {
                        if (applyType == "0") {
                            if (this.KeyName == "ScanExceptionDir") {
                                scanExceptionDirValue = this.Value;
                            }

                            if (this.KeyName == "ScanExceptionFile") {
                                scanExceptionFileValue = this.Value;
                            }

                            if (this.KeyName == "HasScan") {
                                hasScanValue = this.Value;
                            }
                        }
                        else if (applyType == "3") {
                            if (this.KeyName == "StartDate") {
                                copyStartDate = this.Value;
                            }

                            if (this.KeyName == "StartTime") {
                                copyStartTime = this.Value;
                            }

                            if (this.KeyName == "EndDate") {
                                copyEndDate = this.Value;
                            }

                            if (this.KeyName == "EndTime") {
                                copyEndTime = this.Value;
                            }
                        }

                        var editStations = this.EditStation.split(",");
                        var invisibleStation = this.InvisibleStation.split(",");

                        if (invisibleStation.indexOf(bpStation) < 0) {
                            if (editStations.indexOf(bpStation) >= 0) {
                                if (this.Value == "" || this.Value == undefined) {

                                    if (this.KeyName == "HasOffShelf") {
                                        msg = validateMsg["hasOffShelf"];
                                        return false;
                                    }
                                    else if (this.KeyName == "ScanResult") {
                                        if (hasScanValue == "2") {
                                            msg = validateMsg["virustotalAlert1"];
                                            return false;
                                        }
                                    }
                                    else {
                                        if (isRequired == "Y") {
                                            msg = validateMsg["requiredInput"].replaceAll('{0}', headerName);
                                            return false;
                                        }
                                    }
                                }
                                else {
                                    if (this.KeyName == "ScanResult" && hasScanValue == "2") {
                                        if (TOPCO.getUploadFiles().length == 0) {
                                            msg = validateMsg["virustotalAlert2"];
                                            return false;
                                        }
                                    }
                                }
                            }
                        }
                    }
                });

                if (msg != "") {
                    return false;
                }
            });

            if (msg == "") {
                if (applyType == "0" && scanExceptionDirValue == "" && scanExceptionFileValue == "") {
                    msg = validateMsg["scanAlert"];
                }
                else if (applyType == "3") {
                    const [startYear, startMonth, startDay] = copyStartDate.split('/');
                    const [endYear, endMonth, endDay] = copyEndDate.split('/');
                    var copyStartDateTime = new Date(+startYear, +startMonth - 1, +startDay, copyStartTime);
                    var copyEndDateTime = new Date(+endYear, +endMonth - 1, +endDay, copyEndTime);

                    if (copyStartDateTime > copyEndDateTime) {
                        msg = validateMsg["overCopyEndDate"];
                    }

                    var maxDateTime = copyStartDateTime.setMonth(copyStartDateTime.getMonth() + 12);
                    if (copyEndDateTime > maxDateTime) {
                        msg = validateMsg["overMaxCopyDate"];
                    }
                }
            }

            if (msg != "") {
                alert(msg);
                return false;
            }
        }
        else {
            //發起或暫存關卡
            if (bpStation == "" || bpStation == undefined) {

                if (formData.MoreAccounts == "") {
                    alert(validateMsg["noMoreAccounts"]);
                    return false;
                }

                var showExpDateType = $("#ddlSystemId").find("option:selected").attr("showexpdatetype");
                var isRequired = $("#ddlSystemId").find("option:selected").attr("expdaterequired");

                if (systemId != "" && showExpDateType != "0") {
                    if (isRequired == "Y") {
                        if (formData.ExpStartDate == "") {
                            alert(validateMsg["noExpStartDate"]);
                            return false;
                        }
                        else if (formData.ExpEndDate == "") {
                            alert(validateMsg["noExpEndDate"]);
                            return false;
                        }
                    }

                    if (formData.ExpStartDate != '' && formData.ExpEndDate != '') {
                        var expStartDate = new Date(formData.ExpStartDate);
                        var expEndDate = new Date(formData.ExpEndDate);

                        if (expStartDate > expEndDate) {
                            alert(validateMsg["overExpEndDate"]);
                            return false;
                        }

                        var maxExpmonths = parseInt($("#ddlSystemId").find("option:selected").attr("maxExpmonths"), 10);
                        if (maxExpmonths > 0) {
                            var maxDate = expStartDate.setMonth(expStartDate.getMonth() + maxExpmonths + 1);
                            if (expEndDate > maxDate) {
                                msg = validateMsg["overMaxExpDate"];
                                alert(msg.replace("{0}", maxExpmonths));
                                return false;
                            }
                        }
                    }
                }

                if (formData.UsageUsers == '') {
                    alert(validateMsg["noUsageUsers"]);
                    return false;
                }

                if (formData.Reason == '') {
                    alert(validateMsg["noReason"]);
                    return false;
                }
            }

            //接案人關卡
            if (bpStation == "F") {
                var msg = "";

                if (reloadAms())
                    return false;

                if (formData.SetupUsageUsers != '') {
                    var amsIds = formData.SetupUsageUsers.split(";");
                    $(amsIds).each(function () {
                        var ams = this.split(":");
                        if (ams.length == 2) {
                            if (ams[1].length == 0) {
                                var amsNameId = "amsName_" + ams[0];
                                msg = $("#" + amsNameId).text() + validateMsg["noSetupUsagers"];
                                return false;
                            }
                        }
                    });

                    if (msg != "") {
                        alert(msg);
                        return false;
                    }
                }

                if (confirm(validateMsg["amsConfirm"])) {
                    return true;
                }
                else
                    return false;
            }
        }
        
        //MIS主管關卡
        if (bpStation == "B") {
            if (formData.ReceiveEmpNo == '') {
                alert(validateMsg["noReceiver"]);
                return false;
            }
        }

        return true;
    }
});

//載入簽核頁資料
function loadApproveData() {
    var tempData = $("#hfJsonFormData").val();
    var data = Ext.decode(tempData);
    var bpStation = $("#hfBpStation").val();

    if (data.FRM029 == null)
        return;

    $("input[name = rblUseYN][value=" + data.FRM029.UseYN + "]").prop('checked', true);

    $("#lblSystemName").text(data.FRM029.SystemName);

    //007: 資訊安全策略
    if (data.FRM029.SystemId == "007") {
        changeSystemId(true);

        $("#lblApplyType").text(data.FRM029.ApplyTypeName);

        loadApplyTypeContent(tempData);
    }
    else {
        changeSystemId(true);

        $("#lblUserNo").text(data.FRM029.UserNo);

        if (data.APP_EFORM_COMMON.Cocode.indexOf("T") == 0) {
            $("input[name = coCodeTInstalSoftWare][value=" + data.FRM029.InstalSoftWare + "]").prop('checked', true);
        }
        else {
            $("input[name = instalSoftWareOptions][value=" + data.FRM029.InstalSoftWare + "]").prop('checked', true);
        }
        $("input[name = moreAccounts][value=" + data.FRM029.MoreAccounts + "]").prop('checked', true);

        if (data.FRM029.ExpStartDate != null) {
            var expStartDate = new Date(data.FRM029.ExpStartDate);
            $("#lblExpStartDate").text(formatInputDate(expStartDate).replaceAll("-", "/"));
        }
        if (data.FRM029.ExpEndDate != null) {
            var expEndDate = new Date(data.FRM029.ExpEndDate);
            $("#lblExpEndDate").text(formatInputDate(expEndDate).replaceAll("-", "/"));
        }

        if (data.FRM029.UsageUsersDetail != "" && data.FRM029.UsageUsersDetail != undefined) {
            var usageUsers = data.FRM029.UsageUsersDetail.split(";");
            $("#usagerTable tbody").empty();

            $(usageUsers).each(function () {
                var empInfo = this.split("_");
                $('#usagerTable > tbody:last-child').append("<tr><td>" + empInfo[0] + "</td><td>" + empInfo[1] + "</td></tr>");
            });
        }

        $("#lblReason").html(data.FRM029.Reason.replaceAll("\n", "<BR />"));

        appendAms(bpStation, data.FRM029.SetupUsageUsersDetail);

        if (bpStation == "B" || bpStation == "G") {
            $("#ccReceiver input").focus();
        }
    }

    //系統名稱 - 資訊安全策略
    if (data.FRM029.SystemId == "007") {

        $(".not007").hide();

        $(".is007").show();
    }
    else {
        $("#divApplyTypeContent").html();

        $(".not007").show();

        $(".is007").hide();

        if (data.FRM029.ExpStartDate == null && data.FRM029.ExpEndDate == null) {
            $("#divExpDate").hide();
        }

        showCoCodeColumns();

        if (bpStation == "F" || data.FRM029.SetupUsageUsers != "") {
            $("#divSetupUsagerTable").show();
        }
        else {
            $("#divSetupUsagerTable").hide();
        }
    }


    if (bpStation == "B") {
        //顯示接案人清單
        if (data.FRM029.ReceiveEmpDetail != "" && data.FRM029.ReceiveEmpDetail != undefined) {
            for (var i = 0; i < data.FRM029.ReceiveEmpDetail.split(';').length; i++) {
                var receiver = data.FRM029.ReceiveEmpDetail.split(';')[i].split('_')[0];
                var receiverName = data.FRM029.ReceiveEmpDetail.split(';')[i].split('_')[1];
                appendUsage($("#receiverTable > tbody:last-child"), receiver, receiverName);
            }
        }
        var misAdminID = TOPCO.getBPRoleUser(data.FRM029.MisAdminBpRoleId, data.FRM029.CoCode);
        if (misAdminID.length != 0) {
            if (misAdminID[0].userId != YZSoft.LoginUser.Account) {
                $('#ccReceiver input').prop('readonly', true);
                $('#btnAdd').prop('disabled', true);
                $("#receiverTable > tbody:last-child a").prop("onclick", null).off("click");
            } else {
                $('#ccReceiver input').prop('readonly', false);
                $('#btnAdd').prop('disabled', false);
            }
        }
    }
}

//載入暫存資料
function loadTempData() {
    var tempData = $("#hfTempData").val();
    var data;
    if ($("#hfTempDataDid").val() != "" && $("#hfTempDataDid").val() != undefined) {
        data = JSON.parse(tempData);
    }
    else if ($("#hfDataTid").val() != "" && $("#hfDataTid").val() != undefined) {
        //退件的處理方式
        data = Ext.decode(tempData);
    }

    if (data.FRM029 == null)
        return;

    $("input[name = rblUseYN][value=" + data.FRM029.UseYN + "]").prop('checked', true);

    $("#ddlSystemId").val(data.FRM029.SystemId);

    //007: 資訊安全策略
    if (data.FRM029.SystemId == "007") {
        changeSystemId(true);

        $("#ddlApplyType").val(data.FRM029.ApplyType);

        loadApplyTypeContent(tempData);
    }
    else {
        changeSystemId(true);

        $("#txtUserNo").val(data.FRM029.UserNo);
        if (data.APP_EFORM_COMMON.Cocode.indexOf("T") == 0) {
            $("input[name = coCodeTInstalSoftWare][value=" + data.FRM029.InstalSoftWare + "]").prop('checked', true);
        }
        else {
            $("input[name = instalSoftWareOptions][value=" + data.FRM029.InstalSoftWare + "]").prop('checked', true);
        }
        $("input[name = moreAccounts][value=" + data.FRM029.MoreAccounts + "]").prop('checked', true);

        if (data.FRM029.ExpStartDate != null) {
            var expStartDate = new Date(data.FRM029.ExpStartDate);
            $("#cpExpStartDate").val(formatInputDate(expStartDate).replaceAll("/", "-"));
        }
        if (data.FRM029.ExpEndDate != null) {
            var expEndDate = new Date(data.FRM029.ExpEndDate);
            $("#cpExpEndDate").val(formatInputDate(expEndDate).replaceAll("/", "-"));
        }

        if (data.FRM029.UsageUsersDetail != "" && data.FRM029.UsageUsersDetail != undefined) {
            var usageUsers = data.FRM029.UsageUsersDetail.split(";");
            $("#usagerTable tbody").empty();

            var selectedTable = $("#usagerTable > tbody:last-child");
            $(usageUsers).each(function () {
                var empInfo = this.split("_");
                appendUsage(selectedTable, empInfo[0], empInfo[1]);
            });
        }

        $("#txtReason").val(data.FRM029.Reason);
    }
}

function reloadAms() {
    var tid = $("#hfDataTid").val();
    if (tid == "" || tid == undefined) {
        return false;
    }

    var tableAmsData = getSetupUsageUsersDetail();
    var data = $("#hfSetupUsageUsersDetail").val();
    var bpStation = $("#hfBpStation").val();

    if (tableAmsData === data) return false;

    $(".amsRow").remove();
    appendAms(bpStation, tableAmsData);

    $(amsprocess).each(function () {
        if (this.Type == "Add") {
            appendSetupUsager(this.Data.AmsDeptNo, this.Data.AmsDeptName, this.Data.AmsSystemId, this.Data.AmsSystemName, this.Data.UsagerNo, this.Data.UsagerName)
        }
        else if (this.Type == "RemoveUsager") {
            $("#" + this.Data.Id + " tbody tr td:contains(" + this.Data.EmpNo + ")").closest("tr").remove();
        }
        else if (this.Type == "RemoveAms") {
            $("#" + this.Data.Id).parent().remove();
        }
    });

    $("#hfSetupUsageUsersDetail").val(tableAmsData);

    alert(validateMsg["hasAmsUpdate"]);

    return true;
}

function appendAms(bpStation, setupUsageUsersDetail) {
    if (setupUsageUsersDetail != "" && setupUsageUsersDetail != undefined) {
        var amsList = setupUsageUsersDetail.split(";");
        $(amsList).each(function () {
            var deptNo = "";
            var deptName = "";
            var amsId = "";
            var amsName = "";
            var isReuired = "";
            var empList = [];
            var contentHtml = "";

            var amsInfo = this.split(":");
            if (amsInfo.length == 2) {
                var amsData = amsInfo[0].split("-");
                if (amsData.length == 2) {
                    var deptInfo = amsData[0].split("_");
                    if (deptInfo.length == 2) {
                        deptNo = deptInfo[0];
                        deptName = deptInfo[1];
                    }

                    var ams = amsData[1].split("_");
                    if (ams.length > 1) {
                        amsId = ams[0];
                        amsName = ams[1];
                        isReuired = ams[2];
                    }
                }
                empList = amsInfo[1].split(",");
            }

            if (bpStation == "F") {
                $(empList).each(function () {
                    var empInfo = this.split("_");
                    if (empInfo.length == 2) {
                        appendSetupUsager(deptNo, deptName, amsId + "_" + isReuired, amsName, empInfo[0], empInfo[1])
                    }
                });
            }
            else {
                $(empList).each(function () {
                    var empInfo = this.split("_");
                    if (empInfo.length == 2) {
                        contentHtml += "<tr ><td>" + empInfo[0] + "</td><td>" + empInfo[1] + "</td></tr>";
                    }
                });

                var usagerHtml = "<div class='row TBborder amsRow'>";
                usagerHtml += "<div class='col-3 ContentA LineR'> " + deptName + "</div> ";
                usagerHtml += "<div class='col-3 ContentA LineR'>" + amsName + "</div>";
                usagerHtml += "<div class='col-6 ContentA'>\
                            <table class='table table-bordered'>\
                               <thead class='table-secondary'>\
                                    <tr>\
                                        <th class='tg-0pky'>"+ $("#lblEmpNoCol").text() + "</th>\
                                        <th class='tg-0pky'>"+ $("#lblEmpNameCol").text() + "</th>\
                                    </tr>\
                               </thead><tbody>" + contentHtml + "</tbody></table></div>";
                usagerHtml += "</div>";

                if ($(".amsRow:last").length == 0) {
                    $("#amsViewTitleRow").after(usagerHtml);
                }
                else {
                    $(".amsRow:last").after(usagerHtml);
                }
            }
        });
    }
}

//按下使用人員名單的新增按鈕方法
function addUsager() {
    var usagerNo = $("#ccEmpList_txt_Value").val();
    var usagerName = $("#ccEmpList_txt_Text").val();

    if (usagerNo != null && usagerNo != "") {
        if ($("#usagerTable td:contains('" + usagerNo + "')").length > 0) {
            alert(validateMsg["hasUsager"]);
            $("#ccEmpList_txt_Value").val("");
            $("#ccEmpList_txt_Text").val("");
            $("#ccEmpList input").focus();
            return;
        }

        appendUsage($("#usagerTable > tbody:last-child"), usagerNo, usagerName);

        $("#ccEmpList_txt_Value").val("");
        $("#ccEmpList_txt_Text").val("");
        $("#ccEmpList input").focus();
    }
}

//附加新增人員至使用人員名單列表
function appendUsage(selectedTable, usagerNo, usagerName) {

    selectedTable.append(getAppendUsageHtml(usagerNo, usagerName));
}

//取得附加新增人員至使用人員名單列表的HTML
function getAppendUsageHtml(usagerNo, usagerName) {
    var usagerHtml = "<tr>";
    if ($("#hfIsReject").val() != "Y") {
        usagerHtml += "<td><a onclick='removeUsager(this);' style='cursor: pointer;'><img src='../../images/eform/trash.gif' style='border-width: 0px;'><span>" + $("#lblDeleteButton").text() + "</span></a></td>";
    }
    else {
        usagerHtml += "<td></td>";
    }
    usagerHtml += "<td>" + usagerNo + "</td>";
    usagerHtml += "<td>" + usagerName + "</td>";
    usagerHtml += "</tr>";

    return usagerHtml;
}

//按下使用人員名單列表的人員刪除按鈕
function removeUsager(target)
{
    if (reloadAms() == false) {
        amsprocess.push({ "Type": "RemoveUsager", "Data": { "Id": $(target).closest("table").attr("id"), "EmpNo": $(target).parent().next().text() } });
        $(target).closest("tr").remove();
    }
}

//按下AMS列的刪除按鈕
function removeAms(target) {
    if (reloadAms() == false) {
        amsprocess.push({ "Type": "RemoveAms", "Data": { "Id": $(target).closest("div").parent().find("div:eq(1)").attr("id") } });
        $(target).closest("div").parent().remove();
    }
}

//按下AMS系統使用人員名單的新增按鈕方法
function addSetupUsager() {
    var amsDeptNo = $("#acDept_txt_Value").val();
    var amsDeptName = $("#acDept_txt_Text").val();
    var amsSystemId = $("#acSysName_txt_Value").val();
    var amsSystemName = $("#acSysName_txt_Text").val();
    var usagerNo = $("#acEmp_txt_Value").val();
    var usagerName = $("#acEmp_txt_Text").val();

    if (reloadAms() == false) {
        amsprocess.push({ "Type": "Add", "Data": { "AmsDeptNo": amsDeptNo, "AmsDeptName": amsDeptName, "AmsSystemId": amsSystemId, "AmsSystemName": amsSystemName, "UsagerNo": usagerNo, "UsagerName": usagerName }});
        appendSetupUsager(amsDeptNo, amsDeptName, amsSystemId, amsSystemName, usagerNo, usagerName);
    }
}

//按下AMS系統使用人員名單的新增按鈕方法
function appendSetupUsager(amsDeptNo, amsDeptName, amsSystemId, amsSystemName, usagerNo, usagerName) {
    if (amsDeptName && amsSystemName) {
        var amsDeptNameId = "amsDept_" + amsDeptNo;
        var usagerTableId = "amsTable_" + amsDeptNo + "_" + amsSystemId;
        var amsNameId = "amsName_" + amsSystemId.split("_")[0];
        var usagerTable = $("#" + usagerTableId);

        if (usagerTable.length == 0) {
            var contentHtml = "";
            if (usagerNo == "") {
                $("#usagerTable tbody tr").each(function () {
                    contentHtml += getAppendUsageHtml($(this).find("td:eq(0)").text(), $(this).find("td:eq(1)").text());
                });
            }
            else {
                contentHtml += getAppendUsageHtml(usagerNo, usagerName);
            }

            var usagerHtml = "<div class='row TBborder amsRow'>";
            usagerHtml += "<div class='col-3 ContentA LineR' id='" + amsDeptNameId + "'> " + amsDeptName + "</div> ";
            usagerHtml += "<div class='col-3 ContentA LineR' id='" + amsNameId + "'>" + amsSystemName + "</div>";
            usagerHtml += "<div class='col-5 ContentA LineR'>\
                            <table id='" + usagerTableId + "' class='table table-bordered'>\
                               <thead class='table-secondary'>\
                                    <tr>\
                                        <th class='tg-0pky'>&nbsp;</th>\
                                        <th class='tg-0pky'>"+ $("#lblEmpNoCol").text() +"</th>\
                                        <th class='tg-0pky'>"+ $("#lblEmpNameCol").text() +"</th>\
                                    </tr>\
                               </thead><tbody>" + contentHtml + "</tbody></table></div>";
            usagerHtml += "<div class='col-1 ContentA'><a onclick='removeAms(this);' style='cursor: pointer;width: 100%; height: fit-content;'><span>" + $("#lblDeleteButton").text() + "</span></a></div>";
            usagerHtml += "</div>";

            if ($(".amsRow:last").length == 0) {
                $("#amsEditRow").after(usagerHtml);
            }
            else {
                $(".amsRow:last").after(usagerHtml);
            }
        }
        else {
            if (usagerNo == "") {
                $("#usagerTable tbody tr").each(function () {
                    if ($("#" + usagerTableId + " td:contains('" + $(this).find("td:eq(0)").text() + "')").length == 0) {
                        appendUsage(usagerTable, $(this).find("td:eq(0)").text(), $(this).find("td:eq(1)").text());
                    }
                });
            }
            else {
                if ($("#" + usagerTableId + " td:contains('" + usagerNo + "')").length == 0) {
                    appendUsage(usagerTable, usagerNo, usagerName);
                }
            }
        }

        $("#acEmp_txt_Value").val("");
        $("#acEmp_txt_Text").val("");
        $("#acEmp input").focus();
    }
}

//切換系統名稱
function changeSystemId(isLoad) {
    var systemId = $("#ddlSystemId").val();

    //系統名稱 - 資訊安全策略
    if (systemId == '007') {
        var isReject = $("#hfIsReject").val();

        $(".not007").hide();

        $(".is007").show();

        $("#ddlApplyType").val("");
        $("#divApplyTypeContent").empty();
        $("#divApplyTypeRemark").empty();

        if (!isLoad) {
            if (isReject == "N") {
                $("#divUsereFormHistory input").val("");
            }
            TOPCO.clearUploadFiles();
            TOPCO.clearCosignUsers();
        }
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

//取得申請類別存值的結構
function getApplyTypeValues(coCode, applyType) {
    TOPCO.showLoading();
    var values;
    $.ajax({
        type: 'Get',
        url: '../../Handlers/eForm029.ashx?method=GetApplyTypeValue&coCode=' + coCode + '&applyType=' + applyType,
        async: false,
        success: function (result) {
            var data = JSON.parse(result);

            if (data.success != true) {
                TOPCO.showLoading(false);
                alert(data.msg);
                return null;
            }
            else {
                TOPCO.showLoading(false);
                values = data;
            }
        },
        error: function (jqXHR, textStatus, errorThrown) {
            TOPCO.showLoading(false);
            alert(queryFormError);
        }
    });

    return values;
}

//取得主表的SetupUsageUsersDetail的欄位資料
function getSetupUsageUsersDetail() {
    var tid = $("#hfDataTid").val();
    if (tid != "" && tid != undefined) {
        var pid = $("#hfDataPid").val();
        param = "&pid=" + pid + "&tid=" + tid;
    }
    var values;
    $.ajax({
        type: 'Get',
        url: '../../Handlers/eForm029.ashx?method=GetSetupUsageUsersDetailData' + param ,
        async: false,
        success: function (result) {
            var data = JSON.parse(result);

            if (data.success != true) {
                TOPCO.showLoading(false);
                alert(data.msg);
                return null;
            }
            else {
                TOPCO.showLoading(false);
                values = data.SetupUsageUsersDetail;
            }
        },
        error: function (jqXHR, textStatus, errorThrown) {
            TOPCO.showLoading(false);
            alert(queryFormError);
        }
    });

    return values;
}

//設定使用期限欄位的結束日期
function setExpDate(addMonth) {
    var now = new Date($("#cpExpStartDate").val());
    var ds = new Date(now.setMonth(now.getMonth() + addMonth));

    var formattedDate = formatInputDate(ds);

    $("#cpExpEndDate").val(formattedDate);
}

//載入資訊安全策略的暫存或簽核內容
function loadApplyTypeContent(tempData) {
    TOPCO.showLoading();
    var param = "";
    var did = $("#hfTempDataDid").val();
    var tid = $("#hfDataTid").val();

    if (did != "" && did != undefined) {
        param = "&did=" + did;
    }
    else if (tid != "" && tid != undefined) {
        var pid = $("#hfDataPid").val();
        param = "&pid=" + pid + "&tid=" + tid;
    }

    $.ajax({
        type: 'Get',
        url: '../../Handlers/eForm029.ashx?method=LoadApplyTypeContent' + param,
        async: false,
        success: function (result) {
            var data = JSON.parse(result);
            if (data.success != true) {
                TOPCO.showLoading(false);
                alert(data.msg);
                return;
            }
            else {
                setApplyTypeColumns(data);

                TOPCO.showLoading(false);
            }
        },
        error: function (jqXHR, textStatus, errorThrown) {
            TOPCO.showLoading(false);
            alert(queryFormError);
        }
    });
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
                setApplyTypeColumns(data);

                TOPCO.showLoading(false);
            }
        },
        error: function (jqXHR, textStatus, errorThrown) {
            TOPCO.showLoading(false);
            alert(queryFormError);
        }
    });
}

//初始化資訊安全策略切換申請類別相關設定
function setApplyTypeColumns(data) {
    $("#divApplyTypeContent").html(data.content.replaceAll("\\\\", "\\"));
    $("#divApplyTypeRemark").html(data.remark.replaceAll("\n", "<BR />"));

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
}

//依據公司別切換顯示的欄位
function showCoCodeColumns() {
    if (YZSoft.LoginUser.CoCode.indexOf("T") == 0) {
        $("#defaultInstalSoftWare").hide();
        $("#coCodeTInstalSoftWare").show();
    }
    else {
        $("#defaultInstalSoftWare").show();
        $("#coCodeTInstalSoftWare").hide();
    }

    if ($("#usagerTable tbody tr").length == 0) {
        appendUsage($("#usagerTable > tbody:last-child"), YZSoft.LoginUser.Account, YZSoft.LoginUser.DisplayName);
    }
}

//顯示使用期限欄位
function showExpDateRow() {
    var systemId = $("#ddlSystemId").val();
    var showExpDateType = $("#ddlSystemId").find("option:selected").attr("showexpdatetype");
    var showExpDateTitleText = $("#ddlSystemId").find("option:selected").attr("expdatetitletext");
    var defaultmonth = parseInt($("#ddlSystemId").find("option:selected").attr("defaultexpmonths"), 10);
    var maxExpmonths = parseInt($("#ddlSystemId").find("option:selected").attr("maxExpmonths"), 10);

    if (systemId == "" || showExpDateType == "0" || showExpDateType == undefined) {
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

        if (showExpDateTitleText == "") {
            $("#pExpDataTip").hide();
        }
        else {
            $("#pExpDataTip").show();
            $("#pExpDataTip").html(showExpDateTitleText);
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

//儲存發起表單欄位值
function setValue() {
    
    var systemId = $("#ddlSystemId").val();
    var showExpDateType = $("#ddlSystemId option:selected").attr("showexpdatetype");

    TOPCO.setFormValue(formId, "SystemId", systemId);
    TOPCO.setFormValue(formId, "SystemName", $("#ddlSystemId option:selected").text());
    TOPCO.setFormValue(formId, 'UseYN', $("[name = 'rblUseYN']:checked").val());

    if (systemId == "007") {
        var applyType = $("#ddlApplyType").val();
        TOPCO.setFormValue(formId, "ApplyType", applyType);
        TOPCO.setFormValue(formId, "ApplyTypeName", $("#ddlApplyType option:selected").text());

        if (applyType != "-1" && applyType != "") {
            var result = getApplyTypeValues(YZSoft.LoginUser.CoCode, applyType);
            var contentValue = getContentValue("Apply", result.applytypevalues);

            TOPCO.setFormValue(formId, "Content", result.content);
            TOPCO.setFormValue(formId, "ContentValue", JSON.stringify(contentValue));
            TOPCO.setFormValue(formId, "AttackListVisible", result.attacklistvisible);
            TOPCO.setFormValue(formId, "CoSignUserVisible", result.coSignuservisible);
            TOPCO.setFormValue(formId, "FileUploadVisible", result.fileuploadvisible);
            TOPCO.setFormValue(formId, "Note", result.note);
            TOPCO.setFormValue(formId, "NoteTitleKey", result.notetitlekey);
            TOPCO.setFormValue(formId, "ApproveNote", result.approvenote);
            TOPCO.setFormValue(formId, "ApproveNoteTitleKey", result.approvenotetitlekey);
        }
    }
    else {
        TOPCO.setFormValue(formId, 'UserNo', $('#txtUserNo').val());

        if (YZSoft.LoginUser.CoCode.indexOf("T") == 0) {
            TOPCO.setFormValue(formId, 'InstalSoftWare', $("[name = 'coCodeTInstalSoftWare']:checked").val());
        }
        else {
            TOPCO.setFormValue(formId, 'InstalSoftWare', $("[name = 'instalSoftWareOptions']:checked").val());
        }

        var moreAccountsValue = $("[name = 'moreAccounts']:checked").val();
        moreAccountsValue = moreAccountsValue ?? "";
        TOPCO.setFormValue(formId, 'MoreAccounts', moreAccountsValue);

        TOPCO.setFormValue(formId, 'Reason', $('#txtReason').val());

        var usagers = [];
        var usagersDetail = [];
        $("#usagerTable tbody tr").each(function () {
            var empNo = $(this).find("td:nth-child(2)").text();
            var empName = $(this).find("td:nth-child(3)").text();
            usagers.push(empNo);
            usagersDetail.push(empNo + "_" + empName);
        });

        TOPCO.setFormValue(formId, 'UsageUsers', usagers.join(";"));
        TOPCO.setFormValue(formId, 'UsageUsersDetail', usagersDetail.join(";"));

        if (showExpDateType != "0") {
            TOPCO.setFormValue(formId, 'ExpStartDate', $('#cpExpStartDate').val().replaceAll("-", "/"));
            TOPCO.setFormValue(formId, 'ExpEndDate', $('#cpExpEndDate').val().replaceAll("-", "/"));
        }

        if ($("#hfIsAccounttingDept").val() == "N") {
            var isErpSystem = false;
            if (systemId == "700") {
                isErpSystem = true;
                var accountAdmin = TOPCO.getBPRoleUser("Account_Admin", YZSoft.LoginUser.CoCode);
                if (accountAdmin.length != 0) {
                    var hasAccountAdmin = false;
                    $(TOPCO.tempData.FormData.APP_EFORM_COSIGN).each(function () {
                        if (this.CosignUser == accountAdmin[0].userId) {
                            hasAccountAdmin = true;
                            return false;
                        }
                    });

                    if (!hasAccountAdmin) {
                        TOPCO.tempData.FormData.APP_EFORM_COSIGN.splice(0, 0, {
                            CosignUser: accountAdmin[0].userId,
                            CosignUserName: accountAdmin[0].userName
                        });
                    }
                }
            }
            else if (systemId == "701") {
                isErpSystem = true;
                var financialAdmin = TOPCO.getBPRoleUser("Financial_admin", YZSoft.LoginUser.CoCode);
                if (financialAdmin.length != 0) {
                    var hasFinancialAdmin = false;
                    $(TOPCO.tempData.FormData.APP_EFORM_COSIGN).each(function () {
                        if (this.CosignUser == financialAdmin[0].userId) {
                            hasFinancialAdmin = true;
                            return false;
                        }
                    });

                    if (!hasFinancialAdmin) {
                        TOPCO.tempData.FormData.APP_EFORM_COSIGN.splice(0, 0, {
                            CosignUser: financialAdmin[0].userId,
                            CosignUserName: financialAdmin[0].userName
                        });
                    }
                }
            }

            if (isErpSystem) {
                var erpMis = TOPCO.getBPRoleUser("ERP_MIS", YZSoft.LoginUser.CoCode);
                if (erpMis.length != 0) {
                    var hasErpMis = false;
                    $(TOPCO.tempData.FormData.APP_EFORM_COSIGN).each(function () {
                        if (this.CosignUser == erpMis[0].userId) {
                            hasErpMis = true;
                            return false;
                        }
                    });

                    if (!hasErpMis) {
                        TOPCO.tempData.FormData.APP_EFORM_COSIGN.splice(0, 0, {
                            CosignUser: erpMis[0].userId,
                            CosignUserName: erpMis[0].userName
                        });
                    }
                }
            }
        }
    }
}

//取得資訊安全策略的ContentValue欄位值
function getContentValue(bpStation, applyTypeValues) {

    var contentValue = [];
    $(applyTypeValues).each(function () {
        var value = this["Value"];
        var editStations = this.EditStation.split(",");
        var invisibleStation = this.InvisibleStation.split(",");

        if (invisibleStation.indexOf(bpStation) < 0) {
            if (editStations.indexOf(bpStation) >= 0) {
                value = "";
                if (this["TagName"] == "CalendarPicker") {
                    value = $("[name = " + this.KeyName + "]").val().replaceAll("-", "/");
                }
                else if (this["TagName"] == "RadioButton" || this["TagName"] == "CheckBox") {
                    value = $("[name = " + this.KeyName + "]:checked").val() ?? "";
                }
                else {
                    value = $("[name = " + this.KeyName + "]").val();
                }
            }
        }

        contentValue.push({
            Row_Idx: this["Row_Idx"], Cell_Idx: this["Cell_Idx"], Idx: this["Idx"], EditStation: this["EditStation"],
            InvisibleStation: this["InvisibleStation"], TagName: this["TagName"], KeyName: this["KeyName"], Value: value
        });
    });

    return contentValue;
}

//傳送接案人通知郵件
function sendReceiverReminder() {
    var tid = $("#hfDataTid").val();

    if (tid != "" && tid != undefined) {
        var pid = $("#hfDataPid").val();
        param = "&pid=" + pid + "&tid=" + tid;

        $.ajax({
            type: 'Get',
            url: '../../Handlers/eForm029.ashx?method=SendReceiverReminderMail' + param,
            async: false,
            success: function (result) {
                var data = JSON.parse(result);

                return data.success;
            },
            error: function (jqXHR, textStatus, errorThrown) {
            }
        });
    }
}

//新增接案人
function addReceiver() {
    var receiver = $("#ccReceiver_txt_Value").val();
    var receiverName = $("#ccReceiver_txt_Text").val();

    if (receiver != null && receiver != "") {
        if ($("#receiverTable td:contains('" + receiverName + "')").length > 0) {
            alert(validateMsg["hasReceiver"]);
            $("#ccReceiver_txt_Text").val("");
            setTimeout(function () { $("#ccReceiver input").focus(); }, 3000);
            return;
        }

        appendUsage($("#receiverTable > tbody:last-child"), receiver, receiverName);

        $("#ccReceiver_txt_Value").val("");
        $("#ccReceiver_txt_Text").val("");
        $("#ccReceiver input").focus();

        return;
    }
}




