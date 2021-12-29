<%@ Control Language="C#" AutoEventWireup="true" CodeFile="UceFormQuitEmpInfo.ascx.cs" Inherits="YZSoft_forms_CommonUILibrary_eform141_UceFormQuitEmpInfo" %>
<%@ Register Assembly="XFormDesigner.Framework" Namespace="XFormDesigner.Framework.Web.UI" TagPrefix="aspxform" %>
<%@ Register Src="../UcSelectEmp.ascx" TagName="ucSelectEmp" TagPrefix="uc3" %>

<table border="0" cellspacing="1" cellpadding="2" width="95%" class="s9lh14ls1" bgcolor="#CCCCCC">
    <tr id="trSrcFormInstID" runat="server">
        <td bgcolor="#f1f1f1" width="15%">
            <%= PageLangs.Get("SrcFormInstID", "離職申請單號") %>
        </td>
        <td bgcolor="#FFFFFF" colspan="3" style="text-align: left; padding-left: 99px">
            <aspxform:XLabel runat="server" ID="lblSrcFormInstID"></aspxform:XLabel>
        </td>
    </tr>
    <tr>
        <td bgcolor="#f1f1f1" width="15%" style="height: 23px">
            <%= PageLangs.Get("QuitEmpName", "離職人") %>
        </td>
        <td bgcolor="#FFFFFF" width="35%" style="height: 23px">
            <uc3:ucSelectEmp runat="server" ID="ucSelectEmp" OnClientSelectedValueChanged="quitEmpChange" />
        </td>
        <td bgcolor="#F1F1F1" width="15%" style="height: 23px">
            <%= PageLangs.Get("QuitDept", "部門") %>
        </td>
        <td bgcolor="#FFFFFF" width="35%" style="height: 23px">
            <aspxform:XLabel runat="server" ID="lblQuitDeptName"></aspxform:XLabel>
            <aspxform:XTextBox runat="server" ID="hidQuitDeptNo" HiddenInput="true"></aspxform:XTextBox>
        </td>
    </tr>
    <tr>
        <td bgcolor="#f1f1f1" width="15%">
            <%= PageLangs.Get("QuitTitle", "職稱") %>
        </td>
        <td bgcolor="#FFFFFF" width="35%">
            <aspxform:XLabel runat="server" ID="lblQuitTitle"></aspxform:XLabel>
        </td>
        <td bgcolor="#F1F1F1" width="15%">
            <%= PageLangs.Get("QuitDClass", "職等") %>
        </td>
        <td bgcolor="#FFFFFF" width="35%">
            <aspxform:XLabel runat="server" ID="lblQuitDClass"></aspxform:XLabel>
        </td>
    </tr>
    <tr>
        <td bgcolor="#f1f1f1" width="15%">
            <%= PageLangs.Get("QuitHireDate", "到職日") %>
        </td>
        <td bgcolor="#FFFFFF" width="35%">
            <div style="height: 28px;">
                <aspxform:XLabel runat="server" ID="lblQuitHireDate"></aspxform:XLabel>
            </div>
        </td>
        <td bgcolor="#F1F1F1" width="15%">
            <%= PageLangs.Get("QuitLeaveDate", "離職日") %>
        </td>
        <td bgcolor="#FFFFFF" width="35%" style="border-spacing: 0px;">
            <aspxform:XDateTimePicker ID="dtpQuitLeaveDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XDateTimePicker>
        </td>
    </tr>
    <tr>
        <td bgcolor="#f1f1f1" width="15%">
            <%= PageLangs.Get("QuitType", "種類") %>
        </td>
        <td bgcolor="#ffffff" width="35%">
            <aspxform:XRadioButtonList ID="rblQuitType" runat="server" CssClass="s9lh14ls1" RepeatDirection="Horizontal"></aspxform:XRadioButtonList>
        </td>
        <td id="tdSkipLeaver_Title" runat="server" bgcolor="#f1f1f1" width="15%">
            <label runat="server" id="lblHasPassLeaver"><%= PageLangs.Get("HasPassLeaver", "跳過離職人") %></label>
        </td>
        <td id="tdSkipLeaver" runat="server" bgcolor="#FFFFFF" width="35%">
            <aspxform:XCheckBox ID="chkHasPassLeaver" runat="server"></aspxform:XCheckBox>
        </td>
    </tr>
    <tr id="stopBlock" runat="server" style="display: none;">
        <td bgcolor="#f1f1f1" width="15%">
            <%= PageLangs.Get("StopDate", "停職期間") %>
        </td>
        <td colspan="3" style="background-color: #ffffff; border-spacing: 0px;" align="left">
            <aspxform:XDateTimePicker ID="dtpSstopDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XDateTimePicker>
            &nbsp;～
            <aspxform:XDateTimePicker ID="dtpEstopDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XDateTimePicker>
            &nbsp;<span style="color: #920000;"><%= PageLangs.Get("StopDateLimit", "(一年為限)") %></span>
        </td>
    </tr>
    <tr id="trSM" style="display: none;">
        <td bgcolor="#f1f1f1" width="15%">
            <%= PageLangs.Get("SiteDirector", "工地主任") %>
        </td>
        <td bgcolor="#FFFFFF" width="35%" colspan="3">
            <aspxform:XDropDownList ID="ddlSiteDirectorEmpo" runat="server" Width="120px"></aspxform:XDropDownList>
        </td>
    </tr>
    <tr id="trAreaManager" style="display: none;">
        <td bgcolor="#f1f1f1" width="15%">
            <%= PageLangs.Get("RegionManagerEmpno", "區經理") %>
        </td>
        <td bgcolor="#FFFFFF" width="35%" colspan="3">
            <aspxform:XDropDownList ID="ddlRegionManagerEmpno" runat="server"></aspxform:XDropDownList>
        </td>
    </tr>
