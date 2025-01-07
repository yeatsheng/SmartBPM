using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using Topco.DAL.Services.DB;
using Topco.Utility.Service.Authentication;
//using System.Configuration;
//using Newtonsoft.Json;
//using Topco.DAL.Services.Encrypt;
using System.Text;
//using Topco.Utility.Services;
using System.Configuration;
using System.Net.Mail;
using Topco.Utility.Services;
using System.Threading;
using System.Windows.Forms;

/// <summary>
/// FRM094Service 的摘要描述
/// </summary>
public class FRM094Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private readonly ILogService _logSrv;
    private const string FORM_ID = "094";
    private const string SMTP_SERVER = "smtp.topco-global.com";

    public FRM094Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
        _logSrv = new LogService();
    }
    /// <summary>
    /// 取得所有會簽人員資料
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="LoginUser"></param>
    /// <param name="bpStation"></param>
    /// <returns></returns>
    public string GetAllUsersInStationD(Form094Data formData)
    {
        var nextUser = _procSrv.GetBPCoSignAllUsers(formData.APP_EFORM_COSIGN);

        if (string.IsNullOrEmpty(nextUser)) return string.Empty;

        return nextUser;
    }
    /// <summary>
    /// 取得階層主管所有簽核人員
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="LoginUser"></param>
    /// <param name="bpStation"></param>
    /// <returns></returns>    
    public string GetAllUsersInStationA(Form094Data formData)
    {
        var bpChainId = "supers-1";
        var supers0NO6 = "00006";
        var gotoCList = new List<string>
        {
            _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "CEO"),
            _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "Chairman"),
            _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "GroupChairman"),
            supers0NO6

    };

        ////表單公司別非敏盛且公告種類為例行性公告或簽呈類公告簽核至協理(supers-5)
        //if (formData.APP_EFORM_COMMON.Cocode != "M"
        //    && new List<string> { "01", "02" }.Any(x => formData.FRM094.AnnounceRangeClassValue == x)) bpChainId = "supers-5";

        var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo);

        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        // 如果nextUsers包含gotoCList中的任何一個使用者，則將這些使用者從nextUsers中移除
        if (gotoCList.Any(x => nextUsers.Contains(x)))
        {
            nextUsers = string.Join(";", nextUsers.Split(';').Where(u => !string.IsNullOrEmpty(u) && !gotoCList.Contains(u)));
        }
        //「EIP公告：公告部門」選擇員工福委會+「例行性公告的部門」選擇福委會
        //取得所有簽核角色(Welfare_Admin和Welfare_Leader)的簽核人員將值存入主表，排除原先的階層主管
        int? EIPAnnounceDeptValue = formData.FRM094.EIPAnnounceDeptValue;
        var Welfare_Admin = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "Welfare_Admin");
        var Welfare_Leader = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "Welfare_Leader");
        if (EIPAnnounceDeptValue == 10 || formData.FRM094.RoutineAnnounceDeptno == "0")
        {

            nextUsers = string.Empty;
            var welfareUsers = new List<string> { Welfare_Admin, Welfare_Leader };
            nextUsers = string.Join(";", new[] { nextUsers }.Concat(welfareUsers).Where(u => !string.IsNullOrEmpty(u)));

        }

        return nextUsers;
    }
    /// <summary>
    /// 取得所有高階主管簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="LoginUser"></param>
    /// <param name="bpStation"></param>
    /// <returns></returns> 
    public string GetAllUsersInStationC(Form094Data formData)
    {
        int? EIPAnnounceDeptValue = formData.FRM094.EIPAnnounceDeptValue;
        var EIPAnnounceDept = formData.FRM094.EIPAnnounceDept;
        var gMan = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "GroupChairman");
        //var supers0NO6 = "00006";
        var ceo = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "CEO");
        var chairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "Chairman");
        var groupChairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "GroupChairman");
        var supers0NO6 = "00006";


        var isCross = IsCrossCo(formData);

        var signUsers = new List<string>
    {
        _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "CEO")
    };

        if (formData.APP_EFORM_COMMON.Cocode != "J10")
        {
            signUsers.Add(_procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "Chairman"));

        }

        var nextUser = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, "supers-0", formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo);

        // 動態取得 CEO 的工號
        string ceoUserId = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "CEO");
        int ceoIndex = nextUser.IndexOf(ceoUserId);
        if (ceoIndex > 0)//大於 0，表示 ceoUserId 存在於 nextUser，且不是在第一個位置。
        {
            nextUser = nextUser.Substring(ceoIndex); // 保留全部取得後从 CEO 工號开始的部分
        }
        else if (ceoIndex == 0)
        { //返回值等於 0，表示 ceoUserId 是 nextUser 的開頭。
            nextUser = nextUser.Substring(ceoIndex); // 保留全部取得後从 CEO 工號开始的部分
        }
        else //小於 0，表示 nextUser 不包含 ceoUserId。
        {
            //nextUser = string.Join(";", signUsers);//預設
            // 合併 signUsers 和 nextUser，並去重
            var combinedUsers = signUsers.Concat(nextUser.Split(';')).Distinct();
            nextUser = string.Join(";", combinedUsers);
        }

        if (isCross)  // 跨公司公告
        {
            // 如果申請類型不是例行性公告，或者公告部門不是行政支援處，則需送簽集團董事長
            if (!(formData.FRM094.AnnounceRangeClass == "例行性公告"
                  && EIPAnnounceDept == "行政支援處"))
            {
                if (gMan == ceoUserId)
                {
                    // 如果 gMan 與 CEO 相同，先從 signUsers 中移除 CEO
                    signUsers.Remove(ceoUserId);
                }
                // 將集團董事長 (gMan) 加入簽核用戶
                signUsers.Add(gMan);
            }

        }


        //if (isCross || signUsers.Contains(gMan))
        //{
        //    if (formData.FRM094.AnnounceRangeClassValue != "01"
        //        && formData.FRM094.AnnounceRangeClassValue != null
        //        || formData.FRM094.AnnounceRangeClass != "例行性公告"
        //        || EIPAnnounceDept != "行政支援處"
        //        || (EIPAnnounceDeptValue != 9 && EIPAnnounceDeptValue.HasValue))
        //    {
        //        if (gMan == ceoUserId)
        //        {
        //            // 如果相同，先從 signUsers 中移除 ceoUserId
        //            signUsers.Remove(ceoUserId);
        //        }
        //        signUsers.Add(gMan);
        //    }
        //}
        // 先判斷是否满足條件，如果满足，直接使用 signUsers 覆蓋 nextUser
        if (EIPAnnounceDeptValue == 10 || formData.FRM094.RoutineAnnounceDeptno == "0")
        {
            // 如果条件成立，则完全以 signUsers 为主，覆盖 nextUser
            nextUser = string.Join(";", signUsers);
        }
        else
        {
            // 確保跨公司公告時，gMan 被加入到 nextUser
            if (isCross && signUsers.Contains(gMan))
            {
                nextUser = string.Join(";", nextUser, gMan);
            }
            //// 先將 signUsers 和 nextUser 中的人員分開為列表
            //var signUsersList = signUsers;
            //var nextUserList = nextUser.Split(';').ToList();

            //// 去重複：只將 signUsers 中不在 nextUserList 中的人員加進去
            //foreach (var user in signUsersList)
            //{
            //    if (!nextUserList.Contains(user))
            //    {
            //        nextUserList.Add(user);
            //    }
            //}

            //// 重新按照 nextUser 的顺序拼接成字符串
            //nextUser = string.Join(";", nextUserList);
        }
        //去除重複前將chairman加到列表中
        if (formData.APP_EFORM_COMMON.Cocode != "J10")
        {
            nextUser = string.Join(";", nextUser, chairman);
        }

        // 去除 GetAllUsersInStationA 中出現過的使用者
        var usersInStationA = GetAllUsersInStationA(formData);
        if (!string.IsNullOrEmpty(usersInStationA))
        {
            var usersAList = usersInStationA.Split(';').ToList();
            nextUser = string.Join(";", nextUser.Split(';').Where(u => !usersAList.Contains(u)));
        }

        // 確保 "CEO", "Chairman", "GroupChairman" 按順序存在於 nextUser 中

        var orderedUsers = new List<string>();

        // 按照順序添加已存在的使用者
        //if (nextUser.Contains(ceo)) orderedUsers.Add(ceo);
        // 如果 ceo 和 groupChairman 相等，就不加入 ceo
        if (!string.Equals(ceo, groupChairman) && nextUser.Contains(ceo))
        {
            orderedUsers.Add(ceo);

            //// 如果 CEO 的值為 "00103"，將 supers0NO6 排在其後
            //if (ceo == "00103")
            //{
            //    //orderedUsers.Add(supers0NO6);
            //}
        }
        if (nextUser.Contains(supers0NO6))
        {
            // 如果 CEO 是 "00103"，將 supers0NO6 緊跟在其後
            if (ceo == "00103" && orderedUsers.Contains(ceo))
            {
                orderedUsers.Add(supers0NO6);
            }
            else if (!orderedUsers.Contains(supers0NO6)) // 防止重複添加
            {
                orderedUsers.Add(supers0NO6);
            }
        }
        //if (nextUser.Contains(supers0NO6)) orderedUsers.Add(supers0NO6);

        //if (nextUser.Contains(chairman)) orderedUsers.Add(chairman);
        // 如果 chairman 和 groupChairman 相等，就不加入 chairman
        if (!string.Equals(chairman, groupChairman) && nextUser.Contains(chairman))
        {
            orderedUsers.Add(chairman);
        }
        if (nextUser.Contains(groupChairman)) orderedUsers.Add(groupChairman);

        // 將 orderedUsers 與剩餘的使用者拼接在一起
        var remainingUsers = nextUser.Split(';').Where(u => !orderedUsers.Contains(u)).ToList();
        orderedUsers.AddRange(remainingUsers);


        // 確保其他成員在 ceo 之前的順序，並將 groupChairman 排在最後
        orderedUsers = orderedUsers.OrderBy(x =>
        {
            if (x == groupChairman) return 5; // 設定較高的值以確保排在最後
            if (x == ceo) return 1;
            if (x == supers0NO6) return 3;
            //if (x == chairmanBranch) return 4;
            if (x == chairman) return 4;
            return 2; // 其他成員

        }).ToList();
        // 再次確認 groupChairman 在最後
        if (orderedUsers.Contains(groupChairman))
        {
            orderedUsers.Remove(groupChairman);
            orderedUsers.Add(groupChairman);
        }



        //nextUser = string.Join(";", orderedUsers);
        // 過濾掉重複值
        nextUser = string.Join(";", orderedUsers.Distinct());
        if (string.IsNullOrEmpty(nextUser)) return string.Empty;

        return nextUser;
    }


    //public string GetAllUsersInStationC(Form094Data formData)
    //{
    //    // EIPAnnounceDeptValue=9移除集團董事長簽核(GroupChairman)
    //    int? EIPAnnounceDeptValue = formData.FRM094.EIPAnnounceDeptValue;
    //    var EIPAnnounceDept = formData.FRM094.EIPAnnounceDept;
    //    // 取得指定角色 "GroupChairman" 的使用者
    //    var gMan = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "GroupChairman");

    //    // 判斷是否跨公司
    //    var isCross = IsCrossCo(formData);

    //    // 建立一個包含指定角色 "CEO" 使用者的列表
    //    var signUsers = new List<string>
    //    {
    //        _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "CEO")
    //    };

    //    // 如果 Cocode 不是 "J10"，則加入 "Chairman"
    //    if (formData.APP_EFORM_COMMON.Cocode != "J10")
    //    {
    //        signUsers.Add(_procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "Chairman"));
    //    }

    //    // 如果是跨公司或者 signUsers 包含 gMan，且 EIPAnnounceDeptValue 不等於 "9"，則將 gMan 添加到 signUsers 列表中
    //    if (isCross || signUsers.Contains(gMan))
    //    {
    //        if (formData.FRM094.AnnounceRangeClassValue != "01"
    //            && formData.FRM094.AnnounceRangeClassValue != null
    //            || formData.FRM094.AnnounceRangeClass != "例行性公告"
    //            || EIPAnnounceDept != "行政支援處"
    //            || (EIPAnnounceDeptValue != 9 && EIPAnnounceDeptValue.HasValue))
    //        {
    //            signUsers.Add(gMan);
    //        }
    //    }

    //    // 如果 EIPAnnounceDeptValue == 10 或 RoutineAnnounceDeptno == "0"，清空 signUsers 並重新添加 CEO 和 Chairman
    //    if (EIPAnnounceDeptValue == 10 || formData.FRM094.RoutineAnnounceDeptno == "0")
    //    {
    //        signUsers.Clear();
    //        var ceoUser = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "CEO");
    //        var chairmanUser = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "Chairman");

    //        signUsers.Add(ceoUser);
    //        if (formData.APP_EFORM_COMMON.Cocode != "J10")
    //        {
    //            signUsers.Add(chairmanUser);
    //        }
    //    }

    //    // 將 signUsers 列表中的所有使用者用分號 ";" 連接成一個字符串
    //    var nextUser = string.Join(";", signUsers);

    //    // 如果 nextUser 為空，則返回空字符串
    //    if (string.IsNullOrEmpty(nextUser)) return string.Empty;

    //    // 返回包含所有使用者的字符串
    //    return nextUser;
    //}




    //public string GetAllUsersInStationC(Form094Data formData)
    //{
    //    //EIPAnnounceDeptValue=9移除集團董事長簽核(GroupChairman)
    //    //var EIPAnnounceDeptValue = formData.FRM094.EIPAnnounceDeptValue;
    //    int? EIPAnnounceDeptValue = formData.FRM094.EIPAnnounceDeptValue;
    //    var EIPAnnounceDept = formData.FRM094.EIPAnnounceDept;
    //    // 取得指定角色 "GroupChairman" 的使用者
    //    var gMan = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "GroupChairman");

    //    // 判斷是否跨公司
    //    var isCross = IsCrossCo(formData);

    //    // 建立一個包含指定角色 "CEO" 使用者的列表
    //    var signUsers = new List<string>
    //    {
    //        _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "CEO")
    //    };

    //    // 如果 Cocode 不是 "J10"，則加入 "Chairman"
    //    if (formData.APP_EFORM_COMMON.Cocode != "J10")
    //    {
    //        signUsers.Add(_procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "Chairman"));
    //    }

    //    // 如果是跨公司或者 signUsers 包含 gMan，且 EIPAnnounceDeptValue 不等於 "9"，則將 gMan 添加到 signUsers 列表中
    //    if (isCross || signUsers.Contains(gMan))//規格新增
    //    {
    //        if (formData.FRM094.AnnounceRangeClassValue != "01"
    //            && formData.FRM094.AnnounceRangeClassValue != null
    //            || formData.FRM094.AnnounceRangeClass != "例行性公告"
    //            || EIPAnnounceDept != "行政支援處"
    //            || (EIPAnnounceDeptValue != 9 && EIPAnnounceDeptValue.HasValue))
    //        {
    //            signUsers.Add(gMan);
    //        }
    //    }

    //    // 將 signUsers 列表中的所有使用者用分號 ";" 連接成一個字符串
    //    var nextUser = string.Join(";", signUsers);

    //    // 如果 nextUser 為空，則返回空字符串
    //    if (string.IsNullOrEmpty(nextUser)) return string.Empty;

    //    // 返回包含所有使用者的字符串
    //    return nextUser;
    //}

    /// <summary>
    /// 存入公司公告相關資料表內
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public bool SaveToCNTAnnounce(Form094Data formData, UserInfoModel loginUser, out int cntid)
    {
        cntid = -1;

        var sqlInsert = @"
        INSERT INTO TOPCO.dbo.CNT_ANNOUNCE(AnnounceType, CateId, Cocode, Deptno, Suser, Sequence, Subject, Abstract, Description, Url, FormInstId, PublishedDate, ExpiredDate, XUser, XUserName, XDatetime, Status, Guoup)
        VALUES(@AnnounceType, @CateId, @Cocode, @Deptno, @Suser, @Sequence, @Subject, @Abstract, @Description, @Url, @FormInstId, @PublishedDate, @ExpiredDate, @XUser, @XUserName, @XDatetime, @Status, @Guoup);
    ";

        var sqlGetCntId = @"
        SELECT MAX(CntId) 
        FROM TOPCO.dbo.CNT_ANNOUNCE
        WHERE FormInstId = @FormInstId;
    ";

        var sqlUpdateFRM094D1 = @"
        UPDATE FRM094_D1
        SET CntId = @CntId
        WHERE FormInstId = @FormInstId;
    ";

        var sqlParams = new
        {
            AnnounceType = formData.FRM094.EIPAnnounceClassValue,//approve要XDataBind
            CateId = formData.FRM094.EIPAnnounceDeptValue,
            Cocode = formData.APP_EFORM_COMMON.Cocode,
            Deptno = formData.APP_EFORM_COMMON.ApplyDeptNO,
            Suser = formData.APP_EFORM_COMMON.ApplyEmpName,
            Sequence = 0,
            Subject = formData.FRM094.EIPAnnounceTopic,
            Abstract = string.Empty,
            Description = ProcessContent(formData.FRM094.EIPAnnounceContent),
            Url = formData.FRM094.EIPAnnounceLinkURL,
            FormInstId = formData.APP_EFORM_COMMON.FormInstID,
            PublishedDate = formData.FRM094.EIPAnnounceDateS,
            ExpiredDate = formData.FRM094.EIPAnnounceDateE,
            XUser = loginUser.UserID,
            XUserName = loginUser.UserName,
            XDatetime = DateTime.Now.ToString("yyyy-MM-dd HH:mm:ss"),
            Status = 0,
            Guoup = formData.FRM094.EIPAnnounceCocodeList,
        };

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            ee.BeginTransaction();

            // 執行插入操作
            ee.Execute(sqlInsert, sqlParams);

            // 取得插入後的 CntId，並將返回的 object 轉換為 int
            object result = ee.ExecuteScalar(sqlGetCntId, new { FormInstId = formData.APP_EFORM_COMMON.FormInstID });
            int id; // 先宣告變數
            if (result != null && int.TryParse(result.ToString(), out id))
            {
                cntid = id; // 使用先前宣告的變數
            }

            // 更新 FRM094_D1 的 CntId
            ee.Execute(sqlUpdateFRM094D1, new { CntId = cntid, FormInstId = formData.APP_EFORM_COMMON.FormInstID });

            // 如果有需要插入 CNT_ANNOUNCE_PERMISSION 表
            if (formData.FRM094_D1.Any())
            {
                var sqlInsertPermission = @"
                INSERT INTO [TOPCO].[dbo].[CNT_ANNOUNCE_PERMISSION]([CntId], [ExcludeCoCode], [ExcludeDeptNo]) 
                VALUES(@CntId, @ExcludeCoCode, @ExcludeDeptNo);
            ";

                foreach (var d1 in formData.FRM094_D1)
                {
                    ee.Execute(sqlInsertPermission, new
                    {
                        CntId = cntid,
                        ExcludeCoCode = d1.ExcludeCoCode,
                        ExcludeDeptNo = d1.ExcludeDeptNo,
                    });
                }
            }

            ee.Commit();
        }
        return true;
    }




    //public bool SaveToCNTAnnounce(Form094Data formData, UserInfoModel loginUser, out int cntid)
    //{
    //    var sql = @"
    //        INSERT INTO TOPCO.dbo.CNT_ANNOUNCE(AnnounceType,CateId,Cocode,Deptno,Suser,Sequence,Subject,Abstract,Description,Url,FormInstId,PublishedDate,ExpiredDate,XUser,XUserName,XDatetime,Status,Guoup)
    //        VALUES(@AnnounceType,@CateId,@Cocode,@Deptno,@Suser,@Sequence,@Subject,@Abstract,@Description,@Url,@FormInstId,@PublishedDate,@ExpiredDate,@XUser,@XUserName,@XDatetime,@Status,@Guoup)
    //        select max(CntId) from TOPCO.dbo.CNT_ANNOUNCE
    //    ";
    //    var sqlParams = new
    //    {
    //        AnnounceType = formData.FRM094.EIPAnnounceClassValue,
    //        CateId = formData.FRM094.EIPAnnounceDeptValue,
    //        Cocode = formData.APP_EFORM_COMMON.Cocode,
    //        Deptno = formData.APP_EFORM_COMMON.Cocode,
    //        Suser = formData.APP_EFORM_COMMON.ApplyEmpNo,
    //        Sequence = 0,
    //        Subject = formData.FRM094.EIPAnnounceTopic,
    //        Abstract = string.Empty,
    //        Description = ProcessContent(formData.FRM094.EIPAnnounceContent),
    //        Url = formData.FRM094.EIPAnnounceLinkURL,
    //        FormInstId = formData.APP_EFORM_COMMON.FormInstID,
    //        PublishedDate = formData.FRM094.EIPAnnounceDateS,
    //        ExpiredDate = formData.FRM094.EIPAnnounceDateE,
    //        XUser = loginUser.UserID,
    //        XUserName = loginUser.UserName,
    //        XDatetime = DateTime.Now.ToString("yyyy-MM-dd HH:mm:ss"),
    //        Status = 0,
    //        Guoup = formData.FRM094.EIPAnnounceCocodeList,
    //    };

    //    cntid = -1;
    //    using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
    //    {
    //        ee.BeginTransaction();

    //        int.TryParse(Convert.ToString(ee.ExecuteScalar(sql, sqlParams)), out cntid);

    //        if (formData.FRM094_D1.Any())
    //        {
    //            sql = "INSERT INTO [TOPCO].[dbo].[CNT_ANNOUNCE_PERMISSION]([CntId],[ExcludeCoCode],[ExcludeDeptNo]) VALUES(@CntId,@ExcludeCoCode,@ExcludeDeptNo)";
    //            foreach (var d1 in formData.FRM094_D1)
    //            {
    //                ee.Execute(sql, new
    //                {
    //                    CntId = cntid,
    //                    ExcludeCoCode = d1.CoCode,
    //                    ExcludeDeptNo = d1.ExcludeDeptNo,
    //                });
    //            }
    //        }

    //        ee.Commit();
    //    }
    //    return true;
    //}



    /// <summary>
    /// 取得寄信對象(逗號隔開)
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetMailToAddrs(Form094Data formData)
    {
        var sql = "select GroupEmails from FRM094_R4 where cocode = @cocode and CHARINDEX(EmailID,@mailIds) > 0";
        var sqlParams = new
        {
            //cocode = formData.APP_EFORM_COMMON.Cocode,
            cocode = "*",
            mailIds = formData.FRM094.EmailAnnounceCocodeList
        };

        var mailList = new List<string>();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            mailList = ee.Query<FRM094_R4>(sql, sqlParams).Select(x => x.GroupEmails).ToList();
        }

        if (!mailList.Any()) return string.Empty;

        return string.Join(",", mailList);
    }
    /// <summary>
    /// 取得公告管理人下一位的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="LoginUser"></param>
    /// <param name="bpStation"></param>
    /// <returns></returns> 
    private string GetNextUserInStationB(Form094Data formData, string currentUserId, out string bpStation)
    {
        var nextUser = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "Bulletin");

        bpStation = "B";
        return nextUser;
    }
    /// 處理公告申請表的公告內容
    /// </summary>
    /// <param name="content"></param>
    /// <returns></returns>
    private string ProcessContent(string content)
    {
        if (string.IsNullOrEmpty(content)) return string.Empty;
        return string.Format("<p>{0}</p>", content.Replace(" ", "&nbsp;").Replace("\r\n", "<br />").Replace("\r", "<br />").Replace("\n", "<br />"));
    }
    /// <summary>
    /// 判斷該張表單是否為跨公司別
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    private bool IsCrossCo(Form094Data formData)
    {
        // 檢查 EIPAnnounceCocodeList 是否與當前 Cocode 不匹配
        if (!string.IsNullOrEmpty(formData.FRM094.EIPAnnounceCocodeList)
            && formData.FRM094.EIPAnnounceCocodeList != formData.APP_EFORM_COMMON.Cocode)
            return true;

        // 檢查 EmailAnnounceCocodeList 的郵件是否存在，並檢查 GroupEmails 的公司別是否匹配
        if (!string.IsNullOrEmpty(formData.FRM094.EmailAnnounceCocodeList))
        {
            var sql = @"
            select sum(
                case 
                    when SUBSTRING(GroupEmails, 0, CHARINDEX('-', GroupEmails)) = @Cocode 
                    then 1 else -1 end
            ) 
            from FRM094_R4 
            WHERE (CoCode = @Cocode OR CoCode = '*')  -- 匹配具體 Cocode 或全域性公告
              AND XStatus = 'Y' 
              AND CHARINDEX(EmailID, @EmailID) > 0
        ";

            var sqlParams = new
            {
                Cocode = formData.APP_EFORM_COMMON.Cocode,
                EmailID = formData.FRM094.EmailAnnounceCocodeList
            };

            using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
            {
                var score = -1;
                // 如果 score 不等於 1，表示不匹配，返回 true
                if (int.TryParse(Convert.ToString(ee.ExecuteScalar(sql, sqlParams)), out score) && score != 1)
                    return true;
            }
        }

        // 如果都匹配，則返回 false，表示不是跨公司公告
        return false;
    }
    /// <summary>
    /// 發送Email
    /// </summary>
    /// <param name="toAddress"></param> 收件人的電子郵件地址
    /// <param name="subject"></param> 電子郵件的標題
    /// <param name="content"></param> 電子郵件的內容
    /// <param name="listAttachments"></param> 附件列表
    /// <returns></returns>
    public bool SendMailSMTP(string toAddress, string subject, string content, List<Attachment> listAttachments = null)
    {
        var isSucceed = false;
        listAttachments = listAttachments ?? new List<Attachment>();
        try
        {            
            var fromAddress = GetSenderEmail();
            using (var smtp = new SmtpClient(SMTP_SERVER))
            using (var msg = new MailMessage())
            {
                msg.From = new MailAddress(fromAddress);
                msg.Subject = subject;
                msg.Body = content;
                msg.To.Add(toAddress);

                if (listAttachments.Any())
                {
                    foreach (var attachment in listAttachments)
                    {
                        msg.Attachments.Add(attachment);
                    }
                }

                #region 固定用法
                smtp.Timeout = 60000;
                smtp.Credentials = System.Net.CredentialCache.DefaultNetworkCredentials;
                smtp.DeliveryMethod = SmtpDeliveryMethod.Network;

                msg.BodyEncoding = Encoding.UTF8;
                msg.SubjectEncoding = Encoding.UTF8;
                msg.IsBodyHtml = true;
                msg.Priority = MailPriority.Normal; 
                #endregion

                smtp.Send(msg);
            }
        }
        catch (Exception ex)
        {
            _logSrv.Log(LogLevel.Warning, ex, string.Format("寄信失敗，信件主旨:{0}", subject));
        }
        return isSucceed;
    }
    /// <summary>
    /// 取得寄件者郵件地址
    /// </summary>
    public string GetSenderEmail()
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = "SELECT SendEmailAdd FROM FRM094_R5 WHERE XStatus = 'Y'";
            var fromMailAddr = Convert.ToString(ee.ExecuteScalar(sql));

            if (!string.IsNullOrEmpty(fromMailAddr)) return fromMailAddr;

            var msg = "查無寄信來源設定資料(FRM094_R5)";
            _logSrv.Log(LogLevel.Warning, msg);
            throw new Exception(msg);
        }
    }

    #region UI Data
    /// <summary>
    /// 例行性公告部門選項資料
    /// </summary>
    /// <param name="cocode">公司別</param>
    /// <returns></returns>
    public DataTable GetRoutineAnnounceDeptno(IExecutionEngine ee, string cocode)
    {
        var sql = @"
            SELECT DeptNo, DeptName + '--' + Notice AS Deptname 
            FROM FRM094_R2 
            WHERE Cocode = @Cocode 
            ORDER BY DeptNo
        ";
        return GetFinalData(ee, sql, cocode);
    }
    /// <summary>
    /// 取得EIP公告部門選項資料
    /// </summary>
    /// <param name="ee"></param>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public DataTable GetEIPAnnounceDept(IExecutionEngine ee, string cocode)
    {
        var sql = "SELECT CateId, NoticeDept FROM Frm094_R1 WHERE Cocode=@Cocode ORDER BY SortNo";
        return GetFinalData(ee, sql, cocode);
    }
    /// <summary>
    /// 取得EIP公告類別選項資料
    /// </summary>
    /// <param name="ee"></param>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public DataTable GetEIPAnnounceClass(IExecutionEngine ee, string cocode)
    {
        var sql = "SELECT ClassNameVaue, ClassName FROM Frm094_R3 WHERE Cocode=@Cocode";
        return GetFinalData(ee, sql, cocode);
    }
    /// <summary>
    /// 取得EIP公告公司別選項資料
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public DataTable GetEIPAnnounceCocode(string cocode)
    {
        var sql = @"
            with dgl as (
              SELECT COCODE
              FROM DGL900
              WHERE COCODE='A'
              OR (PDBLINK NOT LIKE '*%')
              AND EIP_ACTIVE='Y'
              AND COCODE   <> 'S'
            )
            SELECT m1.COCODE,m1.COABBV
            FROM DCD001$MASTER m1
            inner join dgl on m1.cocode = dgl.cocode
            ORDER BY m1.COCODE
        ";
        object sqlParams = null;

        //電腦程式需求單(J23-031.22.3)：表單公司別為J23(光宇工程)，發單，EIP公告公司別預設光宇工程，資料來源
        if (cocode == "J23")
        {
            sql = "SELECT COCODE,COABBV FROM DCD001$MASTER WHERE COCODE=:COCODE";
            sqlParams = new
            {
                COCODE = cocode
            };
        }
        if (cocode.StartsWith("Z") || cocode == "T02" || cocode == "G04")
        {
            sql = "SELECT COCODE, COABBV FROM DCD001$MASTER WHERE COCODE = 'T02' OR COCODE = 'G04' OR COCODE LIKE '%Z%'";
            
        }
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString))
        {
            return ee.ExecuteDataTable(sql, sqlParams);
        }
    }
    /// <summary>
    /// 取得Email公告公司別選項資料
    /// </summary>
    /// <param name="ee"></param>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public DataTable GetEmailAnnounceCocode(IExecutionEngine ee, string cocode)
    {
        using (var executionEngine = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            using (var innerEe = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
            {
                DataTable dt;
                string sql;
                var sqlParams = new
                {
                    Cocode = cocode
                };

                // 特定條件處理
                if (cocode.StartsWith("Z") || cocode == "T02" || cocode == "G04")
                {
                    sql = "SELECT EmailID, DisplayText FROM FRM094_R4 WHERE CoCode=@Cocode AND XStatus='Y' AND GroupEmails LIKE 'SJ-ALL%'";
                    dt = innerEe.ExecuteDataTable(sql, sqlParams);

                    // 如果找不到資料則帶入 *
                    if (dt.Rows.Count == 0)
                    {
                        sql = "SELECT EmailID, DisplayText FROM FRM094_R4 WHERE CoCode='*' AND XStatus='Y' AND GroupEmails LIKE 'SJ-ALL%'";
                        dt = innerEe.ExecuteDataTable(sql);
                    }
                }
                else
                {
                    // 原始邏輯處理
                    sql = "SELECT EmailID, DisplayText FROM FRM094_R4 WHERE CoCode=@Cocode AND XStatus='Y'";
                    dt = innerEe.ExecuteDataTable(sql, sqlParams);

                    if (dt.Rows.Count == 0)
                    {
                        sql = "SELECT EmailID, DisplayText FROM FRM094_R4 WHERE CoCode='*'";
                        dt = innerEe.ExecuteDataTable(sql);
                    }
                }

                return dt;
            }
        }
    }


    //public DataTable GetEmailAnnounceCocode(IExecutionEngine ee, string cocode)
    //{
    //    using (var executionEngine = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
    //    {
    //        using (var innerEe = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
    //        {
    //            //var sql = @"select distinct Item, ItemName, Proportion from FRM061_R1 where cocode = @cocode";
    //            var sql = "SELECT EmailID, DisplayText FROM FRM094_R4 WHERE Cocode=@Cocode AND XStatus='Y'";
    //            var sqlParams = new
    //            {
    //                Cocode = cocode
    //            };
    //            DataTable dt = innerEe.ExecuteDataTable(sql, sqlParams);
    //            if (dt.Rows.Count == 0)
    //            {
    //                sql = @"select EmailID , DisplayText from FRM094_R4 where cocode = '*'";
    //                dt = innerEe.ExecuteDataTable(sql);
    //            }

    //            return dt;
    //        }
    //    }
    //}


    /// <summary>
    /// 取得最後的資料
    /// </summary>
    /// <param name="sql"></param>
    /// <param name="cocode"></param>
    /// <returns></returns>
    private DataTable GetFinalData(IExecutionEngine ee, string sql, string cocode)
    {
        var result = ee.ExecuteDataTable(sql, new
        {
            Cocode = cocode
        });

        if (result != null && result.Rows.Count > 0) return result;

        result = ee.ExecuteDataTable(sql, new
        {
            Cocode = "*"
        });

        return result;
    }
    /// <summary>
    /// 取得排除部門的選項資料
    /// </summary>
    /// <returns></returns>
    public DataTable GetExcludeDeptData()
    {
        var sql = @"
            select m1.cocode,m1.coabbv,m2.deptno,m2.deptabbv,m1.coabbv ||'(' || m1.cocode||')' || m2.deptabbv || '('||m2.deptno||')' as text
            from dcd001$master m1
            inner join dcd002$master m2 on m1.cocode = m2.cocode 
            where m1.eip_active = 'Y' and m2.status = '1' and m2.pdeptno is not null
            order by m2.cocode,m2.deptno
        ";
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            return ee.ExecuteDataTable(sql);
        }
    }
    #endregion
}