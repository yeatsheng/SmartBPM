<%@ Page Language="C#" AutoEventWireup="true" CodeFile="AXX_LeaveRule.aspx.cs" Inherits="YZSoft_forms_XForm_eform004_AXX_LeaveRule" %>


<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1, maximum-scale=0.5" />
    <script type="text/javascript" src="../js/jquery-1.3.2.min.js"></script>


    <title><%=PageLangs.Get("EForm004_absTitle", "請假相關規定")%></title>
    

</head>
<body style="width: 100%;">
    <form id="form1" runat="server">
        <div>
            <table border="0" cellspacing="1" cellpadding="5" height="94" class="s9lh14ls1" style="width: 98%"
                bgcolor="#CCCCCC">
                <tr class="s9lh14ls1">
                    <td bgcolor="#FFCCFF" style="height: 20px; width: 100%; text-align: center" colspan="3">
                        <a id="section01" href="#事假"></a><a id="section02" href="#家庭照顧假"></a>
                        <a id="section03" href="#一般病假"></a><a id="section04" href="#生理假"></a>
                        <a id="section05" href="#無薪安胎假"></a><a id="section06" href="#一般產假"></a>
                        <a id="section07" href="#陪產假"></a><a id="section08" href="#婚假"></a>
                        <a id="section09" href="#喪假"></a><a id="section10" href="#公假"></a>
                        <a id="section11" href="#公傷病假"></a><a id="section12" href="#特休假"></a>
                        <a id="section13" href="#加班補休"></a>
                        <a name="事假"> </a>
                        <asp:Label ID="title" Text="" runat="server"><%=PageLangs.Get("EForm004_absTitle", "請假相關規定")%></asp:Label>
                    </td>
                </tr>
                <tr class="s9lh14ls1">
                    <td style="height: 10px; width: 100%" bgcolor="#f1f1f1" colspan="3">
                        <asp:Label ID="Label1" Text="" runat="server">1. <%=PageLangs.Get("EForm004_abs1", "事假")%></asp:Label>
                    </td>
                </tr>
                <tr class="s9lh14ls1" bgcolor="#FFFFFF">
                    <td style="height: 10px; width: 3%" bgcolor="#FFFFFF">
                        &nbsp;&nbsp;&nbsp;&nbsp;<asp:Label ID="Label2" Text="1.1" runat="server"></asp:Label>
                    </td>
                    <td style="height: 10px; width: 97%" bgcolor="#FFFFFF" colspan="2">
                        <asp:Label ID="Label6" Text="" runat="server">
                            <%=PageLangs.Get("EForm004_abs1_1", "員工因有事故必須親自處理者，得請事假，全年以十四日為限。")%>
                        </asp:Label>
                    </td>
                </tr>
                <tr class="s9lh14ls1" bgcolor="#FFFFFF">
                    <td style="height: 10px; width: 3%" bgcolor="#FFFFFF">
                        &nbsp;&nbsp;&nbsp;&nbsp;<asp:Label ID="Label22" Text="1.2 " runat="server"></asp:Label>
                    </td>
                    <td style="height: 10px; width: 97%" bgcolor="#FFFFFF" colspan="3">
                        <asp:Label ID="Label23" Text=""
                            runat="server"><%=PageLangs.Get("EForm004_abs1_2", "事假超過十四日應改請特休假，若當年已無特休假，則依留職停薪論。")%></asp:Label>
                    </td>
                </tr>
                <tr class="s9lh14ls1">
                    <td style="height: 10px; width: 100%" bgcolor="#f1f1f1" colspan="3">
                        <asp:Label ID="Label3" Text="" runat="server">2. <%=PageLangs.Get("EForm004_abs2", "家庭照顧假")%></asp:Label>
                    </td>
                </tr>
                <tr class="s9lh14ls1" bgcolor="#FFFFFF">
                    <td style="height: 10px; width: 3%" bgcolor="#FFFFFF">
                    </td>
                    <td style="height: 10px; width: 97%" bgcolor="#FFFFFF" colspan="3">
                        <a name="一般病假"></a>
                        <a name="無薪病假"></a>
                        <asp:Label ID="Label5" Text=""
                            runat="server"><%=PageLangs.Get("EForm004_abs2_1", "員工於其家庭成員預防接種、發生嚴重之疾病或其他重大事故須親自照顧時，得請家庭照顧假，其請假日數併入事假計算，全年以七日為限。")%></asp:Label>
                    </td>
                </tr>
                <tr class="s9lh14ls1">
                    <td style="height: 10px; width: 100%" bgcolor="#f1f1f1" colspan="3">
                        <asp:Label ID="Label7" Text=" 	" runat="server">3.
                            <%=PageLangs.Get("EForm004_abs3", "育嬰留職停薪假")%>
                        </asp:Label>
                    </td>
                </tr>
                
                <tr class="s9lh14ls1" bgcolor="#FFFFFF">
                    <td style="height: 10px; width: 3%" bgcolor="#FFFFFF">
                    </td>
                    <td style="height: 10px; width: 97%" bgcolor="#FFFFFF" colspan="3">
                        <a name="一般病假"></a>
                        <a name="無薪病假"></a>
                        <asp:Label ID="Label8" Text=""
                            runat="server"><%=PageLangs.Get("EForm004_abs3_1", "員工任職滿六個月後，於每一子女三歲前，得申請育嬰留職停薪，期間至該子女滿三歲止，至少六個月，但不得逾二年；同時撫育子女二人以上者，其育嬰留職停薪期間應合併計算，最長以最幼子女受撫育二年為限。")%></asp:Label>
                    </td>
                </tr>
                <tr class="s9lh14ls1">
                    <td style="height: 10px; width: 100%" bgcolor="#f1f1f1" colspan="3">
                        <asp:Label ID="Label4" Text="" runat="server">4. <%=PageLangs.Get("EForm004_abs4", "病假")%></asp:Label>
                    </td>
                </tr>
                <tr class="s9lh14ls1" bgcolor="#FFFFFF">
                    <td style="height: 10px; width: 3%" bgcolor="#FFFFFF">
                        &nbsp;&nbsp;&nbsp;&nbsp;<asp:Label ID="Label115" Text="4.1 " runat="server"></asp:Label>
                    </td>
                    <td style="height: 10px; width: 97%" bgcolor="#FFFFFF" colspan="3">
                        <asp:Label ID="Label116" Text=""
                            runat="server"><%=PageLangs.Get("EForm004_abs4_1", "員工因普通傷病、疾病或生理原因必須治療或休養者，得依規定請病假。")%></asp:Label>
                    </td>
                </tr>
                <tr class="s9lh14ls1" bgcolor="#FFFFFF">
                    <td style="height: 10px; width: 3%" bgcolor="#FFFFFF">
                        &nbsp;&nbsp;&nbsp;&nbsp;<asp:Label ID="Label10" Text="4.2 " runat="server"></asp:Label>
                    </td>
                    <td style="height: 10px; width: 97%" bgcolor="#FFFFFF" colspan="3">
                        <asp:Label ID="Label9" Text="" runat="server"><%=PageLangs.Get("EForm004_abs4_2", "未住院者，一年內合計不得超過三十日。")%></asp:Label>
                    </td>
                </tr>
                <tr class="s9lh14ls1" bgcolor="#FFFFFF">
                    <td style="height: 10px; width: 3%" bgcolor="#FFFFFF">
                        &nbsp;&nbsp;&nbsp;&nbsp;<asp:Label ID="Label11" Text="4.3 " runat="server"></asp:Label>
                    </td>
                    <td style="height: 10px; width: 97%" bgcolor="#FFFFFF" colspan="3">
                        <asp:Label ID="Label12" Text="" runat="server"><%=PageLangs.Get("EForm004_abs4_3", "住院者，二年內合計不得超過一年。")%></asp:Label>
                    </td>
                </tr>
                <tr class="s9lh14ls1" bgcolor="#FFFFFF">
                    <td style="height: 10px; width: 3%" bgcolor="#FFFFFF">
                        &nbsp;&nbsp;&nbsp;&nbsp;<asp:Label ID="Label13" Text="4.4 " runat="server"></asp:Label>
                    </td>
                    <td style="height: 10px; width: 97%" bgcolor="#FFFFFF" colspan="3">
                        <asp:Label ID="Label14" Text="" runat="server"><%=PageLangs.Get("EForm004_abs4_4", "未住院病假與住院病假二年內合計不得超過一年。")%></asp:Label>
                    </td>
                </tr>
                <tr class="s9lh14ls1" bgcolor="#FFFFFF">
                    <td style="height: 10px; width: 3%" bgcolor="#FFFFFF">
                        &nbsp;&nbsp;&nbsp;&nbsp;<asp:Label ID="Label15" Text="4.5 " runat="server"></asp:Label>
                    </td>
                    <td style="height: 10px; width: 97%" bgcolor="#FFFFFF" colspan="3">
                        <asp:Label ID="Label16" Text="" runat="server">
                            <%=PageLangs.Get("EForm004_abs4_5", "經醫師診斷，罹患癌症（含原位癌）採門診方式治療者，其治療或休養期間併入住院病假計算。")%>
                        </asp:Label>
                    </td>
                </tr>
                <tr class="s9lh14ls1" bgcolor="#FFFFFF">
                    <td style="height: 10px; width: 3%" bgcolor="#FFFFFF">
                        &nbsp;&nbsp;&nbsp;&nbsp;<asp:Label ID="Label17" Text="4.6 " runat="server"></asp:Label>
                    </td>
                    <td style="height: 10px; width: 97%" bgcolor="#FFFFFF" colspan="3">
                        <asp:Label ID="Label18" Text=""
                            runat="server"><%=PageLangs.Get("EForm004_abs4_6", "若超過前述規定之期限，得以事假或特別休假抵充。抵充後仍未痊癒者，得辦理留職停薪，但期間以一年為限。")%></asp:Label>
                    </td>
                </tr>
                <tr class="s9lh14ls1" bgcolor="#FFFFFF">
                    <td style="height: 10px; width: 3%" bgcolor="#FFFFFF">
                        &nbsp;&nbsp;&nbsp;&nbsp;<asp:Label ID="Label19" Text="4.7 " runat="server"></asp:Label>
                    </td>
                    <td style="height: 10px; width: 97%" bgcolor="#FFFFFF" colspan="3">
                        <a name="生理假"></a>
                        <asp:Label ID="Label20" Text="" runat="server">
                            <%=PageLangs.Get("EForm004_abs4_7", "病假超過一日應檢附就醫證明，連續三日（含）以上應檢附區域醫院（含）以上之診斷證明。")%>
                        </asp:Label>
                    </td>
                </tr>
                <tr class="s9lh14ls1" bgcolor="#FFFFFF">
                    <td style="height: 10px; width: 3%" bgcolor="#FFFFFF">
                        &nbsp;&nbsp;&nbsp;&nbsp;<asp:Label ID="Label100" Text="4.8 " runat="server"></asp:Label>
                    </td>
                    <td style="height: 10px; width: 97%" bgcolor="#FFFFFF" colspan="3">
                        <a name="生理假"></a>
                        <asp:Label ID="Label101" Text="" runat="server">
                            <%=PageLangs.Get("EForm004_abs4_8", "生理假：依性別平等法規定，女性員工因生理日致工作有困難者，每月得請生理假一日，全年請假日數未逾三日，不併入病假計算，其餘日數併入病假計算。")%>
                        </asp:Label>
                    </td>
                </tr>
                <tr class="s9lh14ls1" bgcolor="#FFFFFF">
                    <td style="height: 10px; width: 3%" bgcolor="#FFFFFF">
                        &nbsp;&nbsp;&nbsp;&nbsp;<asp:Label ID="Label21" Text="4.9 " runat="server"></asp:Label>
                    </td>
                    <td style="height: 10px; width: 97%" bgcolor="#FFFFFF" colspan="3">
                        <a name="生理假"></a>
                        <asp:Label ID="Label102" Text="" runat="server">
                            <%=PageLangs.Get("EForm004_abs4_9", "懷孕期間經醫師診斷需安胎休養者，其治療、照護或休養期間，併入住院病假計算，應檢附區域醫院（含）以上之診斷證明。")%>
                        </asp:Label>
                    </td>
                </tr>
                <tr class="s9lh14ls1">
                    <td style="height: 10px; width: 100%" bgcolor="#f1f1f1" colspan="3">
                        <asp:Label ID="Label27" Text=" " runat="server">5. <%=PageLangs.Get("EForm004_abs5", "產假")%></asp:Label>
                    </td>
                </tr>
                <tr class="s9lh14ls1" bgcolor="#FFFFFF">
                    <td style="height: 10px; width: 3%" bgcolor="#FFFFFF">
                        &nbsp;&nbsp;&nbsp;&nbsp;<asp:Label ID="Label28" Text="5.1 " runat="server"></asp:Label>
                    </td>
                    <td style="height: 10px; width: 97%" bgcolor="#FFFFFF" colspan="3">
                        <asp:Label ID="Label29" Text=""
                            runat="server"><%=PageLangs.Get("EForm004_abs5_1", "員工分娩前後，給予八週之產假，申請者應檢附嬰兒出生證明或載有生母及嬰兒姓名、出生年月日、身分證統一編號之戶口名簿影本。")%></asp:Label>
                    </td>
                </tr>
                <tr class="s9lh14ls1" bgcolor="#FFFFFF">
                    <td style="height: 10px; width: 3%" bgcolor="#FFFFFF">
                        &nbsp;&nbsp;&nbsp;&nbsp;<asp:Label ID="Label30" Text="5.2 " runat="server"></asp:Label>
                    </td>
                    <td style="height: 10px; width: 97%" bgcolor="#FFFFFF" colspan="3">
                        <asp:Label ID="Label31" Text="" runat="server">
                            <%=PageLangs.Get("EForm004_abs5_2", "妊娠三個月以上流產者，給予四週之產假，申請者應檢附醫院診斷證明。")%>
                        </asp:Label>
                    </td>
                </tr>
                <tr class="s9lh14ls1" bgcolor="#FFFFFF">
                    <td style="height: 10px; width: 3%" bgcolor="#FFFFFF">
                        &nbsp;&nbsp;&nbsp;&nbsp;<asp:Label ID="Label32" Text="5.3 " runat="server"></asp:Label>
                    </td>
                    <td style="height: 10px; width: 97%" bgcolor="#FFFFFF" colspan="3">
                        <asp:Label ID="Label33" Text="" runat="server">
                            <%=PageLangs.Get("EForm004_abs5_3", "妊娠二個月以上未滿三個月流產者，給予一週之產假，申請者應檢附醫院診斷證明。")%>
                        </asp:Label>
                    </td>
                </tr>
                <tr class="s9lh14ls1" bgcolor="#FFFFFF">
                    <td style="height: 10px; width: 3%" bgcolor="#FFFFFF">
                        &nbsp;&nbsp;&nbsp;&nbsp;<asp:Label ID="Label34" Text="5.4 " runat="server"></asp:Label>
                    </td>
                    <td style="height: 10px; width: 97%" bgcolor="#FFFFFF" colspan="3">
                        <a name="陪產假"></a>
                        <asp:Label ID="Label35" Text="" runat="server">
                            <%=PageLangs.Get("EForm004_abs5_4", "妊娠未滿二個月流產者，給予五日之產假，申請者應檢附醫院診斷證明。")%>
                        </asp:Label>
                    </td>
                </tr>
                <tr class="s9lh14ls1">
                    <td style="height: 10px; width: 100%" bgcolor="#f1f1f1" colspan="3">
                        <asp:Label ID="Label36" Text=" " runat="server">6. <%=PageLangs.Get("EForm004_abs6", "產檢假與陪產檢及陪產假")%></asp:Label>
                    </td>
                </tr>
                <tr class="s9lh14ls1" bgcolor="#FFFFFF">
                    <td style="height: 10px; width: 3%" bgcolor="#FFFFFF">
                        &nbsp;&nbsp;&nbsp;&nbsp;<asp:Label ID="Label37" Text="6.1 " runat="server"></asp:Label>
                    </td>
                    <td style="height: 10px; width: 97%" bgcolor="#FFFFFF" colspan="3">
                        <asp:Label ID="Label38" Text="" runat="server">
                            <%=PageLangs.Get("EForm004_abs6_1", "員工於妊娠期間，給予七日之產檢假。")%>
                        </asp:Label>
                    </td>
                </tr>
                <tr class="s9lh14ls1" bgcolor="#FFFFFF">
                    <td style="height: 10px; width: 3%" bgcolor="#FFFFFF">
                        &nbsp;&nbsp;&nbsp;&nbsp;<asp:Label ID="Label39" Text="6.2 " runat="server"></asp:Label>
                    </td>
                    <td style="height: 10px; width: 97%" bgcolor="#FFFFFF" colspan="3">
                        <a name="婚假"></a>
                        <asp:Label ID="Label40" Text="" runat="server">
                            <%=PageLangs.Get("EForm004_abs6_3", "員工於配偶妊娠期間或在配偶分娩當日及其前後合計十五日期間內，擇十日申請陪產檢及陪產假。")%>
                        </asp:Label>
                    </td>
                </tr>
                <tr class="s9lh14ls1" bgcolor="#FFFFFF">
                    <td style="height: 10px; width: 3%" bgcolor="#FFFFFF">
                        &nbsp;&nbsp;&nbsp;&nbsp;<asp:Label ID="Label24" Text="6.3 " runat="server"></asp:Label>
                    </td>
                    <td style="height: 10px; width: 97%" bgcolor="#FFFFFF" colspan="3">
                        <a name="婚假"></a>
                        <asp:Label ID="Label25" Text="" runat="server">
                            <%=PageLangs.Get("EForm004_abs6_4", "申請產檢假及於配偶妊娠期間之陪產檢及陪產假，應檢附媽媽手冊封面或其他可證明相關文件。")%>
                        </asp:Label>
                    </td>
                </tr>
                <tr class="s9lh14ls1" bgcolor="#FFFFFF">
                    <td style="height: 10px; width: 3%" bgcolor="#FFFFFF">
                        &nbsp;&nbsp;&nbsp;&nbsp;<asp:Label ID="Label122" Text="6.4 " runat="server"></asp:Label>
                    </td>
                    <td style="height: 10px; width: 97%" bgcolor="#FFFFFF" colspan="3">
                        <a name="婚假"></a>
                        <asp:Label ID="Label123" Text="" runat="server">
                            <%=PageLangs.Get("EForm004_abs6_5", "申請陪伴配偶生產之陪產檢及陪產假應檢附嬰兒出生證明或載有生父及嬰兒姓名、出生年月日、身分證統一編號之戶口名簿影本。")%>
                        </asp:Label>
                    </td>
                </tr>
                <tr class="s9lh14ls1">
                    <td style="height: 10px; width: 100%" bgcolor="#f1f1f1" colspan="3">
                        <asp:Label ID="Label41" Text=" 7.	" runat="server">7. <%=PageLangs.Get("EForm004_abs7", "婚假")%></asp:Label>
                    </td>
                </tr>
                <tr class="s9lh14ls1" bgcolor="#FFFFFF">
                    <td style="height: 10px; width: 3%" bgcolor="#FFFFFF">
                        &nbsp;&nbsp;&nbsp;&nbsp;<asp:Label ID="Label42" Text="7.1 " runat="server"></asp:Label>
                    </td>
                    <td style="height: 10px; width: 97%" bgcolor="#FFFFFF" colspan="3">
                        <asp:Label ID="Label43" Text="" runat="server">
                            <%=PageLangs.Get("EForm004_abs7_1", "員工結婚給予婚假八日。自結婚登記日前十日起三個月內請休。但經雇主同意者，得於一年內請畢。")%>
                        </asp:Label>
                    </td>
                </tr>
                <tr class="s9lh14ls1" bgcolor="#FFFFFF">
                    <td style="height: 10px; width: 3%" bgcolor="#FFFFFF">
                        &nbsp;&nbsp;&nbsp;&nbsp;<asp:Label ID="Label44" Text="7.2 " runat="server"></asp:Label>
                    </td>
                    <td style="height: 10px; width: 97%" bgcolor="#FFFFFF" colspan="3">
                        <a name="喪假"></a>
                        <asp:Label ID="Label45" Text=""
                            runat="server"><%=PageLangs.Get("EForm004_abs7_2", "申請婚假應檢附結婚證書影本或載有結婚登記日之戶口名簿影本，逾期未歸責雇主原因視同放棄。")%></asp:Label>
                    </td>
                </tr>
                <tr class="s9lh14ls1">
                    <td style="height: 10px; width: 100%" bgcolor="#f1f1f1" colspan="3">
                        <asp:Label ID="Label46" Text=" " runat="server">8. <%=PageLangs.Get("EForm004_abs8", "喪假")%></asp:Label>
                    </td>
                </tr>
                <tr class="s9lh14ls1" bgcolor="#FFFFFF">
                    <td style="height: 10px; width: 3%" bgcolor="#FFFFFF">
                        &nbsp;&nbsp;&nbsp;&nbsp;<asp:Label ID="Label47" Text="8.1 " runat="server"></asp:Label>
                    </td>
                    <td style="height: 10px; width: 97%" bgcolor="#FFFFFF" colspan="3">
                        <asp:Label ID="Label48" Text="" runat="server">
                            <%=PageLangs.Get("EForm004_abs8_1", "（繼、養）父母、配偶喪亡者，給予喪假八日。")%>
                        </asp:Label>
                    </td>
                </tr>
                <tr class="s9lh14ls1" bgcolor="#FFFFFF">
                    <td style="height: 10px; width: 3%" bgcolor="#FFFFFF">
                        &nbsp;&nbsp;&nbsp;&nbsp;<asp:Label ID="Label49" Text="8.2 " runat="server"></asp:Label>
                    </td>
                    <td style="height: 10px; width: 97%" bgcolor="#FFFFFF" colspan="3">
                        <asp:Label ID="Label50" Text="" runat="server">
                            <%=PageLangs.Get("EForm004_abs8_2", "祖父母、子女、配偶之（繼、養）父母喪亡者，給予喪假六日。")%>
                        </asp:Label>
                    </td>
                </tr>
                <tr class="s9lh14ls1" bgcolor="#FFFFFF">
                    <td style="height: 10px; width: 3%" bgcolor="#FFFFFF">
                        &nbsp;&nbsp;&nbsp;&nbsp;<asp:Label ID="Label51" Text="8.3 " runat="server"></asp:Label>
                    </td>
                    <td style="height: 10px; width: 97%" bgcolor="#FFFFFF" colspan="3">
                        <asp:Label ID="Label52" Text="" runat="server">
                            <%=PageLangs.Get("EForm004_abs8_3", "曾祖父母、兄弟姊妹、配偶之祖父母喪亡者，給予喪假三日。")%>
                        </asp:Label>
                    </td>
                </tr>
                <tr class="s9lh14ls1" bgcolor="#FFFFFF">
                    <td style="height: 10px; width: 3%" bgcolor="#FFFFFF">
                        &nbsp;&nbsp;&nbsp;&nbsp;<asp:Label ID="Label53" Text="8.4 " runat="server"></asp:Label>
                    </td>
                    <td style="height: 10px; width: 97%" bgcolor="#FFFFFF" colspan="3">
                        <a name="公假"></a>
                        <asp:Label ID="Label54" Text=""
                            runat="server"><%=PageLangs.Get("EForm004_abs8_4", "申請喪假應檢附訃文或載有家屬死亡日期之戶口名簿影本，得依習俗分次給假，並於喪亡日起百日內休完，逾期未歸責雇主原因視同放棄。")%></asp:Label>
                    </td>
                </tr>
                <tr class="s9lh14ls1">
                    <td style="height: 10px; width: 100%" bgcolor="#f1f1f1" colspan="3">
                        <asp:Label ID="Label55" Text=" " runat="server">9. <%=PageLangs.Get("EForm004_abs9", "公假")%></asp:Label>
                    </td>
                </tr>
                <tr class="s9lh14ls1" bgcolor="#FFFFFF">
                    <td style="height: 10px; width: 3%" bgcolor="#FFFFFF">
                        &nbsp;&nbsp;&nbsp;<asp:Label ID="Label56" Text="9.1 " runat="server"></asp:Label>
                    </td>
                    <td style="height: 10px; width: 97%" bgcolor="#FFFFFF" colspan="3">
                        <asp:Label ID="Label57" Text="" runat="server"><%=PageLangs.Get("EForm004_abs9_1", "參加軍事召集或兵役調查。")%></asp:Label>
                    </td>
                </tr>
                <tr class="s9lh14ls1" bgcolor="#FFFFFF">
                    <td style="height: 10px; width: 3%" bgcolor="#FFFFFF">
                        &nbsp;&nbsp;&nbsp;<asp:Label ID="Label58" Text="9.2 " runat="server"></asp:Label>
                    </td>
                    <td style="height: 10px; width: 97%" bgcolor="#FFFFFF" colspan="3">
                        <asp:Label ID="Label59" Text="" runat="server"><%=PageLangs.Get("EForm004_abs9_2", "受派參加政府機關召集之集會。")%></asp:Label>
                    </td>
                </tr>
                <tr class="s9lh14ls1" bgcolor="#FFFFFF">
                    <td style="height: 10px; width: 3%" bgcolor="#FFFFFF">
                        &nbsp;&nbsp;&nbsp;<asp:Label ID="Label60" Text="9.3 " runat="server"></asp:Label>
                    </td>
                    <td style="height: 10px; width: 97%" bgcolor="#FFFFFF" colspan="3">
                        <asp:Label ID="Label61" Text="" runat="server"><%=PageLangs.Get("EForm004_abs9_3", "核准參加與職務有直接關係之技能檢定。")%></asp:Label>
                    </td>
                </tr>
                <tr class="s9lh14ls1" bgcolor="#FFFFFF">
                    <td style="height: 10px; width: 3%" bgcolor="#FFFFFF">
                        &nbsp;&nbsp;&nbsp;<asp:Label ID="Label62" Text="9.4 " runat="server"></asp:Label>
                    </td>
                    <td style="height: 10px; width: 97%" bgcolor="#FFFFFF" colspan="3">
                        <asp:Label ID="Label63" Text="" runat="server"><%=PageLangs.Get("EForm004_abs9_4", "員工對公司有特殊貢獻或表現優異者，得經執行長同意核定後，給假作為獎勵。")%></asp:Label>
                    </td>
                </tr>
                <tr class="s9lh14ls1" bgcolor="#FFFFFF">
                    <td style="height: 10px; width: 3%" bgcolor="#FFFFFF">
                        &nbsp;&nbsp;&nbsp;<asp:Label ID="Label64" Text="9.5 " runat="server"></asp:Label>
                    </td>
                    <td style="height: 10px; width: 97%" bgcolor="#FFFFFF" colspan="3">
                        <a name="公傷病假"></a>
                        <asp:Label ID="Label65" Text="" runat="server"><%=PageLangs.Get("EForm004_abs9_5", "申請公假須檢附證明文件。")%></asp:Label>
                    </td>
                </tr>
                <tr class="s9lh14ls1">
                    <td style="height: 10px; width: 100%" bgcolor="#f1f1f1" colspan="3">
                        <asp:Label ID="Label66" Text="	" runat="server">10. <%=PageLangs.Get("EForm004_abs10", "公傷病假")%></asp:Label>
                    </td>
                </tr>
                <tr class="s9lh14ls1" bgcolor="#FFFFFF">
                    <td style="height: 10px; width: 3%" bgcolor="#FFFFFF">
                        &nbsp;&nbsp;&nbsp;<asp:Label ID="Label67" Text="10.1 " runat="server"></asp:Label>
                    </td>
                    <td style="height: 10px; width: 97%" bgcolor="#FFFFFF" colspan="3">
                        <asp:Label ID="Label68" Text="" runat="server">
                            <%=PageLangs.Get("EForm004_abs10_1", "員工因遭遇職業災害而致殘廢、傷害或疾病者，其治療、休養期間給予公傷病假，但期間以二年為限。")%>
                        </asp:Label>
                    </td>
                </tr>
                <tr class="s9lh14ls1" bgcolor="#FFFFFF">
                    <td style="height: 10px; width: 3%" bgcolor="#FFFFFF">
                        &nbsp;&nbsp;&nbsp;<asp:Label ID="Label69" Text="10.2 " runat="server"></asp:Label>
                    </td>
                    <td style="height: 10px; width: 97%" bgcolor="#FFFFFF" colspan="3">
                        <a name="特休假"></a>
                        <asp:Label ID="Label70" Text="" runat="server">
                            <%=PageLangs.Get("EForm004_abs10_2", "其餘規定依管理規章第七章第四條職業災害補償辦理。")%>
                        </asp:Label>
                    </td>
                </tr>
                <tr class="s9lh14ls1">
                    <td style="height: 10px; width: 100%" bgcolor="#f1f1f1" colspan="3">
                        <asp:Label ID="Label71" Text=" 11.&#9;新制-特休假" runat="server">11.<%=PageLangs.Get("EForm004_abs11", "新制-特休假")%></asp:Label>
                    </td>
                </tr>
                <tr class="s9lh14ls1" bgcolor="#FFFFFF">
                    <td style="height: 10px; width: 3%" bgcolor="#FFFFFF">
                        &nbsp;&nbsp;&nbsp;<asp:Label ID="Label26" Text="11.1 " runat="server"></asp:Label>
                    </td>
                    <td style="height: 10px; width: 97%" bgcolor="#FFFFFF" colspan="3">
                        <asp:Label ID="Label119" Text="" runat="server"><%=PageLangs.Get("EForm004_abs11_1", "任職滿六個月～未滿一年者，三日。")%></asp:Label>
                    </td>
                </tr>
                <tr class="s9lh14ls1" bgcolor="#FFFFFF">
                    <td style="height: 10px; width: 3%" bgcolor="#FFFFFF">
                        &nbsp;&nbsp;&nbsp;<asp:Label ID="Label72" Text="11.2 " runat="server"></asp:Label>
                    </td>
                    <td style="height: 10px; width: 97%" bgcolor="#FFFFFF" colspan="3">
                        <asp:Label ID="Label73" Text="" runat="server"><%=PageLangs.Get("EForm004_abs11_2", "任職滿一年～未滿二年者，七日。")%></asp:Label>
                    </td>
                </tr>
                <tr class="s9lh14ls1" bgcolor="#FFFFFF">
                    <td style="height: 10px; width: 3%" bgcolor="#FFFFFF">
                        &nbsp;&nbsp;&nbsp;<asp:Label ID="Label74" Text="11.3 " runat="server"></asp:Label>
                    </td>
                    <td style="height: 10px; width: 97%" bgcolor="#FFFFFF" colspan="3">
                        <asp:Label ID="Label75" Text="" runat="server"><%=PageLangs.Get("EForm004_abs11_3", "任職滿二年～未滿三年者，十日。")%></asp:Label>
                    </td>
                </tr>
                <tr class="s9lh14ls1" bgcolor="#FFFFFF">
                    <td style="height: 10px; width: 3%" bgcolor="#FFFFFF">
                        &nbsp;&nbsp;&nbsp;<asp:Label ID="Label76" Text="11.4 " runat="server"></asp:Label>
                    </td>
                    <td style="height: 10px; width: 97%" bgcolor="#FFFFFF" colspan="3">
                        <asp:Label ID="Label77" Text="" runat="server"><%=PageLangs.Get("EForm004_abs11_4", "任職滿三年～未滿五年者，每年十四日。")%></asp:Label>
                    </td>
                </tr>
                <tr class="s9lh14ls1" bgcolor="#FFFFFF">
                    <td style="height: 10px; width: 3%" bgcolor="#FFFFFF">
                        &nbsp;&nbsp;&nbsp;<asp:Label ID="Label78" Text="11.5 " runat="server"></asp:Label>
                    </td>
                    <td style="height: 10px; width: 97%" bgcolor="#FFFFFF" colspan="3">
                        <asp:Label ID="Label79" Text="" runat="server"><%=PageLangs.Get("EForm004_abs11_5", "任職滿五年～未滿十年者，每年十五日。")%></asp:Label>
                    </td>
                </tr>
                <tr class="s9lh14ls1" bgcolor="#FFFFFF">
                    <td style="height: 10px; width: 3%" bgcolor="#FFFFFF">
                        &nbsp;&nbsp;&nbsp;<asp:Label ID="Label120" Text="11.6 " runat="server"></asp:Label>
                    </td>
                    <td style="height: 10px; width: 97%" bgcolor="#FFFFFF" colspan="3">
                        <asp:Label ID="Label121" Text="" runat="server"><%=PageLangs.Get("EForm004_abs11_6", "任職滿十年以上者，每一年加給一日，加至三十日為止。")%></asp:Label>
                    </td>
                </tr>
                <tr class="s9lh14ls1" bgcolor="#FFFFFF">
                    <td style="height: 10px; width: 3%" bgcolor="#FFFFFF">
                        &nbsp;&nbsp;&nbsp;<asp:Label ID="Label80" Text="11.7 " runat="server"></asp:Label>
                    </td>
                    <td style="height: 10px; width: 97%" bgcolor="#FFFFFF" colspan="3">
                        <asp:Label ID="Label81" Text="" runat="server"><%=PageLangs.Get("EForm004_abs11_7", "依員工到職日為年資起算基準（含服務起算年資），於到職滿半年之次日起始得提出申請。")%></asp:Label>
                    </td>
                </tr>
                <tr class="s9lh14ls1" bgcolor="#FFFFFF">
                    <td style="height: 10px; width: 3%" bgcolor="#FFFFFF">
                        &nbsp;&nbsp;&nbsp;<asp:Label ID="Label82" Text="11.8 " runat="server"></asp:Label>
                    </td>
                    <td style="height: 10px; width: 97%" bgcolor="#FFFFFF" colspan="3">
                        <asp:Label ID="Label83" Text=""
                            runat="server"><%=PageLangs.Get("EForm004_abs11_8", "前項之特別休假日，由員工排定之。但公司基於經營上之急迫需求或員工個人因素，得與他方協商調整。")%></asp:Label>
                    </td>
                </tr>
                <tr class="s9lh14ls1" bgcolor="#FFFFFF">
                    <td style="height: 10px; width: 3%" bgcolor="#FFFFFF">
                        &nbsp;&nbsp;&nbsp;<asp:Label ID="Label84" Text="11.9 " runat="server"></asp:Label>
                    </td>
                    <td style="height: 10px; width: 97%" bgcolor="#FFFFFF" colspan="3">
                        <asp:Label ID="Label85" Text=""
                            runat="server"><%=PageLangs.Get("EForm004_abs11_9", "依公司之正常工作時數將每一休假日換算為八小時，員工之特別休假於年度終結未休之日數，得遞延至次一年度實施。次一年度終結或契約終止仍未休之日數，由公司發給工資。")%></asp:Label>
                    </td>
                </tr>
                <tr class="s9lh14ls1" bgcolor="#FFFFFF">
                    <td style="height: 10px; width: 3%" bgcolor="#FFFFFF">
                        &nbsp;&nbsp;&nbsp;<asp:Label ID="Label86" Text="11.10 " runat="server"></asp:Label>
                    </td>
                    <td style="height: 10px; width: 97%" bgcolor="#FFFFFF" colspan="3">
                        <asp:Label ID="Label87" Text="" runat="server">
                            <%=PageLangs.Get("EForm004_abs11_10", "為安排職務代理，員工申請特休假應依下列規定提早申請，經權責主管核准後始得休假。")%>
                        </asp:Label>
                    </td>
                </tr>
                <tr class="s9lh14ls1" bgcolor="#FFFFFF">
                    <td style="height: 10px; width: 3%" bgcolor="#FFFFFF">
                        &nbsp;&nbsp;&nbsp;<asp:Label ID="Label111" runat="server"></asp:Label>
                    </td>
                    <td style="height: 10px; width: 3%" bgcolor="#FFFFFF">
                        &nbsp;&nbsp;&nbsp;<asp:Label ID="Label103" Text="11.10.1 " runat="server"></asp:Label>
                    </td>
                    <td style="height: 10px; width: 97%" bgcolor="#FFFFFF" colspan="3">
                        <asp:Label ID="Label104" Text="" runat="server">
                            <%=PageLangs.Get("EForm004_abs11_101", "休假二～三日者，須於二個工作日前提出申請。")%>
                        </asp:Label>
                    </td>
                </tr>
                <tr class="s9lh14ls1" bgcolor="#FFFFFF">
                    <td style="height: 10px; width: 3%" bgcolor="#FFFFFF">
                        &nbsp;&nbsp;&nbsp;<asp:Label ID="Label112" runat="server"></asp:Label>
                    </td>
                    <td style="height: 10px; width: 3%" bgcolor="#FFFFFF">
                        &nbsp;&nbsp;&nbsp;<asp:Label ID="Label105" Text="11.10.2 " runat="server"></asp:Label>
                    </td>
                    <td style="height: 10px; width: 97%" bgcolor="#FFFFFF" colspan="3">
                        <asp:Label ID="Label106" Text="" runat="server">
                            <%=PageLangs.Get("EForm004_abs11_102", "休假四～五日者，須於五個工作日前提出申請。")%>
                        </asp:Label>
                    </td>
                </tr>
                <tr class="s9lh14ls1" bgcolor="#FFFFFF">
                    <td style="height: 10px; width: 3%" bgcolor="#FFFFFF">
                        &nbsp;&nbsp;&nbsp;<asp:Label ID="Label113" runat="server"></asp:Label>
                    </td>
                    <td style="height: 10px; width: 3%" bgcolor="#FFFFFF">
                        &nbsp;&nbsp;&nbsp;<asp:Label ID="Label107" Text="11.10.3 " runat="server"></asp:Label>
                    </td>
                    <td style="height: 10px; width: 97%" bgcolor="#FFFFFF" colspan="3">
                        <asp:Label ID="Label108" Text="" runat="server">
                            <%=PageLangs.Get("EForm004_abs11_103", "休假五日以上者，須於十個工作日前提出申請。")%>
                        </asp:Label>
                    </td>
                </tr>
                <tr class="s9lh14ls1" bgcolor="#FFFFFF">
                    <td style="height: 10px; width: 3%" bgcolor="#FFFFFF">
                        &nbsp;&nbsp;&nbsp;<asp:Label ID="Label114" runat="server"></asp:Label>
                    </td>
                    <td style="height: 10px; width: 3%" bgcolor="#FFFFFF">
                        &nbsp;&nbsp;&nbsp;<asp:Label ID="Label109" Text="11.10.4 " runat="server"></asp:Label>
                    </td>
                    <td style="height: 10px; width: 97%" bgcolor="#FFFFFF" colspan="3">
                        <asp:Label ID="Label110" Text="" runat="server">
                            <%=PageLangs.Get("EForm004_abs11_104", "未符合上述規定者以事假計，特殊情況由權責主管據實核定。")%>
                        </asp:Label>
                    </td>
                </tr>
                <tr class="s9lh14ls1" bgcolor="#FFFFFF">
                    <td style="height: 10px; width: 3%" bgcolor="#FFFFFF">
                        &nbsp;&nbsp;<asp:Label ID="Label88" Text="11.11 " runat="server"></asp:Label>
                    </td>
                    <td style="height: 10px; width: 97%" bgcolor="#FFFFFF" colspan="3">
                        <asp:Label ID="Label89" Text="" runat="server">
                            <%=PageLangs.Get("EForm004_abs11_11", "單位主管得要求特休假申請人更改休假時間以免影響公司業務。")%>
                        </asp:Label>
                    </td>
                </tr>
                <tr class="s9lh14ls1" bgcolor="#FFFFFF">
                    <td style="height: 10px; width: 3%" bgcolor="#FFFFFF">
                        &nbsp;&nbsp;<asp:Label ID="Label90" Text="11.12 " runat="server"></asp:Label>
                    </td>
                    <td style="height: 10px; width: 97%" bgcolor="#FFFFFF" colspan="3">
                        <asp:Label ID="Label91" Text="" runat="server">
                            <%=PageLangs.Get("EForm004_abs11_12", "公司得因需要安排員工配合休假，並自當年度可休假日數扣抵。")%>
                        </asp:Label>
                    </td>
                </tr>
                <tr class="s9lh14ls1" bgcolor="#FFFFFF">
                    <td style="height: 10px; width: 3%" bgcolor="#FFFFFF">
                        &nbsp;&nbsp;<asp:Label ID="Label92" Text="11.13 " runat="server"></asp:Label>
                    </td>
                    <td style="height: 10px; width: 97%" bgcolor="#FFFFFF" colspan="3">
                        <a name="加班補休"></a>
                        <asp:Label ID="Label93" Text="" runat="server">
                            <%=PageLangs.Get("EForm004_abs11_13", "員工不得於請准在假之情況下再繼續申請特休假。")%>
                        </asp:Label>
                    </td>
                </tr>
                <tr class="s9lh14ls1">
                    <td style="height: 10px; width: 100%" bgcolor="#f1f1f1" colspan="3">
                        <asp:Label ID="Label94" Text=" 	" runat="server">12.<%=PageLangs.Get("EForm004_abs12", "加班補休")%></asp:Label>
                    </td>
                </tr>
                <tr class="s9lh14ls1" bgcolor="#FFFFFF">
                    <td style="height: 10px; width: 3%" bgcolor="#FFFFFF">
                        &nbsp;&nbsp;&nbsp;<asp:Label ID="Label95" Text="12.1" runat="server"></asp:Label>
                    </td>
                    <td style="height: 10px; width: 97%" bgcolor="#FFFFFF" colspan="3">
                        <asp:Label ID="Label96" Text=" " runat="server">
                            <%=PageLangs.Get("EForm004_abs12_1", "申請加班補休之最少請假時數為2小時，最多不得超過16小時。")%>
                        </asp:Label>
                    </td>
                </tr>
                <tr class="s9lh14ls1" bgcolor="#FFFFFF">
                    <td style="height: 10px; width: 3%" bgcolor="#FFFFFF">
                        &nbsp;&nbsp;&nbsp;<asp:Label ID="Label117" Text="12.2" runat="server"></asp:Label>
                    </td>
                    <td style="height: 10px; width: 97%" bgcolor="#FFFFFF" colspan="3">
                        <asp:Label ID="Label118" Text=" " runat="server">
                            <%=PageLangs.Get("EForm004_abs12_2", "主管司機配合主管出差或休假時，則不受上限16小時之限制。")%>
                        </asp:Label>
                    </td>
                </tr>
                <tr class="s9lh14ls1">
                    <td style="height: 10px; width: 100%" bgcolor="#f1f1f1" colspan="3">
                        <asp:Label ID="Label97" Text=" 13." runat="server"></asp:Label>
                    </td>
                </tr>
                <tr class="s9lh14ls1" bgcolor="#FFFFFF">
                    <td style="height: 10px; width: 3%" bgcolor="#FFFFFF">
                        &nbsp;&nbsp;&nbsp;<asp:Label ID="Label98" runat="server"></asp:Label>
                    </td>
                    <td style="height: 10px; width: 97%" bgcolor="#FFFFFF" colspan="3">
                        <asp:Label ID="Label99" Text=""
                            runat="server"><%=PageLangs.Get("EForm004_abs13_1", "各部門同時間內請特休假與加班補休之人數合計不得超過該部門總人數的40％（四捨五入到整數），但因部門整體活動、經執行長核准或特殊情況，則不受此限。")%></asp:Label>
                    </td>
                </tr>
            </table>
        </div>
    </form>
</body>
</html>
