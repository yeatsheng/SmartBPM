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
    private string year;
    private string helf;
    private string cocode;
    protected void Page_Load(object sender, EventArgs e)
    {
        var masterTable = "FRM038";
        var d1Table = "FRM038_D1";
        var srv = new FRM038Service(_dbSrv);

        hfJsonFormData.Value = GetJsonFormData<Form038Data>();
        hfCocode.Value = _tamSrv.LoginUser.CoCode;

        txtCocode.XDataBind = txtCocode.GetBPMBindingString(masterTable);
        txtObj_no.XDataBind = txtObj_no.GetBPMBindingString(masterTable);
        txtObj_year.XDataBind = txtObj_year.GetBPMBindingString(masterTable);
        txtObj_ver.XDataBind = txtObj_ver.GetBPMBindingString(masterTable);
        txtSupervisor.XDataBind = txtSupervisor.GetBPMBindingString(masterTable);
        txtT_weight.XDataBind = txtT_weight.GetBPMBindingString(masterTable);
        txtWt_face1.XDataBind = txtWt_face1.GetBPMBindingString(masterTable);
        txtWt_face2.XDataBind = txtWt_face2.GetBPMBindingString(masterTable);
        txtFuture.XDataBind = txtFuture.GetBPMBindingString(masterTable);
        txtRole_no.XDataBind = txtRole_no.GetBPMBindingString(masterTable);

        tableD1.SetGridAttr(d1Table);
        txtFace.XDataBind = txtFace.GetBPMBindingString(d1Table);
        txtObj_des.XDataBind = txtObj_des.GetBPMBindingString(d1Table);
        txtKPI_no.XDataBind = txtKPI_no.GetBPMBindingString(d1Table);
        txtKPI_des.XDataBind = txtKPI_des.GetBPMBindingString(d1Table);
        txtS_weight.XDataBind = txtS_weight.GetBPMBindingString(d1Table);
        txtStanda_a.XDataBind = txtStanda_a.GetBPMBindingString(d1Table);
        txtStanda_b.XDataBind = txtStanda_b.GetBPMBindingString(d1Table);
        txtStanda_c.XDataBind = txtStanda_c.GetBPMBindingString(d1Table);
        txtPlan_memo.XDataBind = txtPlan_memo.GetBPMBindingString(d1Table);
        txtObj_type.XDataBind = txtObj_type.GetBPMBindingString(d1Table);
        txtCal_type.XDataBind = txtCal_type.GetBPMBindingString(d1Table);

        hfBPStation.Value = GetBPstation();

        uceFormHeader.FormName = PageLangs.Get("eform038_FormName", "目標管理卡");
    }
</script>
<!DOCTYPE html>
<html lang="en" xmlns:xform="xmlns:xform">
<head runat="server">
    <title></title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1, maximum-scale=0.5" />
    <link rel="stylesheet" href="../../style/eForm/style.css">
    <link href="../../style/eForm/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../../style/eForm/all.css">

    <script src="../../scripts/jquery-3.5.1.min.js"></script>
    <script src="../../scripts/eForm/bootstrap.bundle.min.js"></script>
    <script src="../../scripts/eForm/Base.min.js"></script>
    <script src="../../scripts/eForm/eform038.js?20230727001"></script>
    <script src="../../scripts/numeral.min.js"></script>
    <style type="text/css">
        .hidden {
            display: none;
        }

    </style>
