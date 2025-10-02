using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlTypes;
using System.Linq;
using System.Web;
using Topco.DAL.Services.DB;
using System.ServiceModel.Configuration;
using System.Text.RegularExpressions;
using Topco.Utility.Service;
using BPM.Client;

/// <summary>
/// FRM222Service 的摘要描述
/// </summary>
public class FRM222Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private const string FORM_ID = "222";

    public FRM222Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
    }

    /// <summary>
    /// 取得相關會簽人員的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationA(Form222Data formData)
    {
        var nextUser = _procSrv.GetBPCoSignAllUsers(formData.APP_EFORM_COSIGN);

        if (string.IsNullOrEmpty(nextUser)) return string.Empty;

        return nextUser;
    }

    #region UI Data 

    /// <summary>
    /// 取得實際的到職日期SQL語法
    /// </summary>
    /// <param name="cocode"></param>
    /// <param name="applyEmpNo"></param>
    /// <returns></returns>
    public DataTable GetActuallyHireDate(string cocode, string applyEmpNo)
    {
        DataTable dtResult = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString, cocode))
        {
            var sqlParams = new
            {
                CoCode = cocode,
                ApplyEmpNo = applyEmpNo
            };
            var sql = string.Format(@"
                SELECT to_char(to_date(hiredate,'yyyyMMdd') - startyear,'yyyy/MM/dd') AS ActuallyHireDate, 
                           grp_hiredate, hiredate, startyear, dclass 
                FROM dcd003
                WHERE cocode =:CoCode AND empno =:ApplyEmpNo and estatus<>'3'
            ");
            dtResult = ee.ExecuteDataTable(sql, sqlParams);
        }
        return dtResult;
    }
    public DataTable GetRecordInfo()
    {
        DataTable dtResult = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = string.Format(@"
                SELECT GroupName, Seniority, ApplySegment FROM FRM222_R1
            ");
            dtResult = ee.ExecuteDataTable(sql);
        }
        return dtResult;
    }
    #endregion

}