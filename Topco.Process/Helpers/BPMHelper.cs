using BPM.Server;
using BPM.Server.OAL;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using Topco.DAL.Services.DB;
using Topco.Utility.Services;

namespace Topco.Process
{
    public class BPMHelper
    {
        public static string BPMIP => ConfigurationManager.AppSettings["BPMIP"];
        public static string BPMAC => ConfigurationManager.AppSettings["BPMAC"];
        public static string BPMPWD => ConfigurationManager.AppSettings["BPMPWD"];
        public static string BPMPort => ConfigurationManager.AppSettings["BPMPort"];
        public static MemberCollection GetBPRoleUser(string roleName) => GetBPRoleUser("A", roleName);
        public static MemberCollection GetBPRoleUser(string cocode, string roleName)
        {
            var company = OU.TryGetOUFromCode(cocode + "-00000");
            var roleFullName = string.Format("{0}/{1}", company.FullName, roleName);

            return Role.FromFullName(roleFullName).Members;
        }
        public static BPChain GetBPChain(string cocode, string bpChainId)
        {
            using (var conn = new BPMClientService().GetConnection(BPMIP, BPMAC, BPMPWD, BPMPort, false))
            using (var ee = new DbService().CreateExecutionEngine(conn, ConnStringEnum.SYSDBConnString))
            {
                return GetBPChain(ee, cocode, bpChainId);
            }
        }
        public static BPChain GetBPChain(IExecutionEngine ee, string cocode, string bpChainId)
        {
            var sql = "select * from APP_BPCHAIN where CoCode = @cocode and BPChainID = @bpChainId ";
            var sqlParams = new
            {
                cocode = cocode,
                bpChainId = bpChainId,
            };
            return ee.Query<BPChain>(sql, sqlParams).FirstOrDefault();
        }
        public static BPFoodChain GetNextSpecies(string cocode, string userId)
        {
            using (var conn = new BPMClientService().GetConnection(BPMIP, BPMAC, BPMPWD, BPMPort, false))
            using (var ee = new DbService().CreateExecutionEngine(conn, ConnStringEnum.SYSDBConnString))
            {
                return GetNextSpecies(ee, cocode, userId);
            }
        }
        public static BPFoodChain GetNextSpecies(IExecutionEngine ee, string cocode, string userId)
        {
            return GetFoodChain(ee, cocode, userId).FirstOrDefault(x => x.XLEVEL.HasValue && x.XLEVEL.Value == 1);
        }
        public static IEnumerable<BPFoodChain> GetFoodChain(string cocode, string userId)
        {
            using (var conn = new BPMClientService().GetConnection(BPMIP, BPMAC, BPMPWD, BPMPort, false))
            using (var ee = new DbService().CreateExecutionEngine(conn, ConnStringEnum.SYSDBConnString))
            {
                return GetFoodChain(ee, cocode, userId);
            }
        }
        public static IEnumerable<BPFoodChain> GetFoodChain(IExecutionEngine ee, string cocode, string userId)
        {
            var sql = "select * from GROUPFOODCHN where cocode = :cocode and empno = :empno order by xlevel";
            var sqlParams = new
            {
                cocode = cocode,
                empno = userId
            };
            return ee.Query<BPFoodChain>(sql, sqlParams);
        }
        public static BPFoodChain GetNextSpecies(IEnumerable<BPFoodChain> chains, string initialUserId, string currentUserId)
        {
            chains = chains.OrderBy(x => x.XLEVEL);

            if (initialUserId == currentUserId) return chains.FirstOrDefault();

            var length = chains.Count();
            for (int chnIndex = 0; chnIndex < length; chnIndex++)
            {
                if (currentUserId == ToPureEmpNo(chains.ElementAt(chnIndex).SUPERVISOR) && chnIndex < length - 1)
                {
                    return chains.ElementAt(chnIndex + 1);
                }
            }

            return null;
        }
        public static string GetNextUserInCustomizedPath(string formid, string cocode, string bpChainId, string initialUserId, BPCustomizedApproval custApproval, string currentUserId, string appendUserId, int? taskID = null)
        {
            var nextUser = GetCoSignNextUser(custApproval?.CustomizedApprovalPath.Trim(), currentUserId);

            if (string.IsNullOrEmpty(nextUser) && !string.IsNullOrEmpty(appendUserId) && currentUserId != appendUserId) nextUser = appendUserId;

            if (!taskID.HasValue || custApproval == null) return nextUser;

            var returnValue = nextUser;

            #region AppendAfter : Append [AppendUsers] After [AppendPreUser]
            if (!string.IsNullOrEmpty(custApproval.AppendPreUser.Trim()) && !string.IsNullOrEmpty(custApproval.AppendUsers.Trim()))
            {
                if (custApproval.AppendUsers.ToString().Contains(currentUserId)) returnValue = GetFoodChainNextUser(formid, cocode, bpChainId, initialUserId, custApproval.AppendPreUser.Trim(), taskID, false);

                if (currentUserId == custApproval.AppendPreUser.ToString().Trim()) returnValue = custApproval.AppendUsers;

                if (currentUserId == custApproval.AppendUsers.ToString().Trim()) returnValue = GetFoodChainNextUser(formid, cocode, bpChainId, initialUserId, custApproval.AppendPreUser.Trim(), taskID);
            }
            #endregion

            #region InsertBefore : Insert [InsetUsers] Before [InsetAfterUser]
            if (!string.IsNullOrEmpty(custApproval.InsetAfterUser.Trim()) && !string.IsNullOrEmpty(custApproval.InsetUsers.Trim()))
            {
                if (returnValue == custApproval.InsetAfterUser.ToString().Trim()) returnValue = custApproval.InsetUsers.Trim();

                if (currentUserId == custApproval.InsetUsers.ToString().Trim()) returnValue = custApproval.InsetAfterUser.Trim();
            }
            #endregion

            if (!string.IsNullOrEmpty(custApproval.ExcludeUsers.Trim()) && !string.IsNullOrEmpty(returnValue) && custApproval.ExcludeUsers.Contains(returnValue))
            {
                returnValue = GetFoodChainNextUser(formid, cocode, bpChainId, initialUserId, nextUser, taskID);
            }

            return returnValue;
        }
        public static string GetFoodChainNextUser(string formid, string cocode, string bpChainId, string initialUserId, string currentUserId, int? taskID = null, bool isCustApproval = true)
        {
            var returnValue = string.Empty;

            using (var conn = new BPMClientService().GetConnection(BPMIP, BPMAC, BPMPWD, BPMPort, false))
            using (var eeSys = new DbService().CreateExecutionEngine(conn, ConnStringEnum.SYSDBConnString))
            using (var eeJps = new DbService().CreateExecutionEngine(conn, ConnStringEnum.JPSConnString))
            {
                var deptno = GetDeptNo(eeJps, cocode, currentUserId);
                BPCustomizedApproval custApproval = null;
                if (isCustApproval) custApproval = GetBPCustomizedApproval(eeSys, formid, cocode, deptno, currentUserId);
                if (custApproval != null && !string.IsNullOrEmpty(custApproval.CustomizedApprovalPath))
                {
                    returnValue = GetNextUserInCustomizedPath(formid, cocode, bpChainId, initialUserId, custApproval, currentUserId, "", taskID);
                }

                #region 代理人簽核判斷
                if (taskID.HasValue)
                {
                    var lastUserId = GetLastUserInHistory(conn, taskID.Value);
                    if (currentUserId != lastUserId) currentUserId = lastUserId;//以原應簽核人取代目前簽核人(代理人)
                }
                #endregion

                var foodchnList = GetFoodChain(cocode, initialUserId);
                var initfoodchn = foodchnList.FirstOrDefault();

                #region 取得客制的BPChain.HandleType
                if (initfoodchn != null)
                {
                    var useBPChainID = GetCustomizedBPChain(eeSys, formid, cocode, initfoodchn.DEPTNO, initialUserId, bpChainId);
                    bpChainId = useBPChainID ?? bpChainId;
                } 
                #endregion

                var bpchain = GetBPChain(eeSys, cocode, bpChainId);
                var nextFoodChn = GetNextSpecies(foodchnList, initialUserId, currentUserId);
                Enum.TryParse<BPChainHandleType>(bpchain.HandleType, out var handleType);

                switch (handleType)
                {
                    case BPChainHandleType.TargetDeptType:
                        #region 往上到達的部門類別(群、處、部)
                        if (nextFoodChn == null) return string.Empty;
                        if (GetDeptLevel(eeJps, cocode, nextFoodChn.SUDEPT) >= int.Parse(bpchain.TargetDeptType) || initialUserId == currentUserId)
                        {
                            returnValue = nextFoodChn.SUPERVISOR;
                        }
                        break;
                    #endregion
                    case BPChainHandleType.UpperDeptLevel:
                        #region 往上到達的部門層數(1、2、3)
                        if (!foodchnList.Any()) return string.Empty;
                        var deptlevel_i = GetDeptLevel(eeJps, cocode, initfoodchn.SUDEPT);
                        var deptlevel_c = GetDeptLevel(eeJps, cocode, nextFoodChn.SUDEPT);
                        if ((deptlevel_i - deptlevel_c) <= bpchain.UpperDeptLevel) returnValue = nextFoodChn.SUPERVISOR;
                        break;
                    #endregion
                    case BPChainHandleType.TargetUser:
                        #region 往上值到某人.(這種用法通常只有最頂層有用)
                        if (ToPureEmpNo(nextFoodChn.SUPERVISOR) != bpchain.TargetUser) returnValue = nextFoodChn.SUPERVISOR;
                        break;
                    #endregion
                    case BPChainHandleType.TargetRankType:
                        #region 設定到哪個管理層級
                        if (nextFoodChn == null || !foodchnList.Any()) return string.Empty;
                        if (initialUserId == currentUserId)
                        {
                            returnValue = nextFoodChn.SUPERVISOR;
                            break;
                        }
                        var hasNext = false;
                        var currentUseridRank = foodchnList.FirstOrDefault(x => ToPureEmpNo(x.SUPERVISOR) == currentUserId)?.SURANK;
                        if (string.IsNullOrEmpty(currentUseridRank)) return string.Empty;
                        int.TryParse(nextFoodChn.ADM_RANK, out var admRank);
                        int.TryParse(nextFoodChn.SURANK, out var surank);
                        int.TryParse(bpchain.TargetRankType, out var targetranktype);
                        int.TryParse(currentUseridRank, out var currentRank);

                        // currentUser是initialUser的主管，且currentUser的上一層主管的SURANK還未到達設定的TargetRank
                        // edit by Even 20080306
                        // 因為會有協理代經理職, 所以協理的 admrank 會還是部門經理, 
                        // 所以目前更改為只要第一個遇到達到admrank的人就算停止  >= 變 >
                        hasNext = (surank > targetranktype && currentRank > targetranktype);

                        if (!hasNext) hasNext = (admRank > targetranktype && surank >= targetranktype && currentRank > targetranktype);
                        if (!hasNext) hasNext = (admRank > targetranktype && surank == targetranktype && currentRank == targetranktype);
                        if (!hasNext) hasNext = (surank < targetranktype && currentRank > targetranktype);

                        if (hasNext) returnValue = nextFoodChn.SUPERVISOR;
                        break;
                    #endregion
                    case BPChainHandleType.UpperRankLevel:
                        #region 設定要往上簽幾個人
                        if (nextFoodChn == null) return string.Empty;
                        int.TryParse(initfoodchn.SURANK, out var ranklevel_i);
                        int.TryParse(nextFoodChn.SURANK, out var ranklevel_c);
                        if ((ranklevel_i - ranklevel_c) <= bpchain.UpperRankLevel) returnValue = nextFoodChn.SUPERVISOR;
                        break;
                    #endregion
                    case BPChainHandleType.UpperPeopleCount:
                        #region 設定往上簽幾個人
                        if (nextFoodChn == null || !foodchnList.Any()) return string.Empty;
                        var length = foodchnList.Count();
                        for (int i = 0; i < length; i++)
                        {
                            var foodchn = foodchnList.ElementAt(i);
                            if (ToPureEmpNo(foodchn.SUPERVISOR) == currentUserId && foodchn.XLEVEL.Value < bpchain.UpperPeopleCount && i < length - 1)
                            {
                                returnValue = foodchnList.ElementAt(i + 1).SUPERVISOR;
                                break;
                            }

                            if (currentUserId == initialUserId)
                            {
                                returnValue = foodchn.SUPERVISOR;
                                break;
                            }
                        }
                        break;
                    #endregion
                    default:
                        break;
                }
            }

            returnValue = ToPureEmpNo(returnValue);

            if (returnValue != currentUserId) return returnValue;

            //傳入的目前使用者等於下一個使用者時就再往下取一個使用者
            return GetFoodChainNextUser(formid, cocode, bpChainId, initialUserId, returnValue);
        }
        private static string GetLastUserInHistory(BPM.Client.BPMConnection conn, int taskId)
        {
            var sql = "select top(1) OwnerAccount from BPMInstProcSteps where TaskID = @taskId and OwnerAccount is not null order by StepID desc";
            var sqlParams = new
            {
                taskId = taskId
            };
            using (var ee = new DbService().CreateExecutionEngine(conn, ConnStringEnum.BPMDBConnString))
            {
                return ee.ExecuteScalar(sql, sqlParams).ToString();
            }
        }
        private static int GetDeptLevel(IExecutionEngine ee, string cocode, string deptno)
        {
            var returnValue = 0;
            var sql = "select dept_level from DCD002$Master where cocode = :cocode and deptno = :deptno ";
            var sqlParams = new
            {
                cocode = cocode,
                deptno = deptno,
            };

            int.TryParse(ee.ExecuteScalar(sql, sqlParams).ToString(), out returnValue);

            return returnValue;
        }
        private static string GetDeptNo(IExecutionEngine ee, string cocode, string empno)
        {
            var sql = "select dept_level from DCD002$Master where cocode = :cocode and empno = :empno ";
            var sqlParams = new
            {
                cocode = cocode,
                empno = empno,
            };

            return ee.ExecuteScalar(sql, sqlParams).ToString();
        }
        private static BPCustomizedApproval GetBPCustomizedApproval(IExecutionEngine ee, string formid, string cocode, string deptno, string empno)
        {
            var sql = @"
                with cust as (
	                SELECT *
	                FROM APP_BPAPPROVAL_CUSTOMIZED
	                where cocode = @cocode and eFormID = @eFormID
                )
                select *
                from cust
                where deptno <> '' and deptno = @deptno
                union
                SELECT *
                FROM cust
                where userID <> '' and userID = @userID
            ";
            var sqlParams = new
            {
                cocode = cocode,
                eFormID = formid,
                deptno = deptno,
                userID = empno,
            };

            return ee.Query<BPCustomizedApproval>(sql, sqlParams).FirstOrDefault();
        }
        private static string ToPureEmpNo(string empno)
        {
            var dic = new Dictionary<string, string>
            {
                 {"_", "Y" },
                 {"$", "0" },
                 {"?", "0" },
                 {"#", "J" },
                 { "!", "2"},
            };

            foreach (var item in dic)
            {
                if (empno.StartsWith(item.Key)) return empno.Replace(item.Key, item.Value);
            }
            return empno;
        }
        private static string GetCoSignNextUser(string consignUsers, string currentUserId)
        {
            if (string.IsNullOrEmpty(currentUserId)) return string.Empty;

            var users = consignUsers.Split(';');
            var length = users.Length;
            for (int i = 0; i < length; i++)
            {
                if (i < length - 1 && users[i] == currentUserId)
                {
                    return users[i + 1];
                }
            }

            return string.Empty;
        }

