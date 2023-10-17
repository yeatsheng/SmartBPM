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
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcHtmlText.ascx" TagName="ucHtmlText" TagPrefix="uc3" %>
<script runat="server">
    protected void Page_Load(object sender, EventArgs e)
    {
        var masterTable = "FRM216";
        var srv = new FRM216Service(_dbSrv);
        var formName = PageLangs.Get("EFormName_216", "業務加工需求申請單");
        Title = formName;
        uceFormHeader.FormName = formName;
        var bpStation = GetBPstation();
        hidBpStation.Value = bpStation;
        // 多國語處理
        InitializeLang();
        chkAquaProd.Text = PageLangs.Get("EForm216_chkAquaProd", "水產品");
        chkPrepFood.Text = PageLangs.Get("EForm216_PrepFood", "調理品");
        chkOEM.Text = PageLangs.Get("EForm216_OEM", "代工");
        chkprocessing.Text = PageLangs.Get("EForm216_processing", "加工");

        //水產加工
        chkAquaProdBased.Text = PageLangs.Get("EForm216_ProdBased", "依過去製程");
        chkAquaProdClickDesc.Text = PageLangs.Get("EForm216_ProdClickDesc", "說明：");
        //調理品加工
        chkPrepProdBased.Text = PageLangs.Get("EForm216_ProdBased", "依過去製程");
        chkPrepProdClickDesc.Text = PageLangs.Get("EForm216_ProdClickDesc", "說明：");
        //調理品代工
        chkPrepOEMProdBased.Text = PageLangs.Get("EForm216_ProdBased", "依過去製程");
        chkPrepOEMProdClickDesc.Text = PageLangs.Get("EForm216_ProdClickDesc", "說明：");
        if (Request["did"] != null)//草稿
        {
            //rblAreaId.Enabled = false;//出差地區
        }


        if (Request["tid"] != null)
        {

        }

        #region BPM綁定主表資料欄位

        #endregion

        
        Bind(srv);
    }

    /// <summary>
    /// 初始化多語系
    /// </summary>
    private void InitializeLang()
    {
       
    }
    private void Bind(FRM216Service srv)
    {
        
    }


</script>
<!DOCTYPE html>
<html lang="en" xmlns:xform="xmlns:xform">
<head runat="server">
    <title><%=PageLangs.Get("EFormName_216", "業務加工需求申請單")%></title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1, maximum-scale=0.5" />
    <link rel="stylesheet" href="../../style/eForm/style.css?20220713001">
    <link href="../../style/eForm/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../../style/eForm/all.css">

    <script src="../../scripts/jquery-3.5.1.min.js"></script>
    <script src="../../scripts/eForm/bootstrap.bundle.min.js"></script>
    <script src="../../scripts/eForm/Base.min.js?20220624001"></script>
     <%--<script src="../../scripts/eForm/eform001.js?20230926001"></script>--%>
<style>

.pink-background {
        background-color: #f8d7da;
    }
.blue-background {
        background-color: #cbdbf2;
    }
.yellow-background {
        background-color: #e6dbb9;
    }
.green-background {
        background-color: #ccf0bd;
    }
