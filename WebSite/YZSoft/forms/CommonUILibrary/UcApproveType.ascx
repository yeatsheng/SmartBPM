<%@ Control Language="C#" AutoEventWireup="true" CodeFile="UcApproveType.ascx.cs" Inherits="YZSoft_forms_CommonUILibrary_UcApproveType" %>
<%@ Register TagPrefix="aspxform" Namespace="XFormDesigner.Framework.Web.UI" Assembly="XFormDesigner.Framework" %>

<div class="row align-items-center" id="divApproveType" runat="server">
    <div class="col-auto">
        <aspxform:XRadioButtonList ID="rblApproveType" runat="server" RepeatDirection="Horizontal">
        </aspxform:XRadioButtonList>
    </div>
    <div class="col-auto">
        <aspxform:XDropDownList ID="ddlProjNo" DataValueField="Value" DataTextField="Text" runat="server" CssClass="d-none"></aspxform:XDropDownList>
        <aspxform:XLabel ID="lblProjName" runat="server" CssClass="d-none"></aspxform:XLabel>
        <aspxform:XTextBox ID="hidProjName" runat="server" HiddenInput="true"></aspxform:XTextBox>
        <aspxform:XTextBox ID="hidDestinationUserP" runat="server" HiddenInput="true"></aspxform:XTextBox>
    </div>
    <div class="col-12 TableText font-red">
        <aspxform:XLabel ID="lblExp" runat="server" CssClass="d-none"></aspxform:XLabel>
    </div>
</div>
<script>
    function Resetddl() {
        return '';
    }
    function Disableddl(val) {
        if (val != 'PRJ') {
            return true;
        }
    }
    function ProjNoChange(val, e, target) {

        var projName = '';
        var signUsersInP = '';

        if (val != '') {
            var $option = $(target).parent().find('select option:selected');
            if ($option.val() == $option.text()) {
                $option.remove();
                ddlProjNoInit();
                $(target).parent().find('select').val(val);
            }

            projName = $(target).parent().find('select option:selected').text();

            var projSignUserInfo = TOPCO.ajax('../../Handlers/Shared.ashx?method=GetSignUsers', { CoCode: '<%= CoCode %>', ProjId: val });
            if (typeof (projSignUserInfo) == 'object' && projSignUserInfo['success'] === true) signUsersInP = projSignUserInfo['msg'];
        }

        $(target).find('input').val(projName);
        $('#<%= hidDestinationUserP.ClientID %> input').val(signUsersInP);

        return true;
    }
    function ddlProjNoInit(val) {
        var postData = { CoCode: "<%= CoCode %>", EmpNo: "<%= EmpNo %>", QueryDate: "<%= DateTime.Now.ToString("yyyyMMdd") %>" };
        var apiName = postData.CoCode == 'Z' ? 'GetZProjects' : 'GetProjects';
        var postUrl = location.origin + '/CommonApi/EIP/' + apiName;

        if($('#<%= this.ddlProjNo.ClientID%> select option').length > 1) return;

        $.ajax({
            type: 'Post',
            url: postUrl,
            async: false,
            data: postData,
            success: function (result) {
                try {
                    var $select = $('#<%= this.ddlProjNo.ClientID%> select');
                    for (let index = 0; index < result.ResponseData.length; index++) {
                        var row = result.ResponseData[index];
                        $select.append($('<option>', {
                            value: row.PROJNO,
                            text: row.PROJNO + ' ' + row.DSC
                        }));
                    }

                } catch (e) {
                    return false;
                }
            },
            error: function (jqXHR, textStatus, errorThrown) {

            }
        });
    }
    TOPCO.FnsReady.push(function () {
        var isReadOnly = '<%= ReadOnly %>'.toLocaleLowerCase() == 'true'

        if (isReadOnly === true) return;     

        ddlProjNoInit();
    });
</script>
