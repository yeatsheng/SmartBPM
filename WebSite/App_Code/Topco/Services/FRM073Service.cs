using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.Data;
using System.Linq;
using System.Web;
using Topco.DAL.Services.DB;
using Topco.Utility.Service.Authentication;
using Topco.Utility.Services;

/// <summary>
/// FRM073Service 的摘要描述
/// </summary>
public class FRM073Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private readonly ILogService _logSrv;
    private const string FORM_ID = "073";
    public FRM073Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
    }
    /// <summary>
    /// 取得商品類別資料
    /// </summary>
    /// <param cocode=""></param>
    /// <param empno=""></param>
    /// <returns></returns>
    public DataTable GetSubsidyMoney(string cocode,string empno)
    {
        DataTable dt = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var sql = string.Format(@"SELECT YY,BEGIN_Date,this_amt,ship_amt,Ship_a_amt,ship_c_amt,ship_c_qty,conf_amt,conf_a_amt,conf_c_amt,conf_c_qty FROM twf_emp_master_V
                                    where cocode=:cocode and empno=:empno and YY=:ym");
            var sqlParams = new { cocode = cocode, empno= empno, ym = DateTime.Now.ToString("yyyy") };
            dt = ee.ExecuteDataTable(sql, sqlParams);
        }
        return dt;
    }
    /// <summary>
    /// 取得商品類別資料
    /// </summary>
    /// <param cocode=""></param>
    /// <returns></returns>
    public DataTable GetData_Type(string cocode)
    {
        DataTable dtType = new DataTable();
        DataTable dtShowType = new DataTable();
        DataTable dtTypeName = new DataTable();
        
        using (var ff = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var sqlType = string.Format(@"SELECT DATA_TYPE FROM TWF_BUGT_TYPE  WHERE YY = :ym AND COCODE =:cocode AND BUGT_TYPE = 'A' AND DATA_TYPE LIKE 'D%' ORDER BY DATA_TYPE");
            var sqlTypeParams = new { cocode = cocode, ym = DateTime.Now.ToString("yyyy") };
            dtType=ff.ExecuteDataTable(sqlType, sqlTypeParams);
            //string Data_Type = "";
            if(dtType.Rows.Count > 0)
            {
                var TypeTemp = "";
                bool bFirst = false;
                foreach (DataRow row in dtType.Rows)
                {
                    if (bFirst)
                    {
                        TypeTemp += ",";
                    }
                    TypeTemp +=  "'"+row["DATA_TYPE"]+"'";
                    bFirst = true;
                }
                TypeTemp = "(" + TypeTemp + ")";

                using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
                {
                    var sqlShowType = string.Format(@"SELECT DISTINCT Data_Type FROM TOPCO_BPM.dbo.FRM073_R1 WHERE cocode='{0}' and data_type in {1}
                                                    AND ((StartDate IS NULL AND EndDate IS NULL)
                                                    OR(CONVERT(varchar(10), GETDATE(), 111) between StartDate and EndDate)
                                                    OR (StartDate IS NULL AND CONVERT(varchar(10), GETDATE(), 111) <= CONVERT(varchar(10), EndDate, 111))
                                                    OR (EndDate IS NULL AND CONVERT(varchar(10), GETDATE(), 111) >= CONVERT(varchar(10), StartDate, 111)))", cocode, TypeTemp);
                    dtShowType = ee.ExecuteDataTable(sqlShowType);
                    
                }
                if(dtShowType.Rows.Count > 0)
                {
                    var Data_TypeTemp = "";
                    bFirst = false;
                    foreach (DataRow row in dtShowType.Rows)
                    {
                        if (bFirst)
                        {
                            Data_TypeTemp += ",";
                        }
                        Data_TypeTemp += "'" + row["Data_Type"] + "'";
                        bFirst = true;
                    }
                    Data_TypeTemp = "(" + Data_TypeTemp + ")";
                    var sqlTypeName = string.Format(@"SELECT DATA_TYPE , DATA_DESC FROM TWF_BUGT_TYPE  WHERE YY = :ym AND COCODE = :cocode AND DATA_TYPE in {0} AND BUGT_TYPE = 'A' AND DATA_TYPE LIKE 'D%' ORDER BY DATA_TYPE", Data_TypeTemp);
                    var sqlTypeNameParams = new { cocode = cocode, ym = DateTime.Now.ToString("yyyy") };
                    dtTypeName = ff.ExecuteDataTable(sqlTypeName, sqlTypeNameParams);
                }
               
            }
           
        }
        return dtTypeName;
    }

    /// <summary>
    /// 取得注意事項連結資料
    /// </summary>
    /// <param cocode=""></param>
    /// <returns></returns>
    public DataTable GetNoteUrlMain(string cocode)
    {
        DataTable dtNoteUrl = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
                var sql = string.Format(@"SELECT UrlName,Url FROM FRM073_R3
                                                WHERE cocode='{0}'
                                                AND ((StartDate IS NULL AND EndDate IS NULL)
                                                OR(CONVERT(varchar(10), GETDATE(), 111) between StartDate and EndDate)
                                                OR (StartDate IS NULL AND CONVERT(varchar(10), GETDATE(), 111) <= CONVERT(varchar(10), EndDate, 111))
                                                OR (EndDate IS NULL AND CONVERT(varchar(10), GETDATE(), 111) >= CONVERT(varchar(10), StartDate, 111)))
                                                ", cocode);
            dtNoteUrl = ee.ExecuteDataTable(sql);
        }
            return dtNoteUrl;
    }
    /// <summary>
    /// 取得注意事項連結資料
    /// </summary>
    /// <param cocode=""></param>
    /// <returns></returns>
    public DataTable GetNoteUrlMinor()
    {
        DataTable dtNoteUrl = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {           
                string sql = string.Format(@"SELECT UrlName,Url FROM FRM073_R3
                                        WHERE cocode='*'
                                        AND ((StartDate IS NULL AND EndDate IS NULL)
                                        OR(CONVERT(varchar(10), GETDATE(), 111) between StartDate and EndDate)
                                        OR (StartDate IS NULL AND CONVERT(varchar(10), GETDATE(), 111) <= CONVERT(varchar(10), EndDate, 111))
                                        OR (EndDate IS NULL AND CONVERT(varchar(10), GETDATE(), 111) >= CONVERT(varchar(10), StartDate, 111)))");
                dtNoteUrl = ee.ExecuteDataTable(sql);   
        }
        return dtNoteUrl;
    }
    /// <summary>
    /// 取得公司別福委資訊
    /// </summary>
    /// <param cocode=""></param>
    /// <returns></returns>
    public DataTable GetWelfare(string Cocode)
    {
        DataTable dt = new DataTable();
        string UserId = _procSrv.GetBPRoleUser(Cocode, "WelfareMember5");
        if (UserId != "")
        {
            using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
            {
                var sql = string.Format(@"SELECT EMPNAMEC, EXT_NO FROM DCD003$MASTER WHERE EMPNO = :EMPNO AND ESTATUS <> '3' AND EXT_NO IS NOT NULL GROUP BY EMPNAMEC, EXT_NO");
                var sqlParams = new { EMPNO = UserId };
                dt = ee.ExecuteDataTable(sql, sqlParams);
            }
        }
        return dt;
    }

    public DataTable GetProduct(Product formData)
    {
        DataTable dt = new DataTable();


        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sqlShowType = string.Format(@"SELECT ProductNo,ProductName,ProductPrice FROM TOPCO_BPM.dbo.FRM073_R1 WHERE cocode='{0}' and data_type='{1}'
                                                AND ((StartDate IS NULL AND EndDate IS NULL)
                                                OR(CONVERT(varchar(10), GETDATE(), 111) between StartDate and EndDate)
                                                OR (StartDate IS NULL AND CONVERT(varchar(10), GETDATE(), 111) <= CONVERT(varchar(10), EndDate, 111))
                                                OR (EndDate IS NULL AND CONVERT(varchar(10), GETDATE(), 111) >= CONVERT(varchar(10), StartDate, 111)))
                                                ", formData.cocode, formData.data_type);
            dt = ee.ExecuteDataTable(sqlShowType);

        }
        return dt;
    }
    /// <summary>
    /// 新增福委費用補助資料
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns> 
    public string SetDataStation(Form073Data formData)
    {
        DateTime now = DateTime.Now;
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            try
            {
                var sql = string.Format(@"SELECT SEQ_TWF_TRANS.NEXTVAL AS WF_SEQ FROM DUAL");
                DataTable val = ee.ExecuteDataTable(sql);
                if(val.Rows.Count<=0)
                {
                    _logSrv.Log(LogLevel.Warning, string.Format("無序號資料,{0}", formData.APP_EFORM_COMMON.FormInstID));
                    return string.Empty;
                }

                ee.BeginTransaction();
              
                var sqlParams = new { WF_SERINO = val.Rows[0][0].ToString(), CoCode = formData.APP_EFORM_COMMON.Cocode, EMPNO = formData.APP_EFORM_COMMON.ApplyEmpNo, AMT = formData.FRM073.SubsidySupport, DEDUCT_SALARY = formData.FRM073.SalarySupport, DATA_TYPE = formData.FRM073.Data_type, MEMO = formData.FRM073.Data_TypeName, XDate = now.ToString("yyyyMMdd"), XTime = now.ToString("HH:mm:ss"), FORMINSTID = formData.APP_EFORM_COMMON.FormInstID };
                ee.Execute(string.Format(@"insert into TWF_TRANS (WF_SERINO, COCODE, EMPNO, AMT,  DEDUCT_SALARY, STATUS, DATA_TYPE, MEMO, QTY, DOC_DATE, FORMCOCODE, FORMINSTID, XUser, XDate, XTime) 
                                        values (:WF_SERINO,:CoCode,:EMPNO,:AMT,:DEDUCT_SALARY,'P',:DATA_TYPE,:MEMO,'0',:XDate,:CoCode,:FORMINSTID,:EMPNO,:XDate,:XTime)"), sqlParams);
                
                ee.Commit();
                return "true";
            }
            catch (Exception ex)
            {
                ee.Rollback();
                _logSrv.Log(LogLevel.Warning, ex, string.Format("資料異動處置失敗,{0},{1}", formData.APP_EFORM_COMMON.FormInstID, ex.ToString()));
                return string.Empty;
            }
        }

    }

    /// <summary>
    /// 退件更新福利金交易紀錄狀態
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns> 
    public string UpdateDataStation(Form073Data formData)
    {
        DateTime now = DateTime.Now;
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            try
            {               
                ee.BeginTransaction();
                var sqlParams = new { CoCode = formData.APP_EFORM_COMMON.Cocode, FORMINSTID = formData.APP_EFORM_COMMON.FormInstID };
                ee.Execute(string.Format(@"UPDATE TWF_TRANS SET STATUS = 'D' WHERE  FORMCOCODE = :CoCode AND FORMINSTID = :FORMINSTID AND STATUS <> 'D'"), sqlParams);
                ee.Commit();
                return "true";
            }
            catch (Exception ex)
            {
                ee.Rollback();
                _logSrv.Log(LogLevel.Warning, ex, string.Format("資料異動處置失敗,{0},{1}", formData.APP_EFORM_COMMON.FormInstID, ex.ToString()));
                return string.Empty;
            }
        }

    }
}