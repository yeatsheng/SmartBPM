<%@ Page Language="C#" Inherits="BaseForm" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormApply.ascx" TagName="uceFormApply" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcUsereFormHistory.ascx" TagName="ucUsereFormHistory" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormFileUpload.ascx" TagName="uceFormFileUpload" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcSelectCoSign.ascx" TagName="ucSelectCoSign" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/Loading.ascx" TagName="loading" TagPrefix="uc3" %>
<%@ Register Assembly="XFormDesigner.Framework" Namespace="XFormDesigner.Framework.Web.UI" TagPrefix="aspxform" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormComment.ascx" TagName="uceFormComment" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceSignHistory.ascx" TagName="uceSignHistory" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormApplyInfoHR.ascx" TagName="uceFormApplyInfoHR" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcFlowMetro.ascx" TagName="ucFlowMetro" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormHeader.ascx" TagName="uceFormHeader" TagPrefix="uc3" %>
<%@ Register Assembly="Topco.WebUserControls" Namespace="Topco.WebUserControls.AutoComplete" TagPrefix="cc1" %>
<script runat="server">
    private string cocode;
    protected void Page_Load(object sender, EventArgs e)
    {
        var masterTable = "FRM056";

        var srv = new FRM056Service(_dbSrv);
        uceFormHeader.FormName = PageLangs.Get("eform056_FormName", "服務證明單");
       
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

        var StartServiceDatVal = LoginUser.HireDate;
        var StartServiceDatTW = ConvertToTaiwaneseDate(StartServiceDatVal);
        tempStartServiceDate.Text = StartServiceDatTW + "~現在";//任職期間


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
        txtDescription.XDataBind = txtDescription.GetBPMBindingString(masterTable);


        Bind(srv);
    }
    private void Bind(FRM056Service srv)
    {
        LoginUser.CoCode = "";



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
    <title></title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1, maximum-scale=0.5" />
    <link rel="stylesheet" href="../../style/eForm/style.css?20220608001">
    <link href="../../style/eForm/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../../style/eForm/all.css">

    <script src="../../scripts/jquery-3.5.1.min.js"></script>
    <script src="../../scripts/eForm/bootstrap.bundle.min.js"></script>
    <script src="../../scripts/eForm/Base.min.js?20220624001"></script>
</head>
<body>
    <form runat="server">
        <div class="bpm-form" runat="server">
            <HEADER class="header">
                <uc3:uceFormHeader id="uceFormHeader" runat="server"></uc3:uceFormHeader>
            </HEADER>
            <SECTION class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR id="uceFormApplyInfoHR" runat="server" ReadOnly="true" DisplayStyle="D"></uc3:uceFormApplyInfoHR>
                    <br />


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
                    <!-- 各表單內容 -->
                    <uc3:ucSelectCoSign id="ucSelectCoSign" runat="server" ReadOnly="true"></uc3:ucSelectCoSign>
                    <uc3:uceFormFileUpload id="uceFormFileUpload" runat="server" ReadOnly="true"></uc3:uceFormFileUpload>
                    <uc3:ucUsereFormHistory id="ucUsereFormHistory" runat="server" ReadOnly="true"></uc3:ucUsereFormHistory>
                    <uc3:uceSignHistory id="uceSignHistory" runat="server"></uc3:uceSignHistory>
                    <uc3:uceFormComment id="uceFormComment" runat="server"></uc3:uceFormComment>
                    <uc3:ucFlowMetro id="ucFlowMetro" runat="server"></uc3:ucFlowMetro>
                    <uc3:uceFormApply id="uceFormApply" runat="server"></uc3:uceFormApply>
                </div>
            </SECTION>
            <FOOTER>
            </FOOTER>
            <div>
            </div>
        </div>
        <uc3:loading id="ucLoading" runat="server"></uc3:loading>
        <script type="text/javascript">

		
		TOPCO.FnsReady.push(function () {
			//表單載入後事件
        });
    </script>
    </form>
</body>
</html>
