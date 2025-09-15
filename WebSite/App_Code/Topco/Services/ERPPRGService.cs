using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using Topco.DAL;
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

    public void InsertSAPInbound(string taskID, ERPPRG model)
    {
        try
        {
            var dpu151 = new DPU151();
            var dtDPU152 = new DataTable();
            using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString, model.Cocode))
            {
                var sqlParams = new
                {
                    cocode = model.Cocode,
                    forminstid = model.FormInstID
                };

                dpu151 = ee.QueryFirst<DPU151>("select * from DPU151 where cocode =:cocode and req_serino =:forminstid", sqlParams);
                dtDPU152 = ee.ExecuteDataTable("select * from DPU152 where cocode =:cocode and req_serino =:forminstid", sqlParams);
            }

            if (dtDPU152 == null || dtDPU152.Rows.Count == 0) return;

            var sign_emp = GetEmpInfo(dpu151.COCODE, dpu151.SIGN_EMPNO);
            var check_emp = GetEmpInfo(dpu151.COCODE, dpu151.CHECK_EMPNO);
            var inv_emp = GetEmpInfo(dpu151.COCODE, dpu151.INV_EMPNO);
            var add_empno = GetEmpInfo(dpu151.COCODE, dpu151.ADD_EMPNO);
            var sapCocode = GetSAPcocode(dpu151.COCODE);
            var sapCurrs = GetSAPcurrs();
            var sapCurr = string.Empty;
            var guid = string.Empty;

            using (var ee = _dbSrv.CreateExecutionEngine("SAPConnString"))
            {
                ee.BeginTransaction();

                //庶務請購單表頭 ZMMT0002
                guid = ee.ExecuteScalar("SELECT FORMAT(SYSDATETIME(), 'yyyyMMddHHmmssfff') + RIGHT('000' + CAST(ABS(CHECKSUM(NEWID())) % 1000 AS VARCHAR), 3)").ToString();
                var _configSrv = new ConfigService();
                var paramZMMT0002 = new
                {
                    GUID = guid,
                    BSART = dpu151.REQ_TYPE,
                    BANFN_EXT = model.FormInstID,
                    BUKRS = sapCocode,
                    ZBPM_URL = string.Format("{0}/BPM/yzsoft/forms/Read.aspx?tid={1}", _configSrv.GetSetting("PreSiteURL"), taskID),
                    WERKS = "T100", //工廠 -> 崇越固定給T100即可
                    ZREQ_REASON = Convert.ToString(dtDPU152.Rows[0]["MEMO1"] ?? string.Empty)
                };
                ee.Execute("insert into ZMMT0002(GUID,BSART,BANFN_EXT,BUKRS,ZBPM_URL,WERKS,ZREQ_REASON) values(@GUID,@BSART,@BANFN_EXT,@BUKRS,@ZBPM_URL,@WERKS,@ZREQ_REASON)", paramZMMT0002);

                //庶務請購單項目 ZMMT0002A
                var seq = 0;
                var sb = new StringBuilder();
                sb.AppendLine("詳細規格規範如附件廠商報價單所示。");
                sb.AppendLine(string.Format("採購承辦人 : {0} 先生(小姐)   {1}#{2}", sign_emp.EMPNAMEC, sign_emp.TELEPHONE, sign_emp.EXT_NO));
                sb.AppendLine(string.Concat("送貨地址 : ", dpu151.CHECK_ADDR));
                sb.AppendLine(string.Format("監造驗收人 : {0} 先生(小姐)   {1}", check_emp.EMPNAMEC, check_emp.TELEPHONE));
                sb.AppendLine("備註 :");
                sb.AppendLine("1.逾期交貨，每逾一日應罰扣成交總價千分之一。");
                sb.AppendLine(string.Format("2.發票請寄   {0}    {1} 先生(小姐) 執收。", dpu151.INV_ADDR, inv_emp.EMPNAMEC));
                sb.AppendLine(string.Concat("電話 : ", inv_emp.TELEPHONE));
                sb.AppendLine("3.請款請檢附統一發票及現場要求之相關計價文件。");
                sb.AppendLine(string.Concat("備註說明 : ", dpu151.MEMO));
                sb.AppendLine(string.Concat("付款說明 : ", dpu151.PAYMT1));
                sb.AppendLine(dpu151.PAYMT2);
                sb.Append(dpu151.PAYMT3);
                var prj_memo = sb.ToString();
                sb.Clear();

                foreach (DataRow drDPU152 in dtDPU152.Rows)
                {
                    var bapre = Convert.ToDecimal(drDPU152["CURRPRICE1"]);
                    var epein = 1M;

                    sapCurrs.TryGetValue(Convert.ToString(drDPU152["CURR"] ?? string.Empty), out sapCurr);
                    if (sapCurr.Equals("TWD"))
                    {
                        //台幣單價有小數點的話，需搭配"價格單位"放大單價
                        var item = AdjustTWDPrice(bapre);
                        bapre = item.Item1;
                        epein = item.Item2;
                    }

                    var paramsZMMT0002A = new
                    {
                        GUID = guid,
                        BANFN_EXT = model.FormInstID,
                        BNFPO_EXT = ++seq,
                        TXZ01 = Convert.ToString(drDPU152["MEMO1"] ?? string.Empty),
                        IDNLF = Convert.ToString(drDPU152["ITEMNO"] ?? string.Empty),
                        ZSPEC = Convert.ToString(drDPU152["MEMO2"] ?? string.Empty),
                        MENGE = Convert.ToDecimal(drDPU152["QTY"]),
                        MEINS = Convert.ToString(drDPU152["EXUNIT"] ?? string.Empty),
                        BAPRE = bapre,
                        EPEIN = epein,
                        WAERS = sapCurr,
                        LIFNR = Convert.ToString(drDPU152["SUNO"] ?? string.Empty),
                        MATKL = dpu151.DEST,
                        EKGRP = "TA1", //碩益Justin:採購群組僅用來控管採購單權限，與成本分攤無關以庶務來說固定給TA1(資材處)即可
                        LFDAT = Convert.ToString(drDPU152["PD_DATE"] ?? string.Empty),
                        ZMARK = Convert.ToString(drDPU152["SUNO_MEMO"] ?? string.Empty),
                        ZDEC = prj_memo,
                        ZINV_ADDR = dpu151.INV_ADDR,
                        ZRECEIVER = inv_emp.EMPNAMEC,
                        ZDELIVERY_ADDR = dpu151.CHECK_ADDR,
                        ZINSPECTOR = check_emp.EMPNAMEC,
                        AFNAM = GetSAPempno(sign_emp.COCODE, sign_emp.EMPNO),
                        ZREQ_ID = GetSAPempno(add_empno.COCODE, add_empno.EMPNO),
                        KOSTL = GetSAPdeptno(dpu151.COCODE, dpu151.DOC_DEPTNO),
                        GSBER = sapCocode
                    };
                    ee.Execute(@"insert into ZMMT0002A(GUID,BANFN_EXT,BNFPO_EXT,TXZ01,IDNLF,ZSPEC,MENGE,MEINS,BAPRE,EPEIN,WAERS,LIFNR,MATKL,EKGRP,LFDAT,
ZMARK,ZDEC,ZINV_ADDR,ZRECEIVER,ZDELIVERY_ADDR,ZINSPECTOR,AFNAM,ZREQ_ID,KOSTL,GSBER)
values(@GUID,@BANFN_EXT,@BNFPO_EXT,@TXZ01,@IDNLF,@ZSPEC,@MENGE,@MEINS,@BAPRE,@EPEIN,@WAERS,@LIFNR,@MATKL,@EKGRP,@LFDAT,
@ZMARK,@ZDEC,@ZINV_ADDR,@ZRECEIVER,@ZDELIVERY_ADDR,@ZINSPECTOR,@AFNAM,@ZREQ_ID,@KOSTL,@GSBER)", paramsZMMT0002A);
                }

                ee.Commit();
            }

            using (var ee = _dbSrv.CreateExecutionEngine("SAPConnString"))
            {
                ee.BeginTransaction();

                //控制檔 Control_File
                var paramsControl_File = new
                {
                    SPEC_ID = "MM-002",
                    GUID = guid,
                    Sender = "BPM",
                    Receiver = "SAP",
                    Table_Name = "ZMMT0002",
                    Data_Count = 1M,
                    Table_Count = 2M
                };
                ee.Execute(@"insert into Control_File(SPEC_ID,GUID,Sender,Receiver,Table_Name,Data_Count,Table_Count,Sender_DateTime)
values(@SPEC_ID,@GUID,@Sender,@Receiver,@Table_Name,@Data_Count,@Table_Count,GETDATE())", paramsControl_File);

                paramsControl_File = new
                {
                    SPEC_ID = "MM-002",
                    GUID = guid,
                    Sender = "BPM",
                    Receiver = "SAP",
                    Table_Name = "ZMMT0002A",
                    Data_Count = Convert.ToDecimal(dtDPU152.Rows.Count),
                    Table_Count = 2M
                };
                ee.Execute(@"insert into Control_File(SPEC_ID,GUID,Sender,Receiver,Table_Name,Data_Count,Table_Count,Sender_DateTime)
values(@SPEC_ID,@GUID,@Sender,@Receiver,@Table_Name,@Data_Count,@Table_Count,GETDATE())", paramsControl_File);
                ee.Commit();
            }
        }
        catch (Exception ex)
        {
            _logSrv.Log(LogLevel.Warning, ex, "寫入SAP中間庫失敗");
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

    string GetSAPcocode(string cocode)
    {
        using (var ee = _dbSrv.CreateExecutionEngine("ERPDCConnString"))
        {
            var sql = string.Format(@"select SAPcocode from DCD001_S where cocode=@cocode");
            return ee.ExecuteScalar<string>(sql, new { cocode = cocode });
        }
    }

    Dictionary<string, string> GetSAPcurrs()
    {
        using (var ee = _dbSrv.CreateExecutionEngine("ERPDCConnString"))
        {
            var dic = new Dictionary<string, string>();
            var sql = string.Format(@"select curr,SAPcurr from DCD301_S");
            var dt = ee.ExecuteDataTable(sql);
            foreach (DataRow dr in dt.Rows) dic[dr["curr"].ToString()] = dr["SAPcurr"].ToString();
            return dic;
        }
    }

    string GetSAPdeptno(string cocode, string deptno)
    {
        using (var ee = _dbSrv.CreateExecutionEngine("ERPDCConnString"))
        {
            var sql = string.Format(@"select c_deptno from DCD002_S where cocode=@cocode and deptno=@deptno");
            return ee.ExecuteScalar<string>(sql, new { cocode = cocode, deptno = deptno });
        }
    }

    string GetSAPempno(string cocode, string empno)
    {
        using (var ee = _dbSrv.CreateExecutionEngine("ERPDCConnString"))
        {
            var sql = string.Format(@"select SAPempno from DCD003_S where cocode=@cocode and empno=@empno");
            return ee.ExecuteScalar<string>(sql, new { cocode = cocode, empno = empno });
        }
    }

    EmpInfoModel GetEmpInfo(string cocode, string empno)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString, cocode: cocode))
        {
            var sql = string.Format(@"
                select a.*,b.deptnamec,b.deptnamee,d.telephone,c.CURR as LOCAL_CURRENCY
                from DCD003 a 
                left join DCD002 b on a.COCODE = b.COCODE and a.DEPTNO = b.DEPTNO
                left join DHR008 d on a.cocode = d.cocode and d.location = a.location
                left join DCD001 c on a.COCODE=c.COCODE
                where a.COCODE=:COCODE and a.EMPNO=:EMPNO");
            return ee.QueryFirst<EmpInfoModel>(sql, new { COCODE = cocode, EMPNO = empno });
        }
    }
    Tuple<decimal, decimal> AdjustTWDPrice(decimal originalAmount)
    {
        var magnification = 1;
        var adjustedAmount = originalAmount;

        while (adjustedAmount % 1 != 0)
        {
            magnification *= 10;
            adjustedAmount = originalAmount * magnification;
        }

        return new Tuple<decimal, decimal>(adjustedAmount, magnification);
    }
}