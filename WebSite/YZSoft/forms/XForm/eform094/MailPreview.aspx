<%@ Page Language="C#" Inherits="BaseForm" %>

<script runat="server">
    protected void Page_Load(object sender, EventArgs e)
    {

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
                    <img src="../../images/eForm/title_mark.gif" /><%= PageLangs.Get("eform094_label_AnnounceClassValue","公告類別：") %></h3>
                <table style='width: 1024px; height: 110px; margin-top: 4px; background-color: #dcdcdc;'>
                    <tr>
                        <th style='width: 10%; height: 30px; padding: 4px 0 2px 8px; white-space: nowrap; vertical-align: middle; color: #027b94;'>
                            <img src="../../images/eForm/th_dot.gif" />
                            <%= PageLangs.Get("eform094_label_AnnounceDeptValue","公告部門：") %></th>
                        <td><span>行政支援處</span></td>
                        <th style='width: 10%; height: 30px; padding: 4px 0 2px 8px; white-space: nowrap; vertical-align: middle; color: #027b94;'>
                            <img src="../../images/eForm/th_dot.gif" /><%= PageLangs.Get("eform094_label_AnnounceClassValue","公告類別：") %></th>
                        <td><span>一般公告</span></td>
                        <th style='width: 10%; height: 30px; padding: 4px 0 2px 8px; white-space: nowrap; vertical-align: middle; color: #027b94;'>
                            <img src="../../images/eForm/th_dot.gif" /><%= PageLangs.Get("eform094_label_AnnouncePersion","公告人員：") %></th>
                        <td><span>陳藝文</span></td>
                    </tr>
                </table>
            </div>
            <div style='padding-top: 20px; clear: both; width: 1024px;'>
                <h3 style='display: block; margin-left: 6px; vertical-align: baseline; font-size: 1.2em; color: #027b94;'>
                    <img src="../../images/eForm/title_mark.gif" /><%= PageLangs.Get("eform094_label_AnnounceContent","內容：") %></h3>
                <div style='solid #c8c9cb; margin-top: 4px; width: 1024px;'>
                    <table style='width: 1024px;'>
                        <tr>
                            <th style='background-color: #fcee62; border: 1; width: 93px; text-align: left;'>
                                <%= PageLangs.Get("eform094_label_AnnounceTopic","主旨：") %>
                            </th>
                            <td style='background-color: #ffffcc; width: 931px;'>test策略長室單一公告流程</td>
                        </tr>
                        <tr>
                            <th style='background-color: #f1f1f2; text-align: left; width: 93px;'>
                                <%= PageLangs.Get("eform094_label_AnnounceContent","內容：") %>
                            </th>
                            <td style='width: 931px;'>
                                <p>t2</p>
                            </td>
                        </tr>
                        <tr>
                            <th style='background-color: #f1f1f2; text-align: left; width: 93px;'>
                                <%= PageLangs.Get("eform094_label_AnnounceLinkURL","網頁連結：") %>
                            </th>
                            <td style='width: 931px;'>無</td>
                        </tr>
                        <tr>
                            <th style='background-color: #ff7b0d; text-align: left; width: 93px;'>
                                <%= PageLangs.Get("eform094_label_AnnounceDate","公告期限：") %>
                            </th>
                            <td style='background-color: #fcdabf; width: 931px;'>2022/05/29～2022/05/31</td>
                        </tr>
                    </table>
                </div>
            </div>
        </div>
    </form>
</body>
</html>