</table>
<script type="text/javascript">
    function quitEmpChange(event, row, selectedText) {
        agent.setEleValue('<%= lblQuitDeptName.ClientID %>', row['DEPTABBV']);
        agent.setEleValue('<%= hidQuitDeptNo.ClientID %>', row['DEPTNO']);
        agent.setEleValue('<%= lblQuitTitle.ClientID %>', row['DUTYSCRIPT']);
        agent.setEleValue('<%= lblQuitDClass.ClientID %>', row['DCLASS']);
        agent.setEleValue('<%= lblQuitHireDate.ClientID %>', row['HIREDATE']);

        var data = {};
        data.cocode = row['COCODE'];
        data.empno = row['EMPNO'];
        data.method = "GetQuitData";

        $.ajax({
            url: '../Handlers/eForm141.ashx',
            data: data,
            type: 'GET',
            contentType: 'application/json; charset=utf-8',
            dataType: 'json',
            success: function (result) {
                result = JSON.parse(result);
                var $sdOptions = $('#uceFormQuitEmpInfo_ddlSiteDirectorEmpo select');
                var $trSM = $('#trSM');

                $sdOptions.find('option').remove();
                $trSM.hide();

                if (result["SD"] !== undefined && result["SD"].length > 0) {
                    result["SD"].forEach(function (x) {
                        $sdOptions.append("<option value='" + x['empno'] + "'>" + x['empnamec'] + "</option>");
                    });
                    $trSM.show();
                }
            },
            error: function () {
                alert('error');
            }
        });
    }

    function quitTypeChange(value) {
        var $stopBlock = $('#<%= stopBlock.ClientID %>');
        var $dtpSstopDate = $('#<%= dtpSstopDate.ClientID %> input');
        var $dtpEstopDate = $('#<%= dtpEstopDate.ClientID %> input');

        if (value === 3) {
            $stopBlock.show();
            return;
        }

        $dtpSstopDate.val('');
        $dtpEstopDate.val('');
        $stopBlock.hide();
    }
</script>
