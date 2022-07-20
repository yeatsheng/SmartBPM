using BPM.Server;
using System;
using System.Collections.Generic;
using System.Dynamic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using Topco.DAL.Services.DB;
using Topco.Utility.Services;

namespace Topco.Process
{
    public class ProcessHelper
    {
        private static readonly IDbService _dbSrv = new DbAPService();
        private static readonly ILogService _logSrv = new APLogService();

        /// <summary>
        /// 是否為離職人員
        /// </summary>
        /// <param name="cocode">公司別</param>
        /// <param name="empno">工號</param>
        /// <param name="leader">離職人直屬主管</param>
        /// <returns></returns>
        public static bool IsEmployeeQuit(string cocode, string empno, out string leader)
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
        /// 取得會簽資料
        /// </summary>
        /// <param name="taskId"></param>
        /// <returns></returns>
        public static List<EFormCosign> GetCosigns(FlowDataRowCollection cosigns)
        {
            return cosigns.Select(row => new EFormCosign
            {
                CoCode = Convert.ToString(row["CoCode"]),
                CosignUser = Convert.ToString(row["CosignUser"]),
            }).ToList();
        }
        /// <summary>
        /// 取得下一位會簽人員工號
        /// </summary>
        /// <param name="cosigns"></param>
        /// <param name="applyUserId">申請人工號</param>
        /// <param name="currentUserId">當前簽核人工號</param>
        /// <returns></returns>
        public static string GetCosignUserId(FlowDataRowCollection cosigns, string applyUserId, string currentUserId)
        {
            return GetCosignUserId(cosigns, applyUserId, currentUserId, out var cocode);
        }
        /// <summary>
        /// 取得下一位會簽人員工號
        /// </summary>
        /// <param name="taskId">流程編號</param>
        /// <param name="applyUserId">申請人工號</param>
        /// <param name="currentUserId">當前簽核人工號</param>
        /// <returns></returns>
        public static string GetCosignUserId(FlowDataRowCollection cosigns, string applyUserId, string currentUserId, out string cocode)
        {
            _logSrv.Log(LogLevel.Information, "82");
            if (cosigns.Count == 0)
            {
                cocode = string.Empty;
                return string.Empty;
            }
            _logSrv.Log(LogLevel.Information, "88");
            //抓第一位簽核人員
            if (applyUserId == currentUserId)
            {
                cocode = cosigns.FirstOrDefault()["CoCode"].ToString();
                return cosigns.FirstOrDefault()["CosignUser"].ToString();
            }
            _logSrv.Log(LogLevel.Information, "95");
            //繼續往後抓其他簽核人員
            var nextCosign = cosigns.SkipWhile(row => row["CosignUser"].ToString() != currentUserId).Skip(1).FirstOrDefault();
            _logSrv.Log(LogLevel.Information, "98");
            cocode = nextCosign["CoCode"].ToString();
            return nextCosign != null ? nextCosign["CosignUser"].ToString() : string.Empty;
        }
        public static string GetFoodChainNextUserId(int taskId, string bpChainId, string cocode, string initialUserId, string currentUserId, string appendUserId = "", BPCustomizedApproval custApproval = null)
        {
            var returnValue = string.Empty;
            var form = GetFormInfo(taskId);

            if (form == null) return returnValue;

            //客製流程處理
            custApproval = custApproval ?? GetBPCustomizedApproval(form.Cocode, currentUserId, form.Formid);
            if (custApproval != null) return GetNextUserInCustomizedPath(taskId, bpChainId, initialUserId, custApproval, currentUserId, appendUserId);

            //依據公司別與發起人取得FoodChain
            var foodchnList = GetFoodChain(cocode, initialUserId);
            var initfoodchn = foodchnList.FirstOrDefault();

            #region 取得客制的BPChain.HandleType
            if (initfoodchn != null)
            {
                var useBPChainID = GetCustomizedBPChain(form.Formid, cocode, initfoodchn.DEPTNO, initialUserId, bpChainId);
                bpChainId = string.IsNullOrEmpty(useBPChainID) ? bpChainId : useBPChainID;
            }
            #endregion

            BPFoodChain foodchn = null;
            List<BPFoodChain> foodchnList_New = null;
            var bpchain = GetBPChainFromSQL(cocode, bpChainId);
            var handleType = (BPChainHandleType)(int.Parse(bpchain.HandleType));
            var HaveGroupChain = false; //20210304 by barbara: 判斷FoodChain是否有集董(false:FoodChain無集董,true:FoodChain有集董)
            var groupChairman = BPMHelper.GetBPRoleUser(cocode, "GroupChairman");
            var masterChairman = BPMHelper.GetBPRoleUser("A", "Chairman");
            var chairman = BPMHelper.GetBPRoleUser(cocode, "Chairman");

            //簽核控制型態
            switch (handleType)
            {
                # region 控制型態:目標部門層級
                case BPChainHandleType.TargetDeptType:     //往上到達的部門類別(群、處、部)
                    foodchn = GetNextSpecies(cocode, initialUserId, currentUserId);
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
                        returnValue = CommonHelper.ToCorrectUserId(foodchn.SUPERVISOR);
                        //isKeepedInChain = true;         //設定isKeepedInChain屬性值
                        break;
                    }

                    //當發起人即等於或高於所定義的BPChain部門層級時,直接取得FoodChn中高他一階的人員.
                    if (initialUserId == currentUserId)
                    {
                        returnValue = foodchn.SUPERVISOR.Replace('?', '0').Replace('$', '0');
                        //isKeepedInChain = true;     //設定isKeepedInChain屬性值
                        break;
                    }

                    returnValue = "";
                    break;
                # endregion

                # region 控制型態:往上簽核部門層級數
                case BPChainHandleType.UpperDeptLevel:         //往上到達的部門層數(1、2、3)
                    //BPChain 以往上層級為控制型態.
                    //比較發起人第一層主管的層級差異數.
                    foodchn = GetNextSpecies(cocode, initialUserId, currentUserId);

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
                            returnValue = CommonHelper.ToCorrectUserId(foodchn.SUPERVISOR);
                            //isKeepedInChain = true;
                            break;
                        }
                    }

