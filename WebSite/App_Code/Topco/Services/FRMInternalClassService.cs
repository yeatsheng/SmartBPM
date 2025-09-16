using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using Topco.DAL.Services.DB;
using Topco.Utility.Service.Authentication;

/// <summary>
/// FRMInternalClassService 的摘要描述
/// </summary>
public class FRMInternalClassService
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private const string FORM_ID = "InternalClass";

    public FRMInternalClassService(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
    }

    /// <summary>
    /// 取得受訪者資料
    /// </summary>
    /// <returns>受訪者資料</returns>
    public DataTable GetInterviewee()
    {
        var sql = string.Format(@"
                        select A.deptno,B.deptabbv,A.empno,A.empnamec empdata,A.empnamec,A.empno,B.cocode empvalues
from dcd003$master A,dcd002$master B 
where A.cocode=B.cocode and A.deptno=B.deptno and A.quitdate is null and A.estatus in ('1','2') 
order by A.cocode,A.deptno,A.empno
");

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            return ee.ExecuteDataTable(sql);
        }
    }

    /// <summary>
    /// 取得相關會簽人員的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationB(FormInternalClassData formData)
    {
        var nextUser = _procSrv.GetBPCoSignAllUsers(formData.APP_EFORM_COSIGN);

        if (string.IsNullOrEmpty(nextUser)) return string.Empty;

        return nextUser;
    }
 

}