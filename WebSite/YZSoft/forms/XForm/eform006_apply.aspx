<%@ Page Language="C#" %>

<%@ Register Src="../CommonUILibrary/UceFormHeader.ascx" TagName="uceFormHeader" TagPrefix="uc3" %>
<script runat="server">

    protected void Page_Load(object sender, EventArgs e)
    {
        UceFormHeader1.FormName = "內部通知單";
    }

</script>
<html>
<head runat="server">
    <meta http-equiv="X-UA-Compatible" content="IE=Edge" />
    <title></title>
</head>
<body style="background-color: #ffffff; color: #333333; margin-left: 1px; margin-top: 1px; text-align: center;">
    <div style="margin: 0 auto; width: 626px;">
        <form runat="server">
            <table border="0" cellpadding="0" cellspacing="0" width="626">
                <!-- fwtable fwsrc="表單邊框.png" fwbase="paper_border.gif" fwstyle="Dreamweaver" fwdocid = "742308039" fwnested="0" -->
                <tr>
                    <td valign="top" style="background: url(../images/eform/paper_left_bg.gif);">
                        <img id="paper_left" src="../images/eform/paper_left.gif" width="10" height="5" alt=""
                            style="border: 0px;" />
                    </td>
                    <td rowspan="3" valign="top" class="table_border_1">
                        <!-- EForm Header & LOGO -->
                        <uc3:uceFormHeader ID="UceFormHeader1" runat="server" />
                        <!-- EForm Header & LOGO -->
                        <table cellspacing="0" cellpadding="9" width="600px">
                            <tr>
                                <td align="center" valign="top" class="subtitle" style="height: 42px; width: 612px;">

                                    <table width="95%" border="0" cellspacing="1" cellpadding="5" bgcolor="#CCCCCC"
                                        class="s9lh14ls1" style="line-height: 20px">
                                        <tr bgcolor="#FFFFFF">
                                            <td align="center" width="16%" bgcolor="#f1f1f1">申請人員
                                            </td>
                                            <td align="center" width="34%">
                                                <span id="uceFormApplyInfo_HR1_lblApplyEmpName">林羽</span>
                                                <span id="uceFormApplyInfo_HR1_lblApplyEmpNo_Left">(</span>
                                                <span id="uceFormApplyInfo_HR1_lblApplyEmpNo">04077</span>
                                                <span id="uceFormApplyInfo_HR1_lblApplyEmpNo_Right">)</span>
                                            </td>
                                            <td align="center" width="16%" bgcolor="#f1f1f1">申請單號
                                            </td>
                                            <td align="center" width="34%">
                                                <span id="uceFormApplyInfo_HR1_lblEFormSN"></span></td>
                                        </tr>
                                        <tr id="uceFormApplyInfo_HR1_trEmpInfo3" bgcolor="#FFFFFF">
                                            <td align="center" bgcolor="#f1f1f1">申請部門
                                            </td>
                                            <td align="center">
                                                <span id="uceFormApplyInfo_HR1_lblDeptName">專案系統部</span></td>
                                            <td align="center" bgcolor="#f1f1f1">申請日期
                                            </td>
                                            <td align="center">
                                                <span id="uceFormApplyInfo_HR1_lblApplyDate">2021/11/17</span></td>
                                        </tr>




                                        <tr id="uceFormApplyInfo_HR1_trPriority" bgcolor="#FFFFFF">
                                            <td align="center" colspan="4">
                                                <div align="left">
                                                    <font color="maroon">
                    <img src="../images/eform/form_icon_time2.gif" alt='緊急程度' align="absmiddle"
                        height="33" width="35" />
                    處理優先等級：
                    <select name="uceFormApplyInfo_HR1$ucPriority$DropDownList1" id="uceFormApplyInfo_HR1_ucPriority_DropDownList1" style="width:100px;">
		<option selected="selected" value="0">一般</option>
		<option value="1">緊急</option>

	</select>
                </font>
                                                </div>
                                            </td>
                                        </tr>

                                    </table>
                                </td>
                            </tr>
                            <tr>
                                <td valign="top" align="center" style="width: 612px; height: 93px;">
                                    <div style="text-align: center;">
                                        <table cellspacing="0" cellpadding="5" width="95%" class="s9lh14ls1">
                                            <tr>
                                                <td style="height: 16px;" colspan="2">■ 主旨
                                                    &nbsp; &nbsp;<input name="txtTopic_Name" type="text" maxlength="100" id="txtTopic_Name" title="lblTopic_Title,notnull," style="width: 448px;" /></td>
                                            </tr>
                                            <tr>
                                                <td style="height: 19px;" colspan="2">■ 意見
                                                </td>
                                            </tr>
                                            <tr>
                                                <td colspan="2" style="height: 48px">
                                                    <div style="text-align: center;">
                                                        <textarea name="txtDescContent_Name" rows="2" cols="20" id="txtDescContent_Name" title="lblDescContent_Title,notnull," style="height: 180px; width: 535px;"></textarea>&nbsp;
                                                    </div>
                                                </td>
                                            </tr>
                                        </table>
                                    </div>
                                </td>
                            </tr>
                            <tr>
                                <td valign="top" style="width: 612px">
                                    <table cellspacing="0" cellpadding="5" class="s9lh14ls1">
                                        <tr>
                                            <td>&nbsp;&nbsp;
                                                ■ 會簽人員
                                            </td>
                                            <td>

                                                <table border="0" cellspacing="0" cellpadding="0">
                                                    <tr>
                                                        <td>
                                                            <textarea id="UcSelectCoSign1_macCoSign" title="txtCoSign_Title,notnull," name="UcSelectCoSign1$macCoSign$txt_Text" rows="2" cols="20" id="UcSelectCoSign1_macCoSign_txt_Text" style="display: inline-block; height: 54px; width: 391px; word-break: break-all"></textarea>

                                                            <input type="submit" name="UcSelectCoSign1$btnSing" value="選擇" onclick="return coSignHelper.OpenCoSign('A', 'UcSelectCoSign1_macCoSign','UcSelectCoSign1_cbUserSorting');" id="UcSelectCoSign1_btnSing" />
                                                        </td>
                                                    </tr>

                                                    <tr id="UcSelectCoSign1_trRemarkTitle">
                                                        <td>
                                                            <span id="UcSelectCoSign1_lblRemarkTitle" class="s9lh14ls1" style="color: Maroon;">可直接輸入員工編號或中英文姓名，並於視窗中選擇您欲會簽人員。</span>
                                                        </td>
                                                    </tr>

                                                </table>


                                            </td>
                                        </tr>
                                    </table>
                                </td>
                            </tr>
                            <tr>
                                <td style="width: 612px; text-align: center;">
                                    <table style="border: 0px; width: 95%;">
                                        <tr>
                                            <td style="vertical-align: top; width: 13%;" class="s9lh14ls1">■ 附加檔案
                                            </td>
                                            <td>
                                                <input type="file" name="fup$FileUpload1" id="fup_FileUpload1" class="multi" maxlength="5" denied="不支援【$ext】檔案格式" selected="檔案: $file" duplicate="上傳檔案重覆$file" style="width: 100%;" />
                                                <div id="fup_reptUdp">

                                                    <input type="hidden" name="fup$hfTempForminstid" id="fup_hfTempForminstid" />
                                                    <!-- 編輯模式 -->

                                                    <div style="padding-top: 2px;">
                                                    </div>


                                                </div>



                                            </td>
                                        </tr>
                                    </table>
                                </td>
                            </tr>
                            <tr style="height: 35px;">
                                <td style="width: 612px; padding-left: 22px;">
                                    <table>
                                        <tr>
                                            <td style="vertical-align: top; width: 13%;" class="s9lh14ls1">■ 附加表單
                                            </td>
                                            <td style="padding-left: 4px;">
                                                <table id="UcUsereFormHistory1_acUsereFormHist" class="s9lh14ls1" width="476px" height="22" style="display: inline-block; background-color: White; border-width: 1px; border-style: Solid; border-color: #7F9DB9; margin: 0; border-collapse: collapse;">
                                                    <tr>
                                                        <td style="padding: 0; border-width: 0;">
                                                            <input name="UcUsereFormHistory1$acUsereFormHist$txt_Text" type="text" id="UcUsereFormHistory1_acUsereFormHist_txt_Text" style="background-color: transparent; padding: 0 0 0 1px; border: 0 none; height: 18px; width: 457px;" /><input type="hidden" name="UcUsereFormHistory1$acUsereFormHist$txt_Value" id="UcUsereFormHistory1_acUsereFormHist_txt_Value" /></td>
                                                        <td style="cursor: pointer; padding: 1px 1px 1px 0px; border-width: 0;"><span class="ac-DropDownSpanStyle-Normal" id="span_UcUsereFormHistory1_acUsereFormHist_txt_Text" style="display: block; width: 15px; height: 18px; cursor: pointer;"></span></td>
                                                    </tr>
                                                </table>

                                            </td>
                                        </tr>
                                    </table>
                                </td>
                            </tr>

                            <tr>
                                <td valign="top" class="s10lh14ls1" style="width: 612px; height: 4px;">
                                    <div style="text-align: center;">
                                        ..............................................................................................................
                                    </div>
                                </td>
                            </tr>
                            <tr>
                                <td align="center" class="s9lh14ls1" colspan="3" style="height: 3px; width: 592px;">
                                    <div id="divStatus">
                                        <img alt="" height="7" src="../images/eform/form_icon_bluedot_left.gif" width="92" />
                                        目前狀態：發起
                                        <img alt="" height="7" src="../images/eform/form_icon_bluedot_right.gif" width="92" />
                                        <br />
                                    </div>

                                </td>
                            </tr>
                            <tr>
                                <td valign="top" style="width: 612px; height: 8px;">
                                    <table width="574" border="0" cellspacing="0" cellpadding="5" class="s9lh14ls1">
                                        <tr>
                                            <td style="width: 191px; height: 6px;" align="center">


                                                <script type="text/javascript">
                                                    function setBlock() {
                                                        divBlock.style.display = '';
                                                    }

                                                    function disBlock() {
                                                        divBlock.style.display = 'none';
                                                    }
                                                </script>

                                                <table border="0" cellpadding="5" cellspacing="0" class="s9lh14ls1" height="12" width="574">
                                                    <tr>
                                                        <td style="height: 10px; text-align: center;" colspan="3"></td>
                                                    </tr>
                                                    <tr>
                                                        <td align="center" height="6" width="191">
                                                            <input type="image" name="UceFormApply1$ibtnSend" id="UceFormApply1_ibtnSend" src="../images/eform/form_icon_send.gif" onclick="send();" style="border-width: 0px;" /></td>
                                                        <td align="center" height="6" width="191">
                                                            <input type="image" name="UceFormApply1$ibtnSaveAsTemp" id="UceFormApply1_ibtnSaveAsTemp" src="../images/eform/form_icon_temp.gif" onclick="if(check()){setBlock();return true;}else{return false;};" style="border-width: 0px;" />&nbsp;</td>
                                                        <td align="center" height="6" width="192">
                                                            <input type="image" name="UceFormApply1$ibtnBack" id="UceFormApply1_ibtnBack" src="../images/eform/form_icon_back.gif" onclick="javascript:WebForm_DoPostBackWithOptions(new WebForm_PostBackOptions(&quot;UceFormApply1$ibtnBack&quot;, &quot;&quot;, false, &quot;&quot;, &quot;javascript:location.replace(\'/TopcoEIP/Common/Showbox2.aspx\')&quot;, false, false))" style="border-width: 0px;" /></td>
                                                    </tr>
                                                </table>
                                                <div id="divBlock" style="border-style: solid; border-width: 1px; z-index: 5; position: fixed; opacity: 0.50; top: 0px; left: 0px; background-color: #999; background-position: center; overflow: hidden; filter: Alpha(Opacity=50); width: 100%; height: 100%; display: none;">
                                                    <table style="width: 100%; height: 100%; background-color: Silver; overflow: hidden;">
                                                        <tr height="75%">
                                                            <td>&nbsp;</td>
                                                        </tr>
                                                        <tr height="25%">
                                                            <td valign="middle">
                                                                <table border="0" cellpadding="5" cellspacing="0" style="width: 100%;">
                                                                    <tr style="background-color: White; font-family: 微軟正黑體">
                                                                        <td style="text-align: right !important; width: 45%">
                                                                            <div id="ProgressImage" style="text-align: right;">
                                                                                <img id="oriImages" src="../images/eform/ajax-loader2.gif" alt='資料處理中，請稍候...' />
                                                                            </div>
                                                                        </td>
                                                                        <td valign="middle" style="text-align: left !important; width: 55%">
                                                                            <span id="UceFormApply1_ProcWords" style="color: Blue; font-weight: bold;">資料處理中，請稍候...</span>
                                                                        </td>
                                                                    </tr>
                                                                </table>
                                                            </td>
                                                        </tr>
                                                    </table>
                                                </div>

                                            </td>
                                        </tr>
                                        <tr>
                                            <td style="width: 562px; height: 6px;" align="center" colspan="3"></td>
                                        </tr>
                                    </table>
                                </td>
                            </tr>
                            <tr>
                                <td valign="top" style="width: 612px; height: 50px; background-color: #b9b9b9;">&nbsp;</td>
                            </tr>
                        </table>
                    </td>
                    <td valign="top" style="background: url(../images/eform/paper_right_bg.gif);">
                        <img alt="" id="paper_right" src="../images/eform/paper_right.gif" width="16" height="5" />
                    </td>
                    <td></td>
                </tr>
                <tr>
                    <td valign="top" rowspan="2" style="background: url(../images/eform/paper_left_bg.gif);">&nbsp;</td>
                    <td style="background: url(../images/eform/paper_right_bg.gif);" valign="top" rowspan="2">&nbsp;</td>
                    <td></td>
                </tr>
                <tr>
                    <td></td>
                </tr>
                <tr>
                    <td colspan="3">
                        <img id="paper_bottom" src="../images/eform/paper_bottom.gif" width="626" height="16"
                            alt="" />
                    </td>
                    <td></td>
                </tr>
            </table>
            <br />

            <span id="Msg1" style="display: none;">請填入【主旨】</span>
            <span id="Msg2" style="display: none;">請填入【意見】</span>
            <span id="Msg3" style="display: none;">請填入【會簽人員】</span>

            &nbsp;

          <button type="button" onclick="send();">test</button>
        </form>
    </div>
    <script src="../scripts/jquery-3.5.1.min.js"></script>
    <script>
        function send() {            
            var $target = $('body', parent.document).find('span[role="presentation"]:contains("送審")').closest('a');
            debugger;
            $target.click();
        }
    </script>
</body>
</html>
