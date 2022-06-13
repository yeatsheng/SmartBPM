//切換系統名稱
function changeSystemId() {
    var systemId = $("#ddlSystemId select").val();
    
    if (systemId == '007') {

        $(".not007").hide();

        $(".is007").show();
    }
    else {
        $("#divApplyTypeContent").html();

        $(".not007").show();

        $(".is007").hide();
    }

    $("#ddlApplyType select").val(-1);
    $("#divApplyTypeContent").empty();
}

//切換申請類別
function showApplyTypeContent() {
    var coCode = YZSoft.LoginUser.CoCode;
    var applyType = $("#ddlApplyType select").val();

    showLoading();
    $.ajax({
        type: 'Get',
        url: '../../Handlers/eForm029.ashx?method=GetApplyTypeContent&coCode=' + coCode + '&applyType=' + applyType,
        success: function (result) {
            var data = JSON.parse(result);
            if (data.success != true) {
                showLoading(false);
                alert(data.msg);
                return;
            }
            else {
                $("#divApplyTypeContent").html(data.content);
                if (data.coSignuservisible == "Y") {
                    $("#divCoSign").parent().parent().show();
                }
                else {
                    $("#divCoSign").parent().parent().hide();
                }

                if (data.attacklistvisible == "Y") {
                    $("#ucUsereFormHistory_atcAttachForm").parent().parent().show();
                }
                else {
                    $("#ucUsereFormHistory_atcAttachForm").parent().parent().hide();
                }

                if (data.fileuploadvisible == "Y") {
                    $("#uceFormFileUpload_attAttachFiles").parent().parent().show();
                }
                else {
                    $("#uceFormFileUpload_attAttachFiles").parent().parent().hide();
                }
                showLoading(false);
            }
        },
        error: function (jqXHR, textStatus, errorThrown) {
            showLoading(false);
            alert(queryFormError);
        }
    });
}