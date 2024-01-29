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
        var formData = GetFormData<Form038Data>();
        var bpStation = GetBPstation();

        var _procSrv = new ProcessService();
        var groupChairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "GroupChairman"); //集董
        var chairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "Chairman"); //集董

        hfJsonFormData.Value = GetJsonFormData<Form038Data>();
        hfCocode.Value = _tamSrv.LoginUser.CoCode;
        
        lblCocode.XDataBind = lblCocode.GetBPMBindingString(masterTable);
        lblObj_no.XDataBind = lblObj_no.GetBPMBindingString(masterTable);
        lblObj_year.XDataBind = lblObj_year.GetBPMBindingString(masterTable);
        lblObj_ver.XDataBind = lblObj_ver.GetBPMBindingString(masterTable);
        lblT_weight.XDataBind = lblT_weight.GetBPMBindingString(masterTable);
        lblWt_face1.XDataBind = lblWt_face1.GetBPMBindingString(masterTable);
        lblWt_face2.XDataBind = lblWt_face2.GetBPMBindingString(masterTable);
        lblRole_no.XDataBind = lblRole_no.GetBPMBindingString(masterTable);
        uctFuture.XDataBind = uctFuture.GetBPMBindingString(masterTable);
        
        tableD1.SetGridAttr(d1Table);
        lblFace.XDataBind = lblFace.GetBPMBindingString(d1Table);
        lblDoc_seq.XDataBind = lblDoc_seq.GetBPMBindingString(d1Table);
        lblObj_des.XDataBind = lblObj_des.GetBPMBindingString(d1Table);
        lblKPI_no.XDataBind = lblKPI_no.GetBPMBindingString(d1Table);
        lblKPI_des.XDataBind = lblKPI_des.GetBPMBindingString(d1Table);
        lblS_weight.XDataBind = lblS_weight.GetBPMBindingString(d1Table);
        lblStanda_a.XDataBind = lblStanda_a.GetBPMBindingString(d1Table);
        lblStanda_b.XDataBind = lblStanda_b.GetBPMBindingString(d1Table);
        lblStanda_c.XDataBind = lblStanda_c.GetBPMBindingString(d1Table);
        lblPlan_memo.XDataBind = lblPlan_memo.GetBPMBindingString(d1Table);
        lblObj_type.XDataBind = lblObj_type.GetBPMBindingString(d1Table);
        lblCal_type.XDataBind = lblCal_type.GetBPMBindingString(d1Table);

        hfBPStation.Value = GetBPstation();

        uceFormHeader.FormName = PageLangs.Get("eform038_FormName", "目標管理卡");

        PageInit(srv, formData);

        var destinationUserBs = formData.FRM038.DestinationUserB != null ? formData.FRM038.DestinationUserB.Split(';') : new string[] { "" };
        //集團董事長 or 董事長不顯示上呈按紐
        if (formData.FRM038.DestinationUserB != null)
        {
            if (bpStation.Equals("B"))
            {
                if (LoginUser.UserID.Equals(chairman) || LoginUser.UserID.Equals(groupChairman))
                {
                    uceFormApply.HasReportTo = false;
                }
                else
                {
                    uceFormApply.HasReportTo = true;
                }
            }
        }

        if (Request["pid"] == null)
        {
            uceFormComment.Visible = false;
        }
    }
    protected void PageInit(FRM038Service srv, Form038Data formData)
    {
        System.Data.DataTable dtMBOFaceA = srv.GetSentMBOItems(formData.FRM038.TaskID.ToString(), "A");
        rptMBOItemA.DataSource = dtMBOFaceA;
        rptMBOItemA.DataBind();

        System.Data.DataTable dtMBOFaceB = srv.GetSentMBOItems(formData.FRM038.TaskID.ToString(), "B");
        rptMBOItemB.DataSource = dtMBOFaceB;
        rptMBOItemB.DataBind();
    }
