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

    protected void Page_Load(object sender, EventArgs e)
    {
    
    }

</script>
<!DOCTYPE html>
<html lang="en" xmlns:xform="xmlns:xform">
<head runat="server">
    <title></title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1, maximum-scale=0.5" />
    <link rel="stylesheet" href="../../style/eForm/style.css?20220713001">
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
                    <uc3:uceFormApplyInfoHR id="uceFormApplyInfoHR" runat="server" DisplayStyle="A"></uc3:uceFormApplyInfoHR>
                    <!-- 各表單內容 -->
                    <uc3:ucSelectCoSign id="ucSelectCoSign" runat="server"></uc3:ucSelectCoSign>
                    <uc3:uceFormFileUpload id="uceFormFileUpload" runat="server"></uc3:uceFormFileUpload>
                    <uc3:uceSignHistory id="uceSignHistory" runat="server"></uc3:uceSignHistory>
                    <uc3:uceFormComment id="uceFormComment" runat="server"></uc3:uceFormComment>
                    <div class="col-12">
                        <h2 class="SubTitle"><%=PageLangs.Get("eform123_Desc", "注意事項")%>：
                        </h2>
                        <div id="divA" runat="server">
                            <p class="ListText font-red">
                                <%=PageLangs.Get("eform123_A_Exp1", "1.推薦獎金發放額度與時程：")%>
                            </p>
                            <table class="font-red table-bordered">
                                <tr>
                                    <td rowspan="4">
                                        <%=PageLangs.Get("eform123_tableA_td1", "職等")%>
                                    </td>
                                    <td rowspan="4">
                                        <%=PageLangs.Get("eform123_tableA_td2", "第一次錄用報到")%>
                                    </td>
                                    <td colspan="4"><%=PageLangs.Get("eform123_tableA_td3", "第二次發放(試用考核通過，正式任用)")%></td>
                                </tr>
                                <tr>
                                    <td colspan="4"><%=PageLangs.Get("eform123_tableA_td4", "第三次發放(服務滿一年)(同)")%></td>
                                </tr>
                                <tr>
                                    <td rowspan="2"><%=PageLangs.Get("eform123_tableA_td5", "業務銷售")%></td>
                                    <td colspan="2"><%=PageLangs.Get("eform123_tableA_td6", "工程技術類")%></td>
                                    <td rowspan="2"><%=PageLangs.Get("eform123_tableA_td7", "營運幕僚")%></td>
                                </tr>
                                <tr>
                                    <td><%=PageLangs.Get("eform123_tableA_td8", "環工工程師")%></td>
                                    <td><%=PageLangs.Get("eform123_tableA_td9", "設備工程師")%></td>
                                </tr>
                                <tr>
                                    <td><%=PageLangs.Get("eform123_tableA_td10", "三職等以次(及契約人員)")%></td>
                                    <td rowspan="4">1,000</td>
                                    <td>2,000</td>
                                    <td>3,000</td>
                                    <td>2,000</td>
                                    <td>***</td>
                                </tr>
                                <tr>
                                    <td><%=PageLangs.Get("eform123_tableA_td11", "四(含) ~ 六職")%></td>
                                    <td>4,000</td>
                                    <td>8,000</td>
                                    <td>4,000</td>
                                    <td>2,000</td>
                                </tr>
                                <tr>
                                    <td><%=PageLangs.Get("eform123_tableA_td12", "七(含) ~ 八職")%></td>
                                    <td>8,000</td>
                                    <td>15,000</td>
                                    <td>8,000</td>
                                    <td>6,000</td>
                                </tr>
                                <tr>
                                    <td><%=PageLangs.Get("eform123_tableA_td13", "九職等以上")%></td>
                                    <td>10,000</td>
                                    <td>20,000</td>
                                    <td>10,000</td>
                                    <td>10,000</td>
                                </tr>
                            </table>
                            <p class="ListText font-red">
                                <%=PageLangs.Get("eform123_A_Exp2", "2.推薦獎金以被推薦人到職時之職類及職等核計。")%>
                            </p>
                        </div>
                        <div id="divJ23" runat="server">
                            <p class="ListText font-red">
                                <%=PageLangs.Get("eform123_J23_Exp1", "職類及發放標準")%>
                            </p>
                            <table class="font-red table-bordered">
                                <tr>
                                    <td rowspan="2">
                                        <%=PageLangs.Get("eform123_tableA_td1", "職等")%>
                                    </td>
                                    <td rowspan="2">
                                        <%=PageLangs.Get("eform123_tableJ23_td1", "第一次發放(錄用報到)")%>
                                    </td>
                                    <td colspan="2"><%=PageLangs.Get("eform123_tableA_td3", "第二次發放(試用考核通過，正式任用)")%></td>
                                    <td colspan="2"><%=PageLangs.Get("eform123_tableA_td2", "第三次發放(服務滿一年)")%></td>
                                </tr>
                                <tr>
                                    <td><%=PageLangs.Get("eform123_tableJ23_td3", "工程師")%></td>
                                    <td><%=PageLangs.Get("eform123_tableJ23_td4", "營運幕僚")%></td>
                                    <td><%=PageLangs.Get("eform123_tableJ23_td3", "工程師")%></td>
                                    <td><%=PageLangs.Get("eform123_tableJ23_td4", "營運幕僚")%></td>
                                </tr>
                                <tr>
                                    <td><%=PageLangs.Get("eform123_tableJ23_td5", "一職等")%></td>
                                    <td rowspan="6">2,000</td>
                                    <td>3,000</td>
                                    <td>2,000</td>
                                    <td>5,000</td>
                                    <td>3,000</td>
                                </tr>
                                <tr>
                                    <td><%=PageLangs.Get("eform123_tableJ23_td6", "二職等")%></td>
                                    <td>5,000</td>
                                    <td>2,000</td>
                                    <td>7,000</td>
                                    <td>4,000</td>
                                </tr>
                                <tr>
                                    <td><%=PageLangs.Get("eform123_tableJ23_td17", "三職等")%></td>
                                    <td>7,000</td>
                                    <td>3,000</td>
                                    <td>9,000</td>
                                    <td>5,000</td>
                                </tr>
                                <tr>
                                    <td><%=PageLangs.Get("eform123_tableJ23_td18", "四職等")%></td>
                                    <td>8,000</td>
                                    <td>4,000</td>
                                    <td>10,000</td>
                                    <td>6,000</td>
                                </tr>
                                <tr>
                                    <td><%=PageLangs.Get("eform123_tableJ23_td19", "五職等 ~ 六職等")%></td>
                                    <td>15,000</td>
                                    <td>5,000</td>
                                    <td>15,000</td>
                                    <td>7,000</td>
                                </tr>
                                <tr>
                                    <td><%=PageLangs.Get("eform123_tableJ23_td110", "七職等以上")%></td>
                                    <td>20,000</td>
                                    <td>10,000</td>
                                    <td>20,000</td>
                                    <td>10,000</td>
                                </tr>
                            </table>
                        </div>
                    </div>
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
		TOPCO.FnBeforeDraft = function (data) {
			//暫存前事件
		}

		TOPCO.FnBeforeSubmit = function (data) {
			//送件前事件
		}
		
		TOPCO.FnsReady.push(function () {
			//表單載入後事件
        });
    </script>
    </form>
</body>
</html>
