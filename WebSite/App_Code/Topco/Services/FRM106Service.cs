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
        //select distinct empno,empnamec from dcd003$master where deptno='00192' and quitdate is null and estatus<>'3' and empno<>'*' and empno<>'00000' order by empno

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
                              where estatus <> '3' and quitdate is null and (d003.cocode = '{1}' OR d003.cocode IN ('A', 'Z'))
                       order by d003.cocode,d003.deptno,d003.empno
        ", empno, cocode);
        }
        else {
            sql = string.Format(@"
                                select d002.deptabbv,d002.deptno,d003.empnamec,d003.empno,d003.ext_no from dcd003$master d003　
                          inner join dcd002$master d002 on d002.status ='1' and d002.cocode = d003.cocode and d002.deptno = d003.deptno　
                  where estatus <> '3' and quitdate is null and d003.cocode = '{1}'
                       order by d003.cocode,d003.deptno,d003.empno
        ", empno, cocode);
        }

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            return ee.ExecuteDataTable(sql);
        }
    }

    //    public DataTable GetSalesmanEmpNo(string empno, string cocode)
    //    {
    //        var sql = "";
    //        if (empno == "01257" || empno == "03092")
    //        {
    //            // 可撈取崇越(A)和蘇州崇越(Z)的所有在職同仁
    //            sql = string.Format(@"
    //            SELECT d002.deptabbv, d002.deptno, d003.empnamec, d003.empno, d003.ext_no
    //            FROM dcd003$master d003
    //            INNER JOIN dcd002$master d002 ON d002.status = '1' 
    //                AND d002.cocode = d003.cocode 
    //                AND d002.deptno = d003.deptno
    //            WHERE (cocode = :cocode OR cocode IN ('A', 'Z')) 
    //                AND estatus <> '3' 
    //                AND quitdate IS NULL 
    //            ORDER BY d003.cocode, d003.deptno, d003.empno
    //");



    //        }
    //        else
    //        {
    //            sql = string.Format(@"SELECT d002.deptabbv, d002.deptno, d003.empnamec, d003.empno, d003.ext_no
    //            FROM dcd003$master d003
    //            INNER JOIN dcd002$master d002 ON d002.status = '1' 
    //                AND d002.cocode = d003.cocode 
    //                AND d002.deptno = d003.deptno
    //            WHERE cocode = :cocode 
    //                AND estatus <> '3' 
    //                AND quitdate IS NULL 
    //            ORDER BY d003.cocode, d003.deptno, d003.empno
    //");

    //        }

    //        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
    //        {
    //            var sqlParams = new { cocode = cocode };
    //            return ee.ExecuteDataTable(sql, sqlParams);
    //        }
    //    }

    //起始分機
    public string GetExtNo(string empno)
    {
        var sql = string.Format(@"
                    select d003.ext_no from dcd003$master d003 where d003.empno='{0}'
", empno);

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var result = ee.ExecuteScalar(sql);
            return result != null ? result.ToString() : "0000";
        }
    }



    //    public string GetExtNo(string empno)
    //    {
    //        var sql = string.Format(@"
    //                        select d003.ext_no from dcd003$master d003 where d003.empno='{0}'
    //", empno);

    //        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
    //        {
    //            var result = ee.ExecuteScalar(sql);
    //            return result.ToString();
    //        }

    //    }

    //綁定立案人(撈取申請人所有下屬)
    public DataTable GetFiler(string empno, string cocode)
    {
        //eq.Query = "select distinct empno || empnamec as name,empno from dcd003$master where leader='" + userid + "' and cocode='" + this.eFormRuntime.CoCode + "' and (quitdate is null or to_char(sysdate - interval '90' day,'yyyymmdd') <= quitdate) order by empno";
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
    public string GetAllUsersInStationA(Form106Data formData)
    {
        var nextUser = _procSrv.GetBPCoSignAllUsers(formData.APP_EFORM_COSIGN);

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

    /// <summary>
    /// 取得所有會簽人員資料
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="LoginUser"></param>
    /// <param name="bpStation"></param>
    /// <returns></returns>
    public string GetAllUsersInStationD(Form106Data formData)
    {
        var nextUser = _procSrv.GetBPCoSignAllUsers(formData.APP_EFORM_COSIGN);

        if (string.IsNullOrEmpty(nextUser)) return string.Empty;

        return nextUser;
    }
    /// <summary>
    /// 取得階層主管的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="loginUser"></param>
    /// <returns></returns> 
    public string GetAllUsersInStationL(Form106Data formData)
    {

        var bpChainId = "supers-6";//(部門主管)
        var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo);
        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;

    }


    /// <summary>
    /// 取得合約案號
    /// </summary>
    /// <returns>合約案號資料</returns>
    public DataTable GetFrom(string empno, string cocode)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))//撈清單
        {

            var sql = string.Format(@"SELECT MAX(A.ApplyDate) AS ApplyDate, M.ContractCode, M.ContractName, M.SalesmanEmpNo, M.SalesmanEmpName, SalesmanExtNo, M.DestinationUserA AS CosignUser, C.CurrentVersion 
                    FROM FRM106 M
                    INNER JOIN APP_EFORM_COMMON A ON A.TaskID=M.TaskID 
                    LEFT JOIN TOPCO_CONTRACT.dbo.CONTRACT_CONTRACT C ON (C.Code COLLATE Chinese_Taiwan_Stroke_CI_AS)=M.ContractCode
                    WHERE M.CoCode=@CoCode AND A.ApplyEmpno=@EmpNo
                    AND C.SignetStatus <> '0' AND C.SignetStatus <> '4' 
                    GROUP BY M.ContractCode, M.ContractName, M.SalesmanEmpNo, M.SalesmanEmpName, M.SalesmanExtNo, M.DestinationUserA, C.CurrentVersion
                    UNION ALL
                        SELECT MAX(M.ApplyDate) AS ApplyDate, M.ContractCode, M.ContractTitle AS ContractName, M.ApplyEmpno AS SalesmanEmpNo, M.ApplyEmpName AS SalesmanEmpName, '' AS SalesmanExtNo, M.AssignUser AS CosignUser, C.CurrentVersion 
                        FROM TOPCO_EFORM.dbo.FRM106 M
                        LEFT JOIN TOPCO_CONTRACT.dbo.CONTRACT_CONTRACT C ON (C.Code COLLATE Chinese_Taiwan_Stroke_CI_AS)=M.ContractCode
                        WHERE M.CoCode=@CoCode AND M.SUser=@EmpNo
                        AND C.SignetStatus <> '0' AND C.SignetStatus <> '4' 
                        GROUP BY M.ContractCode, M.ContractTitle, M.ApplyEmpno, M.ApplyEmpName, M.AssignUser, C.CurrentVersion
                    ORDER BY C.CurrentVersion DESC
            ");

            var sqlParams = new { EmpNo = empno, CoCode  = cocode}; //要加單號ContractCode = contractCodeValue
            return ee.ExecuteDataTable(sql, sqlParams);



        }
        
    }

    public string GetCnt(string CoCode, string ContractCode)
    {
        //    var sql = @"
        //    SELECT COUNT(*) AS CNT FROM FRM106
        //    WHERE CoCode = @CoCode AND ContractCode = @ContractCode
        //";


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


    //「需求（上傳審閱文件）」非選擇"既有合約(續約、增補、終止)-接續前一案號"且(退回申請人(啟單頁面) 或退回會簽人員(A) 關卡或退回法務主管(B) 關卡)：刪除合約資料
    public decimal DELETE_CONTRACTCONTRACT(Form106Data formData, UserInfoModel loginUser)
    {
        try
        {
            decimal lastDeletedId = 0; // 初始化為0

            var sql = @"
            DELETE FROM[TOPCO_CONTRACT].[dbo].[CONTRACT_CONTRACT] 
            OUTPUT DELETED.Code -- 返回已刪除資料的ContractID
            WHERE[Code] = @Code AND[CoCode] = @CoCode";

            foreach (var detail in formData.FRM106_D1)
            {
                var sqlParams = new
                {
                    /*Title = formData.FRM106.ContractName,*/ // 如果選擇保密合約，ContractName就是空
                    //Code = formData.FRM106.ContractName,
                    Code = "TEST",
                    CoCode = formData.APP_EFORM_COMMON.Cocode,
                };

                using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
                {
                    lastDeletedId = Convert.ToDecimal(ee.ExecuteScalar(sql, sqlParams));

                    //lastDeletedId = ee.ExecuteScalar<decimal>(sql, sqlParams);
                    // 执行删除操作并将返回的ContractID赋值给lastDeletedId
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


    //public decimal DELETE_CONTRACTCONTRACT(Form106Data formData, UserInfoModel loginUser)
    //{
    //    try
    //    {
    //        decimal lastDeletedId = 0; // 初始化為0

    //        var insertSql = @"
    //        INSERT INTO [TOPCO_CONTRACT].[dbo].[CONTRACT_CONTRACT]
    //        -- (這裡放入你的插入列和值)
    //        OUTPUT INSERTED.ContractID -- 返回插入資料的ContractID
    //        VALUES (@Title, @CurrentVersion, @CoCode, @ApplyDeptNo, @ApplyDeptName, @ApplyUser, @ApplyUserName, @LegalTaker, @LegalTakerName, @ApplyDate, @Type, @Memo, @EscalationDate, @EscalationPeriod, @SignetStatus, @XStatus, @XUser, @XUserName, @XDatetime);";


    //        //lastInsertedCode

    //        var deleteSql = @"
    //        DELETE FROM [TOPCO_CONTRACT].[dbo].[CONTRACT_CONTRACT]
    //        OUTPUT DELETED.Code -- 返回已刪除資料的ContractID
    //        WHERE [Code] = @Code AND [CoCode] = @CoCode;";

    //        foreach (var detail in formData.FRM106_D1)
    //        {
    //            //var sqlParams = new
    //            //{
    //            //    Title = formData.FRM106.ContractName, // 如果選擇保密合約，ContractName就是空
    //            //    CoCode = formData.APP_EFORM_COMMON.Cocode,
    //            //    // 其他插入和刪除所需的參數值
    //            //};
    //            var sqlParams = new
    //            {
    //                Title = formData.FRM106.ContractName,
    //                Object = detail.OtherSideFullName,
    //                CurrentVersion = "1",
    //                CoCode = formData.APP_EFORM_COMMON.Cocode,
    //                ApplyDeptNo = formData.APP_EFORM_COMMON.ApplyDeptNO,
    //                ApplyDeptName = formData.APP_EFORM_COMMON.ApplyDeptName,
    //                ApplyUser = formData.FRM106.SalesmanEmpNo,
    //                ApplyUserName = formData.FRM106.SalesmanEmpName,
    //                LegalTaker = formData.FRM106.LegalEmpNo,
    //                LegalTakerName = formData.FRM106.LegalEmpName,
    //                ApplyDate = DateTime.Now.Date,
    //                Type = "1",
    //                Memo = string.Empty,
    //                EscalationDate = null as DateTime?,
    //                EscalationPeriod = "3",
    //                SignetStatus = "4",
    //                XStatus = "0",

    //                XUser = loginUser.UserID,//規格說明寫入目前簽核人，但insert只會發生在關卡b，所以只會寫入01302，導致後續新單撈取案號為空
    //                XUserName = loginUser.UserName,
    //                XDatetime = DateTime.Now.ToString("yyyy-MM-dd HH:mm:ss"),


    //            };

    //            using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
    //            {
    //                // 插入新資料
    //                //var insertedId = ee.ExecuteScalar<decimal>(insertSql, sqlParams);
    //                object insertedIdObj = ee.ExecuteScalar(insertSql, sqlParams);
    //                decimal insertedId = 0; // 初始化為0，或者可以使用其他默認值

    //                if (insertedIdObj != null && decimal.TryParse(insertedIdObj.ToString(), out insertedId))
    //                {
    //                    // 插入成功並且轉換成功，insertedId 現在包含了返回的 decimal 值
    //                }
    //                else
    //                {
    //                    // 插入失敗或無法轉換，請處理錯誤
    //                }


    //                // 如果插入成功，再刪除舊資料
    //                if (insertedId > 0)
    //                {
    //                    lastDeletedId = Convert.ToDecimal(ee.ExecuteScalar(deleteSql, sqlParams));
    //                    //lastDeletedId = ee.ExecuteScalar<decimal>(deleteSql, sqlParams);
    //                }

    //            }
    //        }

    //        return lastDeletedId; // 返回最後一次刪除操作的ContractID
    //    }
    //    catch (Exception ex)
    //    {
    //        //_logSrv.Log(LogLevel.Information, ex);
    //    }
    //    return 0; // 刪除操作失敗時返回0
    //}

    public string INSERT_CONTRACTCONTRACT(Form106Data formData, UserInfoModel loginUser)
    {
        try
        {
            string lastInsertedCode = null; // 初始化為null

            var insertSql = @"
            INSERT INTO [TOPCO_CONTRACT].[dbo].[CONTRACT_CONTRACT]
            ([Title], [CurrentVersion], [CoCode], [ApplyDeptNo], [ApplyDeptName], [ApplyUser], [ApplyUserName], [LegalTaker], [LegalTakerName], [ApplyDate], [Type], [Memo], [EscalationDate], [EscalationPeriod], [SignetStatus], [XStatus], [XUser], [XUserName], [XDatetime])
            OUTPUT INSERTED.Code -- 返回插入資料的Code
            INTO #InsertedContractCode
            VALUES (@Title, @CurrentVersion, @CoCode, @ApplyDeptNo, @ApplyDeptName, @ApplyUser, @ApplyUserName, @LegalTaker, @LegalTakerName, @ApplyDate, @Type, @Memo, @EscalationDate, @EscalationPeriod, @SignetStatus, @XStatus, @XUser, @XUserName, @XDatetime);
            
            SELECT TOP 1 Code FROM #InsertedContractCode;";

            foreach (var detail in formData.FRM106_D1)
            {
                var sqlParams = new
                {
                    Title = formData.FRM106.ContractName,
                    Object = detail.OtherSideFullName,
                    CurrentVersion = "1",
                    CoCode = formData.APP_EFORM_COMMON.Cocode,
                    ApplyDeptNo = formData.APP_EFORM_COMMON.ApplyDeptNO,
                    ApplyDeptName = formData.APP_EFORM_COMMON.ApplyDeptName,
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
                    // 執行插入操作並獲取已插入的Code值
                    lastInsertedCode = ee.ExecuteScalar<string>(insertSql, sqlParams);
                }
            }

            return lastInsertedCode; // 返回最後一次插入操作的Code值
        }
        catch (Exception ex)
        {
            //_logSrv.Log(LogLevel.Information, ex);
        }
        return null; // 插入操作失敗時返回null
    }




    //public bool DELETE_CONTRACTCONTRACT(Form106Data formData, UserInfoModel loginUser)
    //{
    //    try
    //    {
    //        var sql = @"
    //                DELETE FROM[TOPCO_CONTRACT].[dbo].[CONTRACT_CONTRACT] WHERE[Title] = @Title AND[CoCode] = @CoCode

    //";
    //        foreach (var detail in formData.FRM106_D1)
    //        {
    //            var sqlParams = new
    //            {
    //                Title = formData.FRM106.ContractName, //如果選擇保密合約，ContractName就是空
    //                CoCode = formData.APP_EFORM_COMMON.Cocode,
    //            };

    //            using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
    //            {
    //                return ee.Execute(sql, sqlParams) > 0;
    //            }
    //        }
    //    }
    //    catch (Exception ex)
    //    {
    //        //_logSrv.Log(LogLevel.Information, ex);
    //    }
    //    return false;
    //}


    //法務主管(B)關卡且「合約案號」為空：送單後寫入合約資料



    //    public bool INSERT_CONTRACTCONTRACT(Form106Data formData, UserInfoModel loginUser)
    //    {
    //        try
    //        {
    //            var sql = @"
    //                INSERT INTO [TOPCO_CONTRACT].[dbo].[CONTRACT_CONTRACT]([Title], [CurrentVersion], [CoCode], [ApplyDeptNo], 
    //[ApplyDeptName], [ApplyUser], [ApplyUserName], [LegalTaker], [LegalTakerName], [ApplyDate], [Type], [Memo], [EscalationDate], [EscalationPeriod], 
    //[SignetStatus], [XStatus], [XUser], [XUserName], [XDatetime])
    //VALUES(@Title, @CurrentVersion, @CoCode, @ApplyDeptNo, 
    //@ApplyDeptName, @ApplyUser, @ApplyUserName, @LegalTaker, @LegalTakerName, @ApplyDate, @Type, @Memo, @EscalationDate, @EscalationPeriod, 
    //@SignetStatus, @XStatus, @XUser, @XUserName, @XDatetime)

    //";

    //            foreach (var detail in formData.FRM106_D1)
    //            {
    //                var sqlParams = new
    //                {
    //                    Title = formData.FRM106.ContractName,
    //                    Object = detail.OtherSideFullName,
    //                    CurrentVersion = "1",
    //                    CoCode = formData.APP_EFORM_COMMON.Cocode,
    //                    ApplyDeptNo = formData.APP_EFORM_COMMON.ApplyDeptNO,
    //                    ApplyDeptName = formData.APP_EFORM_COMMON.ApplyDeptName,
    //                    ApplyUser = formData.FRM106.SalesmanEmpNo,
    //                    ApplyUserName = formData.FRM106.SalesmanEmpName,
    //                    LegalTaker = formData.FRM106.LegalEmpNo,
    //                    LegalTakerName = formData.FRM106.LegalEmpName,
    //                    ApplyDate = DateTime.Now.Date,
    //                    Type = "1",
    //                    Memo = string.Empty,
    //                    EscalationDate = null as DateTime?,
    //                    EscalationPeriod = "3",
    //                    SignetStatus = "4",
    //                    XStatus = "0",

    //                    XUser = loginUser.UserID,//規格說明寫入目前簽核人，但insert只會發生在關卡b，所以只會寫入01302，導致後續新單撈取案號為空
    //                    XUserName = loginUser.UserName,
    //                    XDatetime = DateTime.Now.ToString("yyyy-MM-dd HH:mm:ss"),


    //                };

    //                using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
    //                {
    //                    return ee.Execute(sql, sqlParams) > 0;
    //                    //var result = ee.Execute(sql, sqlParams);
    //                    //if (result > 0)
    //                    //{
    //                    //    // 插入成功，獲取識別值
    //                    //    //var lastInsertedId = ee.ExecuteScalar<decimal>("SELECT SCOPE_IDENTITY()");
    //                    //    var lastInsertedId = ee.ExecuteScalar("SELECT SCOPE_IDENTITY()");

    //                    //    return lastInsertedId();
    //                    //}
    //                    //else
    //                    //{
    //                    //    return 0; // 插入失敗
    //                    //}

    //                }
    //            }
    //        }
    //        catch (Exception ex)
    //        {
    //            //_logSrv.Log(LogLevel.Information, ex);
    //        }
    //        return false;
    //    }

    //法務主管(B)關卡 且 「需求」選擇”既有合約(續約、增補、終止)-接續前一案號”：送單後更新合約的用印狀態為4(審核中)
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


}