        private static string GetCustomizedBPChain(IExecutionEngine ee, string formid, string cocode, string initDeptno, string initUserId, string oriBPChainID)
        {
            var sql = @"
                with cust as (
	                select *
	                from APP_BPCHAIN_CUSTOMIZED
	                where CoCode = @Cocode ANd BPChainID = @BPChainID
	                and CONVERT(varchar,GETDATE(),112) BETWEEN Convert(varchar, StartDateTime, 112) AND Convert(varchar, StopDateTime, 112)
                )
                select UseBPChainID
                from (
	                select *
	                from cust
	                where Empno = @Empno AND eFormID = @eFormID
	                UNION
	                select * 
	                from cust
	                where Empno = @Empno AND ISNULL(eFormID, '') = ''
	                UNION
	                select * 
	                from cust
	                where Deptno = @Deptno AND eFormID = @eFormID AND ISNULL(Empno, '') = ''
	                UNION
	                select * 
	                from cust
	                where Deptno = @Deptno AND ISNULL(eFormID, '') = '' AND ISNULL(Empno, '') = ''
	                UNION
	                select * 
	                from cust
	                where eFormID = @eFormID AND ISNULL(Deptno, '') = '' AND ISNULL(Empno, '') = ''
                ) t
                ORDER BY eFormID DESC, Empno DESC
            ";
            var sqlParams = new
            {
                Cocode = cocode,
                BPChainID = oriBPChainID,
                Empno = initUserId,
                eFormID = formid,
                Deptno = initDeptno,
            };

            return ee.ExecuteScalar(sql, sqlParams).ToString();
        }
    }
}
