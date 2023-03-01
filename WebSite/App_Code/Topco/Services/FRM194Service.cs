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
    public DataTable GetMailType(IExecutionEngine ee)
    {
        var sql = string.Format(@"
                        SELECT TYPEID, TYPETEXT FROM FRM194_R1
WHERE (GETDATE() BETWEEN STARTDATE AND ENDDATE) OR (ENDDATE IS NULL AND GETDATE() > STARTDATE)
ORDER BY SORTNO
");

        return ee.ExecuteDataTable(sql);

        //        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        //        {
        //            var sql = string.Format(@"
        //                        SELECT TYPEID, TYPETEXT FROM FRM194_R1
        //WHERE (GETDATE() BETWEEN STARTDATE AND ENDDATE) OR (ENDDATE IS NULL AND GETDATE() > STARTDATE)
        //ORDER BY SORTNO
        //");

        //            return ee.ExecuteDataTable(sql);

        //        }
    }


    /// <summary>
    /// 取得EIP公告部門選項資料
    /// </summary>
    /// <param name="ee"></param>
    /// <param name="cocode"></param>
    /// <returns></returns>
    //public DataTable GetEIPAnnounceDept(IExecutionEngine ee, string cocode)
    //{
    //    var sql = "SELECT CateId, NoticeDept FROM Frm094_R1 WHERE Cocode=@Cocode ORDER BY SortNo";
    //    return GetFinalData(ee, sql, cocode);
    //}

    //檢查申請人員是否有使用下載和匯入功能權限
    public bool GetCreatEmp(string cocode, string empno, string DEPTNO)
    {

        var result = false;
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = string.Format(@"
                                   SELECT XStatus FROM FRM194_R3 
                               WHERE (COCODE = '{0}' AND EMPNO = '{1}') OR (COCODE = '{0}' AND DEPTNO = '{2}' AND NULLIF(EMPNO, '') IS NULL)
        ", cocode, empno, DEPTNO);

            //var sqlParams = new { CoCode = cocode, Empno = empno, ApplyDate = date };
            var dt = ee.ExecuteDataTable(sql);
            if (dt.Rows.Count > 0)
            {
                result = true;
            }
        }
        return result;
    }




    /// <summary>
    /// 取得費用分攤部門資料
    /// </summary>
    /// <returns>費用分攤部門資料</returns>
    public DataTable GetFromName()
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {

            var sql = string.Format(@"SELECT A.DEPTNO,B.DEPTABBV,A.EMPNO,A.EMPNAMEC EMPDATA,A.EMPNAMEC,A.EMPNO,B.COCODE EMPVALUES
                                    FROM DCD003$MASTER A, DCD002$MASTER B 
                                    WHERE A.COCODE=B.COCODE AND A.DEPTNO=B.DEPTNO 
                                    AND A.COCODE IN ('A','M','H','K','J07','J09','J11','L','J10','P','J16','X','J19')
                                    AND A.QUITDATE IS NULL AND A.ESTATUS IN ('1','2') 
                                    ORDER BY A.COCODE, A.DEPTNO, A.EMPNO
                                     ");

            return ee.ExecuteDataTable(sql);
        }

    }


    /// <summary>
    /// 取得指定公司別部門資料
    /// </summary>
    /// <param name="coCode">公司別</param>
    /// <returns>部門資料</returns>
    public DataTable GetDeptData(string coCode)
    {
        bool hasSetting = HasEXP099_ALLO_DEPTNO_Data(coCode);
        //string sql = string.Format(@"select cocode,deptno,deptabbv
        //                             from dcd002$master
        //                             where cocode='{0}' and status='1' and deptno = c_deptno {1}
        //                             order by g_deptno ", coCode, hasSetting ? string.Empty : " and c_deptno<>'00000' ");
        string sql = string.Format(@"select cocode,deptno,deptabbv
                                     from dcd002$master
                                     where cocode='{0}' and status='1' 
                                     order by g_deptno ", coCode);
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {

            return ee.ExecuteDataTable(sql);
        }
    }

    /// <summary>
    /// 判斷分攤可帶出00000部門之公司別
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public bool HasEXP099_ALLO_DEPTNO_Data(string cocode)
    {
        bool result = false;

        //using (ExecutionEngine _ee = ExecutionEngine.CreateNewExecutionEngine(AppSetting.JPSServer, AppSetting.JPSConnString))
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            try
            {
                var sql = string.Format(@"select count(*) as total from DCD092$MASTER 
    where KEY_TYPE = 'EXP099_ALLO_DEPTNO' and nvl(xtime,' ') <> 'D' and property1 like '%{0}%'", cocode
);

            }
            catch (Exception _ex)
            {
                //Log.LogMessage(string.Format("{0}:{1}", _ex.Message, _ex.StackTrace));
            }
        }

        return result;
    }

}