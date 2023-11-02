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
        var masterTable = "FRM166";
        var srv = new FRM166Service(_dbSrv);
        uceFormHeader.FormName = PageLangs.Get("eform166_FormName", "專利核駁處理單");
        lblAttachTitle.InnerText = PageLangs.Get("eform166_NoticeImportant", "新案申請單");
        lblApplyEmpnoTitle.InnerText = PageLangs.Get("eform166_NoticeImportant", "申請人");
        lblNationNameTitle.InnerText = PageLangs.Get("eform166_NoticeImportant", "國別");
        lblNameTitle.InnerText = PageLangs.Get("eform166_NoticeImportant", "專利名稱");
        lblInventorTitle.InnerText = PageLangs.Get("eform166_NoticeImportant", "發明人");
        lblOwnerTitle.InnerText = PageLangs.Get("eform166_NoticeImportant", "所有權人");
        lblManualNameTitle.InnerText = PageLangs.Get("eform166_NoticeImportant", "專利說明書");
        lblApplyCaseNoTitle.InnerText = PageLangs.Get("eform166_NoticeImportant", "申請案號");
        lblOfficalDocNameTitle.InnerText = PageLangs.Get("eform166_NoticeImportant", "官方意見書");
        lblOfficalDocNameNote.Text= PageLangs.Get("eform166_NoticeImportant", "注意：此欄位填寫官方意見書的檔名，檔名需與附加檔案一致，檔案一律在附加檔案上傳");
        lblAdminMemoTitle.InnerText = PageLangs.Get("eform166_NoticeImportant", "意見");
        lblROCurrencyTitle.InnerText = PageLangs.Get("eform166_NoticeImportant", "答辯選項幣別");
        lblPT_ROTitle.InnerText = PageLangs.Get("eform166_NoticeImportant", "答辯選項");
        //lblNoticeImportantTitle.InnerText = PageLangs.Get("eform166_NoticeImportant", "答辯選項");
        var CoCode = "";
        var IPR_ID = "";
        if (Request["CoCode"] != null)
        {
            CoCode = Request["CoCode"].ToString();
        }
        if (Request["IPR_ID"] != null)
        {
            IPR_ID= Request["IPR_ID"].ToString();
        }
        Bind(srv);
        System.Data.DataTable DB165=srv.GetAttach(CoCode,IPR_ID);
        if(DB165.Rows.Count>0)
        {
            lblAttach.NavigateUrl= DB165.Rows[0]["FormUrl"].ToString();
            lblAttach.Text = DB165.Rows[0]["FormName"].ToString();

            lblNationName.InnerText = DB165.Rows[0]["PT_NationName"].ToString();
            lblName.InnerText = DB165.Rows[0]["PT_Name"].ToString();
            lblInventor.InnerText = DB165.Rows[0]["PT_Inventor"].ToString();
            lblOwner.InnerText = DB165.Rows[0]["PT_Owner"].ToString();
            lblManualName.InnerText = DB165.Rows[0]["PT_ManualName"].ToString();
         //   atcApplyEmpno.Text=DB165.Rows[0]["ApplyEmpName"].ToString();
         //   atcApplyEmpno.Value=DB165.Rows[0]["ApplyEmpNo"].ToString();
        }
        var ROCurrency = srv.GetROCurrency();
        for (int i = 0; i < ROCurrency.Rows.Count; i++)
            {
             ListItem listitem = new ListItem(ROCurrency.Rows[i]["CurrencyName"].ToString(), ROCurrency.Rows[i]["SID"].ToString());            
             ddlROCurrency.Items.Add(listitem);
            }

        
    }
    /// <summary>
    /// 資料繫結
    /// </summary>
    private void Bind(FRM166Service srv)
    {
        atcApplyEmpno.DataSource = srv.GetApplyEmpno();
        atcApplyEmpno.DataBind();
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
    <script src="../../scripts/eForm/eform166.js?20230911"></script>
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
                    <!-- 各表單內容 -->
                    <div class="mt-4">

                        <table class="table table-bordered ">
                            <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-2">
                                  
                                    <label id="lblAttachTitle" runat="server" />
                                </td>
                                <td class="col-10 TBborder text-left">
                                     
                                   <aspxform:XHyperLink id="lblAttach" runat="server" href="" target="_blank"></aspxform:XHyperLink>
                                </td>
                            </tr>
                             <tr class="bg-white text-center">
                                 <td class="table-secondary TBborder text-center align-middle col-2">
                                     <span class="font-red">*</span>
                                     <label id="lblApplyEmpnoTitle" runat="server" />
                                 </td>
                                 <td class="col-10 TBborder text-left">
                                      <div class="col-2 text-left">
                                     <cc1:AutoComplete ID="atcApplyEmpno" runat="server" ValueField="empno" TextField="empnamec" SearchField="empno,empnamec" >
                                        <Columns>
                                            <cc1:AutoCompleteColumn BaseFieldName="empnamec" Title="中文姓名" Width="100px" />
                                        </Columns>                                   
                                    </cc1:AutoComplete>
                                          </div>
                                         <aspxform:XTextBox ID="hidApplyEmpno" runat="server" HiddenInput="true"></aspxform:XTextBox>

                                 </td>
                             </tr>
                              <tr class="bg-white text-center">
                                  <td class="table-secondary TBborder text-center align-middle col-2">
                                     
                                      <label id="lblNationNameTitle" runat="server" />
                                  </td>
                                  <td class="col-10 TBborder text-left">
                                      <label id="lblNationName" runat="server" />
                                  </td>
                              </tr>
                              <tr class="bg-white text-center">
                                  <td class="table-secondary TBborder text-center align-middle col-2">
                                     
                                      <label id="lblNameTitle" runat="server" />
                                  </td>
                                  <td class="col-10 TBborder text-left">
                                       <label id="lblName" runat="server" />
                                     
                                  </td>
                              </tr>
                                <tr class="bg-white text-center">
                                 <td class="table-secondary TBborder text-center align-middle col-2">
                                    
                                     <label id="lblInventorTitle" runat="server" />
                                 </td>
                                 <td class="col-10 TBborder text-left">
                                      <label id="lblInventor" runat="server" />
                                    
                                 </td>
                             </tr>
                               <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-2">
                                    
                                    <label id="lblOwnerTitle" runat="server" />
                                </td>
                                <td class="col-10 TBborder text-left">
                                    <label id="lblOwner" runat="server" />
                                </td>
                            </tr>
                               <tr class="bg-white text-center">
                                    <td class="table-secondary TBborder text-center align-middle col-2">
                                      
                                        <label id="lblManualNameTitle" runat="server" />
                                    </td>
                                    <td class="col-10 TBborder text-left">
                                        <label id="lblManualName" runat="server" />
                                    </td>
                                </tr>
                                  <tr class="bg-white text-center">
                                   <td class="table-secondary TBborder text-center align-middle col-2">
                                       <span class="font-red">*</span>
                                       <label id="lblApplyCaseNoTitle" runat="server" />
                                   </td>
                                   <td class="col-10 TBborder text-left">
                                        <aspxform:XTextBox ID="txtApplyCaseNo" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100" ></aspxform:XTextBox>
                                   </td>
                               </tr>
                                   <tr class="bg-white text-center">
                                    <td class="table-secondary TBborder text-center align-middle col-2">
                                        <span class="font-red">*</span>
                                        <label id="lblOfficalDocNameTitle" runat="server" />
                                    </td>
                                    <td class="col-10 TBborder text-left">
                                         <aspxform:XTextBox ID="txtOfficalDocName" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100" ></aspxform:XTextBox>
                                        <aspxform:XLabel ID="lblOfficalDocNameNote" runat="server" CssClass="TableText font-red"></aspxform:XLabel>
                                    </td>
                                </tr>
                                   <tr class="bg-white text-center">
                                    <td class="table-secondary TBborder text-center align-middle col-2">
                                        <span class="font-red">*</span>
                                        <label id="lblAdminMemoTitle" runat="server" />
                                    </td>
                                    <td class="col-10 TBborder text-left">
                                        <aspxform:XTextBox ID="txtAdminMemo" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine" Rows="3"></aspxform:XTextBox>
                                    </td>
                                </tr>
                                   <tr class="bg-white text-center">
                                    <td class="table-secondary TBborder text-center align-middle col-2">
                                        <span class="font-red">*</span>
                                        <label id="lblROCurrencyTitle" runat="server" />
                                    </td>
                                    <td class="col-10 TBborder text-left">
                                        <div class="col-3 text-left">
                                           <aspxform:XDropDownList ID="ddlROCurrency" runat="server">
           
                                           </aspxform:XDropDownList>
                                            </div>
                                           <aspxform:XTextBox ID="hidROCurrency" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                       
                                    </td>
                                </tr>
                             
                                <tr class="bg-white text-center">
                                 <td class="table-secondary TBborder text-center align-middle col-2">
                                     <span class="font-red">*</span>
                                     <label id="lblPT_ROTitle" runat="server" />
                                 </td>
                                 <td class="col-10 TBborder text-left">
                                             <table class="table table-bordered">
                                                    <tr class="bg-white text-center">
         
                                                        <td class="text-center align-middle col-2 bg-LYellow" rowspan="6">
                                                           <label id="Label1" runat="server">放棄答辯，本申請案結案</label>
                                                        </td>
                                                         <td class="col-6 bg-min-gray text-left">
                                                             <label id="Label4" runat="server">總費用</label>
                                                        </td>
                                                         <td class="col-2 text-left">
                                                            <label id="Label5" runat="server">約0元</label>
                                                        </td>
                                                    </tr>
                                                    <tr class="bg-white text-center">
           
                                                       <td class="col-6 bg-min-gray text-left">
                                                             <label id="Label3" runat="server">依事務所日後所寄帳單及憑證為準，含官方規費</label>
                                                        </td>
                                                         <td class="col-2 text-left">
                                                            <label id="Label6" runat="server">約0元</label>
                                                        </td>
                                                    </tr>
                                                  <tr class="bg-white text-center">
    
                                                        <td class="col-6 bg-min-gray text-left">
                                                              <label id="Label7" runat="server">代理人費用</label>
                                                         </td>
                                                          <td class="col-2 text-left">
                                                             <label id="Label8" runat="server">約0元</label>
                                                         </td>
                                                     </tr>
                                                  <tr class="bg-white text-center">
    
                                                       <td class="col-6 bg-min-gray text-left">
                                                             <label id="Label9" runat="server">事務所費用</label>
                                                        </td>
                                                         <td class="col-2 text-left">
                                                            <label id="Label10" runat="server">約0元</label>
                                                        </td>
                                                    </tr>
                                                  <tr class="bg-white text-center">
    
                                                      <td class="col-6 bg-min-gray text-left">
                                                            <label id="Label11" runat="server">其他費用</label>
                                                       </td>
                                                        <td class="col-2 text-left">
                                                           <label id="Label12" runat="server">約0元</label>
                                                       </td>
                                                   </tr>
                                                  <tr class="bg-white text-center">
    
                                                         <td class="col-8 bg-min-gray text-left" >
                                                               <label id="Label13" runat="server">其他說明</label>
                                                          </td>
                                                          <td class="col-2">
                                                                   <aspxform:XTextBox ID="XTextBox1" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100" TextMode="MultiLine" ></aspxform:XTextBox>
                                                             </td>
                                                   </tr>
                                               
                                                 <!-------------------------->
                                                   <tr class="bg-white text-center">
                                                       
                                                          <td class="text-center align-middle col-2 bg-LYellow" rowspan="6">
                                                             <label id="Label15" runat="server">同意答辯</label>
                                                          </td>
                                                           <td class="col-6 bg-min-gray">
                                                               <label id="Label16" runat="server">總費用</label>
                                                          </td>
                                                           <td class="col-2">
                                                              <label id="Label17" runat="server">約0元</label>
                                                          </td>
                                                      </tr>
                                                      <tr class="bg-white text-center">
     
                                                         <td class="col-6 bg-min-gray">
                                                               <label id="Label18" runat="server">依事務所日後所寄帳單及憑證為準，含官方規費</label>
                                                          </td>
                                                           <td class="col-2">
                                                              <label id="Label19" runat="server">約0元</label>
                                                          </td>
                                                      </tr>
                                                    <tr class="bg-white text-center">
    
                                                          <td class="col-6 bg-min-gray">
                                                                <label id="Label20" runat="server">代理人費用</label>
                                                           </td>
                                                            <td class="col-2">
                                                               <label id="Label21" runat="server">約0元</label>
                                                           </td>
                                                       </tr>
                                                    <tr class="bg-white text-center">
    
                                                         <td class="col-6 bg-min-gray">
                                                               <label id="Label22" runat="server">事務所費用</label>
                                                          </td>
                                                           <td class="col-2">
                                                              <label id="Label23" runat="server">約0元</label>
                                                          </td>
                                                      </tr>
                                                    <tr class="bg-white text-center">
    
                                                        <td class="col-6 bg-min-gray">
                                                              <label id="Label24" runat="server">其他費用</label>
                                                         </td>
                                                          <td class="col-2">
                                                             <label id="Label25" runat="server">約0元</label>
                                                         </td>
                                                     </tr>
                                                    <tr class="bg-white text-center">
    
                                                         <td class="col-8 bg-min-gray">
                                                               <label id="Label26" runat="server">其他說明</label>
                                                          </td>
                                                          <td class="col-2" >
                                                                   <aspxform:XTextBox ID="XTextBox2" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100" TextMode="MultiLine"></aspxform:XTextBox>
                                                             </td>
                                                   </tr>
                                                  
                                                   <!-------------------------->

                                                       <tr class="bg-white text-center">
     
                                                            <td class="text-center align-middle col-2 bg-LYellow" rowspan="6">
                                                               <label id="Label2" runat="server">由事務所提供進一步意見</label>
                                                            </td>
                                                             <td class="col-6 bg-min-gray">
                                                                 <label id="Label14" runat="server">總費用</label>
                                                            </td>
                                                             <td class="col-2">
                                                                <label id="Label27" runat="server">約0元</label>
                                                            </td>
                                                        </tr>
                                                        <tr class="bg-white text-center">
     
                                                           <td class="col-6 bg-min-gray">
                                                                 <label id="Label28" runat="server">依事務所日後所寄帳單及憑證為準，含官方規費</label>
                                                            </td>
                                                             <td class="col-2">
                                                                <label id="Label29" runat="server">約0元</label>
                                                            </td>
                                                        </tr>
                                                      <tr class="bg-white text-center">
    
                                                            <td class="col-6 bg-min-gray">
                                                                  <label id="Label30" runat="server">代理人費用</label>
                                                             </td>
                                                              <td class="col-2">
                                                                 <label id="Label31" runat="server">約0元</label>
                                                             </td>
                                                         </tr>
                                                      <tr class="bg-white text-center">
    
                                                           <td class="col-6 bg-min-gray">
                                                                 <label id="Label32" runat="server">事務所費用</label>
                                                            </td>
                                                             <td class="col-2">
                                                                <label id="Label33" runat="server">約0元</label>
                                                            </td>
                                                        </tr>
                                                      <tr class="bg-white text-center">
    
                                                          <td class="col-6 bg-min-gray">
                                                                <label id="Label34" runat="server">其他費用</label>
                                                           </td>
                                                            <td class="col-2">
                                                               <label id="Label35" runat="server">約0元</label>
                                                           </td>
                                                       </tr>
                                                       <tr class="bg-white text-center">
    
                                                             <td class="col-8 bg-min-gray" >
                                                                   <label id="Label36" runat="server">其他說明</label>
                                                              </td>
                                                              <td class="col-2" >
                                                                       <aspxform:XTextBox ID="XTextBox3" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"   TextMode="MultiLine"  ></aspxform:XTextBox>
                                                                 </td>
                                                       </tr>
                                                    
                                                 </table>
        
                                 </td>
                             </tr>
                        </table>
                        
                    </div>


                    <div class="mt-4">
                        <uc3:ucSelectCoSign id="ucSelectCoSign" runat="server"></uc3:ucSelectCoSign>
                        <uc3:uceFormFileUpload id="uceFormFileUpload" runat="server"></uc3:uceFormFileUpload>
                        <uc3:ucUsereFormHistory id="ucUsereFormHistory" runat="server"></uc3:ucUsereFormHistory>
                        <uc3:uceSignHistory id="uceSignHistory" runat="server"></uc3:uceSignHistory>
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
		}

		TOPCO.FnBeforeSubmit = function (data) {
			//送件前事件
		}
		
		TOPCO.FnsReady.push(function () {
			//表單載入後事件
        });
    </script>
    </form>
</body>
</html>
