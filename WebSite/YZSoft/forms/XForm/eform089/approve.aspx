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
        hfJsonFormData.Value = GetJsonFormData<Form089Data>();
        var srv = new FRM089Service(_dbSrv);
        var formData = GetFormData<Form089Data>();

        if (!string.IsNullOrEmpty(formData.FRM089.ApplicationType))
        {
            if (formData.FRM089.ApplicationType == "01")
            {
                uceFormHeader.FormName = PageLangs.Get("eform089_FormName1", "空調延時申請單");
            }
            if (formData.FRM089.ApplicationType == "02")
            {
                uceFormHeader.FormName = PageLangs.Get("eform089_FormName2", "PDP申請單");
            }
        }
        else
        {

            uceFormHeader.FormName = PageLangs.Get("eform089_FormName", "空調延時申請單/PDP申請單");
        }

        chkFloorOption.Text = PageLangs.Get("eform089_chkFloorOption", "大廳與其他樓層");
        ddlApplicationType.Enabled = false;
        ddlSexHH.Enabled = false;
        ddlSexMM.Enabled = false;
        ddlEexHH.Enabled = false;
        ddlEexMM.Enabled = false;
        dtpSexDate.Enabled = false;
        dtpEexDate.Enabled = false;
        var masterTable = "FRM089";
        var bpStation = GetBPstation();
        hfBpStation.Value = bpStation;


        #region BPM綁定主表資料欄位
        ddlApplicationType.XDataBind = ddlApplicationType.GetBPMBindingString(masterTable);
        chkFloorOption.XDataBind = chkFloorOption.GetBPMBindingString(masterTable);
        dtpSexDate.XDataBind = dtpSexDate.GetBPMBindingString(masterTable);
        ddlSexHH.XDataBind = ddlSexHH.GetBPMBindingString(masterTable);
        ddlSexMM.XDataBind = ddlSexMM.GetBPMBindingString(masterTable);
        dtpEexDate.XDataBind = dtpEexDate.GetBPMBindingString(masterTable);
        ddlEexHH.XDataBind = ddlEexHH.GetBPMBindingString(masterTable);
        ddlEexMM.XDataBind = ddlEexMM.GetBPMBindingString(masterTable);
        uctRemark.XDataBind = uctRemark.GetBPMBindingString(masterTable);
        #endregion

        ddlApplicationType.HiddenExpress = string.Format("javascript('ddlAppTypechangeapprove',{0})", ddlApplicationType.XDataBind);
        hfJsonFormData.Value = GetJsonFormData<Form089Data>();

        if (bpStation.Equals("D"))
        {
            uceFormApply.HasUnderstand = true;
        }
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
    <script src="../../scripts/eForm/eform089.js?20230111"></script>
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
                    <!-- 各表單內容 -->
                    <br />
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm089_ApplicationType", "申請種類")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                          
                            <aspxform:XDropDownList ID="ddlApplicationType" runat="server">
                                <asp:ListItem Value="0" Selected="True" Text="請選擇"></asp:ListItem>
                                <asp:ListItem Value="01" Text="空調延時申請單"></asp:ListItem>
                                <asp:ListItem Value="02" Text="PDP申請單"></asp:ListItem>                                
                            </aspxform:XDropDownList>  
                        </div>                                           
                    </div>

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm089_SexDate", "起始日期時間")%>
                        </div>
                   
                        <div class="col-2 ContentA AlignL">
                             <aspxform:XDateTimePicker ID="dtpSexDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" Width="200px" />
                             </div>
                        <div class="col-2 ContentA AlignL">
                            <aspxform:XDropDownList ID="ddlSexHH" runat="server">
                                <asp:ListItem Value="00" Text="00"></asp:ListItem>
                                <asp:ListItem Value="01" Text="01"></asp:ListItem>
                                <asp:ListItem Value="02" Text="02"></asp:ListItem>
                                <asp:ListItem Value="03" Text="03"></asp:ListItem>
                                <asp:ListItem Value="04" Text="04"></asp:ListItem>
                                <asp:ListItem Value="05" Text="05"></asp:ListItem>
                                <asp:ListItem Value="06" Text="06"></asp:ListItem>
                                <asp:ListItem Value="07" Text="07"></asp:ListItem>
                                <asp:ListItem Value="08" Text="08"></asp:ListItem>
                                <asp:ListItem Value="09" Text="09"></asp:ListItem>
                                <asp:ListItem Value="10" Text="10"></asp:ListItem>
                                <asp:ListItem Value="11" Text="11"></asp:ListItem>
                                <asp:ListItem Value="12" Text="12"></asp:ListItem>
                                <asp:ListItem Value="13" Text="13"></asp:ListItem>
                                <asp:ListItem Value="14" Text="14"></asp:ListItem>
                                <asp:ListItem Value="15" Text="15"></asp:ListItem>
                                <asp:ListItem Value="16" Text="16"></asp:ListItem>
                                <asp:ListItem Value="17" Text="17"></asp:ListItem>
                                <asp:ListItem Value="18" Text="18"></asp:ListItem>
                                <asp:ListItem Value="19" Text="19"></asp:ListItem>
                                <asp:ListItem Value="20" Text="20"></asp:ListItem>
                                <asp:ListItem Value="21" Text="21"></asp:ListItem>
                                <asp:ListItem Value="22" Text="22"></asp:ListItem>
                                <asp:ListItem Value="23" Text="23"></asp:ListItem>

                            </aspxform:XDropDownList>
                            <%=PageLangs.Get("EForm089_SexHH", "時")%>
                             <aspxform:XDropDownList ID="ddlSexMM" runat="server">
                                <asp:ListItem Value="00" Text="00"></asp:ListItem>
                                <asp:ListItem Value="10" Text="10"></asp:ListItem>
                                <asp:ListItem Value="20" Text="20"></asp:ListItem>
                                <asp:ListItem Value="30" Text="30"></asp:ListItem>
                                <asp:ListItem Value="40" Text="40"></asp:ListItem>
                                <asp:ListItem Value="50" Text="50"></asp:ListItem>
                                <asp:ListItem Value="60" Text="60"></asp:ListItem>
                            </aspxform:XDropDownList>
                            <%=PageLangs.Get("EForm089_SexMM", "分")%>
                        </div>
                    </div>

                      <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm089_EexDate", "截止日期時間")%>
                        </div>
                   
                        <div class="col-2 ContentA AlignL">
                            <aspxform:XDateTimePicker ID="dtpEexDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" Width="200px" />
                           </div>
                          <div class="col-2 ContentA AlignL">
                            <aspxform:XDropDownList ID="ddlEexHH" runat="server">
                                <asp:ListItem Value="00" Text="00"></asp:ListItem>
                                <asp:ListItem Value="01" Text="01"></asp:ListItem>
                                <asp:ListItem Value="02" Text="02"></asp:ListItem>
                                <asp:ListItem Value="03" Text="03"></asp:ListItem>
                                <asp:ListItem Value="04" Text="04"></asp:ListItem>
                                <asp:ListItem Value="05" Text="05"></asp:ListItem>
                                <asp:ListItem Value="06" Text="06"></asp:ListItem>
                                <asp:ListItem Value="07" Text="07"></asp:ListItem>
                                <asp:ListItem Value="08" Text="08"></asp:ListItem>
                                <asp:ListItem Value="09" Text="09"></asp:ListItem>
                                <asp:ListItem Value="10" Text="10"></asp:ListItem>
                                <asp:ListItem Value="11" Text="11"></asp:ListItem>
                                <asp:ListItem Value="12" Text="12"></asp:ListItem>
                                <asp:ListItem Value="13" Text="13"></asp:ListItem>
                                <asp:ListItem Value="14" Text="14"></asp:ListItem>
                                <asp:ListItem Value="15" Text="15"></asp:ListItem>
                                <asp:ListItem Value="16" Text="16"></asp:ListItem>
                                <asp:ListItem Value="17" Text="17"></asp:ListItem>
                                <asp:ListItem Value="18" Text="18"></asp:ListItem>
                                <asp:ListItem Value="19" Text="19"></asp:ListItem>
                                <asp:ListItem Value="20" Text="20"></asp:ListItem>
                                <asp:ListItem Value="21" Text="21"></asp:ListItem>
                                <asp:ListItem Value="22" Text="22"></asp:ListItem>
                                <asp:ListItem Value="23" Text="23"></asp:ListItem>

                            </aspxform:XDropDownList>
                            <%=PageLangs.Get("EForm089_EexHH", "時")%>
                             <aspxform:XDropDownList ID="ddlEexMM" runat="server">
                                <asp:ListItem Value="00" Text="00"></asp:ListItem>
                                <asp:ListItem Value="10" Text="10"></asp:ListItem>
                                <asp:ListItem Value="20" Text="20"></asp:ListItem>
                                <asp:ListItem Value="30" Text="30"></asp:ListItem>
                                <asp:ListItem Value="40" Text="40"></asp:ListItem>
                                <asp:ListItem Value="50" Text="50"></asp:ListItem>
                                <asp:ListItem Value="60" Text="60"></asp:ListItem>
                            </aspxform:XDropDownList>
                            <%=PageLangs.Get("EForm089_EexMM", "分")%>
                        </div>
                    </div>

                     <div class="row TBborder" id="divFloorOption">
                         <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm089_FloorOption", "播放位置")%>
                         </div>
                          <div class="col-10 ContentB BrText AlignL">
                            <div class="col-12 tr-box AlignL">
                                <aspxform:XCheckBox ID="chkFloorOption" runat="server" class="form-check-input" type="checkbox" checkedValue="1" Checked="true"  Enabled="false"/>                               
                            </div>
                        </div>
                     </div>

                     <div class="row TBborder">
                         <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm089_Remark", "說明")%>
                         </div>
                         <div class="col-10 ContentB">
                         
                             <uc3:ucHtmlText ID="uctRemark" runat="server" />

                            </div>
                         </div>
                     
                     <br />

                    <uc3:ucSelectCoSign id="ucSelectCoSign" runat="server" ReadOnly="true"></uc3:ucSelectCoSign>
                    <uc3:uceFormFileUpload id="uceFormFileUpload" runat="server" ReadOnly="true"></uc3:uceFormFileUpload>
                    <uc3:ucUsereFormHistory id="ucUsereFormHistory" runat="server" ReadOnly="true"></uc3:ucUsereFormHistory>
                    <uc3:uceSignHistory id="uceSignHistory" runat="server"></uc3:uceSignHistory>
                    <uc3:uceFormComment id="uceFormComment" runat="server"></uc3:uceFormComment>
                    <uc3:ucFlowMetro id="ucFlowMetro" runat="server"></uc3:ucFlowMetro>
                    <uc3:uceFormApply id="uceFormApply" runat="server"></uc3:uceFormApply>
                </div>
            </SECTION>
            <FOOTER>
            </FOOTER>
            <div>
                <input type="hidden" id="hfJsonFormData" runat="server">
                 <input type="hidden" id="hfBpStation" runat="server">
            </div>
        </div>
        <uc3:loading id="ucLoading" runat="server"></uc3:loading>
        <script type="text/javascript">

            validateMsg = {
                ddlApplicationTypeValue: '<%= PageLangs.Get("eform089_validate_ApplicationType ","申請種類為必填!") %>',
                 txtSexDateValue: '<%= PageLangs.Get("eform089_validate_SexDate","起始日期時間為必填!") %>',
                 txtEexDateValue: '<%= PageLangs.Get("eform089_validate_EexDate","截止日期時間為必填!") %>',
                 txtRemarkValue: '<%= PageLangs.Get("eform089_validate_Remark","說明為必填!") %>',
                 txtDateValue: '<%= PageLangs.Get("eform089_validate_Date","起始日期時間與截止日期時間不得相同!") %>',
                 txtDateCompareValue: '<%= PageLangs.Get("eform089_validate_DateCompare","截止日期時間不得早於起始日期時間!") %>',
                 txtFormNameValue: '<%= PageLangs.Get("eform089_validate_FormName","空調延時申請單/PDP申請單") %>',
                 txtFormName1Value: '<%= PageLangs.Get("eform089_validate_FormNam1","空調延時申請單") %>',
                 txtFormName2Value: '<%= PageLangs.Get("eform089_validate_FormNam2","PDP申請單") %>',

            };

            $(document).ready(function () {

               

                TOPCO.FnBeforeDraft = function (data) {
                    //暫存前事件
                    return DoTransaction(data);
                }

                TOPCO.FnBeforeSubmit = function (data) {
                    //送件前事件
                    return DoTransaction(data);
                }
            });
            TOPCO.FnsReady.push(function () {
                //表單載入後事件

              
            });
        </script>
    </form>
</body>
</html>
