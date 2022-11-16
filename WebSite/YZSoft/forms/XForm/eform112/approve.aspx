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
<script runat="server">

    protected void Page_Load(object sender, EventArgs e)
    {
        var masterTable = "FRM112";
        var srv = new FRM112Service(_dbSrv);
        var formName = PageLangs.Get("EFormName_112", "郵件收發單");
        Title = formName;
        uceFormHeader.FormName = formName;
        var bpStation = GetBPstation();
        //var formData = GetFormData<Form112Data>();

        //A-收信人顯示簽收人欄位、簽收日期
        if (bpStation.Equals("A"))
        {
            txtSignerName.Visible = true;
            //divEditSigner.Visible = true;
            //txtSignerName.XDataBind = LoginUser.UserName; 

            txtSignerName.XDataBind = lblToName.GetBPMBindingString(tableName: masterTable, colName: "ToName");
            dptSignDate.XDataBind = dptSignDate.GetBPMBindingString(masterTable);

            //atcSigner.XDataBindText = atcSigner.GetBPMBindingString(tableName: masterTable, colName: "SignerName");
            //atcSigner.XDataBindValue = atcSigner.GetBPMBindingString(tableName: masterTable, colName: "SignerID");

            //atcSigner.DataSource = srv.GetTo();
            //atcSigner.DataBind();

        }
        else {
            lblSignerName.Visible = true;
            //atcSigner.Visible = false;
            lblSignDate.Visible = true;
            //divEditSigner.Visible = false;
            //lblSignerName.Visible = false;
            dptSignDate.Visible = false;
            lblSignerName.XDataBind = lblSignerName.GetBPMBindingString(tableName: masterTable, colName: "SignerName");
            //lblSignDate.XDataBind = lblSignDate.GetBPMBindingString(masterTable);

            hidSignDate.XDataBind = hidSignDate.GetBPMBindingString(masterTable);
            hidSignDate.HiddenExpress = string.Format("javascript('genDateLabel',{0})", hidSignDate.XDataBind);//轉日期格式
        }


        //多國語處理
        InitializeLang();

        //var formData = GetFormData<Form112Data>();
        //if (formData != null)
        //{
        //    //UcAtcSelectEmp.CoCode = formData.FRM112.ChangeEmpCocode;
        //    //UcAtcInDeptno.CoCode = formData.FRM049.NewCocode;
        //    //UcAtcInLeader.CoCode = formData.FRM049.NewCocode;
        //}

        rblMailSource.XDataBind = rblMailSource.GetBPMBindingString(masterTable);
        rblMailType.XDataBind = rblMailType.GetBPMBindingString(masterTable);

        //dtpAcceptDate.XDataBind = dtpAcceptDate.GetBPMBindingString(masterTable);
        //lblAcceptDate.Visible = true;
        lblAcceptDate.XDataBind = lblAcceptDate.GetBPMBindingString(masterTable);
        lblAcceptDate.HiddenExpress = string.Format("javascript('genAcceptDate',{0})", lblAcceptDate.XDataBind);

        hidAcceptDate.XDataBind = hidAcceptDate.GetBPMBindingString(masterTable);
        hidAcceptDate.HiddenExpress = string.Format("javascript('genDateLabel',{0})", hidAcceptDate.XDataBind);

        lblMailNumber.XDataBind = lblMailNumber.GetBPMBindingString(masterTable);
        lblExpressCompany.XDataBind = lblExpressCompany.GetBPMBindingString(masterTable);
        lblPieces.XDataBind = lblPieces.GetBPMBindingString(masterTable);
        txtFromDescription.XDataBind = txtFromDescription.GetBPMBindingString(masterTable);

        lblFromLocation.XDataBind = lblFromLocation.GetBPMBindingString(masterTable);
        lblToLocation.XDataBind = lblToLocation.GetBPMBindingString(masterTable);
        lblFromName.XDataBind = lblFromName.GetBPMBindingString(masterTable);

        lblToName.XDataBind = lblToName.GetBPMBindingString(masterTable);



        Bind(srv);
    }
    /// <summary>
    /// 資料繫結
    /// </summary>
    private void Bind(FRM112Service srv)
    {
        LoginUser.CoCode = "";

        //寄信人function
        //atcFrom.DataSource = srv.GetFrom();//service裡面的sql
        //atcFrom.DataBind();
        //收信人function
        //atcOD.DataSource = srv.GetOD(LoginUser.UserID);//LoginUser.UserID先抓登入人員工號給FRM012Service
        //atcTo.DataSource = srv.GetTo();
        //atcTo.DataBind();

        //atcSigner.DataSource = srv.GetTo();
        //atcSigner.DataBind();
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
        //EForm112_MailType_01", "公務車文件"
        //EForm112_MailType_02", "掛號"
        //EForm112_MailType_03", "快遞"
        //EForm112_MailType_04", "資產標籤"

    }
