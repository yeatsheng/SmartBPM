<%@ Control Language="C#" AutoEventWireup="true" CodeFile="UceFormApplyInfoHR.ascx.cs" Inherits="YZSoft_forms_CommonUILibrary_UceFormApplyInfoHR" %>
<%@ Register TagPrefix="aspxform" Namespace="XFormDesigner.Framework.Web.UI" Assembly="XFormDesigner.Framework" %>

<div class="row TBborder">
    <div class="col-2 Title bg-gray">
        <%=PageLangs.Get("EForm_ApplyInfo_Employee", "申請人員")%>
    </div>
    <div class="col-4 ContentA AlignC">
        <aspxform:XLabel ID="lblApplyEmpName" runat="server"></aspxform:XLabel>
        <aspxform:XLabel ID="lblApplyEmpNo_Left" runat="server" Text="("></aspxform:XLabel>
        <aspxform:XLabel ID="lblApplyEmpNo" runat="server"></aspxform:XLabel>
        <aspxform:XLabel ID="lblApplyEmpNo_Right" runat="server" Text=")"></aspxform:XLabel>
        <aspxform:XTextBox ID="hidApplyEmpNo" runat="server" HiddenInput="true" Visible="false"></aspxform:XTextBox>
    </div>
    <div class="col-2 Title bg-gray">
        <%=PageLangs.Get("EForm_ApplyInfo_EFormSN", "申請單號")%>
    </div>
    <div class="col-4 ContentA AlignC">
        <aspxform:XLabel ID="lblFormInstID" runat="server"></aspxform:XLabel>
    </div>
</div>
<div class="row TBborder" id="trEmpInfo3" runat="server">
    <div class="col-2 Title bg-gray">
        <%=PageLangs.Get("EForm_ApplyInfo_Dept", "申請部門")%>
    </div>
    <div class="col-4 ContentA AlignC" id="divSignleDept" runat="server">
        <aspxform:XLabel ID="lblApplyDeptName" runat="server"></aspxform:XLabel>
        <aspxform:XTextBox ID="hidApplyDeptNO" runat="server" HiddenInput="true"></aspxform:XTextBox>
    </div>
    <div class="col-4 ContentA AlignC" id="divMutipleDept" runat="server" visible="false">
        <aspxform:XDropDownList ID="ddlApplyDeptNO" runat="server" Width="100px"></aspxform:XDropDownList>
        <aspxform:XTextBox ID="hidApplyDeptName" runat="server"></aspxform:XTextBox>
    </div>
    <div class="col-2 Title bg-gray">
        <%=PageLangs.Get("EForm_ApplyInfo_ApplyDate", "申請日期")%>
    </div>
    <div class="col-4 ContentA AlignC">
        <aspxform:XLabel ID="lblApplyDate" runat="server"></aspxform:XLabel>
        <aspxform:XTextBox ID="hidApplyDate" runat="server" HiddenInput="true"></aspxform:XTextBox>
    </div>
</div>
<div class="row TBborder" id="trEmpInfo1" runat="server">
    <div class="col-2 Title bg-gray">
        <%=PageLangs.Get("EForm_ApplyInfo_HireDate", "到職日期")%>
    </div>
    <div class="col-4 ContentA AlignC">
        <aspxform:XLabel ID="lblHireDate" runat="server"></aspxform:XLabel>
        <aspxform:XTextBox ID="hidHireDate" runat="server" HiddenInput="true"></aspxform:XTextBox>
    </div>
    <div class="col-2 Title bg-gray">
        <%=PageLangs.Get("EForm_ApplyInfo_DutyScript", "職稱")%>
    </div>
    <div class="col-4 ContentA AlignC">
        <aspxform:XLabel ID="lblTitle" runat="server"></aspxform:XLabel>
    </div>
</div>
<div class="row TBborder" id="trEmpInfo4" runat="server">
    <div class="col-2 Title bg-gray">
        <%=PageLangs.Get("EForm_ApplyInfo_GrpHireDate", "集團到職日")%>
    </div>
    <div class="col-4 ContentA AlignC">
        <aspxform:XLabel ID="lblGHireDate" runat="server"></aspxform:XLabel>
        <aspxform:XTextBox ID="hidGHireDate" runat="server" HiddenInput="true"></aspxform:XTextBox>
    </div>
    <div class="col-2 Title bg-gray">
        <span id="lblGrpWorkYears_Title" runat="server"><%=PageLangs.Get("EForm_ApplyInfo_GrpWorkYears", "工作年資")%></span>
    </div>
    <div class="col-4 ContentA AlignC">
        <aspxform:XLabel ID="lblWorkYears" runat="server"></aspxform:XLabel>
        <span id="lblYears" runat="server">
            <%=PageLangs.Get("EForm_ApplyInfo_Year", "年")%>
        </span>
        <span id="lblGrpWorkYearsRemark" runat="server" forecolor="Maroon">
            <%=PageLangs.Get("EForm_ApplyInfo_GrpWorkYearsRemark", "(不含留職停薪期間)")%>
        </span>
    </div>
