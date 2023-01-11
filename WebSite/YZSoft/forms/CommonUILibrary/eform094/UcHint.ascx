<%@ Control Language="C#" AutoEventWireup="true" CodeFile="UcHint.ascx.cs" Inherits="YZSoft_forms_CommonUILibrary_eform094_UcHint" %>

<h2 class="SubTitle"><%= PageLangs.Get("eform094_label_SubTitle","注意事項：") %></h2>
<p class="ListText font-red"><%= PageLangs.Get("eform094_label_ListText1","1.公司所有公告，包含發電子郵件給Topco all及設立新公告於EIP網站的人員，皆需提出公告申請表單。") %></p>
<p class="ListText font-red"><%= PageLangs.Get("eform094_label_ListText2","2.公告類型解釋如下：") %></p>
<ul class="ListText font-red">
    <li>• <%= PageLangs.Get("eform094_label_ListText2_1","例行性公告：原先已授權各單位可自行公告，公告內容主要為例行性事項宣導。") %></li>
    <li>• <%= PageLangs.Get("eform094_label_ListText2_2","簽呈類公告：凡經長官核准書面簽呈或電子簽呈後，必需附上簽呈檔案，以作為依據。") %></li>
    <li>• <%= PageLangs.Get("eform094_label_ListText2_3","其它類公告：以上二種類型的公告之外，需經由董事長簽核方能發起公告。") %></li>
</ul>
<p class="ListText font-red"><%= PageLangs.Get("eform094_label_ListText3","3.公告表單一旦核准後會自動轉入系統發出，故送出表單前，請檢查公告內容正確性和附加檔案。") %></p>
<p class="ListText font-red"><%= PageLangs.Get("eform094_label_ListText4","4.凡公告皆需經過執行長與董事長的核准才能發起公告。") %></p>
