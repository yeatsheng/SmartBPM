using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Security;
using System.Text;
using System.Threading.Tasks;
using System.Web;
using Topco.DAL.Services.DB;
using Topco.Utility.Services;

/// <summary>
/// FRMPRGService 的摘要描述
/// </summary>
public class ERPPRGService : TriggerEvent
{
    private const string FORM_ID = "PRG";
    private readonly ILogService _logSrv;
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;

    public ERPPRGService()
    {
        _logSrv = new LogService();
        _dbSrv = new DbService();
        _procSrv = new ProcessService();
    }
    public ERPPRGService(IDbService dbSrv)
    {
        _logSrv = new LogService();
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
    }
    public ERPPRGService(IDbService dbSrv, ILogService logSrv)
    {
        _logSrv = logSrv;
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
    }
    /// <summary>
    /// 退件ERP資料異動處置
    /// </summary>
    /// <param name="cocode">公司別</param>
    /// <param name="forminstid">單號</param>
    /// <param name="isToApply">是否退回申請人</param>
    public bool RecedeTransaction(PRGRecedeTXNModel model)
    {
        var sqlParams = new
        {
            COCODE = model.CoCode,
            REQ_SERINO = model.Forminstid,
        };
        try
        {
            using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString, model.CoCode))
            {
                ee.BeginTransaction();

                if (model.IsToApply) ee.Execute(" UPDATE DPU151 SET ASSET_YN = 'N' WHERE COCODE=:COCODE AND REQ_SERINO=:REQ_SERINO ", sqlParams);
                ee.Execute(String.Format(" UPDATE DPU151 SET STATUS = '{0}' , SIGN_EMPNO = NULL WHERE COCODE=:COCODE AND REQ_SERINO=:REQ_SERINO ", ERPStatus.Reject), sqlParams);
                ee.Execute(String.Format(" UPDATE DPU152 SET STATUS = '{0}' WHERE COCODE=:COCODE AND REQ_SERINO=:REQ_SERINO ", ERPStatus.Reject), sqlParams);

                ee.Commit();
            }
            return true;
        }
        catch (Exception ex)
        {
            _logSrv.Log(LogLevel.Warning, ex, string.Format("退件ERP資料異動處置失敗,{0}", JsonConvert.SerializeObject(model)));
        }
        return false;
    }
    /// <summary>
    /// 表單除刪除觸發
    /// </summary>
    /// <param name="taskID"></param>
    public override void AfterFormDelete(int taskID)
    {
        UpdateDPUStatus(taskID, ERPStatus.Reject);
    }
    /// <summary>
    /// 更新ERP資料表狀態
    /// </summary>
    /// <param name="model"></param>
    /// <param name="status">ERPStatus</param>
    public void UpdateDPUStatus(ERPPRG model, string status)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString, model.Cocode))
        {
            var sqlParams = new
            {
                status = status,
                cocode = model.Cocode,
                forminstid = model.FormInstID,
            };

            ee.BeginTransaction();

            ee.Execute("update DPU151 set STATUS =:status where cocode =:cocode and req_serino =:forminstid", sqlParams);
            ee.Execute("update DPU152 set STATUS =:status where cocode =:cocode and req_serino =:forminstid", sqlParams);

            ee.Commit();
        }
    }
    /// <summary>
    /// 更新ERP資料表狀態
    /// </summary>
    /// <param name="taskID">流程編號</param>
    /// <param name="status">ERPStatus</param>
    public void UpdateDPUStatus(int taskID, string status)
    {
        var formData = new ERPPRG();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMDBConnString))
        {
            var data = ee.Query<APP_EFORM_COMMON>("select * from TOPCO_BPM.dbo.APP_EFORM_COMMON where TaskID =@TaskID", new { TaskID = taskID });

            formData = new ERPPRG
            {
                Cocode = data.FirstOrDefault().Cocode,
                FormInstID = data.FirstOrDefault().FormInstID
            };
        }
        UpdateDPUStatus(formData, status);
    }
    /// <summary>
    /// 取得請購人
    /// </summary>
    /// <param name="master"></param>
    /// <returns></returns>
    public string GetAllUsersInStationR(DPU151 master)
    {
        return master.REQ_EMPNO;
    }
    /// <summary>
    /// 取得階層主管
    /// </summary>
    /// <param name="master"></param>
    /// <returns></returns>
    public string GetAllUsersInStationA(DPU151 master)
    {
        var bpChainId = GetBPChainID(master);
        return _procSrv.GetFoodChainAllUsersByCDept(formid: FORM_ID, bpChainId: bpChainId, cocode: master.COCODE, cDeptno: master.DOC_DEPTNO, applyEmpno: master.ADD_EMPNO);
    }
    /// <summary>
    /// 取得資產管理中心
    /// </summary>
    /// <param name="master"></param>
    /// <returns></returns>
    public string GetAllUsersInStationM(DPU151 master)
    {
        var isGetM = GetSetting(master.COCODE, "IS_TO_ASSET");

        if (isGetM == "Y") return GetSetting(master.COCODE, "ASSET_MEMBER");

        return string.Empty;
    }
    /// <summary>
    /// 取得資產審核主管
    /// </summary>
    /// <param name="master"></param>
    /// <returns></returns>
    public string GetAllUsersInStationS(DPU151 master)
    {
        return GetSetting(master.COCODE, "ASSET_ADMIN");
    }
    /// <summary>
    /// 取得高階主管
    /// </summary>
    /// <param name="master"></param>
    /// <returns></returns>
    public string GetAllUsersInStationC(DPU151 master)
    {
        var result = GetSetting(master.COCODE, "CEO");
        var isAppendUsers = false;

        if (!string.IsNullOrEmpty(result))
        {
            var chainId = GetBPChainID(master);
            //TODO 判斷方式後續再看其他公司別狀況做調整
            if (chainId != "WebERP1") result = string.Empty;
        }

        //TODO 寫死要改
        if (!isAppendUsers && master.COCODE == "A" && master.ADD_CAUSE == "A00") isAppendUsers = true;
        if (!isAppendUsers && master.PROJNO == "GROPU_PJ") isAppendUsers = true;

        if (isAppendUsers)
        {
            var appendUsers = GetSetting(master.COCODE, "COCHAIR");
            result += string.Format(";{0}", appendUsers);
            result = result.Replace(";;", ";");
        }

        return result;
    }
    /// <summary>
    /// 取得採購主管
    /// </summary>
    /// <param name="master"></param>
    /// <returns></returns>
    public string GetAllUsersInStationP(DPU151 master)
    {
        return GetSetting(master.COCODE, "PO_ADMIN");
    }
    public DPU151 GetMasterData(string cocode, string docType, string forminstid)
    {
        var sql = @"
            select d151.*,d23.projno||' '|| d23.projabbv as PROJ_NAME
            from dpu151 d151
            left join dcd023 d23 on d151.cocode = d23.cocode and d151.projno = d23.projno
            where d151.cocode=:cocode and d151.req_serino =:forminstid and d151.doc_type =:docType
        ";
        var sqlParams = new
        {
            cocode = cocode,
            formInstID = forminstid,
            docType = docType,
        };

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString, cocode))
        {
            var result = ee.Query<DPU151>(sql, sqlParams);

            if (result.Any()) return result.FirstOrDefault();
        }
        return new DPU151();
    }
    /// <summary>
    /// 取得指派採購人員選項資料
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public DataTable GetOptionsForStationE(string cocode)
    {
        var sql = @"
            Select m3.empno as value,m3.empnamec||'('||m3.empno||')' as text
            from dcd218 d
            inner join dcd003 m3 on m3.cocode = d.cocode and m3.empno = d.sign_empno
            where d.cocode=:cocode and d.src_type='POG' 
            order by d.sign_empno
        ";
        var sqlParams = new
        {
            cocode = cocode
        };
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString, cocode))
        {
            return ee.ExecuteDataTable(sql, sqlParams);
        }
    }
    /// <summary>
    /// 更新ERP採購人員
    /// </summary>
    /// <param name="model"></param>
    /// <returns></returns>
    public bool UpdateDPUSignEmpno(ERPPRG model)
    {
        var sql = "update DPU151 set sign_empno=:sign_empno, color_memo=:color_memo where cocode=:cocode and doc_no=:doc_no and doc_type=:doc_type";
        var sqlParams = new
        {
            cocode = model.Cocode,
            doc_no = model.FormInstID,
            doc_type = model.DocType,
            sign_empno = model.DestinationUserE,
            color_memo = model.FormInstID
        };

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString, model.Cocode))
        {
            return ee.Execute(sql, sqlParams) > 0;
        }
    }

    /// <summary>
    /// 依照資料取得對應的BPChainID
    /// </summary>
    /// <param name="master"></param>
    /// <returns></returns>
    string GetBPChainID(DPU151 master)
    {
        if (master.COCODE == "J21") return "WebERP3";

        if (master.AMT1 <= 10000) return "WebERP6";
        if (master.AMT1 <= 20000) return "WebERP5";
        if (master.AMT1 <= 30000) return "WebERP4";
        if (master.AMT1 <= 50000) return "WebERP3";

        if ((master.COCODE == "M" || master.COCODE == "I") && master.AMT1 > 50000) return "WebERP3";

        return "WebERP1";
    }
    /// <summary>
    /// 取得對應公司別的設定
    /// </summary>
    /// <param name="cocode"></param>
    /// <param name="type"></param>
    /// <returns></returns>
    string GetSetting(string cocode, string type, string resultColName = "property1")
    {
        var sql = string.Format("Select {0} from dcd092 where cocode=:cocode and key_type=:type", resultColName);
        var sqlParams = new
        {
            cocode = cocode,
            type = type,
        };
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString, cocode))
        {
            var result = Convert.ToString(ee.ExecuteScalar(sql, sqlParams));

            if (string.IsNullOrEmpty(result)) _logSrv.Log(LogLevel.Information, string.Format("查無設定檔(dcd092)資料：cocode={0},type={1}", cocode, type));

            return result;
        }
    }
}