<%@ Page Language="C#" Inherits="BaseForm" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormApply.ascx" TagName="uceFormApply" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcUsereFormHistory.ascx" TagName="ucUsereFormHistory" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormComment.ascx" TagName="uceFormComment" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/Loading.ascx" TagName="loading" TagPrefix="uc3" %>
<%@ Register Assembly="XFormDesigner.Framework" Namespace="XFormDesigner.Framework.Web.UI" TagPrefix="aspxform" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcSelectCoSign.ascx" TagName="ucSelectCoSign" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceSignHistory.ascx" TagName="uceSignHistory" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormApplyInfoHR.ascx" TagName="uceFormApplyInfoHR" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcFlowMetro.ascx" TagName="ucFlowMetro" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormFileUpload.ascx" TagName="uceFormFileUpload" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormHeader.ascx" TagName="uceFormHeader" TagPrefix="uc3" %>
<%@ Register Assembly="Topco.WebUserControls" Namespace="Topco.WebUserControls.AutoComplete" TagPrefix="cc1" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/eform012/UcAtcSelectEmp.ascx" TagPrefix="uc3" TagName="UcAtcSelectEmp" %>
<script runat="server">

    protected void Page_Load(object sender, EventArgs e)
    {
        var masterTable = "FRM012";
        var srv = new FRM012Service(_dbSrv);
<<<<<<< HEAD
        var formName = PageLangs.Get("eform012_FormName", "值星日誌");
=======
        var formName = PageLangs.Get("EFormName_012", "值星日誌");
>>>>>>> master
        Title = formName;
        uceFormHeader.FormName = formName;
        //ccEmpList.DataSource = srv.GetUsagerData();
        //ccEmpList.DataBind();
        // 多國語處理
        //InitializeLang();

        var formData = GetFormData<Form012Data>();
        if (formData != null)
        {
            //UcAtcSelectEmp.CoCode = formData.FRM049.ChangeEmpCocode;
            //UcAtcInDeptno.CoCode = formData.FRM049.NewCocode;
            //UcAtcInLeader.CoCode = formData.FRM049.NewCocode;
        }

        dtpDutyDate.XDataBind = dtpDutyDate.GetBPMBindingString(masterTable);//值星日期
        ddlDutyArea.XDataBind = ddlDutyArea.GetBPMBindingString(masterTable);//區域
        chkCheckItem1.XDataBind = chkCheckItem1.GetBPMBindingString(masterTable);
        chkCheckItem2.XDataBind = chkCheckItem2.GetBPMBindingString(masterTable);
        chkCheckItem3.XDataBind = chkCheckItem3.GetBPMBindingString(masterTable);
        chkCheckItem4.XDataBind = chkCheckItem4.GetBPMBindingString(masterTable);
        chkCheckItem5.XDataBind = chkCheckItem5.GetBPMBindingString(masterTable);

        chkchkReport1.XDataBind = chkchkReport1.GetBPMBindingString(masterTable);
        chkchkReport2.XDataBind = chkchkReport2.GetBPMBindingString(masterTable);
        chkchkReport3.XDataBind = chkchkReport3.GetBPMBindingString(masterTable);
        chkchkReport4.XDataBind = chkchkReport4.GetBPMBindingString(masterTable);

        atcDelegate.XDataBindText = atcDelegate.GetBPMBindingString(tableName: masterTable, colName: "DelegateEmpName");
        atcDelegate.XDataBindValue = atcDelegate.GetBPMBindingString(tableName: masterTable, colName: "DelegateEmpNo");
<<<<<<< HEAD
        atcDelegate.Columns.Add(new AutoCompleteColumn { BaseFieldName = "empno", Title = PageLangs.Get("eform112_empno", "工號")});
        atcDelegate.Columns.Add(new AutoCompleteColumn { BaseFieldName = "empnamec", Title = PageLangs.Get("eform112_empnamec", "中文姓名") });

        atcOD.XDataBindText = atcOD.GetBPMBindingString(tableName: masterTable, colName: "ODEmpName");
        atcOD.XDataBindValue = atcOD.GetBPMBindingString(tableName: masterTable, colName: "ODEmpNo");
        atcOD.Columns.Add(new AutoCompleteColumn { BaseFieldName = "empno", Title = PageLangs.Get("eform112_empno", "工號")});
        atcOD.Columns.Add(new AutoCompleteColumn { BaseFieldName = "empnamec", Title = PageLangs.Get("eform112_empnamec", "中文姓名") });
=======
        atcOD.XDataBindText = atcOD.GetBPMBindingString(tableName: masterTable, colName: "ODEmpName");
        atcOD.XDataBindValue = atcOD.GetBPMBindingString(tableName: masterTable, colName: "ODEmpNo");
>>>>>>> master

        //共用範例
        //ddlApplyDeptNO.XDataBind = ddlApplyDeptNO.GetBPMBindingString(BindTable);

        txtRemark.XDataBind = txtRemark.GetBPMBindingString(masterTable);//備註
        //txtDescContent.XDataBind = txtDescContent.GetBPMBindingString(masterTable);

        Bind(srv);
    }
    /// <summary>
    /// 資料繫結
    /// </summary>
    private void Bind(FRM012Service srv)
    {
        LoginUser.CoCode = "";
        //委託人function
        atcDelegate.DataSource = srv.GetDelegate();//service裡面的sql
        atcDelegate.DataBind();
        //值星主管function
        atcOD.DataSource = srv.GetOD(LoginUser.UserID);//LoginUser.UserID先抓登入人員工號給FRM012Service
        atcOD.DataBind();

    }
    void XCheckBoxList1_SelectedIndexChanged(object sender, EventArgs e) {

    }