</script>
<!DOCTYPE html>
<html lang="en" xmlns:xform="xmlns:xform">
<head runat="server">
    <title><%=PageLangs.Get("eform112_FormName", "郵件收發單")%></title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1, maximum-scale=0.5" />
    <link rel="stylesheet" href="../../style/eForm/style.css?20220608001">
    <link href="../../style/eForm/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../../style/eForm/all.css">

    <script src="../../scripts/jquery-3.5.1.min.js"></script>
    <script src="../../scripts/eForm/bootstrap.bundle.min.js"></script>
    <script src="../../scripts/eForm/Base.min.js?20220624001"></script>
    <script src="../../scripts/eForm/eform112.js?20221025002"></script>
</head>
<body>
    <form runat="server">
        <div class="bpm-form" runat="server">
            <HEADER class="header">
                <uc3:uceFormHeader id="uceFormHeader" runat="server"></uc3:uceFormHeader>
            </HEADER>
            <SECTION class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR id="uceFormApplyInfoHR" runat="server" DisplayStyle="D" ReadOnly="true"></uc3:uceFormApplyInfoHR>
                    <div class="row TBborder mt-4">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm112_MailSource", "郵件來源")%>：
                        </div>
                        <div class="col-10 ContentB">
                            <div class="col-12 tr-box">
                                    <aspxform:XRadioButtonList ID="rblMailSource" runat="server" RepeatDirection="Horizontal" Enabled="false">
                                        <asp:ListItem Value="1" Text="內部"></asp:ListItem>
                                        <asp:ListItem Value="2" Text="外部"></asp:ListItem>
                                    </aspxform:XRadioButtonList>                                                                             
                            </div>
                        </div>
                        </div>
                        <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm112_MailType", "郵件類別")%>：
                        </div>
                        <div class="col-10 ContentB">
                            <div class="col-12 tr-box">
                                <aspxform:XRadioButtonList ID="rblMailType" runat="server" RepeatDirection="Horizontal" Enabled="false">
                                    <asp:ListItem Value="1" Text="公務車文件"></asp:ListItem>
                                    <asp:ListItem Value="2" Text="掛號"></asp:ListItem>
                                    <asp:ListItem Value="3" Text="快遞"></asp:ListItem>
                                    <asp:ListItem Value="4" Text="資產標籤"></asp:ListItem>
                                </aspxform:XRadioButtonList>
                            </div>
                        </div>
                    </div>

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm112_AcceptDate", "登錄日期")%>：
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XLabel ID="lblAcceptDate" runat="server" Text="" ></aspxform:XLabel>
                            <aspxform:XTextBox ID="hidAcceptDate" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
                        
                        <!--申請欄位-->
                        <div class="col-2 Title bg-gray">	
                            <%=PageLangs.Get("EForm112_Pieces", "件數")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XLabel ID="lblPieces" runat="server" Text="" ></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm112_MailNumber", "郵件號碼")%>：
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XLabel ID="lblMailNumber" runat="server" Text=""></aspxform:XLabel>
                        </div>
                        <div class="col-2 Title bg-gray">	
                            <%=PageLangs.Get("EForm112_ExpressCompany", "快遞公司")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XLabel ID="lblExpressCompany" runat="server" Text=""></aspxform:XLabel>
                        </div>
                    </div>

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm112_sender", "寄信人")%>：                           
                        </div>
                       
                        <div class="col-4 ContentA AlignL">
                                <aspxform:XLabel ID="lblFromName" runat="server" Text=""></aspxform:XLabel>
                        </div>
                       

                        <div class="col-2 Title bg-gray">	
                            <%=PageLangs.Get("EForm112_FromLocation", "寄信人所在地")%>                          
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XLabel ID="lblFromLocation" runat="server" Text="Label"></aspxform:XLabel>
                            <%--<aspxform:XLabel ID="lbFromLocation" runat="server"></aspxform:XLabel>--%>
                        </div>
                    </div>
            

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm112_receive", "收信人")%>：                           
                        </div>
                        <div class="col-4 ContentA AlignL" >
                                <aspxform:XLabel ID="lblToName" runat="server" Text=""></aspxform:XLabel>
                        </div>
                   
                        <div class="col-2 Title bg-gray">	
                            <%=PageLangs.Get("EForm112_ToLocation", "收信人所在地")%>                          
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XLabel ID="lblToLocation" runat="server" Text="Label"></aspxform:XLabel>
                        </div>
                    </div>

                    <div class="row TBborder" >
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm112_SignerID", "簽收人")%>：
                        </div>
                        <div class="col-4 ContentA AlignL">
                                    <aspxform:XLabel ID="lblSignerName" runat="server" Text="" visible="false"></aspxform:XLabel>
                            <aspxform:XTextBox ID="txtSignerName" runat="server" BorderColor="#DCDCDC" BorderWidth="1" visible="false"></aspxform:XTextBox>
                        </div>
                        <%--<div class="col-4 ContentA AlignL">
                            <aspxform:XLabel ID="lblSignerName" runat="server" Text="" visible="false"></aspxform:XLabel>
                            <aspxform:XTextBox ID="txtSignerName" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1" visible="false"></aspxform:XTextBox>
                        </div>--%>
                        <div class="col-2 Title bg-gray">	
                            <%=PageLangs.Get("EForm112_SignDate", "簽收日期")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XLabel ID="lblSignDate" runat="server" Text="" visible="false"></aspxform:XLabel>
                            <aspxform:XDateTimePicker ID="dptSignDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" /> 
                            <aspxform:XTextBox ID="hidSignDate" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
                    </div>

                    <%--<div class="row TBborder">
                        <div class="col-12 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm006_DescContent", "說明")%>
                        </div>
                    
                    </div>--%>
                    

                    <div class="mt-4">
                        <!-- 各表單內容 -->
                    <%--<uc3:ucUsereFormHistory id="ucUsereFormHistory" runat="server"></uc3:ucUsereFormHistory>--%>
                    <uc3:uceSignHistory id="uceSignHistory" runat="server"></uc3:uceSignHistory>
                        </div>
                    <div class="row TBborder">
                        <div class="col-12 Title bg-gray">
                            <%=PageLangs.Get("EForm006_DescContent", "說明")%>：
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
                            <span style="color:#831E16"><%=PageLangs.Get("EForm112_caption_32", "前填寫完畢後將公務車文件交與總收發人員。")%></span>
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
            </div>
        </div>
        <uc3:loading id="ucLoading" runat="server"></uc3:loading>       
    </form>
    <script type="text/javascript">
        $(document).ready(function () {
            //必填欄位
            validateMsg = {
                <%--txtRemarkValue: '<%= PageLangs.Get("eform012_validate_txtRemark","請填寫備註") %>',--%>


                <%--CosignUserValue: '<%= PageLangs.Get("eform006_validate_CosignUser","請填寫會簽人員") %>',--%>
                <%--DropDownList(029方法)
                noSystemName: '<%=string.Format(PageLangs.Get("EForm_Msg_PleaseSelect", "請選擇{0}!"), PageLangs.Get("EForm029_SystemName", "系統名稱"))%>',--%>

            };
        });
    </script>
</body>
</html>