                    returnValue = "";
                    //isKeepedInChain = false;     //設定isKeepedInChain屬性值
                    break;
                # endregion

                # region 控制型態: 目標人員
                case BPChainHandleType.TargetUser:        //往上值到某人.(這種用法通常只有最頂層有用)
                    //BPChain 以目標User為控制型態.
                    //這種型態在FoodChn的架構下, 應該只能設定為CEO(最頂端的人)
                    foodchn = GetNextSpecies(cocode, initialUserId, currentUserId);
                    var supervisor = CommonHelper.ToCorrectUserId(foodchn.SUPERVISOR);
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

                    var hasGroupChairmanInFoodChn = foodchnList.Any(x => x.SUPERVISOR == groupChairman.FirstOrDefault().UserAccount);
                    foodchn = GetNextSpecies(cocode, initialUserId, currentUserId);//設定要簽核到哪個職級.
                    if (!hasGroupChairmanInFoodChn && !string.IsNullOrEmpty(appendUserId)
                        && appendUserId.Equals(chairman) && !currentUserId.Equals(groupChairman)) //20210304 by barbara: 若人事架構最高主管為集董且指定加簽人員(AppendUser)為該公司董事長,則將該公司董事長提至集董前面簽核
                    {
                        HaveGroupChain = true;
                        foodchnList_New = GetFoodChain(cocode, supervisor: appendUserId).ToList();
                        foodchnList = BPFoodChainAdd(foodchnList.ToList(), foodchnList_New);
                        foodchn = GetNextSpecies(cocode, initialUserId, currentUserId, foodchnList);
                    }

                    var inFoodChain = false;
                    if (foodchn == null || foodchnList == null)
                    {
                        break;
                    }

                    //兩者同一人，不管上一層主管SURANK是否到達TargetRank，都需要上一層主管進行簽核
                    if (initialUserId.Equals(currentUserId))
                    {
                        //傳回上一層主管
                        returnValue = CommonHelper.ToCorrectUserId(foodchn.SUPERVISOR);
                        break;
                    }

