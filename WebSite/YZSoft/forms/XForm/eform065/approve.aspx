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
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormComment.ascx" TagName="uceFormComment" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceSignHistory.ascx" TagName="uceSignHistory" TagPrefix="uc3" %>
<%@ Register Assembly="Topco.WebUserControls" Namespace="Topco.WebUserControls.AutoComplete" TagPrefix="cc1" %>

<script runat="server">
    private string cocode;
    protected void Page_Load(object sender, EventArgs e)
    {
        var masterTable = "FRM065";
        var bpStation = GetBPstation();
        hidBpStation.Value = bpStation;
        if (bpStation == "A")
        {
            lblMethod.Visible = false;
            txtMethod.ReadOnly = false;
            uceFormFileUpload.ReadOnly = false;
        }
        else
        {
            txtMethod.Visible = false;
            divAcceptDescription.Visible = false;
        }

        var srv = new FRM065Service(_dbSrv);
        uceFormHeader.FormName = PageLangs.Get("eform065_FormName", "滿意度後續追蹤表");

        lblAcceptDate.XDataBind = lblAcceptDate.GetBPMBindingString(masterTable);
        lblCompany.XDataBind = lblCompany.GetBPMBindingString(masterTable);
        lblDepartment.XDataBind = lblDepartment.GetBPMBindingString(masterTable);
        lblProduct.XDataBind = lblProduct.GetBPMBindingString(masterTable);
        lblCustomer.XDataBind = lblCustomer.GetBPMBindingString(masterTable);
        lblAcceptDeptNo.XDataBind = lblAcceptDeptNo.GetBPMBindingString(masterTable);
        lblAcceptDeptName.XDataBind = lblAcceptDeptName.GetBPMBindingString(masterTable);
        lblAcceptEmpNo.XDataBind = lblAcceptEmpNo.GetBPMBindingString(masterTable);
        lblAcceptEmpName.XDataBind = lblAcceptEmpName.GetBPMBindingString(masterTable);

        rblSatisfy1.XDataBind = rblSatisfy1.GetBPMBindingString(masterTable);
        txtSatisfy1_Other.XDataBind = txtSatisfy1_Other.GetBPMBindingString(masterTable, colName: "SatisfyList1");
        rblSatisfy2.XDataBind = rblSatisfy2.GetBPMBindingString(masterTable);
        txtSatisfy2_Other.XDataBind = txtSatisfy2_Other.GetBPMBindingString(masterTable, colName: "SatisfyList2");
        rblSatisfy3.XDataBind = rblSatisfy3.GetBPMBindingString(masterTable);
        txtSatisfy3_Other.XDataBind = txtSatisfy3_Other.GetBPMBindingString(masterTable, colName: "SatisfyList3");
        rblSatisfy4.XDataBind = rblSatisfy4.GetBPMBindingString(masterTable);
        txtSatisfy4_Other.XDataBind = txtSatisfy4_Other.GetBPMBindingString(masterTable, colName: "SatisfyList4");
        rblSatisfy5.XDataBind = rblSatisfy5.GetBPMBindingString(masterTable);
        txtSatisfy5_Other.XDataBind = txtSatisfy5_Other.GetBPMBindingString(masterTable, colName: "SatisfyList5");

        lblSuggest.XDataBind = lblSuggest.GetBPMBindingString(masterTable);
        txtMethod.XDataBind = txtMethod.GetBPMBindingString(masterTable);
        lblMethod.XDataBind = lblMethod.GetBPMBindingString(masterTable);

    }
</script>
<!DOCTYPE html>
<html lang="en" xmlns:xform="xmlns:xform">
<head runat="server">
    <title><%=PageLangs.Get("eform065_FormName", "滿意度後續追蹤表")%></title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1, maximum-scale=0.5" />
    <link rel="stylesheet" href="../../style/eForm/style.css">
    <link href="../../style/eForm/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../../style/eForm/all.css">
    <script src="../../scripts/jquery-3.5.1.min.js"></script>
    <script src="../../scripts/eForm/bootstrap.bundle.min.js"></script>
    <script src="../../scripts/eForm/Base.min.js"></script>
    <script src="../../scripts/eForm/eform065.js?20230706001"></script>
