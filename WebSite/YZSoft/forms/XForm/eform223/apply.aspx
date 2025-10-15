<%@ Page Language="C#" Inherits="BaseForm" %>

<%@ Register Assembly="XFormDesigner.Framework" Namespace="XFormDesigner.Framework.Web.UI" TagPrefix="aspxform" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormHeader.ascx" TagName="uceFormHeader" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormApplyInfoHR.ascx" TagName="uceFormApplyInfoHR" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcFlowMetro.ascx" TagName="ucFlowMetro" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormApply.ascx" TagName="uceFormApply" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/Loading.ascx" TagName="loading" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcSelectCoSign.ascx" TagName="ucSelectCoSign" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcUsereFormHistory.ascx" TagName="ucUsereFormHistory" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormFileUpload.ascx" TagName="uceFormFileUpload" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormComment.ascx" TagName="uceFormComment" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceSignHistory.ascx" TagName="uceSignHistory" TagPrefix="uc3" %>
<%@ Register Assembly="Topco.WebUserControls" Namespace="Topco.WebUserControls.AutoComplete" TagPrefix="cc1" %>
<script runat="server">

    protected void Page_Load(object sender, EventArgs e)
    {
        var masterTable = "FRM223";
        var d1Table = "FRM223_D1";
        var srv = new FRM223Service(_dbSrv);
        var formData = GetFormData<Form223Data>();
        var formName = PageLangs.Get("EFormName_223", "內部課程報名表");
        Title = formName;
        uceFormHeader.FormName = formName;

        ddlClassName.XDataBind = ddlClassName.GetBPMBindingString(masterTable);
        lblClassID.XDataBind = lblClassID.GetBPMBindingString(masterTable);
        lblClassContent.XDataBind = lblClassContent.GetBPMBindingString(masterTable);
        lblClassLimit.XDataBind = lblClassLimit.GetBPMBindingString(masterTable);
        lblClassTime.XDataBind = lblClassTime.GetBPMBindingString(masterTable);
        hidClassName.XDataBind = hidClassName.GetBPMBindingString(masterTable);
        //lblCurrentClass.InnerText = PageLangs.Get("EForm223_CurrentClass", "目前選擇課程:");
        lblClassIDTitle.InnerText = PageLangs.Get("EForm223_ClassID", "課號");
        lblClassContentTitle.InnerText = PageLangs.Get("EForm223_ClassContent", "課程內容");
        lblClassLimitTitle.InnerText = PageLangs.Get("EForm223_ClassLimit", "課程人數限制");
        lblClassTimeTitle.InnerText = PageLangs.Get("EForm223_ClassTime", "上課時間");
        //lblChoosenClass.InnerText = PageLangs.Get("EForm223_ChoosenClass", "目前已選所有課程 : ");
        hidExecute.Express = string.Format("javascript('ClassContentChange',{0})", (ddlClassName.XDataBind == "") ? lblClassID.XDataBind : ddlClassName.XDataBind);
        hfBpStation.Value = GetBPstation();

        tableD2.SetGridAttr(d1Table);
        lblRegisterID.XDataBind = lblRegisterID.GetBPMBindingString(d1Table);
        lblRegisterName.XDataBind = lblRegisterName.GetBPMBindingString(d1Table);
        lblChoosedClassID.XDataBind = lblChoosedClassID.GetBPMBindingString(d1Table);
        lblChoosedClassName.XDataBind = lblChoosedClassName.GetBPMBindingString(d1Table);

        Bind(srv);
    }
    private void Bind(FRM223Service srv)
    {
        ddlClassName.DataSource = srv.GetClass();
        ddlClassName.DataBind();
        ddlClassName.Items.Insert(0, new ListItem("", ""));
    }

</script>
<!DOCTYPE html>
<html lang="en" xmlns:xform="xmlns:xform">
<head runat="server">
    <title><%=PageLangs.Get("EFormName_223", "內部課程報名表")%></title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1, maximum-scale=0.5" />
    <link rel="stylesheet" href="../../style/eForm/style.css?20220713001">
    <link href="../../style/eForm/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../../style/eForm/all.css">

    <script src="../../scripts/jquery-3.5.1.min.js"></script>
    <script src="../../scripts/eForm/bootstrap.bundle.min.js"></script>
    <script src="../../scripts/eForm/Base.min.js?20220624001"></script>
    <script src="../../scripts/eForm/eform223.js?202510150001"></script>