                    if (!hasGroupChairmanInFoodChn && !string.IsNullOrEmpty(appendUserId) && appendUserId.Equals(chairman)) //20210304 by barbara: 若人事架構最高主管為集董且指定加簽人員(AppendUser)為該公司董事長,則將該公司董事長提至集董前面簽核
                    {
                        returnValue = CommonHelper.ToCorrectUserId(foodchn.SUPERVISOR);
                        break;
                    }

                    var currentUseridRank = string.Empty;
                    foreach (var bpfc in foodchnList)
                    {
                        //currentUser是initialUser的主管 (currentUser在initialUser的foodchain裡)
                        inFoodChain = currentUserId.Equals(bpfc.SUPERVISOR.Replace('?', '0').Replace('$', '0'));
                        if (inFoodChain)
                        {
                            currentUseridRank = bpfc.SURANK; // 取得目前使用者的行政階級
                            break;
                        }
                    }

                    if (inFoodChain && int.Parse(foodchn.SURANK) > int.Parse(bpchain.TargetRankType)     // 下一位使用者簽核層級未達
                                    && int.Parse(currentUseridRank) > int.Parse(bpchain.TargetRankType)  // 目前使用者亦未滿足條件
                        )
                    {
                        //回傳currentUser的主管
                        returnValue = foodchn.SUPERVISOR.Replace('?', '0').Replace('$', '0');
                        break;

                    }

                    if (inFoodChain && (int.Parse(foodchn.ADM_RANK) > int.Parse(bpchain.TargetRankType)
                                     && int.Parse(foodchn.SURANK) >= int.Parse(bpchain.TargetRankType))
                                     && int.Parse(currentUseridRank) > int.Parse(bpchain.TargetRankType)        // 目前使用者亦未滿足條件
                        )
                    {

                        //回傳currentUser的主管
                        returnValue = foodchn.SUPERVISOR.Replace('?', '0').Replace('$', '0');
                        break;

                    }

                    if (inFoodChain && (int.Parse(foodchn.ADM_RANK) > int.Parse(bpchain.TargetRankType)
                      && int.Parse(foodchn.SURANK) == int.Parse(bpchain.TargetRankType))                         // 下一個使用者等於條件
                      && int.Parse(currentUseridRank) == int.Parse(bpchain.TargetRankType))                      // 目前使用者等於條件
                    {
                        //相鄰兩個層級相同, 且等於應簽層級
                        returnValue = foodchn.SUPERVISOR.Replace('?', '0').Replace('$', '0');
                        break;
                    }

                    if (inFoodChain
                      && int.Parse(foodchn.SURANK) < int.Parse(bpchain.TargetRankType)                          // 下一個使用者大於條件
                      && int.Parse(currentUseridRank) > int.Parse(bpchain.TargetRankType))                      // 目前使用者小於條件
                    {
                        ////回傳currentUser的主管
                        returnValue = foodchn.SUPERVISOR.Replace('?', '0').Replace('$', '0');
                        break;
                    }

                    returnValue = String.Empty;
                    break;
                #endregion

                # region 控制型態: 往上簽核管理層級數
                case BPChainHandleType.UpperRankLevel:
                    //設定要往上簽幾個人
                    //1.先取得發起人主管的ADM_RANK
                    foodchnList = GetFoodChain(cocode, initialUserId);
                    foodchn = GetNextSpecies(cocode, initialUserId, cocode);

                    if (foodchn == null)
                    {
                        returnValue = "";
                        //isKeepedInChain = false;     //設定isKeepedInChain屬性值
                        break;
                    }

                    //發起人的主管的部門層級
                    var ranklevel_i = -1;
                    //目前人員部門層級
                    var ranklevel_c = -1;

                    //2.判斷發起人的主管的部門層級與目前人員的部門層級共差幾級
                    //目前我們實際ADM_Rank 6級以下直接跳到9級, 所以應用時要注意.

                    if (int.TryParse(foodchnList.FirstOrDefault().SURANK, out ranklevel_i) && int.TryParse(foodchn.SURANK, out ranklevel_c)
                        && (ranklevel_i - ranklevel_c) <= bpchain.UpperRankLevel)
                    {
                        returnValue = CommonHelper.ToCorrectUserId(foodchn.SUPERVISOR);
                        //isKeepedInChain = true;
                        break;
                    }
                    break;
                #endregion

