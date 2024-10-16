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
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UCApproveType.ascx" TagName="ucApproveType" TagPrefix="uc3" %>

<script runat="server">
    private string cocode;
    protected void Page_Load(object sender, EventArgs e)
    {
        var masterTable = "FRM023";
        var srv = new FRM023Service(_dbSrv);
        uceFormHeader.FormName = PageLangs.Get("eform023_FormName", "印章制廢申請表");
        var bpStation = GetBPstation();

        hfCocode.Value = LoginUser.CoCode;

        ddlKeeper.XDataBind = ddlKeeper.GetBPMBindingString(masterTable);
        hidKeeperName.XDataBind = hidKeeperName.GetBPMBindingString(masterTable);
        ddlApplyReason.XDataBind = ddlApplyReason.GetBPMBindingString(masterTable);
        ddSealDepartment.XDataBind = ddSealDepartment.GetBPMBindingString(masterTable);
        hidSealDepartmentName.XDataBind = hidSealDepartmentName.GetBPMBindingString(masterTable);


        hidDocumentType.XDataBind = hidDocumentType.GetBPMBindingString(masterTable);
        txtGist.XDataBind = txtGist.GetBPMBindingString(masterTable);
        txtDescription.XDataBind = txtDescription.GetBPMBindingString(masterTable);


        





        if (Request["did"] != null)//草稿
        {


        }

        //hidKeeperName.Express = string.Format("javascript('KeeperValueChange',{0})", ddlKeeper.XDataBind);

        atcInterviewee.XDataBindText = atcInterviewee.GetBPMBindingString(tableName: masterTable, colName: "IntervieweeName");
        atcInterviewee.XDataBindValue = atcInterviewee.GetBPMBindingString(tableName: masterTable, colName: "IntervieweeID");
        atcInterviewee.Columns.Add(new AutoCompleteColumn { BaseFieldName = "deptno", Title = PageLangs.Get("eform217_deptno", "部門簡稱") });
        atcInterviewee.Columns.Add(new AutoCompleteColumn { BaseFieldName = "deptabbv", Title = PageLangs.Get("eform217_deptabbv", "部門中文") });
        atcInterviewee.Columns.Add(new AutoCompleteColumn { BaseFieldName = "empno", Title = PageLangs.Get("eform217_empno", "工號") });
        atcInterviewee.Columns.Add(new AutoCompleteColumn { BaseFieldName = "empnamec", Title = PageLangs.Get("eform217_empnamec", "中文姓名") });

        atcIntervieweeOLD.XDataBindText = atcIntervieweeOLD.GetBPMBindingString(tableName: masterTable, colName: "IntervieweeName");
        atcIntervieweeOLD.XDataBindValue = atcIntervieweeOLD.GetBPMBindingString(tableName: masterTable, colName: "IntervieweeID");
        atcIntervieweeOLD.Columns.Add(new AutoCompleteColumn { BaseFieldName = "deptno", Title = PageLangs.Get("eform217_deptno", "部門簡稱") });
        atcIntervieweeOLD.Columns.Add(new AutoCompleteColumn { BaseFieldName = "deptabbv", Title = PageLangs.Get("eform217_deptabbv", "部門中文") });
        atcIntervieweeOLD.Columns.Add(new AutoCompleteColumn { BaseFieldName = "empno", Title = PageLangs.Get("eform217_empno", "工號") });
        atcIntervieweeOLD.Columns.Add(new AutoCompleteColumn { BaseFieldName = "empnamec", Title = PageLangs.Get("eform217_empnamec", "中文姓名") });
        InitializeLang();
        Bind(srv);
    }
    private void Bind(FRM023Service srv)
    {
        atcInterviewee.DataSource = srv.GetInterviewee();
        atcInterviewee.DataBind();

        atcIntervieweeOLD.DataSource = srv.GetIntervieweeOLD();
        atcIntervieweeOLD.DataBind();
        //ddlRequiredTypeId.Items.Insert(0, new ListItem("", ""));//下拉選單起始空
        //ddlCategoryId.Items.Insert(0, new ListItem("", ""));//下拉選單起始空
    }


    /// <summary>
    /// 初始化多語系
    /// </summary>
    private void InitializeLang()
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
    <script src="../../scripts/eForm/eform023.js?20240131001"></script>

