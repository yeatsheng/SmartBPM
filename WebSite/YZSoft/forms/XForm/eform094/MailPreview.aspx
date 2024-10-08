<%@ Page Language="C#" Inherits="BaseForm" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcHtmlText.ascx" TagName="ucHtmlText" TagPrefix="uc3" %>


<script runat="server">
    protected void Page_Load(object sender, EventArgs e)
    {
        var formdata = GetFormData<Form094Data>();
        lblAnnounceDeptValue.Text = formdata.FRM094.AnnounceRangeValue == "02" ? formdata.APP_EFORM_COMMON.ApplyDeptName : formdata.FRM094.EIPAnnounceDept;
        lblAnnounceClassValue.Text = formdata.FRM094.AnnounceRangeValue == "02" ? formdata.FRM094.AnnounceRangeClass : formdata.FRM094.EIPAnnounceClass;
        lblAnnouncePersion.Text = formdata.APP_EFORM_COMMON.ApplyEmpName;
        lblAnnounceTopic.Text = formdata.FRM094.AnnounceRangeValue == "02" ? formdata.FRM094.EmailAnnounceTopic : formdata.FRM094.EIPAnnounceTopic;
        //lblAnnounceContent.Text = formdata.FRM094.AnnounceRangeValue == "02" ? formdata.FRM094.EmailAnnounceContent : formdata.FRM094.EIPAnnounceContent;
        var lblHtmlval = "";
        if (formdata.FRM094.AnnounceRangeValue == "02")
        {
            lblHtmlval = formdata.FRM094.EmailAnnounceContent;
        }
        else
        {
            lblHtmlval = formdata.FRM094.EIPAnnounceContent;
        }

        lblAnnounceContent.Text = lblHtmlval.Replace("\n", "<br />").Replace("\r\n", "<br />");


        // 使用 uc3 控制項中的 lblData 來顯示公告內容
        //uctAnnounceContent.XDataBind = formdata.FRM094.AnnounceRangeValue == "02" ? formdata.FRM094.EmailAnnounceContent : formdata.FRM094.EIPAnnounceContent;
        //uctAnnounceContent.ContentText = val22;


        //if (!string.IsNullOrEmpty(formdata.FRM094.EIPAnnounceLinkURL))
        //{
        //    hlkAnnounceLinkURL.NavigateUrl = formdata.FRM094.EIPAnnounceLinkURL;
        //    hlkAnnounceLinkURL.Visible = true;
        //    lblAnnounceLinkURL.Visible = false;
        //}
        if (!string.IsNullOrEmpty(formdata.FRM094.EIPAnnounceLinkURL))
        {
            hlkAnnounceLinkURL.NavigateUrl = formdata.FRM094.EIPAnnounceLinkURL;
            hlkAnnounceLinkURL.Text = formdata.FRM094.EIPAnnounceLinkURL; // 顯示網址
            hlkAnnounceLinkURL.Visible = true;
            lblAnnounceLinkURL.Visible = false;
        }
        else
        {
            hlkAnnounceLinkURL.Visible = false;
            lblAnnounceLinkURL.Visible = true;
        }
        if (formdata.FRM094.AnnounceRangeValue != "02")
        {
            var dateS = string.Empty;
            var dateE = string.Empty;

            if (formdata.FRM094.EIPAnnounceDateS.HasValue)
            {
                dateS = formdata.FRM094.EIPAnnounceDateS.Value.ToString("yyyy/MM/dd");
            }

            if (formdata.FRM094.EIPAnnounceDateE.HasValue)
            {
                dateE = formdata.FRM094.EIPAnnounceDateE.Value.ToString("yyyy/MM/dd");
            }

            trAnnounceDate.Visible = true;
            lblAnnounceDate.Text = string.Format("{0} ~ {1}", dateS, dateE);
        }
    }
</script>

<html>
<head runat="server">
    <title><%= PageLangs.Get("eform094_FormName", "公告申請表") %></title>
    <script src="../../scripts/jquery-3.5.1.min.js"></script>