</head>
<body>
    <form runat="server">
        <div class="bpm-form" runat="server">
            <header class="header">
                <uc3:uceFormHeader ID="uceFormHeader" runat="server"></uc3:uceFormHeader>
            </header>
            <section class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR ID="uceFormApplyInfoHR" runat="server" DisplayStyle="D"></uc3:uceFormApplyInfoHR>
                    <div align="left" id="priority"></div>
                    <%--頁籤--%>
                    <div align="left" class="maintab">
                        <a href="#box_aims" class="tab_aims">
                            <b>A</b><%=PageLangs.Get("eform038_target", "目標")%>70%</a> <a href="#box_mode" class="tab_mode">
                            <b>B</b><%=PageLangs.Get("eform038_behavior", "行為")%>30%</a> <a href="#box_plan" class="tab_plan">
                            <b>P</b><%=PageLangs.Get("eform038_future_plan", "未來發展計劃")%>
                        </a>
                    </div>
                    <div>
                        <h3 align="left">
                            <b>A</b><span><%=PageLangs.Get("eform038_target_achieve", "目標達成")%></span><input type="text" readonly="readonly" id="tbWeight_FaceA" style="width: 50px; padding-left: 4px; color: #cc0000">%<span>(<%=PageLangs.Get("eform038_target", "目標")%>) <%=PageLangs.Get("eform038_default", "預設")%>70%</span>
                        </h3>
                    </div>
                    <div class="row TBborder headerFaceA">
                        <div class="col-1"><span><%=PageLangs.Get("eform038_item", "項目")%></span></div>
                        <div class="col-11">
                            <div class="row TBNOborder">
                                <div class="col-5"><span><%=PageLangs.Get("eform038_result_resp", "成果責任")%></span></div>
                                <div class="col-5"><span>KPI <%=PageLangs.Get("eform038_target", "目標")%></span></div>
                                <div class="col-1"><span><%=PageLangs.Get("eform038_weight", "權重")%></span></div>
                                <div class="col-1"><span>✗</span></div>
                            </div>
                        </div>
                    </div>
                    <div id="mboFaceATable" class="bodyFaceA">
                    </div>
                    <div style="height: 1rem;"></div>
                    <div class="add_aims">
                        <input type="button" name="btnGoalView" value="<%=PageLangs.Get("eform038_preview", "預覽")%>" id="btnGoalView" onclick="saveMBOItem();">
                        <input type="button" name="btnAddGoalItem" value="+<%=PageLangs.Get("eform038_add_item", "新增項目")%>" id="btnAddGoalItem" onclick="addMBOItem('A');">
                    </div>
                    <div style="height: 1rem;"></div>
                    <div>
                        <h3 align="left">
                            <b>B</b><span><%=PageLangs.Get("eform038_behavior_perf", "行為表現")%></span><input type="text" readonly="readonly" id="tbWeight_FaceB" style="width: 50px; padding-left: 4px; color: #cc0000">%<span>(<%=PageLangs.Get("eform038_target", "目標")%>) <%=PageLangs.Get("eform038_default", "預設")%>30%</span>
                        </h3>
                    </div>
                    <div class="row TBborder headerFaceB">
                        <div class="col-1"><span><%=PageLangs.Get("eform038_item", "項目")%></span></div>
                        <div class="col-11">
                            <div class="row TBNOborder">
                                <div class="col-5"><span><%=PageLangs.Get("eform038_improve_target", "改善目標")%></span></div>
                                <div class="col-5"><span><%=PageLangs.Get("eform038_behavior_perf_target", "行為表現目標")%></span></div>
                                <div class="col-1"><span><%=PageLangs.Get("eform038_weight", "權重")%></span></div>
                                <div class="col-1"><span>✗</span></div>
                            </div>
                        </div>
                    </div>
                    <div id="mboFaceBTable" class="bodyFaceB">
                    </div>
                    <div style="height: 1rem;"></div>
                    <div class="add_mode">
                        <input type="button" name="btnActionView" value="<%=PageLangs.Get("eform038_preview", "預覽")%>" id="btnActionView" />
                        <input type="button" name="btnAddActionItem" value="+<%=PageLangs.Get("eform038_add_item", "新增項目")%>" id="btnAddActionItem" onclick="addMBOItem('B');" />
                    </div>
                    <div style="height: 1rem;"></div>
                    <div>
                        <h3 align="left">
                             <b>P</b><span><%=PageLangs.Get("eform038_future_plan", "未來發展計劃")%></span>
                        </h3>
                    </div>
                    <div class="row TBborder">
                        <div class="col-1"><span><%=PageLangs.Get("eform038_item", "項目")%></span></div>
                        <div class="col-11"><span><%=PageLangs.Get("eform038_review_and_future", "回顧與展望")%></span></div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-1"><span><%=PageLangs.Get("eform038_content", "內容")%></span></div>
                        <div class="col-11">
                            <aspxform:XTextBox ID="txtFuture" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100" TextMode="MultiLine"></aspxform:XTextBox></div>
                    </div>
                    <div style="height: 1rem;"></div>
                    <p class="total"><%=PageLangs.Get("eform038_total_weight", "總百分比")%><b><span id="lblTweight">0</span></b>%</p>
                    <div style="height: 1rem;"></div>
                    <uc3:uceSignHistory ID="uceSignHistory" runat="server"></uc3:uceSignHistory>
                    <%--<uc3:uceFormComment ID="uceFormComment" runat="server"></uc3:uceFormComment>--%>
                    <uc3:ucFlowMetro ID="ucFlowMetro" runat="server"></uc3:ucFlowMetro>
                    <uc3:uceFormApply ID="uceFormApply" runat="server" HasSave="True" IsGoToInBoxAfterSave="false"></uc3:uceFormApply>
                    <div style="display: none;">
                        <input class="hidden" id="hidFaceACurrentIndex" />
                        <input class="hidden" id="hidFaceBCurrentIndex" />
                        <input class="hidden" id="hfBPStation" runat="server" />
                        <input type="hidden" id="hfJsonFormData" runat="server">
                        <input type="hidden" id="hfCocode" runat="server">
                        <aspxform:XTextBox ID="txtCocode" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                        <aspxform:XTextBox ID="txtObj_no" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                        <aspxform:XTextBox ID="txtObj_year" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                        <aspxform:XTextBox ID="txtObj_ver" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                        <aspxform:XTextBox ID="txtSupervisor" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                        <aspxform:XTextBox ID="txtT_weight" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                        <aspxform:XTextBox ID="txtWt_face1" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                        <aspxform:XTextBox ID="txtWt_face2" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                        <aspxform:XTextBox ID="txtRole_no" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                        <table id="tableD1" runat="server" class="w-100">
                            <tbody>
                                <tr>
                                    <th style="background: #f6f6f6;">#</th>
                                    <th style="background: #f6f6f6;">構面</th>
                                    <th style="background: #f6f6f6;">改善目標</th>
                                    <th style="background: #f6f6f6;">表現目標</th>
                                    <th style="background: #f6f6f6;">表現目標說明</th>
                                    <th style="background: #f6f6f6;">權重</th>
                                    <th style="background: #f6f6f6;">評量標準(100)</th>
                                    <th style="background: #f6f6f6;">評量標準(80)</th>
                                    <th style="background: #f6f6f6;">評量標準(60)</th>
                                    <th style="background: #f6f6f6;">行動計畫</th>
                                </tr>
                                <tr>
                                    <td>
                                        <aspxform:XGridLineNo ID="XGridLineNo1" BorderWidth="1" runat="server" Width="100%" TextAlign="Center" BorderStyle="None"></aspxform:XGridLineNo>
                                    </td>
                                    <td>
                                        <aspxform:XTextBox ID="txtFace" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                    </td>
                                    <td>
                                        <aspxform:XTextBox ID="txtObj_des" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                    </td>
                                    <td>
                                        <aspxform:XTextBox ID="txtKPI_no" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                    </td>
                                    <td>
                                        <aspxform:XTextBox ID="txtKPI_des" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                    </td>
                                    <td>
                                        <aspxform:XTextBox ID="txtS_weight" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                    </td>
                                    <td>
                                        <aspxform:XTextBox ID="txtStanda_a" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                    </td>
                                    <td>
                                        <aspxform:XTextBox ID="txtStanda_b" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                    </td>
                                    <td>
                                        <aspxform:XTextBox ID="txtStanda_c" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                    </td>
                                    <td>
                                        <aspxform:XTextBox ID="txtPlan_memo" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                    </td>
                                    <td>
                                        <aspxform:XTextBox ID="txtObj_type" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                    </td>
                                    <td>
                                        <aspxform:XTextBox ID="txtCal_type" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                    </td>
                                </tr>
                            </tbody>
                            <tfoot>
                            </tfoot>
                        </table>
                    </div>
                </div>
            </section>
            <footer>
            </footer>
            <div>
                <input type="hidden" id="hfDataPid" runat="server">
            </div>
        </div>
        <uc3:loading ID="ucLoading" runat="server"></uc3:loading>
        <script type="text/javascript">
            TOPCO.FnBeforeDraft = function (data) {
                //暫存前事件
                return tempDoTransaction(data);
            }

            TOPCO.FnBeforeSubmit = function (data) {
                //送件前事件
                return applyDoTransaction(data);
            }
            TOPCO.FnsReady.push(function () {
                $('#hidFaceACurrentIndex').val('1');
                $('#hidFaceBCurrentIndex').val('1');
                //表單載入後事件
                var tempData = $("#hfJsonFormData").val();
                var loadedData = Ext.decode(tempData);
                var existedDbg = TOPCO.ajax('../../Handlers/eForm038.ashx?method=GetSentMBO&cocode=' + loadedData.FRM038.Cocode + '&Obj_no=' + loadedData.FRM038.Obj_no);

                //若已填寫過MBO, 則抓進來當預設項目(重填)
                if (existedDbg.length > 0) {
                    generateMBOItemsByTempData(existedDbg);
                } else {
                    //若有暫存表單資料
                    if (loadedData.FRM038_D1.length > 0) {
                        generateMBOItemsByTempData(loadedData.FRM038_D1);
                    }
                    else {
                        getDefaultMBOItems(loadedData);
                    }
                }
                saveMBOItem();
                sWeightChange();

                if ($('#hfBPStation').val() == 'A') {
                    $('#Custom_Approve_XButton').removeClass('d-none');
                    $('#Custom_Agree_XButton').hide();
                }

            });
            validateMsg = {
                txtKPI_no: '<%= PageLangs.Get("eform038_validate_txtKPI_no","未選擇KPI/行為表現目標") %>',
                txtKPI_des: '<%= PageLangs.Get("eform038_validate_txtKPI_des","未填寫KPI/行為表現目標") %>',
                txtplan_memo: '<%= PageLangs.Get("eform038_validate_txtplan_memo","未填寫行動計劃") %>',
                txts_weight: '<%= PageLangs.Get("eform038_validate_txts_weight","未填寫權重") %>',
                txtstanda_a: '<%= PageLangs.Get("eform038_validate_txtstanda_a","未填寫評量標準-挑戰(100)") %>',
                txtstanda_b: '<%= PageLangs.Get("eform038_validate_txtstanda_b","未填寫評量標準-達成(80)") %>',
                txtstanda_c: '<%= PageLangs.Get("eform038_validate_txtstanda_c","未填寫評量標準-切腹(60)") %>',
                txtweight_faceA: '<%= PageLangs.Get("eform038_validate_txtweight_faceA","目標達成總權重需為70%") %>',
                txtweight_faceB: '<%= PageLangs.Get("eform038_validate_txtweight_faceB","行為表現總權重需為30%") %>',
             };
             CommonMsg = {
                 FaceA:'<%= PageLangs.Get("eform038_faceA","目標達成") %>',
                 FaceB:'<%= PageLangs.Get("eform038_faceB","行為表現") %>',
                 SeqTitle:'<%= PageLangs.Get("eform038_seqTitle","第") %>',
                 SeqUnit:'<%= PageLangs.Get("eform038_seqUnit","項") %>',
                 titleObjDes:'<%= PageLangs.Get("eform038_titleObjDes","行動計畫") %>',
                 titleKPI:'<%= PageLangs.Get("eform038_titleKPI","評量標準") %>',
                 titleStandaA:'<%= PageLangs.Get("eform038_titleStanda_A","挑戰") %>',
                 titleStandaB:'<%= PageLangs.Get("eform038_titleStanda_B","達成") %>',
                 titleStandaC: '<%= PageLangs.Get("eform038_titleStanda_C","切腹") %>',
             };
        </script>
    </form>
</body>
</html>