</head>
<body>
    <form runat="server">
        <div class="bpm-form">
            <header class="header">
                <uc3:uceFormHeader ID="uceFormHeader" runat="server" ReadOnly="false"></uc3:uceFormHeader>
            </header>
            <section class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR ID="uceFormApplyInfoHR" runat="server" DisplayStyle="D" ReadOnly="false"></uc3:uceFormApplyInfoHR>
                    <br />
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <span><%=PageLangs.Get("eform065_AcceptDate", "受理日期")%></span>
                        </div>
                        <div class="col-4 ContentB">
                            <aspxform:XLabel ID="lblAcceptDate" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <span><%=PageLangs.Get("eform065_Acceptor", "受理人")%></span>
                        </div>
                        <div class="col-4 ContentB">
                            <aspxform:XLabel ID="lblAcceptDeptNo" runat="server"></aspxform:XLabel>
                            <aspxform:XLabel ID="lblAcceptDeptName" runat="server"></aspxform:XLabel>
                            <aspxform:XLabel ID="lblAcceptEmpNo" runat="server"></aspxform:XLabel>
                            <aspxform:XLabel ID="lblAcceptEmpName" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <span><%=PageLangs.Get("eform065_Customer_Company", "客戶公司")%></span>
                        </div>
                        <div class="col-4 ContentB">
                            <aspxform:XLabel ID="lblCompany" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <span><%=PageLangs.Get("eform065_Customer_Depart", "客戶部門")%></span>
                        </div>
                        <div class="col-4 ContentB">
                            <aspxform:XLabel ID="lblDepartment" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <span><%=PageLangs.Get("eform065_Product", "產品別")%></span>
                        </div>
                        <div class="col-4 ContentB">
                            <aspxform:XLabel ID="lblProduct" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <span><%=PageLangs.Get("eform065_Customer", "客戶姓名")%></span>
                        </div>
                        <div class="col-4 ContentB">
                            <aspxform:XLabel ID="lblCustomer" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <br />
                    <div class="row TBborder Title bg-gray">
                        <span><%=PageLangs.Get("eform065_Reason", "客訴原因")%></span>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <span><%=PageLangs.Get("eform065_Satisfy1", "人員素質")%></span>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XRadioButtonList ID="rblSatisfy1" runat="server" RepeatDirection="Horizontal">
                                <asp:ListItem Value="1" Text="回應速度"></asp:ListItem>
                                <asp:ListItem Value="2" Text="專業知識"></asp:ListItem>
                                <asp:ListItem Value="3" Text="服務態度"></asp:ListItem>
                                <asp:ListItem Value="4" Text="拜訪頻度"></asp:ListItem>
                                <asp:ListItem Value="5" Text="表達能力"></asp:ListItem>
                                <asp:ListItem Value="6" Text="其他"></asp:ListItem>
                            </aspxform:XRadioButtonList>
                            <aspxform:XTextBox ID="txtSatisfy1_Other" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1" ReadOnly="true"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <span><%=PageLangs.Get("eform065_Satisfy2", "供貨環境")%></span>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XRadioButtonList ID="rblSatisfy2" runat="server" RepeatDirection="Horizontal">
                                <asp:ListItem Value="1" Text="交期配合度"></asp:ListItem>
                                <asp:ListItem Value="2" Text="交期準確度"></asp:ListItem>
                                <asp:ListItem Value="3" Text="訂單變更配合"></asp:ListItem>
                                <asp:ListItem Value="4" Text="其他"></asp:ListItem>
                            </aspxform:XRadioButtonList>
                            <aspxform:XTextBox ID="txtSatisfy2_Other" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1" ReadOnly="true"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <span><%=PageLangs.Get("eform065_Satisfy3", "實體產品")%></span>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XRadioButtonList ID="rblSatisfy3" runat="server" RepeatDirection="Horizontal">
                                <asp:ListItem Value="1" Text="品質良率"></asp:ListItem>
                                <asp:ListItem Value="2" Text="產品壽命"></asp:ListItem>
                                <asp:ListItem Value="3" Text="產品可靠度"></asp:ListItem>
                                <asp:ListItem Value="4" Text="其他"></asp:ListItem>
                            </aspxform:XRadioButtonList>
                            <aspxform:XTextBox ID="txtSatisfy3_Other" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1" ReadOnly="true"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <span><%=PageLangs.Get("eform065_Satisfy4", "銷售服務")%></span>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XRadioButtonList ID="rblSatisfy4" runat="server" RepeatDirection="Horizontal">
                                <asp:ListItem Value="1" Text="技術諮詢"></asp:ListItem>
                                <asp:ListItem Value="2" Text="品質異常處理"></asp:ListItem>
                                <asp:ListItem Value="3" Text="交期異常處理"></asp:ListItem>
                                <asp:ListItem Value="4" Text="On Call到場速度"></asp:ListItem>
                                <asp:ListItem Value="5" Text="其他"></asp:ListItem>
                            </aspxform:XRadioButtonList>
                            <aspxform:XTextBox ID="txtSatisfy4_Other" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1" ReadOnly="true"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <span><%=PageLangs.Get("eform065_Satisfy5", "資訊提供")%></span>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XRadioButtonList ID="rblSatisfy5" runat="server" RepeatDirection="Horizontal">
                                <asp:ListItem Value="1" Text="產品功能資訊"></asp:ListItem>
                                <asp:ListItem Value="2" Text="市場動態資訊"></asp:ListItem>
                                <asp:ListItem Value="3" Text="最近產品資訊"></asp:ListItem>
                                <asp:ListItem Value="4" Text="其他"></asp:ListItem>
                            </aspxform:XRadioButtonList>
                            <aspxform:XTextBox ID="txtSatisfy5_Other" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1" ReadOnly="true"></aspxform:XTextBox>
                        </div>
                    </div>
                    <br />
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <span><%=PageLangs.Get("eform065_Suggest", "客戶具體建議")%></span>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XLabel ID="lblSuggest" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <span><%=PageLangs.Get("eform065_Method", "矯正與預防措施")%></span>
                        </div>
                        <div class="col-10 ContentB">
                            <div class="row">
                                <div class="col-12">
                                    <aspxform:XLabel ID="lblMethod" runat="server"></aspxform:XLabel>
                                    <aspxform:XTextBox ID="txtMethod" runat="server" Rows="6" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1" ReadOnly="true"></aspxform:XTextBox>
                                </div>
                                <div class="col-12 TableText" id="divAcceptDescription" runat="server">
                                    <span class="font-red">受理人收到本表時，可依需求上傳相關追蹤狀況資料。</span>
                                </div>
                            </div>
                        </div>
                    </div>
                    <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server" ReadOnly="true"></uc3:uceFormFileUpload>
                    <div class="mt-4">
                        <uc3:uceSignHistory ID="uceSignHistory" runat="server" />
                        <uc3:uceFormComment ID="uceFormComment" runat="server" />
                        <uc3:ucFlowMetro ID="ucFlowMetro" runat="server" />
                        <uc3:uceFormApply ID="uceFormApply" runat="server" />
                    </div>
                </div>
                <div>
                    <input type="hidden" id="hidIsReportToChairman" runat="server">
                    <input type="hidden" id="hidGroupChairman" runat="server">
                </div>
            </section>
            <footer>
            </footer>
            <div>
                <input type="hidden" id="hidBpStation" runat="server">
            </div>
        </div>
        <uc3:loading ID="ucLoading" runat="server" />
    </form>
    <script type="text/javascript">
        TOPCO.FnBeforeDraft = function (data) {
            return approveDoTransaction(data);
        }

        TOPCO.FnBeforeSubmit = function (data) {
            return approveDoTransaction(data);
        }

        TOPCO.FnsReady.push(function () {
            $('input[name=rblSatisfy1]').attr("disabled", true);
            $('input[name=rblSatisfy2]').attr("disabled", true);
            $('input[name=rblSatisfy3]').attr("disabled", true);
            $('input[name=rblSatisfy4]').attr("disabled", true);
            $('input[name=rblSatisfy5]').attr("disabled", true);
        });
        validateMsg = {
            txtMethod: '<%= PageLangs.Get("eform065_validate_txtMethod","未輸入矯正與預防措施") %>', 
        };
        valueText = {
        };
    </script>
</body>
</html>
