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
        if (!srv.GetHRDEPT(LoginUser.UserID)) {
            //沒東西
            div_ApplyProve.Visible = false;
        }

        cocode = LoginUser.CoCode;
        txtNAame.Text = LoginUser.UserName;

        var BirthDateStr = LoginUser.Birthday;
        DateTime BirthDate = DateTime.ParseExact(BirthDateStr, "yyyyMMdd", System.Globalization.CultureInfo.InvariantCulture);
        var formatBirthDate = BirthDate.ToString("yyyy-MM-dd HH:mm:ss.fff");
        txtBirthDate.Text = formatBirthDate;

        var BirthPlaceVal = srv.GetBirthPlace(LoginUser.UserID);
        txtBirthPlace.Text = BirthPlaceVal;//籍貫
        //var EMPIDVal = srv.GetEMPID(LoginUser.UserID); ;
        //txtIDCard.Text = EMPIDVal; //身分證
        txtJobTitle.Text = LoginUser.UserDutyScript;//職稱
        txtServiceUnit.Text = LoginUser.UserDeptName;//服務單位

        var StartServiceDatVal = LoginUser.HireDate;//到職  QUITDATE
        var StartServiceDatTW = ConvertToTaiwaneseDate(StartServiceDatVal);
        //var EndServiceDateVal = srv.GetEndServiceDate(LoginUser.UserID);//離職日
        tempStartServiceDate.Text = StartServiceDatTW + "~現在";//任職期間
                                                              //離職人不會發起表單故不需寫在pageload

        //var formData = GetFormData<Form056Data>();
        //var ApplyProveEmpStatusIdVal = formData.FRM056.ApplyProveEmpStatusId;
        //if (ApplyProveEmpStatusIdVal == "N") {
        //    rblApplyProveEmpStatusId_SelectedIndexChanged(srv);
        //}


        //if (EndServiceDateVal == "")
        //{

        //    txtEndServiceDate.Text = "現在";
        //}
        //else {
        //    tempStartServiceDate.Text = StartServiceDatTW + EndServiceDateVal;
        //    txtEndServiceDate.Text = EndServiceDateVal;
        //}


        var hireDateStr = LoginUser.HireDate;
        DateTime hireDate = DateTime.ParseExact(hireDateStr, "yyyyMMdd", System.Globalization.CultureInfo.InvariantCulture);
        var formattedDate = hireDate.ToString("yyyy-MM-dd HH:mm:ss.fff");
        txtStartServiceDate.Text = formattedDate;

        txtNAame.XDataBind = txtNAame.GetBPMBindingString(masterTable);
        txtBirthDate.XDataBind = txtBirthDate.GetBPMBindingString(masterTable);
        txtBirthPlace.XDataBind = txtBirthPlace.GetBPMBindingString(masterTable);
        txtIDCard.XDataBind = txtIDCard.GetBPMBindingString(masterTable);
        txtServiceUnit.XDataBind = txtServiceUnit.GetBPMBindingString(masterTable);
        txtJobTitle.XDataBind = txtJobTitle.GetBPMBindingString(masterTable);
        txtStartServiceDate.XDataBind = txtStartServiceDate.GetBPMBindingString(masterTable);
        txtEndServiceDate.XDataBind = txtEndServiceDate.GetBPMBindingString(masterTable);
        txtDescription.XDataBind = txtDescription.GetBPMBindingString(masterTable);
        txtEndServiceDate.XDataBind = txtEndServiceDate.GetBPMBindingString(masterTable);

        atcApplyProveEmpNo.XDataBindText = atcApplyProveEmpNo.GetBPMBindingString(tableName: masterTable, colName: "ApplyProveEmpName");
        atcApplyProveEmpNo.XDataBindValue = atcApplyProveEmpNo.GetBPMBindingString(tableName: masterTable, colName: "ApplyProveEmpNo");
        //atcApplyProveEmpNo.XDataBindValue = atcApplyProveEmpNo.GetBPMBindingString(tableName: masterTable, colName: "ApplyProveEmpNo");
        atcApplyProveEmpNo.Columns.Add(new AutoCompleteColumn { BaseFieldName = "empno", Title = PageLangs.Get("eform112_empno", "工號") });
        atcApplyProveEmpNo.Columns.Add(new AutoCompleteColumn { BaseFieldName = "empnamec", Title = PageLangs.Get("eform112_empnamec", "中文姓名") });

        atcApplyProveEmpNo.XDataBindText = atcApplyProveEmpNo.GetBPMBindingString(masterTable, colName: "ApplyProveEmpName");
        atcApplyProveEmpNo.XDataBindValue = atcApplyProveEmpNo.GetBPMBindingString(masterTable, colName: "ApplyProveEmpNo");
        

        //foreach (ListItem listItem in rblGender.Items)
        //{
        //    listItem.Text = PageLangs.Get(string.Format("EForm205_Gender_{0}", listItem.Value), listItem.Text);
        //}

        hidApplyProveEmpStatus.XDataBind = hidApplyProveEmpStatus.GetBPMBindingString(masterTable);
        rblApplyProveEmpStatusId.XDataBind = rblApplyProveEmpStatusId.GetBPMBindingString(masterTable);
        hidApplyProveEmpStatus.HiddenExpress = string.Format("javascript('ApplyProveEmpStatusChange',{0})", rblApplyProveEmpStatusId.XDataBind);
        Bind(srv);
    }
    private void Bind(FRM056Service srv)
    {
        LoginUser.CoCode = "";

        atcApplyProveEmpNo.DataSource = srv.GetApplyProve(LoginUser.UserID);
        atcApplyProveEmpNo.DataBind();

        //atcApplyProveEmpNo.Items.Insert(0, new ListItem("", ""));//下拉選單起始空

    }

   

    public static string ConvertToTaiwaneseDate(string inputDate)
    {
        if (inputDate.Length != 8)
        {
            throw new ArgumentException("Input date should be in the format 'yyyyMMdd'.");
        }
        int year = int.Parse(inputDate.Substring(0, 4));
        int month = int.Parse(inputDate.Substring(4, 2));
        int day = int.Parse(inputDate.Substring(6, 2));
        int taiwaneseYear = year - 1911;
        string formattedDate = "民國" + taiwaneseYear + "年" + month + "月" + day + "日";
        return formattedDate;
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
    <script src="../../scripts/eForm/eform056.js?20230719005"></script>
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
                    <uc3:uceFormApplyInfoHR ID="uceFormApplyInfoHR" runat="server" DisplayStyle="B" ReadOnly="false"></uc3:uceFormApplyInfoHR>
                    <br />

                    <div class="row TBborder" runat="server" id="div_ApplyProve">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm056_Delegate", "查詢員工工號")%>                           
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <cc1:AutoComplete ID="atcApplyProveEmpNo" TextField="empnamec" ValueField="empno" runat="server" SearchField="empno,empnamec"
                                OnClientSelectedValueChanged="atcApplyProveEmpNoOnChange" Width="166px">
                            </cc1:AutoComplete>
                            </div>
                            <div class="col-6 ContentA AlignL">
                            <span  >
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
                            <%=PageLangs.Get("EForm056_MailNumber", "姓名")%>
                        </div>
                        <div class="col-4 ContentB ">
                            <aspxform:XTextBox ID="txtNAame" runat="server" CssClass="w-100" ReadOnly="true"></aspxform:XTextBox>
                        </div>
                        <div class="col-2 Title bg-gray">	
                            <%=PageLangs.Get("EForm056_ExpressCompany", "出生日期")%>
                        </div>
                        <div class="col-4 ContentB">
                            <aspxform:XLabel ID="XLabel1" runat=server text="民國 ** 年 ** 月 ** 日"></aspxform:XLabel>
                            <aspxform:XTextBox ID="txtBirthDate" runat="server" CssClass="w-100"  ReadOnly="true" ></aspxform:XTextBox>
                        </div>
                    </div>

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm056_MailNumber", "籍貫")%>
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
                            <%=PageLangs.Get("EForm056_MailNumber", "服務單位")%>
                        </div>
                        <div class="col-4 ContentB">
                            <aspxform:XTextBox ID="txtServiceUnit" runat="server" CssClass="w-100" ReadOnly="true"></aspxform:XTextBox>
                        </div>
                        <div class="col-2 Title bg-gray">	
                            <%=PageLangs.Get("EForm056_ExpressCompany", "職稱")%>
                        </div>
                        <div class="col-4 ContentB">
                            <aspxform:XTextBox ID="txtJobTitle" runat="server" CssClass="w-100" ReadOnly="true"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm056_MailNumber", "任職期間")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XTextBox ID="tempStartServiceDate" runat="server" CssClass="w-100" ReadOnly="true" ></aspxform:XTextBox>
                            <aspxform:XTextBox ID="tempQuitdate" runat="server" CssClass="w-100" ReadOnly="true" ></aspxform:XTextBox>
                            <aspxform:XTextBox ID="txtStartServiceDate" runat="server" CssClass="w-100" ReadOnly="true" ></aspxform:XTextBox>

                            <aspxform:XTextBox ID="tempEndServiceDate" runat="server" CssClass="w-100" ReadOnly="true" ></aspxform:XTextBox>
                            <aspxform:XTextBox ID="txtEndServiceDate" runat="server" CssClass="w-100" ReadOnly="true" ></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm056_MailNumber", "用途說明")%>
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
                    <div style="display: none;">
                        <input id="listCount" runat="server" />
                        <table id="tableD1" runat="server" class="w-100">
                            <tbody>
                                <tr>
                                    <th style="background: #f6f6f6;">#</th>
                                    <th style="background: #f6f6f6;">Job</th>
                                    <th style="background: #f6f6f6;">Undertaker</th>
                                    <th style="background: #f6f6f6;">Result</th>
                                    <th style="background: #f6f6f6;">SUser</th>
                                    <th style="background: #f6f6f6;">XUser</th>
                                </tr>
                                <tr>
                                    <td>
                                        <aspxform:XGridLineNo ID="XGridLineNo1" BorderWidth="1" runat="server" Width="100%" TextAlign="Center" BorderStyle="None"></aspxform:XGridLineNo>
                                    </td>
                                    <td>
                                        <aspxform:XTextBox ID="txtJob" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                    </td>
                                    <td>
                                        <aspxform:XTextBox ID="txtUndertaker" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                    </td>
                                    <td>
                                        <aspxform:XTextBox ID="txtResult" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                    </td>
                                    <td>
                                        <aspxform:XTextBox ID="txtSUser" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                    </td>
                                    <td>
                                        <aspxform:XTextBox ID="txtSDatetime" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                    </td>
                                    <td>
                                        <aspxform:XTextBox ID="txtXUser" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                    </td>
                                    <td>
                                        <aspxform:XTextBox ID="txtXDatetime" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                    </td>
                                </tr>
                            </tbody>
                        </table>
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


        TOPCO.FnsReady.push(function () {
            //表單載入後事件
            TOPCO.lockRejectForm();

        });
        validateMsg = {
            txtTopicValue: '<%= PageLangs.Get("eform205_validate_txtTopic","請填寫主旨") %>',

        };

        
    </script>
</body>
</html>