<<<<<<< HEAD
=======
    /// <summary>
    /// 初始化多語系
    /// </summary>
    private void InitializeLang()
    {
        //系統名稱
        //ddlSystemId.Items.Remove(string.Empty);
        //foreach (ListItem listItem in ddlSystemId.Items)
        //{
        //    listItem.Text = PageLangs.Get(string.Format("SN{0}", listItem.Value), listItem.Text);
        //}
        //ddlSystemId.Items.Insert(0, new ListItem("", ""));

    }


>>>>>>> master
</script>


<!DOCTYPE html>
<html lang="en" xmlns:xform="xmlns:xform">
<head runat="server">
    <title><%=PageLangs.Get("eform012_FormName", "值星日誌")%></title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1, maximum-scale=0.5" />
    <link rel="stylesheet" href="../../style/eForm/style.css?20220713001">
    <link href="../../style/eForm/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../../style/eForm/all.css">

    <script src="../../scripts/jquery-3.5.1.min.js"></script>
    <script src="../../scripts/eForm/bootstrap.bundle.min.js"></script>
    <script src="../../scripts/eForm/Base.min.js?20220624001"></script>
</head>
<body>
    <form runat="server">
        <div class="bpm-form">
            <header class="header">
                <uc3:uceFormHeader ID="uceFormHeader" runat="server"></uc3:uceFormHeader>
            </header>
            <section class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR ID="uceFormApplyInfoHR" runat="server" DisplayStyle="D" ReadOnly="false"></uc3:uceFormApplyInfoHR>
                    <br />

                    <div style="display:none">
                        <aspxform:XCheckBox ID="XCheckBox3" runat="server" />
                        <aspxform:XCheckBox ID="XCheckBox4" runat="server" />
                        <aspxform:XCheckBox ID="XCheckBox5" runat="server" />
                        <aspxform:XCheckBox ID="XCheckBox6" runat="server" />
                        <aspxform:XCheckBox ID="XCheckBox7" runat="server" />
                        <aspxform:XCheckBox ID="XCheckBox8" runat="server" />
                        </div>

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm012_DutyDate", "值星日期")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                               <aspxform:XDateTimePicker ID="dtpDutyDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />                               
                        </div>
                        
                        <!--申請欄位-->
                        <div class="col-2 Title bg-gray">	
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm012_DutyArea", "值星區域")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <div class="col-9">
                                        <div class="DownText">
                                            <aspxform:XDropDownList ID="ddlDutyArea" runat="server">
                                                <asp:ListItem Value="0" Text=""></asp:ListItem>
                                                <asp:ListItem Value="01" Text="台北-1F"></asp:ListItem>
                                                <asp:ListItem Value="02" Text="台北-2F"></asp:ListItem>
                                                <asp:ListItem Value="03" Text="台北-3F"></asp:ListItem>
                                                <asp:ListItem Value="04" Text="台北-4F"></asp:ListItem>
                                                <asp:ListItem Value="05" Text="台北-5F"></asp:ListItem>
                                                <asp:ListItem Value="06" Text="台北-6F"></asp:ListItem>
                                                <asp:ListItem Value="07" Text="台北-7F"></asp:ListItem>
                                                <asp:ListItem Value="08" Text="台北-8F"></asp:ListItem>
                                                <asp:ListItem Value="09" Text="台北-9F"></asp:ListItem>
                                                <asp:ListItem Value="10" Text="竹科-3F"></asp:ListItem>
                                                <asp:ListItem Value="11" Text="竹科-4F"></asp:ListItem>
                                                <asp:ListItem Value="12" Text="竹科-6F"></asp:ListItem>
                                                <asp:ListItem Value="13" Text="湖口"></asp:ListItem>
                                                <asp:ListItem Value="14" Text="其他"></asp:ListItem>

                                            </aspxform:XDropDownList>
                                        </div>
                                    </div>
                        </div>
                    </div>

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm012_CheckItemTitle", "檢查項目")%>
                        </div>
                         <div class="col-10 ContentB BrText AlignL" >
                            <div class="col-12 tr-box AlignL">
                                <div class="form-check form-check-inline">
                                    <span>
                                    <aspxform:XCheckBox ID="chkCheckItem1" runat="server" class="form-check-input" type="checkbox" checkedValue="1" />                                
                                    <%=PageLangs.Get("EForm012_CheckItem1", "空調開關")%>
                                    <%--<input class="form-check-input" type="checkbox" name="instalSoftWareOptions" id="ckItem1" value="ckItem1" checked OnSelectedIndexChanged="XCheckBoxList1_SelectedIndexChanged">
                                    <label class="form-check-label" for="rbNeedless"><%=PageLangs.Get("EForm012_CheckItem1", "空調開關")%></label>--%>
                                        </span>
                                </div>
                                <div class="form-check form-check-inline">
                                    <span>
                                    <aspxform:XCheckBox ID="chkCheckItem2" runat="server" type="checkbox" checkedValue="1" class="form-check-input"/>
                                    <label class="form-check-label" ><%=PageLangs.Get("EForm012_CheckItem2", "門窗上鎖")%></label>
                                    </span>
                                </div>
                                <div class="form-check form-check-inline">
                                    <span>
                                    <aspxform:XCheckBox ID="chkCheckItem3" runat="server" type="checkbox" checkedValue="1" class="form-check-input"/>
                                    <label class="form-check-label" ><%=PageLangs.Get("EForm012_CheckItem3", "電腦、印表機電源")%></label>
                              </span>
                                </div>
                                <div class="form-check form-check-inline">
                                    <span>
                                    <aspxform:XCheckBox ID="chkCheckItem4" runat="server" type="checkbox" checkedValue="1" class="form-check-input"/>
                                    <label class="form-check-label" ><%=PageLangs.Get("EForm012_CheckItem4", "其他設備電源開關")%></label>
                                </span>
                                        </div>
                                <div class="form-check form-check-inline">
                                    <span>
                                    <aspxform:XCheckBox ID="chkCheckItem5" runat="server" type="checkbox" checkedValue="1" class="form-check-input"/>
                                    <label class="form-check-label" ><%=PageLangs.Get("EForm012_CheckItem5", "點收公務卡")%></label>
                                       </span>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="row TBborder" >
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm012_CheckItemTitle1", "庶務問題回報")%>
                        </div>
                        <div class="col-10 ContentB BrText AlignL">
                            <div class="col-12 tr-box AlignL">
                                <div class="form-check form-check-inline">
                                    <span>
                                    <aspxform:XCheckBox ID="chkchkReport1" runat="server" checkedValue="1" class="form-check-input"/>
                                    <label class="form-check-label" ><%=PageLangs.Get("EForm012_ckReport1", "設備損壞")%></label>
                                    </span>
                                </div>
                                <div class="form-check form-check-inline">
                                    <span>
                                    <aspxform:XCheckBox ID="chkchkReport2" runat="server" checkedValue="1" class="form-check-input"/>
                                    <label class="form-check-label" ><%=PageLangs.Get("EForm012_ckReport2", "耗材補充")%></label>
                                    </span>
                                </div>
                                <div class="form-check form-check-inline">
                                    <span>
                                    <aspxform:XCheckBox ID="chkchkReport3" runat="server" checkedValue="1" class="form-check-input"/>
                                    <label class="form-check-label" ><%=PageLangs.Get("EForm012_ckReport3", "其他")%></label>
                                    <label class="TableText font-red"><%=PageLangs.Get("EForm012_ckReport3Mark", "（回報行政部門主管）")%></label>
                                    </span>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="row TBborder not007 reject-control" >
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm012_CheckItemTitle2", "大樓結構問題回報")%>
                        </div>
                        <div class="col-10 ContentB BrText AlignL">
                            <div class="col-12 tr-box AlignL">
                                <div class="form-check form-check-inline">
                                    <span>
                                    <aspxform:XCheckBox ID="chkchkReport4" runat="server" type="checkbox" checkedValue="1" border-style="none" class="form-check-input"/>
                                    <label class="form-check-label" ><%=PageLangs.Get("EForm012_ckReport4", "回報資產管理中心主管")%></label>
                                    
                                    <label class="TableText font-red"><%=PageLangs.Get("EForm012_CheckItemMark", "（問題說明請詳細備註）")%></label>
                                        </span>
                                </div>
                            </div>
                            
                        </div>
                    </div>
                    
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">                          
                            <%=PageLangs.Get("EForm012_remark", "備註")%>
                        </div>
                        <div class="col-10 ContentB">
                           <aspxform:XTextBox ID="txtRemark" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm012_Delegate", "委託人員")%>                           
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <div class="col-9">
                                <div class="DownText">
                                   <%-- <aspxform:XLabel ID="lblChangeEmp" runat="server" Width="100px"></aspxform:XLabel>
                                    <uc3:UcAtcSelectEmp runat="server" ID="UcAtcSelectEmp" />--%>

                                    <cc1:AutoComplete ID="atcDelegate" TextField="empnamec" ValueField="empno" runat="server" SearchField="empno,empnamec,empnamee" 
                                    OnClientSelectedValueChanged="function(){$('#btnAdd').focus();}">