</head>
<body>
    <form runat="server">
        <div style='padding-bottom: 30px; width: 1024px; margin: 0 auto 0 auto;'>
            <div style='width: 1024px; margin-top: 30px;'>
                <h3 style='display: block; margin-left: 6px; vertical-align: baseline; font-size: 1.2em; color: #027b94;'>
                    <img src="../../images/eForm/title_mark.gif" /><%= PageLangs.Get("eform094_label_AnnounceClassValue","公告類別") %></h3>
                <table style='width: 1024px; height: 110px; margin-top: 4px; background-color: #dcdcdc;'>
                    <tr>
                        <th style='width: 10%; height: 30px; padding: 4px 0 2px 8px; white-space: nowrap; vertical-align: middle; color: #027b94;'>
                            <img src="../../images/eForm/th_dot.gif" />
                            <%= PageLangs.Get("eform094_label_AnnounceDeptValue","公告部門：") %></th>
                        <td>
                            <asp:Label ID="lblAnnounceDeptValue" runat="server"></asp:Label>
                        </td>
                        <th style='width: 10%; height: 30px; padding: 4px 0 2px 8px; white-space: nowrap; vertical-align: middle; color: #027b94;'>
                            <img src="../../images/eForm/th_dot.gif" /><%= PageLangs.Get("eform094_label_AnnounceClassValue","公告類別") %></th>
                        <td>
                            <asp:Label ID="lblAnnounceClassValue" runat="server"></asp:Label>
                        </td>
                        <th style='width: 10%; height: 30px; padding: 4px 0 2px 8px; white-space: nowrap; vertical-align: middle; color: #027b94;'>
                            <img src="../../images/eForm/th_dot.gif" /><%= PageLangs.Get("eform094_label_AnnouncePersion","公告人員") %></th>
                        <td>
                            <asp:Label ID="lblAnnouncePersion" runat="server"></asp:Label>
                        </td>
                    </tr>
                </table>
            </div>
            <div style='padding-top: 20px; clear: both; width: 1024px;'>
                <h3 style='display: block; margin-left: 6px; vertical-align: baseline; font-size: 1.2em; color: #027b94;'>
                    <img src="../../images/eForm/title_mark.gif" /><%= PageLangs.Get("eform094_label_AnnounceContent","內容") %></h3>
                <div style='solid #c8c9cb; margin-top: 4px; width: 1024px;'>
                    <table style='width: 1024px;'>
                        <tr>
                            <th style='background-color: #fcee62; border: 1; width: 93px; text-align: left;'>
                                <%= PageLangs.Get("eform094_label_AnnounceTopic","主旨") %>
                            </th>
                            <td style='background-color: #ffffcc; width: 931px;'>
                                <asp:Label ID="lblAnnounceTopic" runat="server"></asp:Label>
                            </td>
                        </tr>
                        <tr>
                            <th style='background-color: #f1f1f2; text-align: left; width: 93px;'>
                                <%= PageLangs.Get("eform094_label_AnnounceContent","內容") %>
                            </th>
                            <td style='width: 931px;'>
                                <asp:Label ID="lblAnnounceContent" runat="server" CssClass="pre-wrap"></asp:Label>
                                <%--<uc3:ucHtmlText ID="uctAnnounceContent" runat="server" />--%>
                            </td>
                        </tr>
  
                        <%--<tr>
                            <th style='background-color: #f1f1f2; text-align: left; width: 93px;'>
                                <%= PageLangs.Get("eform094_label_AnnounceLinkURL","網頁連結") %>
                            </th>
                            <td style='width: 931px;'>
                                <asp:HyperLink ID="hlkAnnounceLinkURL" Target="_blank" runat="server" Visible="false"><%= PageLangs.Get("eform094_label_AnnounceLinkURL","網頁連結") %></asp:HyperLink>
                                <asp:Label ID="lblAnnounceLinkURL" runat="server"><%= PageLangs.Get("eform094_label_Nothing","無") %></asp:Label>
                            </td>
                        </tr>--%>

                        <tr>
                            <th style='background-color: #f1f1f2; text-align: left; width: 93px;'>
                                <%= PageLangs.Get("eform094_label_AnnounceLinkURL","網頁連結") %>
                            </th>
                            <td style='width: 931px;'>
                                <asp:HyperLink ID="hlkAnnounceLinkURL" Target="_blank" runat="server" NavigateUrl='<%# Eval("AnnounceLinkURL") %>' Visible="true">
                                    <%# Eval("AnnounceLinkURL") %>
                                </asp:HyperLink>
                                <asp:Label ID="lblAnnounceLinkURL" runat="server" Visible="false"><%= PageLangs.Get("eform094_label_Nothing","無") %></asp:Label>
                            </td>
                        </tr>

                        <tr id="trAnnounceDate" runat="server" visible="false">
                            <th style='background-color: #ff7b0d; text-align: left; width: 93px;'>
                                <%= PageLangs.Get("eform094_label_AnnounceDate","公告期限") %>
                            </th>
                            <td style='background-color: #fcdabf; width: 931px;'>
                                <asp:Label ID="lblAnnounceDate" runat="server"></asp:Label>
                            </td>
                        </tr>
                    </table>
                </div>
            </div>
        </div>
    </form>
</body>
</html>