                # region 控制型態: 往上簽核人數.
                case BPChainHandleType.UpperPeopleCount://設定往上簽幾個人.

                    foodchnList = GetFoodChain(cocode, initialUserId);
                    foodchn = GetNextSpecies(cocode, initialUserId, currentUserId);

                    if (!foodchnList.Any())
                    {
                        returnValue = "";
                        break;
                    }

                    var foodchnArr = foodchnList.ToArray();
                    for (int uppercount_i = 0; uppercount_i < foodchnArr.Length; uppercount_i++)
                    {
                        if (foodchnArr[uppercount_i].SUPERVISOR.Replace('?', '0').Replace('$', '0') == currentUserId
                            && foodchnArr[uppercount_i].XLEVEL < bpchain.UpperPeopleCount
                            && uppercount_i < foodchnArr.Length - 1)
                        {
                            returnValue = foodchnArr[uppercount_i + 1].SUPERVISOR.Replace('?', '0').Replace('$', '0');
                            break;
                        }
                        else
                        {
                            //當發起人即等於或高於所定義的BPChain部門層級時,直接取得FoodChn中高他一階的人員.
                            if (initialUserId == currentUserId)
                            {
                                returnValue = foodchn.SUPERVISOR.Replace('?', '0').Replace('$', '0');
                            }
                            else
                            {
                                returnValue = "";
                            }
                        }
                    }
                    break;
                #endregion

