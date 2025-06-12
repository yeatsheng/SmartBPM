<%@ Page Language="C#" AutoEventWireup="true" CodeFile="RiskGradeReference.aspx.cs" Inherits="YZSoft_forms_XForm_eform177_RiskGradeReference" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1, maximum-scale=0.5" />
    <link href="../../style/eForm/bootstrap.min.css" rel="stylesheet" />

    <script src="../../scripts/jquery-3.5.1.min.js"></script>
    <script src="../../scripts/eForm/bootstrap.bundle.min.js"></script>


    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <table class="table table-bordered">
                <thead>
                    <tr class="text-center" style="background-color: #C2FFC2">
                        <td class=" align-middle">
                            <%= PageLangs.Get("eform177_RiskGradeReference_RiskGrade","風險等級") %>
                        </td>
                        <td class=" align-middle">
                            <%= PageLangs.Get("eform177_RiskGradeReference_CoCode","公司別") %>
                        </td>
                        <td class=" align-middle">
                            <%= PageLangs.Get("eform177_RiskGradeReference_Level","簽核呈級") %>
                        </td>
                        <td class=" align-middle">
                            <%= PageLangs.Get("eform177_RiskGradeReference_Procedures","作業程序落實(頻率)") %>
                        </td>
                        <td class=" align-middle">
                            <%= PageLangs.Get("eform177_RiskGradeReference_Efficiency2","營運之效果及效率(說明1)") %>
                        </td>
                        <td class=" align-middle">
                            <%= PageLangs.Get("eform177_RiskGradeReference_Report","報導(說明2)具可靠性、及時性、透明性及符合相關規範") %>
                        </td>
                        <td class=" align-middle">
                            <%= PageLangs.Get("eform177_RiskGradeReference_Rules","法令/規章/認證系統之遵循") %>
                        </td>
                    </tr>
                </thead>
                <tbody>
                    <tr class="text-center">
                        <td class=" align-middle">
                            <%= PageLangs.Get("eform177_RiskGradeReference_RiskGrade_High","高") %>
                        </td>
                        <td class=" align-middle">
                            <%= PageLangs.Get("eform177_RiskGradeReference_CoCode_High","全集團") %>
                        </td>
                        <td class=" align-middle">
                            <%= PageLangs.Get("eform177_RiskGradeReference_Level_High","董事長") %>
                        </td>
                        <td class=" align-middle">
                            <%= PageLangs.Get("eform177_RiskGradeReference_Procedures_High","全部未執行，控制點大部分無效") %>
                        </td>
                        <td class=" align-middle">
                            <%= PageLangs.Get("eform177_RiskGradeReference_Reliability_High","高") %>
                        </td>
                        <td class=" align-middle">
                            <%= PageLangs.Get("eform177_RiskGradeReference_Efficiency_High","高") %>
                        </td>
                        <td class=" align-middle">
                            <%= PageLangs.Get("eform177_RiskGradeReference_AssetsSafe_High","高") %>
                        </td>
                    </tr>
                    <tr class="text-center">
                        <td class=" align-middle">
                            <%= PageLangs.Get("eform177_RiskGradeReference_RiskGrade_Middle1","中") %>
                        </td>
                        <td class=" align-middle">
                            <%= PageLangs.Get("eform177_RiskGradeReference_CoCode_Middle3","全集團") %>
                        </td>
                        <td class=" align-middle">
                            <%= PageLangs.Get("eform177_RiskGradeReference_Level_Middle1","執行長") %>
                        </td>
                        <td class=" align-middle">
                            <%= PageLangs.Get("eform177_RiskGradeReference_Procedures_Middle1","多數有執行，控制點大部分有效") %>
                        </td>
                        <td class=" align-middle">
                            <%= PageLangs.Get("eform177_RiskGradeReference_Reliability_Middle1","中") %>
                        </td>
                        <td class=" align-middle">
                            <%= PageLangs.Get("eform177_RiskGradeReference_Efficiency_Middle1","中") %>
                        </td>
                        <td class=" align-middle">
                            <%= PageLangs.Get("eform177_RiskGradeReference_AssetsSafe_Middle1","中") %>
                        </td>
                    </tr>
                    <tr class="text-center">
                        <td class=" align-middle">
                            <%= PageLangs.Get("eform177_RiskGradeReference_RiskGrade_Low","低") %>
                        </td>
                        <td class=" align-middle">
                            <%= PageLangs.Get("eform177_RiskGradeReference_CoCode_Low","全集團") %>
                        </td>
                        <td class=" align-middle">
                            <%= PageLangs.Get("eform177_RiskGradeReference_Level_Low","總經理") %>
                        </td>
                        <td class=" align-middle">
                            <%= PageLangs.Get("eform177_RiskGradeReference_Procedures_Low","局部未執行，控制點仍有效") %>
                        </td>
                        <td class=" align-middle">
                            <%= PageLangs.Get("eform177_RiskGradeReference_Reliability_Low","低") %>
                        </td>
                        <td class=" align-middle">
                            <%= PageLangs.Get("eform177_RiskGradeReference_Efficiency_Low","低") %>
                        </td>
                        <td class=" align-middle">
                            <%= PageLangs.Get("eform177_RiskGradeReference_AssetsSafe_Low","低") %>
                        </td>
                    </tr>
                    <tr class="text-center">
                        <td class=" align-middle">
                            <%= PageLangs.Get("eform177_RiskGradeReference_RiskGrade_Remind","提醒") %>
                        </td>
                        <td class=" align-middle">
                            <%= PageLangs.Get("eform177_RiskGradeReference_CoCode_Remind","全集團") %>
                        </td>
                        <td class=" align-middle">
                            <%= PageLangs.Get("eform177_RiskGradeReference_Level_Remind","協理") %>
                        </td>
                        <td class=" align-middle">
                            <%= PageLangs.Get("eform177_RiskGradeReference_Procedures_Remind","一次性缺失，控制點完全有效") %>
                        </td>
                        <td class=" align-middle">
                            <%= PageLangs.Get("eform177_RiskGradeReference_Reliability_Remind","-") %>
                        </td>
                        <td class=" align-middle">
                            <%= PageLangs.Get("eform177_RiskGradeReference_Efficiency_Remind","-") %>
                        </td>
                        <td class=" align-middle">
                            <%= PageLangs.Get("eform177_RiskGradeReference_AssetsSafe_Remind","-") %>
                        </td>
                    </tr>
                </tbody>
                <tfoot></tfoot>
            </table>
            <p class="ListText" style="margin-left: 1rem;"><%= PageLangs.Get("eform177_RiskGradeReference_ListText1", "說明：依據「公開發行公司建立內部控制制度處理準則」(") %><b><%= PageLangs.Get("eform177_RiskGradeReference_ListText1_1", "修正日期：") %></b><%= PageLangs.Get("eform177_RiskGradeReference_ListText1_2", "民國 113 年 04 月 22 日)第3條") %></p>
            <p class="ListText" style="margin-left: 4rem;"><%= PageLangs.Get("eform177_RiskGradeReference_ListText2", "1. 營運之效果及效率目標，包括獲利、績效及保障資產安全等目標。") %></p>
            <p class="ListText" style="margin-left: 4rem;"><%= PageLangs.Get("eform177_RiskGradeReference_ListText3", "2. 報導，包括公司內部與外部財務報導及非財務報導。其中外部財務報導之目標，包括確保對外之財務報表係依照證券發行人財務報告編製準則及一般公認會計原則編製，交易經適當核准等目標。") %></p>
        </div>
    </form>
</body>
</html>
