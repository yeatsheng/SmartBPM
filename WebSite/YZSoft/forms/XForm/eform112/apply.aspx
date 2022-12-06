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

<%--有用到AutoComplete要加--%>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcSelectEmp.ascx" TagPrefix="uc3" TagName="UcSelectEmp" %>
<script runat="server">

    protected void Page_Load(object sender, EventArgs e)
    {
        var masterTable = "FRM112";
        var srv = new FRM112Service(_dbSrv);
        var formName = PageLangs.Get("EFormName_112", "郵件收發單");
        Title = formName;
        uceFormHeader.FormName = formName;

        // 多國語處理
        InitializeLang();

        var formData = GetFormData<Form112Data>();
        if (formData != null)
        {
            //UcAtcSelectEmp.CoCode = formData.FRM112.ChangeEmpCocode;
            //UcAtcInDeptno.CoCode = formData.FRM049.NewCocode;
            //UcAtcInLeader.CoCode = formData.FRM049.NewCocode;
        }

        rblMailSource.XDataBind = rblMailSource.GetBPMBindingString(masterTable);
        rblMailType.XDataBind = rblMailType.GetBPMBindingString(masterTable);
        dtpAcceptDate.XDataBind = dtpAcceptDate.GetBPMBindingString(masterTable);
        txtMailNumber.XDataBind = txtMailNumber.GetBPMBindingString(masterTable);
        txtExpressCompany.XDataBind = txtExpressCompany.GetBPMBindingString(masterTable);
        txtPieces.XDataBind = txtPieces.GetBPMBindingString(masterTable);
        txtFromDescription.XDataBind = txtFromDescription.GetBPMBindingString(masterTable);
        ddlFromLocation.XDataBind = ddlFromLocation.GetBPMBindingString(masterTable);
        ddlToLocation.XDataBind = ddlToLocation.GetBPMBindingString(masterTable);
        atcFrom.XDataBindText = atcFrom.GetBPMBindingString(tableName: masterTable, colName: "FromName");
        atcFrom.XDataBindValue = atcFrom.GetBPMBindingString(tableName: masterTable, colName: "FromID");
        atcFrom.Columns.Add(new AutoCompleteColumn { BaseFieldName = "deptno", Title = PageLangs.Get("eform112_deptno", "部門簡稱") });
        atcFrom.Columns.Add(new AutoCompleteColumn { BaseFieldName = "deptabbv", Title = PageLangs.Get("eform112_deptabbv", "部門中文")});
        atcFrom.Columns.Add(new AutoCompleteColumn { BaseFieldName = "empno", Title = PageLangs.Get("eform112_empno", "工號")});
        atcFrom.Columns.Add(new AutoCompleteColumn { BaseFieldName = "empnamec", Title = PageLangs.Get("eform112_empnamec", "中文姓名") });

        atcTo.XDataBindText = atcTo.GetBPMBindingString(tableName: masterTable, colName: "ToName");
        atcTo.XDataBindValue = atcTo.GetBPMBindingString(tableName: masterTable, colName: "ToID");
        atcTo.Columns.Add(new AutoCompleteColumn { BaseFieldName = "deptno", Title = PageLangs.Get("eform112_deptno", "部門簡稱") });
        atcTo.Columns.Add(new AutoCompleteColumn { BaseFieldName = "deptabbv", Title = PageLangs.Get("eform112_deptabbv", "部門中文")});
        atcTo.Columns.Add(new AutoCompleteColumn { BaseFieldName = "empno", Title = PageLangs.Get("eform112_empno", "工號")});
        atcTo.Columns.Add(new AutoCompleteColumn { BaseFieldName = "empnamec", Title = PageLangs.Get("eform112_empnamec", "中文姓名") });

        //11/11新增
        //hidMailSource.Express = string.Format("javascript('MailsourceSelectChange123',{0})", rblMailSource.XDataBind);
        //hidMailSource.HiddenExpress = string.Format("javascript('MailsourceSelectChange123',{0})", rblMailSource.XDataBind);

        //HiddenExpress=>顯示不顯示
        //hidMailSource.HiddenExpress = string.Format("javascript('MailTypeOpen',{0})", rblMailSource.XDataBind);
        disMailType.DisableExpress = string.Format("javascript('MailTypeOpen',{0})", rblMailSource.XDataBind);

        //hidMailSource.Express = string.Format("javascript('MailTypeClose',{0})", rblMailSource.XDataBind);
        //hidMailSource.HiddenExpress = string.Format("javascript('MailTypeClose',{0})", rblMailSource.XDataBind);
        Bind(srv);
    }
    /// <summary>
    /// 資料繫結
    /// </summary>
    private void Bind(FRM112Service srv)
    {
        LoginUser.CoCode = "";

        //寄信人function
        atcFrom.DataSource = srv.GetFrom();//service裡面的sql
        atcFrom.DataBind();
        //收信人function
        //atcTo.DataSource = srv.GetTo(LoginUser.UserID);//LoginUser.UserID先抓登入人員工號給FRM012Service
        atcTo.DataSource = srv.GetTo();
        atcTo.DataBind();

        ddlFromLocation.DataSource = srv.GetLocation();
        ddlFromLocation.DataBind();
        ddlFromLocation.Items.Insert(0, new ListItem("", ""));

        ddlToLocation.DataSource = srv.GetLocation();
        ddlToLocation.DataBind();
        ddlToLocation.Items.Insert(0, new ListItem("", ""));//下拉選單起始空

    }
    /// <summary>
    /// 初始化多語系
    /// </summary>
    private void InitializeLang()
    {
        //郵件來源
        foreach (ListItem listItem in rblMailSource.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("EForm112_MailSource_{0}", listItem.Value), listItem.Text);
        }
        //郵件類別
        foreach (ListItem listItem in rblMailType.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("EForm112_MailType_{0}", listItem.Value), listItem.Text);
        }
    }