                # region 預設控制型態: 回傳空值
                default:
                    returnValue = "";
                    break;
                    #endregion
            }

            var tempUser = GetNextUserInCustomizedPath(taskId, bpChainId, initialUserId, custApproval, currentUserId, nextUser: returnValue);

            if (!HaveGroupChain && !currentUserId.Equals(groupChairman) && !currentUserId.Equals(masterChairman)) //20210304 by barbara: 人事架構無集董,才檢核是否須跑指定加簽人員(AppendUser)
            {
                // 延伸簽核人員處理(ex.正常主管簽核流程跑完一定要跑董事長)
                // 正常主管簽核跑完後, 接著由延伸簽核人員簽核.
                // IsUserNotInFoodChain(foodchnList, appendUserId): 延伸人員若已包含於主管簽核結點就不用再簽核.
                if (tempUser == "" && IsUserNotInFoodChain(foodchnList, currentUserId, appendUserId, custApproval) && appendUserId != "" && currentUserId != appendUserId)
                {
                    tempUser = appendUserId;
                }
            }

            //// 特殊處理 遇到 user 員工編號有 ?0000 開頭就替換成 0
            returnValue = CommonHelper.ToCorrectUserId(tempUser);

            // 加入判斷,當初"傳入" 的目前使用者等於下一個使用者時。
            // 就再往下取一個使用者
            if (returnValue == currentUserId)
            {
                returnValue = GetFoodChainNextUserId(taskId, bpChainId, cocode, initialUserId, tempUser);
            }

            return returnValue;

        }
        /// <summary>
        /// 取得客製流程簽核路徑
        /// </summary>
        /// <param name="cocode"></param>
        /// <param name="deptno"></param>
        /// <param name="userId"></param>
        /// <param name="formId"></param>
        /// <returns></returns>
        public static BPCustomizedApproval GetBPCustomizedApproval(string cocode, string userId, string formId)
        {
            var sql = @"
                with t as (
	                select * 
	                from APP_BPAPPROVAL_CUSTOMIZED
	                where CoCode = @CoCode and eFormID = @eFormID
                )
                select top(1)* 
                from t
                where UserID = @UserID
                union
                select top(1)*
                from t
                where Deptno = @Deptno
            ";
            var sqlParams = new
            {
                CoCode = cocode,
                eFormID = formId,
                UserID = userId,
                Deptno = BPMHelper.GetDeptno(cocode, userId)
            };

            var path = string.Empty;
            using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.SYSDBConnString))
            {
                return ee.Query<BPCustomizedApproval>(sql, sql).FirstOrDefault();
            }
        }
        /// <summary>
        /// 依據流程表單取得共用表單資訊
        /// </summary>
        /// <param name="taskId"></param>
        /// <returns></returns>
        public static EFormCommon GetFormInfo(int taskId)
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
        public static string GetNextUserInCustomizedPath(int taskId, string bpChainId, string initialUserId, BPCustomizedApproval custApproval, string currentUserId, string appendUserId = "", string nextUser = "")
        {
            if (custApproval == null) return nextUser;

            #region Get nextUser from ApprovalPath            
            if (string.IsNullOrEmpty(nextUser))
            {
                nextUser = GetCustomizedPathNextUser(custApproval.CustomizedApprovalPath, currentUserId);

                if (nextUser == "" && appendUserId != "" && currentUserId != appendUserId)
                {
                    // 正常簽核跑完後, 接著由延伸簽核人員簽核.
                    nextUser = appendUserId;
                }
            }
            #endregion

            if (string.IsNullOrEmpty(nextUser) && IsUserNotInFoodChain(null, currentUserId, appendUserId)) return string.Empty;

            var returnValue = nextUser;

            #region 1.插入人員處理
            // >> 插入人員之簽核完畢後要走正常流程
            if (!string.IsNullOrEmpty(custApproval.InsetAfterUser.Trim()) && !string.IsNullOrEmpty(custApproval.InsetUsers.Trim()))
            {
                if (nextUser == custApproval.InsetAfterUser.Trim())
                {
                    nextUser = custApproval.InsetUsers.Trim();
                }
                else if (currentUserId == custApproval.InsetUsers.Trim())
                {
                    nextUser = custApproval.InsetAfterUser.Trim();
                }
            }
            #endregion

            #region 2.排除人員處理
            if (!string.IsNullOrEmpty(custApproval.ExcludeUsers.Trim()) && custApproval.ExcludeUsers.Contains(nextUser))
            {
                // 排除人員(ex: "01110;00003")當中包含了目前NextUser取得的人.
                // 則再以GetFoodChainNextUser取下一個.
                returnValue = GetFoodChainNextUserId(taskId, bpChainId, custApproval.CoCode, initialUserId, nextUser, custApproval: custApproval);
            }
            #endregion

            #region 3.附加人員處理
            // >> 附加人員之簽核完畢後要走正常流程, 有問題!
            // AppendUsers可能不在原本簽核路徑當中.
            var isUserNotInFoodChain = IsUserNotInFoodChain(null, currentUserId, custApproval.AppendUsers.ToString());

            if (!string.IsNullOrEmpty(custApproval.AppendPreUser.Trim()) && !string.IsNullOrEmpty(custApproval.AppendUsers.Trim())
                    && isUserNotInFoodChain && !custApproval.AppendUsers.Contains(currentUserId))
            {
                if (currentUserId == custApproval.AppendPreUser.Trim())
                {
                    returnValue = custApproval.AppendUsers;
                }
                else if (currentUserId == custApproval.AppendUsers.Trim())
                {
                    returnValue = GetFoodChainNextUserId(taskId, bpChainId, custApproval.CoCode, initialUserId, custApproval.AppendPreUser.Trim(), custApproval: custApproval);
                }
            }
            #endregion

            return returnValue;
        }
        /// <summary>
        /// 由客製流程簽核路徑取得下一個簽核人員.
        /// </summary>
        /// <param name="consignUsers">客製流程簽核路徑(ex. 01110;01005)</param>
        /// <param name="currentUserId">目前簽核人員</param>
        /// <returns>下一個簽核人員</returns>
        public static string GetCustomizedPathNextUser(string consignUsers, string currentUserId)
        {
            //參數: 傳入的_userIdString參數必須以;做為分隔號將UserID分隔開, Method將傳回UserID的矩陣.
            if (string.IsNullOrEmpty(currentUserId)) return string.Empty;
            if (string.IsNullOrEmpty(consignUsers)) return string.Empty;

            var returnValue = string.Empty;
            var userIds = consignUsers.Split(';');

            return userIds.SkipWhile(x => x != currentUserId).Skip(1).FirstOrDefault();
        }
        public static bool IsUserNotInFoodChain(List<BPFoodChain> foodChnList, string currentUserId, string appendUserId)
        {
            var returnValue = true;
            var isExtendUserPassed = false;

            if (string.IsNullOrEmpty(appendUserId)) { return returnValue; }
            if (currentUserId == appendUserId) { return false; }
            if (foodChnList != null)
            {
                foreach (BPFoodChain foodchnObj in foodChnList)
                {
                    isExtendUserPassed = appendUserId.Equals(CommonHelper.ToCorrectUserId(foodchnObj.SUPERVISOR));

                    if (!isExtendUserPassed || !currentUserId.Equals(CommonHelper.ToCorrectUserId(foodchnObj.SUPERVISOR))) continue;

                    returnValue = false;
                    break;
                }
            }
            return returnValue;
        }
        /// <summary>
        /// 取得某員工GroupFoodChn(食物鏈)的往上一個Species(物種)
        /// </summary>
        /// <param name="_cocode">公司碼</param>
        /// <param name="_userId">員工代碼</param>
        /// <returns></returns>
        public static BPFoodChain GetNextSpecies(string cocode, string userId)
        {
            return GetFoodChain(cocode, userId).FirstOrDefault();
        }
        /// <summary>
        /// 取得某員工GroupFoodChn(食物鏈)的上一個Species(物種)
        /// </summary>
        /// <param name="cocode">公司碼</param>
        /// <param name="initialUserId">食物鏈的最下層</param>
        /// <param name="currentUserId">食物鏈的第n層(往上)</param>
        /// <returns></returns>
        public static BPFoodChain GetNextSpecies(string cocode, string initialUserId, string currentUserId, IEnumerable<BPFoodChain> foodChainArray = null)
        {
            foodChainArray = foodChainArray ?? GetFoodChain(cocode, initialUserId);

            if (initialUserId == currentUserId) return foodChainArray.FirstOrDefault();

            return foodChainArray.SkipWhile(x => x.SUPERVISOR != currentUserId).Skip(1).FirstOrDefault();
        }
        /// <summary>
        /// 取得某員工GroupFoodChn(整串食物鏈)
        /// </summary>
        /// <param name="_cocode">公司碼</param>
        /// <param name="_userId">員工代碼</param>
        /// <returns></returns>
        public static IEnumerable<BPFoodChain> GetFoodChain(string cocode, string userId = "", string supervisor = "")
        {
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

                if (!string.IsNullOrEmpty(supervisor))
                {
                    sql += " and supervisor =:supervisor ";
                    sqlParams.supervisor = supervisor;
                }

                sql += " order by xlevel ";

                return ee.Query<BPFoodChain>(sql, sqlParams);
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
        public static string GetCustomizedBPChain(string cocode, string formid, string initDeptno, string initUserId, string oriBPChainID)
        {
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
                return ee.ExecuteScalar<string>(sql, sqlParams);
            }
        }
        /// <summary>
        /// 集團化-取得母公司指定的BPChain定義物件(A公司)
        /// </summary>
        /// <param name="bpChainId">BPChain ID</param>
        /// <returns></returns>
        public static BPChain GetBPChainFromSQL(string bpChainId)
        {
            return GetBPChainFromSQL("A", bpChainId);
        }
        /// <summary>
        /// 取得指定的BPChain定義物件
        /// </summary>
        /// <param name="cocode">公司碼</param>
        /// <param name="bpChainId">BPChain ID</param>
        /// <returns></returns>
        public static BPChain GetBPChainFromSQL(string cocode, string bpChainId)
        {
            var sql = "select * from APP_BPCHAIN where CoCode = @CoCode and BPChainID = @BPChainID";
            var sqlParams = new
            {
                CoCode = cocode,
                BPChainID = bpChainId
            };
            using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.SYSDBConnString))
            {
                return ee.Query<BPChain>(sql, sqlParams).FirstOrDefault();
            }
        }
        public static int GetDeptLevel(string cocode, string deptno)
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

                if (result == null || int.TryParse(result.ToString(), out var level)) return -1;

                return level;
            }
        }
        /// <summary>
        /// 20210304 by barbara:  舊FoodChain包含集董,並且另有appendUserId,所以組成新FoodChain,把集董放在最後簽核
        /// </summary>
        public static List<BPFoodChain> BPFoodChainAdd(List<BPFoodChain> soiurceList, List<BPFoodChain> addList)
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
        /// <summary>
        /// 依照人員資料順序取得下一位簽核人員
        /// </summary>
        /// <param name="context"></param>
        /// <param name="users">人員資料(分號隔開)</param>
        /// <param name="currentUserId">當前簽核人員</param>
        /// <returns></returns>
        public static string GetNextUserId(Context context, string users, string currentUserId)
        {
            if (string.IsNullOrEmpty(users)) return string.Empty;
            var userList = users.Split(';');
            var isGetFirst = false;

            //_logSrv.Log(LogLevel.Information, string.Format("EnterStep:NodeName={0},OwnerAccount={1},TaskID={2},AutoProcess={3},currentUserId={4},Memo={5}",
            //      context.EnterStep.NodeName,
            //      context.EnterStep.OwnerAccount,
            //      context.EnterStep.TaskID,
            //      context.EnterStep.AutoProcess,
            //      currentUserId,
            //      context.EnterStep.Memo
            //  ));

            //_logSrv.Log(LogLevel.Information, string.Format("Step:NodeName={0},OwnerAccount={1},TaskID={2},AutoProcess={3},currentUserId={4},Memo={5}",
            //    context.Step.NodeName,
            //    context.Step.OwnerAccount,
            //    context.Step.TaskID,
            //    context.Step.AutoProcess,
            //    currentUserId,
            //    context.Step.Memo
            //));

            if (context.EnterStep.NodeName[0] != context.Step.NodeName[0] && context.EnterStep.Memo != "AutoProcess")
            {
                //申請人送件後，如果下一關的串簽內有申請人，並且該關卡如果有設定跳關時，需要做特殊紀錄處理，才不會無窮迴圈
                if (context.EnterStep.OwnerAccount == currentUserId && context.EnterStep.TaskID < 0 && context.Step.TaskID < 0 && context.Step.NodeName.Contains("-"))
                {
                    context.EnterStep.Memo = "AutoProcess";
                }
                isGetFirst = true;

                var hisSteps = context.Task.GetAllUnFinishedSteps();
                foreach (BPMProcStep hisStep in hisSteps)
                {
                    if (hisStep.OwnerAccount == currentUserId)
                    {
                        isGetFirst = false;
                        break;
                    }
                }
            }

            if (isGetFirst) return userList[0];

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
        /// 若下一位簽核人是母公司董事長，依照以下條件轉給集董
        /// 符合下列任一條件時：電子表單簽核流程，直接由集董審查，不經崇越董事長
        /// (1) 表單發起人部門符合（策略長室轄下）部門
        /// (2) 表單發起人部門符合（儲備訓練部）且（服務公司：生活，生技，樂活）
        /// </summary>
        public static string ChangeToGChairman(string coCode, string applyEmpNo, string currentUserId, string bpchainNextUser, string masterChairman, string groupChairman)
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
        private static bool IsUserNotInFoodChain(IEnumerable<BPFoodChain> foodChnList, string currentUserId, string appendUserId, BPCustomizedApproval custApproval)
        {
            var returnValue = true;

            if (string.IsNullOrEmpty(appendUserId)) { return returnValue; }

            if (currentUserId == appendUserId) { return false; }

            //檢查GroupFoodChn
            if (foodChnList.Any(x => CommonHelper.ToCorrectUserId(x.SUPERVISOR) == appendUserId && currentUserId == CommonHelper.ToCorrectUserId(x.SUPERVISOR)))
            {
                returnValue = false;
            }

            //檢查自訂簽核路徑
            if (custApproval != null && custApproval.CustomizedApprovalPath.ToString().Contains(CommonHelper.ToCorrectUserId(appendUserId))
                && custApproval.CustomizedApprovalPath.ToString().IndexOf(appendUserId) < custApproval.CustomizedApprovalPath.ToString().IndexOf(currentUserId))
            {
                returnValue = false;
            }

            return returnValue;
        }
    }
}
