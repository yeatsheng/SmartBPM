<%@ Page Language="C#" Inherits="BaseForm" %>

<%@ Register Assembly="XFormDesigner.Framework" Namespace="XFormDesigner.Framework.Web.UI" TagPrefix="aspxform" %>
<%@ Register Src="../CommonUILibrary/UceFormHeader.ascx" TagName="uceFormHeader" TagPrefix="uc3" %>
<%@ Register Src="../CommonUILibrary/UceFormApplyInfoHR.ascx" TagName="uceFormApplyInfoHR" TagPrefix="uc3" %>
<%@ Register Src="../CommonUILibrary/UcSelectCoSign.ascx" TagName="ucSelectCoSign" TagPrefix="uc3" %>
<%@ Register Src="../CommonUILibrary/ucUsereFormHistory.ascx" TagName="ucUsereFormHistory" TagPrefix="uc3" %>
<script runat="server">

    protected void Page_Load(object sender, EventArgs e)
    {
        var sourceName = "TOPCO_BPM";
        var tableName = "FRM006";

        txtTopic.XDataBind = txtTopic.GetBPMBindingString(sourceName, tableName);
        txtDescContent.XDataBind = txtDescContent.GetBPMBindingString(sourceName, tableName);
    }

</script>
<script src="../scripts/jquery-3.5.1.min.js"></script>
<script>
    function send() {
        window.frameElement.containerPanel.ownerCt.ownerCt.post(window.frameElement.containerPanel.ownerCt.ownerCt.toolbar.items.items[0].link);
    }
    $(document).ready(function (e) {
        agent.on({
            ready: function () {
                //debugger;
            }
        });
    });