</head>
<body>
    <form runat="server">
        <div class="bpm-form" runat="server">
            <header class="header">
                <uc3:uceFormHeader id="uceFormHeader" runat="server"></uc3:uceFormHeader>
            </header>
            <section class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR ID="uceFormApplyInfoHR" runat="server" DisplayStyle="D" ReadOnly="false"></uc3:uceFormApplyInfoHR>
                    <br />

                    <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <span><%=PageLangs.Get("eform023_SealTypeId", "印鑑類別選擇")%></span>
                            </div>
                            <div class="col-10 ContentB">
                                <div class=" w-50"> 
                                    <aspxform:XDropDownList ID="ddlKeeper" runat="server">
                                        </aspxform:XDropDownList>
                                        <aspxform:XTextBox ID="hidKeeperName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                </div>
                                
                                <div class=" w-50"> 
                                    <aspxform:XHyperLink ID="XHyperLink1" runat="server" NavigateUrl="javascript:void(0);" OnClientClick="ShowSealTypeTable()">＊印鑑類別選擇說明(顯示於下方)</aspxform:XHyperLink>
                                </div>
                                
                            </div>
                        </div>
                    <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <span><%=PageLangs.Get("eform023_DocumentTypeId", "申請原因")%></span>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XDropDownList ID="ddlApplyReason" runat="server" CssClass="w-25 dllH">
                                <asp:ListItem Value="原始申請" Text="原始申請"></asp:ListItem>
                                <asp:ListItem Value="重製" Text="重製"></asp:ListItem>
                                <asp:ListItem Value="註銷申請" Text="註銷申請"></asp:ListItem>
                            </aspxform:XDropDownList>
                                <aspxform:XTextBox ID="hidDocumentType" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            </div>
                        </div>
                    <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <%=PageLangs.Get("EForm217_Interviewee", "保管人")%>
                            </div>
                            <div class="col-10 ContentB">
                                <div class=" w-50">
                                    <cc1:AutoComplete ID="atcInterviewee" TextField="empnamec" ValueField="empno" runat="server" SearchField="empno,empnamec" >
                            </cc1:AutoComplete>
                                    </div>
                                <div class=" w-50">                                    
                              <aspxform:XHyperLink ID="XHyperLink2" runat="server" NavigateUrl="javascript:void(0);" OnClientClick="ShowKeeperTable()">印鑑保管人參考表</aspxform:XHyperLink>
                                    </div>
                            </div>
                            
                        </div>
                    <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <span><%=PageLangs.Get("eform023_DocumentTypeId", "承辦刻印單位")%></span>
                            </div>
                        <%--取用R2表--%>
                            <div class="col-10 ContentB">
                                <aspxform:XDropDownList ID="ddSealDepartment" runat="server" CssClass="w-50 dllH">
                                <asp:ListItem Value="A" Text="行政(台北)"></asp:ListItem>
                                <asp:ListItem Value="B" Text="行政(新竹)"></asp:ListItem>
                                <asp:ListItem Value="C" Text="行政(台南)"></asp:ListItem>
                                    <asp:ListItem Value="C" Text="工地"></asp:ListItem>
                            </aspxform:XDropDownList>
                                <aspxform:XTextBox ID="hidSealDepartmentName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            </div>
                        </div>
                    <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <%=PageLangs.Get("EForm217_Interviewee", "原保管人")%>
                            </div>
                            <div class="col-10 ContentB">
                                <div class=" w-50">
                                    <cc1:AutoComplete ID="atcIntervieweeOLD" TextField="empnamec" ValueField="empno" runat="server" SearchField="empno,empnamec">
                            </cc1:AutoComplete>
                                    </div>
                                
                            </div>
                        </div>
                    <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <span><%=PageLangs.Get("eform023_DocumentTypeId", "舊印章處理方式")%></span>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XDropDownList ID="XDropDownList2" runat="server" CssClass="w-25 dllH">
                                <asp:ListItem Value="A" Text="註銷"></asp:ListItem>
                                <asp:ListItem Value="B" Text="保留"></asp:ListItem>
                            </aspxform:XDropDownList>
                                <aspxform:XTextBox ID="XTextBox2" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            </div>
                        </div>

                    <br />


                    <table id="tbSealType" >
                        <tr>
                            <td align="center" colspan="2" style="height: 24px">
                                <strong><span style="font-size: 14pt; color: #000099">印鑑類別選擇說明</span></strong></td>
                        </tr>
                        <tr style="background-color: #f1f1f1;">
                            <td class="text-left">
                                <%=PageLangs.Get("EForm023_remark", "印鑑類別")%></td>
                            <td class="text-left">
                                <%=PageLangs.Get("EForm023_remark", "說明")%></td>
                        </tr>
                        <tr>
                            <td class="text-left" style="border: 1px solid #808080;">
                                <%=PageLangs.Get("EForm023_Details1", "(管制)財務印鑑(大)、(小)")%></td>
                            <td class="text-left" style="border: 1px solid #808080;">
                                <%=PageLangs.Get("EForm023_remark", "專司銀行往來之印章。")%></td>
                        </tr>
                        <tr>
                            <td class="text-left" style="border: 1px solid #808080;">
                                <%=PageLangs.Get("EForm023_remark", "(管制)登錄印鑑(大)、(小)")%></td>
                            <td class="text-left" style="border: 1px solid #808080;">
                                <%=PageLangs.Get("EForm023_remark", "專司公司登記、註冊、變更之印章。")%></td>
                        </tr>
                        <tr>
                            <td class="text-left" style="border: 1px solid #808080;">
                                <%=PageLangs.Get("EForm023_remark", "(管制)合約印鑑")%></td>
                            <td class="text-left" style="border: 1px solid #808080;">
                                <%=PageLangs.Get("EForm023_remark", "專司公司對外簽訂合約之印章。")%></td>
                        </tr>
                        <tr>
                            <td class="text-left" style="border: 1px solid #808080;">
                                <%=PageLangs.Get("EForm023_remark", "(管制)保險印鑑")%></td>
                            <td class="text-left" style="border: 1px solid #808080;">
                                <%=PageLangs.Get("EForm023_remark", "專司公司辦理勞健保、團保、誠實保險…等保險作業之印章。")%></td>
                        </tr>
                        <tr>
                            <td class="text-left" style="border: 1px solid #808080;">
                                <%=PageLangs.Get("EForm023_remark", "(管制)進出口印鑑")%></td>
                            <td class="text-left" style="border: 1px solid #808080;">
                                <%=PageLangs.Get("EForm023_remark", "專司公司辦理進出口報關之印章。")%></td>
                        </tr>
                        <tr>
                            <td class="text-left" style="border: 1px solid #808080;">
                                <%=PageLangs.Get("EForm023_remark", "(管制)發票章")%></td>
                            <td class="text-left" style="border: 1px solid #808080;">
                                <%=PageLangs.Get("EForm023_remark", "公司統一發票專用章。")%></td>
                        </tr>
                        <tr>
                            <td class="text-left" style="border: 1px solid #808080;">
                                <%=PageLangs.Get("EForm023_remark", "(管制)收發章(公司)")%></td>
                            <td class="text-left" style="border: 1px solid #808080;">
                                <%=PageLangs.Get("EForm023_remark", "專司公司收發信件、文件使用之印章。")%></td>
                        </tr>
                        <tr>
                            <td class="text-left" style="border: 1px solid #808080;">
                                <%=PageLangs.Get("EForm023_remark", "(管制)收款章")%></td>
                            <td class="text-left" style="border: 1px solid #808080;">
                                <%=PageLangs.Get("EForm023_remark", "收款專用章。")%></td>
                        </tr>
                        <tr>
                            <td class="text-left" style="border: 1px solid #808080;">
                                <%=PageLangs.Get("EForm023_remark", "(管制)單位用章")%></td>
                            <td class="text-left" style="border: 1px solid #808080;">
                                <%=PageLangs.Get("EForm023_remark", "不屬於前述印鑑類別，但包含公司名稱或部門或單位或工程專案…等名稱之印章。（如某部門專用章、工程專用章、工務所專用章…等。）")%></td>
                        </tr>
                        <tr>
                            <td class="text-left" style="border: 1px solid #808080;">
                                <%=PageLangs.Get("EForm023_remark", "(管制)董事長／執行長／總經理專用章")%></td>
                            <td class="text-left" style="border: 1px solid #808080;">
                                <%=PageLangs.Get("EForm023_remark", "有董事長／執行長／總經理姓名之印章。")%></td>
                        </tr>
                        <tr>
                            <td class="text-left" style="border: 1px solid #808080;">
                                <%=PageLangs.Get("EForm023_remark", "(管制)其他")%></td>
                            <td class="text-left" style="border: 1px solid #808080;">
                                <%=PageLangs.Get("EForm023_remark", "不屬於前述印鑑類別，但重要性高，需列入控管之印章")%></td>
                        </tr>
                        <tr>
                            <td class="text-left" style="border: 1px solid #808080;">
                                <%=PageLangs.Get("EForm023_remark", "(非管制)個人職章")%></td>
                            <td class="text-left" style="border: 1px solid #808080;">
                                <%=PageLangs.Get("EForm023_remark", "個人職務使用之印章，多為原子章型式。")%></td>
                        </tr>
                        <tr>
                            <td class="text-left" style="border: 1px solid #808080;">
                                <%=PageLangs.Get("EForm023_remark", "(非管制)文書用章")%></td>
                            <td class="text-left" style="border: 1px solid #808080;">
                                <%=PageLangs.Get("EForm023_remark", "使用於文書作業、減少重覆書寫之印章。")%></td>
                        </tr>
                        <tr>
                            <td class="text-left" style="border: 1px solid #808080;">
                                <%=PageLangs.Get("EForm023_remark", "(非管制)其他")%></td>
                            <td class="text-left" style="border: 1px solid #808080;">
                                <%=PageLangs.Get("EForm023_remark", "不屬於前述印鑑類別之印章。")%></td>
                        </tr>
                        <tr>
                            <td colspan="2" style="height: 22px">
                                若有任何問題，歡迎洽詢稽核室！謝謝！</td>
                        </tr>
                    </table>
    <br />

                    <div class="col-6" id="Keeper_div" >
                        <table class="table table-bordered" style="text-align: center;">
                            <thead class="table-secondary">
                                 <tr>
                                    <th colspan="2" style="border: #000000;"><%=PageLangs.Get("EForm023_remark", "印鑑保管人參考表")%></th>
                                </tr>
                                <tr>
                                    <th class="tg-0pky" style="width:40%;"><%=PageLangs.Get("EForm023_remark", "類別")%></th>
                                    <th class="tg-0pky" style="width:40%;"><%=PageLangs.Get("EForm023_remark", "保管單位")%></th>
                                </tr>
                                </thead>
                                <tbody>
                                <tr class="bg-white">
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_remark", "保險印鑑")%></td>
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_remark", "人事主辦")%></td>
                                </tr>
                                <tr class="bg-white">
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_remark", "進出口印鑑")%></td>
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_remark", "進出口部")%></td>
                                </tr>
                                    <tr class="bg-white">
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_remark", "發票章")%></td>
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_remark", "會計部")%></td>
                                </tr>
                                    <tr class="bg-white">
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_remark", "收發章")%></td>
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_remark", "總機櫃台")%></td>
                                </tr>
                                    <tr class="bg-white">
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_remark", "收款章")%></td>
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_remark", "部門祕書")%></td>
                                </tr>
                                    <tr class="bg-white">
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_remark", "單位用章")%></td>
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_remark", "部門祕書或個人")%></td>
                                </tr>
                                    <tr class="bg-white">
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_remark", "其他")%></td>
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_remark", "申請人指定")%></td>
                                </tr>
                                </tbody>
                        </table>
                    </div>

                    <br />

                    <table id="tbKeeper" style="display: none;">
                                        <tr>
                                            <td align="center" colspan="2" style="height: 22px">
                                                印鑑保管人參考表</td>
                                        </tr>
                                        <tr style="background-color: #f1f1f1;">
                                            <td class="text-left">
                                                類別</td>
                                            <td class="text-left">
                                                保管單位</td>
                                        </tr>
                                        <tr>
                                            <td class="text-left" style="border: 1px solid #808080;">
                                                保險印鑑</td>
                                            <td class="text-left" style="border: 1px solid #808080;">
                                                人事主辦</td>
                                        </tr>
                                        <tr>
                                            <td class="text-left" style="border: 1px solid #808080;">
                                                進出口印鑑</td>
                                            <td class="text-left" style="border: 1px solid #808080;">
                                                進出口部</td>
                                        </tr>
                                        <tr>
                                            <td class="text-left" style="border: 1px solid #808080;">
                                                發票章</td>
                                            <td class="text-left" style="border: 1px solid #808080;">
                                                會計部</td>
                                        </tr>
                                        <tr>
                                            <td class="text-left" style="border: 1px solid #808080;">
                                                收發章</td>
                                            <td class="text-left" style="border: 1px solid #808080;">
                                                總機櫃台</td>
                                        </tr>
                                        <tr>
                                            <td class="text-left" style="border: 1px solid #808080;">
                                                收款章</td>
                                            <td class="text-left" style="border: 1px solid #808080;">
                                                部門祕書</td>
                                        </tr>
                                        <tr>
                                            <td class="text-left" style="border: 1px solid #808080;">
                                                單位用章</td>
                                            <td class="text-left" style="border: 1px solid #808080;">
                                                部門祕書或個人</td>
                                        </tr>
                                        <tr>
                                            <td class="text-left" style="border: 1px solid #808080;">
                                                其他</td>
                                            <td class="text-left" style="border: 1px solid #808080;">
                                                申請人指定</td>
                                        </tr>
                                        <tr>
                                            <td colspan="2" style="height: 22px">
                                                若有任何問題，歡迎洽詢稽核室！謝謝！</td>
                                        </tr>
                                    </table>
                    <table id="tbKeeperForM" style="width: 295px; display: none; border: #000000" class="s9lh14ls1"
                        border="1" cellpadding="2" cellspacing="0">
                        <tr>
                            <td align="center" colspan="2" style="height: 22px">
                                印鑑保管人參考表</td>
                        </tr>
                        <tr style="background-color: #f1f1f1;">
                            <td>
                                類別</td>
                            <td>
                                保管單位</td>
                        </tr>
                        <tr>
                            <td>
                                保險印鑑</td>
                            <td>
                                母公司 - 人事主辦</td>
                        </tr>
                        <tr>
                            <td>
                                進出口印鑑</td>
                            <td>
                                母公司 - 進出口部</td>
                        </tr>
                        <tr>
                            <td>
                                發票章</td>
                            <td>
                                母公司 - 會計部</td>
                        </tr>
                        <tr>
                            <td style="height: 21px">
                                收發章</td>
                            <td style="height: 21px">
                                管理單位</td>
                        </tr>
                        <tr>
                            <td>
                                收款章</td>
                            <td>
                                部門祕書</td>
                        </tr>
                        <tr>
                            <td>
                                單位用章</td>
                            <td>
                                部門祕書或個人</td>
                        </tr>
                        <tr>
                            <td>
                                其他</td>
                            <td>
                                申請人指定</td>
                        </tr>
                        <tr>
                            <td colspan="2">
                                若有任何問題，歡迎洽詢稽核室！謝謝！</td>
                        </tr>
                    </table>
                    <table id="tbKeeperForZ" style="width: 295px; display: none; border: #000000" class="s9lh14ls1"
                        border="1" cellpadding="2" cellspacing="0">
                        <tr>
                            <td align="center" colspan="2" style="height: 22px">
                                印鑑保管人參考表</td>
                        </tr>
                        <tr style="background-color: #f1f1f1;">
                            <td>
                                類別</td>
                            <td>
                                保管單位</td>
                        </tr>
                        <tr>
                            <td>
                                財務章</td>
                            <td>
                                財務部主管</td>
                        </tr>
                        <tr>
                            <td>
                                公章</td>
                            <td>
                                副總經理</td>
                        </tr>
                        <tr>
                            <td>
                                法人章</td>
                            <td>
                                副總經理</td>
                        </tr>
                        <tr>
                            <td style="height: 21px">
                                合同專用章</td>
                            <td style="height: 21px">
                                副總經理</td>
                        </tr>
                        <tr>
                            <td>
                                發票專用章</td>
                            <td>
                                財務部主管</td>
                        </tr>
                        <tr>
                            <td>
                                總經理章</td>
                            <td>
                                副總經理</td>
                        </tr>
                        <tr>
                            <td>
                                收發章</td>
                            <td>
                                行政部主管</td>
                        </tr>
                        <tr>
                            <td>
                                單位印章</td>
                            <td>
                                行政部主管</td>
                        </tr>
                        <tr>
                            <td>
                                工地專用章</td>
                            <td>
                                工地主任</td>
                        </tr>
                        <tr>
                            <td>
                                竣工圖章</td>
                            <td>
                                工地主任</td>
                        </tr>
                        <tr>
                            <td>
                                其他</td>
                            <td>
                                申請人指定</td>
                        </tr>
                        <tr>
                            <td colspan="2">
                                若有任何問題，歡迎洽詢稽核室！謝謝！</td>
                        </tr>
                    </table>

                    <div class="row TBborder " runat="server">
                            <div class="col-12 Title bg-gray d-flex justify-content-start text-left">
                                <%--<aspxform:XLabel ID="lblStage1Title" runat="server" CssClass="fw-bold"></aspxform:XLabel>--%>
                                 ■<%=PageLangs.Get("EForm023_remark", "申請事由及用途說明")%>
                            </div> 
                        </div>
                        <div class="row TBborder " runat="server">
                            <div class="col-12 ContentB d-flex align-items-center pt-1 pb-1">
                                <aspxform:XTextBox ID="txtAnomaly" runat="server" Rows="6" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            </div>
                        </div>
                    <div class="row TBborder " runat="server">
                            <div class="col-12 Title bg-gray d-flex justify-content-start text-left">
                                 ■<%=PageLangs.Get("EForm217_remark", "刻印內容")%>
                            </div> 
                        </div>
                        <div class="row TBborder " runat="server">
                            <div class="col-12 ContentB d-flex align-items-center pt-1 pb-1">
                                <aspxform:XTextBox ID="XTextBox5" runat="server" Rows="6" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            </div>
                        </div>
                    <div class="row TBborder " runat="server">
                            <div class="col-12 Title bg-gray d-flex justify-content-start text-left">
                                 ■<%=PageLangs.Get("EForm217_remark", "刻印格式說明")%>
                            </div> 
                        </div>
                        <div class="row TBborder " runat="server">
                            <div class="col-12 ContentB d-flex align-items-center pt-1 pb-1">
                                <aspxform:XTextBox ID="XTextBox6" runat="server" Rows="6" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            </div>
                        </div>

                     <br />
                    <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <span><%=PageLangs.Get("eform023_Gist", "主旨")%></span>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="txtGist" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                        </div>
                    <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <span><%=PageLangs.Get("eform023_Description", "說明")%></span>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="txtDescription" runat="server" Rows="8" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                        </div>


                    

                    <br />

                    <div class="mt-4">
                        <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server" ReadOnly="false" IsShowUploader="true"/>
                        <uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server" ReadOnly="false" />
                        <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server" ReadOnly="false" />
                            <div class="not007" id="DesignRemark" >
                                <h2 class="SubTitle" style="color:#831E16"><%=PageLangs.Get("EForm023_caption1", "若欲用印文件與原用印申請說明不符，印章保管人將退回此流程，請發起人重起簽核流程")%>
                                </h2>                        
                            </div>
                        <uc3:uceSignHistory ID="uceSignHistory" runat="server" />
                        <uc3:uceFormComment ID="uceFormComment" runat="server" />
                        <uc3:ucFlowMetro ID="ucFlowMetro" runat="server" />
                        <uc3:uceFormApply ID="uceFormApply" runat="server" HasSave="True"/>
                    </div>
                </div>
            </section>


            <footer>
            </footer>
            <div>
                <input type="hidden" id="hidBpStation" runat="server">
                <input type="hidden" id="hidIsShowApproveType" runat="server" />
                <input type="hidden" id="hfCocode" runat="server">
            </div>
            <div Style="display: none">
                
            </div>
            <div>
            </div>
        </div>
        <uc3:loading id="ucLoading" runat="server"></uc3:loading>
        <script type="text/javascript">
            $(document).ready(function () {
                TOPCO.FnBeforeDraft = function (data) {
                    //暫存前事件
                    return applyDoTransaction(data);
                }
                TOPCO.FnBeforeSubmit = function (data) {
                    return applyDoTransaction(data);
                }

            });
            TOPCO.FnsReady.push(function () {
                //表單載入後事件
                TOPCO.lockRejectForm(); //退件後會將所有欄位(BPM控件)設定為唯讀
            });
            //必填欄位
            validateMsg = {
                ddlSealTypeIdValue: '<%= PageLangs.Get("eform023_SealTypeIdValue","請選擇用印種類") %>',
                ddlDocumentTypeIdValue: '<%= PageLangs.Get("eform023_DocumentTypeIdValue","請選擇文件性質") %>',
                txtGistValue: '<%= PageLangs.Get("eform023_GistValue","主旨必填") %>',
                txtDescriptionValue: '<%= PageLangs.Get("eform023_DescriptionValue","說明必填") %>',
                uctProjValue: '<%= PageLangs.Get("eform021_validate_uctProj","請選擇專案案號！") %>',
                AttachFilesValue: '<%= PageLangs.Get("eform023_AttachFilesValue","請上傳附件") %>',

            };
            valueText = {
                titleText: '<%= PageLangs.Get("eform023_titleText", "公函審閱用印")%>',
                yes: '<%= PageLangs.Get("eform023_yes", "是")%>',
                no: '<%= PageLangs.Get("eform023_no", "否")%>',

            };
        </script>
    </form>
</body>
</html>
