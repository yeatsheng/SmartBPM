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
<%@ Register Assembly="Topco.WebUserControls" Namespace="Topco.WebUserControls.AutoComplete" TagPrefix="cc1" %>
<script runat="server">

    protected void Page_Load(object sender, EventArgs e)
    {
        var masterTable = "FRM194";
        var d1Table = "FRM194_D1";
        var srv = new FRM194Service(_dbSrv);
        var formName = PageLangs.Get("EFormName_194", "郵務登記表(郵局寄信用)");
        Title = formName;
        uceFormHeader.FormName = formName;

        // 多國語處理
        InitializeLang();

        #region BPM綁定主表資料欄位
        lblMailTypeText.XDataBind = lblMailTypeText.GetBPMBindingString(masterTable);
        dtpAcceptDate.XDataBind = dtpAcceptDate.GetBPMBindingString(masterTable);
        lblFromName.XDataBind = lblFromName.GetBPMBindingString(masterTable);

        //atcFromName.XDataBindText = atcFromName.GetBPMBindingString(tableName: masterTable, colName: "FromName");
        //atcFromName.Columns.Add(new AutoCompleteColumn { BaseFieldName = "deptno", Title = PageLangs.Get("eform112_deptno", "部門簡稱") });
        //atcFromName.Columns.Add(new AutoCompleteColumn { BaseFieldName = "deptabbv", Title = PageLangs.Get("eform112_deptabbv", "部門中文")});
        #endregion

        #region BPM綁定明細表資料欄位
        tableD1.SetGridAttr(d1Table);

        //txtToName.XDataBind = txtToName.GetBPMBindingString(d1Table);  
        lblToName.XDataBind = lblToName.GetBPMBindingString(d1Table);
        lblToAddress.XDataBind = lblToAddress.GetBPMBindingString(d1Table);
        lblRemark.XDataBind = lblRemark.GetBPMBindingString(d1Table);
        lblMailNumber.XDataBind = lblMailNumber.GetBPMBindingString(d1Table);
        dtpSendDate.XDataBind = dtpSendDate.GetBPMBindingString(d1Table);
        lblMailMoney.XDataBind = lblMailMoney.GetBPMBindingString(d1Table);

        

        #endregion


        Bind(srv);
    }
    /// <summary>
    /// 資料繫結
    /// </summary>
    private void Bind(FRM194Service srv)
    {
        //取得系統種類
        //ddlMailTypeID.DataSource = srv.GetMailType();
        //ddlMailTypeID.DataBind();
        //ddlMailTypeID.Items.Insert(0, new ListItem("", ""));//下拉選單起始空
        //取得費用分攤部門
        //atcFromName.DataSource = srv.GetFromName();//service裡面的sql
        //atcFromName.DataBind();

    }
    /// <summary>
    /// 初始化多語系
    /// </summary>
    private void InitializeLang()
    {
        ////郵件來源
        //foreach (ListItem listItem in rblMailSource.Items)
        //{
        //    listItem.Text = PageLangs.Get(string.Format("EForm112_MailSource_{0}", listItem.Value), listItem.Text);
        //}
        ////郵件類別
        //foreach (ListItem listItem in rblMailType.Items)
        //{
        //    listItem.Text = PageLangs.Get(string.Format("EForm112_MailType_{0}", listItem.Value), listItem.Text);
        //}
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
    <script src="../../scripts/eForm/eform194.js?20221221002"></script>
</head>
<body>
    <form runat="server">
        <div class="bpm-form" runat="server">
            <HEADER class="header">
                <uc3:uceFormHeader id="uceFormHeader" runat="server"></uc3:uceFormHeader>
            </HEADER>
            <SECTION class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR id="uceFormApplyInfoHR" runat="server" DisplayStyle="" ReadOnly="true"></uc3:uceFormApplyInfoHR>
                    
                    <div class="row TBborder mt-4">
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm194_MailTypeID", "系統種類")%>
                            </div>
                            <div class="col-4 ContentA AlignL">
                                <%--<aspxform:XDropDownList ID="ddlMailTypeID" runat="server" DataTextField="TYPETEXT" DataValueField="TypeID" Enabled="false"></aspxform:XDropDownList>--%>
                                 <aspxform:XLabel ID="lblMailTypeText" runat="server" HiddenInput="true"></aspxform:XLabel>
                            </div>

                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm194_AcceptDate", "登錄日期")%>：
                            </div>
                            <div class="col-4 ContentA AlignL">
                                <aspxform:XDateTimePicker ID="dtpAcceptDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" Enabled="false"/>
                            </div>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm194_FromName", "費用分攤部門")%>：
                        </div>
                        <div class="col-4 ContentB">
                            <aspxform:XLabel ID="lblFromName" runat="server" HiddenInput="true"></aspxform:XLabel>
                        </div>
                    </div>

                    <table class="table table-bordered" id="tableD1" runat="server">
                        <thead class="table-secondary">
                            <tr>
                                <th class="tg-0pky table-warning" style="padding: 10px"><%= PageLangs.Get("eform194_DocSeq","序號") %></th>
                                <th class="tg-0pky table-warning"><%= PageLangs.Get("eform194_ToName","收件人") %></th>
                                <th class="tg-0pky table-secondary"><%= PageLangs.Get("eform194_ToAddress","收件地址") %></th>
                                <th class="tg-0pky table-danger"><%= PageLangs.Get("eform194_Remark","備註") %></th>
                                <th class="tg-0pky table-warning"><%= PageLangs.Get("eform194_MailNumber","郵件號碼") %></th>
                                <th class="tg-0pky table-secondary"><%= PageLangs.Get("eform194_SendDate","寄件日期") %></th>
                                <th class="tg-0pky table-danger"><%= PageLangs.Get("eform194_MailMoney","金額") %></th>
                            </tr>

                        </thead>
                        <tbody>
                            <tr>
                                <td>
                                    <aspxform:XGridLineNo ID="xgdDocSeq" runat="server" BorderStyle='None' BorderWidth="1" TextAlign='Center' Width='100%'></aspxform:XGridLineNo></td>
                                <td class="tg-0pky table-light">
                                    <aspxform:XLabel ID="lblToName" runat="server" Text="Label"></aspxform:XLabel>
                                </td>
                                <td class="tg-0pky table-light">
                                    <aspxform:XLabel ID="lblToAddress" runat="server" Text="Label"></aspxform:XLabel>
                                </td>
                                <td class="tg-0pky table-light">
                                    <aspxform:XLabel ID="lblRemark" runat="server" Text="Label"></aspxform:XLabel>
                                </td>
                                <td class="tg-0pky table-light">
                                    <aspxform:XLabel ID="lblMailNumber" runat="server" Text="Label"></aspxform:XLabel>
                                </td>
                                <td class="tg-0pky table-light">
                                    <aspxform:XDateTimePicker ID="dtpSendDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1"  Enabled="false"/>                                    
                                </td>
                                <td class="tg-0pky table-light">
                                    <aspxform:XLabel ID="lblMailMoney" runat="server" Text="Label"></aspxform:XLabel>
                                </td>

                            </tr>

                        </tbody>
                    </table>
                    <div class="mt-4">
                    <uc3:uceSignHistory id="uceSignHistory" runat="server"></uc3:uceSignHistory>
                        </div>


                    <div class="not007">
                        <h2 class="SubTitle" style="color:#831E16"><%=PageLangs.Get("EForm112_caption", "說明：")%>
                        </h2>
                        <p class="ListText font-red" style="color:#831E16">
                            <span style="color:#831E16"><%=PageLangs.Get("EForm194_caption_1", "1、收信截止時間為每日")%></span>
                            <span style="color:red"><%=PageLangs.Get("EForm194_caption_11", "下午三點。")%></span>
                        </p>
                        <p class="ListText font-red" style="color:#831E16">
                            <%=PageLangs.Get("EForm194_caption_2", "2、包裹與快捷郵件，請至一樓櫃台填寫郵局三聯與五聯單。")%>
                        </p>
                        <p class="ListText font-red" style="color:#831E16">
                            <%=PageLangs.Get("EForm194_caption_3", "3、同仁可於歸檔夾查詢寄件相關資訊。")%>
                        </p>
                        <p class="ListText font-red" style="color:#831E16">
                            <%=PageLangs.Get("EForm112_caption_4", "4、財務用(大宗掛號)至少需20筆以上的收件資料。")%>
                        </p>
                        
                            </div>


                    <div class="mt-4">
                        <%--<uc3:uceFormFileUpload id="uceFormFileUpload" runat="server"></uc3:uceFormFileUpload>--%>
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
        <script type="text/javascript">
		TOPCO.FnBeforeDraft = function (data) {
			//暫存前事件
            //return applyDoTransaction(data);
		}

		TOPCO.FnBeforeSubmit = function (data) {
			//送件前事件
            return applyDoTransaction(data);
		}
		
		TOPCO.FnsReady.push(function () {
			//表單載入後事件
        });
        </script>
    </form>


    <script type="text/javascript">
        $(document).ready(function () {
            //必填欄位
            validateMsg = {
                
                SendDateValue: '<%= PageLangs.Get("eform194_validate_MailMoneyValue","寄件日期為空，請在郵務管理平台填寫好收件人資訊後，再進行表單簽核！") %>',
                MailNumberValue: '<%= PageLangs.Get("eform194_validate_MailMoneyValue","郵件號碼為空，請在郵務管理平台填寫好收件人資訊後，再進行表單簽核！") %>',
                MailMoneyValue: '<%= PageLangs.Get("eform194_validate_MailMoneyValue","金額為空，請在郵務管理平台填寫好收件人資訊後，再進行表單簽核！") %>',


            };
        });
    </script>

</body>


</html>