</script>
<!DOCTYPE html>
<html lang="en" xmlns:xform="xmlns:xform">
<head runat="server">
    <title></title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1, maximum-scale=0.5" />
    <link rel="stylesheet" href="../../style/eForm/style.css?20230901002">
    <link href="../../style/eForm/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../../style/eForm/all.css">

    <script src="../../scripts/jquery-3.5.1.min.js"></script>
    <script src="../../scripts/eForm/bootstrap.bundle.min.js"></script>
    <script src="../../scripts/eForm/Base.min.js"></script>
    <script src="../../scripts/eForm/eform038.js?20230901001"></script>
    <script src="../../scripts/numeral.min.js"></script>
    <style type="text/css">
        .hidden {
            display: none;
        }

        .planMemo {
            white-space: break-spaces;
        }
        .tdPlanMemo {
            width: 50%;
        }
        .table{
            table-layout: fixed;
        }
        .faceWeight{
            padding-bottom: 5px;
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
                    <uc3:uceFormApplyInfoHR ID="uceFormApplyInfoHR" runat="server" DisplayStyle="D" ReadOnly="true"></uc3:uceFormApplyInfoHR>
                    <div align="left" id="priority"></div>
                    
                    <h2 class="row IconTitle">
                        <div class="col LeftTitle">
                            <a href="#titleFaceA" class="tab_aims"><b class="TitleRcolorLBlue">A <%=PageLangs.Get("eform038_target", "目標")%><aspxform:XLabel ID="lblWt_face1" runat="server" CssClass="faceWeight"></aspxform:XLabel>%</b></a>
                            <a href="#titleFaceB" class="tab_aims"><b class="TitleRcolorOrange">B <%=PageLangs.Get("eform038_behavior", "行為")%><aspxform:XLabel ID="lblWt_face2" runat="server" CssClass="faceWeight"></aspxform:XLabel>%</b></a>
                        </div>
                        <div class="col RightTitle">
                            <a href="#titleFaceP" class="tab_aims"><b class="TitleRcolorRed">P <%=PageLangs.Get("eform038_future_plan", "未來發展計劃")%></b></a>
                        </div>
                    </h2>
                    <h2 class="NoneTitle" id="titleFaceA">
                        <b class="TitleRcolorLBlue">A</b>
                        <span><%=PageLangs.Get("eform038_target_achieve", "目標達成")%></span>
                    </h2>
                    <div class="table-responsive-sm MB15">
                        <asp:Repeater ID="rptMBOItemA" runat="server">
                            <ItemTemplate>
                                <div class="TBContent">
                                    <table class="table table-bordered">
                                        <tr class="bg-min-Lblue">
                                            <td class="tg-0pky" style="width: 7%;"><%=PageLangs.Get("eform038_item", "項目")%></td>
                                            <td class="tg-0pky"><%=PageLangs.Get("eform038_result_resp", "成果責任")%></td>
                                            <td class="tg-0pky">KPI <%=PageLangs.Get("eform038_target", "目標")%></td>
                                            <td class="tg-0pky" style="width: 10%;"><%=PageLangs.Get("eform038_weight", "權重")%></td>
                                        </tr>
                                        <tr class="bg-white">
                                            <td class="tg-0pky bg-Lblue Tb-middle" rowspan="2"><%#Eval("Doc_seq") %></td>
                                            <td align="left" class="tg-0pky"><%#Eval("Obj_des") %></textarea></td>
                                            <td align="left" class="tg-0pky"><%#Eval("KPI_des") %></td>
                                            <td class="tg-0pky Tb-middle" rowspan="2"><span class="font-LBlue FS20"><%#Eval("s_weight") %></span> %</td>
                                        </tr>
                                        <tr>
                                            <td class="tg-0pky" colspan="2">
                                                <table class="table table-bordered">
                                                    <tbody>
                                                        <tr class="bg-Lblue">
                                                            <td class="tg-0pky tdPlanMemo"><%=PageLangs.Get("eform038_titleObjDes", "行動計劃")%></td>
                                                            <td class="tg-0pky" colspan="2"><%=PageLangs.Get("eform038_titleKPI", "評量標準")%></td>
                                                        </tr>
                                                        <tr>
                                                            <td align="left" class="tg-0pky planMemo" rowspan="3"><%#Eval("plan_memo") %></td>
                                                            <td class="tg-0pky bg-min-gray Tb-middle" style="width: 12%;"><%=PageLangs.Get("eform038_titleStanda_A", "挑戰")%>(100)</td>
                                                            <td align="left" class="tg-0pky" style="width: 29%;line-break: anywhere;"><%#Eval("standa_a") %></td>
                                                        </tr>
                                                        <tr>
                                                            <td class="tg-0pky bg-min-gray Tb-middle"><%=PageLangs.Get("eform038_titleStanda_B", "達成")%>(80)</td>
                                                            <td align="left" class="tg-0pky" style="line-break: anywhere;"><%#Eval("standa_b") %></td>
                                                        </tr>
                                                        <tr>
                                                            <td class="tg-0pky bg-min-gray Tb-middle"><%=PageLangs.Get("eform038_titleStanda_C", "切腹")%>(60)</td>
                                                            <td align="left" class="tg-0pky" style="line-break: anywhere;"><%#Eval("standa_c") %></td>
                                                        </tr>
                                                    </tbody>
                                                </table>
                                            </td>
                                        </tr>
                                    </table>
                                </div>
                            </ItemTemplate>
                        </asp:Repeater>
                    </div>
                    <h2 class="NoneTitle" id="titleFaceB">
                        <b class="TitleRcolorOrange">B</b>
                        <span><%=PageLangs.Get("eform038_behavior_perf", "行為表現")%></span>
                    </h2>
                    <div class="table-responsive-sm MB15">
                        <asp:Repeater ID="rptMBOItemB" runat="server">
                            <ItemTemplate>
                                <div class="TBContent">
                                    <table class="table table-bordered">
                                        <tr class="bg-min-Orange">
                                            <td class="tg-0pky" style="width: 7%;"><%=PageLangs.Get("eform038_item", "項目")%></td>
                                            <td class="tg-0pky"><%=PageLangs.Get("eform038_improve_target", "改善目標")%></td>
                                            <td class="tg-0pky"><%=PageLangs.Get("eform038_behavior_perf_target", "行為表現目標")%></td>
                                            <td class="tg-0pky" style="width: 10%;"><%=PageLangs.Get("eform038_weight", "權重")%></td>
                                        </tr>
                                        <tr class="bg-white">
                                            <td class="tg-0pky bg-Orange Tb-middle" rowspan="2"><%#Eval("Doc_seq") %></td>
                                            <td align="left" class="tg-0pky"><%#Eval("Obj_des") %></textarea></td>
                                            <td align="left" class="tg-0pky"><%#Eval("KPI_des") %></td>
                                            <td class="tg-0pky Tb-middle" rowspan="2"><span class="font-orange FS20"><%#Eval("s_weight") %></span> %</td>
                                        </tr>
                                        <tr>
                                            <td class="tg-0pky" colspan="2">
                                                <table class="table table-bordered">
                                                    <tbody>
                                                        <tr class="bg-Orange">
                                                            <td class="tg-0pky tdPlanMemo"><%=PageLangs.Get("eform038_titleObjDes", "行動計劃")%></td>
                                                            <td class="tg-0pky" colspan="2"><%=PageLangs.Get("eform038_titleKPI", "評量標準")%></td>
                                                        </tr>
                                                        <tr>
                                                            <td align="left" class="tg-0pky planMemo" rowspan="3"><%#Eval("plan_memo") %></td>
                                                            <td class="tg-0pky bg-min-gray Tb-middle" style="width: 12%;"><%=PageLangs.Get("eform038_titleStanda_A", "挑戰")%>(100)</td>
                                                            <td align="left" class="tg-0pky" style="width: 29%;line-break: anywhere;"><%#Eval("standa_a") %></td>
                                                        </tr>
                                                        <tr>
                                                            <td class="tg-0pky bg-min-gray Tb-middle"><%=PageLangs.Get("eform038_titleStanda_B", "達成")%>(80)</td>
                                                            <td align="left" class="tg-0pky" style="line-break: anywhere;"><%#Eval("standa_b") %></td>
                                                        </tr>
                                                        <tr>
                                                            <td class="tg-0pky bg-min-gray Tb-middle"><%=PageLangs.Get("eform038_titleStanda_C", "切腹")%>(60)</td>
                                                            <td align="left" class="tg-0pky" style="line-break: anywhere;"><%#Eval("standa_c") %></td>
                                                        </tr>
                                                    </tbody>
                                                </table>
                                            </td>
                                        </tr>
                                    </table>
                                </div>
                            </ItemTemplate>
                        </asp:Repeater>
                    </div>
                    <h2 class="NoneTitle" id="titleFaceP">
                        <b class="TitleRcolorRed">P</b>
                        <span><%=PageLangs.Get("eform038_future_plan", "未來發展計劃")%></span>
                    </h2>
                    <div class="table-responsive-sm MB15">
                        <div class="TBContent">
                            <table class="table table-bordered">
                                <thead>
                                    <tr class="bg-min-Red">
                                        <td class="tg-0pky" style="width: 7%;"><%=PageLangs.Get("eform038_item", "項目")%></td>
                                        <td class="tg-0pky"><%=PageLangs.Get("eform038_review_and_future", "回顧與展望")%></td>
                                    </tr>
                                </thead>
                                <tbody>
                                    <!--項目1-->
                                    <tr class="bg-white">
                                        <td class="tg-0pky bg-Red Tb-middle" rowspan="2"><%=PageLangs.Get("eform038_content", "內容")%></td>
                                        <td class="tg-0pky">
                                            <uc3:ucHtmlText ID="uctFuture" runat="server" />
                                        </td>
                                    </tr>

                                </tbody>
                            </table>
                        </div>
                    </div>

                    <div style="height: 1rem;"></div>
                    <h2 class="CenterTitle font-black"><%=PageLangs.Get("eform038_total_weight", "總百分比")%> : <aspxform:XLabel ID="lblT_weight" runat="server" Font-Size="30px" CssClass="font-red FS30 faceWeight"></aspxform:XLabel> % </h2>
                    <div style="height: 1rem;"></div>
                    <uc3:uceSignHistory ID="uceSignHistory" runat="server"></uc3:uceSignHistory>
                    <uc3:uceFormComment ID="uceFormComment" runat="server"></uc3:uceFormComment>
                    <uc3:ucFlowMetro ID="ucFlowMetro" runat="server"></uc3:ucFlowMetro>
                    <div align="left">
                        <span>■<%=PageLangs.Get("eform038_assist_direction_title", "輔助說明")%></span><br />
                        <span>1. <%=PageLangs.Get("eform038_assist_direction_line_1", "如果您已同意本表單進行歸檔，請按下【同意】按鈕。")%></span><br />
                        <span>2. <%=PageLangs.Get("eform038_assist_direction_line_2", "如果本表單還需上呈給您的主管，請按下【上呈】按鈕，進行上呈。")%></span><br />
                        <span>3. <%=PageLangs.Get("eform038_assist_direction_line_3", "如果表單被退件，請直接修改後，再按【同意】即可重新送出，請勿刪除表單。")%></span>
                    </div>
                    <div style="height: 1rem;"></div>
                    <uc3:uceFormApply ID="uceFormApply" runat="server" IsShowGroupManConfirm="false"></uc3:uceFormApply>
                    <div style="display: none;">
                        <input class="hidden" id="hidFaceACurrentIndex" />
                        <input class="hidden" id="hidFaceBCurrentIndex" />
                        <input class="hidden" id="hfBPStation" runat="server" />
                        <input type="hidden" id="hfJsonFormData" runat="server">
                        <input type="hidden" id="hfCocode" runat="server">
                        <aspxform:XLabel ID="lblCocode" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XLabel>
                        <aspxform:XLabel ID="lblObj_no" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XLabel>
                        <aspxform:XLabel ID="lblObj_year" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XLabel>
                        <aspxform:XLabel ID="lblObj_ver" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XLabel>
                        <aspxform:XLabel ID="lblSupervisor" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XLabel>
                        <aspxform:XLabel ID="lblRole_no" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XLabel>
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
                                        <aspxform:XLabel ID="lblFace" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XLabel>
                                    </td>
                                    <td>
                                        <aspxform:XLabel ID="lblDoc_seq" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XLabel>
                                    </td>
                                    <td>
                                        <aspxform:XLabel ID="lblObj_des" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XLabel>
                                    </td>
                                    <td>
                                        <aspxform:XLabel ID="lblKPI_no" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XLabel>
                                    </td>
                                    <td>
                                        <aspxform:XLabel ID="lblKPI_des" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XLabel>
                                    </td>
                                    <td>
                                        <aspxform:XLabel ID="lblS_weight" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XLabel>
                                    </td>
                                    <td>
                                        <aspxform:XLabel ID="lblStanda_a" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XLabel>
                                    </td>
                                    <td>
                                        <aspxform:XLabel ID="lblStanda_b" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XLabel>
                                    </td>
                                    <td>
                                        <aspxform:XLabel ID="lblStanda_c" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XLabel>
                                    </td>
                                    <td>
                                        <aspxform:XLabel ID="lblPlan_memo" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XLabel>
                                    </td>
                                    <td>
                                        <aspxform:XLabel ID="lblObj_type" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XLabel>
                                    </td>
                                    <td>
                                        <aspxform:XLabel ID="lblCal_type" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XLabel>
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
            TOPCO.FnBeforeSubmit = function (data) {
                //送件前事件
                return approveDoTransaction(data);
            }
            TOPCO.FnsReady.push(function () {
                //表單載入後事件
                var tempData = $("#hfJsonFormData").val();
                var loadedData = Ext.decode(tempData);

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
