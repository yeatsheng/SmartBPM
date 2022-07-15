using BPM.Server;
using BPM.Server.OAL;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using Topco.DAL.Services.DB;
using Topco.Utility.Services;

namespace Topco.Process
{
    public class ProcessManager
    {
        private static readonly IDbService _dbSrv = new DbAPService();
        private static readonly ILogService _logSrv = new APLogService();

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
        public static MemberCollection GetBPRoleUser(object cocode, string roleId)
        {
            return BPMHelper.GetBPRoleUser(Convert.ToString(cocode), roleId);
        }
        /// <summary>
        /// 取得腳色成員資料
        /// </summary>
        /// <param name="cocode">公司別</param>
        /// <param name="deptno">部門代號</param>
        /// <param name="roleId">腳色名稱</param>
        /// <returns></returns>
        public static MemberCollection GetBPRoleUser(object cocode, object deptno, string roleId)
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

            var mc = new MemberCollection();

            if (ProcessHelper.IsEmployeeQuit(_cocode, empNo, out var leader))
            {
                //人員已離職, 轉直屬主管
                mc.Add(BPMHelper.GetMember(_cocode, leader));
                return mc;
            }

            mc.Add(BPMHelper.GetMember(_cocode, empNo));
            return mc;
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
        public static bool HasBPCoSignNextUser(FlowDataRowCollection cosigns, object applyUserId, object currentUserId)
        {
            return !string.IsNullOrEmpty(ProcessHelper.GetCosignUserId(cosigns, Convert.ToString(applyUserId), Convert.ToString(currentUserId)));
        }
        /// <summary>
        /// 取得下一位會簽人員資訊
        /// </summary>
        /// <param name="cosigns"></param>
        /// <param name="applyUserId">申請人工號</param>
        /// <param name="currentUserId">當前簽核人工號</param>
        /// <returns></returns>
        public static MemberCollection GetBPCoSignNextUser(FlowDataRowCollection cosigns, object applyUserId, object currentUserId)
        {
            var result = new MemberCollection();
            var nextUserId = ProcessHelper.GetCosignUserId(cosigns, Convert.ToString(applyUserId), Convert.ToString(currentUserId), out var cocode);

            if (string.IsNullOrEmpty(nextUserId)) return result;

            result.Add(BPMHelper.GetMember(cocode, nextUserId));
            return result;
        }
        #endregion

        #region 簽核主管
        /// <summary>
        /// 取得階層主管階層人員
        /// </summary>
        /// <param name="taskId"></param>
        /// <param name="cocode"></param>
        /// <param name="initialUserId"></param>
        /// <param name="currentUserId"></param>
        /// <param name="appendUserId"></param>
        /// <returns></returns>
        public static MemberCollection GetFoodChainNextUser(object taskId, object cocode, object initialUserId, object currentUserId, object appendUserId = null)
        {
            int.TryParse(taskId.ToString(), out var tid);
            var _cocode = Convert.ToString(cocode);
            var result = new MemberCollection();
            var nextUserId = ProcessHelper.GetFoodChainNextUserId(tid, _cocode, Convert.ToString(initialUserId), Convert.ToString(currentUserId), Convert.ToString(appendUserId));

            if (string.IsNullOrEmpty(nextUserId)) return result;

            result.Add(BPMHelper.GetMember(_cocode, nextUserId));
            return result;
        }
        /// <summary>
        /// 是否還有階層主管階層人員
        /// </summary>
        /// <param name="taskId"></param>
        /// <param name="cocode"></param>
        /// <param name="initialUserId"></param>
        /// <param name="currentUserId"></param>
        /// <param name="appendUserId"></param>
        /// <returns></returns>
        public static bool HasFoodChainNextUser(object taskId, object cocode, object initialUserId, object currentUserId, object appendUserId = null)
        {
            int.TryParse(taskId.ToString(), out var tid);
            var _cocode = Convert.ToString(cocode);
            var nextUserId = ProcessHelper.GetFoodChainNextUserId(tid, _cocode, Convert.ToString(initialUserId), Convert.ToString(currentUserId), Convert.ToString(appendUserId));

            return !string.IsNullOrEmpty(nextUserId);
        }
        #endregion

