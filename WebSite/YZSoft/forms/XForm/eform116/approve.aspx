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

    protected void Page_Load(object sender, EventArgs e)
    {
        var masterTable = "FRM116";
        var d1Table = "FRM116_D1";
        var srv = new FRM116Service(_dbSrv);
        var formData = GetFormData<Form116Data>();
        uceFormHeader.FormName = PageLangs.Get("eform116_FormName", "資產交接單");
        lblQuitUserTitle.InnerText=PageLangs.Get("eform116_QuitUser", "離職同仁");
        lblPointSendUserTitle.InnerText=PageLangs.Get("eform116_AllReceriver", "交接人指派");
        lblD1Title.Text=PageLangs.Get("eform116_Assetlist", "資產清單");
        lblAsnoTitle.Text=PageLangs.Get("eform116_Asno", "資產編號");
        lblAsdescTitle.Text=PageLangs.Get("eform116_Asdesc", "資產說明");
        lblCoabbvTitle.Text=PageLangs.Get("eform116_Coabbv", "公司別");
        lblKeepdeptnonTitle.Text=PageLangs.Get("eform116_Keepdeptnon", "管理部門");
        lblKeepusernTitle.Text=PageLangs.Get("eform116_Keepusern", "原管理人");
        lblStorageTitle.Text=PageLangs.Get("eform116_Storage", "存放地點");
        lblReceriverTitle.Text=PageLangs.Get("eform116_Receriver", "交接人");
        lblNodata.Text=PageLangs.Get("eform116_NoFindDatalist", "沒有找到該離職同仁的資產清單，請重新選擇離職同仁！");
        lblDeferNote1.InnerText = PageLangs.Get("eform116_Desc", "注意事項：");
        lblDeferNote2.InnerText = PageLangs.Get("eform116_DeferNote", "1.離職人員、離職主管可視交接情況，設定變更交接人。");
        btnPointSendUser.InnerText=PageLangs.Get("eform116_AllReceriver", "交接人指派");
        lblMisTitle.InnerText = PageLangs.Get("eform116_Mis", "MIS硬體指派人");
        hidQuitUser.XDataBind = hidQuitUser.GetBPMBindingString(masterTable);
        lblQuitUserName.XDataBind = lblQuitUserName.GetBPMBindingString(masterTable);
        ddlMis.XDataBind = ddlMis.GetBPMBindingString(masterTable);
        hidPointSendUser.XDataBind = hidPointSendUser.GetBPMBindingString(masterTable);
        hidPointSendUserName.XDataBind = hidPointSendUserName.GetBPMBindingString(masterTable);
        hidDestinationUserD.XDataBind = hidDestinationUserD.GetBPMBindingString(masterTable);
        hidHasPointSendUser.XDataBind = hidHasPointSendUser.GetBPMBindingString(masterTable);

        tableD1.SetGridAttr(d1Table);
        lblAsno.XDataBind = lblAsno.GetBPMBindingString(d1Table);
        lblAsdesc.XDataBind = lblAsdesc.GetBPMBindingString(d1Table);
        lblCoabbv.XDataBind = lblCoabbv.GetBPMBindingString(d1Table);
        lblKeepdeptnon.XDataBind = lblKeepdeptnon.GetBPMBindingString(d1Table);
        lblKeepusern.XDataBind = lblKeepusern.GetBPMBindingString(d1Table);
        lblStorage.XDataBind = lblStorage.GetBPMBindingString(d1Table);
        hidReceriverName.XDataBind = hidReceriverName.GetBPMBindingString(d1Table);
        hidReceriver.XDataBind = hidReceriver.GetBPMBindingString(d1Table);
        //atcReceriver.XDataBindText = atcReceriver.GetBPMBindingString(tableName: d1Table, colName: "ReceriverName");
        //atcReceriver.XDataBindValue = atcReceriver.GetBPMBindingString(tableName: d1Table, colName: "Receriver");
       // hidPointSendUser.Express = string.Format("javascript('MisChange',{0})", ddlMis.XDataBind);

        hidBpStation.Value = GetBPstation();
        if (GetBPstation().Equals("A")||GetBPstation().Equals("B"))
        {
            PointSendUserBind(srv);
        }
        //if (GetBPstation().Equals("D"))
        {
            MisBind(srv,formData);
        }
         if (Request["pid"] == null)
         {
             uceFormComment.Visible = false;
         }
    }

    /// <summary>
    /// 交接人資料繫結
    /// </summary>
    private void PointSendUserBind(FRM116Service srv)
    {
        atcDesignee.DataSource = srv.GetPointSendUser();
        atcDesignee.DataBind();
        atcReceriverTemp.DataSource = srv.GetPointSendUser();
        atcReceriverTemp.DataBind();
    }

    /// <summary>
    /// Mis資料繫結
    /// </summary>
    private void MisBind(FRM116Service srv, Form116Data formData)
    {
        var ddlMislist = srv.GetMis(formData);
        ddlMis.Items.Add(new ListItem("", ""));
        for (int i = 0; i < ddlMislist.Rows.Count; i++)
        {
            ListItem listitem = new ListItem(ddlMislist.Rows[i]["empnamec"].ToString(), ddlMislist.Rows[i]["empno"].ToString());
            ddlMis.Items.Add(listitem);
        }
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
    <script src="../../scripts/eForm/eform116.js?20240131332337313223334333531334333233333333353343333433433433326233337433333333435233333"></script>
</head>
<body>
    <form runat="server">
        <div class="bpm-form" runat="server">
            <HEADER class="header">
                <uc3:uceFormHeader id="uceFormHeader" runat="server"></uc3:uceFormHeader>
            </HEADER>
            <SECTION class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR id="uceFormApplyInfoHR" runat="server" ReadOnly="true" DisplayStyle="D"></uc3:uceFormApplyInfoHR>
                    <!-- 各表單內容 -->
                    <div class="row TBborder mt-4">
                        <div class="col-2 Title bg-gray">
                            <label id="lblQuitUserTitle" runat="server" />

                        </div>
                        <div class="col-10 ContentB">
                             <aspxform:XLabel ID="lblQuitUserName" runat="server"></aspxform:XLabel>
                         </div>
                    </div>
                    <div id="DesigneeUI" class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <label id="lblPointSendUserTitle" runat="server" />
                        </div>
                        <div class="col-10  ContentA AlignL">
                            <div class="col-4 BPMelementA">

                                <cc1:AutoComplete ID="atcDesignee" runat="server" ValueField="empno" TextField="acText" SearchField="empno,empnamec,empnamee,deptno,acText">
                                    <Columns>
                                        <cc1:AutoCompleteColumn BaseFieldName="cocode" Title="公司別" Width="100px" />
                                        <cc1:AutoCompleteColumn BaseFieldName="empno" Title="員工編號" Width="100px" />
                                        <cc1:AutoCompleteColumn BaseFieldName="empnamec" Title="員工姓名" Width="100px" />
                                        <cc1:AutoCompleteColumn BaseFieldName="deptabbv" Title="部門名稱" Width="100px" />
                                    </Columns>
                                </cc1:AutoComplete>

                            </div>
                            <button class="btn btn-secondary" type="button" id="btnPointSendUser" runat="server" onclick="DoingSendUser()"></button>
                        </div>
                    </div>
                     <div id="MisUI" class="row TBborder">
                         <div class="col-2 Title bg-gray">
                             <label id="lblMisTitle" runat="server" />
                         </div>
                         <div class="col-10 ContentB text-left">

                            <div class="w-100">
                                <div id="MisApprove" class="w-100">
                                   <aspxform:XLabel ID="lblMis" runat="server"></aspxform:XLabel>

                                </div>
                                <div id="MisApply" class="w-15">
                               <aspxform:XDropDownList ID="ddlMis" runat="server">
                                    </aspxform:XDropDownList>
                                </div>
                            </div>
                              
                            <%-- <div class="col-12  text-left">
                                
                             </div>--%>
                              
                            <%-- <div id="ddlMisSW" class="ContentB w-15">
                                
                             </div>--%>
                            
                             <aspxform:XTextBox ID="hidPointSendUser" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                             <aspxform:XTextBox ID="hidPointSendUserName" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                         </div>
                     </div>

                    <div class="row TBborder mt-4">
                        <div class="col-12 Title bg-gray fw-bold">
                            <aspxform:XLabel ID="lblD1Title" runat="server"></aspxform:XLabel>
                        </div>
                    </div>

                    <table id="tableD1" runat="server" class="table table-bordered">
                        <thead>
                            <tr class="text-center table-secondary">
                                <td class="TBborder align-middle" style="width: 5%"></td>
                                <td class="TBborder align-middle col-1">
                                    <aspxform:XLabel ID="lblAsnoTitle" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="TBborder align-middle col-2">
                                    <aspxform:XLabel ID="lblAsdescTitle" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="TBborder align-middle col-1">
                                    <aspxform:XLabel ID="lblCoabbvTitle" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="TBborder align-middle col-1">
                                    <aspxform:XLabel ID="lblKeepdeptnonTitle" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="TBborder align-middle col-1">
                                    <aspxform:XLabel ID="lblKeepusernTitle" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="TBborder align-middle col-1">
                                    <aspxform:XLabel ID="lblStorageTitle" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="TBborder align-middle col-2">
                                    <aspxform:XLabel ID="lblReceriverTitle" runat="server"></aspxform:XLabel>
                                </td>
                            </tr>
                        </thead>
                        <tbody>
                            <%--style="display:none;"--%>
                            <tr id="rowD1" class="bg-white text-center">
                                <td class="Tb-middle TBborder">
                                    <div>
                                        <aspxform:XGridLineNo ID="gnoD1" runat="server" BorderStyle='None' BorderWidth="1" TextAlign='Center' Width='100%'></aspxform:XGridLineNo>
                                    </div>
                                </td>
                                <td class="align-middle TBborder col-1">
                                    <aspxform:XLabel name="lblAsno" ID="lblAsno" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="align-middle TBborder col-2">
                                    <aspxform:XLabel name="lblAsdesc" ID="lblAsdesc" runat="server"></aspxform:XLabel>

                                </td>
                                <td class="align-middle TBborder col-1">
                                    <aspxform:XLabel name="lblCoabbv" ID="lblCoabbv" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="align-middle TBborder col-1">
                                    <aspxform:XLabel name="lblKeepdeptnon" ID="lblKeepdeptnon" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="align-middle TBborder col-1">
                                    <aspxform:XLabel name="lblKeepusern" ID="lblKeepusern" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="align-middle TBborder col-1">
                                    <aspxform:XLabel name="lblStorage" ID="lblStorage" runat="server"></aspxform:XLabel>
                                </td>
                                <td name="D1Item" class="align-middle TBborder col-2">
                                    <div id="Receriver" name="Receriver">
                                        <cc1:AutoComplete ID="atcReceriverTemp" runat="server" ValueField="empno" TextField="acText" SearchField="empno,empnamec,empnamee,deptno,acText" OnClientSelectedValueChanged="atcReceriverTempValueChange">
                                            <Columns>
                                                <cc1:AutoCompleteColumn BaseFieldName="cocode" Title="公司別" Width="100px" />
                                                <cc1:AutoCompleteColumn BaseFieldName="empno" Title="員工編號" Width="100px" />
                                                <cc1:AutoCompleteColumn BaseFieldName="empnamec" Title="員工姓名" Width="100px" />
                                                <cc1:AutoCompleteColumn BaseFieldName="deptabbv" Title="部門名稱" Width="100px" />
                                            </Columns>
                                        </cc1:AutoComplete>
                                    </div>
                                    <div id="ReceriverName" name="ReceriverName">
                                        <aspxform:XLabel name="lblReceriverName" ID="lblReceriverName" runat="server"></aspxform:XLabel>
                                    </div>
                                    <aspxform:XTextBox ID="hidReceriver" name="hidReceriver" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                    <aspxform:XTextBox ID="hidReceriverName" name="hidReceriverName" runat="server" HiddenInput="true"></aspxform:XTextBox>


                                </td>
                            </tr>


                        </tbody>
                        <tfoot>
                            <tr id="rowD1NoData" class="bg-white text-center ">
                                <td id="AddD1Item" class="tg-0pky TBLastborder" colspan="8">
                                    <aspxform:XLabel ID="lblNodata" runat="server"></aspxform:XLabel>
                                </td>
                            </tr>

                        </tfoot>
                    </table>
                     <aspxform:XTextBox ID="hidQuitUser" runat="server" HiddenInput="true"></aspxform:XTextBox>
                     <aspxform:XTextBox ID="hidHasPointSendUser" runat="server" HiddenInput="true"></aspxform:XTextBox>
                     <aspxform:XTextBox ID="hidDestinationUserD" runat="server" HiddenInput="true"></aspxform:XTextBox>
                    
                     <input type="hidden" id="hidBpStation" runat="server" />
                    <div class="mt-4">
                    <uc3:uceFormFileUpload id="uceFormFileUpload" runat="server" ReadOnly="true"></uc3:uceFormFileUpload>
                    <uc3:ucUsereFormHistory id="ucUsereFormHistory" runat="server" ReadOnly="true"></uc3:ucUsereFormHistory>
                    <uc3:uceSignHistory id="uceSignHistory" runat="server"></uc3:uceSignHistory>
                    <uc3:uceFormComment id="uceFormComment" runat="server"></uc3:uceFormComment>
                     <div id="Note">
                        <h2 class="SubTitle" id="lblDeferNote1" runat="server"/>
                        <p class="ListText font-red" id="lblDeferNote2" runat="server"/>
                     </div>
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
		};

		TOPCO.FnBeforeSubmit = function (data) {
			//送件前事件
            return approveDoTransaction(data);
		};
		
		TOPCO.FnsReady.push(function () {
			//表單載入後事件
            ApproveShowUI();
        });
		TOPCO.FnAfterPost = function (data) {
			//送件提交後事件 
            //if (data.success === false) return false;
            //if (agent.StepName.split('-')[0] === 'FINISH') {
            //    return FinishHandle(TOPCO.tempData);
            //}
        };
		TOPCO.FnAfterRecedeApply = function (data) {
			//退件給申請人事件  
		};	
		TOPCO.FnAfterRecedeOther = function (data) {
			//退件給非申請人事件
        };
        validateMsg = {
            NoReceriverValue: '<%= PageLangs.Get("eform116_validate_Receriver","交接人為必填！") %>',
            NowayReceriver1Value: '<%= PageLangs.Get("eform116_validate_No","序號：") %>',
            NowayReceriver2Value: '<%= PageLangs.Get("eform116_validate_Reassign","不能為交接人，請重新指定！") %>',
            NowayMisValue: '<%= PageLangs.Get("eform116_validate_Mis","指派人不能為當前用戶，請重新選擇！") %>',
        };
        </script>
    </form>
</body>
</html>
