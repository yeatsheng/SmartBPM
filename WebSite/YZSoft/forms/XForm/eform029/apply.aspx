<%@ Page Language="C#" Inherits="BaseForm" %>

<%@ Register Assembly="XFormDesigner.Framework" Namespace="XFormDesigner.Framework.Web.UI" TagPrefix="aspxform" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormHeader.ascx" TagName="uceFormHeader" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormApplyInfoHR.ascx" TagName="uceFormApplyInfoHR" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcFlowMetro.ascx" TagName="ucFlowMetro" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormApply.ascx" TagName="uceFormApply" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/Loading.ascx" TagName="loading" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcSelectCoSign.ascx" TagName="ucSelectCoSign" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcUsereFormHistory.ascx" TagName="ucUsereFormHistory" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormFileUpload.ascx" TagName="uceFormFileUpload" TagPrefix="uc3" %>
<script runat="server">
    protected void Page_Load(object sender, EventArgs e)
    {
        var srv = new FRM029Service(_dbSrv);
        var formName = PageLangs.Get("EFormName_029", "應用系統使用申請表");

        Title = formName;
        uceFormHeader.FormName = formName;

        var dataTable = srv.GetFRM029_R1(LoginUser.CoCode);

        ddlSystemId.DataSource = dataTable;
        ddlSystemId.DataBind();
        for (int i = 0; i < ddlSystemId.Items.Count - 1; i++)
        {
            ListItem item = ddlSystemId.Items[i + 1];
            item.Attributes["ShowExpDateType"] = dataTable.Rows[i]["ShowExpDateType"].ToString();
            item.Attributes["DefaultExpMonths"] = dataTable.Rows[i]["DefaultExpMonths"].ToString();
            item.Attributes["ExpDateTitleKey"] = dataTable.Rows[i]["ExpDateTitleKey"].ToString();
            item.Attributes["MaxExpMonths"] = dataTable.Rows[i]["MaxExpMonths"].ToString();
        }
        ddlSystemId.Items.Insert(0, new ListItem("", "-1"));

        ddlApplyType.DataSource = srv.GetFRM029_R2(LoginUser.CoCode, string.Empty);
        ddlApplyType.DataBind();
        ddlApplyType.Items.Insert(0, new ListItem("", "-1"));
    }
</script>
<!DOCTYPE html>
<html lang="en" xmlns:xform="xmlns:xform">
<head runat="server">
    <title>應用系統使用申請表</title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1" />
    <link rel="stylesheet" href="../../style/eForm/style.css">
    <link href="../../style/eForm/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../../style/eForm/all.css">
    <script src="../../scripts/jquery-3.5.1.min.js"></script>
    <script src="../../scripts/eForm/bootstrap.bundle.min.js"></script>
    <script src="../../scripts/eForm/Base.min.js"></script>