        /// <summary>
        /// 依照人員資料順序是否取得到下一位簽核人員
        /// </summary>
        /// <param name="users"></param>
        /// <param name="applyUserId"></param>
        /// <param name="currentUserId"></param>
        /// <returns></returns>
        public static bool HasNextUserId(object users, object applyUserId, object currentUserId, object taskid = null)
        {
            var tid = -1;
            int.TryParse(Convert.ToString(taskid), out tid);
            var nextUser = ProcessHelper.GetNextUserId(Convert.ToString(users), Convert.ToString(applyUserId), Convert.ToString(currentUserId), tid);
            _logSrv.Log(LogLevel.Information, "HasNextUserId :" + !string.IsNullOrEmpty(nextUser));
            return !string.IsNullOrEmpty(nextUser);
        }
        public static bool HasNextUserId(Context context, object users, object currentUserId)
        {
            var taskid = -1;
            var commDt = context.FormDataSet.Tables["APP_EFORM_COMMON"];
            int.TryParse(Convert.ToString(commDt.Rows[0]["TaskID"]), out taskid);
            //_logSrv.Log(LogLevel.Information, string.Format("GetNextUserId:{0} {1}", context.Step.NodeName, taskid));
            var nextUser = ProcessHelper.GetNextUserId(Convert.ToString(users), Convert.ToString(commDt.Rows[0]["ApplyEmpNo"]), Convert.ToString(currentUserId), taskid);
            return !string.IsNullOrEmpty(nextUser);
        }
        /// <summary>
        /// 依照人員資料順序取得下一位簽核人員
        /// </summary>
        /// <param name="users">人員資料(分號隔開)</param>
        /// <param name="applyUserId">申請人</param>
        /// <param name="currentUserId">當前簽核人員</param>
        /// <param name="cocode">表單公司別</param>
        /// <param name="taskid">Task Id</param>
        /// <returns></returns>
        public static MemberCollection GetNextUserId(object users, object applyUserId, object currentUserId, object cocode, object taskid = null)
        {
            var tid = -1;
            var mc = new MemberCollection();
            int.TryParse(Convert.ToString(taskid), out tid);

            try
            {
                var nextUser = ProcessHelper.GetNextUserId(Convert.ToString(users), Convert.ToString(applyUserId), Convert.ToString(currentUserId), tid);
                if (string.IsNullOrEmpty(nextUser)) return mc;
                mc.Add(BPMHelper.GetMember(Convert.ToString(cocode), nextUser));
            }
            catch (Exception ex)
            {
                _logSrv.Log(LogLevel.Information, ex, "GetNextUserId line224");
            }
            return mc;
        }
        public static MemberCollection GetNextUserId(Context context, object users, object currentUserId)
        {
            var taskid = -1;
            var commDt = context.FormDataSet.Tables["APP_EFORM_COMMON"];
            var mc = new MemberCollection();
            int.TryParse(Convert.ToString(commDt.Rows[0]["TaskID"]), out taskid);
            var nextUser = ProcessHelper.GetNextUserId(Convert.ToString(users), Convert.ToString(commDt.Rows[0]["ApplyEmpNo"]), Convert.ToString(currentUserId), taskid);
            
            //_logSrv.Log(LogLevel.Information, string.Format("GetNextUserId:{0} {1}", context.Step.NodeName, taskid));
            //foreach (BPMProcStep item in context.Task.GetAllUnFinishedSteps())
            //{

            //}

            if (string.IsNullOrEmpty(nextUser)) return mc;

            _logSrv.Log(LogLevel.Information, string.Format("GetNextUserId Cocode:{0},nextUser:{1}", Convert.ToString(commDt.Rows[0]["Cocode"]), nextUser));
            mc.Add(BPMHelper.GetMember(Convert.ToString(commDt.Rows[0]["Cocode"]), nextUser));
            return mc;
        }
        /// <summary>
        /// 取得BPM人員資訊
        /// </summary>
        /// <param name="cocode"></param>
        /// <param name="empno"></param>
        /// <returns></returns>
        public static Member GetMember(object cocode, object empno)
        {
            return BPMHelper.GetMember(Convert.ToString(cocode), Convert.ToString(empno));
        }
    }
}