</script>
<html>
<head runat="server">
    <meta http-equiv="X-UA-Compatible" content="IE=Edge" />
    <title></title>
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
                            <uc3:uceFormHeader ID="uceFormHeader" runat="server" FormName="內部通知單"></uc3:uceFormHeader>
                            <!-- EForm Header & LOGO -->
                            <table cellspacing="0" cellpadding="9" width="600">
                                <tbody>
                                    <tr>
                                        <td class="subtitle" style="height: 42px; width: 612px" valign="top" align="center">
                                            <uc3:uceFormApplyInfoHR ID="uceFormApplyInfoHR" runat="server" DisplayStyle="D"></uc3:uceFormApplyInfoHR>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td style="height: 93px; width: 612px" valign="top" align="center">
                                            <div style="text-align: center">
                                                <table class="s9lh14ls1" cellspacing="0" cellpadding="5" width="95%">
                                                    <tbody>
                                                        <tr>
                                                            <td style="height: 16px" colspan="2">■ 主旨 
                                                                <aspxform:XTextBox ID="txtTopic" runat="server" Max="100" BorderColor="#DCDCDC" BorderWidth="1" Width="448" XDataBind="TOPCO_BPM:FRM006.Topic"></aspxform:XTextBox>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td style="height: 19px" colspan="2">■ 意見 
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td style="height: 48px" colspan="2">
                                                                <div style="text-align: center">
                                                                    <aspxform:XTextBox ID="txtDescContent" runat="server" BorderColor="#DCDCDC" BorderWidth="1" Width="535" Height="180" TextMode="MultiLine" XDataBind="TOPCO_BPM:FRM006.DescContent"></aspxform:XTextBox>
                                                                </div>
                                                            </td>
                                                        </tr>
                                                    </tbody>
                                                </table>
                                            </div>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td style="width: 612px" valign="top">
                                            <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server" />
                                        </td>
                                    </tr>
                                    <tr>
                                        <td style="width: 612px; text-align: center">
                                            <table style="border-top: 0px; border-right: 0px; width: 95%; border-bottom: 0px; border-left: 0px">
                                                <tbody>
                                                    <tr>
                                                        <td class="s9lh14ls1" style="width: 13%; vertical-align: top">■ 附加檔案 
                                                        </td>
                                                        <td>
                                                            <input id="fup_FileUpload1" class="multi" style="width: 100%" maxlength="5" type="file" name="fup$FileUpload1" denied="不支援【$ext】檔案格式" selected="檔案: $file" duplicate="上傳檔案重覆$file" />
                                                            <div id="fup_reptUdp">
                                                                <input id="fup_hfTempForminstid" type="hidden" name="fup$hfTempForminstid" />
                                                                <!-- 編輯模式 -->
                                                                <div style="padding-top: 2px">
                                                                </div>
                                                            </div>
                                                        </td>
                                                    </tr>
                                                </tbody>
                                            </table>
                                        </td>
                                    </tr>
                                    <tr style="height: 35px">
                                        <td style="width: 612px; padding-left: 22px">
                                            <uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server" />                                            
                                        </td>
                                    </tr>
                                    <tr>
                                        <td class="s10lh14ls1" style="height: 4px; width: 612px" valign="top">
                                            <div style="text-align: center">
                                                .............................................................................................................. 
                                            </div>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td class="s9lh14ls1" style="height: 3px; width: 592px" colspan="3" align="center">
                                            <div id="divStatus">
                                                <img alt="" src="../images/eform/form_icon_bluedot_left.gif" width="92" height="7" />
                                                目前狀態：發起
                                                <img alt="" src="../images/eform/form_icon_bluedot_right.gif" width="92" height="7" />
                                                <br />
                                            </div>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td style="height: 8px; width: 612px" valign="top">
                                            <table class="s9lh14ls1" cellspacing="0" cellpadding="5" width="574" border="0">
                                                <tbody>
                                                    <tr>
                                                        <td style="height: 6px; width: 191px" align="center">
                                                            <script type="text/javascript">
                                                                function setBlock() {
                                                                    divBlock.style.display = '';
                                                                }

                                                                function disBlock() {
                                                                    divBlock.style.display = 'none';
                                                                }
                                                            </script>
                                                            <table class="s9lh14ls1" height="12" cellspacing="0" cellpadding="5" width="574" border="0">
                                                                <tbody>
                                                                    <tr>
                                                                        <td style="height: 10px; text-align: center" colspan="3"></td>
                                                                    </tr>
                                                                    <tr>
                                                                        <td height="6" width="191" align="center">
                                                                            <button type="button" onclick="send();">test</button>
                                                                            <input onclick="send();" id="UceFormApply1_ibtnSend" style="border-left-width: 0px; border-right-width: 0px; border-bottom-width: 0px; border-top-width: 0px" src="../images/eform/form_icon_send.gif" type="image" name="UceFormApply1$ibtnSend" />
                                                                        </td>
                                                                        <td height="6" width="191" align="center">
                                                                            <input onclick="if(check()){setBlock();return true;}else{return false;};" id="UceFormApply1_ibtnSaveAsTemp" style="border-left-width: 0px; border-right-width: 0px; border-bottom-width: 0px; border-top-width: 0px" src="../images/eform/form_icon_temp.gif" type="image" name="UceFormApply1$ibtnSaveAsTemp" />&nbsp;</td>
                                                                        <td height="6" width="192" align="center">
                                                                            <input onclick="javascript:WebForm_DoPostBackWithOptions(new WebForm_PostBackOptions(&quot;UceFormApply1$ibtnBack&quot;, &quot;&quot;, false, &quot;&quot;, &quot;javascript:location.replace(\'/TopcoEIP/Common/Showbox2.aspx\')&quot;, false, false))" id="UceFormApply1_ibtnBack" style="border-left-width: 0px; border-right-width: 0px; border-bottom-width: 0px; border-top-width: 0px" src="../images/eform/form_icon_back.gif" type="image" name="UceFormApply1$ibtnBack" /></td>
                                                                    </tr>
                                                                </tbody>
                                                            </table>
                                                            <div id="divBlock" style="overflow: hidden; border-top: 1px solid; height: 100%; border-right: 1px solid; width: 100%; border-bottom: 1px solid; position: fixed; background-position: center 50%; left: 0px; filter: Alpha(Opacity=50); border-left: 1px solid; z-index: 5; display: none; top: 0px; background-color: #999; opacity: 0.50">
                                                                <table style="overflow: hidden; height: 100%; width: 100%; background-color: silver">
                                                                    <tbody>
                                                                        <tr height="75%">
                                                                            <td>&nbsp;</td>
                                                                        </tr>
                                                                        <tr height="25%">
                                                                            <td valign="middle">
                                                                                <table style="width: 100%" cellspacing="0" cellpadding="5" border="0">
                                                                                    <tbody>
                                                                                        <tr style="font-family: 微軟正黑體; background-color: white">
                                                                                            <td style="width: 45%; text-align: right !important">
                                                                                                <div id="ProgressImage" style="text-align: right">
                                                                                                    <img id="oriImages" alt="資料處理中，請稍候..." src="../images/eform/ajax-loader2.gif" />
                                                                                                </div>
                                                                                            </td>
                                                                                            <td style="width: 55%; text-align: left !important" valign="middle">
                                                                                                <span id="UceFormApply1_ProcWords" style="font-weight: bold; color: blue">資料處理中，請稍候...</span>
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
                                                    <tr>
                                                        <td style="height: 6px; width: 562px" colspan="3" align="center"></td>
                                                    </tr>
                                                </tbody>
                                            </table>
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
            <br />
            <span id="Msg1" style="display: none">請填入【主旨】</span> <span id="Msg2" style="display: none">請填入【意見】</span> <span id="Msg3" style="display: none">請填入【會簽人員】</span> &nbsp;
        </div>
    </form>
</body>
</html>
