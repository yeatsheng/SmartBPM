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
                    <tr class="text-center" style="background-color:#C2FFC2">
                        <td class=" align-middle">
                            <%= PageLangs.Get("eform177_rblRiskGradeValue31","風險等級") %>
                        </td>
                       <td class=" align-middle">
                            <%= PageLangs.Get("eform177_rblRiskGradeValue31","公司別") %>
                        </td>
                        <td class=" align-middle">
                            <%= PageLangs.Get("eform177_rblRiskGradeValue31","簽核呈級") %>
                        </td>
                        <td class=" align-middle">
                            <%= PageLangs.Get("eform177_rblRiskGradeValue31","作業程序落實(頻率)") %>
                        </td>
                        <td class=" align-middle">
                            <%= PageLangs.Get("eform177_rblRiskGradeValue31","財務報導之可靠性") %>
                        </td>
                        <td class=" align-middle">
                            <%= PageLangs.Get("eform177_rblRiskGradeValue31","法令/規章/認證系統之遵循") %>
                        </td>
                        <td class=" align-middle">
                            <%= PageLangs.Get("eform177_rblRiskGradeValue31","營運效果及效率目標") %>
                        </td>
                        <td class=" align-middle">
                            <%= PageLangs.Get("eform177_rblRiskGradeValue31","保障資產安全") %>
                        </td>
                    </tr>
                </thead>
                <tbody>
                    <tr class="text-center">
                        <td class=" align-middle">
                            <%= PageLangs.Get("eform177_rblRiskGradeValue1","高") %>
                        </td>
                        <td class=" align-middle">
                            <%= PageLangs.Get("eform177_rblRiskGradeValue31","全集團") %>
                        </td>
                        <td class=" align-middle">
                            <%= PageLangs.Get("eform177_rblRiskGradeValue31","董事長") %>
                        </td>
                        <td class=" align-middle">
                            <%= PageLangs.Get("eform177_rblRiskGradeValue31","全部未執行，控制點大部分無效") %>
                        </td>
                        <td class=" align-middle">
                            <%= PageLangs.Get("eform177_rblRiskGradeValue1","高") %>
                        </td>
                        <td class=" align-middle">
                            <%= PageLangs.Get("eform177_rblRiskGradeValueN","N") %>
                        </td>
                        <td class=" align-middle">
                            <%= PageLangs.Get("eform177_rblRiskGradeValue1","高") %>
                        </td>
                        <td class=" align-middle">
                            <%= PageLangs.Get("eform177_rblRiskGradeValue1","高") %>
                        </td>
                    </tr>
                    <tr class="text-center">
                        <td class=" align-middle" rowspan="2">
                            <%= PageLangs.Get("eform177_rblRiskGradeValue2","中") %>
                        </td>
                        <td class=" align-middle" style="color:blue">
                            <%= PageLangs.Get("eform177_rblRiskGradeValue31","非安永生活/生技") %>
                        </td>
                        <td class=" align-middle">
                            <%= PageLangs.Get("eform177_rblRiskGradeValue31","執行長") %>
                        </td>
                        <td class=" align-middle" rowspan="2">
                            <%= PageLangs.Get("eform177_rblRiskGradeValue31","多數有執行，控制點大部分有效") %>
                        </td>
                        <td class=" align-middle" rowspan="2">
                            <%= PageLangs.Get("eform177_rblRiskGradeValue2","中") %>
                        </td>
                        <td class=" align-middle" rowspan="2">
                            <%= PageLangs.Get("eform177_rblRiskGradeValueN","N") %>
                        </td>
                        <td class=" align-middle" rowspan="2">
                            <%= PageLangs.Get("eform177_rblRiskGradeValue2","中") %>
                        </td>
                        <td class=" align-middle" rowspan="2">
                            <%= PageLangs.Get("eform177_rblRiskGradeValue2","中") %>
                        </td>
                    </tr>
                    <tr class="text-center">
                        <td class=" align-middle"style="color:blue">
                            <%= PageLangs.Get("eform177_rblRiskGradeValue31","安永生活/生技") %>
                        </td>
                        <td class=" align-middle">
                            <%= PageLangs.Get("eform177_rblRiskGradeValue31","總經理") %>
                        </td> 
                    </tr>
                    <tr class="text-center">
                        <td class=" align-middle">
                            <%= PageLangs.Get("eform177_rblRiskGradeValue3","低") %>
                        </td>
                        <td class=" align-middle">
                            <%= PageLangs.Get("eform177_rblRiskGradeValue31","全集團") %>
                        </td>
                        <td class=" align-middle">
                            <%= PageLangs.Get("eform177_rblRiskGradeValue31","總經理") %>
                        </td>
                        <td class=" align-middle">
                            <%= PageLangs.Get("eform177_rblRiskGradeValue31","局部未執行，控制點仍有效") %>
                        </td>
                        <td class=" align-middle">
                            <%= PageLangs.Get("eform177_rblRiskGradeValue3","低") %>
                        </td>
                        <td class=" align-middle">
                            <%= PageLangs.Get("eform177_rblRiskGradeValue3","Y") %>
                        </td>
                        <td class=" align-middle">
                            <%= PageLangs.Get("eform177_rblRiskGradeValue3","低") %>
                        </td>
                        <td class=" align-middle">
                            <%= PageLangs.Get("eform177_rblRiskGradeValue3","低") %>
                        </td>
                    </tr>
                    <tr class="text-center">
                        <td class=" align-middle">
                            <%= PageLangs.Get("eform177_rblRiskGradeValue4","提醒") %>
                        </td>
                        <td class=" align-middle">
                            <%= PageLangs.Get("eform177_rblRiskGradeValue31","全集團") %>
                        </td>
                        <td class=" align-middle">
                            <%= PageLangs.Get("eform177_rblRiskGradeValue31","協理") %>
                        </td>
                        <td class=" align-middle">
                            <%= PageLangs.Get("eform177_rblRiskGradeValue31","一次性缺失，控制點完全有效") %>
                        </td>
                        <td class=" align-middle">-
                        </td>
                        <td class=" align-middle">
                            <%= PageLangs.Get("eform177_rblRiskGradeValueY","Y") %>
                        </td>
                        <td class=" align-middle">-
                        </td>
                        <td class=" align-middle">-
                        </td>
                    </tr>
                </tbody>
                <tfoot></tfoot>
            </table>

        </div>
    </form>
</body>
</html>