.disabled {
    opacity: 0.5;
    pointer-events: none;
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
                    <uc3:uceFormApplyInfoHR ID="uceFormApplyInfoHR1" runat="server" DisplayStyle="D"></uc3:uceFormApplyInfoHR>
                    <br />

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm216_VisitCompany", "需求單位")%>
                        </div>
                        <div class="col-4 ContentA AlignL">

                        </div>
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm216_VisitCustomer", "期望完成日")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XDateTimePicker ID="dtpEBuisnessTripDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm216_VisitCompany", "需求公司別")%>
                        </div>
                        <div class="col-4 ContentA AlignL">

                        </div>
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm216_VisitCustomer", "最晚交期日")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XDateTimePicker ID="XDateTimePicker1" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm216_VisitCompany", "生產公司別")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="XTextBox3" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm216_VisitCustomer", "生產單位")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="XTextBox4" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm216_VisitCompany", "需求類別")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XCheckBox ID="chkAquaProd" runat="server" checkedValue="1" class="form-check-input" />
                             <aspxform:XCheckBox ID="chkPrepFood" runat="server" checkedValue="1" class="form-check-input" />
                        </div>
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm216_VisitCustomer", "需求類型")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XCheckBox ID="chkOEM" runat="server" checkedValue="1" class="form-check-input" />
                            <aspxform:XCheckBox ID="chkprocessing" runat="server" checkedValue="1" class="form-check-input" />
                        </div>
                    </div>


                    <div class="table-responsive-sm" id="div_change1" style="display:block;">
                      <div class="row TBborder">
                        <div class="col-12 Title blue-background text-center">
                            <%=PageLangs.Get("EForm216_VisitCustomer", "水產加工-需求資料")%>
                        </div>
                      </div>

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm216_VisitCompany", "原料來源")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="XTextBox1" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm216_VisitCustomer", "原料到貨日")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="XTextBox2" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm216_VisitCompany", "CAS需求")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="XTextBox23" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                        <div class="col-2 Title bg-gray">

                        </div>
                        <div class="col-4 ContentA AlignL">
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm216_VisitCompany", "期望加工與生產方式(含主產出與副產品)")%>
                        </div>
                        <div class="col-10 ContentA AlignL">
                            <aspxform:XCheckBox ID="chkAquaProdBased" runat="server" checkedValue="1" class="form-check-input" />
                             <aspxform:XCheckBox ID="chkAquaProdClickDesc" runat="server" checkedValue="1" class="form-check-input" />
                        <div class="w200-btn">
                               <aspxform:XTextBox ID="txtAquaProdDesc" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                        </div>
      
                    </div>
                    
                </div>
                    <div class="table-responsive-sm" id="div_change2" style="display:block;">
                      <div class="row TBborder">
                        <div class="col-12 Title green-background text-center">
                            <%=PageLangs.Get("EForm216_VisitCustomer", "調理品加工-需求資料")%>
                        </div>
                      </div>

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm216_VisitCompany", "成品名稱")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="XTextBox5" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm216_VisitCustomer", "成品規格")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="XTextBox6" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>                         
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm216_VisitCompany", "計價單位")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="XTextBox24" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm216_VisitCustomer", "CAS需求")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="XTextBox25" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm216_VisitCompany", "期望加工與生產方式(含主產出與副產品)")%>
                        </div>
                        <div class="col-10 ContentA AlignL">
                            <aspxform:XCheckBox ID="chkPrepProdBased" runat="server" checkedValue="1" class="form-check-input" />
                             <aspxform:XCheckBox ID="chkPrepProdClickDesc" runat="server" checkedValue="1" class="form-check-input" />
                        <div class="w200-btn">
                               <aspxform:XTextBox ID="txtPrepProdDesc" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                        </div>
                    </div>
                        <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm216_TripPurpose", "備註")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XTextBox ID="txtPrepProdRemark" runat="server" Rows="3" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>
                </div>

                    <div class="table-responsive-sm" id="div_change3" style="display:block;">
                      <div class="row TBborder">
                        <div class="col-12 Title pink-background text-center">
                            <%=PageLangs.Get("EForm216_VisitCustomer", "調理品代工-需求資料")%>
                        </div>
                      </div>

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm216_VisitCompany", "產品名稱")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="XTextBox7" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm216_VisitCustomer", "產品規格")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="XTextBox8" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div> 
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm216_VisitCompany", "客供原料")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="XTextBox26" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm216_VisitCustomer", "客供包材")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="XTextBox27" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>  
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm216_VisitCompany", "需求數量")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="XTextBox28" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm216_VisitCustomer", "產品溫層")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="XTextBox29" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm216_VisitCompany", "客供標籤")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="XTextBox30" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                        <div class="col-6 ContentA AlignL">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm216_VisitCustomer", "詳如下方【客供原物料】說明")%>
                            備註:檢驗費用為5000元(未稅)，檢驗單位收貨後7-10個工作天。
                        </div>
                        
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm216_VisitCompany", "八大營養標示代送檢驗")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="XTextBox31" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                        <div class="col-6 ContentA AlignL">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm216_VisitCustomer", "備註:檢驗費用為5000元(未稅)，檢驗單位收貨後7-10個工作天。")%>
                        </div>
                        
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm216_VisitCompany", "期望加工與生產方式(含主產出與副產品)")%>
                        </div>
                        <div class="col-10 ContentA AlignL">
                            <aspxform:XCheckBox ID="chkPrepOEMProdBased" runat="server" checkedValue="1" class="form-check-input" />
                             <aspxform:XCheckBox ID="chkPrepOEMProdClickDesc" runat="server" checkedValue="1" class="form-check-input" />
                        <div class="w200-btn">
                               <aspxform:XTextBox ID="txtPrepOEMProdDesc" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm216_TripPurpose", "其他加工條件")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XTextBox ID="XTextBox32" runat="server" Rows="3" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>
                </div>
                    <div class="table-responsive-sm" id="div_Nochange1" style="display:block;">
                      <div class="row TBborder">
                        <div class="col-12 Title bg-gray text-center">
                            <%=PageLangs.Get("EForm216_VisitCustomer", "需求規格與重量")%>
                        </div>
                      </div>
                        
                    <div class="row TBborder">
                        <table class="table table-bordered" id="tableD1" runat="server">
                        <thead class="table-secondary">
                            <tr>
                                <th class="tg-0pky table-secondary align-middle" style="padding: 10px"><%= PageLangs.Get("eform216_DocSeq","序號") %></th>
                                <th class="tg-0pky table-warning"><%= PageLangs.Get("eform216_ToName","成品名稱(部位)") %></th>
                                <th class="tg-0pky table-warning"><%= PageLangs.Get("eform216_ToAddress","規格") %></th>
                                <th class="tg-0pky table-warning"><%= PageLangs.Get("eform216_Remark","計價單位") %></th>
                                <th class="tg-0pky table-warning"><%= PageLangs.Get("eform216_MailNumber","需求數量") %></th>
                                <th class="tg-0pky table-warning"><%= PageLangs.Get("eform216_SendDate","允收範圍") %></th>
                                <th class="tg-0pky table-warning"><%= PageLangs.Get("eform216_MailMoney","銷售對象") %></th>
                                <th class="tg-0pky table-warning"><%= PageLangs.Get("eform216_ToName","預計銷售日程") %></th>
                                <th class="tg-0pky table-warning"><%= PageLangs.Get("eform216_ToAddress","備註") %></th>
                            </tr>

                        </thead>
                        <tbody>
                            <tr>
                                <td >
                                    <aspxform:XGridLineNo ID="xgdDocSeq" runat="server" BorderStyle='None' BorderWidth="1" TextAlign='Center' Width='100%'></aspxform:XGridLineNo></td>
                                <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="txtToName" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                 <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="txtToAddress" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                 <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="txtRemark" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="XTextBox33" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>

                                 <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="XTextBox9" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                 <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="XTextBox10" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="XTextBox34" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="XTextBox35" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                <td class="text-start" style="background-color:white">
                                    <button class="btn btn-secondary" type="button" onclick="delD1Row(this);" ><%=PageLangs.Get("Delete", "刪除") %></button>
                                </td>
                            </tr>
                        </tbody>
                    </table>
                        <div class="col-2 tr-box" id ="divAddedRevisions" >
                                <button class="btn btn-secondary text-start" runat="server" id="btnAdd" type="button" onclick="addD1Row();"><%= PageLangs.Get("eform216_AddedRevisions","新增") %></button>
                            </div>
                    </div> 
                        
                </div>
                    <div class="table-responsive-sm" id="div_change21" style="display:block;">
                      <div class="row TBborder">
                        <div class="col-12 Title green-background text-center">
                            <%=PageLangs.Get("EForm216_VisitCustomer", "主原料內容")%>
                        </div>
                      </div>

                      <div class="row TBborder">
                        <table class="table table-bordered" id="tableD2" runat="server">
                        <thead class="table-secondary">
                            <tr>
                                <th class="tg-0pky table-secondary align-middle" style="padding: 10px"><%= PageLangs.Get("eform216_DocSeq","序號") %></th>
                                <th class="tg-0pky table-warning"><%= PageLangs.Get("eform216_ToName","原料") %></th>
                                <th class="tg-0pky table-warning"><%= PageLangs.Get("eform216_ToAddress","原料名稱") %></th>
                                <th class="tg-0pky table-warning"><%= PageLangs.Get("eform216_Remark","規格") %></th>
                                <th class="tg-0pky table-warning"><%= PageLangs.Get("eform216_MailNumber","溫層") %></th>
                                <th class="tg-0pky table-warning"><%= PageLangs.Get("eform216_SendDate","數量") %></th>
                                <th class="tg-0pky table-warning"><%= PageLangs.Get("eform216_MailMoney","預備量(≧5%)") %></th>
                                <th class="tg-0pky table-warning"><%= PageLangs.Get("eform216_ToName","到貨日") %></th>
                                <th class="tg-0pky table-warning"><%= PageLangs.Get("eform216_ToAddress","備註") %></th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td >
                                    <aspxform:XGridLineNo ID="XGridLineNo1" runat="server" BorderStyle='None' BorderWidth="1" TextAlign='Center' Width='100%'></aspxform:XGridLineNo></td>
                                <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="XTextBox11" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                 <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="XTextBox12" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                 <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="XTextBox36" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="XTextBox37" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>

                                 <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="XTextBox38" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                 <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="XTextBox39" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="XTextBox40" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="XTextBox41" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                <td class="text-start" style="background-color:white">
                                    <button class="btn btn-secondary" type="button" onclick="delD2Row(this);" ><%=PageLangs.Get("Delete", "刪除") %></button>
                                </td>
                            </tr>
                        </tbody>
                    </table>
                        <div class="col-2 tr-box" id ="divAdd_change21" >
                                <button class="btn btn-secondary text-start" runat="server" id="btnAddD2" type="button" onclick="addD2Row();"><%= PageLangs.Get("eform216_AddedRevisions","新增") %></button>
                            </div>
                    </div> 
            
                </div>
                    <div class="table-responsive-sm" id="div_change31" style="display:block;">
                      <div class="row TBborder">
                        <div class="col-12 Title pink-background text-center">
                            <%=PageLangs.Get("EForm216_VisitCustomer", "客供原物料")%>
                        </div>
                      </div>
                        <div class="row TBborder">
                        <table class="table table-bordered" id="tableD3" runat="server">
                        <thead class="table-secondary">
                            <tr>
                                <th class="tg-0pky table-secondary align-middle" style="padding: 10px"><%= PageLangs.Get("eform216_DocSeq","序號") %></th>
                                <th class="tg-0pky table-warning"><%= PageLangs.Get("eform216_ToName","客供原料") %></th>
                                <th class="tg-0pky table-warning"><%= PageLangs.Get("eform216_ToAddress","原料名稱") %></th>
                                <th class="tg-0pky table-warning"><%= PageLangs.Get("eform216_Remark","規格") %></th>
                                <th class="tg-0pky table-warning"><%= PageLangs.Get("eform216_MailNumber","溫層") %></th>
                                <th class="tg-0pky table-warning"><%= PageLangs.Get("eform216_SendDate","數量") %></th>
                                <th class="tg-0pky table-warning"><%= PageLangs.Get("eform216_MailMoney","預備量(≧5%)") %></th>
                                <th class="tg-0pky table-warning"><%= PageLangs.Get("eform216_ToName","到貨日") %></th>
                                <th class="tg-0pky table-warning"><%= PageLangs.Get("eform216_ToAddress","備註") %></th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td >
                                    <aspxform:XGridLineNo ID="XGridLineNo2" runat="server" BorderStyle='None' BorderWidth="1" TextAlign='Center' Width='100%'></aspxform:XGridLineNo></td>
                                <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="XTextBox13" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                 <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="XTextBox14" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                 <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="XTextBox42" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="XTextBox43" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>

                                 <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="XTextBox44" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                 <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="XTextBox45" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="XTextBox46" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="XTextBox47" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                <td class="text-start" style="background-color:white">
                                    <button class="btn btn-secondary" type="button" onclick="delD3Row(this);" ><%=PageLangs.Get("Delete", "刪除") %></button>
                                </td>
                            </tr>
                        </tbody>
                    </table>
                        <div class="col-2 tr-box" id ="divAdd_change31" >
                                <button class="btn btn-secondary text-start" runat="server" id="btnAddD3" type="button" onclick="addD3Row();"><%= PageLangs.Get("eform216_AddedRevisions","新增") %></button>
                            </div>
                    </div> 

                        <div class="row TBborder">
                        <table class="table table-bordered" id="table1" runat="server">
                        <thead class="table-secondary">
                            <tr>
                                <th class="tg-0pky table-secondary align-middle" style="padding: 10px"><%= PageLangs.Get("eform216_DocSeq","序號") %></th>
                                <th class="tg-0pky table-secondary"><%= PageLangs.Get("eform216_ToName","客供包材") %></th>
                                <th class="tg-0pky table-secondary"><%= PageLangs.Get("eform216_ToAddress","包材名稱") %></th>
                                <th class="tg-0pky table-secondary"><%= PageLangs.Get("eform216_Remark","尺寸(長x寬/毫米)") %></th>
                                <th class="tg-0pky table-secondary"><%= PageLangs.Get("eform216_MailNumber","材質") %></th>
                                <th class="tg-0pky table-secondary"><%= PageLangs.Get("eform216_SendDate","數量") %></th>
                                <th class="tg-0pky table-secondary"><%= PageLangs.Get("eform216_MailMoney","預備量(≧4%)") %></th>
                                <th class="tg-0pky table-secondary"><%= PageLangs.Get("eform216_ToName","到貨日") %></th>
                                <th class="tg-0pky table-secondary"><%= PageLangs.Get("eform216_ToAddress","備註") %></th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td >
                                    <aspxform:XGridLineNo ID="XGridLineNo3" runat="server" BorderStyle='None' BorderWidth="1" TextAlign='Center' Width='100%'></aspxform:XGridLineNo></td>
                                <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="XTextBox48" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                 <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="XTextBox49" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                 <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="XTextBox50" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="XTextBox51" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>

                                 <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="XTextBox52" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                 <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="XTextBox53" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="XTextBox54" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="XTextBox55" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                <td class="text-start" style="background-color:white">
                                    <button class="btn btn-secondary" type="button" onclick="delD4Row(this);" ><%=PageLangs.Get("Delete", "刪除") %></button>
                                </td>
                            </tr>
                        </tbody>
                    </table>
                        <div class="col-2 tr-box" id ="divAdd_change32" >
                                <button class="btn btn-secondary text-start" runat="server" id="btnAddD4" type="button" onclick="addD4Row();"><%= PageLangs.Get("eform216_AddedRevisions","新增") %></button>
                            </div>
                    </div> 

                        <div class="row TBborder">
                        <table class="table table-bordered" id="tableD5" runat="server">
                        <thead class="table-secondary">
                            <tr>
                                <th class="tg-0pky table-secondary align-middle" style="padding: 10px"><%= PageLangs.Get("eform216_DocSeq","序號") %></th>
                                <th class="tg-0pky table-danger"><%= PageLangs.Get("eform216_ToName","客供標籤") %></th>
                                <th class="tg-0pky table-danger"><%= PageLangs.Get("eform216_ToAddress","標籤名稱") %></th>
                                <th class="tg-0pky table-danger"><%= PageLangs.Get("eform216_Remark","尺寸(長x寬/毫米)") %></th>
                                <th class="tg-0pky table-danger"><%= PageLangs.Get("eform216_MailNumber","溫層") %></th>
                                <th class="tg-0pky table-danger"><%= PageLangs.Get("eform216_SendDate","數量") %></th>
                                <th class="tg-0pky table-danger"><%= PageLangs.Get("eform216_MailMoney","預備量(≧4%)") %></th>
                                <th class="tg-0pky table-danger"><%= PageLangs.Get("eform216_ToName","到貨日") %></th>
                                <th class="tg-0pky table-danger"><%= PageLangs.Get("eform216_ToAddress","備註") %></th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td >
                                    <aspxform:XGridLineNo ID="XGridLineNo4" runat="server" BorderStyle='None' BorderWidth="1" TextAlign='Center' Width='100%'></aspxform:XGridLineNo></td>
                                <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="XTextBox56" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                 <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="XTextBox57" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                 <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="XTextBox58" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="XTextBox59" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>

                                 <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="XTextBox60" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                 <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="XTextBox61" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="XTextBox62" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="XTextBox63" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                <td class="text-start" style="background-color:white">
                                    <button class="btn btn-secondary" type="button" onclick="delD5Row(this);" ><%=PageLangs.Get("Delete", "刪除") %></button>
                                </td>
                            </tr>
                        </tbody>
                    </table>
                        <div class="col-2 tr-box" id ="divAdd_change33" >
                                <button class="btn btn-secondary text-start" runat="server" id="btnAddD5" type="button" onclick="addD5Row();"><%= PageLangs.Get("eform216_AddedRevisions","新增") %></button>
                            </div>
                    </div> 

                </div>

                    <div class="table-responsive-sm" id="div_Onchange2" style="display:block;">
                      <div class="row TBborder">
                        <div class="col-12 Title bg-gray text-center">
                            <%=PageLangs.Get("EForm216_VisitCustomer", "內袋包裝")%>
                        </div>
                      </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray LineR">
                            <%=PageLangs.Get("EForm216_VisitCustomer", "內銷/外銷")%>
                        </div>
                        <div class="col-2 Title bg-gray LineR">
                            <%=PageLangs.Get("EForm216_VisitCustomer", "內袋包材")%>
                        </div>
                        <div class="col-1 Title bg-gray LineR">
                            <%=PageLangs.Get("EForm216_VisitCustomer", "內袋大小")%>
                        </div>
                        <div class="col-1 Title bg-gray LineR">
                            <%=PageLangs.Get("EForm216_VisitCustomer", "內袋顏色")%>
                        </div>
                        <div class="col-2 Title bg-gray LineR">
                            <%=PageLangs.Get("EForm216_VisitCustomer", "托盤")%>
                        </div>
                        <div class="col-2 Title bg-gray LineR">
                            <%=PageLangs.Get("EForm216_VisitCustomer", "標籤種類")%>
                        </div>
                        <div class="col-1 Title bg-gray LineR">
                            <%=PageLangs.Get("EForm216_VisitCustomer", "標籤位置")%>
                        </div>
                        <div class="col-1 Title bg-gray LineR">
                            <%=PageLangs.Get("EForm216_VisitCustomer", "內袋包裝備註")%>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 ContentB BrText LineR">
                                    <select class="form-select" aria-label="Default select example">
                                        <option selected="">系統設備部系統設</option>
                                        <option value="1">One</option>
                                        <option value="2">Two</option>
                                        <option value="3">Three</option>
                                    </select>
                        </div>
                        <div class="col-2 ContentB BrText LineR">
                                    <select class="form-select" aria-label="Default select example">
                                        <option selected="">系統設備部系統設</option>
                                        <option value="1">One</option>
                                        <option value="2">Two</option>
                                        <option value="3">Three</option>
                                    </select>
                        </div>
                        <div class="col-1 ContentA AlignC">
                            內袋大小
                        </div>
                        <div class="col-1 ContentA AlignC">
                            內袋顏色
                        </div>
                        <div class="col-2 ContentB BrText LineR">
                                    <select class="form-select" aria-label="Default select example">
                                        <option selected="">系統設備部系統設</option>
                                        <option value="1">One</option>
                                        <option value="2">Two</option>
                                        <option value="3">Three</option>
                                    </select>
                        </div>
                        <div class="col-2 ContentB BrText LineR">
                                    <select class="form-select" aria-label="Default select example">
                                        <option selected="">系統設備部系統設</option>
                                        <option value="1">One</option>
                                        <option value="2">Two</option>
                                        <option value="3">Three</option>
                                    </select>
                        </div>
                        <div class="col-1 ContentA AlignC">
                            位置
                        </div>
                        <div class="col-1 ContentA AlignC">
                            備註
                        </div>

                    </div>

                </div>
                    <div class="table-responsive-sm" id="div_Onchange3" style="display:block;">
                      <div class="row TBborder">
                        <div class="col-12 Title bg-gray text-center">
                            <%=PageLangs.Get("EForm216_VisitCustomer", "外箱包裝")%>
                        </div>
                      </div>
                        <div class="row TBborder">
                        <div class="col-2 Title bg-gray LineR">
                            <%=PageLangs.Get("EForm216_VisitCustomer", "定量/定包")%>
                        </div>
                        <div class="col-2 Title bg-gray LineR">
                            <%=PageLangs.Get("EForm216_VisitCustomer", "內袋包材")%>
                        </div>
                        <div class="col-1 Title bg-gray LineR">
                            <%=PageLangs.Get("EForm216_VisitCustomer", "外箱大小")%>
                        </div>
                        <div class="col-1 Title bg-gray LineR">
                            <%=PageLangs.Get("EForm216_VisitCustomer", "裝箱方式")%>
                        </div>
                        <div class="col-2 Title bg-gray LineR">
                            <%=PageLangs.Get("EForm216_VisitCustomer", "箱入數")%>
                        </div>
                        <div class="col-2 Title bg-gray LineR">
                            <%=PageLangs.Get("EForm216_VisitCustomer", "外箱標籤")%>
                        </div>
                        <div class="col-1 Title bg-gray LineR">
                            <%=PageLangs.Get("EForm216_VisitCustomer", "標籤位置")%>
                        </div>
                        <div class="col-1 Title bg-gray LineR">
                            <%=PageLangs.Get("EForm216_VisitCustomer", "外箱包裝備註")%>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 ContentB BrText LineR">
                                    <select class="form-select" aria-label="Default select example">
                                        <option selected="">系統設備部系統設</option>
                                        <option value="1">One</option>
                                        <option value="2">Two</option>
                                        <option value="3">Three</option>
                                    </select>
                        </div>
                        <div class="col-2 ContentB BrText LineR">
                                    <select class="form-select" aria-label="Default select example">
                                        <option selected="">系統設備部系統設</option>
                                        <option value="1">One</option>
                                        <option value="2">Two</option>
                                        <option value="3">Three</option>
                                    </select>
                        </div>
                        <div class="col-1 ContentA AlignC">
                            <aspxform:XTextBox ID="XTextBox15" runat="server" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                        <div class="col-1 ContentA AlignC">
                            裝箱方式
                        </div>
                        <div class="col-2 ContentB BrText LineR">
                                    <select class="form-select" aria-label="Default select example">
                                        <option selected="">系統設備部系統設</option>
                                        <option value="1">One</option>
                                        <option value="2">Two</option>
                                        <option value="3">Three</option>
                                    </select>
                        </div>
                        <div class="col-2 ContentB BrText LineR">
                                    <select class="form-select" aria-label="Default select example">
                                        <option selected="">系統設備部系統設</option>
                                        <option value="1">One</option>
                                        <option value="2">Two</option>
                                        <option value="3">Three</option>
                                    </select>
                        </div>
                        <div class="col-1 ContentA AlignC">
                            位置
                        </div>
                        <div class="col-1 ContentA AlignC">
                            備註
                        </div>

                    </div>


                        <%--一行兩格格式--%>
                    <%--<div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm216_VisitCompany", "定量/定包")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="XTextBox17" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm216_VisitCustomer", "外箱包材")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="XTextBox18" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm216_VisitCompany", "外箱大小")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="XTextBox70" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm216_VisitCustomer", "裝箱方式")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="XTextBox71" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm216_VisitCompany", "箱入數")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="XTextBox72" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm216_VisitCustomer", "外箱標籤")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="XTextBox73" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm216_VisitCompany", "標籤位置")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="XTextBox74" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm216_VisitCustomer", "內袋包裝備註")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="XTextBox75" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>  --%>               
                </div>
                    <div class="table-responsive-sm" id="div_change32" style="display:block;">
                      <div class="row TBborder">
                        <div class="col-12 Title pink-background text-center">
                            <%=PageLangs.Get("EForm216_VisitCustomer", "付款及計日條件")%>
                        </div>
                      </div>

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm216_VisitCompany", "付款條件")%>
                        </div>
                        <div class="col-2 ContentA AlignL">
                            <aspxform:XTextBox ID="XTextBox19" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm216_VisitCustomer", "訂金")%>
                        </div>
                        <div class="col-2 ContentA AlignL">
                            <aspxform:XTextBox ID="XTextBox20" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm216_VisitCustomer", "尾款條件")%>
                        </div>
                        <div class="col-2 ContentA AlignL">
                            <aspxform:XTextBox ID="XTextBox16" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm216_VisitCompany", "生產起算日")%>
                        </div>
                        <div class="col-2 ContentA AlignL">
                            <aspxform:XTextBox ID="XTextBox17" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm216_VisitCustomer", "運費")%>
                        </div>
                        <div class="col-2 ContentA AlignL">
                            <aspxform:XTextBox ID="XTextBox18" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm216_VisitCustomer", "瑕疵品協議")%>
                        </div>
                        <div class="col-2 ContentA AlignL">
                            <aspxform:XTextBox ID="XTextBox64" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>
                </div>
                    <div class="table-responsive-sm" id="div_change33" style="display:block;">
                      <div class="row TBborder">
                        <div class="col-12 Title pink-background text-center">
                            <%=PageLangs.Get("EForm216_VisitCustomer", "貨運及出貨資料")%>
                        </div>
                      </div>

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm216_VisitCompany", "收貨地址")%>
                        </div>
                        <div class="col-6 ContentA AlignL">
                            <aspxform:XTextBox ID="XTextBox21" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm216_VisitCustomer", "物流公司")%>
                        </div>
                        <div class="col-2 ContentA AlignL">
                            <aspxform:XTextBox ID="XTextBox22" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>    
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm216_VisitCompany", "收貨人姓名")%>
                        </div>
                        <div class="col-2 ContentA AlignL">
                            <aspxform:XTextBox ID="XTextBox65" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm216_VisitCustomer", "收貨人電話")%>
                        </div>
                        <div class="col-2 ContentA AlignL">
                            <aspxform:XTextBox ID="XTextBox66" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                        <div class="col-4 ContentA AlignL">
                              <%=PageLangs.Get("EForm216_VisitCustomer", "(客戶派車請填物流公司)")%>                        
                        </div>
                    </div>  
                </div>


                    <div class="mt-4">
                        <!-- 各表單內容 -->
                        <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server" HasOption="true"></uc3:ucSelectCoSign>
                        <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server" ReadOnly="false" />
                        <uc3:uceSignHistory ID="uceSignHistory" runat="server" />
                        <uc3:uceFormComment ID="uceFormComment" runat="server" />
                        <uc3:ucFlowMetro ID="ucFlowMetro" runat="server" />
                        <uc3:uceFormApply ID="uceFormApply" runat="server" />
                    </div>
                </div>
            </section>
            <footer>
            </footer>
            <div>
                <input type="hidden" id="hidBpStation" runat="server">
            </div>

            <div>
                <input type="hidden" id="Hidden5" runat="server">
                <input type="hidden" id="Hidden6" runat="server">
                <input type="hidden" id="Hidden7" runat="server">
                <input type="hidden" id="Hidden8" runat="server">
                <input type="hidden" id="Hidden9" runat="server">
            </div>
            <div>
            </div>
        </div>
        <uc3:loading ID="Loading" runat="server"></uc3:loading>

    </form>
    <script type="text/javascript">
        TOPCO.FnsReady.push(function () {

        });

        //必填欄位
        validateMsg = {


        };

    </script>   
</body>
</html>
