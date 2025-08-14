using BPM.Client;
using System;
using System.Collections.Generic;
using System.Data;
using System.Dynamic;
using System.Linq;
using System.Web;
using Topco.DAL.Services.DB;
using Topco.Utility.Services;

/// <summary>
/// ProcessService 的摘要描述
/// </summary>
public class ProcessService
{
    private readonly IDbService _dbSrv;
    private readonly ILogService _logSrv;
    private readonly BPMService _bpm;
    private readonly SharedService _sharedSrv;
    private Dictionary<string, IEnumerable<BPFoodChain>> FoodChainDic = new Dictionary<string, IEnumerable<BPFoodChain>>();
    private Dictionary<string, string> CustomizedBPChainDic = new Dictionary<string, string>();
    private Dictionary<string, BPChain> BPChainDic = new Dictionary<string, BPChain>();
    private Dictionary<string, IEnumerable<string>> BPRoleUsersDic = new Dictionary<string, IEnumerable<string>>();
    private Dictionary<string, List<string>> FoodChainPureAllUsersDic = new Dictionary<string, List<string>>();
    private Dictionary<string, BPCustomizedApproval> BPCustomizedApprovalDic = new Dictionary<string, BPCustomizedApproval>();
    public ProcessService()
    {
        _dbSrv = new DbService();
        _logSrv = new LogService();
        _bpm = new BPMService();
        _sharedSrv = new SharedService();
    }

    #region 腳色相關
    /// <summary>
    /// 取得腳色成員工號
    /// </summary>
    /// <param name="roleId">腳色名稱</param>
    /// <returns></returns>
    public string GetBPRoleUser(string roleId)
    {
        return GetBPRoleUser("A", roleId);
    }
    /// <summary>
    /// 取得腳色成員工號
    /// </summary>
    /// <param name="cocode">公司別</param>
    /// <param name="roleId">腳色名稱</param>
    /// <returns></returns>
    public string GetBPRoleUser(string cocode, string roleId)
    {
        return GetBPRoleUsers(cocode, roleId).FirstOrDefault();
    }
    /// <summary>
    /// 取得腳色成員工號
    /// </summary>
    /// <param name="cocode">公司別</param>
    /// <param name="roleId">腳色名稱</param>
    /// <returns></returns>
    public IEnumerable<string> GetBPRoleUsers(string cocode, string roleId)
    {
        var dicKey = string.Format("{0}-{1}", cocode, roleId);
        if (BPRoleUsersDic.ContainsKey(dicKey)) return BPRoleUsersDic[dicKey];

        var result = _bpm.GetBPRoleUser(cocode, roleId).Select(x => x.UserAccount);
        BPRoleUsersDic[dicKey] = result;
        return result;
    }
    /// <summary>
    /// 取得腳色成員工號
    /// </summary>
    /// <param name="cocode">公司別</param>
    /// <param name="deptno">部門代號</param>
    /// <param name="roleId">腳色名稱</param>
    /// <returns></returns>
    public string GetBPRoleUser(string cocode, string deptno, string roleId)
    {
        var _cocode = Convert.ToString(cocode);
        var _deptno = Convert.ToString(deptno);

        if (string.IsNullOrEmpty(_deptno)) return GetBPRoleUser(cocode, roleId);

        var gDeptno = string.Empty;
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var sql = "SELECT G_DEPTNO FROM DCD002$MASTER WHERE COCODE = :COCODE AND DEPTNO = :DEPTNO";
            var sqlParams = new
            {
                COCODE = cocode,
                DEPTNO = deptno
            };

            gDeptno = ee.ExecuteScalar<string>(sql, sqlParams);
        }

        if (string.IsNullOrEmpty(gDeptno)) return GetBPRoleUser(cocode, roleId);

