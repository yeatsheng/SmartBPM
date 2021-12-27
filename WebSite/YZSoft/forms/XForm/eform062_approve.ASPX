<%@ Page Language="C#" Inherits="BaseForm" %>

<%@ Register TagPrefix="aspxform" Namespace="XFormDesigner.Framework.Web.UI" Assembly="XFormDesigner.Framework" %>
<%@ Register Src="../CommonUILibrary/UceFormHeader.ascx" TagName="uceFormHeader" TagPrefix="uc3" %>
<%@ Register Src="../CommonUILibrary/UceFormApplyInfoHR.ascx" TagName="uceFormApplyInfoHR" TagPrefix="uc3" %>
<%@ Register Src="../CommonUILibrary/UcFlowMetro.ascx" TagName="ucFlowMetro" TagPrefix="uc3" %>
<%@ Register Src="../CommonUILibrary/UceFormApply.ascx" TagName="uceFormApply" TagPrefix="uc3" %>
<%@ Register Src="../CommonUILibrary/UceSignHistory.ascx" TagName="uceSignHis" TagPrefix="uc3" %>
<%@ Register Src="../CommonUILibrary/UceFormComment.ascx" TagName="uceFormComment" TagPrefix="uc3" %>
<script runat="server">
    protected void Page_Load(object sender, EventArgs e)
    {
        var sourceName = "TOPCO_BPM";
        var tableName = "FRM062";

        txtTopic.XDataBind = txtTopic.GetBPMBindingString(sourceName, tableName);
        txtScript.XDataBind = txtScript.GetBPMBindingString(sourceName, tableName);
    }
</script>
<html xmlns:xform="xmlns:xform">
<head runat="server">
    <meta http-equiv="X-UA-Compatible" content="IE=Edge" />
    <title>approve</title>
    <link href="../style/eForm/all_form.css" rel="stylesheet" />
    <link href="../style/eForm/eForm.css" rel="stylesheet" />
    <script src="../scripts/jquery-3.5.1.min.js"></script>
    <script src="../scripts/eForm/Base.min.js"></script>
</head>
<body style="margin-top: 1px; color: #333333; text-align: center; margin-left: 1px; background-color: #ffffff">
    <form runat="server">
        <div style="width: 626px; margin: 0px auto">
            <table cellspacing="0" cellpadding="0" width="626" border="0">
                <!-- fwtable fwsrc="表單邊框.png" fwbase="paper_border.gif" fwstyle="Dreamweaver" fwdocid = "742308039" fwnested="0" -->
                <tbody>
                    <tr>
                        <td style="background: url(../images/eform/paper_left_bg.gif)" valign="top">
                            <img id="paper_left" style="border-top: 0px; border-right: 0px; border-bottom: 0px; border-left: 0px" alt="" src="../images/eform/paper_left.gif" width="10" height="5" />
                        </td>
                        <td class="table_border_1" valign="top" rowspan="3">
                            <!-- EForm Header & LOGO -->
                            <uc3:uceFormHeader ID="uceFormHeader" runat="server" FormName="員工匯款明細"></uc3:uceFormHeader>
                            <!-- EForm Header & LOGO -->
                            <table cellspacing="0" cellpadding="9" width="600">
                                <tbody>
                                    <tr>
                                        <td class="subtitle" style="height: 42px; width: 612px" valign="top" align="center">
                                            <uc3:uceFormApplyInfoHR ID="uceFormApplyInfoHR" runat="server" DisplayStyle="D" ReadOnly="true"></uc3:uceFormApplyInfoHR>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td style="height: 93px; width: 612px" valign="top" align="center">
                                            <div style="text-align: center">
                                                <table class="s9lh14ls1" cellspacing="0" cellpadding="5" width="95%">
                                                    <tbody>
                                                        <tr>
                                                            <td style="height: 16px" colspan="2">■ 主旨 
                                                                <aspxform:XTextBox ID="txtTopic" runat="server" Max="100" BorderColor="#DCDCDC" BorderWidth="1" Width="448"></aspxform:XTextBox>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td style="height: 19px" colspan="2">■ 說明 
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td style="height: 48px" colspan="2">
                                                                <div style="text-align: center">
                                                                    <aspxform:XTextBox ID="txtScript" runat="server" BorderColor="#DCDCDC" BorderWidth="1" Width="535" Height="180" TextMode="MultiLine"></aspxform:XTextBox>
                                                                </div>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td style="height: 19px" colspan="2">■ 原申請表單 
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td style="height: 48px" colspan="2">
                                                                <table xdatasource="DataSource:TOPCO_BPM;TableName:FRM062_AttachForm" dynamicarea="0,1">
                                                                    <tbody>
                                                                        <tr>
                                                                            <td>
                                                                                <aspxform:XHyperLink ID="XHyperLink1" runat="server" Target="_blank" XDataBind="TOPCO_BPM:FRM062_AttachForm.AttachForm"></aspxform:XHyperLink>
                                                                            </td>
                                                                        </tr>
                                                                    </tbody>
                                                                </table>
                                                            </td>
                                                        </tr>
                                                    </tbody>
                                                </table>
                                            </div>
                                        </td>
                                    </tr>
                                    <tr style="height: 35px">
                                        <td style="width: 612px; padding-left: 22px">
                                            <uc3:uceSignHis ID="uceSignHis" runat="server" />
                                        </td>
                                    </tr>
                                    <tr style="height: 35px">
                                        <td style="width: 612px; padding-left: 22px">
                                            <uc3:uceFormComment ID="uceFormComment" runat="server" />
                                        </td>
                                    </tr>
                                    <tr>
                                        <td valign="middle" align="center" height="12">
                                            <span class="s10lh14ls1">..............................................................................................................</span>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td class="s9lh14ls1" style="height: 3px; width: 592px" colspan="3" align="center">
                                            <uc3:ucFlowMetro ID="ucFlowMetro" runat="server" />
                                        </td>
                                    </tr>
                                    <tr>
                                        <td style="height: 8px; width: 612px" valign="top">
                                            <uc3:uceFormApply ID="uceFormApply" runat="server" />
                                        </td>
                                    </tr>
                                    <tr>
                                        <td style="height: 50px; width: 612px; background-color: #b9b9b9" valign="top">&nbsp;</td>
                                    </tr>
                                </tbody>
                            </table>
                        </td>
                        <td style="background: url(../images/eform/paper_right_bg.gif)" valign="top">
                            <img id="paper_right" alt="" src="../images/eform/paper_right.gif" width="16" height="5" />
                        </td>
                        <td></td>
                    </tr>
                    <tr>
                        <td style="background: url(../images/eform/paper_left_bg.gif)" valign="top" rowspan="2">&nbsp;</td>
                        <td style="background: url(../images/eform/paper_right_bg.gif)" valign="top" rowspan="2">&nbsp;</td>
                        <td></td>
                    </tr>
                    <tr>
                        <td></td>
                    </tr>
                    <tr>
                        <td colspan="3">
                            <img id="paper_bottom" alt="" src="../images/eform/paper_bottom.gif" width="626" height="16" />
                        </td>
                        <td></td>
                    </tr>
                </tbody>
            </table>
        </div>
    </form>
</body>
</html>
