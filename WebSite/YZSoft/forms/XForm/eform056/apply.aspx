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
        var masterTable = "FRM056";

        var srv = new FRM056Service(_dbSrv);
        uceFormHeader.FormName = PageLangs.Get("eform056_FormName", "服務證明單");

        if (!srv.GetHRDEPT(LoginUser.UserID))
        {//非人事
            div_ApplyProve.Visible = false;
            lblApplyProveEmpNo.Text = LoginUser.UserID;
        }

        if (Request["did"] == null)//非草稿
        {
            cocode = LoginUser.CoCode;
            txtNAame.Text = LoginUser.UserName;
            var DestinationUserBVal = srv.GetALLHRAsString(LoginUser.UserID);
            hidDestinationUserB.Text = DestinationUserBVal;
            var BirthDateStr = LoginUser.Birthday;
            DateTime BirthDate = DateTime.ParseExact(BirthDateStr, "yyyyMMdd", System.Globalization.CultureInfo.InvariantCulture);
            var formatBirthDate = BirthDate.ToString("yyyy/MM/dd");
            txtBirthDate.Text = formatBirthDate;


            var BirthPlaceVal = srv.GetBirthPlace(LoginUser.UserID);
            //txtBirthPlace.Text = BirthPlaceVal;
            txtBirthPlace.Text = BirthPlaceVal ?? string.Empty;

            var EMPIDVal = srv.GetEMPID(LoginUser.UserID); ;
            txtIDCard.Text = EMPIDVal;
            txtJobTitle.Text = LoginUser.UserDutyScript;
            txtServiceUnit.Text = LoginUser.UserDeptName;
            var StartServiceDatVal = LoginUser.HireDate;
            ConvertToTaiwaneseDate();

            var hireDateStr = LoginUser.HireDate;
            DateTime hireDate = DateTime.ParseExact(hireDateStr, "yyyyMMdd", System.Globalization.CultureInfo.InvariantCulture);
            var formattedDate = hireDate.ToString("yyyy/MM/dd");
            txtStartServiceDate.Text = formattedDate;
        }

        txtBirthDate.XDataBind = txtBirthDate.GetBPMBindingString(masterTable);
        txtBirthPlace.XDataBind = txtBirthPlace.GetBPMBindingString(masterTable);
        txtIDCard.XDataBind = txtIDCard.GetBPMBindingString(masterTable);
        txtServiceUnit.XDataBind = txtServiceUnit.GetBPMBindingString(masterTable);
        txtJobTitle.XDataBind = txtJobTitle.GetBPMBindingString(masterTable);
        txtStartServiceDate.XDataBind = txtStartServiceDate.GetBPMBindingString(masterTable);
        txtEndServiceDate.XDataBind = txtEndServiceDate.GetBPMBindingString(masterTable);
        txtDescription.XDataBind = txtDescription.GetBPMBindingString(masterTable);
        atcApplyProveEmpNo.XDataBindText = atcApplyProveEmpNo.GetBPMBindingString(tableName: masterTable, colName: "ApplyProveEmpName");
        atcApplyProveEmpNo.XDataBindValue = atcApplyProveEmpNo.GetBPMBindingString(tableName: masterTable, colName: "ApplyProveEmpNo");
        atcApplyProveEmpNo.Columns.Add(new AutoCompleteColumn { BaseFieldName = "empno", Title = PageLangs.Get("eform112_empno", "工號") });
        atcApplyProveEmpNo.Columns.Add(new AutoCompleteColumn { BaseFieldName = "empnamec", Title = PageLangs.Get("eform112_empnamec", "中文姓名") });
        atcApplyProveEmpNo.XDataBindText = atcApplyProveEmpNo.GetBPMBindingString(masterTable, colName: "ApplyProveEmpName");
        atcApplyProveEmpNo.XDataBindValue = atcApplyProveEmpNo.GetBPMBindingString(masterTable, colName: "ApplyProveEmpNo");

        lblApplyProveEmpName.XDataBind = lblApplyProveEmpName.GetBPMBindingString(masterTable);
        lblApplyProveEmpNo.XDataBind = lblApplyProveEmpNo.GetBPMBindingString(masterTable);
        hidApplyProveEmpStatus.XDataBind = hidApplyProveEmpStatus.GetBPMBindingString(masterTable);
        rblApplyProveEmpStatusId.XDataBind = rblApplyProveEmpStatusId.GetBPMBindingString(masterTable);
        hidDestinationUserB.XDataBind = hidDestinationUserB.GetBPMBindingString(masterTable);


        hidApplyProveEmpStatus.HiddenExpress = string.Format("javascript('ApplyProveEmpStatusChange',{0})", rblApplyProveEmpStatusId.XDataBind);
        Bind(srv);

        if (Request["tid"] != null) {//退件
            div_ApplyProve.Visible = false;
            txtNAame.Visible = false;
            lblApplyProveEmpName.Style["display"] = "show";

            hidStartServiceDate.Express = string.Format("javascript('toTaiwaneseDate',{0})", txtStartServiceDate.XDataBind);
            hidEndServiceDate.Express = string.Format("javascript('toTaiwaneseEDate',{0})", txtEndServiceDate.XDataBind);
        }
        if (Request["did"] != null)//草稿
        {
            txtNAame.Style["display"] = "none";
            lblApplyProveEmpName.Style["display"] = "show";
            var empval = lblApplyProveEmpName.Text;

            hidStartServiceDate.Express = string.Format("javascript('toTaiwaneseDate',{0})", txtStartServiceDate.XDataBind);
            hidEndServiceDate.Express = string.Format("javascript('toTaiwaneseEDate',{0})", txtEndServiceDate.XDataBind);
        }
        else {

        }
        foreach (ListItem listItem in rblApplyProveEmpStatusId.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("eform056_ApplyProveEmpStatusId_{0}", listItem.Value), listItem.Text);
        }

    }
    private void Bind(FRM056Service srv)
    {
        //LoginUser.CoCode = "";
        atcApplyProveEmpNo.DataSource = srv.GetStartServiceEmpnoList(cocode);
        atcApplyProveEmpNo.DataBind();
    }
    private void ConvertToTaiwaneseDate()
    {
        var inputDate = LoginUser.HireDate;
        if (inputDate.Length != 8)
        {
            throw new ArgumentException("Input date should be in the format 'yyyyMMdd'.");
        }
        int year = int.Parse(inputDate.Substring(0, 4));
        int month = int.Parse(inputDate.Substring(4, 2));
        int day = int.Parse(inputDate.Substring(6, 2));
        int taiwaneseYear = year - 1911;
        string formattedDate = year.ToString() + '/' + month.ToString() + '/' + day.ToString();
        tempStartServiceDate.Text = formattedDate + PageLangs.Get("EForm056_lblTitle1", "~現在");
    }