<<<<<<< HEAD
                                    <%--<Columns>
=======
                                    <Columns>
>>>>>>> master
                                        <cc1:AutoCompleteColumn BaseFieldName="empno" HorizontalAlign="Center" Width="100px"
                                            Title="工號" />
                                        <cc1:AutoCompleteColumn BaseFieldName="empnamec" HorizontalAlign="Center" Width="100px"
                                            Title="中文姓名" />
<<<<<<< HEAD
                                    </Columns>--%>
=======
                                    </Columns>
>>>>>>> master
                                </cc1:AutoComplete>
                                </div>
                            </div>
                        </div>
                   
                        <div class="col-2 Title bg-gray">	
                            <span class="TableText font-red">*</span>
                            <%=PageLangs.Get("EForm012_OD", "值星主管")%>                          
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <div class="col-9">
                                <div class="DownText">
<<<<<<< HEAD
                                    <cc1:AutoComplete ID="atcOD" TextField="empnamec" ValueField="empno" runat="server" SearchField="empno,empnamec,empnamee" >
                                    <%--<Columns>
=======
                                    <%--<aspxform:XLabel ID="lblChangeEmpCocode" runat="server"></aspxform:XLabel>--%>
                                    <cc1:AutoComplete ID="atcOD" TextField="empnamec" ValueField="empno" runat="server" SearchField="empno,empnamec,empnamee" >
                                    <Columns>