</div>
<div class="row TBborder" id="trEmpInfo2" runat="server">
    <div class="col-2 Title bg-gray">
        <%=PageLangs.Get("EForm_ApplyInfo_EStatus", "職務類別")%>
    </div>
    <div class="col-4 ContentA AlignC">
        <aspxform:XLabel ID="lblEStatusName" runat="server" Text="Label"></aspxform:XLabel>
        <aspxform:XTextBox ID="hidEStatus" runat="server" HiddenInput="true"></aspxform:XTextBox>
    </div>
    <div class="col-2 Title bg-gray">
        <span id="lblDclass_Title" runat="server"><%=PageLangs.Get("EForm_ApplyInfo_Dclass", "職等")%></span>
    </div>
    <div class="col-4 ContentA AlignC">
        <aspxform:XLabel ID="lblDclass" runat="server"></aspxform:XLabel>
    </div>
</div>
<div class="row TBborder">
    <div class="col-2 Title bg-gray">
        <%=PageLangs.Get("ApplyInfoPriority", "優先等級")%>
    </div>
    <div class="col-4 ContentB">
        <aspxform:XLabel ID="lbPriority" runat="server"></aspxform:XLabel>
        <aspxform:XDropDownList ID="ddlPriority" runat="server" Width="100px"></aspxform:XDropDownList>
    </div>
    <div class="col-6"></div>
</div>

<aspxform:XTextBox ID="hidSUser" runat="server" HiddenInput="true"></aspxform:XTextBox>
<aspxform:XTextBox ID="hidSUserName" runat="server" HiddenInput="true"></aspxform:XTextBox>
<aspxform:XTextBox ID="hidXUser" runat="server" HiddenInput="true"></aspxform:XTextBox>
<aspxform:XTextBox ID="hidXUserName" runat="server" HiddenInput="true"></aspxform:XTextBox>

<aspxform:XTextBox ID="hidTaskID" runat="server" HiddenInput="true"></aspxform:XTextBox>
<aspxform:XTextBox ID="hidCoCode" runat="server" HiddenInput="true"></aspxform:XTextBox>
<aspxform:XTextBox ID="hidCoAbbv" runat="server" HiddenInput="true"></aspxform:XTextBox>
<aspxform:XTextBox ID="hidDclass" runat="server" HiddenInput="true"></aspxform:XTextBox>