</script>
<!DOCTYPE html>
<html lang="en" xmlns:xform="xmlns:xform">
<head runat="server">
    <title><%=PageLangs.Get("eform056_FormName", "服務證明單")%></title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1, maximum-scale=0.5" />
    <link rel="stylesheet" href="../../style/eForm/style.css">
    <link href="../../style/eForm/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../../style/eForm/all.css">
    <script src="../../scripts/jquery-3.5.1.min.js"></script>
    <script src="../../scripts/eForm/bootstrap.bundle.min.js"></script>
    <script src="../../scripts/eForm/Base.min.js"></script>
    <script src="../../scripts/eForm/eform056.js?20250305001"></script>
    <style>
        #txtStartServiceDate {
            display: none;
        }
        #txtBirthDate {
            display: none;
        }
        #txtBirthPlace {
            display: none;
        }
        #txtEndServiceDate {
            display: none;
        }
        #txtIDCard {
            display: none;
        }

    </style>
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

                    <div class="row TBborder" runat="server" id="div_ApplyProve">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm056_ApplyProve", "查詢員工工號")%>                           
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <cc1:AutoComplete ID="atcApplyProveEmpNo" TextField="empnamec" ValueField="empno" runat="server" SearchField="empno,empnamec"
                                OnClientSelectedValueChanged="atcApplyProveEmpNoOnChange" Width="166px">
                            </cc1:AutoComplete>
                            </div>
                            <div class="col-6 ContentA AlignL">
                            <span>
                                <aspxform:XTextBox ID="hidApplyProveEmpStatus" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XRadioButtonList ID="rblApplyProveEmpStatusId" runat="server" RepeatDirection="Horizontal" Width="166px">
                                    <asp:ListItem Value="Y" id="rblApplyProveEmpStatusId_Y" type="radio" name="ApplyProveEmpStatusIdOptions" Text="在職員工" Selected="True"></asp:ListItem>
                                    <asp:ListItem Value="N" id="rblApplyProveEmpStatusId_N" type="radio" name="ApplyProveEmpStatusIdOptions" Text="離職員工"></asp:ListItem>
                                </aspxform:XRadioButtonList>
                            </span>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm056_NAame", "姓名")%>
                        </div>
                        <div class="col-4 ContentB ">
                            <aspxform:XTextBox ID="txtNAame" runat="server" CssClass="w-100" ReadOnly="true"></aspxform:XTextBox>
                        <aspxform:XLabel ID="lblApplyProveEmpName" runat="server" Text="" style='display: none;'></aspxform:XLabel>
                            <aspxform:XTextBox ID="lblApplyProveEmpNo" runat="server" Text="" style='display: none;'></aspxform:XTextBox>
                        </div>
                        <div class="col-2 Title bg-gray">	
                            <%=PageLangs.Get("EForm056_BirthDate", "出生日期")%>
                        </div>
                        <div class="col-4 ContentB">
                            <aspxform:XLabel ID="XLabel1" runat=server text="**** / ** / ** "></aspxform:XLabel>
                            <aspxform:XTextBox ID="txtBirthDate" runat="server" CssClass="w-100"  ReadOnly="true" ></aspxform:XTextBox>
                        </div>
                    </div>

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm056_BirthPlace", "籍貫")%>
                        </div>
                        <div class="col-4 ContentB">
                            <aspxform:XLabel ID="XLabel2" runat=server text="******"></aspxform:XLabel>
                            <aspxform:XTextBox ID="txtBirthPlace" runat="server" CssClass="w-100" ReadOnly="true" ></aspxform:XTextBox>
                        </div>
                        <div class="col-2 Title bg-gray">	
                            <%=PageLangs.Get("EForm056_ExpressCompany", "身份字號")%>
                        </div>
                        <div class="col-4 ContentB">
                            <aspxform:XLabel ID="XLabel3" runat=server text="**********"></aspxform:XLabel>
                            <aspxform:XTextBox ID="txtIDCard" runat="server" CssClass="w-100" ReadOnly="true"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm056_ServiceUnit", "服務單位")%>
                        </div>
                        <div class="col-4 ContentB">
                            <aspxform:XTextBox ID="txtServiceUnit" runat="server" CssClass="w-100" ReadOnly="true"></aspxform:XTextBox>
                        </div>
                        <div class="col-2 Title bg-gray">	
                            <%=PageLangs.Get("EForm056_JobTitle", "職稱")%>
                        </div>
                        <div class="col-4 ContentB">
                            <aspxform:XTextBox ID="txtJobTitle" runat="server" CssClass="w-100" ReadOnly="true"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm056_ServiceDate", "任職期間")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XTextBox ID="hidStartServiceDate" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            <aspxform:XTextBox ID="tempStartServiceDate" runat="server"  Width="230px" ReadOnly="true" ></aspxform:XTextBox>
                            <aspxform:XTextBox ID="txtStartServiceDate" runat="server" CssClass="w-100" ReadOnly="true" ></aspxform:XTextBox>
                            <aspxform:XTextBox ID="tempEndServiceDate" runat="server" CssClass="w-100" ReadOnly="true" ></aspxform:XTextBox>
                            <aspxform:XTextBox ID="txtEndServiceDate" runat="server" CssClass="w-100" ReadOnly="true" ></aspxform:XTextBox>
                            <aspxform:XTextBox ID="hidEndServiceDate" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm056_Description", "用途說明")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XTextBox ID="txtDescription" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>

                    <br />

                    <div class="mt-4">
                        <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server" ReadOnly="false" />
                        <uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server" ReadOnly="false" />
                        <uc3:uceSignHistory ID="uceSignHistory" runat="server" />
                        <uc3:uceFormComment ID="uceFormComment" runat="server" />
                        <uc3:ucFlowMetro ID="ucFlowMetro" runat="server" />
                        <uc3:uceFormApply ID="uceFormApply" runat="server" />
                    </div>

                    <div Style="display: none">
                    <aspxform:XTextBox ID="hidDestinationUserB" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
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
            return applyDoTransaction(data);
        }

        TOPCO.FnBeforeSubmit = function (data) {
            return applyDoTransaction(data);
        }
        
        TOPCO.FnsReady.push(function () {
            debugger;
            //表單載入後事件
            TOPCO.lockRejectForm();//退件後會將所有欄位(BPM控件)設定為唯讀
            
        });

        validateMsg = {
            atcApplyProveEmpNoValue: '<%= PageLangs.Get("eform056_ApplyProveEmpNoValue","員工編號必選") %>',

        };
    </script>
</body>
</html>