>>>>>>> master
                                        <cc1:AutoCompleteColumn BaseFieldName="empno" HorizontalAlign="Center" Width="100px"
                                            Title="工號" />
                                        <cc1:AutoCompleteColumn BaseFieldName="empnamec" HorizontalAlign="Center" Width="100px"
                                            Title="中文姓名" />
<<<<<<< HEAD
                                    </Columns>--%>
                                </cc1:AutoComplete>
=======
                                    </Columns>
                                </cc1:AutoComplete>
                                    <%--<input type="hidden" id="hfAcSelectCocodeCacheName" runat="server" />--%>
>>>>>>> master
                                </div>
                            </div>
                        </div>
                    </div>
                    <h2 class="CenterTitle font-red"><%=PageLangs.Get("EForm012_selectOD", "1.請於「送件」點選當周之值星主管")%></h2>

                    <br />

   <%--                 <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server" ReadOnly="false" />--%>
                    <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server" ReadOnly="false"/>
                    <uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server" ReadOnly="false" />
                    <uc3:uceSignHistory ID="uceSignHistory" runat="server" />
                    <uc3:uceFormComment ID="uceFormComment" runat="server" />
                    <br />

<<<<<<< HEAD
=======
                   <%-- <div id="divApplyTypeRemark" class="is007">
                    </div>--%>