<script>
    TOPCO.FnsReady.push(function () {
        var isHintByPracticeCoCode = isHintByPracticeCoCode();
        TOPCO.LANGS = {
            HintByPracticeCoCode: '<%= HintByPracticeCoCodeMsg %>'
        };

        var $divPriority = $('#<%= ddlPriority.ClientID %>');
        var $ddlPriority = $divPriority.find('select');
        if ($ddlPriority.is(':disabled') === true) {
            $divPriority.hide();
            $('#<%= lbPriority.ClientID %> span').append($ddlPriority.find("option:selected").text());
        }

        var hidApplyDate = $('#<%= hidApplyDate.ClientID %> input');

        try {
            multipleDeptInfos = JSON.parse('<%= MultipleDeptInfos %>');
        }
        catch (ex) {
            multipleDeptInfos = undefined;
        }

        if (isHintByPracticeCoCode === true && YZSoft.LoginUser.Practice_Cocode != "" && YZSoft.LoginUser.CoCode != YZSoft.LoginUser.Practice_Cocode) {
            TOPCO.alert(TOPCO.LANGS.HintByPracticeCoCode, function () { scrollTo(0, 0); }, 'info');
        }

        function isHintByPracticeCoCode() {
            var result = '<%= FormSetting.IsHintByPracticeCoCode %>'.toLowerCase() == true.toString();

            if (result === false) return false;

            if (agent.StepName.indexOf('開始') >= 0) return true;

            return false;
        }
    });

    function setHireDate(val) {
        if (val.indexOf('/') < 0) $('#uceFormApplyInfoHR_lblHireDate span').html(val.substring(0, 10).replaceAll('-', '/'));
        return true;
    }

    function setApplyDate(val) {
        if (val.indexOf('/') < 0) $('#uceFormApplyInfoHR_lblApplyDate span').html(val.substring(0, 10).replaceAll('-', '/'));
        return true;
    }

    function setDclass(val) {
        $('#uceFormApplyInfoHR_lblDclass').html(TOPCO.getDClassNamec(val));
        return true;
    }

    function setGHireDate(val) {
        if (val.indexOf('/') < 0) $('#uceFormApplyInfoHR_lblGHireDate span').html(val.substring(0, 10).replaceAll('-', '/'));
        return true;
    }
    function setApplyDeptNO(val) {

        if (YZSoft.LoginUser.DeptNo !== undefined && YZSoft.LoginUser.DeptNo != val) {
            var url = '../../Handlers/Shared.ashx?method=UserInfo&deptno=' + val;
            $.ajax({
                type: 'GET',
                url: url,
                async: true,
                success: function (result) {
                    try {
                        var data = TOPCO.jsonStringToObj(result);
                        if (data.success !== undefined && !data.success) {
                            alert(data.errorMessage);
                            return;
                        }

                        YZSoft.LoginUser.UserDeptFullName = data.UserDeptFullName;
                        YZSoft.LoginUser.UserDeptNameE = data.UserDeptNameE;
                        YZSoft.LoginUser.UserDutyScript = data.UserDutyScript;
                        YZSoft.LoginUser.UserDutyScriptE = data.UserDutyScriptE;
                        YZSoft.LoginUser.UserLevel = parseInt(data.Dclass);

                        switch (data.Estatus) {
                            case "1":
                                data.EstatusName = "正職";
                                break;
                            case "2":
                                data.EstatusName = "約聘";
                                break;
                            default:
                                break;
                        }

                        $('#uceFormApplyInfoHR_lblGHireDate span').html(data.UserGDeptNo);
                        $('#uceFormApplyInfoHR_lblTitle span').html(data.UserDutyScript);
                        $('#uceFormApplyInfoHR_lblWorkYears span').html(data.WorkYears);
                        $('#uceFormApplyInfoHR_lblDclass span').html(data.DclassName);
                        $('#uceFormApplyInfoHR_lblEStatusName span').html(data.EstatusName);
                        $('#uceFormApplyInfoHR_hidEStatus input').html(data.Estatus);

                    } catch (e) {
                        TOPCO.log(TOPCO.LogLevel.Information, (errorMessage + '\n' + err.stack));
                        return;
                    }
                },
                error: function (jqXHR, textStatus, errorThrown) {
                    returnData = null;
                    return;
                }
            });
        }

        var $ddlApplyDeptNO = $('#<%= ddlApplyDeptNO.ClientID %> select');

        if ($ddlApplyDeptNO.length === 0) return true;

        var text = $ddlApplyDeptNO.find('option:selected').text();
        text = text.indexOf('/') > 0 ? text.split('/')[1].trimStart() : text;
        val = val === undefined ? $ddlApplyDeptNO.val() : val;

        $('#<%= hidApplyDeptName.ClientID %> input').val(text);

        if (YZSoft.LoginUser.DeptNo === undefined) return true;
        YZSoft.LoginUser.DeptNo = val;

        if (multipleDeptInfos !== undefined) {
            var matchInfo = multipleDeptInfos.filter(function (x) { return x.UserDeptNo == val });
            if (matchInfo.length > 0) {
                var info = matchInfo[0];
                info.EstatusName = '';
                info.DclassName = TOPCO.getDClassNamec(info.Dclass);

                switch (info.Estatus) {
                    case "1":
                        info.EstatusName = "正職";
                        break;
                    case "2":
                        info.EstatusName = "約聘";
                        break;
                    default:
                        break;
                }

                $('#<%= lblTitle.ClientID %> span').html(info.UserDutyScript);
                $('#<%= lblEStatusName.ClientID %> span').html(info.EstatusName);
                $('#<%= hidEStatus.ClientID %> input').html(info.Estatus);
                $('#<%= lblDclass.ClientID %> span').html(info.DclassName);
                $('#<%= hidDclass.ClientID %> input').html(info.Dclass);
            }
        }

        <% if (!string.IsNullOrEmpty(OnClientDeptChange)) %>
        <%{%>
        <%= OnClientDeptChange %>(text, val);
        <%} %>

        return true;
    }
</script>