        var empNo = string.Empty;
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.SYSDBConnString))
        {
            var sql = @"
                    SELECT TOP 1 MemberEmpNo FROM APP_BPROLE_CUSTOMIZED
                    WHERE CoCode = @CoCode
                        AND BPRoleID = @BPRoleID
                        AND LEFT(@G_DeptNoPrefix,2) = G_DeptNoPrefix
                        AND getdate() BETWEEN STARTDATE AND ENDDATE  
                    ORDER BY G_DeptNoPrefix DESC   
                ";
            var sqlParams = new
            {
                COCODE = cocode,
                BPRoleID = roleId,
                G_DeptNoPrefix = gDeptno
            };

            empNo = ee.ExecuteScalar<string>(sql, sqlParams);
        }

        if (string.IsNullOrEmpty(empNo)) return GetBPRoleUser(cocode, roleId);

        var leader = string.Empty;

        if (IsEmployeeQuit(_cocode, empNo, out leader)) return leader; //人員已離職, 轉直屬主管

        return empNo;
    }
    #endregion

    #region 會簽人員
    /// <summary>
    /// 取得下一位會簽人員工號
    /// </summary>
    /// <param name="cosigns"></param>
    /// <param name="applyUserId">申請人工號</param>
    /// <param name="currentUserId">當前簽核人工號</param>
    /// <returns></returns>
    public string GetBPCoSignNextUser(IEnumerable<APP_EFORM_COSIGN> cosigns, string applyUserId, string currentUserId)
    {
        var cocode = string.Empty;
        return GetBPCoSignNextUser(cosigns, applyUserId, currentUserId, out cocode);
    }
    /// <summary>
    /// 取得下一位會簽人員工號
    /// </summary>
    /// <param name="taskId">流程編號</param>
    /// <param name="applyUserId">申請人工號</param>
    /// <param name="currentUserId">當前簽核人工號</param>
    /// <returns></returns>
    public string GetBPCoSignNextUser(IEnumerable<APP_EFORM_COSIGN> cosigns, string applyUserId, string currentUserId, out string cocode)
    {
        if (!cosigns.Any())
        {
            cocode = string.Empty;
            return string.Empty;
        }
        //抓第一位簽核人員
        if (applyUserId == currentUserId)
        {
            cocode = cosigns.FirstOrDefault().CoCode;
            return cosigns.FirstOrDefault().CosignUser;
        }
        //繼續往後抓其他簽核人員
        var nextCosign = cosigns.SkipWhile(x => x.CosignUser != currentUserId).Skip(1).FirstOrDefault();

        if (nextCosign == null)
        {
            cocode = string.Empty;
            return string.Empty;
        }

        cocode = nextCosign.CoCode;
        return nextCosign.CosignUser;
    }
    /// <summary>
    /// 取得所有會簽人員
    /// </summary>
    /// <param name="cosigns"></param>
    /// <param name="IsCosignByAdd">是否依照當前順序簽核</param>
    /// <returns></returns>
    public string GetBPCoSignAllUsers(IEnumerable<APP_EFORM_COSIGN> cosigns, bool IsCosignByAdd = false)
    {
        if (cosigns == null || !cosigns.Any()) return string.Empty;

        if (IsCosignByAdd) return string.Join(";", cosigns.Where(x => !string.IsNullOrEmpty(x.CosignUser)).Select(x => x.CosignUser));

        #region 依照組織階層層級進行人員排序
        var whereEmpnos = string.Join(",", cosigns.Select(x => string.Format("'{0}'", x.CosignUser)));
        var sql = string.Format(@"
            with t as (
              select m3.empno, m3.empnamec, m3.cocode, m3.xdate || m3.xtime as xdatetime, m3.adm_rank, case when m3.estatus = '1' then decode(m3.dclass, '00', '99', m3.dclass) else decode(m3.dclass, '99', '99', m3.dclass) end as dclass, m3.dlevel,'M' as pid
              from dcd003$master m3 
              inner join groupmember gm on m3.cocode = gm.cocode and m3.empno = gm.empno
              where gm.empno in ({0}) and gm.quitdate is null
              union
              select empno, empnamec, cocode, xdate || xtime as xdatetime, adm_rank, case when estatus = '1' then decode(dclass, '00', '99', dclass) else decode(dclass, '99', '99', dclass) end as dclass, dlevel,null as pid
              from dcd003$master m3
              where quitdate is null and length(empno) > 0 and instr('1,2',estatus) > 0 and empno in ({0})
            ),a as (
              select empno,empnamec,cocode,xdatetime,adm_rank,dclass,dlevel
              ,ROW_NUMBER() OVER (PARTITION BY empno ORDER BY pid,xdatetime,adm_rank DESC, dclass ASC, dlevel ASC) as rid,pid
              from t
            )
            select empno as CosignUser,empnamec as CosignUserName,cocode as CoCode
            from a
            where rid = 1
            order by adm_rank DESC, dclass ASC, dlevel ASC,empno desc
        ", whereEmpnos);
        #endregion

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var data = ee.Query<APP_EFORM_COSIGN>(sql);
            return string.Join(";", data.Select(x => x.CosignUser));
        }
    }
    public string GetBPCoSignAllUsers(IEnumerable<APP_EFORM_COSIGN> cosigns, bool? IsCosignByAdd)
    {
        return GetBPCoSignAllUsers(cosigns, IsCosignByAdd.HasValue ? IsCosignByAdd.Value : false);
    }
    /// <summary>
    /// 依照組織階層層級進行人員排序
    /// </summary>
    /// <param name="empnos">工號分號隔開</param>
    /// <returns></returns>
    public string SortByBP(string empnos)
    {
        var sign = ';';

        if (!empnos.Contains(sign)) return empnos;

        var data = empnos.Split(sign).Select(empno => new APP_EFORM_COSIGN
        {
            CosignUser = empno
        });

        return GetBPCoSignAllUsers(data);
    }
    #endregion

    #region 階層主管
    /// <summary>
    /// 取得當前狀態的下一位簽核人員
    /// </summary>
    /// <param name="formid"></param>
    /// <param name="cocode"></param>
    /// <param name="bpChainId"></param>
    /// <param name="initialUserId"></param>
    /// <param name="currentUserId"></param>
    /// <param name="appendUserId"></param>
    /// <returns></returns>
    public string GetFoodChainNextUser(string formid, string cocode, string bpChainId, string initialDeptno, string initialUserId, string currentUserId, string appendUserId = "")
    {
        var users = GetFoodChainAllUsers(
           formid: formid,
           cocode: cocode,
           bpChainId: bpChainId,
           initialDeptno: initialDeptno,
           initialUserId: initialUserId,
           appendUserId: appendUserId
        );
        return GetNextUserId(users, initialUserId, currentUserId);
    }
    /// <summary>
    /// 依照成本中心取得簽核流程資料(WebERP)
    /// </summary>
    /// <param name="formid">ex:RPG</param>
    /// <param name="bpChainId"></param>
    /// <param name="cocode">公司別</param>
    /// <param name="cDeptno">成本中心</param>
    /// <param name="applyEmpno">表單申請人工號</param>
    /// <returns></returns>
    public string GetFoodChainAllUsersByCDept(string formid, string bpChainId, string cocode, string cDeptno, string applyEmpno = "")
    {
        var initialUserId = GetLeader(cocode, cDeptno);
        var initialDeptno = GetDeptno(cocode, initialUserId);
        var users = GetFoodChainAllUsers(formid: formid, cocode: cocode, bpChainId: bpChainId, initialDeptno: initialDeptno, initialUserId: initialUserId, modeType: FoodChainModeType.WebERP);

        //當成本中心主管自己簽核，然後簽核人員只有自己時，往上再加簽一層
        if (!string.IsNullOrEmpty(applyEmpno) && users == applyEmpno)
        {
            var appendUser = GetLeaderFromEmployee(cocode, applyEmpno);
            users = string.Join(";", new List<string> { users, appendUser });
        }

        return _sharedSrv.ToCorrectUserId(users);
    }
    /// <summary>
    /// 取得該申請人簽核流程資料
    /// </summary>
    /// <param name="formid"></param>
    /// <param name="cocode"></param>
    /// <param name="bpChainId"></param>
    /// <param name="initialUserId"></param>
    /// <param name="appendUserId"></param>
    /// <returns></returns>
    public string GetFoodChainAllUsers(string formid, string cocode, string bpChainId, string initialDeptno, string initialUserId, string appendUserId = "", FoodChainModeType modeType = FoodChainModeType.eForm)
    {
        var foodChnDeptno = GetMatchDeptnoFromFoodChhn(cocode: cocode, empno: initialUserId, deptno: initialDeptno, modeType: modeType);

        if (foodChnDeptno != initialDeptno)
        {
            _logSrv.Log(LogLevel.Information, string.Format("【Flow】該員({0})部門代號({1})抓不到組織架構資料，改用部門代號({2})進行簽核(表單代碼:{3}, 公司別:{4},簽核層級:{5})",
                initialUserId, initialDeptno, foodChnDeptno, formid, cocode, bpChainId));
            initialDeptno = foodChnDeptno;
        }

        var users = GetFoodChainPureAllUsers(
            formid: formid,
            cocode: cocode,
            bpChainId: bpChainId,
            initialDeptno: initialDeptno,
            initialUserId: initialUserId,
            appendUserId: appendUserId,
            modeType: modeType
        );
        var result = users.Select(x => x).ToList();
        var custApproval = GetBPCustomizedApproval(cocode: cocode, deptno: initialDeptno, userId: initialUserId, formId: formid);

        if (custApproval != null)
        {
            foreach (var user in users)
            {
                #region 插入人員處理
                // >> 插入人員之簽核完畢後要走正常流程
                var insetAfterUser = Convert.ToString(custApproval.AppendPreUser ?? "").Trim();
                var insetUsers = Convert.ToString(custApproval.AppendUsers ?? "").Trim();
                if (!string.IsNullOrEmpty(insetAfterUser) && !string.IsNullOrEmpty(insetUsers))
                {
                    var insertIndex = result.IndexOf(insetAfterUser) + 1;
                    if (insertIndex >= 0 && !result.Contains(insetUsers)) result.InsertRange(insertIndex, insetUsers.Split(';').Where(x => !string.IsNullOrEmpty(x)));
                }
                #endregion

                #region 附加人員處理
                // >> 附加人員之簽核完畢後要走正常流程, 有問題!
                // AppendUsers可能不在原本簽核路徑當中.
                var appendPreUser = Convert.ToString(custApproval.InsetAfterUser ?? "").Trim();
                var appendUsers = Convert.ToString(custApproval.InsetUsers ?? "").Trim();
                if (!string.IsNullOrEmpty(appendPreUser) && !string.IsNullOrEmpty(appendUsers))
                {
                    var appendIndex = result.IndexOf(appendPreUser);
                    if (appendIndex >= 0 && !result.Contains(appendUsers)) result.InsertRange(appendIndex, appendUsers.Split(';').Where(x => !string.IsNullOrEmpty(x)));
                }
                #endregion

                #region 排除人員處理
                var excludeUsers = Convert.ToString(custApproval.ExcludeUsers ?? "").Trim();
                if (!string.IsNullOrEmpty(excludeUsers))
                {
                    var exUsers = excludeUsers.Split(';').Where(x => !string.IsNullOrEmpty(x)).ToList();
                    foreach (var exUser in exUsers)
                    {
                        result.Remove(exUser);
                    }
                }
                #endregion
            }
        }

        if (result.FirstOrDefault() == initialUserId) result.RemoveAt(0);

        return string.Join(";", result).Replace("FAKESUPERVISOR", "");
    }
    /// <summary>
    /// 單純只抓出正常或客製的簽核流程資料(無客製流程人員增減設定處理)
    /// </summary>
    /// <param name="formid"></param>
    /// <param name="cocode"></param>
    /// <param name="bpChainId"></param>
    /// <param name="initialUserId"></param>
    /// <param name="appendUserId"></param>
    /// <returns></returns>
    private List<string> GetFoodChainPureAllUsers(string formid, string cocode, string bpChainId, string initialDeptno, string initialUserId, string appendUserId = "", FoodChainModeType modeType = FoodChainModeType.eForm)
    {
        var dicKey = string.Format("{0}-{1}-{2}-{3}-{4}-{5}-{6}", formid, cocode, bpChainId, initialDeptno, initialUserId, appendUserId, modeType);
        if (FoodChainPureAllUsersDic.ContainsKey(dicKey)) return FoodChainPureAllUsersDic[dicKey];

        var currentUserId = initialUserId;
        var custApproval = GetBPCustomizedApproval(cocode: cocode, deptno: initialDeptno, userId: currentUserId, formId: formid);
        var result = new List<string>();

        if (custApproval != null && !string.IsNullOrEmpty(custApproval.CustomizedApprovalPath))
        {
            result = custApproval.CustomizedApprovalPath.Split(';').Where(uid => !string.IsNullOrEmpty(uid)).ToList();
            FoodChainPureAllUsersDic.Add(dicKey, result);
            return result;
        }

        var nextUser = string.Empty;
        var counter = 1;
        var maxCount = 20;

        do
        {
            currentUserId = nextUser = GetFoodChainPureNextUser(
                formid: formid,
                cocode: cocode,
                bpChainId: bpChainId,
                initialDeptno: initialDeptno,
                initialUserId: initialUserId,
                currentUserId: currentUserId,
                appendUserId: appendUserId,
                modeType: modeType
            );

            if (!string.IsNullOrEmpty(nextUser)) result.Add(nextUser);

            counter++;

        } while (!string.IsNullOrEmpty(nextUser) && counter < maxCount);

        if (string.IsNullOrEmpty(appendUserId))
        {
            FoodChainPureAllUsersDic.Add(dicKey, result);
            return result;
        }

        if (result.Any(x => x == appendUserId)) result.Remove(appendUserId);

        result.Add(appendUserId);

        FoodChainPureAllUsersDic.Add(dicKey, result);
        return result;
    }
    /// <summary>
    /// 單純只抓出正常簽核的流程資料
    /// </summary>
    /// <param name="formid"></param>
    /// <param name="cocode"></param>
    /// <param name="bpChainId"></param>
    /// <param name="initialUserId"></param>
    /// <param name="currentUserId"></param>
    /// <param name="appendUserId"></param>
    /// <param name="modeType">流程模式</param>
    /// <returns></returns>
    private string GetFoodChainPureNextUser(string formid, string cocode, string bpChainId, string initialDeptno, string initialUserId, string currentUserId, string appendUserId = "", FoodChainModeType modeType = FoodChainModeType.eForm)
    {
        var returnValue = string.Empty;

        //依據公司別與發起人取得FoodChain
        var foodchnList = GetFoodChain(cocode, userId: initialUserId, deptno: initialDeptno, modeType: modeType);
        var initfoodchn = foodchnList.FirstOrDefault();

        #region 取得客制的BPChain.HandleType
        if (initfoodchn != null)
        {
            var useBPChainID = GetCustomizedBPChain(cocode, formid, initfoodchn.DEPTNO, initialUserId, bpChainId);
            bpChainId = string.IsNullOrEmpty(useBPChainID) ? bpChainId : useBPChainID;
        }
        #endregion

        BPFoodChain foodchn = null;
        List<BPFoodChain> foodchnList_New = null;
        var bpchain = GetBPChainFromSQL(cocode, bpChainId, modeType);
        var handleType = (BPChainHandleType)(int.Parse(bpchain.HandleType));
        var HaveGroupChain = false; //20210304 by barbara: 判斷FoodChain是否有集董(false:FoodChain無集董,true:FoodChain有集董)
        var groupChairman = GetBPRoleUsers(cocode, "GroupChairman");
        var masterChairman = GetBPRoleUsers("A", "Chairman");
        var chairman = GetBPRoleUsers(cocode, "Chairman");

        //簽核控制型態
        switch (handleType)
        {
            #region 控制型態:目標部門層級
            case BPChainHandleType.TargetDeptType:     //往上到達的部門類別(群、處、部)
                foodchn = GetNextSpecies(cocode: cocode, initialDeptno: initialDeptno, initialUserId: initialUserId, currentUserId: currentUserId, modeType: modeType);
                if (foodchn == null)
                {
                    returnValue = string.Empty;
                    break;
                }

                //取得目前人員的主管的部門層級.
                //意味: 最後取得的NextUser會是BPChain中所定義的部門層級的最高人員.
                var suDeptLevel = GetDeptLevel(cocode, foodchn.SUDEPT);
                if (suDeptLevel >= int.Parse(bpchain.TargetDeptType))
                {
                    //目前人員的主管部門層級值>=BPChain所定義的要到達的部門層級值
                    //意味: 目前人員的主管層級還在BPChain所定義的要到達的部門層級的範圍內.
                    returnValue = _sharedSrv.ToCorrectUserId(foodchn.SUPERVISOR);
                    //isKeepedInChain = true;         //設定isKeepedInChain屬性值
                    break;
                }

                //當發起人即等於或高於所定義的BPChain部門層級時,直接取得FoodChn中高他一階的人員.
                if (initialUserId == currentUserId)
                {
                    returnValue = ReplaceEmpNoSymbols(foodchn.SUPERVISOR);
                    //isKeepedInChain = true;     //設定isKeepedInChain屬性值
                    break;
                }

                returnValue = "";
                break;
            #endregion

            #region 控制型態:往上簽核部門層級數
            case BPChainHandleType.UpperDeptLevel:         //往上到達的部門層數(1、2、3)
                                                           //BPChain 以往上層級為控制型態.
                                                           //比較發起人第一層主管的層級差異數.
                foodchn = GetNextSpecies(cocode: cocode, initialDeptno: initialDeptno, initialUserId: initialUserId, currentUserId: currentUserId, modeType: modeType);

                if (foodchnList.Any())
                {
                    //1.先取得第一個發起人的主管的部門層級
                    //發起人的主管的部門層級(按理, 最低層的主管是部)
                    var initDeptLevel = GetDeptLevel(cocode, foodchnList.FirstOrDefault().SUDEPT);

                    //目前人員的主管部門層級
                    var currDeptLevel = GetDeptLevel(cocode, foodchn.SUDEPT);

                    //2.判斷發起人主管的部門層級與目前人員的部門層級共差幾級
                    if ((initDeptLevel - currDeptLevel) <= bpchain.UpperDeptLevel)
                    {
                        returnValue = _sharedSrv.ToCorrectUserId(foodchn.SUPERVISOR);
                        //isKeepedInChain = true;
                        break;
                    }
                }

                returnValue = "";
                //isKeepedInChain = false;     //設定isKeepedInChain屬性值
                break;
            #endregion

            #region 控制型態: 目標人員
            case BPChainHandleType.TargetUser:        //往上值到某人.(這種用法通常只有最頂層有用)
                                                      //BPChain 以目標User為控制型態.
                                                      //這種型態在FoodChn的架構下, 應該只能設定為CEO(最頂端的人)
                foodchn = GetNextSpecies(cocode: cocode, initialDeptno: initialDeptno, initialUserId: initialUserId, currentUserId: currentUserId, modeType: modeType);
                var supervisor = _sharedSrv.ToCorrectUserId(foodchn.SUPERVISOR);
                if (supervisor != bpchain.TargetUser)
                {
                    returnValue = supervisor;
                    //isKeepedInChain = true;
                    break;
                }
                returnValue = "";
                //isKeepedInChain = false;     //設定isKeepedInChain屬性值
                break;
            #endregion

            #region 控制型態: 目標管理層級
            case BPChainHandleType.TargetRankType:            //設定到哪個管理層級.

                var hasGroupChairmanInFoodChn = foodchnList.Any(x => groupChairman.Contains(x.SUPERVISOR));
                foodchn = GetNextSpecies(cocode: cocode, initialDeptno: initialDeptno, initialUserId: initialUserId, currentUserId: currentUserId, modeType: modeType);//設定要簽核到哪個職級.
                if (!hasGroupChairmanInFoodChn && !string.IsNullOrEmpty(appendUserId)
                    && chairman.Contains(appendUserId) && !groupChairman.Contains(currentUserId)) //20210304 by barbara: 若人事架構最高主管為集董且指定加簽人員(AppendUser)為該公司董事長,則將該公司董事長提至集董前面簽核
                {
                    HaveGroupChain = true;
                    foodchnList_New = GetFoodChain(cocode, supervisor: appendUserId, deptno: initialDeptno, modeType: modeType).ToList();
                    foodchnList = BPFoodChainAdd(foodchnList.ToList(), foodchnList_New);
                    foodchn = GetNextSpecies(cocode: cocode, initialDeptno: initialDeptno, initialUserId: initialUserId, currentUserId: currentUserId, foodChainArray: foodchnList, modeType: modeType);
                }

                if (foodchn == null || foodchnList == null)
                {
                    break;
                }

                //兩者同一人，不管上一層主管SURANK是否到達TargetRank，都需要上一層主管進行簽核
                if (initialUserId.Equals(currentUserId))
                {
                    //傳回上一層主管
                    returnValue = _sharedSrv.ToCorrectUserId(foodchn.SUPERVISOR);
                    break;
                }

                if (!hasGroupChairmanInFoodChn && !string.IsNullOrEmpty(appendUserId) && chairman.Contains(appendUserId)) //20210304 by barbara: 若人事架構最高主管為集董且指定加簽人員(AppendUser)為該公司董事長,則將該公司董事長提至集董前面簽核
                {
                    returnValue = _sharedSrv.ToCorrectUserId(foodchn.SUPERVISOR);
                    break;
                }

                #region 取得當前currentFoodchn
                var currentFoodchn = foodchnList.FirstOrDefault(bpfc => currentUserId.Equals(_sharedSrv.ToCorrectUserId(bpfc.SUPERVISOR)));
                if (currentFoodchn == null)
                {
                    returnValue = string.Empty;
                    break;
                }
                var currentUseridRank = currentFoodchn.SURANK;
                #endregion

                #region 下一位使用者簽核層級未達，目前使用者亦未滿足條件
                if (int.Parse(foodchn.SURANK) > int.Parse(bpchain.TargetRankType)
                    && int.Parse(currentUseridRank) > int.Parse(bpchain.TargetRankType))
                {
                    //回傳currentUser的主管
                    returnValue = _sharedSrv.ToCorrectUserId(foodchn.SUPERVISOR);
                    break;
                }
                #endregion

                #region 目前使用者亦未滿足條件
                if ((int.Parse(foodchn.ADM_RANK) > int.Parse(bpchain.TargetRankType)
                    && int.Parse(foodchn.SURANK) >= int.Parse(bpchain.TargetRankType))
                    && int.Parse(currentUseridRank) > int.Parse(bpchain.TargetRankType))
                {
                    //回傳currentUser的主管
                    returnValue = _sharedSrv.ToCorrectUserId(foodchn.SUPERVISOR);
                    break;
                }
                #endregion

                #region 相鄰兩個層級相同, 且等於應簽層級
                if ((int.Parse(foodchn.ADM_RANK) > int.Parse(bpchain.TargetRankType)
                    && int.Parse(foodchn.SURANK) == int.Parse(bpchain.TargetRankType))
                    && int.Parse(currentUseridRank) == int.Parse(bpchain.TargetRankType))
                {
                    //回傳currentUser的主管
                    returnValue = _sharedSrv.ToCorrectUserId(foodchn.SUPERVISOR);
                    break;
                }
                #endregion

                #region 下一個使用者大於條件，目前使用者小於條件
                if (int.Parse(foodchn.SURANK) < int.Parse(bpchain.TargetRankType)
                    && int.Parse(currentUseridRank) > int.Parse(bpchain.TargetRankType))
                {
                    ////回傳currentUser的主管
                    returnValue = _sharedSrv.ToCorrectUserId(foodchn.SUPERVISOR);
                    break;
                }
                #endregion

                #region 當前簽核人的階層與下一位簽核者同層級時
                if (int.Parse(foodchn.SURANK) == int.Parse(currentUseridRank)
                            && int.Parse(foodchn.ADM_RANK) == int.Parse(currentFoodchn.ADM_RANK))
                {
                    ////回傳currentUser的主管
                    returnValue = _sharedSrv.ToCorrectUserId(foodchn.SUPERVISOR);

                    if (int.Parse(currentUseridRank) < int.Parse(bpchain.TargetRankType)) returnValue = string.Empty;//上一位是層級不夠而簽到時，不用再繼續簽核同層級人員

                    break;
                }
                #endregion

                returnValue = string.Empty;
                break;
            #endregion

            #region 控制型態: 往上簽核管理層級數
            case BPChainHandleType.UpperRankLevel:
                //設定要往上簽幾個人
                //1.先取得發起人主管的ADM_RANK
                foodchnList = GetFoodChain(cocode, userId: initialUserId, deptno: initialDeptno, modeType: modeType);
                foodchn = GetNextSpecies(cocode: cocode, initialDeptno: initialDeptno, initialUserId: initialUserId, currentUserId: currentUserId, modeType: modeType);

                if (foodchn == null)
                {
                    returnValue = "";
                    //isKeepedInChain = false;     //設定isKeepedInChain屬性值
                    break;
                }

                //發起人的主管的部門層級
                var ranklevel_i = int.Parse(foodchnList.FirstOrDefault().SURANK);
                //目前人員部門層級
                var ranklevel_c = int.Parse(foodchn.SURANK);

                //2.判斷發起人的主管的部門層級與目前人員的部門層級共差幾級
                //目前我們實際ADM_Rank 6級以下直接跳到9級, 所以應用時要注意.

                if (int.TryParse(foodchnList.FirstOrDefault().SURANK, out ranklevel_i) && int.TryParse(foodchn.SURANK, out ranklevel_c)
                    && (ranklevel_i - ranklevel_c) <= bpchain.UpperRankLevel)
                {
                    returnValue = _sharedSrv.ToCorrectUserId(foodchn.SUPERVISOR);
                    //isKeepedInChain = true;
                    break;
                }
                break;
            #endregion

            #region 控制型態: 往上簽核人數.
            case BPChainHandleType.UpperPeopleCount://設定往上簽幾個人.

                foodchnList = GetFoodChain(cocode, userId: initialUserId, deptno: initialDeptno, modeType: modeType);
                foodchn = GetNextSpecies(cocode, initialDeptno, initialUserId, currentUserId, modeType: modeType);

                if (!foodchnList.Any())
                {
                    returnValue = "";
                    break;
                }

                var foodchnArr = foodchnList.ToArray();
                for (int uppercount_i = 0; uppercount_i < foodchnArr.Length; uppercount_i++)
                {
                    if (ReplaceEmpNoSymbols(foodchnArr[uppercount_i].SUPERVISOR) == currentUserId
                        && foodchnArr[uppercount_i].XLEVEL < bpchain.UpperPeopleCount
                        && uppercount_i < foodchnArr.Length - 1)
                    {
                        returnValue = ReplaceEmpNoSymbols(foodchnArr[uppercount_i + 1].SUPERVISOR);
                        break;
                    }
                    else
                    {
                        //當發起人即等於或高於所定義的BPChain部門層級時,直接取得FoodChn中高他一階的人員.
                        if (initialUserId == currentUserId)
                        {
                            returnValue = ReplaceEmpNoSymbols(foodchn.SUPERVISOR);
                        }
                        else
                        {
                            returnValue = "";
                        }
                    }
                }
                break;
            #endregion

            #region 預設控制型態: 回傳空值
            default:
                returnValue = "";
                break;
                #endregion
        }

        returnValue = _sharedSrv.ToCorrectUserId(returnValue);

        // 加入判斷,當初"傳入" 的目前使用者等於下一個使用者時。
        // 就再往下取一個使用者
        if (returnValue == currentUserId)
        {
            returnValue = GetFoodChainPureNextUser(
               formid: formid,
               cocode: cocode,
               bpChainId: bpChainId,
               initialDeptno: initialDeptno,
               initialUserId: initialUserId,
               currentUserId: returnValue,
               modeType: modeType
            );
        }

        return returnValue;

    }
    /// <summary>
    /// 依照現行簽核架構抓取當前實際部門資料(因應組織異動情況)
    /// </summary>
    /// <param name="cocode">公司別</param>
    /// <param name="empno">工號</param>
    /// <param name="deptno">部門代號</param>
    /// <returns></returns>
    private string GetMatchDeptnoFromFoodChhn(string cocode, string empno, string deptno, FoodChainModeType modeType = FoodChainModeType.eForm)
    {
        var foodchn = GetFoodChain(cocode: cocode, userId: empno, modeType: modeType);
        var deptnos = foodchn.Select(x => x.DEPTNO).Distinct();

        if (deptnos.Any(x => x == deptno)) return deptno;

        return deptnos.FirstOrDefault();
    }
    /// <summary>
    /// 取得在簽核層級中，對應的BpChainId簽核人員工號
    /// </summary>
    /// <param name="cocode">公司別</param>
    /// <param name="bpChainId"></param>
    /// <param name="deptno">部門</param>
    /// <param name="empno">工號</param>
    /// <param name="modeType"></param>
    /// <returns></returns>
    public string GetFoodChainAllUsersInBpChainId(string cocode, string bpChainId, string deptno, string empno, FoodChainModeType modeType = FoodChainModeType.eForm)
    {
        var foodchnList = GetFoodChain(cocode, userId: empno, deptno: deptno, modeType: modeType);
        var bpchain = GetBPChainFromSQL(cocode, bpChainId, modeType);
        var matchList = foodchnList.Where(x => Convert.ToInt16(x.SURANK) == Convert.ToInt16(bpchain.TargetRankType));

        return string.Join(";", matchList.Select(x => x.SUPERVISOR));
    }
    #endregion

    /// <summary>
    /// 是否為離職人員
    /// </summary>
    /// <param name="cocode">公司別</param>
    /// <param name="empno">工號</param>
    /// <param name="leader">離職人直屬主管</param>
    /// <returns></returns>
    public bool IsEmployeeQuit(string cocode, string empno, out string leader)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var sql = @"
                    SELECT chn.supervisor
                    FROM DCD003$MASTER  m3
                    inner join groupfoodchn chn on m3.cocode = chn.cocode and m3.empno = chn.empno
                    WHERE m3.Cocode = :Cocode AND m3.Empno = :Empno and chn.xlevel = 1
                    AND Decode(m3.quitdate, '', '29991231', m3.quitdate) < TO_CHAR(SYSDATE, 'yyyyMMdd')
                ";
            var sqlParams = new
            {
                Cocode = cocode,
                Empno = empno
            };

            var quitEmpLeader = ee.ExecuteScalar(sql, sqlParams);

            leader = Convert.ToString(quitEmpLeader);

            return !string.IsNullOrEmpty(leader);
        }
    }
    /// <summary>
    /// 取得客製流程簽核路徑
    /// </summary>
    /// <param name="cocode"></param>
    /// <param name="deptno"></param>
    /// <param name="userId"></param>
    /// <param name="formId"></param>
    /// <returns></returns>
    public BPCustomizedApproval GetBPCustomizedApproval(string cocode, string deptno, string userId, string formId)
    {
        var dicKey = string.Format("{0}-{1}-{2}-{3}", cocode, deptno, userId, formId);
        if (BPCustomizedApprovalDic.ContainsKey(dicKey)) return BPCustomizedApprovalDic[dicKey];

        var sql = @"
            with a as (
                select c.*,1 as 'lv' from TOPCO_SYS.dbo.APP_BPAPPROVAL_CUSTOMIZED c where CoCode=@CoCode and UserID=@UserID and eFormID=@eFormID
                union  
                select c.*,2 as 'lv' from TOPCO_SYS.dbo.APP_BPAPPROVAL_CUSTOMIZED c where CoCode=@CoCode and Deptno=@Deptno and eFormID=@eFormID
                union  
                select c.*,3 as 'lv' from TOPCO_SYS.dbo.APP_BPAPPROVAL_CUSTOMIZED c where CoCode=@CoCode and eFormID=@eFormID and ISNULL(UserID,'') = '' and ISNULL(Deptno,'') = ''
                union  
                select c.*,4 as 'lv' from TOPCO_SYS.dbo.APP_BPAPPROVAL_CUSTOMIZED c where CoCode=@CoCode and Deptno=@Deptno and UserID=@UserID and ISNULL(eFormID,'') = ''
                union  
                select c.*,5 as 'lv' from TOPCO_SYS.dbo.APP_BPAPPROVAL_CUSTOMIZED c where CoCode=@CoCode and Deptno=@Deptno and ISNULL(eFormID,'') = '' and ISNULL(UserID,'') = ''
                union  
                select c.*,6 as 'lv' from TOPCO_SYS.dbo.APP_BPAPPROVAL_CUSTOMIZED c where CoCode=@CoCode and ISNULL(eFormID,'') = '' and ISNULL(UserID,'') = '' and ISNULL(Deptno,'') = ''
            )
            select top(1)* from a order by lv
        ";
        var sqlParams = new
        {
            CoCode = cocode,
            eFormID = formId,
            UserID = userId,
            Deptno = deptno,
        };

        var path = string.Empty;
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.SYSDBConnString))
        {
            var result = ee.Query<BPCustomizedApproval>(sql, sqlParams).FirstOrDefault();
            BPCustomizedApprovalDic.Add(dicKey, result);
            return result;
        }
    }
    /// <summary>
    /// 依據流程表單取得共用表單資訊
    /// </summary>
    /// <param name="taskId"></param>
    /// <returns></returns>
    public EFormCommon GetFormInfo(int taskId)
    {
        EFormCommon result = null;
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = "select * from APP_EFORM_COMMON where TaskID = @TaskID";
            var sqlParams = new
            {
                TaskID = taskId
            };

            result = ee.Query<EFormCommon>(sql, sqlParams).FirstOrDefault();
        }

        if (result == null) return new EFormCommon();

        return result;
    }
    /// <summary>
    /// 依照人員資料順序取得下一位簽核人員
    /// </summary>
    /// <param name="users">人員資料(分號隔開)</param>
    /// <param name="applyUserId">申請人</param>
    /// <param name="currentUserId">當前簽核人員</param>
    /// <returns></returns>
    public static string GetNextUserId(string users, string applyUserId, string currentUserId)
    {
        if (string.IsNullOrEmpty(users)) return string.Empty;

        var userList = users.Split(';');

        if (applyUserId == currentUserId) return userList[0];

        var isNext = false;
        foreach (var user in userList)
        {
            if (user == currentUserId)
            {
                isNext = true;
                continue;
            }

            if (isNext)
            {
                return user;
            }
        }

        return string.Empty;
    }
    /// <summary>
    /// 取得某員工GroupFoodChn(食物鏈)的上一個Species(物種)
    /// </summary>
    /// <param name="cocode">公司碼</param>
    /// <param name="initialUserId">食物鏈的最下層</param>
    /// <param name="currentUserId">食物鏈的第n層(往上)</param>
    /// <returns></returns>
    public BPFoodChain GetNextSpecies(string cocode, string initialDeptno, string initialUserId, string currentUserId, IEnumerable<BPFoodChain> foodChainArray = null, FoodChainModeType modeType = FoodChainModeType.eForm)
    {
        foodChainArray = foodChainArray ?? GetFoodChain(cocode, userId: initialUserId, deptno: initialDeptno, modeType: modeType);

        if (initialUserId == currentUserId) return foodChainArray.FirstOrDefault();

        return foodChainArray.SkipWhile(x => x.SUPERVISOR != currentUserId).Skip(1).FirstOrDefault();
    }
    /// <summary>
    /// 取得某員工GroupFoodChn(整串食物鏈)
    /// </summary>
    /// <param name="_cocode">公司碼</param>
    /// <param name="_userId">員工代碼</param>
    /// <returns></returns>
    public IEnumerable<BPFoodChain> GetFoodChain(string cocode, string userId = "", string deptno = "", string supervisor = "", FoodChainModeType modeType = FoodChainModeType.eForm)
    {
        var dicKey = string.Format("{0}-{1}-{2}-{3}-{4}", cocode, userId, deptno, supervisor, modeType);
        if (FoodChainDic.ContainsKey(dicKey)) return FoodChainDic[dicKey];

        IEnumerable<BPFoodChain> result = new List<BPFoodChain>();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            dynamic sqlParams = new ExpandoObject();
            var sql = "select * from GROUPFOODCHN where cocode = :cocode";
            sqlParams.cocode = cocode;

            if (!string.IsNullOrEmpty(userId))
            {
                sql += " and empno =:empno ";
                sqlParams.empno = userId;
            }

            if (!string.IsNullOrEmpty(deptno))
            {
                sql += " and deptno = :deptno ";
                sqlParams.deptno = deptno;
            }

            if (!string.IsNullOrEmpty(supervisor))
            {
                sql += " and supervisor =:supervisor ";
                sqlParams.supervisor = supervisor;
            }

            result = ee.Query<BPFoodChain>(sql, sqlParams); ;

            if (modeType == FoodChainModeType.WebERP)
            {
                //由於WebERP簽核架構都是抓取成本中心主管，但第一個又需要先簽成本中心主管本身，所以補上該主管相關簽核資訊
                sql = @"
                    select m3.empno||'FAKESUPERVISOR' as SUPERVISOR,m3.empnamec as SUNAME,m3.deptno as SUDEPT,m3.adm_rank as SURANK,m3.quitdate SUQUITDATE,m3.empno as SUGRP_EMPNO,
                    m3.cocode,m3.empno,m3.empnamec,m3.deptno,m3.dclass as DCLASS,-1 as XLEVEL,m3.adm_rank,m3.quitdate,m2.deptnamec,m2.deptabbv,m3.g_deptno,m3.empno as GRP_EMPNO
                    from dcd003$master m3 
                    inner join dcd002$master m2 on m3.cocode = m2.cocode and m3.deptno = m2.deptno
                    where m3.cocode =:cocode and m3.empno =:empno
                ";
                IEnumerable<BPFoodChain> appendResult = ee.Query<BPFoodChain>(sql, sqlParams);
                result = result.Concat(appendResult.Select(x => new BPFoodChain
                {
                    SUPERVISOR = _sharedSrv.ToCorrectUserId(x.SUPERVISOR),
                    SUNAME = x.SUNAME,
                    SUDEPT = x.SUDEPT,
                    SURANK = x.SURANK,
                    SUQUITDATE = x.SUQUITDATE,
                    SUGRP_EMPNO = x.SUGRP_EMPNO,
                    COCODE = x.COCODE,
                    EMPNO = x.EMPNO,
                    EMPNAMEC = x.EMPNAMEC,
                    DEPTNO = x.DEPTNO,
                    DCLASS = x.DCLASS,
                    XLEVEL = x.XLEVEL,
                    ADM_RANK = x.ADM_RANK,
                    QUITDATE = x.QUITDATE,
                    DEPTNAMEC = x.DEPTNAMEC,
                    DEPTABBV = x.DEPTABBV,
                    G_DEPTNO = x.G_DEPTNO,
                    GRP_EMPNO = x.GRP_EMPNO
                }));
            }

            result = result.GroupBy(x => x.SUPERVISOR).Select(g => g.OrderBy(x => x.SURANK).First()).OrderBy(x => x.XLEVEL);

            FoodChainDic.Add(dicKey, result);
            return result;
        }
    }
    /// <summary>
    /// 取得客制的BPChain
    /// </summary>
    /// <param name="cocode"></param>
    /// <param name="formid"></param>
    /// <param name="initDeptno"></param>
    /// <param name="initUserId"></param>
    /// <param name="oriBPChainID"></param>
    /// <returns></returns>
    public string GetCustomizedBPChain(string cocode, string formid, string initDeptno, string initUserId, string oriBPChainID)
    {
        var dicKey = string.Format("{0}-{1}-{2}-{3}-{4}", cocode, formid, initDeptno, initUserId, oriBPChainID);
        if (CustomizedBPChainDic.ContainsKey(dicKey)) return CustomizedBPChainDic[dicKey];

        var sql = @"
                WITH C as (
	                SELECT * FROM [TOPCO_SYS].[dbo].[APP_BPCHAIN_CUSTOMIZED] 
	                WHERE CoCode = @Cocode 
	                ANd BPChainID = @BPChainID 
                )
                SELECT UseBPChainID FROM ( 
	                SELECT * FROM C WHERE Empno = @Empno AND eFormID = @eFormID 
	                UNION 
	                SELECT * FROM C WHERE Empno = @Empno AND ISNULL(eFormID, '') = '' 
	                UNION  
	                SELECT * FROM C WHERE Deptno = @Deptno AND eFormID = @eFormID AND ISNULL(Empno, '') = '' 
	                UNION 
	                SELECT * FROM C WHERE Deptno = @Deptno AND ISNULL(eFormID, '') = ''  AND ISNULL(Empno, '') = '' 
	                UNION 
	                SELECT * FROM C WHERE eFormID = @eFormID AND ISNULL(Deptno, '') = '' AND ISNULL(Empno, '') = '' 
                ) TBL 
                WHERE CONVERT(varchar,getdate(),112) BETWEEN Convert(nvarchar(10), StartDateTime, 112) AND Convert(nvarchar(10), StopDateTime, 112) 
                ORDER BY eFormID DESC, Empno DESC 
            ";
        var sqlParams = new
        {
            Cocode = cocode,
            BPChainID = oriBPChainID,
            eFormID = formid,
            Deptno = initDeptno,
            Empno = initUserId,
        };
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.SYSDBConnString))
        {
            var result = ee.ExecuteScalar<string>(sql, sqlParams);
            CustomizedBPChainDic[dicKey] = result;
            return result;
        }
    }
    /// <summary>
    /// 集團化-取得母公司指定的BPChain定義物件(A公司)
    /// </summary>
    /// <param name="bpChainId">BPChain ID</param>
    /// <returns></returns>
    public BPChain GetBPChainFromSQL(string bpChainId)
    {
        return GetBPChainFromSQL("A", bpChainId);
    }
    /// <summary>
    /// 取得指定的BPChain定義物件
    /// </summary>
    /// <param name="cocode">公司碼</param>
    /// <param name="bpChainId">BPChain ID</param>
    /// <param name="modeType">流程模式</param>
    /// <returns></returns>
    public BPChain GetBPChainFromSQL(string cocode, string bpChainId, FoodChainModeType modeType = FoodChainModeType.eForm)
    {
        if (string.IsNullOrEmpty(cocode)) throw new Exception("公司別為空，無法抓取資料");

        var dicKey = string.Format("{0}-{1}-{2}", cocode, bpChainId, modeType);
        if (BPChainDic.ContainsKey(dicKey)) return BPChainDic[dicKey];

        var sql = "select * from APP_BPCHAIN where CoCode = @CoCode and CHARINDEX(@BPChainID,BPChainID) > 0 order by BPChainID ";
        var sqlParams = new
        {
            CoCode = cocode,
            BPChainID = bpChainId
        };
        var connStrEnum = ConnStringEnum.SYSDBConnString;

        if (modeType == FoodChainModeType.WebERP) connStrEnum = ConnStringEnum.EIPDBConnString;

        using (var ee = _dbSrv.CreateExecutionEngine(connStrEnum))
        {
            var data = ee.Query<BPChain>(sql, sqlParams);

            if (!data.Any()) _logSrv.Log(LogLevel.Warning, string.Format("查無對應APP_BPCHAIN設定： cocode={0},bpChainId={1},modeType={2}", cocode, bpChainId, modeType));

            if (data.Any(x => x.BPChainID == bpChainId)) return data.FirstOrDefault(x => x.BPChainID == bpChainId);

            var result = data.FirstOrDefault(x => x.BPChainID.StartsWith(bpChainId));
            BPChainDic[dicKey] = result;

            return result;
        }
    }
    /// <summary>
    /// 若下一位簽核人是母公司董事長，依照以下條件轉給集董
    /// 符合下列任一條件時：電子表單簽核流程，直接由集董審查，不經崇越董事長
    /// (1) 表單發起人部門符合（策略長室轄下）部門
    /// (2) 表單發起人部門符合（儲備訓練部）且（服務公司：生活，生技，樂活）
    /// </summary>
    public string ChangeToGChairman(string coCode, string applyEmpNo, string currentUserId, string bpchainNextUser, string masterChairman, string groupChairman)
    {
        var is00G00Emp = BizDCD.Is00G00Emp(applyEmpNo);

        if (currentUserId.Equals(groupChairman))
        {
            return string.Empty;
        }

        if (bpchainNextUser.Equals(masterChairman) && coCode.Equals("A") && is00G00Emp)
        {
            return groupChairman;
        }

        return bpchainNextUser;
    }
    public string GetLeader(string cocode, string deptno)
    {
        var sql = "select leader from DCD002$Master where cocode= :cocode and deptno= :deptno";
        var sqlParams = new
        {
            cocode = cocode,
            deptno = deptno,
        };
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var result = ee.ExecuteScalar(sql, sqlParams);

            return Convert.ToString(result);
        }
    }
    /// <summary>
    /// 取得人員的直屬主管
    /// </summary>
    /// <param name="coCode">公司別</param>
    /// <param name="empNo">工號</param>
    /// <returns>直屬主管</returns>
    public string GetLeaderFromEmployee(string coCode, string empNo)
    {
        var sql = "select leader from DCD003$Master where cocode= :cocode and empno= :empno";
        var sqlParams = new
        {
            cocode = coCode,
            empno = empNo,
        };
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var result = ee.ExecuteScalar(sql, sqlParams);

            return result != null ? result.ToString() : string.Empty;
        }
    }
    /// <summary>
    /// 20210304 by barbara:  舊FoodChain包含集董,並且另有appendUserId,所以組成新FoodChain,把集董放在最後簽核
    /// </summary>
    List<BPFoodChain> BPFoodChainAdd(List<BPFoodChain> soiurceList, List<BPFoodChain> addList)
    {
        var sourceCount = soiurceList.Count;
        var newLength = sourceCount + 1;
        var oldLength = sourceCount - 1;

        var result = new BPFoodChain[newLength];

        for (int i = 0; i < sourceCount - 1; i++)
            result[i] = soiurceList[i];

        result[newLength - 2] = addList[0];
        result[newLength - 2].COCODE = soiurceList[oldLength].COCODE;
        result[newLength - 2].EMPNO = soiurceList[oldLength].EMPNO;
        result[newLength - 2].EMPNAMEC = soiurceList[oldLength].EMPNAMEC;
        result[newLength - 2].DEPTNO = soiurceList[oldLength].DEPTNO;
        result[newLength - 2].DCLASS = soiurceList[oldLength].DCLASS;
        result[newLength - 2].XLEVEL = soiurceList[oldLength].XLEVEL;
        result[newLength - 2].ADM_RANK = soiurceList[oldLength].ADM_RANK;

        result[newLength - 1] = soiurceList[oldLength];
        result[newLength - 1].XLEVEL = soiurceList[oldLength].XLEVEL + 1;

        return result.ToList();
    }
    bool IsUserNotInFoodChain(IEnumerable<BPFoodChain> foodChnList, string currentUserId, string appendUserId, BPCustomizedApproval custApproval)
    {
        var returnValue = true;

        if (string.IsNullOrEmpty(appendUserId)) { return returnValue; }

        if (currentUserId == appendUserId) { return false; }

        //檢查GroupFoodChn
        if (foodChnList.Any(x => _sharedSrv.ToCorrectUserId(x.SUPERVISOR) == appendUserId && currentUserId == _sharedSrv.ToCorrectUserId(x.SUPERVISOR)))
        {
            returnValue = false;
        }

        //檢查自訂簽核路徑
        if (custApproval != null && custApproval.CustomizedApprovalPath.ToString().Contains(_sharedSrv.ToCorrectUserId(appendUserId))
            && custApproval.CustomizedApprovalPath.ToString().IndexOf(appendUserId) < custApproval.CustomizedApprovalPath.ToString().IndexOf(currentUserId))
        {
            returnValue = false;
        }

        return returnValue;
    }

    /// <summary>
    /// 是否為離職人員
    /// </summary>
    /// <param name="cocode">公司別</param>
    /// <param name="empno">工號</param>
    /// <returns></returns>
    public bool IsEmployeeQuit(string cocode, string empno)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var sql = @"
                    select cocode, empno, quitdate 
                    from dcd003$master 
                    where cocode=:cocode and empno=:empno and quitdate is not null
                ";
            var sqlParams = new
            {
                Cocode = cocode,
                Empno = empno
            };

            DataTable dtEmployeeQuit = ee.ExecuteDataTable(sql, sqlParams);
            //0-在職，>0-離職

            if (dtEmployeeQuit.Rows.Count > 0)
            {
                return true;// > 0 -離職
            }
            else
            {
                return false;//0-在職 
            }

            //return !string.IsNullOrEmpty(quitType1);
        }
    }
    int GetDeptLevel(string cocode, string deptno)
    {
        var sql = "select dept_level from DCD002$Master where cocode= :cocode and deptno= :deptno";
        var sqlParams = new
        {
            cocode = cocode,
            deptno = deptno,
        };
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var result = ee.ExecuteScalar(sql, sqlParams);
            var level = -1;

            if (result == null || int.TryParse(result.ToString(), out level)) return -1;

            return level;
        }
    }
    string GetDeptno(string cocode, string empno)
    {
        var sql = "select deptno from dcd003$master where cocode =:cocode and empno =:empno";
        var sqlParams = new
        {
            cocode = cocode,
            empno = empno,
        };
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var result = ee.ExecuteScalar(sql, sqlParams);

            return Convert.ToString(result);
        }
    }
    /// <summary>
    /// 將員工編號有特殊符號的做處理
    /// </summary>
    /// <param name="symbols">原本員工編號</param>
    /// <returns></returns>
    public string ReplaceEmpNoSymbols(string symbols)
    {
        var result = symbols.Replace('<', '0').Replace('>', '0').Replace('+', '0').Replace('^', '0').Replace('$', '0').Replace('?', '0').Replace('#', 'J').Replace('!', '2').Replace('_', '0');
        return result;
    }
}