>>>>>>> master
                    <uc3:ucFlowMetro ID="ucFlowMetro" runat="server" />
                    <uc3:uceFormApply ID="uceFormApply" runat="server" />
                </div>
            </section>
            <footer>
            </footer>
            <div>
                <input type="hidden" id="hfTempDataDid" runat="server">
                <input type="hidden" id="hfTempData" runat="server">
                <input type="hidden" id="hfDataPid" runat="server">
                <input type="hidden" id="hfDataTid" runat="server">
                <input type="hidden" id="hfIsReject" runat="server">
            </div>
        </div>
        <uc3:loading ID="ucLoading" runat="server" />

    </form>
    <script type="text/javascript">
        $(document).ready(function () {
            //必填欄位
            validateMsg = {
<<<<<<< HEAD
                dtpDutyDateValue: '<%= PageLangs.Get("eform012_validate_dtpDutyDate","請選擇值星日期") %>',
                ddlDutyAreaValue: '<%= PageLangs.Get("eform012_validate_ddlDutyArea","請選擇區域") %>',
                atcODValue: '<%= PageLangs.Get("eform006_validate_OD","請選擇值星主管") %>',
=======
                <%--txtRemarkValue: '<%= PageLangs.Get("eform012_validate_txtRemark","請填寫備註") %>',--%>
                dtpDutyDateValue: '<%= PageLangs.Get("eform012_validate_dtpDutyDate","請選擇值星日期") %>',
                ddlDutyAreaValue: '<%= PageLangs.Get("eform012_validate_ddlDutyArea","請選擇區域") %>',
                atcODValue: '<%= PageLangs.Get("eform006_validate_OD","請選擇值星主管") %>',

                <%--CosignUserValue: '<%= PageLangs.Get("eform006_validate_CosignUser","請填寫會簽人員") %>',--%>
                <%--DropDownList(029方法)
                noSystemName: '<%=string.Format(PageLangs.Get("EForm_Msg_PleaseSelect", "請選擇{0}!"), PageLangs.Get("EForm029_SystemName", "系統名稱"))%>',--%>

>>>>>>> master
            };
        });
    </script>
    <script src="../../scripts/eForm/eform012.js"></script>
</body>
</html>
