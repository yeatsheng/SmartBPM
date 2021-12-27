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
            <uc3:ucSelectEmp runat="server" ID="ucSelectEmp" />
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
        <td bgcolor="#FFFFFF" width="35%" style="border-spacing:0px;">
            <aspxform:XDateTimePicker ID="dtpQuitLeaveDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XDateTimePicker>
        </td>
    </tr>
    <tr>
        <td bgcolor="#f1f1f1" width="15%">
            <%= PageLangs.Get("QuitType", "種類") %>
        </td>
        <td bgcolor="#ffffff" width="35%">
            <aspxform:XRadioButtonList ID="rblQuitType" runat="server"></aspxform:XRadioButtonList>
        </td>
        <td id="tdSkipLeaver_Title" runat="server" bgcolor="#f1f1f1" width="15%">
            <%= PageLangs.Get("IsPassedToLEAVER", "跳過離職人") %>
        </td>
        <td id="tdSkipLeaver" runat="server" bgcolor="#FFFFFF" width="35%">
            <aspxform:XCheckBox ID="chkIsPassedToLEAVER" runat="server" Checked="true"></aspxform:XCheckBox>
            <span id="spanUnpaidleave" runat="server" bgcolor="#FFFFFF" width="35%">
                <aspxform:XLabel runat="server" ID="lblSstopDate"></aspxform:XLabel>
                ~
            <aspxform:XLabel runat="server" ID="lblEstopDate"></aspxform:XLabel>
            </span>
        </td>
    </tr>
    <tr id="stopBlock" runat="server" style="display: none;">
        <td bgcolor="#f1f1f1" width="15%">
            <% PageLangs.Get("StopDate", "停職期間"); %>
        </td>
        <td colspan="3" style="background-color: #ffffff;" align="left">
            <aspxform:XDateTimePicker ID="dtpSstopDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XDateTimePicker>
            &nbsp;～
            <aspxform:XDateTimePicker ID="dtpEstopDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XDateTimePicker>
            &nbsp;<span style="color: #920000;"><% PageLangs.Get("StopDateLimit", "(一年為限)"); %></span>
        </td>
    </tr>
    <tr id="trSM" runat="server">
        <td bgcolor="#f1f1f1" width="15%">
            <%= PageLangs.Get("SiteDirector", "工地主任") %>
        </td>
        <td bgcolor="#FFFFFF" width="35%" colspan="3">
            <aspxform:XDropDownList ID="ddlSiteDirectorEmpo" runat="server"></aspxform:XDropDownList>
        </td>
    </tr>
    <tr id="trAreaManager" runat="server">
        <td bgcolor="#f1f1f1" width="15%">
            <%= PageLangs.Get("RegionManagerEmpno", "區經理") %>
        </td>
        <td bgcolor="#FFFFFF" width="35%" colspan="3">
            <aspxform:XDropDownList ID="ddlRegionManagerEmpno" runat="server"></aspxform:XDropDownList>
        </td>
    </tr>
</table>
