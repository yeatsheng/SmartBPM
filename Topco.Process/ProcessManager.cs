using BPM.Server.OAL;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using Topco.DAL.Services.DB;

namespace Topco.Process
{
    public class ProcessManager
    {
        private static readonly IDbService _dbSrv = new DbService();

        #region 腳色相關
        /// <summary>
        /// 取得腳色成員資料
        /// </summary>
        /// <param name="roleId">腳色名稱</param>
        /// <returns></returns>
        public static MemberCollection GetBPRoleUser(string roleId)
        {
            return GetBPRoleUser("A", roleId);
        }
        /// <summary>
        /// 取得腳色成員資料
        /// </summary>
        /// <param name="cocode">公司別</param>
        /// <param name="roleId">腳色名稱</param>
        /// <returns></returns>
        public static MemberCollection GetBPRoleUser(string cocode, string roleId)
        {
            var code = string.Format("{0}-00000", cocode);
            var company = OU.TryGetOUFromCode(code);
            var roleFullName = string.Format("{0}/{1}", company.FullName, roleId);

            return Role.FromFullName(roleFullName).Members;
        }
        /// <summary>
        /// 取得腳色成員資料
        /// </summary>
        /// <param name="cocode">公司別</param>
        /// <param name="deptno">部門代號</param>
        /// <param name="roleId">腳色名稱</param>
        /// <returns></returns>
        public static MemberCollection GetBPRoleUser(string cocode, string deptno, string roleId)
        {
            if (string.IsNullOrEmpty(deptno)) return GetBPRoleUser(cocode, roleId);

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

            var mc = new MemberCollection();

            if (IsEmployeeQuit(cocode, empNo, out var leader))
            {
                //人員已離職, 轉直屬主管
                mc.Add(Member.FromAccount(leader));
                return mc;
            }

            mc.Add(Member.FromAccount(empNo));
            return mc;
        }
        /// <summary>
        /// 是否為離職人員
        /// </summary>
        /// <param name="cocode">公司別</param>
        /// <param name="empno">工號</param>
        /// <param name="leader">離職人直屬主管</param>
        /// <returns></returns>
        private static bool IsEmployeeQuit(string cocode, string empno, out string leader)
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
        #endregion

        #region 會簽人員
        /// <summary>
        /// 判斷是否有下一位簽核人員
        /// </summary>
        /// <param name="taskId">流程編號</param>
        /// <param name="applyUserId">申請人工號</param>
        /// <param name="currentUserId">當前簽核人工號</param>
        /// <returns></returns>
        public static bool HasBPCoSignFirstUser(int taskId, string applyUserId, string currentUserId)
        {
            return !string.IsNullOrEmpty(GetCosignUserId(taskId, applyUserId, currentUserId));
        }
        /// <summary>
        /// 取得下一位會簽人員資訊
        /// </summary>
        /// <param name="taskId">流程編號</param>
        /// <param name="applyUserId">申請人工號</param>
        /// <param name="currentUserId">當前簽核人工號</param>
        /// <returns></returns>
        public static MemberCollection GetBPCoSignNextUser(int taskId, string applyUserId, string currentUserId)
        {
            var result = new MemberCollection();
            var nextUserId = GetCosignUserId(taskId, applyUserId, currentUserId);

            if (string.IsNullOrEmpty(nextUserId)) return result;

            result.Add(Member.FromAccount(nextUserId));
            return result;
        }
        /// <summary>
        /// 取得會簽資料
        /// </summary>
        /// <param name="taskId"></param>
        /// <returns></returns>
        private static IEnumerable<EFormCosign> GetCosigns(int taskId)
        {
            using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
            {
                var sql = "select CosignUser from APP_EFORM_COSIGN where TaskID = @TaskID order by sn";
                var sqlParams = new
                {
                    TaskID = taskId,
                };

                return ee.Query<EFormCosign>(sql, sqlParams);
            }
        }
        /// <summary>
        /// 取得下一位會簽人員工號
        /// </summary>
        /// <param name="taskId">流程編號</param>
        /// <param name="applyUserId">申請人工號</param>
        /// <param name="currentUserId">當前簽核人工號</param>
        /// <returns></returns>
        private static string GetCosignUserId(int taskId, string applyUserId, string currentUserId)
        {
            var eformCosigns = GetCosigns(taskId);

            if (!eformCosigns.Any()) return string.Empty;

            //抓第一位簽核人員
            if (applyUserId == currentUserId) return eformCosigns.FirstOrDefault().CosignUser;

            //繼續往後抓其他簽核人員
            var nextCosign = eformCosigns.SkipWhile(x => x.CosignUser != currentUserId).Skip(1).FirstOrDefault();
            return nextCosign != null ? nextCosign.CosignUser : string.Empty;
        }
        #endregion


    }
}
