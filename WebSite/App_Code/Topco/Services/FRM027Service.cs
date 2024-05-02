using iTextSharp.text;
using Newtonsoft.Json;
using NLog.LayoutRenderers;
using System;
using System.Collections.Generic;
using System.Data;
using System.IO;
using System.Linq;
using System.Web;
using Topco.DAL;
using Topco.DAL.Services.DB;
using Topco.Utility.Service.Authentication;
using Topco.Utility.Services;
using System.Collections.Generic;
using System.Threading;
using BPM.Client;
/// <summary>
/// FRM027Service 的摘要描述
/// </summary>
public class FRM027Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private readonly ILogService _logSrv;
    private const string FORM_ID = "027";
    private const string FORM_Name = "FRM027";
    public FRM027Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
        _logSrv = new LogService();
    }
    /// <summary>
    /// 取得相關會簽人員的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationB(Form027Data formData)
    {
        System.Diagnostics.Stopwatch sw1 = new System.Diagnostics.Stopwatch();
        sw1.Reset();
        sw1.Start();
        var nextUser = _procSrv.GetBPCoSignAllUsers(formData.APP_EFORM_COSIGN, formData.APP_EFORM_COMMON.IsCosignByAdd);
        if (string.IsNullOrEmpty(nextUser)) return string.Empty;
        sw1.Stop();
        string time1 = (sw1.Elapsed.TotalMilliseconds / 1000).ToString();
        _logSrv.Log(LogLevel.Information, "GetAllUsersInStationB(s):" + time1);
        return nextUser;
    }
    /// <summary>
    /// 取得相關會簽人員的簽核資訊-E
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationE(Form027Data formData)
    {
        System.Diagnostics.Stopwatch sw1 = new System.Diagnostics.Stopwatch();
        sw1.Reset();
        sw1.Start();
        var nextUser = _procSrv.GetBPCoSignAllUsers(formData.FRM027_D1, false);
        if (string.IsNullOrEmpty(nextUser)) return string.Empty;
        sw1.Stop();
        string time1 = (sw1.Elapsed.TotalMilliseconds / 1000).ToString();
        _logSrv.Log(LogLevel.Information, "GetAllUsersInStationE(s):" + time1);

        return nextUser;
    }
    /// <summary>
    /// 取得A-階層主管資料
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationA(Form027Data formData)
    {
        System.Diagnostics.Stopwatch sw1 = new System.Diagnostics.Stopwatch();
        sw1.Reset();
        sw1.Start();
        var bpChainId = "supers-6";//supers-6 簽到部經理層級
        List<string> Users = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo).Split(';').ToList();

        var nextUsers = string.Join(";", Users.ToArray());

        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        sw1.Stop();
        string time1 = (sw1.Elapsed.TotalMilliseconds / 1000).ToString();
        _logSrv.Log(LogLevel.Information, "GetAllUsersInStationA(s)super-4:" + time1);
        return nextUsers;

    }
    /// <summary>
    /// 取得部門秘書工號
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetDeptSecretaryNo(Form027Data formData)
    {
        System.Diagnostics.Stopwatch sw1 = new System.Diagnostics.Stopwatch();
        sw1.Reset();
        sw1.Start();
        List<string> Users = new List<string>();
        Users = GetDeptSecretaryNoData(formData.APP_EFORM_COMMON.ApplyEmpNo, formData.APP_EFORM_COMMON.Cocode, formData.APP_EFORM_COMMON.ApplyDeptNO);
        var nextUsers = string.Join(";", Users.ToArray());

        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        sw1.Stop();
        string time1 = (sw1.Elapsed.TotalMilliseconds / 1000).ToString();
        _logSrv.Log(LogLevel.Information, "GetDeptSecretaryNo(s):" + time1);

        return nextUsers;

    }

    /// <summary>
    /// 取得D-階層主管資料
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationD(Form027Data formData)
    {
        System.Diagnostics.Stopwatch sw1 = new System.Diagnostics.Stopwatch();
        sw1.Reset();
        sw1.Start();
        var bpChainId = "supers-6";//supers-6 簽到部經理層級
        List<string> Users = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo).Split(';').ToList();

        var nextUsers = string.Join(";", Users.ToArray());

        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        sw1.Stop();
        string time1 = (sw1.Elapsed.TotalMilliseconds / 1000).ToString();
        _logSrv.Log(LogLevel.Information, "GetAllUsersInStationD(s):" + time1);

        return nextUsers;

    }

    /// <summary>
    /// 取得I-品管階層主管資料
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationI(Form027Data formData)
    {
        System.Diagnostics.Stopwatch sw1 = new System.Diagnostics.Stopwatch();
        sw1.Reset();
        sw1.Start();
        System.Diagnostics.Stopwatch sw2 = new System.Diagnostics.Stopwatch();
        sw2.Reset();
        sw2.Start();
        BPMService bpmService = new BPMService();
        var QCstaffEmpNo = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "QCstaff"); //品管
        string QCstaffDeptNo = bpmService.GetDeptno(formData.APP_EFORM_COMMON.Cocode, QCstaffEmpNo);
        sw2.Stop();
        string time2 = (sw2.Elapsed.TotalMilliseconds / 1000).ToString();
        _logSrv.Log(LogLevel.Information, "QCstaffDeptNo(s):" + time2);

        if (QCstaffEmpNo == null || QCstaffDeptNo == null) return string.Empty;

        System.Diagnostics.Stopwatch sw3 = new System.Diagnostics.Stopwatch();
        sw3.Reset();
        sw3.Start();
        var bpChainId = "supers-4";//supers-4 簽到副總經理層級
        List<string> Users = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, QCstaffDeptNo, QCstaffEmpNo).Split(';').ToList();
        sw3.Stop();
        string time3 = (sw3.Elapsed.TotalMilliseconds / 1000).ToString();
        _logSrv.Log(LogLevel.Information, "GetFoodChainAllUsers(s)ToList:" + time3);
        var nextUsers = string.Join(";", Users.ToArray());


        //System.Diagnostics.Stopwatch sw4 = new System.Diagnostics.Stopwatch();
        //sw4.Reset();
        //sw4.Start();
        //var Users1 = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, QCstaffDeptNo, QCstaffEmpNo);
        //sw4.Stop();
        //string time4 = (sw4.Elapsed.TotalMilliseconds / 1000).ToString();
        //_logSrv.Log(LogLevel.Information, "GetFoodChainAllUsers(s)NoToList:" + time4);

        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        sw1.Stop();
        string time1 = (sw1.Elapsed.TotalMilliseconds / 1000).ToString();
        _logSrv.Log(LogLevel.Information, "GetAllUsersInStationI(s)總耗時:" + time1);
        return nextUsers;

    }

    /// <summary>
    /// 取得G-階層主管資料
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationG(Form027Data formData)
    {
        System.Diagnostics.Stopwatch sw1 = new System.Diagnostics.Stopwatch();
        sw1.Reset();
        sw1.Start();
        var bpChainId = "supers-5";//supers-5 簽到協理等級
        if (formData.APP_EFORM_COMMON.Cocode == "A")
        {
            //2.若表單公司 = A 且 取得提升簽核層級的部門資料SQL，
            DataTable dt = GetUpperSignDeptNoData(formData.APP_EFORM_COMMON.ApplyDeptNO);
            //若取得資料筆數大於0，則簽核至副總經理層級
            if (dt.Rows.Count > 0) bpChainId = "supers-4";//supers-4 簽到副總等級
        }
        List<string> Users = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo).Split(';').ToList();


        var nextUsers = string.Join(";", Users.ToArray());

        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        sw1.Stop();
        string time1 = (sw1.Elapsed.TotalMilliseconds / 1000).ToString();
        _logSrv.Log(LogLevel.Information, "GetAllUsersInStationG(s):" + time1);
        return nextUsers;

    }
    /// <summary>
    /// 取得提升簽核的部門資料SQL語法
    /// </summary>
    /// <param name="deptno"></param>
    /// <returns></returns>
    public DataTable GetUpperSignDeptNoData(string deptno)
    {
        System.Diagnostics.Stopwatch sw1 = new System.Diagnostics.Stopwatch();
        sw1.Reset();
        sw1.Start();
        DataTable dtResult = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sqlParams = new
            {
                deptno = deptno
            };
            var sql = string.Format(@"
                SELECT Value
                FROM FRM027_R2 
                WHERE ((StartDate IS NULL AND EndDate IS NULL)
		                  OR (StartDate IS NULL AND GETDATE() < EndDate)
		                  OR (EndDate IS NULL AND GETDATE() > StartDate)
		                  OR (StartDate IS NOT NULL AND EndDate IS NOT NULL AND GETDATE() BETWEEN StartDate AND EndDate))
	                  AND Type = 'UpperSignDeptNo' AND Value = @deptno

                                    ");
            dtResult = ee.ExecuteDataTable(sql, sqlParams);
        }
        sw1.Stop();
        string time1 = (sw1.Elapsed.TotalMilliseconds / 1000).ToString();
        _logSrv.Log(LogLevel.Information, "GetUpperSignDeptNoData(s):" + time1);
        return dtResult;
    }

    /// <summary>
    /// 取得K-品管階層主管資料
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationK(Form027Data formData)
    {
        System.Diagnostics.Stopwatch sw1 = new System.Diagnostics.Stopwatch();
        sw1.Reset();
        sw1.Start();
        BPMService bpmService = new BPMService();
        var QCstaffEmpNo = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "QCstaff"); //品管
        string QCstaffDeptNo = bpmService.GetDeptno(formData.APP_EFORM_COMMON.Cocode, QCstaffEmpNo);

        if (QCstaffEmpNo == null || QCstaffDeptNo == null) return string.Empty;

        var bpChainId = "supers-4";//supers-4 簽到副總經理層級
        List<string> Users = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, QCstaffDeptNo, QCstaffEmpNo).Split(';').ToList();

        var nextUsers = string.Join(";", Users.ToArray());

        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        sw1.Stop();
        string time1 = (sw1.Elapsed.TotalMilliseconds / 1000).ToString();
        _logSrv.Log(LogLevel.Information, "GetAllUsersInStationK(s):" + time1);
        return nextUsers;

    }


    #region UI Data

    /// <summary>
    /// 取得是否為海外公司SQL語法
    /// 取得部門秘書工號SQL語法
    /// </summary>
    /// <param name="cocode"></param>
    /// <param name="deptno"></param>
    /// <returns></returns>
    public List<string> GetDeptSecretaryNoData(string applyEmpNo, string cocode, string deptno)
    {
        System.Diagnostics.Stopwatch sw1 = new System.Diagnostics.Stopwatch();
        sw1.Reset();
        sw1.Start();
        List<string> listCount = new List<string>();
        List<string> returnResult = new List<string>();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sqlParams = new
            {
                cocode = cocode
            };
            var sql = string.Format(@"
                SELECT Value
                FROM FRM027_R2 
                WHERE ((StartDate IS NULL AND EndDate IS NULL)
		                  OR (StartDate IS NULL AND GETDATE() < EndDate)
		                  OR (EndDate IS NULL AND GETDATE() > StartDate)
		                  OR (StartDate IS NOT NULL AND EndDate IS NOT NULL AND GETDATE() BETWEEN StartDate AND EndDate))
	                  AND Type = 'SecretaryCoCode' AND Value = @cocode
                                    ");
            listCount = ee.Query<string>(sql, sqlParams).ToList();
        }
        //若取得資料筆數大於0，則取得部門秘書工號SQL
        if (listCount.Count > 0)
        {
            using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
            {
                var sqlParamsSecretaryNo = new
                {
                    cocode = cocode,
                    deptno = deptno
                };
                var sqlSecretaryNo = string.Format(@"
                    select cocode,deptno,empno,empnamec,dutyscript from dcd003$master
                    where cocode=:cocode and quitdate is null 
                            and deptno in (select deptno  from dcd002$master where cocode=:cocode and sbu='1' and status='1' and deptno=:deptno)
                            and dutyscript like '%秘書%' 
                                    ");

                var resultSecretaryNo = ee.Query<SecretaryNoData>(sqlSecretaryNo, sqlParamsSecretaryNo).FirstOrDefault();
                if (resultSecretaryNo != null) returnResult.Add(resultSecretaryNo.EMPNO.ToString());
            }
            if (returnResult.Count == 0) returnResult.Add(applyEmpNo);

        }
        sw1.Stop();
        string time1 = (sw1.Elapsed.TotalMilliseconds / 1000).ToString();
        _logSrv.Log(LogLevel.Information, "GetDeptSecretaryNoData(s):" + time1);
        return returnResult;
    }

    /// <summary>
    ///參考客訴處理紀錄表
    /// </summary>
    /// <param name="cocode"></param>
    /// <param name="loginUser"></param>
    /// <param name=""></param>
    /// <returns></returns>
    public DataTable GetPreFormTypeData(string cocode, string applyEmpNo)
    {
        DataTable dtResult = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sqlParams = new
            {
                cocode = cocode,
                applyEmpNo = applyEmpNo
            };
            var sql = string.Format(@"
                    SELECT 'K2' as type, FormInstID AS value, (CONVERT(varchar(20), SDateTime, 120) + '　' + FormInstID + '　' + Folio) AS name 
                    FROM TOPCO_EFORM.dbo.FRM027
                    WHERE SUser=@applyEmpNo AND CoCode=@cocode AND Action in ('START', 'RESTART', 'AGREE', 'FINISH') 
		                    AND Status in ('RUNNING', 'FILED')
                    UNION ALL
                    SELECT 'BPM' as type, a.FormInstID AS value, (CONVERT(varchar(20), b.SDateTime, 120) + '　' + a.FormInstID + '　' + b.Folio) AS name 
                    FROM TOPCO_BPM.dbo.FRM027 a
                    INNER JOIN TOPCO_BPM.dbo.APP_EFORM_COMMON b on a.TaskID = b.TaskID
                    WHERE b.SUser=@applyEmpNo AND a.CoCode=@cocode
                    --ORDER BY SDateTime DESC
                                    ");
            dtResult = ee.ExecuteDataTable(sql, sqlParams);
        }

        return dtResult;
    }

    /// <summary>
    /// 若“來源表單代碼”為“CA”，則取得基本資料SQL語法，
    /// </summary>
    /// <param name="transType"></param>
    /// <param name="cocode"></param>
    /// <param name="docType"></param>
    /// <param name="docNo"></param>
    /// <param name="docNos"></param>
    /// <returns></returns>
    public DataTable GetTransTypeCAData(string transType, string cocode, string docType, string docNo, string docNos)
    {
        DataTable dtResult = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString, cocode))
        {
            var sqlParams = new
            {
                transType = transType,
                cocode = cocode,
                docType = docType,
                docNo = docNo,
                docNos = docNos,
            };
            var sql = string.Format(@"
                SELECT Y.cuno as CustomerCode, m.abbv_c as CustomerName, Y.CUST_PONO as PoNo, Z.ItemNo as ProductNo, Y.INVOICE as Invoice, 
		                (Z.SDOC_TYPE||'-'||Z.SDOC_NO||'-'||Z.SDOC_SEQ) as TscPoNo
                FROM (
                    select A.cocode, A.doc_type, A.doc_no, A.doc_nos, A.trans_type, A.cu_cont, A.sales, A.rtn_type, A.rtn_memo, B.DOC_SEQ, 
			                B.SDOC_TYPE, B.SDOC_NO, B.SDOC_SEQ
                    from dsa031 A, dsa032 B
                    where A.COCODE = B.COCODE and A.DOC_TYPE = B.DOC_TYPE and A.DOC_NO = B.DOC_NO
                            and A.trans_type = :TransType and A.rtn_type = '11' and A.send_eform = 'Y'
                            and A.cocode =:cocode and A.doc_type =:docType and A.doc_no =:docNo and A.doc_nos =:docNos
                ) X,DSA021 Y,DSA022 Z, dcd101 M
                WHERE X.COCODE = Y.COCODE AND X.SDOC_TYPE = Y.DOC_TYPE AND X.SDOC_NO = Y.DOC_NO
                        and Y.COCODE = Z.COCODE and Y.DOC_TYPE = Z.DOC_TYPE and Y.DOC_NO = Z.DOC_NO and X.SDOC_SEQ = Z.DOC_SEQ
                        and Y.COCODE = M.COCODE and y.cuno = M.cuno 
                                    ");
            dtResult = ee.ExecuteDataTable(sql, sqlParams);
        }

        return dtResult;
    }

    /// <summary>
    /// 若“來源表單代碼”為“W5”，則取得基本資料SQL語法，
    /// </summary>
    /// <param name="transType"></param>
    /// <param name="cocode"></param>
    /// <param name="docType"></param>
    /// <param name="docNo"></param>
    /// <param name="docNos"></param>
    /// <returns></returns>
    public DataTable GetTransTypeW5Data(string transType, string cocode, string docType, string docNo, string docNos)
    {
        DataTable dtResult = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString, cocode))
        {
            var sqlParams = new
            {
                transType = transType,
                cocode = cocode,
                docType = docType,
                docNo = docNo,
                docNos = docNos,
            };
            var sql = string.Format(@"
                SELECT Y.cuno as CustomerCode, m.abbv_c as CustomerName, Y.CUST_PONO as PoNo, Z.ItemNo as ProductNo, Y.INVOICE as Invoice, 
		                (Z.SDOC_TYPE||'-'||Z.SDOC_NO||'-'||Z.SDOC_SEQ) as TscPoNo
                FROM (
                    select A.cocode, A.doc_type, A.doc_no, A.doc_nos, A.trans_type, A.cu_cont, A.sales, A.rtn_type, A.rtn_memo, B.DOC_SEQ, 
			                B.SDOC_TYPE, B.SDOC_NO, B.SDOC_SEQ
                    from dsa031 A, dsa032 B
                    where A.COCODE = B.COCODE and A.DOC_TYPE = B.DOC_TYPE and A.DOC_NO = B.DOC_NO
                            and A.trans_type =:transType and A.rtn_type = '11' and A.send_eform = 'Y'
                            and A.cocode =:cocode and A.doc_type =:docType and A.doc_no =:docNo and A.doc_nos =:docNos
                ) X,DSA021 Y,DSA022 Z, dcd101 M
                WHERE X.COCODE = Y.COCODE AND X.SDOC_TYPE = Y.DOC_TYPE AND X.SDOC_NO = Y.DOC_NO
                        and Y.COCODE = Z.COCODE and Y.DOC_TYPE = Z.DOC_TYPE and Y.DOC_NO = Z.DOC_NO and X.SDOC_SEQ = Z.DOC_SEQ
                        and Y.COCODE = M.COCODE and y.cuno = M.cuno 
                                    ");
            dtResult = ee.ExecuteDataTable(sql, sqlParams);
        }

        return dtResult;
    }

    /// <summary>
    /// 若“來源表單代碼”為“FA”，則取得基本資料SQL語法，
    /// </summary>
    /// <param name="transType"></param>
    /// <param name="cocode"></param>
    /// <param name="docType"></param>
    /// <param name="docNo"></param>
    /// <param name="docNos"></param>
    /// <returns></returns>
    public DataTable GetTransTypeFAData(string transType, string cocode, string docType, string docNo, string docNos)
    {
        DataTable dtResult = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString, cocode))
        {
            var sqlParams = new
            {
                transType = transType,
                cocode = cocode,
                docType = docType,
                docNo = docNo,
                docNos = docNos,
            };
            var sql = string.Format(@"
                SELECT Y.cuno as CustomerCode, m.abbv_c as CustomerName , Y.CUST_PONO as PoNo, '銷貨折讓（單據）無料號' as ProductNo, Y.INVOICE, '' as TSC_PONO
                FROM (
	                select A.cocode, A.doc_type, A.doc_no, A.doc_nos, A.trans_type, A.sales, A.rtn_type, A.rtn_memo, B.DOC_SEQ, B.SDOC_TYPE, B.SDOC_NO, B.SDOC_SEQ
	                from dtx121 A, dtx124 B
	                where A.COCODE = B.COCODE and A.DOC_TYPE = B.DOC_TYPE and A.DOC_NO = B.DOC_NO
			                and A.trans_type =:transType and A.rtn_type = '02' and A.send_eform = 'Y'
			                and A.cocode =:cocode and A.doc_type  =:docType and A.doc_no =:docNo and A.doc_nos =:docNos 
                ) X, DSA021 Y, dcd101 M
                WHERE X.COCODE = Y.COCODE and X.SDOC_TYPE = Y.DOC_TYPE and X.SDOC_NO = Y.DOC_NO
		                and Y.COCODE = M.COCODE and y.cuno = M.cuno 
                                    ");
            dtResult = ee.ExecuteDataTable(sql, sqlParams);
        }

        return dtResult;
    }

    /// <summary>
    /// 若“來源表單代碼”為“FC”，則取得基本資料SQL語法，
    /// </summary>
    /// <param name="transType"></param>
    /// <param name="cocode"></param>
    /// <param name="docType"></param>
    /// <param name="docNo"></param>
    /// <param name="docNos"></param>
    /// <returns></returns>
    public DataTable GetTransTypeFCData(string transType, string cocode, string docType, string docNo, string docNos)
    {
        DataTable dtResult = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString, cocode))
        {
            var sqlParams = new
            {
                transType = transType,
                cocode = cocode,
                docType = docType,
                docNo = docNo,
                docNos = docNos,
            };
            var sql = string.Format(@"
                SELECT Y.cuno as CustomerCode, m.abbv_c as CustomerName , Y.CUST_PONO as PoNo, Z.ItemNo as ProductNo, Y.INVOICE, Z.SDOC_TYPE||'-'||Z.SDOC_NO||'-'||Z.SDOC_SEQ TSC_PONO
                FROM (
	                select A.cocode, A.doc_type, A.doc_no, A.doc_nos, A.trans_type, A.sales, A.rtn_type, A.rtn_memo, B.DOC_SEQ, B.SDOC_TYPE, B.SDOC_NO, B.SDOC_SEQ
	                from dtx121 A, dtx124 B
	                where A.COCODE = B.COCODE and A.DOC_TYPE = B.DOC_TYPE and A.DOC_NO = B.DOC_NO
			                and A.trans_type =:transType and A.rtn_type = '02' and A.send_eform = 'Y'
			                and A.cocode =:cocode and A.doc_type  =:docType and A.doc_no =:docNo and A.doc_nos =:docNos 
                ) X, DSA021 Y, DSA022 Z, dcd101 M
                WHERE X.COCODE = Y.COCODE and X.SDOC_TYPE = Y.DOC_TYPE and X.SDOC_NO = Y.DOC_NO
		                and Y.COCODE = Z.COCODE and Y.DOC_TYPE = Z.DOC_TYPE and Y.DOC_NO = Z.DOC_NO and X.SDOC_SEQ = Z.DOC_SEQ
		                and Y.COCODE = M.COCODE and y.cuno = M.cuno
                                    ");
            dtResult = ee.ExecuteDataTable(sql, sqlParams);
        }

        return dtResult;
    }

    /// <summary>
    /// 取得原因資料SQL語法--CA、W5
    /// </summary>
    /// <param name="transType"></param>
    /// <param name="cocode"></param>
    /// <param name="docType"></param>
    /// <param name="docNo"></param>
    /// <param name="docNos"></param>
    /// <returns></returns>
    public DataTable GetRtnMemoCAW5Data(string cocode, string docType, string docNo, string docNos)
    {
        DataTable dtResult = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString, cocode))
        {
            var sqlParams = new
            {
                cocode = cocode,
                docType = docType,
                docNo = docNo,
                docNos = docNos,
            };
            var sql = string.Format(@"
                select rtn_type as RtnType, rtn_memo as RtnMemo from dsa031
                where cocode =:cocode and doc_type =:docType 
		                and doc_no =:docNo and doc_nos =:docNos
                                    ");
            dtResult = ee.ExecuteDataTable(sql, sqlParams);
        }

        return dtResult;
    }
    /// <summary>
    /// 取得原因資料SQL語法--FA、FCS
    /// </summary>
    /// <param name="transType"></param>
    /// <param name="cocode"></param>
    /// <param name="docType"></param>
    /// <param name="docNo"></param>
    /// <param name="docNos"></param>
    /// <returns></returns>
    public DataTable GetRtnMemoFAFCData(string cocode, string docType, string docNo, string docNos)
    {
        DataTable dtResult = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString, cocode))
        {
            var sqlParams = new
            {
                cocode = cocode,
                docType = docType,
                docNo = docNo,
                docNos = docNos,
            };
            var sql = string.Format(@"
                select rtn_type as RtnType, rtn_memo as RtnMemo from dtx121
                where cocode =:cocode and doc_type =:docType 
		                and doc_no =:docNo and doc_nos =:docNos 
                                    ");
            dtResult = ee.ExecuteDataTable(sql, sqlParams);
        }

        return dtResult;
    }

    /// <summary>
    /// 自動完成-取得參考客訴處理紀錄表SQL語法
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public DataTable GetCustomerData(string cocode, string CustomerCode)
    {
        DataTable dtResult = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString, cocode))
        {
            var sqlParams = new
            {
                cocode = cocode,
                CustomerCode = CustomerCode
            };
            var sql = string.Format(@"
                select distinct abbv_c, cuno
                from dcd101 
                where cocode=:cocode and cutype in (1,3) and stop_code is null 
                                    ");
            if (!string.IsNullOrEmpty(CustomerCode))
            {
                sql += " and cuno=@CustomerCode";
            }
            dtResult = ee.ExecuteDataTable(sql, sqlParams);
        }

        return dtResult;
    }

    /// <summary>
    /// 自動完成-取得料號資料SQL語法
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public DataTable GetProductNoData(string cocode, string itemNo)
    {

        System.Diagnostics.Stopwatch sw1 = new System.Diagnostics.Stopwatch();
        sw1.Reset();
        sw1.Start();
        DataTable dtResult = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString, cocode))
        {
            var sqlParams = new
            {
                cocode = cocode,
                itemno = itemNo
            };

            var sql = string.Format(@"
                select a.itemno, a.itemdesc1, a.whunit, a.product_class as productclass, b.product_name as productclassname
                from dcd201 a
                left join dcd427 b on a.cocode = b.cocode and a.product_class = b.product_class
                where a.cocode =:cocode 
                                    ");
            if (!string.IsNullOrEmpty(itemNo))
            {
                sql += " and a.itemno=:itemno";
            }
            sql += " order by a.itemno asc";

            dtResult = ee.ExecuteDataTable(sql, sqlParams);
        }
        sw1.Stop();
        string time1 = (sw1.Elapsed.TotalMilliseconds / 1000).ToString();
        _logSrv.Log(LogLevel.Information, "GetProductNoData(s)原始:" + time1);
        return dtResult;
    }
    /// <summary>
    /// 測試autocomplete共用控件版本 自動完成-取得料號資料SQL語法使用版本
    /// </summary>
    /// <param name="cocode"></param>
    /// <param name="itemNo"></param>
    /// <param name="CurrentPage"></param>
    /// <param name="PageSize"></param>
    /// <returns></returns>
    public DataTable GetProductNoDataNew(string cocode, string itemNo, int CurrentPage, int PageSize)
    {
        System.Diagnostics.Stopwatch sw1 = new System.Diagnostics.Stopwatch();
        sw1.Reset();
        sw1.Start();
        DataTable dtResult = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString, cocode))
        {
            var sqlParams = new
            {
                cocode = cocode,
                itemno = itemNo,
                currentPage = CurrentPage,
                pageSize = PageSize
            };

            var sql = string.Format(@"
                select a.itemno, a.itemdesc1, a.whunit, a.product_class as productclass, b.product_name as productclassname
                from dcd201 a
                left join dcd427 b on a.cocode = b.cocode and a.product_class = b.product_class
                where a.cocode =:cocode
                                    ");
            //if (!string.IsNullOrEmpty(itemNo))
            //{
            //    sql += " and a.itemno like '%'||:itemno||'%'";
            //}
            sql += " order by a.itemno asc";

            string pagingSQL = string.Format(@"
                select a.*
                from(
                       select t.*,rownum as rn
                       from(
                            @sql
                            ) t
                        where rownum <=(:currentPage) * :pageSize
                )a
                where rn>= ((:currentPage - 1) * :pageSize) + 1
            ");
            pagingSQL = pagingSQL.Replace("@sql", sql);
            dtResult = ee.ExecuteDataTable(pagingSQL, sqlParams);
            sw1.Stop();
            string time1 = (sw1.Elapsed.TotalMilliseconds / 1000).ToString();
            _logSrv.Log(LogLevel.Information, "GetProductNoData(s)自動完成共用控件(分頁)版本:" + time1);
            return dtResult;
        }

        //return r;
    }
    /// <summary>
    ///分頁版 自動完成取料號測試版-固定寫死欄位
    /// </summary>
    /// <param name="cocode"></param>
    /// <param name="itemNo"></param>
    /// <param name="sCurrentPage"></param>
    /// <param name="sPageSize"></param>
    /// <returns></returns>
    /// 
    public string GetProductNoDataNew0429(string cocode, string itemNo, string sCurrentPage, string sPageSize, string sSearchFields)
    {
        int CurrentPage = int.Parse(sCurrentPage);
        int PageSize = int.Parse(sPageSize);

        System.Diagnostics.Stopwatch sw1 = new System.Diagnostics.Stopwatch();
        sw1.Reset();
        sw1.Start();
        DataTable dtResult = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString, cocode))
        {
            var sqlParams = new
            {
                cocode = cocode,
                itemno = itemNo,
                currentPage = CurrentPage,
                //pageSize = PageSize
            };

            //var sql = string.Format(@"
            //    select a.itemno, a.itemdesc1, a.whunit, a.product_class as productclass, b.product_name as productclassname
            //    from dcd201 a
            //    left join dcd427 b on a.cocode = b.cocode and a.product_class = b.product_class
            //    where a.cocode =:cocode
            //                        ");
            var sql = string.Format(@"
                select '(M300370)'as  itemno,'QTZ PROCESS TUBE LPCVD' as  itemdesc1,'EA' as  whunit,'' as productclass, '' as productclassname
               from dcd201 a
                                    ");

            //搜尋欄位
            //if (!string.IsNullOrEmpty(sSearchFields))
            //{
            //    sql += "and (";
            //    for (int i = 0; i < sSearchFields.Split(',').Length; i++)
            //    {
            //        string colName = sSearchFields.Split(',')[i];
            //        if (i == 0)
            //        {
            //            sql += "  @FieldKey like '%'||:itemno||'%'".Replace("@FieldKey", colName);
            //        }
            //        else
            //        {
            //            sql += " or @FieldKey like '%'||:itemno||'%'".Replace("@FieldKey", colName);
            //        }
            //    }
            //    sql += " )";
            //}

            //if (!string.IsNullOrEmpty(itemNo))
            //{
            //    sql += " and a.itemno like '%'||:itemno||'%'";
            //}
            //sql += " order by a.itemno asc";

            //string pagingSQL = string.Format(@"
            //    select a.*
            //    from(
            //           select t.*,rownum as rn
            //           from(
            //                @sql
            //                ) t
            //            where rownum <=(:currentPage) * :pageSize
            //    )a
            //    where rn>= ((:currentPage - 1) * :pageSize) + 1
            //");
            string pagingSQL = string.Format(@"
                select a.*
                from(
                       select t.*,rownum as rn
                       from(
                            @sql
                            ) t
                        where rownum <=(:currentPage) * 15
                )a
                where rn>= ((:currentPage - 1) * 15) + 1
            ");
            pagingSQL = pagingSQL.Replace("@sql", sql);
            //Thread.Sleep(31*1000);
            //dtResult = ee.ExecuteDataTable(pagingSQL, sqlParams);
            List<AtcProduct> ListResult = ee.Query<AtcProduct>(pagingSQL, sqlParams).ToList<AtcProduct>();
            sw1.Stop();
            string time1 = (sw1.Elapsed.TotalMilliseconds / 1000).ToString();
            _logSrv.Log(LogLevel.Information, "GetProductNoData(s)ajax_page版本:" + time1);

            System.Diagnostics.Stopwatch sw2 = new System.Diagnostics.Stopwatch();
            sw2.Reset();
            sw2.Start();
            string result = Newtonsoft.Json.JsonConvert.SerializeObject(ListResult);
            sw2.Stop();
            string time2 = (sw2.Elapsed.TotalMilliseconds / 1000).ToString();
            _logSrv.Log(LogLevel.Information, "GetProductNoData(s)ajax_page_ToJson版本:" + time2);
            return result;

        }

        //return r;
    }

    //分頁版-自動完成取料號測試版
    public string GetProductNoDataNew0429_2(string cocode, string itemNo, string sCurrentPage, string sPageSize, string sSearchFields)
    {
        int CurrentPage = int.Parse(sCurrentPage);
        int PageSize = int.Parse(sPageSize);

        System.Diagnostics.Stopwatch sw1 = new System.Diagnostics.Stopwatch();
        sw1.Reset();
        sw1.Start();
        DataTable dtResult = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString, cocode))
        {
            var sqlParams = new
            {
                cocode = cocode,
                itemno = itemNo,
                currentPage = CurrentPage,
                pageSize = PageSize
            };

            var sql = string.Format(@"
                select a.itemno, a.itemdesc1, a.whunit, a.product_class as productclass, b.product_name as productclassname
                from dcd201 a
                left join dcd427 b on a.cocode = b.cocode and a.product_class = b.product_class
                where a.cocode =:cocode
                                    ");

            //搜尋欄位-測試如果跟原本AutoComplete(Session)版本一樣功能，可以針對每個欄位進行模糊查詢語法
            if (!string.IsNullOrEmpty(sSearchFields))
            {
                sql += "and (";
                for (int i = 0; i < sSearchFields.Split(',').Length; i++)
                {
                    string colName = sSearchFields.Split(',')[i];
                    if (i == 0)
                    {
                        sql += "  @FieldKey like '%'||:itemno||'%'".Replace("@FieldKey", colName);
                    }
                    else
                    {
                        sql += " or @FieldKey like '%'||:itemno||'%'".Replace("@FieldKey", colName);
                    }
                }
                sql += " )";
            }

            //if (!string.IsNullOrEmpty(itemNo))
            //{
            //    sql += " and a.itemno like '%'||:itemno||'%'";
            //}

            sql += " order by a.itemno asc";

            string pagingSQL = string.Format(@"
                select a.*
                from(
                       select t.*,rownum as rn
                       from(
                            @sql
                            ) t
                        where rownum <=(:currentPage) * :pageSize
                )a
                where rn>= ((:currentPage - 1) * :pageSize) + 1
            ");

            pagingSQL = pagingSQL.Replace("@sql", sql);
            //dtResult = ee.ExecuteDataTable(pagingSQL, sqlParams);
            var ListResult = ee.Query<AtcProduct>(pagingSQL, sqlParams);
            sw1.Stop();
            string time1 = (sw1.Elapsed.TotalMilliseconds / 1000).ToString();
            _logSrv.Log(LogLevel.Information, "GetProductNoData(s)ajax_page版本:" + time1);

            //System.Diagnostics.Stopwatch sw2 = new System.Diagnostics.Stopwatch();//計算轉JSON時間
            //sw2.Reset();
            //sw2.Start();
            string result = Newtonsoft.Json.JsonConvert.SerializeObject(ListResult);
            //sw2.Stop();
            //string time2 = (sw2.Elapsed.TotalMilliseconds / 1000).ToString();
            //_logSrv.Log(LogLevel.Information, "GetProductNoData(s)ajax_page_ToJson版本:" + time2);
            return result;

        }

    }

    /// <summary>
    /// 自動完成-取得參考客訴處理紀錄表SQL語法
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public string GetCustomerData0429(string cocode, string CustomerCode, string sCurrentPage, string sPageSize, string sSearchFields)
    {
        //DataTable dtResult = new DataTable();
        int CurrentPage = int.Parse(sCurrentPage);
        int PageSize = int.Parse(sPageSize);
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString, cocode))
        {
            var sqlParams = new
            {
                cocode = cocode,
                CustomerCode = CustomerCode,
                currentPage = CurrentPage,
                pageSize = PageSize
            };
            var sql = string.Format(@"
                select distinct abbv_c, cuno
                from dcd101 
                where cocode=:cocode and cutype in (1,3) and stop_code is null 
                                    ");
            //搜尋欄位
            if (!string.IsNullOrEmpty(sSearchFields))
            {
                sql += "and (";
                for (int i = 0; i < sSearchFields.Split(',').Length; i++)
                {
                    string colName = sSearchFields.Split(',')[i];
                    if (i == 0)
                    {
                        sql += "  @FieldKey like '%'||:CustomerCode||'%'".Replace("@FieldKey", colName);
                    }
                    else
                    {
                        sql += " or @FieldKey like '%'||:CustomerCode||'%'".Replace("@FieldKey", colName);
                    }
                }
                sql += " )";
            }

            //if (!string.IsNullOrEmpty(CustomerCode))
            //{
            //    sql += " and cuno=:CustomerCode";
            //}
            //dtResult = ee.ExecuteDataTable(sql, sqlParams);
            string pagingSQL = string.Format(@"
                select a.*
                from(
                       select t.*,rownum as rn
                       from(
                            @sql
                            ) t
                        where rownum <=(:currentPage) * :pageSize
                )a
                where rn>= ((:currentPage - 1) * :pageSize) + 1
            ");
            pagingSQL = pagingSQL.Replace("@sql", sql);
            //Thread.Sleep(31*1000);
            var Result = ee.Query<AtcCustomer>(pagingSQL, sqlParams);

            return Newtonsoft.Json.JsonConvert.SerializeObject(Result); ;
        }

    }
    /// <summary>
    /// 自動完成-取得供應商資料SQL語法
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public string GetSupplierData0429(string cocode, string sCurrentPage, string sPageSize, string sSearchFields)
    {
        int CurrentPage = int.Parse(sCurrentPage);
        int PageSize = int.Parse(sPageSize);
        //DataTable dtResult = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString, cocode))
        {
            var sqlParams = new
            {
                cocode = cocode,
                currentPage = CurrentPage,
                pageSize = PageSize
            };
            var sql = string.Format(@"
               select distinct abbv_c, cuno from dcd101 where cocode=:cocode and cutype in (2,3)
                                    ");
            //搜尋欄位
            if (!string.IsNullOrEmpty(sSearchFields))
            {
                sql += "and (";
                for (int i = 0; i < sSearchFields.Split(',').Length; i++)
                {
                    string colName = sSearchFields.Split(',')[i];
                    if (i == 0)
                    {
                        sql += "  @FieldKey like '%'||:cocode||'%'".Replace("@FieldKey", colName);
                    }
                    else
                    {
                        sql += " or @FieldKey like '%'||:cocode||'%'".Replace("@FieldKey", colName);
                    }
                }
                sql += " )";
            }

            //dtResult = ee.ExecuteDataTable(sql, sqlParams);
            string pagingSQL = string.Format(@"
                select a.*
                from(
                       select t.*,rownum as rn
                       from(
                            @sql
                            ) t
                        where rownum <=(:currentPage) * :pageSize
                )a
                where rn>= ((:currentPage - 1) * :pageSize) + 1
            ");
            pagingSQL = pagingSQL.Replace("@sql", sql);
            //Thread.Sleep(31*1000);
            var Result = ee.Query<AtcSupplier>(pagingSQL, sqlParams);
            return Newtonsoft.Json.JsonConvert.SerializeObject(Result); ;
        }

    }

    /// <summary>
    /// 自動完成-取得供應商資料SQL語法
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public DataTable GetSupplierData(string cocode)
    {
        DataTable dtResult = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString, cocode))
        {
            var sqlParams = new
            {
                cocode = cocode
            };
            var sql = string.Format(@"
               select distinct abbv_c, cuno from dcd101 where cocode=:cocode and cutype in (2,3)
                                    ");
            dtResult = ee.ExecuteDataTable(sql, sqlParams);
        }

        return dtResult;
    }

    /// <summary>
    /// 取得是否顯示品管分類欄位SQL語法
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public DataTable GetProductClassData(string cocode)
    {
        DataTable dtResult = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sqlParams = new
            {
                cocode = cocode
            };
            var sql = string.Format(@"
                SELECT Value
                FROM FRM027_R2 
                WHERE ((StartDate IS NULL AND EndDate IS NULL)
		                    OR (StartDate IS NULL AND GETDATE() < EndDate)
		                    OR (EndDate IS NULL AND GETDATE() > StartDate)
		                    OR (StartDate IS NOT NULL AND EndDate IS NOT NULL AND GETDATE() BETWEEN StartDate AND EndDate))
	                    AND Type = 'ProductClassCoCode' AND Value =@cocode

                                    ");
            dtResult = ee.ExecuteDataTable(sql, sqlParams);
        }

        return dtResult;
    }


    /// <summary>
    /// 更新資料SQL語法-CA、W5
    /// </summary>
    /// <param name="formInstID"></param>
    /// <param name="cocode"></param>
    /// <param name="docType"></param>
    /// <param name="docNo"></param>
    /// <param name="docNos"></param>
    /// <returns></returns>
    public bool UpdateCAW5(string formInstID, string cocode, string docType, string docNo, string docNos)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString, cocode))
        {
            ee.BeginTransaction();
            try
            {
                var sqlParamsCount = new
                {
                    cocode = cocode,
                    docType = docType,
                    docNo = docNo,
                    docNos = docNos,
                };
                var sqlCount = string.Format(@"
                        select count(*) DataCount from dsa031 
                        where cocode =:cocode and doc_type  =:docType and doc_no =:docNo and doc_nos =:docNos 
                                    ");
                int DataCount = Convert.ToInt32(ee.ExecuteScalar(sqlCount, sqlParamsCount));

                if (DataCount > 0)
                {
                    var sqlParams = new
                    {
                        FormInstID = formInstID,
                        cocode = cocode,
                        docType = docType,
                        docNo = docNo,
                        docNos = docNos,
                    };
                    var sql = string.Format(@"
                        update dsa031 set eforminstid =:FormInstID
                        where cocode =:cocode and doc_type  =:docType and doc_no =:docNo and doc_nos =:docNos 
                                    ");
                    _logSrv.Log(LogLevel.Information, string.Format("{0}{1}{2}:", FORM_Name, "：", sql.ToString()), sqlParams.ToString());//2024 test
                    ee.Query<string>(sql, sqlParams);
                }
                ee.Commit();
                return true;

            }
            catch (Exception ex)
            {
                ee.Rollback();
                _logSrv.Log(LogLevel.Warning, string.Format("{0}{1}{2}", FORM_Name, "：", ex.ToString()));
                return false;
            }

        }

    }

    /// <summary>
    /// 更新資料SQL語法-FA、FC
    /// </summary>
    /// <param name="formInstID"></param>
    /// <param name="cocode"></param>
    /// <param name="docType"></param>
    /// <param name="docNo"></param>
    /// <param name="docNos"></param>
    /// <returns></returns>
    public bool UpdateFAFC(string formInstID, string cocode, string docType, string docNo, string docNos)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString, cocode))
        {
            ee.BeginTransaction();
            try
            {
                var sqlParamsCount = new
                {
                    cocode = cocode,
                    docType = docType,
                    docNo = docNo,
                    docNos = docNos,
                };
                var sqlCount = string.Format(@"
                        select count(*) DataCount from dtx121 
                        where cocode =:cocode and doc_type  =:docType and doc_no =:docNo and doc_nos =:docNos 
                                    ");
                int DataCount = Convert.ToInt32(ee.ExecuteScalar(sqlCount, sqlParamsCount));

                if (DataCount > 0)
                {
                    var sqlParams = new
                    {
                        FormInstID = formInstID,
                        cocode = cocode,
                        docType = docType,
                        docNo = docNo,
                        docNos = docNos,
                    };
                    var sql = string.Format(@"
                        update dtx121 set eforminstid =:FormInstID 
                        where cocode =:cocode and doc_type  =:docType and doc_no =:docNo and doc_nos =:docNos  
                                    ");
                    _logSrv.Log(LogLevel.Information, string.Format("{0}{1}{2}:", FORM_Name, "：", sql.ToString()), sqlParams.ToString());//2024 test
                    ee.Query<string>(sql, sqlParams);
                }
                ee.Commit();
                return true;

            }
            catch (Exception ex)
            {
                ee.Rollback();
                _logSrv.Log(LogLevel.Warning, string.Format("{0}{1}{2}", FORM_Name, "：", ex.ToString()));
                return false;
            }

        }

    }


    /// <summary>
    /// 取得BPM表單Url
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public DataTable GetBPMUrl(string cocode, string formInstID)
    {
        DataTable dtResult = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sqlParams = new
            {
                CoCode = cocode,
                FormInstID = formInstID
            };
            var sql = string.Format(@"
               	 select a.CoCode 
				,'BPM' as FormType
                ,a.FormInstID as FormInstID
                ,('/BPM/yzsoft/forms/Read.aspx?tid=' + convert(varchar, c.TaskID)) as Link
	            from BPMDB.dbo.BPMInstTasks c
	            inner join TOPCO_BPM.dbo.FRM027 a on c.TaskID = a.TaskID and c.ProcessName = 'eform027' 
	            inner join TOPCO_BPM.dbo.APP_EFORM_COMMON b on a.TaskID = b.TaskID
                where a.FormInstID=@FormInstID and a.CoCode=@CoCode 
                                    ");
            dtResult = ee.ExecuteDataTable(sql, sqlParams);
        }

        return dtResult;
    }

    /// <summary>
    /// 取得K2表單Url
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public DataTable GetK2Url(string cocode, string formInstID)
    {
        DataTable dtResult = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sqlParams = new
            {
                CoCode = cocode,
                FormInstID = formInstID
            };
            var sql = string.Format(@"
               	select a.CoCode
                     ,a.FormInstID as FormInstID
			         ,'K2' as FormType
                     , (b.ItemClient + '?FormStatus=view&cocode=' + a.CoCode + '&FormInstSN=' + a.FormInstID) as Link
	            from TOPCO_EFORM.dbo.FRM027 a
	            left join 
	            (
		            select CoCode, eFormInstID,ItemClient from TOPCO_EFORM.dbo.APP_EFORM_HISTORY
		            where DocID = '027' and CHARINDEX('~', eFormInstID) = 0
		           and  CoCode=@CoCode
		            group by CoCode, eFormInstID, ItemClient
	            ) b on a.CoCode = b.CoCode and a.FormInstID = b.eFormInstID
	            where CHARINDEX('~', a.FormInstID) = 0 
		        and b.eFormInstID =@FormInstID
                and a.CoCode=@CoCode
                                    ");
            dtResult = ee.ExecuteDataTable(sql, sqlParams);
        }

        return dtResult;
    }

    #endregion

    public static string DataTableToJson(DataTable table)
    {
        var jsonRows = new List<Dictionary<string, object>>();

        foreach (DataRow row in table.Rows)
        {
            var dict = new Dictionary<string, object>();
            foreach (DataColumn col in table.Columns)
            {
                dict[col.ColumnName] = row[col];
            }
            jsonRows.Add(dict);
        }

        return Newtonsoft.Json.JsonConvert.SerializeObject(jsonRows);
    }

}