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
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcHtmlText.ascx" TagName="ucHtmlText" TagPrefix="uc3" %>
<script runat="server">
    private string cocode;
    protected void Page_Load(object sender, EventArgs e)
    {
        var masterTable = "FRM056";
        var srv = new FRM056Service(_dbSrv);
        uceFormHeader.FormName = PageLangs.Get("eform056_FormName", "服務證明單");
        cocode = LoginUser.CoCode;
        lblApplyProveEmpName.XDataBind = lblApplyProveEmpName.GetBPMBindingString(masterTable);
        txtBirthDate.XDataBind = txtBirthDate.GetBPMBindingString(masterTable);
        txtBirthPlace.XDataBind = txtBirthPlace.GetBPMBindingString(masterTable);
        txtIDCard.XDataBind = txtIDCard.GetBPMBindingString(masterTable);
        //txtServiceUnit.XDataBind = txtServiceUnit.GetBPMBindingString(masterTable);
        lblServiceUnit.XDataBind = lblServiceUnit.GetBPMBindingString(masterTable);
        lblJobTitle.XDataBind = lblJobTitle.GetBPMBindingString(masterTable);
        txtStartServiceDate.XDataBind = txtStartServiceDate.GetBPMBindingString(masterTable);
        uctDescription.XDataBind = uctDescription.GetBPMBindingString(masterTable);
        txtEndServiceDate.XDataBind = txtEndServiceDate.GetBPMBindingString(masterTable);
        hidDestinationUserB.XDataBind = hidDestinationUserB.GetBPMBindingString(masterTable);
        hidStartServiceDate.Express = string.Format("javascript('toTaiwaneseDate',{0})", txtStartServiceDate.XDataBind);
        hidEndServiceDate.Express = string.Format("javascript('toTaiwaneseEDate',{0})", txtEndServiceDate.XDataBind);
    }


    public static string ConvertToTaiwaneseDate(string inputDate)
    {
        int year = int.Parse(inputDate.Substring(0, 4));
        int month = int.Parse(inputDate.Substring(5, 2));
        int day = int.Parse(inputDate.Substring(8, 2));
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
    <script src="../../scripts/eForm/eform056.js?20230728001"></script>
    <style>
        #txtStartServiceDate {
            display: none;
        }
        #txtEndServiceDate {
            display: none;
        }
        #txtBirthDate {
            display: none;
        }
        #txtBirthPlace {
            display: none;
        }
        #txtIDCard {
            display: none;
        }
        
    </style>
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
                            <%=PageLangs.Get("EForm056_NAame", "姓名")%>
                        </div>
                        <div class="col-4 ContentB ">
                            <aspxform:XLabel ID="lblApplyProveEmpName" runat="server" Text=""></aspxform:XLabel>
                        </div>
                        <div class="col-2 Title bg-gray">	
                            <%=PageLangs.Get("EForm056_BirthDate", "出生日期")%>
                        </div>
                        <div class="col-4 ContentB">
                            <aspxform:XLabel ID="XLabel1" runat=server text="民國 ** 年 ** 月 ** 日"></aspxform:XLabel>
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
                            <aspxform:XLabel ID="lblServiceUnit" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-2 Title bg-gray">	
                           <%=PageLangs.Get("EForm056_JobTitle", "職稱")%>
                        </div>
                        <div class="col-4 ContentB">
                            <aspxform:XLabel ID="lblJobTitle" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm056_ServiceDate", "任職期間")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XTextBox ID="hidStartServiceDate" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            <aspxform:XTextBox ID="tempStartServiceDate" runat="server" style='width: 20%' ReadOnly="true" ></aspxform:XTextBox>
                            <aspxform:XTextBox ID="txtStartServiceDate" runat="server" CssClass="w-100" ReadOnly="true" ></aspxform:XTextBox>
                            <aspxform:XTextBox ID="txtEndServiceDate" runat="server" CssClass="w-100" ReadOnly="true"></aspxform:XTextBox>
                            <aspxform:XTextBox ID="tempEndServiceDate" runat="server" CssClass="w-100" ReadOnly="true" ></aspxform:XTextBox>
                        <aspxform:XTextBox ID="hidEndServiceDate" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm056_Description", "用途說明")%>
                        </div>
                        <div class="col-10 ContentB">
                            <uc3:ucHtmlText ID="uctDescription" runat="server" />
                            <%--<aspxform:XTextBox ID="txtDescription" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1" ReadOnly="true"></aspxform:XTextBox>--%>
                        </div>
                    </div>

                    <br />
                    <!-- 各表單內容 -->
                    <uc3:uceFormFileUpload id="uceFormFileUpload" runat="server" ReadOnly="true"></uc3:uceFormFileUpload>
                    <uc3:ucUsereFormHistory id="ucUsereFormHistory" runat="server" ReadOnly="true"></uc3:ucUsereFormHistory>
                    <uc3:uceSignHistory id="uceSignHistory" runat="server"></uc3:uceSignHistory>
                    <uc3:uceFormComment id="uceFormComment" runat="server"></uc3:uceFormComment>
                    <uc3:ucFlowMetro id="ucFlowMetro" runat="server"></uc3:ucFlowMetro>
                    <uc3:uceFormApply id="uceFormApply" runat="server"></uc3:uceFormApply>
                </div>
                <div Style="display: none">
                    <aspxform:XTextBox ID="hidDestinationUserB" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
            </SECTION>
            <FOOTER>
            </FOOTER>
            <div>
            </div>
        </div>
        <uc3:loading id="ucLoading" runat="server"></uc3:loading>
        <script type="text/javascript">
            TOPCO.FnBeforeDraft = function (data) {
                return approveDoTransaction(data);
            }

            TOPCO.FnBeforeSubmit = function (data) {
                return approveDoTransaction(data);
            }
		
		    TOPCO.FnsReady.push(function () {
			    //表單載入後事件
            });
        </script>
    </form>
</body>
</html>
