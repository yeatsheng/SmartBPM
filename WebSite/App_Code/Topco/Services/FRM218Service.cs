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
public class FRM218Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private const string FORM_ID = "218";

    public FRM218Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
    }

    /// <summary>
    /// 取得人員資料
    /// </summary>
    /// <returns>人員資料</returns>
    public DataTable GetEmp()
    {
        var sql = string.Format(@"
                        select A.deptno,B.deptabbv,A.empno,A.empnamec empdata,A.empnamec,A.empno,B.cocode empvalues
from dcd003$master A,dcd002$master B
            where A.cocode=B.cocode 
and A.deptno=B.deptno 
and A.cocode in ('A','M','H','K','J07','J09','J11','L','J10','P','J16','X','J19') 
              and A.quitdate is null and A.estatus in ('1','2')
            order by A.cocode,A.deptno,A.empno
");


        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            return ee.ExecuteDataTable(sql);
        }
    }


    //綁定系統種類
    public DataTable GetMailType(IExecutionEngine ee)
    {
        var sql = string.Format(@"
                        SELECT TYPEID, TYPETEXT FROM FRM218_R1
WHERE (GETDATE() BETWEEN STARTDATE AND ENDDATE) OR (ENDDATE IS NULL AND GETDATE() > STARTDATE)
ORDER BY SORTNO
");

        return ee.ExecuteDataTable(sql);

    }



    //檢查申請人員是否有使用下載和匯入功能權限
    public bool GetCreatEmp(string cocode, string empno, string DEPTNO)
    {

        var result = false;
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = string.Format(@"
                                   SELECT XStatus FROM FRM218_R3 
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


    public DataTable GetDeptData(string coCode)
    {
        bool hasSetting = HasEXP099_ALLO_DEPTNO_Data(coCode);
        DataTable dataTable;

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.EasyFlowConnString))
        {
            string ttSql = string.Format(@"select replace(COCODE, 'XX', '') as cocode, RIGHT(GEM01, 5) as deptno, GEM02 as deptabbv
                                from TT_GEM
                                where replace(COCODE, 'XX', '') = '{0}' and GEM05 ='Y'
                                order by RIGHT(GEM01, 5)", coCode);

            dataTable = ee.ExecuteDataTable(ttSql);
        }

        if (dataTable == null || dataTable.Rows.Count == 0)
        {
            using (var ee1 = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
            {
                string jpsSql = string.Format(@"select cocode, deptno, deptabbv
                            from dcd002$master
                            where cocode = '{0}' and status = '1' and deptno = c_deptno and (C_DEPTNO <> '00000')
                            order by g_deptno", coCode, hasSetting ? string.Empty : " and c_deptno<>'00000' ");

                dataTable = ee1.ExecuteDataTable(jpsSql);
            }
        }

        return dataTable;
    }


    /// <summary>
    /// 判斷分攤可帶出00000部門之公司別
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public bool HasEXP099_ALLO_DEPTNO_Data(string cocode)
    {
        bool result = false;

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