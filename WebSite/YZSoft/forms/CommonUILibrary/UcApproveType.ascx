<%@ Control Language="C#" AutoEventWireup="true" CodeFile="UcApproveType.ascx.cs" Inherits="YZSoft_forms_CommonUILibrary_UcApproveType" %>
<%@ Register TagPrefix="aspxform" Namespace="XFormDesigner.Framework.Web.UI" Assembly="XFormDesigner.Framework" %>

<div class="row align-items-center" id="divApproveType" runat="server">
    <div class="col-auto">
        <aspxform:XRadioButtonList ID="rblApproveType" runat="server" RepeatDirection="Horizontal">
        </aspxform:XRadioButtonList>
    </div>
    <div class="col-auto">
        <select id="ddlProjNo" class="d-none form-select" onchange="ddlProjNoChage(this);">
            <option value=""><%= PageLangs.Get("EForm_PleaseSelectProjects", "請選擇專案案號…") %></option>
        </select>
        <aspxform:XLabel ID="lblProjName" runat="server" CssClass="d-none"></aspxform:XLabel>
        <aspxform:XTextBox ID="hidProjName" runat="server" HiddenInput="true"></aspxform:XTextBox>
        <aspxform:XTextBox ID="hidProjNo" runat="server" HiddenInput="true"></aspxform:XTextBox>
    </div>
    <div class="col-12 TableText font-red">
        <aspxform:XLabel ID="lblExp" runat="server" CssClass="d-none"></aspxform:XLabel>
    </div>
</div>
<script>
    function Disableddl(val) {
        debugger;
        var disabled = false;
        var $ddlProjNo = $('#ddlProjNo');

        if (val != 'PRJ') {
            disabled = true;
            $ddlProjNo.val('');
            $('#<%= hidProjName.ClientID %> input').val('');
            $('#<%= hidProjNo.ClientID %> input').val('');
        }

        $ddlProjNo.prop('disabled', disabled);
    }
    function ddlProjNoChage(obj) {
        var val = $(obj).val();
        $('#<%= hidProjNo.ClientID %> input').val(val);
        ProjNoChange(val);
    }
    function ProjNoChange(val) {
        var projName = '';
        if (val != '') projName = $('#ddlProjNo option:selected').text();
        $('#<%= hidProjName.ClientID %> input').val(projName);
    }

    function ddlProjNoInit(val) {
        var postData = { CoCode: "<%= CoCode %>", EmpNo: "<%= EmpNo %>", QueryDate: "<%= DateTime.Now.ToString("yyyyMMdd") %>" };
        var apiName = postData.CoCode == 'Z' ? 'GetZProjects' : 'GetProjects';
        var postUrl = location.origin + '/CommonApi/EIP/' + apiName;

        if ($('#ddlProjNo option').length > 1) return;

        $.ajax({
            type: 'Post',
            url: postUrl,
            async: false,
            data: postData,
            success: function (result) {
                try {
                    var $select = $('#ddlProjNo');
                    for (let index = 0; index < result.ResponseData.length; index++) {
                        var row = result.ResponseData[index];
                        $select.append($('<option>', {
                            value: row.PROJNO,
                            text: row.PROJNO + ' ' + row.DSC
                        }));
                    }
                    $select.val(agent.FormTablesByName['<%= BindTable %>'].Rows[0]['ProjNo']);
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

        $('#ddlProjNo').removeClass("d-none");
        ddlProjNoInit();
    });
</script>
