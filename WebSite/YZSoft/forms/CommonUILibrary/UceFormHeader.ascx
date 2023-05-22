<%@ Control Language="C#" AutoEventWireup="true" CodeFile="UceFormHeader.ascx.cs" Inherits="YZSoft_forms_CommonUILibrary_UceFormHeader" %>
<%@ Register TagPrefix="aspxform" Namespace="XFormDesigner.Framework.Web.UI" Assembly="XFormDesigner.Framework" %>

<hgroup>
    <h1 class="MainTitle font-light-blue">
        <asp:Label ID="lblFolio" runat="server"></asp:Label></h1>
</hgroup>
<div class="logo-box">
    <img id="imgLogo" src="~/YZSoft/forms/images/eForm/form_logo_a.GIF" runat="server" />
</div>
<aspxform:XTextBox ID="hidFolio" runat="server" HiddenInput="true"></aspxform:XTextBox>
<aspxform:XTextBox ID="hidCoCode" runat="server" HiddenInput="true"></aspxform:XTextBox>

<script>
    TOPCO.FnsReady.push(function () {
        var $hidCoCode = $('#<%= hidCoCode.ClientID %> input');
        var cocode = $hidCoCode.val();
        var pureFormName = '<%= FormName %>';

        if (cocode == '') {
            cocode = '<%= LoginUser.CoCode %>';
            $hidCoCode.val(cocode);
        }

        var $imgLogo = $('#<%= imgLogo.ClientID %>');
        $imgLogo.attr('src', '../../images/eform/form_logo_' + cocode + '.gif');

        YZSoft.LoginUser.DeptNo = '<%= LoginUser.UserDeptNo %>';
        YZSoft.LoginUser.Lang = '<%= LoginUser.Language %>';
        TOPCO.API_URL = '<%= CommonAPIURL %>';		
		YZSoft.LoginUser.CoCode = cocode;

        YZSoft.LoginUser.UserName = '<%= LoginUser.UserName %>';        
        YZSoft.LoginUser.UserEName = '<%= LoginUser.UserEName %>';        
        YZSoft.LoginUser.UserDeptNameE = '<%= LoginUser.UserDeptNameE %>';        
        YZSoft.LoginUser.UserDeptFullName = '<%= LoginUser.UserDeptFullName %>';
        YZSoft.LoginUser.UserDutyScript = '<%= LoginUser.UserDutyScript %>';
        YZSoft.LoginUser.UserDutyScriptE = '<%= LoginUser.UserDutyScriptE %>';
        YZSoft.LoginUser.Mail = '<%= LoginUser.Mail %>';

        YZSoft.LoginUser.Practice_Cocode = '<%= LoginUser.Practice_Cocode %>';
        YZSoft.LoginUser.Practice_Coabbv = '<%= LoginUser.Practice_Coabbv %>';
        YZSoft.LoginUser.Practice_Deptno = '<%= LoginUser.Practice_Deptno %>';
        YZSoft.LoginUser.Practice_Deptabbv = '<%= LoginUser.Practice_Deptabbv %>';

        if (TOPCO.getUrlParams().tid != undefined
            && location.href.indexOf('/apply.aspx') >= 0
            && agent.FormTablesByName.APP_EFORM_COMMON.Rows[0].Folio != pureFormName) {
            $('#<%= hidFolio.ClientID %> input').val(pureFormName);
        }

        this.parent.document.title = $('#<%= lblFolio.ClientID %>').html();
        if (agent.FormTablesByName.APP_EFORM_COMMON !== undefined && agent.FormTablesByName.APP_EFORM_COMMON.Rows[0].FormInstID !== undefined) {
            this.parent.document.title += '(' + agent.FormTablesByName.APP_EFORM_COMMON.Rows[0].FormInstID + ')';
        }
    });
</script>
