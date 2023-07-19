using System;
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
    public DataTable GetSalesmanEmpNo(string empno)
    {
        var sql = string.Format(@"
                        select d002.deptabbv,d002.deptno,d003.empnamec,d003.empno,d003.ext_no from dcd003$master d003　
                  inner join dcd002$master d002 on d002.status ='1' and d002.cocode = d003.cocode and d002.deptno = d003.deptno　
          where d003.cocode in ('A','E','H','K','M','J07','L','J10')  and estatus = '1' and quitdate is null 
               order by d003.cocode,d003.deptno,d003.empno
", empno);


        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            return ee.ExecuteDataTable(sql);
        }
    }
    //起始分機
    public string GetExtNo(string empno)
    {
        var sql = string.Format(@"
                        select d003.ext_no from dcd003$master d003 where d003.empno='{0}'
", empno);

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var result = ee.ExecuteScalar(sql);
            return result.ToString();
        }

    }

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

            //錯誤
            //            var sql = string.Format(@"SELECT C.Code, MAX(C.Title) AS Title, MAX(F.ContractName) AS ContractName,
            //       MAX(F.SalesmanEmpNo) AS SalesmanEmpNo, MAX(F.SalesmanEmpName) AS SalesmanEmpName,
            //       MAX(F.SalesmanExtNo) AS SalesmanExtNo, MAX(F.DestinationUserA) AS DestinationUserA
            //FROM [TOPCO_CONTRACT].[dbo].[CONTRACT_CONTRACT] C
            //INNER JOIN [TOPCO_BPM].[dbo].[APP_EFORM_COMMON] A ON A.Cocode = C.CoCode AND A.FormInstID = C.FormInstID AND A.TaskID = C.TaskID
            //INNER JOIN [TOPCO_BPM].[dbo].[FRM106] F ON C.Code = F.ContractCode
            //WHERE C.CoCode = @CoCode
            //AND A.ApplyEmpno = @EmpNo
            //AND C.SignetStatus <> '0'
            //AND C.SignetStatus <> '4'
            //GROUP BY C.Code, F.ContractName, F.SalesmanEmpNo, F.SalesmanEmpName, F.SalesmanExtNo, F.DestinationUserA
            //ORDER BY MAX(C.CurrentVersion) DESC


            //                                        ");

            //規格 錯誤
            //            var sql = string.Format(@"SELECT C.Code, C.Title AS Title, M.ContractName, M.SalesmanEmpNo, M.SalesmanEmpName, M.SalesmanExtNo, M.DestinationUserA
            //FROM [TOPCO_CONTRACT].[dbo].[CONTRACT_CONTRACT] C
            //WHERE C.CoCode=@cocode AND (C.Code COLLATE Chinese_Taiwan_Stroke_CI_AS) IN 
            //(SELECT M.ContractCode FROM [TOPCO_BPM].[dbo].[FRM106] M
            //INNER JOIN [TOPCO_BPM].[dbo].[APP_EFORM_COMMON] A 
            //ON A.Cocode=M.CoCode AND A.FormInstID=M.FormInstID AND A.TaskID=M.TaskID
            //WHERE M.CoCode=@cocode AND A.ApplyEmpno=@EmpNo) 
            //AND C.SignetStatus <> '0' and C.SignetStatus <> '4' 
            //ORDER BY C.CurrentVersion DESC
            //                                        ");

            //var sql = string.Format(@"SELECT* FROM [TOPCO_CONTRACT].[dbo].[CONTRACT_CONTRACT] WHERE XUser=@EmpNo");

            //            var sql = string.Format(@"SELECT c.Code, c.Title AS Title, f.ContractName, f.SalesmanEmpNo, f.SalesmanEmpName, f.SalesmanExtNo, f.DestinationUserA
            //FROM [TOPCO_CONTRACT].[dbo].[CONTRACT_CONTRACT] c
            //INNER JOIN [TOPCO_BPM].[dbo].[FRM106] f ON (c.Code COLLATE Chinese_Taiwan_Stroke_CI_AS) = f.ContractCode
            //WHERE XUser=@EmpNo
            //  AND c.CoCode =@cocode 
            //  AND f.CoCode =@cocode
            //  AND c.SignetStatus <> '0' 
            //  AND c.SignetStatus <> '4'

            //GROUP BY c.Code, c.Title, f.ContractName, f.SalesmanEmpNo, f.SalesmanEmpName, f.SalesmanExtNo, f.DestinationUserA

            //");

            //可使用GIT
            var sql = string.Format(@"SELECT C.Code, MAX(C.Title) AS Title, MAX(F.ContractName) AS ContractName,
                                        MAX(F.SalesmanEmpNo) AS SalesmanEmpNo, MAX(F.SalesmanEmpName) AS SalesmanEmpName,
                                        MAX(F.SalesmanExtNo) AS SalesmanExtNo, MAX(F.DestinationUserA) AS DestinationUserA

                                        FROM[TOPCO_CONTRACT].[dbo].[CONTRACT_CONTRACT] C
                                        INNER JOIN TOPCO_BPM.dbo.FRM106 F ON C.Code COLLATE Chinese_Taiwan_Stroke_CI_AS = F.ContractCode
                                        WHERE C.CoCode = @CoCode
                                        AND F.CoCode = @CoCode
                                        AND C.XUser = @EmpNo
                                        AND C.SignetStatus <> '0'
                                        AND C.SignetStatus <> '4'
                                        GROUP BY C.Code
                                        ORDER BY MAX(C.CurrentVersion) DESC
                                        ");

            //同樣Code只顯示一筆
            //(SignetStatus= 4(審核中))、5(已審核尚未用印)
            //SELECT C.Code, MAX(C.Title) AS Title, MAX(F.ContractName) AS ContractName,
            //           MAX(F.SalesmanEmpNo) AS SalesmanEmpNo, MAX(F.SalesmanEmpName) AS SalesmanEmpName,
            //           MAX(F.SalesmanExtNo) AS SalesmanExtNo, MAX(F.DestinationUserA) AS DestinationUserA
            //    FROM[TOPCO_CONTRACT].[dbo].[CONTRACT_CONTRACT] C
            //    INNER JOIN TOPCO_BPM.dbo.FRM106 F ON C.Code COLLATE Chinese_Taiwan_Stroke_CI_AS = F.ContractCode
            //    WHERE C.CoCode = @CoCode
            //        AND F.CoCode = @CoCode
            //        AND C.XUser = @EmpNo
            //        AND C.SignetStatus <> '0'
            //        AND C.SignetStatus <> '4'
            //    GROUP BY C.Code
            //    ORDER BY MAX(C.CurrentVersion) DESC


            var sqlParams = new { EmpNo = empno, CoCode  = cocode};
            return ee.ExecuteDataTable(sql, sqlParams);
        }
        
    }

    public string GetCnt(string CoCode, string ContractCode)
    {
        var sql = @"
        SELECT COUNT(*) AS CNT FROM FRM106
        WHERE CoCode = @CoCode AND ContractCode = @ContractCode
    ";

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sqlParams = new { CoCode = CoCode, ContractCode = ContractCode };
            var result = ee.ExecuteScalar(sql, sqlParams);
            return result.ToString();
        }
    }

    /// <summary>
    /// 取得分機號碼
    /// </summary>
    /// <param name="empno">工號</param>
    /// <returns></returns>
    public string GetExtNo(string cocode,string empno)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            //var sql = string.Format(@"Select empnamec from dcd003$master where cocode=:cocode and empno=:empno");
            var sql = string.Format(@"select d003.empnamec,d003.empno,d003.ext_no from dcd003$master d003 where empno=:empno");
            
            var sqlParams = new { cocode = cocode, empno = empno };
            return ee.ExecuteDataTable(sql, sqlParams).Rows[0]["empnamec"].ToString();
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

    //法務主管(B)關卡且「合約案號」為空：送單後寫入合約資料
    public bool INSERT_CONTRACTCONTRACT(Form106Data formData, UserInfoModel loginUser)
    {
        try
        {
            var sql = @"
                INSERT INTO [TOPCO_CONTRACT].[dbo].[CONTRACT_CONTRACT]([Title], [CurrentVersion], [CoCode], [ApplyDeptNo], 
[ApplyDeptName], [ApplyUser], [ApplyUserName], [LegalTaker], [LegalTakerName], [ApplyDate], [Type], [Memo], [EscalationDate], [EscalationPeriod], 
[SignetStatus], [XStatus], [XUser], [XUserName], [XDatetime])
VALUES(@Title, @CurrentVersion, @CoCode, @ApplyDeptNo, 
@ApplyDeptName, @ApplyUser, @ApplyUserName, @LegalTaker, @LegalTakerName, @ApplyDate, @Type, @Memo, @EscalationDate, @EscalationPeriod, 
@SignetStatus, @XStatus, @XUser, @XUserName, @XDatetime)
            
";
             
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

                    XUser = loginUser.UserID,//規格說明寫入目前簽核人，但insert只會發生在關卡b，所以只會寫入01302，導致後續新單撈取案號為空
                    XUserName = loginUser.UserName,
                    XDatetime = DateTime.Now.ToString("yyyy-MM-dd HH:mm:ss"),


                };

                using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
                {
                    return ee.Execute(sql, sqlParams) > 0;
                }
            }
        }
        catch (Exception ex)
        {
            //_logSrv.Log(LogLevel.Information, ex);
        }
        return false;
    }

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

    //094範例
    public bool SaveToCNTAnnounce(Form094Data formData, UserInfoModel loginUser, out int cntid)
    {
        var sql = @"
            INSERT INTO TOPCO.dbo.CNT_ANNOUNCE(AnnounceType,CateId,Cocode,Deptno,Suser,Sequence,Subject,Abstract,Description,Url,FormInstId,PublishedDate,ExpiredDate,XUser,XUserName,XDatetime,Status,Guoup)
            VALUES(@AnnounceType,@CateId,@Cocode,@Deptno,@Suser,@Sequence,@Subject,@Abstract,@Description,@Url,@FormInstId,@PublishedDate,@ExpiredDate,@XUser,@XUserName,@XDatetime,@Status,@Guoup)
            select max(CntId) from TOPCO.dbo.CNT_ANNOUNCE
        ";
        var sqlParams = new
        {
            AnnounceType = formData.FRM094.EIPAnnounceClassValue,
            CateId = formData.FRM094.EIPAnnounceDeptValue,
            Cocode = formData.APP_EFORM_COMMON.Cocode,
            Deptno = formData.APP_EFORM_COMMON.ApplyEmpNo,
            Suser = formData.APP_EFORM_COMMON.ApplyEmpNo,
            Sequence = 0,
            Subject = formData.FRM094.EIPAnnounceTopic,
            Abstract = string.Empty,
            Url = formData.FRM094.EIPAnnounceLinkURL,
            FormInstId = formData.APP_EFORM_COMMON.FormInstID,
            PublishedDate = formData.FRM094.EIPAnnounceDateS,
            ExpiredDate = formData.FRM094.EIPAnnounceDateE,
            XUser = loginUser.UserID,
            XUserName = loginUser.UserName,
            XDatetime = DateTime.Now.ToString("yyyy-MM-dd HH:mm:ss"),
            Status = 0,
            Guoup = formData.FRM094.EIPAnnounceCocodeList,
        };

        cntid = -1;
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            ee.BeginTransaction();

            int.TryParse(Convert.ToString(ee.ExecuteScalar(sql, sqlParams)), out cntid);

            if (formData.FRM094_D1.Any())
            {
                sql = "INSERT INTO [dbo].[CNT_ANNOUNCE_PERMISSION]([CntId],[ExcludeCoCode],[ExcludeDeptNo]) VALUES(@CntId,@ExcludeCoCode,@ExcludeDeptNo)";
                foreach (var d1 in formData.FRM094_D1)
                {
                    ee.Execute(sql, new
                    {
                        CntId = cntid,
                        ExcludeCoCode = d1.CoCode,
                        ExcludeDeptNo = d1.ExcludeDeptNo,
                    });
                }
            }

            ee.Commit();
        }
        return true;
    }

}