</head>
<body>
    <form runat="server">
        <div class="bpm-form" runat="server">
            <HEADER class="header">
                <uc3:uceFormHeader id="uceFormHeader" runat="server"></uc3:uceFormHeader>
            </HEADER>
            <SECTION class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR id="uceFormApplyInfoHR" runat="server" DisplayStyle="D"></uc3:uceFormApplyInfoHR>
                    
                    </br>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm223_ClassName", "課程名稱")%>
                        </div>
                        <div class="col-8 ContentA">
                            <aspxform:XDropDownList ID="ddlClassName" runat="server" class="form-select" aria-label="Default select example" DataTextField="ClassName" DataValueField="ClassID" SearchField="ClassID" onchange=""></aspxform:XDropDownList>
                            <aspxform:XTextBox ID="hidClassName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            <aspxform:XTextBox ID="hidExecute" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
                        <div class="col-2 ContentA tg-0pky" colspan="3" style="solid #b6b6b6 !important">
                            <button type="button" class="btn btn-secondary" onclick="addD2Row()"><%=PageLangs.Get("eform223_AddClass", "加入選擇課程")%></button>
                        </div>
                    </div>
                    <table id="tableD1" runat="server" class="table table-bordered mt-4">
                        <thead class="table-secondary">
                            <tr>
                                <th class="d-none" style="width: 100px;" id="thGno" runat="server"/>
                                <th class="TBborder bg-gray align-middle" id="lblClassIDTitle" runat="server" />
                                <th class="TBborder bg-gray align-middle" id="lblClassContentTitle" runat="server" />
                                <th class="TBborder bg-gray align-middle" id="lblClassTimeTitle" runat="server" />
                                <th class="TBborder bg-gray align-middle" id="lblClassLimitTitle" runat="server" />
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td class="TBborder col-3 align-middle">
                                    <aspxform:XLabel ID="lblClassID" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="TBborder col-3 align-middle">
                                    <aspxform:XLabel ID="lblClassContent" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="TBborder col-3 align-middle">
                                    <aspxform:XLabel ID="lblClassTime" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="TBborder col-3 align-middle">
                                    <aspxform:XLabel ID="lblClassLimit" runat="server"></aspxform:XLabel>
                                </td>
                            </tr>
                        </tbody>
                    </table>
                    </br>
                    <div class="row">
                        <div class="col-12 text-start">
                            <%=PageLangs.Get("EForm223_ChoosenClass", "目前已選所有課程 : ")%>
                        </div>
                    </div>
                    <table id="tableD2" runat="server" class="table table-bordered mt-4">
                        <thead class="table-secondary">
                            <tr>
                                <th scope="col" class="TBborder col-1 bg-gray">#</th>
                                <th scope="col" class="TBborder col-2 bg-gray"><%=PageLangs.Get("EForm223_RegisterID", "工號")%></th>
                                <th scope="col" class="TBborder col-2 bg-gray"><%=PageLangs.Get("EForm223_RegisterName", "姓名")%></th>
                                <th scope="col" class="TBborder col-3 bg-gray"><%=PageLangs.Get("EForm223_ClassID", "課號")%></th>
                                <th scope="col" class="TBborder col-3 bg-gray"><%=PageLangs.Get("EForm223_ClassContent", "課程內容")%></th>
                                <th scope="col" class="TBborder col-1 bg-gray"></th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td class="TBborder col-1 align-middle">
                                    <aspxform:XGridLineNo ID="gnoD2" runat="server" BorderStyle="None" BorderWidth="1" TextAlign='Center' Width='100%'></aspxform:XGridLineNo>
                                </td>
                                <td class="TBborder col-2 align-middle">
                                    <aspxform:XLabel ID="lblRegisterID" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="TBborder col-2 align-middle">
                                    <aspxform:XLabel ID="lblRegisterName" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="TBborder col-3 align-middle">
                                    <aspxform:XLabel ID="lblChoosedClassID" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="TBborder col-3 align-middle">
                                    <aspxform:XLabel ID="lblChoosedClassName" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="text-start TBborder col-1 align-middle">
                                    <a onclick="deleteD2Row(this);" style="cursor: pointer;">
                                        <img src="../../images/eform/trash.gif" style="border-width: 0px;">
                                        <span style="padding-left: 2px;">刪除</span>
                                    </a>
                                </td>
                            </tr>
                        </tbody>
                    </table>
                    <div class="mt-4">
                        <uc3:uceFormComment id="uceFormComment" runat="server"></uc3:uceFormComment>
                         <uc3:ucFlowMetro id="ucFlowMetro" runat="server"></uc3:ucFlowMetro>                    
                        <uc3:uceFormApply id="uceFormApply" runat="server"></uc3:uceFormApply>
                    </div>
                </div>
            </SECTION>
            <FOOTER>
            </FOOTER>
            <div>
                <input type="hidden" id="hfTempDataDid" runat="server">
                <input type="hidden" id="hfTempData" runat="server">
                <input type="hidden" id="hfDataPid" runat="server">
                <input type="hidden" id="hfDataTid" runat="server">
                <input type="hidden" id="hfIsReject" runat="server">
                <input type="hidden" id="hfBpStation" runat="server">
            </div>
            <div>
            </div>
        </div>
        <uc3:loading id="ucLoading" runat="server"></uc3:loading>       
    </form>

    <script type="text/javascript">

        TOPCO.FnBeforeDraft = function (data) {
            return draftDoTransaction(data);
        }

        TOPCO.FnBeforeSubmit = function (data) {
            return applyDoTransaction(data);
        }

        TOPCO.FnsReady.push(function () {
            //表單載入後事件
            deleteFirstRow();
            TOPCO.lockRejectForm();//退件後會將所有欄位(BPM控件)設定為唯讀
        });
        valueText = {
            titleFolioText: '<%= PageLangs.Get("eform223_titleFolioText", "內部課程報名表")%>',
        };
        //必填欄位
        validateMsg = {
            txtChooseClassValue:   "<%= PageLangs.Get("eform223_validate_txtChooseClass","您尚未選擇課程！") %>",
            txtRegisterLimitValue: "<%= PageLangs.Get("eform223_validate_txtRegisterLimit","該課程報名已滿！") %>",
            txtRegisterAgainValue: "<%= PageLangs.Get("eform223_validate_txtRegisterAgain","您已報名過此課程") %>",
            txtChoosedAgainValue: "<%= PageLangs.Get("eform223_validate_txtRegisterAgain","您已選擇過此課程！") %>",
        };
    </script>

</body>
</html>