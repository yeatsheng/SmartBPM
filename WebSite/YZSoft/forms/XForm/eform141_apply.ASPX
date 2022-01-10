<%@ Page Language="C#" Inherits="BaseForm" %>

<%@ Register TagPrefix="aspxform" Namespace="XFormDesigner.Framework.Web.UI" Assembly="XFormDesigner.Framework" %>
<%@ Register Src="../CommonUILibrary/UceFormHeader.ascx" TagName="uceFormHeader" TagPrefix="uc3" %>
<%@ Register Src="../CommonUILibrary/UceFormApplyInfoHR.ascx" TagName="uceFormApplyInfoHR" TagPrefix="uc3" %>
<%@ Register Src="../CommonUILibrary/eform141/UceFormQuitEmpInfo.ascx" TagName="uceFormQuitEmpInfo" TagPrefix="uc3" %>
<%@ Register Src="../CommonUILibrary/eform141/UceFormHandler.ascx" TagName="uceFormHandler" TagPrefix="uc3" %>
<script runat="server">
    protected void Page_Load(object sender, EventArgs e)
    {
        var sourceName = "TOPCO_BPM";
        var tableName = "FRM141";
    }
</script>
<html xmlns:xform="xmlns:xform">
<head runat="server">
    <meta http-equiv="X-UA-Compatible" content="IE=Edge" />
    <title>apply</title>
    <link href="../style/eForm/all_form.css" rel="stylesheet" />
    <link href="../style/eForm/eForm.css" rel="stylesheet" />
    <script src="../scripts/jquery-3.5.1.min.js"></script>
    <script src="../scripts/eForm/CommonUILibrary/fullDiv.js"></script>
    <script src="../scripts/eForm/CommonUILibrary/ucDynamicControls.js"></script>
    <script src="../scripts/eForm/Base.min.js"></script>
</head>
<body style="margin-top: 1px; color: #333333; text-align: center; margin-left: 1px; background-color: #ffffff">
    <form runat="server">
        <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
        <asp:UpdatePanel ID="UpdatePanel1" runat="server">
            <ContentTemplate>
                <div style="width: 626px; margin: 0px auto">
                    <table cellspacing="0" cellpadding="0" width="626" border="0">
                        <tbody>
                            <tr>
                                <td style="background: url(../images/eform/paper_left_bg.gif)" valign="top">
                                    <img id="paper_left" style="border-top: 0px; border-right: 0px; border-bottom: 0px; border-left: 0px" alt="" src="../images/eform/paper_left.gif" width="10" height="5" />
                                </td>
                                <td class="table_border_1" valign="top" rowspan="3">
                                    <!-- EForm Header & LOGO -->
                                    <uc3:uceFormHeader ID="uceFormHeader" runat="server" FormName="Â÷Â¾¤âÄòªí"></uc3:uceFormHeader>
                                    <!-- EForm Header & LOGO -->
                                    <table cellspacing="0" cellpadding="9" width="600">
                                        <tbody>
                                            <tr>
                                                <td class="subtitle" style="height: 42px; width: 612px" valign="top" align="center">
                                                    <uc3:uceFormApplyInfoHR ID="uceFormApplyInfoHR" runat="server" DisplayStyle="D"></uc3:uceFormApplyInfoHR>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td valign="middle" align="center">
                                                    <div align="center">
                                                        <uc3:uceFormQuitEmpInfo runat="server" ID="uceFormQuitEmpInfo"></uc3:uceFormQuitEmpInfo>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td valign="top" align="center">
                                                    <uc3:uceFormHandler runat="server" ID="uceFormHandler" VisibleType="Show" />
                                                </td>
                                            </tr>
                                            <tr>
                                                <td style="width: 612px; text-align: center"></td>
                                            </tr>
                                            <tr style="height: 35px">
                                                <td style="width: 612px; padding-left: 22px"></td>
                                            </tr>
                                            <tr>
                                                <td valign="middle" align="center" height="12">
                                                    <span class="s10lh14ls1">..............................................................................................................</span>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td class="s9lh14ls1" style="height: 3px; width: 592px" colspan="3" align="center"></td>
                                            </tr>
                                            <tr>
                                                <td style="height: 8px; width: 612px" valign="top"></td>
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
            </ContentTemplate>
        </asp:UpdatePanel>
    </form>
    <script type="text/javascript">
        FnsAfterSaveDraft.push(function (params, success, fail) {
            debugger;
        });

        FnsAfterSubmit.push(function (event, params) {
            debugger;
        });
    </script>
</body>
</html>
