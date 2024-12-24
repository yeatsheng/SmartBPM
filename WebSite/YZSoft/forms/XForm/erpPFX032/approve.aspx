<%@ Page Language="C#" Inherits="BaseForm" %>

<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormApply.ascx" TagName="uceFormApply" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcUsereFormHistory.ascx" TagName="ucUsereFormHistory" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcSelectCoSign.ascx" TagName="ucSelectCoSign" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/Loading.ascx" TagName="loading" TagPrefix="uc3" %>
<%@ Register Assembly="XFormDesigner.Framework" Namespace="XFormDesigner.Framework.Web.UI" TagPrefix="aspxform" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormComment.ascx" TagName="uceFormComment" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceSignHistory.ascx" TagName="uceSignHistory" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormApplyInfoHR.ascx" TagName="uceFormApplyInfoHR" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcFlowMetro.ascx" TagName="ucFlowMetro" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormFileUpload.ascx" TagName="uceFormFileUpload" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormHeader.ascx" TagName="uceFormHeader" TagPrefix="uc3" %>
<script runat="server">

    protected void Page_Load(object sender, EventArgs e)
    {
        uceFormHeader.FormName = PageLangs.Get("erpPFX032_FormName", "財產自盤單");

        var mTb = "ERPPFX032";
        lblEmpName.XDataBind = lblEmpName.GetBPMBindingString(mTb);
        lblFormInstID.XDataBind = lblFormInstID.GetBPMBindingString(mTb);
        lblDeptName.XDataBind = lblDeptName.GetBPMBindingString(mTb);
        hidDocDate.XDataBind = hidDocDate.GetBPMBindingString(mTb);
        lblDocDate.HiddenExpress = string.Format("javascript('getFormatDate',{0})", hidDocDate.XDataBind);
        lblKeepUserName.XDataBind = lblKeepUserName.GetBPMBindingString(mTb);

        var d1Tb = "ERPPFX032_D1";
        tableD1.SetGridAttr(d1Tb);
        ddlStatus.XDataBind = ddlStatus.GetBPMBindingString(d1Tb);
        lblStatusMemo.XDataBind = lblStatusMemo.GetBPMBindingString(d1Tb);
        lblASNo.XDataBind = lblASNo.GetBPMBindingString(d1Tb);
        lblASDesc.XDataBind = lblASDesc.GetBPMBindingString(d1Tb);
        lblSpec1.XDataBind = lblSpec1.GetBPMBindingString(d1Tb);
        lblStorage.XDataBind = lblStorage.GetBPMBindingString(d1Tb);
        lblMemo.XDataBind = lblMemo.GetBPMBindingString(d1Tb);

        var d2Tb = "ERPPFX032_D2";
        tableD2.SetGridAttr(d2Tb);
        txtCoCode.XDataBind = txtCoCode.GetBPMBindingString(d2Tb);
        txtFormInstID.XDataBind = txtFormInstID.GetBPMBindingString(d2Tb);
        txtDocType.XDataBind = txtDocType.GetBPMBindingString(d2Tb);
        txtNO.XDataBind = txtNO.GetBPMBindingString(d2Tb);
        txtStatus.XDataBind = txtStatus.GetBPMBindingString(d2Tb);
        txtStatusMemo.XDataBind = txtStatusMemo.GetBPMBindingString(d2Tb);
        txtASNo.XDataBind = txtASNo.GetBPMBindingString(d2Tb);
        txtASDesc.XDataBind = txtASDesc.GetBPMBindingString(d2Tb);
        txtSpec1.XDataBind = txtSpec1.GetBPMBindingString(d2Tb);
        txtStorage.XDataBind = txtStorage.GetBPMBindingString(d2Tb);
        txtMemo.XDataBind = txtMemo.GetBPMBindingString(d2Tb);

        hidPid.Value = Request["pid"] ?? string.Empty;
        Bind();
    }

    private void Bind()
    {
        ddlStatus.Items.Insert(0, new ListItem("1正確", "1正確"));
        ddlStatus.Items.Insert(1, new ListItem("2無標籤", "2無標籤"));
        ddlStatus.Items.Insert(2, new ListItem("3找不到", "3找不到"));
        ddlStatus.Items.Insert(3, new ListItem("4編號不符", "4編號不符"));
        ddlStatus.Items.Insert(4, new ListItem("5其它", "5其它"));

        btnAdd.Visible = btnDelete.Visible = !string.IsNullOrEmpty(GetBPstation());
        txtCoCode.Text = erpCoCode;
        txtFormInstID.Text = erpFormInstID;
        txtDocType.Text = erpDocType;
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
    <script src="../../scripts/erp/erpPFX032.js?202410020003"></script>
</head>
<body>
    <form runat="server">
        <div class="bpm-form" runat="server">
            <header class="header">
                <uc3:uceFormHeader ID="uceFormHeader" runat="server"></uc3:uceFormHeader>
            </header>
            <section class="main-box">
                <div class="container-fluid">
                    <!-- 各表單內容 -->
                    <div class="table-responsive pt-3 pb-3">
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray"><%= PageLangs.Get("erpPFX032_EMP", "財產盤點人") %></div>
                            <div class="col-4 ContentA AlignC">
                                <aspxform:XLabel ID="lblEmpName" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-2 Title bg-gray"><%= PageLangs.Get("erpPFX032_DOCNO", "表單編號") %></div>
                            <div class="col-4 ContentA AlignC">
                                <aspxform:XLabel ID="lblFormInstID" runat="server"></aspxform:XLabel>
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray"><%= PageLangs.Get("erpPFX032_DOCDEPT", "盤點人部門") %></div>
                            <div class="col-4 ContentA AlignC">
                                <aspxform:XLabel ID="lblDeptName" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-2 Title bg-gray"><%= PageLangs.Get("erpPFX032_DOCDATE", "表單日期") %></div>
                            <div class="col-4 ContentA AlignC">
                                <aspxform:XLabel ID="lblDocDate" runat="server"></aspxform:XLabel>
                                <aspxform:XTextBox ID="hidDocDate" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray"><%= PageLangs.Get("erpPFX032_KEEPUSER", "財產保管人") %></div>
                            <div class="col-4 ContentA AlignC">
                                <aspxform:XLabel ID="lblKeepUserName" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-2 Title bg-gray"></div>
                            <div class="col-4 ContentA AlignC">
                            </div>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-4 ContentB">
                            <aspxform:XExcelDataExportButton ID="XExcelDataExportButton1" ExportTableID="tableD1" PrintOut="true" runat="server" Text='匯出Excel' Width="100px"></aspxform:XExcelDataExportButton>
                        </div>
                    </div>
                    <div class="row TBborder" id="div_tableD1" runat="server">
                        <div class="col-12 Title d-flex justify-content-start text-left"><%= PageLangs.Get("erpPFX032_Info1", "■ 盤點範圍：電腦設備、印鑑、其他保管資產等，均在盤點範圍內。（行政統一保管：活動櫃）") %></div>
                    </div>
                    <table class="table table-bordered" id="tableD1" runat="server">
                        <thead>
                            <tr class="bg-gray">
                                <th scope="col"><%= PageLangs.Get("erpPFX032_DocSeq","序號") %></th>
                                <th scope="col" style="width: 120px"><%=PageLangs.Get("erpPFX032_STATUS", "盤點狀況")%></th>
                                <th scope="col"><%=PageLangs.Get("erpPFX032_STATUSMEMO", "盤點狀況說明")%></th>
                                <th scope="col"><%=PageLangs.Get("erpPFX032_ASNO", "資產編號")%></th>
                                <th scope="col"><%=PageLangs.Get("erpPFX032_ASDESC", "資產說明")%></th>
                                <th scope="col"><%=PageLangs.Get("erpPFX032_SPEC1", "規格")%></th>
                                <th scope="col"><%=PageLangs.Get("erpPFX032_STORAGE", "存放地點")%></th>
                                <th scope="col"><%=PageLangs.Get("erpPFX032_MEMO", "備註")%></th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td class="align-middle">
                                    <aspxform:XGridLineNo ID="xgdNO" runat="server"></aspxform:XGridLineNo>
                                </td>
                                <td class="align-middle">
                                    <aspxform:XDropDownList ID="ddlStatus" runat="server" CssClass="w-100" DataTextField="Status" DataValueField="Status"></aspxform:XDropDownList>
                                </td>
                                <td class="align-middle">
                                    <aspxform:XTextBox ID="lblStatusMemo" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                <td class="align-middle">
                                    <aspxform:XLabel ID="lblASNo" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="align-middle">
                                    <aspxform:XLabel ID="lblASDesc" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="align-middle">
                                    <aspxform:XLabel ID="lblSpec1" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="align-middle">
                                    <aspxform:XLabel ID="lblStorage" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="align-middle">
                                    <aspxform:XLabel ID="lblMemo" runat="server"></aspxform:XLabel>
                                </td>
                            </tr>
                        </tbody>
                    </table>
                    <br />
                    <div class="row TBborder">
                        <div class="col-12 Title d-flex justify-content-start text-left"><%= PageLangs.Get("erpPFX032_Info2", "■ 若不在上述清單中，請自行輸入，謝謝。") %></div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-10 ContentB">
                            <div class="col-2 tr-box" id="divAddedRevisions">
                                <button class="btn btn-secondary text-start" runat="server" id="btnAdd" type="button" onclick="addD2Row();"><%= PageLangs.Get("erpPFX032_Add","新增") %></button>
                            </div>
                        </div>
                        <div class="col-2 tr-box">
                            <div class="col-2 tr-box">
                            </div>
                            <div class="col-2 tr-box">
                            </div>
                            <div class="col-4 tr-box" id="divimportdRevisions">
                            </div>
                        </div>
                    </div>
                    <table class="table table-bordered" id="tableD2" runat="server">
                        <thead class="table-secondary">
                            <tr class="bg-gray">
                                <th scope="col"><%= PageLangs.Get("erpPFX032_DocSeq","序號") %></th>
                                <th scope="col"><%=PageLangs.Get("erpPFX032_STATUS", "盤點狀況")%></th>
                                <th scope="col"><%=PageLangs.Get("erpPFX032_STATUSMEMO", "盤點狀況說明")%></th>
                                <th scope="col"><%=PageLangs.Get("erpPFX032_ASNO", "資產編號")%></th>
                                <th scope="col"><%=PageLangs.Get("erpPFX032_ASDESC", "資產說明")%></th>
                                <th scope="col"><%=PageLangs.Get("erpPFX032_SPEC1", "規格")%></th>
                                <th scope="col"><%=PageLangs.Get("erpPFX032_STORAGE", "存放地點")%></th>
                                <th scope="col"><%=PageLangs.Get("erpPFX032_MEMO", "備註")%></th>
                                <th scope="col"></th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td class="tg-0pky table-light" style="background-color: white">
                                    <aspxform:XGridLineNo ID="txtNO" runat="server"></aspxform:XGridLineNo>
                                    <aspxform:XTextBox ID="txtCoCode" Style="display: none;" runat="server"></aspxform:XTextBox>
                                    <aspxform:XTextBox ID="txtFormInstID" Style="display: none;" runat="server"></aspxform:XTextBox>
                                    <aspxform:XTextBox ID="txtDocType" Style="display: none;" runat="server"></aspxform:XTextBox>
                                </td>
                                <td class="tg-0pky table-light" style="background-color: white">
                                    <aspxform:XTextBox ID="txtStatus" CssClass="w-100" runat="server" ReadOnly="true" Text="6不在清單中"></aspxform:XTextBox>
                                </td>
                                <td class="tg-0pky table-light" style="background-color: white">
                                    <aspxform:XTextBox ID="txtStatusMemo" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                <td class="tg-0pky table-light" style="background-color: white">
                                    <aspxform:XTextBox ID="txtASNo" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                <td class="tg-0pky table-light" style="background-color: white">
                                    <aspxform:XTextBox ID="txtASDesc" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                <td class="tg-0pky table-light" style="background-color: white">
                                    <aspxform:XTextBox ID="txtSpec1" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                <td class="tg-0pky table-light" style="background-color: white">
                                    <aspxform:XTextBox ID="txtStorage" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                <td class="tg-0pky table-light" style="background-color: white">
                                    <aspxform:XTextBox ID="txtMemo" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                <td class="text-start" style="background-color: white">
                                    <button class="btn btn-secondary" runat="server" id="btnDelete" type="button" onclick="delD2Row(this);"><%=PageLangs.Get("Delete", "刪除") %></button>
                                </td>
                            </tr>
                        </tbody>
                    </table>
                    <div>
                        <h2 class="SubTitle" style="color: #831E16"><%=PageLangs.Get("erpPFX032_Caption", "注意事項：")%>
                        </h2>
                        <p class="ListText font-red" style="color: #831E16">
                            <%=PageLangs.Get("erpPFX032_Info2", "若無資產標籤，請將機器序號輸入在\"盤點狀況說明\"欄位中，並且在\"盤點狀況\"欄位中，設定為\"無標籤\"")%>
                        </p>
                    </div>
                    <br />
                    <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server" ReadOnly="true"></uc3:ucSelectCoSign>
                    <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server"></uc3:uceFormFileUpload>
                    <uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server" ReadOnly="true"></uc3:ucUsereFormHistory>
                    <uc3:uceSignHistory ID="uceSignHistory" runat="server"></uc3:uceSignHistory>
                    <uc3:uceFormComment ID="uceFormComment" runat="server"></uc3:uceFormComment>
                    <uc3:ucFlowMetro ID="ucFlowMetro" runat="server"></uc3:ucFlowMetro>
                    <uc3:uceFormApply ID="uceFormApply" runat="server"></uc3:uceFormApply>
                </div>
            </section>
            <footer>
            </footer>
            <div>
                <input type="hidden" id="hidPid" runat="server" />
            </div>
        </div>
        <uc3:loading ID="ucLoading" runat="server"></uc3:loading>
        <script type="text/javascript">
            TOPCO.FnBeforeDraft = function (data) {
                //暫存前事件
            }

            TOPCO.FnBeforeSubmit = function (data, action) {
            }

            TOPCO.FnsReady.push(function () {
                //表單非歸檔時，移除第一筆新增項目
                if ($('#hidPid').val() !== '') {
                    delD2FirstRow();
                }
            });

            TOPCO.FnAfterPost = function (data) {
            }

            TOPCO.FnAfterRecedeApply = function (data) {
                //退件給申請人事件  
            }

            TOPCO.FnAfterRecedeOther = function (data) {
                //退件給非申請人事件
            }
        </script>
    </form>
</body>
</html>