</head>
<body>
    <form runat="server">
        <div class="bpm-form">
            <header class="header">
                <uc3:uceFormHeader ID="uceFormHeader" runat="server"></uc3:uceFormHeader>
            </header>
            <section class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR ID="uceFormApplyInfoHR" runat="server" DisplayStyle="C" ReadOnly="false"></uc3:uceFormApplyInfoHR>

                    <br />

                    <div class="row">
                        <aspxform:XRadioButtonList ID="rblUseYN" runat="server" RepeatDirection="Horizontal" RepeatLayout="Flow"
                            Height="35" Style="margin-top: 10px;">
                            <asp:ListItem Value="0" Selected="True" style="display: inline;">申請</asp:ListItem>
                            <asp:ListItem Value="1" style="display: inline; margin-left: 10%">取消</asp:ListItem>
                        </aspxform:XRadioButtonList>
                    </div>

                    <div class="row">
                        <div class="col-2B">
                            <%=PageLangs.Get("EForm029_SystemName", "系統名稱")%>
                        </div>
                        <div class="col-10">
                            <aspxform:XDropDownList ID="ddlSystemId" runat="server" DataTextField="SystemName" DataValueField="SystemId"
                                 onchange="changeSystemId();"></aspxform:XDropDownList>
                        </div>
                    </div>

                    <div class="row is007" style="display: none;">
                        <div class="col-2B">
                            <%=PageLangs.Get("EForm029_ApplyType", "申請類別")%>
                        </div>
                        <div class="col-10">
                            <aspxform:XDropDownList ID="ddlApplyType" runat="server" DataTextField="ApplyTypeName" DataValueField="ApplyType"
                                 onchange="showApplyTypeContent();"></aspxform:XDropDownList>
                        </div>
                    </div>

                    <div id="divApplyTypeContent" runat="server"></div>


                    <div class="row not007">
                        <div class="col-2B">
                            <%=PageLangs.Get("EForm029_UserNo", "使用者代號")%>
                        </div>
                        <div class="col-10">
                            <aspxform:XTextBox ID="txtUserNo" runat="server" CssClass="w-25" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>

                    <div class="row not007">
                        <div class="col-2B">
                            <%=PageLangs.Get("EForm029_InstalSoftWare", "安裝新軟體")%>
                        </div>
                        <div class="col-10">
                            <aspxform:XRadioButtonList ID="rblInstalSoftWare" runat="server" RepeatDirection="Horizontal" RepeatLayout="Table"
                                Height="25" CssClass="w-100" Style="display: table-cell; margin-top: 6px;">
                                <asp:ListItem Value="Needless">不需要</asp:ListItem>
                                <asp:ListItem Value="TaipeiERP">台北ERP</asp:ListItem>
                                <asp:ListItem Value="TaipeiEIS">台北EIS</asp:ListItem>
                                <asp:ListItem Value="otherERP">非台北ERP</asp:ListItem>
                                <asp:ListItem Value="otherEIS">非台北EIS</asp:ListItem>
                            </aspxform:XRadioButtonList>
                        </div>
                    </div>

                    <div class="row not007">
                        <div class="col-2B">
                            <%=PageLangs.Get("EForm029_MoreAccounts", "跨公司帳號")%>
                        </div>
                        <div class="col-10">
                            <aspxform:XRadioButtonList ID="rblMoreAccounts" runat="server" RepeatDirection="Horizontal" RepeatLayout="Table"
                                Height="25" CssClass="w-100" Style="display: table-cell; margin-top: 6px;">
                                <asp:ListItem Value="NO">不需要</asp:ListItem>
                                <asp:ListItem Value="YES">需要</asp:ListItem>
                            </aspxform:XRadioButtonList>
                            <aspxform:XLabel ID="MoreAccounts_Note" runat="server"><%=PageLangs.Get("EForm029_MoreAccountsNote", "注意：若是需要其他公司權限，請選擇「需要」。")%></aspxform:XLabel>
                        </div>
                    </div>

                    <div id="divReason" class="not007">
                        <h2 class="p2-text">請簡述申請/取消的內容及理由</h2>
                        <aspxform:XTextBox ID="txtReason" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine" Rows="5"></aspxform:XTextBox>
                    </div>
                    <br />

                    <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server" ReadOnly="false" />
                    <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server" ReadOnly="false" />
                    <uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server" ReadOnly="false" />
                    <uc3:ucFlowMetro ID="ucFlowMetro" runat="server" />
                    <uc3:uceFormApply ID="uceFormApply" runat="server" />
                </div>
            </section>
            <footer>
            </footer>
            <div>
            </div>
        </div>
        <uc3:loading ID="ucLoading" runat="server" />
    </form>
    <script type="text/javascript">
        function changeSystemId() {
            var systemId = $("#ddlSystemId select").val();

            if (systemId == '007') {
                $(".not007").hide();

                $(".is007").show();
            }
            else {
                $(".not007").show();

                $(".is007").hide();
            }

        }

        function showApplyTypeContent() {
            var coCode = "A";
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

                    var copyText = document.getElementById("txtTmpPWD");
                    copyText.value = data.pwd;
                    copyText.select();
                    copyText.setSelectionRange(0, 99999);
                    navigator.clipboard.writeText(copyText.value);
                    showLoading(false);

                    alert('<%=PageLangs.Get("eform213_CopyPWD", "密碼已經複製到剪貼簿")%>');
                },
                error: function (jqXHR, textStatus, errorThrown) {
                    showLoading(false);
                    alert(queryFormError);
                }
            });
        }
    </script>
</body>
</html>