</script>
<!DOCTYPE html>
<html lang="en" xmlns:xform="xmlns:xform">
<head runat="server">
    <title><%=PageLangs.Get("eform112_FormName", "郵件收發單")%></title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1, maximum-scale=0.5" />
    <link rel="stylesheet" href="../../style/eForm/style.css?20220713001">
    <link href="../../style/eForm/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../../style/eForm/all.css">

    <script src="../../scripts/jquery-3.5.1.min.js"></script>
    <script src="../../scripts/eForm/bootstrap.bundle.min.js"></script>
    <script src="../../scripts/eForm/Base.min.js?20220624001"></script>
    <script src="../../scripts/eForm/eform112.js?20221110002"></script>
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
                    
                    
                    
                    <div class="row TBborder mt-4">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm112_MailSource", "郵件來源")%>：
                        </div>
                        <div class="col-10 ContentB">
                            <div class="col-12 tr-box">
                                <aspxform:XTextBox ID="disMailSource" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XRadioButtonList ID="rblMailSource" runat="server" RepeatDirection="Horizontal">
                                    <asp:ListItem Value="1" id="rblMailSource_1" type="radio" name="MailSoureOptions" Text="內部" Selected="True"></asp:ListItem>
                                    <asp:ListItem Value="2" id="rblMailSource_2" type="radio" name="MailSoureOptions" Text="外部"></asp:ListItem>
                                </aspxform:XRadioButtonList>
                            </div>
                        </div>
                        </div>
                        <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm112_MailType", "郵件類別")%>：
                        </div>
                        <div class="col-10 ContentB">
                            <div class="col-12 tr-box"> <%--radio同一個name只能一個被選，可以透過 :checked 選取器幫我們選出被使用者選取的項目--%>
                                <aspxform:XTextBox ID="disMailType" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XRadioButtonList ID="rblMailType" runat="server" RepeatDirection="Horizontal">
                                    <asp:ListItem Value="1" id="rblMailType_1" name="MailTypeOptions" Text="公務車文件" Selected="True"></asp:ListItem>
                                    <asp:ListItem Value="2" id="rblMailType_2" name="MailTypeOptions" Text="掛號" ></asp:ListItem>
                                    <asp:ListItem Value="3" id="rblMailType_3" name="MailTypeOptions" Text="快遞" ></asp:ListItem>
                                    <asp:ListItem Value="4" id="rblMailType_4" name="MailTypeOptions" Text="資產標籤" ></asp:ListItem>
                                </aspxform:XRadioButtonList>
                            </div>
                        </div>
                    </div>

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm112_AcceptDate", "登錄日期")%>：
                        </div>
                        <div class="col-4 ContentA AlignL">
                               <aspxform:XDateTimePicker ID="dtpAcceptDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />                               
                        </div>
                        
                        <!--申請欄位-->
                        <div class="col-2 Title bg-gray">	
                            <%=PageLangs.Get("EForm112_Pieces", "件數")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="txtPieces" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm112_MailNumber", "郵件號碼")%>：
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="txtMailNumber" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                        <div class="col-2 Title bg-gray">	
                            <%=PageLangs.Get("EForm112_ExpressCompany", "快遞公司")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="txtExpressCompany" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm112_sender", "寄信人")%>：                           
                        </div>
                       
                        <div class="col-4 ContentA AlignL">
                            <div class="col-9">
                                <div class="DownText">
                                    <cc1:AutoComplete ID="atcFrom" TextField="empnamec" ValueField="empno" runat="server" SearchField="empno,empnamec,empnamee" 
                                    OnClientSelectedValueChanged="function(){$('#btnAdd').focus();}">
                                    <%--<Columns>
                                        <cc1:AutoCompleteColumn BaseFieldName="deptno" HorizontalAlign="Center" Width="100px"
                                            Title="部門簡稱" />
                                        <cc1:AutoCompleteColumn BaseFieldName="deptabbv" HorizontalAlign="Center" Width="100px"
                                            Title="部門中文" />
                                        <cc1:AutoCompleteColumn BaseFieldName="empno" HorizontalAlign="Center" Width="100px"
                                            Title="工號" />
                                        <cc1:AutoCompleteColumn BaseFieldName="empnamec" HorizontalAlign="Center" Width="100px"
                                            Title="中文姓名" />
                                    </Columns>--%>
                                </cc1:AutoComplete>
                                </div>
                            </div>
                        </div>
                        <div class="col-2 Title bg-gray">	
                            <%=PageLangs.Get("EForm112_FromLocation", "寄信人所在地")%>                          
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XDropDownList ID="ddlFromLocation" runat="server" DataTextField="LOC_DESC" DataValueField="LOC_DESC"></aspxform:XDropDownList>
                        </div>
                    </div>
            
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm112_receive", "收信人")%>：                           
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <div class="col-9">
                                <div class="DownText">
                                    <cc1:AutoComplete ID="atcTo" TextField="empnamec" ValueField="empno" runat="server" SearchField="empno,empnamec,empnamee" >
                                    <%--<Columns>
                                        <cc1:AutoCompleteColumn BaseFieldName="deptno" HorizontalAlign="Center" Width="100px"
                                            Title="部門簡稱" />
                                        <cc1:AutoCompleteColumn BaseFieldName="deptabbv" HorizontalAlign="Center" Width="100px"
                                            Title="部門中文" />
                                        <cc1:AutoCompleteColumn BaseFieldName="empno" HorizontalAlign="Center" Width="100px"
                                            Title="工號" />
                                        <cc1:AutoCompleteColumn BaseFieldName="empnamec" HorizontalAlign="Center" Width="100px"
                                            Title="中文姓名" />
                                    </Columns>--%>
                                </cc1:AutoComplete>
                                </div>
                            </div>
                        </div>
                   
                        <div class="col-2 Title bg-gray">	
                            <%=PageLangs.Get("EForm112_ToLocation", "收信人所在地")%>                          
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XDropDownList ID="ddlToLocation" runat="server" DataTextField="LOC_DESC" DataValueField="LOC_DESC"></aspxform:XDropDownList>                        
                        </div>
                    </div>                 

                    <div class="mt-4">
                        <!-- 各表單內容 -->
                    <%--<uc3:ucUsereFormHistory id="ucUsereFormHistory" runat="server"></uc3:ucUsereFormHistory>--%>
                    <uc3:uceSignHistory id="uceSignHistory" runat="server"></uc3:uceSignHistory>
                        </div>
                    <div class="row TBborder">
                        <div class="col-12 Title bg-gray">
                            <%=PageLangs.Get("EForm112_caption", "說明")%>：
                        </div>
                        <div class="col-12 ContentB">
                            <aspxform:XTextBox ID="txtFromDescription" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>

                    <div class="not007">
                        <h2 class="SubTitle" style="color:#831E16"><%=PageLangs.Get("EForm112_caption", "說明：")%>
                        </h2>
                        <p class="ListText font-red" style="color:#831E16">
                            <%=PageLangs.Get("EForm112_caption_1", "1、同仁如有公務車文件傳送需求，請事先填寫。")%>
                        </p>
                        <p class="ListText font-red" style="color:#831E16">
                            <%=PageLangs.Get("EForm112_caption_2", "2、申請時請務必填寫：件數、寄信人、寄信人所在地、收信人、收信人所在地及說明。")%>
                        </p>
                        <p class="ListText font-red" >
                            <span style="color:#831E16"><%=PageLangs.Get("EForm112_caption_31", "3、請於")%></span>
                            <span style="color:red"><%=PageLangs.Get("EForm112_caption_32", "下午四點")%></span>
                            <span style="color:#831E16"><%=PageLangs.Get("EForm112_caption_33", "前填寫完畢後將公務車文件交與總收發人員。")%></span>
                        </p>
                        <p class="ListText font-red" style="color:red">
                            <%=PageLangs.Get("EForm112_caption_4", "4、請於確定收到文件後按同意。")%>
                        </p>
                        <p class="ListText font-red" style="color:red">
                            <%=PageLangs.Get("EForm112_caption_5", "5、當郵件類別屬資產標籤時，請收件人收到資產標籤貼紙後貼於資產上，並將簽收單簽名後上傳方可歸檔。")%>
                        </p>
                        
                    </div>

                    <div class="mt-4">
                        <uc3:uceFormFileUpload id="uceFormFileUpload" runat="server"></uc3:uceFormFileUpload>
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
            </div>
            <div>
            </div>
        </div>
        <uc3:loading id="ucLoading" runat="server"></uc3:loading>       
    </form>

    <script type="text/javascript">
        $(document).ready(function () {
            //必填欄位
            validateMsg = {
                rblMailTypeValue: '<%=string.Format(PageLangs.Get("EForm_Msg_PleaseSelect", "請選擇{0}!"), PageLangs.Get("EForm112_MailType", "郵件類別"))%>',
                <%--rblMailTypeValue: '<%= PageLangs.Get("eform112_validate_rblMailType","請選擇郵件類別") %>',--%>
                txtMailNumberValue: '<%= PageLangs.Get("eform112_validate_txtMailNumberValue","請填寫郵件號碼") %>',              
                atcFromValue: '<%= PageLangs.Get("eform112_validate_atcFrom","請選擇寄信人") %>',
                atcToIDValue: '<%= PageLangs.Get("eform112_validate_atcToID","請選擇收信人") %>',
                ddlFromLocationValue: '<%= PageLangs.Get("eform112_validate_ddlFromLocation","請選擇寄信人所在地") %>',
                ddlToLocationValue: '<%= PageLangs.Get("eform112_validate_ddlToLocation","請選擇收信人所在地") %>',
                txtPiecesValue: '<%= PageLangs.Get("eform112_validate_txtPieces","件數未填") %>',
                noFromLocation: '<%= PageLangs.Get("eform112_validate_noFromLocation","請選擇寄信人所在地") %>',
                noToLocation: '<%= PageLangs.Get("eform112_validate_noToLocation","請選擇收信人所在地") %>',
                checkrblMailSource: '<%= PageLangs.Get("eform112_validate_checkrblMailSource","郵件來源為內部，只能選擇公務車文件") %>',
                checkrblMailSource2: '<%= PageLangs.Get("eform112_NOFromLocation","件數請填數值") %>',
               
            };
        });
    </script>

</body>
</html>
