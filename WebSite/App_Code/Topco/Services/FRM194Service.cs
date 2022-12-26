using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using Topco.DAL.Services.DB;
using Topco.Utility.Service.Authentication;

/// <summary>
/// FRM094Service 的摘要描述
/// </summary>
public class FRM194Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private const string FORM_ID = "194";

    public FRM194Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
    }

    //綁定系統種類
    public DataTable GetMailTypeID()
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = string.Format(@"
                        SELECT TYPEID, TYPETEXT FROM FRM194_R1
WHERE (GETDATE() BETWEEN STARTDATE AND ENDDATE) OR (ENDDATE IS NULL AND GETDATE() > STARTDATE)
ORDER BY SORTNO
");

            return ee.ExecuteDataTable(sql);

        }
    }
    //檢查申請人員是否有檢查申請人員是否有使用下載和匯入功能權限
    public DataTable GetCreatEmp()
    {
        //        var sql = string.Format(@"
        //                        select DISTINCT LOC_DESC,LOCATION from dhr008$master
        //");

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = string.Format(@"
                           SELECT XStatus FROM FRM194_R3 
                       WHERE (COCODE = @COCODE AND EMPNO = @EMPNO) OR (COCODE = @COCODE AND DEPTNO = @DEPTNO AND NULLIF(EMPNO, '') IS NULL)

");

            return ee.ExecuteDataTable(sql);

        }
    }
    /// <summary>
    /// 匯入檔案
    /// </summary>
    /// <param name="filePath">匯入檔案路徑</param>
    /// <returns></returns>
    private DataTable GetImportData()
    {
        var sql = string.Format(@"
                        SELECT XStatus FROM FRM194_R3 
WHERE (COCODE = @COCODE AND EMPNO = @EMPNO) OR (COCODE = @COCODE AND DEPTNO = @DEPTNO AND NULLIF(EMPNO, '') IS NULL)
");


        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            return ee.ExecuteDataTable(sql);
        }
    }



    ///// <summary>
    ///// 取得費用分攤部門資料
    ///// </summary>
    ///// <returns>費用分攤部門資料</returns>
    //public DataTable GetFromName(string coCode)
    //{
    //    using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
    //    {

    //        //bool hasSetting = Biz099.HasEXP099_ALLO_DEPTNO_Data(coCode);
    //        //var sql = string.Format(@"select cocode,deptno,deptabbv
    //        //                         from dcd002$master
    //        //                         where cocode='{0}' and status='1' and deptno = c_deptno {1}
    //        //                         order by g_deptno ", coCode, hasSetting ? string.Empty : " and c_deptno<>'00000' ");

    //        var sql = string.Format(@"select cocode,deptno,deptabbv
    //                                 from dcd002$master
    //                                 where cocode='{0}' and status='1' and deptno = c_deptno {0}
    //                                 order by g_deptno ", coCode );
    //        return ee.ExecuteDataTable(sql);
    //    }

    //}


    ///// <summary>
    ///// 取得指定公司別部門資料
    ///// </summary>
    ///// <param name="coCode">公司別</param>
    ///// <returns>部門資料</returns>
    //private DataTable GetDeptData(string coCode)
    //{
    //    bool hasSetting = Biz099.HasEXP099_ALLO_DEPTNO_Data(coCode);
    //    string sql = string.Format(@"select cocode,deptno,deptabbv
    //                                 from dcd002$master
    //                                 where cocode='{0}' and status='1' and deptno = c_deptno {1}
    //                                 order by g_deptno ", coCode, hasSetting ? string.Empty : " and c_deptno<>'00000' ");

    //    using (ExecutionEngine ee = ExecutionEngine.CreateNewExecutionEngine(AppSetting.JPSServer, AppSetting.JPSConnString))
    //    {
    //        ExecutionQuery eq = new ExecutionQuery(sql, null);

    //        return ee.ExecuteDataTable(eq);
    //    }
    //}

    //    /// <summary>
    //    /// 判斷分攤可帶出00000部門之公司別
    //    /// </summary>
    //    /// <param name="cocode"></param>
    //    /// <returns></returns>
    //    public static bool HasEXP099_ALLO_DEPTNO_Data(string cocode)
    //    {
    //        bool result = false;

    //        //using (ExecutionEngine _ee = ExecutionEngine.CreateNewExecutionEngine(AppSetting.JPSServer, AppSetting.JPSConnString))
    //        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
    //        {
    //            try
    //            {
    //                var sql = string.Format(@"select count(*) as total from DCD092$MASTER 
    //where KEY_TYPE = 'EXP099_ALLO_DEPTNO' and nvl(xtime,' ') <> 'D' and property1 like '%{0}%'", cocode
    //);

    //                //ExecutionQuery _eq = new ExecutionQuery();
    //                //_eq.Query = string.Format("select count(*) as total from DCD092$MASTER where KEY_TYPE = 'EXP099_ALLO_DEPTNO' and nvl(xtime,' ') <> 'D' and property1 like '%{0}%'", cocode);
    //                //result = pubTool.GetIntByObject(_ee.ExecuteScalar(_eq), 0) > 0;
    //            }
    //            catch (Exception _ex)
    //            {
    //                //Log.LogMessage(string.Format("{0}:{1}", _ex.Message, _ex.StackTrace));
    //            }
    //        }

    //        return result;
    //    }






}