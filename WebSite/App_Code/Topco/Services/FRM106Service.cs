using System;
using System.Activities.Statements;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using Topco.DAL.Services.DB;
using Topco.Utility.Service.Authentication;

/// <summary>
/// FRM106Service 的摘要描述
/// </summary>
public class FRM106Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private const string FORM_ID = "106";

    public FRM106Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
    }

    //綁定法務承辦人員資料
    public DataTable GetLegal()
    {
        var sql = @"
             select distinct d003.empnamec,d003.empno　from dcd003$master d003　
        where deptno='00192'
        and estatus<>'3' and quitdate is null　and empno<>'*' and empno<>'00000' order by d003.empno
         ";
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            return ee.ExecuteDataTable(sql);
        }
    }

    //綁定值負責業務
    public DataTable GetSalesmanEmpNo(string empno, string cocode)
    {
        var sql = "";
        if (empno == "01257" || empno == "03092")
        {
            sql = string.Format(@"
                              select d002.deptabbv,d002.deptno,d003.empnamec,d003.empno,d003.ext_no from dcd003$master d003　
                              inner join dcd002$master d002 on d002.status ='1' and d002.cocode = d003.cocode and d002.deptno = d003.deptno　
                              where  quitdate is null and (d003.cocode = '{1}' OR d003.cocode IN ('A', 'Z'))
                       order by d003.cocode,d003.deptno,d003.empno
        ", empno, cocode);
        }
        else {
            sql = string.Format(@"
                                select d002.deptabbv,d002.deptno,d003.empnamec,d003.empno,d003.ext_no from dcd003$master d003　
                          inner join dcd002$master d002 on d002.status ='1' and d002.cocode = d003.cocode and d002.deptno = d003.deptno　
                  where  quitdate is null and d003.cocode = '{1}'
                       order by d003.cocode,d003.deptno,d003.empno
        ", empno, cocode);
        }

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            return ee.ExecuteDataTable(sql);
        }
    }

   
    public string GetExtNo(string empno, string cocode)
    {
        var sql = string.Format(@"
                    select d003.ext_no from dcd003$master d003 where d003.empno='{0}' and cocode='{1}'
", empno, cocode);

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var result = ee.ExecuteScalar(sql);
            return result != null ? result.ToString() : "";
        }
    }

    //綁定立案人(撈取申請人所有下屬)
    public DataTable GetFiler(string empno, string cocode)
    {
        var sql = string.Format(@"
                                select d003.empnamec,d003.empno,d003.cocode
                                from dcd003$master d003
                                where leader='{0}' and cocode='{1}' 
                                and (quitdate is null or to_char(sysdate - interval '90' day,'yyyymmdd') <= quitdate)
or d003.empno='{0}' and cocode='{1}' 
order by d003.empno
        ", empno, cocode);


        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var sqlParams = new
            {
                empno = empno
            };

            return ee.ExecuteDataTable(sql, sqlParams); ;
            //return ee.ExecuteDataTable(sql);
        }
    }

    /// <summary>
    /// 取得所有會簽人員資料
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="LoginUser"></param>
    /// <param name="bpStation"></param>
    /// <returns></returns>
    //public string GetAllUsersInStationA(Form106Data formData)
    //{

    //    //var Cosign = _procSrv.GetBPCoSignAllUsers(formData.APP_EFORM_COSIGN, formData.APP_EFORM_COMMON.IsCosignByAdd);
    //    var Cosign = _procSrv.GetBPCoSignAllUsers(formData.APP_EFORM_COSIGN, true);//按照輸入順序簽核
    //    List<string> Users = new List<string>();
    //    if (!string.IsNullOrEmpty(Cosign))
    //    {
    //        Users = Cosign.Split(';').ToList();

    //    }

    //    var nextUser = string.Join(";", Users.ToArray());
    //    if (string.IsNullOrEmpty(nextUser)) return string.Empty;
    //    return nextUser;
    //}
    public string GetAllUsersInStationA(Form106Data formData)
    {

        //var Cosign = _procSrv.GetBPCoSignAllUsers(formData.APP_EFORM_COSIGN, formData.APP_EFORM_COMMON.IsCosignByAdd);
        var Cosign = _procSrv.GetBPCoSignAllUsers(formData.APP_EFORM_COSIGN, true);//按照輸入順序簽核
        List<string> Users = new List<string>();
        if (!string.IsNullOrEmpty(Cosign))
        {
            Users = Cosign.Split(';').ToList();
            // JS比較負責業務會有重複寫入問題，排除重複並移除空值
            Users = Users.Distinct().Where(user => !string.IsNullOrWhiteSpace(user)).ToList();
        }

        var nextUser = string.Join(";", Users.ToArray());
        if (string.IsNullOrEmpty(nextUser)) return string.Empty;
        return nextUser;
    }
    /// <summary>
    /// 取得姓名(工號)資料
    /// </summary>
    /// <param name="cocode">公司別</param>
    /// <param name="empno">工號</param>
    /// <returns></returns>
    public DataTable BindEmployee(string cocode, string empno = "")
    {
        var str = !string.IsNullOrEmpty(empno) ? " AND E.EMPNO=:EMPNO " : " ";
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var sql = string.Format(@"SELECT E.COCODE,E.EMPNO,E.EMPNAMEC,E.EMPNAMEC||'('||E.EMPNO||')' EMPLOYEE, E.DEPTNO, D.DEPTABBV, E.LEADER, E.DUTYSCRIPT, E.DCLASS, 
                                    E.JOB_TYPE FROM DCD003$MASTER E, DCD002$MASTER D 
                                    WHERE E.COCODE=D.COCODE AND E.DEPTNO=D.DEPTNO 
                                    AND E.DEPTNO NOT LIKE '*%' AND E.QUITDATE IS NULL AND E.ESTATUS <> '3' AND 
                                    E.EMPNO NOT IN ('00002','00003') 
                                    AND E.EMPNO NOT LIKE '?%' AND E.EMPNO NOT LIKE '*%' AND E.EMPNO NOT LIKE '#%' 
                                    AND E.EMPNO NOT LIKE '!%' AND E.EMPNO NOT LIKE '*%' 
                                    AND E.COCODE=:COCODE" + str + "ORDER BY E.DEPTNO, E.EMPNO");
            var sqlParams = new { COCODE = cocode, EMPNO = empno };
            return ee.ExecuteDataTable(sql, sqlParams);
        }
    }



    ///// <summary>
    ///// 取得階層主管的簽核資訊
    ///// </summary>
    ///// <param name="formData"></param>
    ///// <param name="loginUser"></param>
    ///// <returns></returns> 
    public string GetAllUsersInStationL(Form106Data formData)
    {
        var bpChainId = "supers-6"; // 部門主管

        // 獲取第一個列表
        var nextUsers1 = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.FRM106.SalesmanDeptNo, formData.FRM106.SalesmanEmpNo);

        if (string.IsNullOrEmpty(nextUsers1)) return string.Empty;

        // 將 nextUsers1 轉換為列表
        var nextUsersList = nextUsers1.Split(';').ToList();

        // 檢查 ApplyEmpNo 是否在 nextUsers 裡
        if (nextUsersList.Contains(formData.APP_EFORM_COMMON.ApplyEmpNo))
        {
            // 獲取第二個列表
            var nextUsers2 = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo);
            if (!string.IsNullOrEmpty(nextUsers2))
            {
                // 將 nextUsers2 轉換為列表
                var nextUsersList2 = nextUsers2.Split(';').ToList();

                // 合併兩個列表並去除重複
                nextUsersList = nextUsersList.Concat(nextUsersList2).Distinct().ToList();
            }
        }

        // 將合併後的列表轉換回字串
        var nextUsers = string.Join(";", nextUsersList);

        return nextUsers;
    }




    //public string GetAllUsersInStationL(Form106Data formData)
    //{
    //    //如果申請人是SalesmanDeptNo的主管，那GetFoodChainAllUsers使用申請人去跑

    //    var bpChainId = "supers-3";//(部門主管)
    //    //var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo);
    //    var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.FRM106.SalesmanDeptNo, formData.FRM106.SalesmanEmpNo);
    //    if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
    //    return nextUsers;

    //}


    /// <summary>
    /// 取得合約案號
    /// </summary>
    /// <returns>合約案號資料</returns>
    public DataTable GetFrom(string empno, string cocode)//調整規格版本
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString)) //撈清單
        {
            var sql = @"SELECT LIST.ApplyDate, LIST.ContractCode, LIST.ContractName, LIST.SalesmanEmpNo, LIST.SalesmanEmpName, LIST.SalesmanExtNo, LIST.CosignUser, LIST.CurrentVersion 
FROM (
SELECT MAX(CONVERT(NVARCHAR(10),A.ApplyDate,112)) AS ApplyDate, M.ContractCode, M.ContractName, M.SalesmanEmpNo, M.SalesmanEmpName, ISNULL(SalesmanExtNo,'') AS SalesmanExtNo, CASE M.DestinationUserA WHEN ';' THEN REPLACE(M.DestinationUserA,';', '') ELSE M.DestinationUserA END AS CosignUser, C.CurrentVersion 
FROM TOPCO_BPM.dbo.FRM106 M
INNER JOIN BPMDB.dbo.BPMInstTasks T ON T.TaskID=M.TaskID
INNER JOIN TOPCO_BPM.dbo.APP_EFORM_COMMON A ON A.TaskID=M.TaskID 
LEFT JOIN TOPCO_CONTRACT.dbo.CONTRACT_CONTRACT C ON (C.Code COLLATE Chinese_Taiwan_Stroke_CI_AS)=M.ContractCode 
WHERE T.State ='Approved' AND M.CoCode=@CoCode AND A.ApplyEmpno=@EmpNo AND C.SignetStatus <> '0' AND C.SignetStatus <> '4'
GROUP BY M.ContractCode, M.ContractName, M.SalesmanEmpNo, M.SalesmanEmpName, M.SalesmanExtNo, M.DestinationUserA, C.CurrentVersion 
UNION ALL 
SELECT MAX(CONVERT(NVARCHAR(10),M.ApplyDate,112)) AS ApplyDate, M.ContractCode, M.ContractTitle AS ContractName, M.ApplyEmpno AS SalesmanEmpNo, M.ApplyEmpName AS SalesmanEmpName, '' AS SalesmanExtNo, M.AssignUser AS CosignUser, C.CurrentVersion 
FROM TOPCO_EFORM.dbo.FRM106 M 
LEFT JOIN TOPCO_CONTRACT.dbo.CONTRACT_CONTRACT C ON (C.Code COLLATE Chinese_Taiwan_Stroke_CI_AS)=M.ContractCode 
WHERE M.Status='FILED'AND M.CoCode=@CoCode AND M.SUser=@EmpNo 
AND C.SignetStatus <> '0' AND C.SignetStatus <> '4' 
GROUP BY M.ContractCode, M.ContractTitle, M.ApplyEmpno, M.ApplyEmpName, M.AssignUser, C.CurrentVersion 
) LIST GROUP BY ApplyDate, ContractCode, ContractName, SalesmanEmpNo, SalesmanEmpName, SalesmanExtNo, CosignUser, CurrentVersion";

            var sqlParams = new { EmpNo = empno, CoCode = cocode };
            return ee.ExecuteDataTable(sql, sqlParams);
        }
    }
    //public DataTable GetFrom(string empno, string cocode)
    //{
    //    using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))//撈清單
    //    {

    //        var sql = string.Format(@"SELECT MAX(A.ApplyDate) AS ApplyDate, M.ContractCode, M.ContractName, M.SalesmanEmpNo, M.SalesmanEmpName, SalesmanExtNo, M.DestinationUserA AS CosignUser, C.CurrentVersion 
    //                FROM FRM106 M
    //                INNER JOIN APP_EFORM_COMMON A ON A.TaskID=M.TaskID 
    //                LEFT JOIN TOPCO_CONTRACT.dbo.CONTRACT_CONTRACT C ON (C.Code COLLATE Chinese_Taiwan_Stroke_CI_AS)=M.ContractCode
    //                WHERE M.CoCode=@CoCode AND A.ApplyEmpno=@EmpNo
    //                AND C.SignetStatus <> '0' AND C.SignetStatus <> '4' 
    //                GROUP BY M.ContractCode, M.ContractName, M.SalesmanEmpNo, M.SalesmanEmpName, M.SalesmanExtNo, M.DestinationUserA, C.CurrentVersion
    //                UNION ALL
    //                    SELECT MAX(M.ApplyDate) AS ApplyDate, M.ContractCode, M.ContractTitle AS ContractName, M.ApplyEmpno AS SalesmanEmpNo, M.ApplyEmpName AS SalesmanEmpName, '' AS SalesmanExtNo, M.AssignUser AS CosignUser, C.CurrentVersion 
    //                    FROM TOPCO_EFORM.dbo.FRM106 M
    //                    LEFT JOIN TOPCO_CONTRACT.dbo.CONTRACT_CONTRACT C ON (C.Code COLLATE Chinese_Taiwan_Stroke_CI_AS)=M.ContractCode
    //                    WHERE M.CoCode=@CoCode AND M.SUser=@EmpNo
    //                    AND C.SignetStatus <> '0' AND C.SignetStatus <> '4' 
    //                    GROUP BY M.ContractCode, M.ContractTitle, M.ApplyEmpno, M.ApplyEmpName, M.AssignUser, C.CurrentVersion
    //                ORDER BY C.CurrentVersion DESC
    //        ");

    //        var sqlParams = new { EmpNo = empno, CoCode  = cocode}; //要加單號ContractCode = contractCodeValue
    //        return ee.ExecuteDataTable(sql, sqlParams);

    //    }

    //}


    //public DataTable GetFrom(string empno, string cocode)//AI
    //{
    //    using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString)) //撈清單
    //    {
    //        var sql = @"

    //                WITH RankedContracts AS (
    //                    SELECT 
    //                        MAX(A.ApplyDate) AS ApplyDate, 
    //                        M.ContractCode, 
    //                        M.ContractName, 
    //                        M.SalesmanEmpNo, 
    //                        M.SalesmanEmpName, 
    //                        M.SalesmanExtNo, 
    //                        M.DestinationUserA AS CosignUser, 
    //                        C.CurrentVersion,
    //                        ROW_NUMBER() OVER (PARTITION BY M.ContractCode ORDER BY MAX(A.ApplyDate) DESC) AS rn
    //                    FROM FRM106 M
    //                    INNER JOIN APP_EFORM_COMMON A ON A.TaskID=M.TaskID 
    //                    LEFT JOIN TOPCO_CONTRACT.dbo.CONTRACT_CONTRACT C ON (C.Code COLLATE Chinese_Taiwan_Stroke_CI_AS)=M.ContractCode 
    //                    WHERE M.CoCode=@CoCode AND A.ApplyEmpno=@EmpNo 
    //                    AND C.SignetStatus <> '0' AND C.SignetStatus <> '4' 
    //                    GROUP BY M.ContractCode, M.ContractName, M.SalesmanEmpNo, M.SalesmanEmpName, M.SalesmanExtNo, M.DestinationUserA, C.CurrentVersion

    //                    UNION ALL 

    //                    SELECT 
    //                        MAX(M.ApplyDate) AS ApplyDate, 
    //                        M.ContractCode, 
    //                        M.ContractTitle AS ContractName, 
    //                        M.ApplyEmpno AS SalesmanEmpNo, 
    //                        M.ApplyEmpName AS SalesmanEmpName, 
    //                        '' AS SalesmanExtNo, 
    //                        M.AssignUser AS CosignUser, 
    //                        C.CurrentVersion,
    //                        ROW_NUMBER() OVER (PARTITION BY M.ContractCode ORDER BY MAX(M.ApplyDate) DESC) AS rn
    //                    FROM TOPCO_EFORM.dbo.FRM106 M 
    //                    LEFT JOIN TOPCO_CONTRACT.dbo.CONTRACT_CONTRACT C ON (C.Code COLLATE Chinese_Taiwan_Stroke_CI_AS)=M.ContractCode 
    //                    WHERE M.CoCode=@CoCode AND M.SUser=@EmpNo 
    //                    AND C.SignetStatus <> '0' AND C.SignetStatus <> '4' 
    //                    GROUP BY M.ContractCode, M.ContractTitle, M.ApplyEmpno, M.ApplyEmpName, M.AssignUser, C.CurrentVersion
    //                )
    //                SELECT 
    //                    ApplyDate, 
    //                    ContractCode, 
    //                    ContractName, 
    //                    SalesmanEmpNo, 
    //                    SalesmanEmpName, 
    //                    SalesmanExtNo, 
    //                    CosignUser, 
    //                    CurrentVersion 
    //                FROM RankedContracts
    //                WHERE rn = 1
    //                ORDER BY CurrentVersion DESC;";

    //        var sqlParams = new { EmpNo = empno, CoCode = cocode };
    //        return ee.ExecuteDataTable(sql, sqlParams);
    //    }
    //}


    //public DataTable GetFrom(string empno, string cocode)//偉伶版本
    //{
    //    using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString)) //撈清單
    //    {
    //        var sql = @"SELECT MAX(A.ApplyDate) AS ApplyDate, 
    //                       M.ContractCode, 
    //                       M.ContractName, 
    //                       M.SalesmanEmpNo, 
    //                       M.SalesmanEmpName, 
    //                       M.SalesmanExtNo, 
    //                       M.DestinationUserA AS CosignUser, 
    //                       C.CurrentVersion 
    //                FROM FRM106 M
    //                INNER JOIN APP_EFORM_COMMON A ON A.TaskID=M.TaskID 
    //                LEFT JOIN TOPCO_CONTRACT.dbo.CONTRACT_CONTRACT C ON (C.Code COLLATE Chinese_Taiwan_Stroke_CI_AS)=M.ContractCode 
    //                WHERE M.CoCode=@CoCode AND A.ApplyEmpno=@EmpNo 
    //                AND C.SignetStatus <> '0' AND C.SignetStatus <> '4' 
    //                GROUP BY M.ContractCode, 
    //                         M.ContractName, 
    //                         M.SalesmanEmpNo, 
    //                         M.SalesmanEmpName, 
    //                         M.SalesmanExtNo, 
    //                         M.DestinationUserA, 
    //                         C.CurrentVersion 
    //                UNION ALL 
    //                SELECT MAX(M.ApplyDate) AS ApplyDate, 
    //                       M.ContractCode, 
    //                       M.ContractTitle AS ContractName, 
    //                       M.ApplyEmpno AS SalesmanEmpNo, 
    //                       M.ApplyEmpName AS SalesmanEmpName, 
    //                       '' AS SalesmanExtNo, 
    //                       M.AssignUser AS CosignUser, 
    //                       C.CurrentVersion 
    //                FROM TOPCO_EFORM.dbo.FRM106 M 
    //                LEFT JOIN TOPCO_CONTRACT.dbo.CONTRACT_CONTRACT C ON (C.Code COLLATE Chinese_Taiwan_Stroke_CI_AS)=M.ContractCode 
    //                WHERE M.CoCode=@CoCode AND M.SUser=@EmpNo 
    //                AND C.SignetStatus <> '0' AND C.SignetStatus <> '4' 
    //                GROUP BY M.ContractCode, 
    //                         M.ContractTitle, 
    //                         M.ApplyEmpno, 
    //                         M.ApplyEmpName, 
    //                         M.AssignUser, 
    //                         C.CurrentVersion 
    //                ORDER BY C.CurrentVersion DESC";

    //        var sqlParams = new { EmpNo = empno, CoCode = cocode };
    //        return ee.ExecuteDataTable(sql, sqlParams);
    //    }
    //}


    //public DataTable GetFrom(string empno, string cocode)//正式區版本
    //{
    //    using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))//撈清單
    //    {

    //        var sql = string.Format(@"SELECT MAX(A.ApplyDate) AS ApplyDate, 
    //                            M.ContractCode, 
    //                            M.ContractName, 
    //                            M.SalesmanEmpNo, 
    //                            M.SalesmanEmpName, 
    //                            SalesmanExtNo, 
    //                            M.DestinationUserA AS CosignUser, 
    //                            C.CurrentVersion,
    //                            C.ApplyDeptNo,
    //                            C.ApplyDeptName,
    //                            C.ApplyUser,
    //                            C.ApplyUserName
    //                     FROM FRM106 M
    //                     INNER JOIN APP_EFORM_COMMON A ON A.TaskID=M.TaskID 
    //                     LEFT JOIN TOPCO_CONTRACT.dbo.CONTRACT_CONTRACT C ON (C.Code COLLATE Chinese_Taiwan_Stroke_CI_AS)=M.ContractCode
    //                     WHERE M.CoCode=@CoCode AND A.ApplyEmpno=@EmpNo
    //                     AND C.SignetStatus <> '0' AND C.SignetStatus <> '4' 
    //                     GROUP BY M.ContractCode, 
    //                              M.ContractName, 
    //                              M.SalesmanEmpNo, 
    //                              M.SalesmanEmpName, 
    //                              M.SalesmanExtNo, 
    //                              M.DestinationUserA, 
    //                              C.CurrentVersion,
    //                              C.ApplyDeptNo,
    //                              C.ApplyDeptName,
    //                              C.ApplyUser,
    //                              C.ApplyUserName
    //                     UNION ALL
    //                     SELECT MAX(M.ApplyDate) AS ApplyDate, 
    //                            M.ContractCode, 
    //                            M.ContractTitle AS ContractName, 
    //                            M.ApplyEmpno AS SalesmanEmpNo, 
    //                            M.ApplyEmpName AS SalesmanEmpName, 
    //                            '' AS SalesmanExtNo, 
    //                            M.AssignUser AS CosignUser, 
    //                            C.CurrentVersion,
    //                            C.ApplyDeptNo,
    //                            C.ApplyDeptName,
    //                            C.ApplyUser,
    //                            C.ApplyUserName
    //                     FROM TOPCO_EFORM.dbo.FRM106 M
    //                     LEFT JOIN TOPCO_CONTRACT.dbo.CONTRACT_CONTRACT C ON (C.Code COLLATE Chinese_Taiwan_Stroke_CI_AS)=M.ContractCode
    //                     WHERE M.CoCode=@CoCode AND M.SUser=@EmpNo
    //                     AND C.SignetStatus <> '0' AND C.SignetStatus <> '4' 
    //                     GROUP BY M.ContractCode, 
    //                              M.ContractTitle, 
    //                              M.ApplyEmpno, 
    //                              M.ApplyEmpName, 
    //                              M.AssignUser, 
    //                              C.CurrentVersion,
    //                              C.ApplyDeptNo,
    //                              C.ApplyDeptName,
    //                              C.ApplyUser,
    //                              C.ApplyUserName
    //                     ORDER BY C.CurrentVersion DESC
    //                ");


    //        var sqlParams = new { EmpNo = empno, CoCode = cocode }; //要加單號ContractCode = contractCodeValue
    //        return ee.ExecuteDataTable(sql, sqlParams);

    //    }

    //}


    public string GetCnt(string CoCode, string ContractCode)
    {
        var sql = @"SELECT COUNT(*) AS CNT FROM 
(SELECT FormInstID FROM FRM106 
WHERE CoCode=@CoCode AND ContractCode=@ContractCode
GROUP BY FormInstID 
UNION ALL 
SELECT FormInstID FROM TOPCO_EFORM.dbo.FRM106 
WHERE CoCode=@CoCode AND ContractCode=@ContractCode
GROUP BY FormInstID 
) AS FRM106
    ";
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sqlParams = new { CoCode = CoCode, ContractCode = ContractCode };
            var result = ee.ExecuteScalar(sql, sqlParams);
            return result.ToString();
        }
    }

    public DataTable GetDeptList(string cocode)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var sql = @" SELECT DEPTNO, DEPTNO || DEPTABBV AS DEPTABBV FROM DCD002$MASTER WHERE COCODE=:COCODE AND STATUS='1' ORDER BY DEPTNO";
            var sqlParams = new
            {
                cocode = cocode
            };
            return ee.ExecuteDataTable(sql, sqlParams);
        }
    }

    public bool UPDATE_CONTRACTCONTRACT123(string caseNumberElement, string Title, string CoCode, string LegalTaker, string LegalTakerName)
    {
        //需求選擇既有合約2，下面欄位有一處不相等就無法更新狀態
        try
        {

            var sql = @"
            UPDATE [TOPCO_CONTRACT].[dbo].[CONTRACT_CONTRACT]
            SET [SignetStatus] = @SignetStatus, [LegalTaker] = @LegalTaker, [LegalTakerName] = @LegalTakerName
            WHERE [Code] = @Code AND [CoCode] = @CoCode
        ";

            var sqlParams = new
            {
                Title = Title,
                //Code = formData.FRM106.ContractCode,
                Code = caseNumberElement,
                CoCode = CoCode,
                SignetStatus = "4",
                LegalTaker = LegalTaker,
                LegalTakerName = LegalTakerName,

            };

            using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
            {
                return ee.Execute(sql, sqlParams) > 0;
            }
        }
        catch (Exception ex)
        {
            //_logSrv.Log(LogLevel.Information, ex);
        }
        return false;
    }

    public bool UPDATE_CONTRACTCONTRACT(Form106Data formData, UserInfoModel loginUser)
    {
        try
        {

            var sql = @"
            UPDATE [TOPCO_CONTRACT].[dbo].[CONTRACT_CONTRACT]
            SET [SignetStatus] = @SignetStatus, [LegalTaker] = @LegalTaker, [LegalTakerName] = @LegalTakerName
            WHERE [Code] = @Code AND [CoCode] = @CoCode
        ";

            var sqlParams = new
            {
                Title = formData.FRM106.ContractName,
                Code = formData.FRM106.ContractCode,
                CoCode = formData.APP_EFORM_COMMON.Cocode,
                SignetStatus = "4",    //@SignetStats：4或5           
                LegalTaker = formData.FRM106.LegalEmpNo,
                LegalTakerName = formData.FRM106.LegalEmpName,

            };

            using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
            {
                return ee.Execute(sql, sqlParams) > 0;
            }
        }
        catch (Exception ex)
        {
            //_logSrv.Log(LogLevel.Information, ex);
        }
        return false;
    }

    public bool FINISHUPDATE_CONTRACTCONTRACT(Form106Data formData, UserInfoModel loginUser)
    {
        var val123 = formData.FRM106.ContractName;

        try
        {

            var sql = @"
            UPDATE [TOPCO_CONTRACT].[dbo].[CONTRACT_CONTRACT]
            SET [SignetStatus] = @SignetStatus, [LegalTaker] = @LegalTaker, [LegalTakerName] = @LegalTakerName
            WHERE [Code] = @Code AND [CoCode] = @CoCode
        ";

            var sqlParams = new
            {
                Title = formData.FRM106.ContractName,
                Code = formData.FRM106.ContractCode,

                CoCode = formData.APP_EFORM_COMMON.Cocode,
                SignetStatus = "5",    //@SignetStats：歸檔改成5        
                LegalTaker = formData.FRM106.LegalEmpNo,
                LegalTakerName = formData.FRM106.LegalEmpName,

            };

            using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
            {
                return ee.Execute(sql, sqlParams) > 0;
            }
        }
        catch (Exception ex)
        {
            //_logSrv.Log(LogLevel.Information, ex);
        }
        return false;
    }
    public bool INSERT_CONTRACTCONTRACT(Form106Data formData, UserInfoModel loginUser)
    {
        string lastInsertedCode = null; // 在方法的開頭定義
        string ContractRequirementId = formData.FRM106.ContractRequirementId;
        string ContractTypeIdVal = formData.FRM106.ContractTypeId;


        var titleVal = "";
        if (ContractTypeIdVal == "K")//避免需求選擇3(既有合約不接續案號)+文件選擇保密合約時無法寫入"保密"字樣到[CONTRACT_CONTRACT]Title
        {
            titleVal = "保密";
        }
        else {
            titleVal = formData.FRM106.ContractName;
        }

        //var IntoCONTRACTApplyDeptNo = "";
        //var IntoCONTRACTApplyDeptName = "";

        //if (formData.FRM106.SalesmanDeptNo == "")
        //{
        //    IntoCONTRACTApplyDeptNo = formData.APP_EFORM_COMMON.ApplyDeptNO;//申請人部門
        //    IntoCONTRACTApplyDeptName = formData.APP_EFORM_COMMON.ApplyDeptName;        
        //}
        //else
        //{
        //    IntoCONTRACTApplyDeptNo = formData.FRM106.SalesmanDeptNo;//負責業務部門
        //    IntoCONTRACTApplyDeptName = formData.FRM106.SalesmanDeptABBV;
        //}

        //簡化
        var IntoCONTRACTApplyDeptNo = string.IsNullOrEmpty(formData.FRM106.SalesmanDeptNo) ? formData.APP_EFORM_COMMON.ApplyDeptNO : formData.FRM106.SalesmanDeptNo;
        var IntoCONTRACTApplyDeptName = string.IsNullOrEmpty(formData.FRM106.SalesmanDeptABBV) ? formData.APP_EFORM_COMMON.ApplyDeptName : formData.FRM106.SalesmanDeptABBV;


        try
        {
            
            // 构建逗号分隔的Object列表
            var objectList = string.Join(", ", formData.FRM106_D1.Select(detail => detail.OtherSideFullName));

            var insertSql = @"
            DECLARE @InsertedCode NVARCHAR(255);
            INSERT INTO [TOPCO_CONTRACT].[dbo].[CONTRACT_CONTRACT]
            ([Title], [Object], [CurrentVersion], [CoCode], [ApplyDeptNo], [ApplyDeptName], [ApplyUser], [ApplyUserName], [LegalTaker], [LegalTakerName], [ApplyDate], [Type], [Memo], [EscalationDate], [EscalationPeriod], [SignetStatus], [XStatus], [XUser], [XUserName], [XDatetime])
            VALUES (@Title, @Object, @CurrentVersion, @CoCode, @ApplyDeptNo, @ApplyDeptName, @ApplyUser, @ApplyUserName, @LegalTaker, @LegalTakerName, @ApplyDate, @Type, @Memo, @EscalationDate, @EscalationPeriod, @SignetStatus, @XStatus, @XUser, @XUserName, @XDatetime);
            SET @InsertedCode = (SELECT TOP 1 Code FROM [TOPCO_CONTRACT].[dbo].[CONTRACT_CONTRACT] WHERE [Title] = @Title AND [CoCode] = @CoCode AND [ApplyUser] = @ApplyUser ORDER BY [Code] DESC);
            SELECT @InsertedCode;";


            var sqlParams1 = new
            {
                //Title = formData.FRM106.ContractName,
                Title = titleVal, //避免需求選擇3(既有合約不接續案號)+文件選擇保密合約時無法寫入"保密"字樣到[CONTRACT_CONTRACT]Title
                Object = objectList,
                CurrentVersion = "1",
                CoCode = formData.APP_EFORM_COMMON.Cocode,
                //ApplyDeptNo = formData.APP_EFORM_COMMON.ApplyDeptNO,
                ApplyDeptNo = IntoCONTRACTApplyDeptNo,
                ApplyDeptName = IntoCONTRACTApplyDeptName,
                ApplyUser = formData.FRM106.SalesmanEmpNo,
                ApplyUserName = formData.FRM106.SalesmanEmpName,
                LegalTaker = formData.FRM106.LegalEmpNo,
                LegalTakerName = formData.FRM106.LegalEmpName,
                ApplyDate = DateTime.Now.Date,
                Type = "1",
                Memo = string.Empty,
                EscalationDate = null as DateTime?,
                EscalationPeriod = "3",
                SignetStatus = "4",
                XStatus = "0",
                XUser = loginUser.UserID,
                XUserName = loginUser.UserName,
                XDatetime = DateTime.Now.ToString("yyyy-MM-dd HH:mm:ss"),
            };

            using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
            {
                lastInsertedCode = ee.ExecuteScalar<string>(insertSql, sqlParams1);
            }



            //var updatesql = @"
            //UPDATE [TOPCO_BPM].[dbo].[FRM106]
            //SET [ContractCode] = @InsertedCode, [AfterInsertContractCode] = @InsertedCode
            //WHERE [FormInstID] = @FormInstID AND [CoCode] = @CoCode

            int ContractUseTimesVal = 1;
            var updatesql = @"
    UPDATE [TOPCO_BPM].[dbo].[FRM106]
    SET [ContractCode] = @InsertedCode, [ContractUseTimes] = @ContractUseTimesVal, [AfterInsertContractCode] = @ContractUseTimesVal
    WHERE [FormInstID] = @FormInstID AND [CoCode] = @CoCode
";

            var sqlParams = new
            {
                InsertedCode = lastInsertedCode,
                ContractUseTimesVal = ContractUseTimesVal,
                FormInstID = formData.APP_EFORM_COMMON.FormInstID,
                CoCode = formData.APP_EFORM_COMMON.Cocode,
            };


            //    //20230927規格移除AfterInsertContractCode欄位
            //    var updatesql = @"
            //    UPDATE [TOPCO_BPM].[dbo].[FRM106]
            //    SET [ContractCode] = @InsertedCode, [ContractUseTimes] = @ContractUseTimesVal ,[AfterInsertContractCode] = @ContractUseTimesVal
            //    WHERE [FormInstID] = @FormInstID AND [CoCode] = @CoCode
            //";

            //    //var ContractUseTimesVal = "1rfrf";
            //    int ContractUseTimesVal = 1;
            //    var sqlParams = new
            //    {
            //        FormInstID = formData.APP_EFORM_COMMON.FormInstID,
            //        CoCode = formData.APP_EFORM_COMMON.Cocode,
            //        InsertedCode = lastInsertedCode,
            //        //新約取得合約案號同時寫入使用次數1
            //        ContractUseTimesVal = ContractUseTimesVal, //資料類型是int
            //    };

            using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
            {
                return ee.Execute(updatesql, sqlParams) > 0;
            }

        }
        catch (Exception ex)
        {
            //_logSrv.Log(LogLevel.Information, ex);
        }
        //return lastInsertedCode;
        return false;
    }

    public decimal DELETE_CONTRACTCONTRACT(Form106Data formData, UserInfoModel loginUser)
    {
        try
        {
            decimal lastDeletedId = 0; // 初始化為0

            var sql = @"
        DELETE FROM[TOPCO_CONTRACT].[dbo].[CONTRACT_CONTRACT]      
        WHERE[Code] = @Code AND [CoCode] = @CoCode";

            foreach (var detail in formData.FRM106_D1)
            {
                var sqlParams = new
                {
                    Code = formData.FRM106.AfterInsertContractCode, // 本次新增欄位
                    CoCode = formData.APP_EFORM_COMMON.Cocode,
                };

                using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
                {
                    lastDeletedId = Convert.ToDecimal(ee.ExecuteScalar(sql, sqlParams));
                }
            }

            return lastDeletedId; // 返回最后一次删除操作的ContractID
        }
        catch (Exception ex)
        {
            //_logSrv.Log(LogLevel.Information, ex);
        }
        return 0; // 删除操作失败时返回0
    }

    public string GetDBOldCosignUsers(string FormInstIDValue)//單號取會簽
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var dfCosignUsers = "";
            //var sql = "SELECT DestinationUserA FROM [TOPCO_BPM].[dbo].[FRM106] WHERE FormInstID = @FormInstIDValue";//改撈

            var sql = "SELECT TOP(1) DestinationUserA FROM [TOPCO_BPM].[dbo].[FRM106] WHERE FormInstID = @FormInstIDValue ORDER BY TaskID DESC;";

            //SELECT TOP(1) DestinationUserA FROM [TOPCO_BPM].[dbo].[FRM106] WHERE ContractCode = '2024060302' ORDER BY TaskID DESC;
            var sqlParams = new { FormInstIDValue };
            var result = ee.ExecuteScalar(sql, sqlParams);

            if (result != null)
            {
                return result.ToString();
            }
            else
            {
                return null; // 或者你可以返回其他預設值或處理方式
            }
        }
    }
    public string GetAPP_EFORM_COSIGN_CosignUsers(string FormInstIDValue) // 單號取APP_EFORM_COSIGN會簽
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            //var sql = "SELECT CosignUser, CosignUserName FROM [TOPCO_BPM].[dbo].[APP_EFORM_COSIGN] WHERE FormInstID = @FormInstIDValue";

            var sql = "SELECT CosignUser FROM [TOPCO_BPM].[dbo].[APP_EFORM_COSIGN] WHERE FormInstID = @FormInstIDValue";

            var sqlParams = new { FormInstIDValue };
            var result = ee.ExecuteScalar(sql, sqlParams);

            if (result != null)
            {
                return result.ToString();
            }
            else
            {
                return null; // 或者你可以返回其他預設值或處理方式
            }

            //var result = ee.Query<CosignUserInfo>(sql, sqlParams).ToList();

            //return result ?? new List<CosignUserInfo>(); // 返回空列表而不是 null
        }
    }

    public class CosignUserInfo
    {
        public string CosignUser { get; set; }
        public string CosignUserName { get; set; }
    }





    public string GetDBOldFormInstIDVal(string ContractCodeVal)//案號取單號
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var dfCosignUsers = "";
            var sql = "SELECT FormInstID FROM [TOPCO_BPM].[dbo].[FRM106] WHERE ContractCode = @ContractCodeVal";

            //SELECT FormInstID, DestinationUserA FROM[TOPCO_BPM].[dbo].[FRM106] WHERE ContractCode = '2024060302'
            var sqlParams = new { ContractCodeVal };
            var result = ee.ExecuteScalar(sql, sqlParams);

            if (result != null)
            {
                return result.ToString();
            }
            else
            {
                return null; // 或者你可以返回其他預設值或處理方式
            }
        }
    }

    public bool sqlFinishUpdate_CONTRACT(string CoCode, string ContractCode)
    {
        try
        {

            //    var sql = @"
            //    UPDATE [TOPCO_CONTRACT].[dbo].[CONTRACT_CONTRACT]
            //    SET [SignetStatus] = @SignetStatus, [LegalTaker] = @LegalTaker, [LegalTakerName] = @LegalTakerName
            //    WHERE [Code] = @Code AND [CoCode] = @CoCode
            //";
            var sql = @"
            UPDATE [TOPCO_CONTRACT].[dbo].[CONTRACT_CONTRACT]
            SET [SignetStatus] = @SignetStatus
            WHERE [Code] = @Code AND [CoCode] = @CoCode
        ";

            var sqlParams = new
            {
                //Title = formData.FRM106.ContractName,
                Code = ContractCode,

                CoCode = CoCode,
                SignetStatus = "5",    //@SignetStats：歸檔改成5        
                //LegalTaker = formData.FRM106.LegalEmpNo,
                //LegalTakerName = formData.FRM106.LegalEmpName,

            };

            using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
            {
                return ee.Execute(sql, sqlParams) > 0;
            }
        }
        catch (Exception ex)
        {
            //_logSrv.Log(LogLevel.Information, ex);
        }
        return false;
    }

    public bool UpdateFolio(string snValue, string folioVal)
    {
        try
        {
            var sql = @"
            UPDATE [TOPCO_BPM].[dbo].[APP_EFORM_COMMON]
            SET [Folio] = @Folio
            WHERE [FormInstID] = @snValue
        ";

            var sqlParams = new
            {
                Folio = folioVal,
                snValue = snValue,
            };

            using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
            {
                return ee.Execute(sql, sqlParams) > 0;
            }
        }
        catch (Exception ex)
        {
            // 在這裡進行異常處理，例如記錄日誌
            //_logSrv.Log(LogLevel.Information, ex);
            return false;
        }
    }


    //public bool UpdateFolio(string snValue,string folioVal)
    //{
    //    try
    //    {
    //        //var sql = "SELECT Folio FROM [APP_EFORM_COMMON] WHERE FormInstID = @FormInstIDVal";

    //        var sql = @"
    //        UPDATE [TOPCO_BPM].[dbo].[APP_EFORM_COMMON]
    //        SET [Folio] = @Folio
    //        WHERE [FormInstID] = @snValue
    //    ";

    //        var sqlParams = new
    //        {
    //            //Title = formData.FRM106.ContractName,

    //            Folio = folioVal,    //@SignetStats：歸檔改成5        
    //            //LegalTaker = formData.FRM106.LegalEmpNo,
    //            //LegalTakerName = formData.FRM106.LegalEmpName,

    //        };

    //        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
    //        {
    //            return ee.Execute(sql, sqlParams) > 0;
    //        }
    //    }
    //    catch (Exception ex)
    //    {
    //        //_logSrv.Log(LogLevel.Information, ex);
    //    }
    //    return false;
    //}
    public string sqlGetFolio(string FormInstIDVal)
    {
        var sql = "SELECT Folio FROM [APP_EFORM_COMMON] WHERE FormInstID = @FormInstIDVal";

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sqlParams = new { FormInstIDVal };
            var result = ee.ExecuteScalar(sql, sqlParams);
            return result.ToString();
        }
    }
    public string GetDefaultCosignUsers(string cocode)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var dfCosignUsers = "";
            var sql = @"select distinct EmpNo, EmpName from FRM205_R2 where Cocode in (@cocode)";
            var sqlParams = new
            {
                cocode = cocode
            };
            IEnumerable<CosignUser> cosignUsers = ee.Query<CosignUser>(sql, sqlParams);
            //若特定公司沒有就去抓基本設定
            if (cosignUsers.Count() == 0)
            {
                sql = @"select distinct EmpNo, EmpName from FRM205_R2 where Cocode in ('*')";
                cosignUsers = ee.Query<CosignUser>(sql);
            }

            List<string> lstUsers = new List<string>();
            foreach (var cosignUser in cosignUsers)
            {
                lstUsers.Add(cosignUser.EmpNo);
            }
            dfCosignUsers = string.Join(",", lstUsers);
            return dfCosignUsers;
        }
    }


    //public string sqlGetFolio(string FormInstIDVal)
    //{
    //    using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
    //    {
    //        var dfFolio = "";
    //        //var sql = @"select distinct EmpNo, EmpName from FRM205_R2 where Cocode in (@cocode)";

    //        var sql = "select Folio from APP_EFORM_COMMON where FormInstID = @FormInstIDVal";

    //        var sqlParams = new
    //        {
    //            FormInstIDVal = FormInstIDVal
    //        };

    //        //FormInstID = formData.APP_EFORM_COMMON.FormInstID,

    //        IEnumerable<CosignUser> cosignUsers = ee.Query<CosignUser>(sql, sqlParams);
    //        ////若特定公司沒有就去抓基本設定
    //        //if (cosignUsers.Count() == 0)
    //        //{
    //        //    sql = @"select distinct EmpNo, EmpName from FRM205_R2 where Cocode in ('*')";
    //        //    cosignUsers = ee.Query<CosignUser>(sql);
    //        //}

    //        //List<string> lstUsers = new List<string>();
    //        //foreach (var cosignUser in cosignUsers)
    //        //{
    //        //    lstUsers.Add(cosignUser.EmpNo);
    //        //}
    //        //dfFolio = string.Join(",", lstUsers);
    //        return dfFolio;
    //    }

    //}

    //private bool IsCrossCo(Form106Data formData) {

    //    var val123 = formData.APP_EFORM_COMMON.Folio;
    //    return false;
    //}


    ///// <summary>
    ///// 判斷該張表單是否為跨公司別
    ///// </summary>
    ///// <param name="formData"></param>
    ///// <returns></returns>
    //private bool IsCrossCo(Form094Data formData)
    //{
    //    if (!string.IsNullOrEmpty(formData.FRM094.EIPAnnounceCocodeList)
    //        && formData.FRM094.EIPAnnounceCocodeList != formData.APP_EFORM_COMMON.Cocode) return true;

    //    if (!string.IsNullOrEmpty(formData.FRM094.EmailAnnounceCocodeList))
    //    {
    //        var sql = @"
    //            select sum(case when SUBSTRING(GroupEmails,0,CHARINDEX('-',GroupEmails)) = CoCode then 1 else -1 end)
    //            from FRM094_R4 
    //            WHERE CoCode=@Cocode AND XStatus='Y' and CHARINDEX(EmailID,@EmailID) > 0
    //        ";
    //        var sqlParams = new
    //        {
    //            Cocode = formData.APP_EFORM_COMMON.Cocode,
    //            EmailID = formData.FRM094.EmailAnnounceCocodeList
    //        };
    //        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
    //        {
    //            var score = -1;
    //            if (int.TryParse(Convert.ToString(ee.ExecuteScalar(sql, sqlParams)), out score) && score != 1) return true;
    //        }
    //    }

    //    return false;
    //}



}
