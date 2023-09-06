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

        hfJsonFormData.Value = GetJsonFormData<Form038Data>();
        hfCocode.Value = _tamSrv.LoginUser.CoCode;

        txtCocode.XDataBind = txtCocode.GetBPMBindingString(masterTable);
        txtObj_no.XDataBind = txtObj_no.GetBPMBindingString(masterTable);
        txtObj_year.XDataBind = txtObj_year.GetBPMBindingString(masterTable);
        txtObj_ver.XDataBind = txtObj_ver.GetBPMBindingString(masterTable);
        txtSupervisor.XDataBind = txtSupervisor.GetBPMBindingString(masterTable);
        txtT_weight.XDataBind = txtT_weight.GetBPMBindingString(masterTable);
        lblWt_face1.XDataBind = lblWt_face1.GetBPMBindingString(masterTable);
        lblWt_face2.XDataBind = lblWt_face2.GetBPMBindingString(masterTable);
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
        hfWTFace1.Value = formData.FRM038.Wt_face1.ToString("F0");
        hfWTFace2.Value = formData.FRM038.Wt_face2.ToString("F0");
        titleFaceAWeight.InnerHtml = formData.FRM038.Wt_face1.ToString("F0");
        titleFaceBWeight.InnerHtml = formData.FRM038.Wt_face2.ToString("F0");

        uceFormHeader.FormName = PageLangs.Get("eform038_FormName", "目標管理卡");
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
                    <uc3:uceFormApplyInfoHR ID="uceFormApplyInfoHR" runat="server" DisplayStyle="D"></uc3:uceFormApplyInfoHR>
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

                    <!-----目標達成------>
                    <h2 class="NoneTitle" id="titleFaceA">
                        <b class="TitleRcolorLBlue">A</b>
                        <span><%=PageLangs.Get("eform038_target_achieve", "目標達成")%></span><input class="TitleInput" id="tbWeight_FaceA" type="text" value="0" maxlength="2" readonly="readonly">%
                        <span>/</span>
                        <span id="titleFaceAWeight" runat="server"></span>
                        <span>%</span>
                    </h2>
                    <div class="table-responsive-sm MB15" id="mboFaceATable"></div>

                    <div class="row">
                        <div class="col-12">
                            <div class="Btns">
                                <%--<button class="Bbtn" type="button" id="btnAll" class="btn" onclick="btnAppendSignsClick(this);">
                                   <%=PageLangs.Get("eform038_preview", "預覽")%>
                                   <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor" class="bi bi-eye" viewBox="0 0 16 16">
                                    <path d="M16 8s-3-5.5-8-5.5S0 8 0 8s3 5.5 8 5.5S16 8 16 8zM1.173 8a13.133 13.133 0 0 1 1.66-2.043C4.12 4.668 5.88 3.5 8 3.5c2.12 0 3.879 1.168 5.168 2.457A13.133 13.133 0 0 1 14.828 8c-.058.087-.122.183-.195.288-.335.48-.83 1.12-1.465 1.755C11.879 11.332 10.119 12.5 8 12.5c-2.12 0-3.879-1.168-5.168-2.457A13.134 13.134 0 0 1 1.172 8z"/>
                                    <path d="M8 5.5a2.5 2.5 0 1 0 0 5 2.5 2.5 0 0 0 0-5zM4.5 8a3.5 3.5 0 1 1 7 0 3.5 3.5 0 0 1-7 0z"/>
                                  </svg>
                             </button>--%>
                                <button class="Bbtn" type="button" id="btnAddFaceA" class="btn" onclick="addMBOItem('A');">
                                    <%=PageLangs.Get("eform038_add_item", "新增項目")%>
                                    <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor" class="bi bi-plus" viewBox="0 0 16 16">
                                        <path d="M8 4a.5.5 0 0 1 .5.5v3h3a.5.5 0 0 1 0 1h-3v3a.5.5 0 0 1-1 0v-3h-3a.5.5 0 0 1 0-1h3v-3A.5.5 0 0 1 8 4z" />
                                    </svg>
                                </button>
                            </div>
                        </div>
                    </div>

                    <!-----行為表現------>
                    <h2 class="NoneTitle" id="titleFaceB">
                        <b class="TitleRcolorOrange">B</b>
                        <span><%=PageLangs.Get("eform038_behavior_perf", "行為表現")%></span><input class="TitleInput" id="tbWeight_FaceB" type="text" value="0" maxlength="2" readonly="readonly">%
                        <span>/</span>
                        <span id="titleFaceBWeight" runat="server"></span>
                        <span>%</span>
                    </h2>

                    <div class="table-responsive-sm MB15" id="mboFaceBTable"></div>
                    <div class="row">
                        <div class="col-12">
                            <div class="Btns">
                                <%--<button class="Obtn" type="button" id="btnAll" class="btn" onclick="btnAppendSignsClick(this);">
                                  <%=PageLangs.Get("eform038_preview", "預覽")%>
                                  <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor" class="bi bi-eye" viewBox="0 0 16 16">
                                   <path d="M16 8s-3-5.5-8-5.5S0 8 0 8s3 5.5 8 5.5S16 8 16 8zM1.173 8a13.133 13.133 0 0 1 1.66-2.043C4.12 4.668 5.88 3.5 8 3.5c2.12 0 3.879 1.168 5.168 2.457A13.133 13.133 0 0 1 14.828 8c-.058.087-.122.183-.195.288-.335.48-.83 1.12-1.465 1.755C11.879 11.332 10.119 12.5 8 12.5c-2.12 0-3.879-1.168-5.168-2.457A13.134 13.134 0 0 1 1.172 8z"/>
                                   <path d="M8 5.5a2.5 2.5 0 1 0 0 5 2.5 2.5 0 0 0 0-5zM4.5 8a3.5 3.5 0 1 1 7 0 3.5 3.5 0 0 1-7 0z"/>
                                 </svg>
                            </button>--%>
                                <button class="Obtn" type="button" id="btnAddFaceB" class="btn" onclick="addMBOItem('B');">
                                    <%=PageLangs.Get("eform038_add_item", "新增項目")%>
                                    <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor" class="bi bi-plus" viewBox="0 0 16 16">
                                        <path d="M8 4a.5.5 0 0 1 .5.5v3h3a.5.5 0 0 1 0 1h-3v3a.5.5 0 0 1-1 0v-3h-3a.5.5 0 0 1 0-1h3v-3A.5.5 0 0 1 8 4z" />
                                    </svg>
                                </button>
                            </div>
                        </div>
                    </div>

                    <!-----未來發展計劃------>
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
                                        <td class="tg-0pky"><aspxform:XTextBox ID="txtFuture" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100" Rows="10" TextMode="MultiLine"></aspxform:XTextBox></td>
                                    </tr>

                                </tbody>
                            </table>
                        </div>
                    </div>
                    <h2 class="CenterTitle font-black"><%=PageLangs.Get("eform038_total_weight", "總百分比")%> : <span id="lblTweight" class="font-red FS30">0</span> % </h2>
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
                        <input type="hidden" id="hfWTFace1" runat="server">
                        <input type="hidden" id="hfWTFace2" runat="server">
                        <aspxform:XTextBox ID="txtCocode" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                        <aspxform:XTextBox ID="txtObj_no" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                        <aspxform:XTextBox ID="txtObj_year" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                        <aspxform:XTextBox ID="txtObj_ver" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                        <aspxform:XTextBox ID="txtSupervisor" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                        <aspxform:XTextBox ID="txtT_weight" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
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
                txtObj_des_A: '<%= PageLangs.Get("eform038_validate_txtObj_des_A","未填寫成果責任") %>',
                txtObj_des_B: '<%= PageLangs.Get("eform038_validate_txtObj_des_B","未填寫改善目標") %>',
                txtKPI_no: '<%= PageLangs.Get("eform038_validate_txtKPI_no","未選擇KPI目標") %>',
                txtKPI_des_A: '<%= PageLangs.Get("eform038_validate_txtKPI_des_A","未填寫KPI目標") %>',
                txtKPI_des_B: '<%= PageLangs.Get("eform038_validate_txtKPI_des_B","未填寫行為表現目標") %>',
                txtplan_memo: '<%= PageLangs.Get("eform038_validate_txtplan_memo","未填寫行動計劃") %>',
                txts_weight: '<%= PageLangs.Get("eform038_validate_txts_weight","未填寫權重") %>',
                txtstanda_a: '<%= PageLangs.Get("eform038_validate_txtstanda_a","未填寫評量標準-挑戰(100)") %>',
                txtstanda_b: '<%= PageLangs.Get("eform038_validate_txtstanda_b","未填寫評量標準-達成(80)") %>',
                txtstanda_c: '<%= PageLangs.Get("eform038_validate_txtstanda_c","未填寫評量標準-切腹(60)") %>',
                txtweight_faceA: '<%= PageLangs.Get("eform038_validate_txtweight_faceA","目標達成總權重需為") %>',
                txtweight_faceB: '<%= PageLangs.Get("eform038_validate_txtweight_faceB","行為表現總權重需為") %>',
                txtfuture: '<%= PageLangs.Get("eform038_validate_txtfuture","未填寫未來發展計劃") %>',
                checkLengthObj_des_A: '<%= PageLangs.Get("eform038_checkLength_Obj_des","成果責任字數超出上限") %>',
                checkLengthObj_des_B: '<%= PageLangs.Get("eform038_checkLength_Obj_des","改善目標字數超出上限") %>',
                checkLengthKPI_des_A: '<%= PageLangs.Get("eform038_checkLength_KPI_des","KPI目標字數超出上限") %>',
                checkLengthKPI_des_B: '<%= PageLangs.Get("eform038_checkLength_KPI_des","行為表現目標字數超出上限") %>',
                checkLengthplan_memo: '<%= PageLangs.Get("eform038_checkLength_plan_memo","行動計劃字數超出上限") %>',
                checkLengthstanda_a: '<%= PageLangs.Get("eform038_checkLength_standa_a","評量標準-挑戰(100)字數超出上限") %>',
                checkLengthstanda_b: '<%= PageLangs.Get("eform038_checkLength_standa_b","評量標準-達成(80)字數超出上限") %>',
                checkLengthstanda_c: '<%= PageLangs.Get("eform038_checkLength_standa_c","評量標準-切腹(60)字數超出上限") %>',
                checkLengthfuture: '<%= PageLangs.Get("eform038_checkLength_future","未來發展計劃字數超出上限") %>',
                wordsCountLimit: '<%= PageLangs.Get("eform038_words_count_limit","字數上限:") %>',
             };
             CommonMsg = {
                 FaceA:'<%= PageLangs.Get("eform038_faceA","目標達成") %>',
                 FaceB:'<%= PageLangs.Get("eform038_faceB","行為表現") %>',
                 SeqTitle:'<%= PageLangs.Get("eform038_seqTitle","第") %>',
                 SeqUnit:'<%= PageLangs.Get("eform038_seqUnit","項") %>',
                 titlePlanMemo:'<%= PageLangs.Get("eform038_titlePlanMemo","行動計畫") %>',
                 titleKPI:'<%= PageLangs.Get("eform038_titleKPI","評量標準") %>',
                 titleStandaA:'<%= PageLangs.Get("eform038_titleStanda_A","挑戰") %>',
                 titleStandaB:'<%= PageLangs.Get("eform038_titleStanda_B","達成") %>',
                 titleStandaC: '<%= PageLangs.Get("eform038_titleStanda_C","切腹") %>',
                 titleObjDes_A: '<%= PageLangs.Get("eform038_titleObjDes_A","成果責任") %>',
                 titleObjDes_B: '<%= PageLangs.Get("eform038_titleObjDes_B","改善目標") %>',
                 titleKPIDes_A: '<%= PageLangs.Get("eform038_titleKPIDes_A","KPI目標") %>',
                 titleKPIDes_B: '<%= PageLangs.Get("eform038_titleKPIDes_B","行為表現目標") %>',
                 titleItem: '<%= PageLangs.Get("eform038_item","項目") %>',
                 titleSweight: '<%= PageLangs.Get("eform038_sweight","權重") %>',
                 titleStatus: '<%= PageLangs.Get("eform038_status","狀態") %>',
             };
        </script>
    </form>
</body>
</html>
