using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using Topco.DAL.Services.DB;
using Topco.Utility.Service.Authentication;
using Topco.Utility.Services;
using Topco.Utility.Services.Common;

/// <summary>
/// ERPService 的摘要描述
/// </summary>
public class ERPService
{
    private readonly IDbService _dbSrv;
    private readonly ILogService _logSrv;
    private readonly ICommonService _commonSrv;
    private const string PageName = "ERPLIB";

    private readonly Dictionary<string, string> PageLangs;

    public ERPService(string lang)
    {
        _dbSrv = new DbService();
        _logSrv = new LogService();
        _commonSrv = new CommonService();

        PageLangs = _commonSrv.GetLangText(string.Empty, string.Empty, new LangQueryModel
        {
            PageName = PageName,
            Lang = lang,
        });
    }
    /// <summary>
    /// 取得部門資訊
    /// </summary>
    /// <param name="cocode"></param>
    /// <param name="deptno"></param>
    /// <returns></returns>
    public DCD002 GetDeptInfo(string cocode, string deptno)
    {
        var sql = "select * from dcd002 where cocode=:cocode and deptno=:deptno";
        var sqlParams = new
        {
            cocode = cocode,
            deptno = deptno
        };

        try
        {
            using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString, cocode: cocode))
            {
                var data = ee.Query<DCD002>(sql, sqlParams);
                if (data.Any()) return data.FirstOrDefault();
            }
        }
        catch (Exception ex)
        {
            _logSrv.Log(LogLevel.Information, ex, string.Format("cocode:{0},deptno:{1}", cocode, deptno));
        }
        return new DCD002();
    }
    /// <summary>
    /// 取得使用者資訊
    /// </summary>
    /// <param name="cocode">公司別</param>
    /// <param name="empno">工號</param>
    /// <returns></returns>
    public EmpInfoModel GetEmpInfo(string cocode, string empno)
    {
        if (string.IsNullOrEmpty(cocode) || string.IsNullOrEmpty(empno)) return new EmpInfoModel();

        try
        {
            var sql = @"
                select a.*,b.deptnamec,b.deptnamee,d.telephone
                from DCD003 a 
                left join DCD002 b on a.COCODE = b.COCODE and a.DEPTNO = b.DEPTNO
                left join DHR008 d on a.cocode = d.cocode and d.location = a.location
                where a.COCODE=:COCODE and a.EMPNO=:EMPNO
            ";
            var sqlParams = new
            {
                COCODE = cocode,
                EMPNO = empno
            };

            using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString, cocode: cocode))
            {
                var data = ee.Query<EmpInfoModel>(sql,sqlParams);
                if (data.Any()) return data.FirstOrDefault();
            }
        }
        catch (Exception ex)
        {
            _logSrv.Log(LogLevel.Information, ex, string.Format("cocode:{0},empno:{1}", cocode, empno));
        }
        return new EmpInfoModel();
    }

    /// <summary>
    /// 取得專案編號+專案名稱
    /// </summary>
    /// <param name="cocode">公司別</param>
    /// <param name="projno">專案編號</param>
    /// <returns>專案編號+專案名稱</returns>
    public string GetProjnoName(string cocode, string projno)
    {
        var sql = "select projno||' '||projabbv from dcd023 where cocode=:cocode and projno=:projno";
        var sqlParams = new { cocode = cocode, projno = projno };

        try
        {
            using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString, cocode: cocode))
            {
                var data = ee.Query<string>(sql, sqlParams);
                if (data.Any()) return data.FirstOrDefault();
            }
        }
        catch (Exception ex)
        {
            _logSrv.Log(LogLevel.Information, ex, string.Format("cocode:{0},projno:{1}", cocode, projno));
        }
        return string.Empty;
    }

    /// <summary>
    /// 取得請購目的中文說明
    /// </summary>
    /// <param name="add_cause">請購目的</param>
    /// <returns>請購目的中文說明</returns>
    public string GetAddCause(string add_cause, string lang = "")
    {
        if (string.IsNullOrEmpty(add_cause)) return string.Empty;

        var langs = GetPageLangs(lang);

        switch (add_cause)
        {
            case "M":
            default:
                return langs.Get("InventoryCurrent", "庫存-現品");
            case "R":
                return langs.Get("ActualGoodsProcessing", "現品加工");
            case "B":
                return langs.Get("RepairProductProcessing", "修理品加工");
            case "S":
                return langs.Get("GeneralAffairs", "庶務類");
            case "C":
                return langs.Get("ContractAffairs", "合約類");
            case "A":
                return langs.Get("FixedAssets", "固定資產類");
            case "L":
                return langs.Get("ListedAssets", "列管資產類");
            case "I":
                return langs.Get("Software", "軟體類");
            case "F":
                return langs.Get("RequestSample", "樣品申請");
            case "G":
                return langs.Get("GeneralAffairsMaterials", "庶務材料類");
            case "W":
                return langs.Get("WelfareCommittee", "福委會");
            case "4":
                return langs.Get("OperationalConsumables", "營運耗材");
        }
    }
    /// <summary>
    /// 取得請、採購"國內/外請購"中文說明 080805 Aly
    /// </summary>
    public string GetPUType(string pu_type, string lang = "")
    {
        var langs = GetPageLangs(lang);

        switch (pu_type)
        {
            case "0":
                return langs.Get("DomesticRequisition", "國內請購");
            case "1":
                return langs.Get("ForeignRequisition", "國外請購");
            default:
                return string.Empty;
        }
    }
    /// <summary>
    /// 取得請、採購"是/否"中文說明 080805 Aly
    /// </summary>
    public string GetYesOrNo(string yn, string lang = "")
    {
        var langs = GetPageLangs(lang);

        switch (yn)
        {
            case "N":
                return langs.Get("No", "No (否)");
            case "Y":
                return langs.Get("Yes", "Yes(是)");
            default:
                return string.Empty;
        }
    }

    /// <summary>
    /// 取得請、採購"交貨方式"中文說明 080805 Aly
    /// </summary>
    public string GetDeliveryType(string deliveryType, string lang = "")
    {
        var langs = GetPageLangs(lang);

        switch (deliveryType)
        {
            case "0":
                return langs.Get("DesignatedDeliveryDate", "指定交期");
            case "1":
                return langs.Get("DeliveryInBatches", "分批交貨");
            default:
                return string.Empty;
        }
    }

    /// <summary>
    /// 根據幣別取得小數點
    /// </summary>
    /// <param name="curr">幣別</param>
    /// <returns>小數點位數</returns>
    public int GetDecimalPoint(string curr)
    {
        switch (curr)
        {
            case "NTD":
            case "JPY":
                return 0;
            case "RMB":
            case "SGD":
            case "EUR":
            case "USD":
            case "GBP":
                return 2;
            default:
                return 4;
        }
    }

    private Dictionary<string, string> GetPageLangs(string lang)
    {
        if (string.IsNullOrEmpty(lang)) return PageLangs;

        return _commonSrv.GetLangText(string.Empty, string.Empty, new LangQueryModel
        {
            PageName = PageName,
            Lang = lang,
        });
    }
}