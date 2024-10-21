using BPM.Server;
using BPM.Server.OAL;
using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Runtime.Remoting.Metadata.W3cXsd2001;
using System.Text;
using System.Threading.Tasks;
using Topco.DAL.Services.DB;
using Topco.Utility.Services;

namespace Topco.Process
{
    public class ProcessManager
    {
        private static readonly IDbService _dbSrv = new DbAPService();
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
            try
            {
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
            catch (Exception ex)
            {
                new APLogService().Log(LogLevel.Information, string.Format("ProcessManager.GetBPRoleUser：cocode={0},deptno={1},roleId={2}", _cocode, _deptno, roleId));
                throw ex;
            }
        }
        #endregion
        /// <summary>
        /// 依照人員資料順序是否取得到下一位簽核人員
        /// </summary>
        /// <param name="context"></param>
        /// <param name="users"></param>
        /// <param name="currentUserId"></param>
        /// <returns></returns>
        public static bool HasNextUserId(Context context, object users, object currentUserId)
        {
            try
            {
                var commDt = context.FormDataSet.Tables["APP_EFORM_COMMON"];
                var nextUser = ProcessHelper.GetNextUserId(context, Convert.ToString(users), Convert.ToString(currentUserId));
                return !string.IsNullOrEmpty(nextUser);
            }
            catch (Exception ex)
            {
                new APLogService().Log(LogLevel.Information, ex, string.Format("ProcessManager.HasNextUserId:TaskID={0},users={1},currentUserId={2}", context.EnterStep.TaskID, users, currentUserId));
                throw ex;
            }
        }
        /// <summary>
        /// 依照人員資料順序取得下一位簽核人員
        /// </summary>
        /// <param name="context">申請人</param>
        /// <param name="users">人員資料(分號隔開)</param>
        /// <param name="currentUserId">當前簽核人員</param>
        /// <returns></returns>
        public static MemberCollection GetNextUserId(Context context, object users, object currentUserId)
        {
            var mc = new MemberCollection();

            try
            {
                var commDt = context.FormDataSet.Tables["APP_EFORM_COMMON"];
                var nextUser = ProcessHelper.GetNextUserId(context, Convert.ToString(users), Convert.ToString(currentUserId));

                if (string.IsNullOrEmpty(nextUser))
                {
                    new APLogService().Log(LogLevel.Information, string.Format("查無下一位簽核人員:users={0},currentUserId={1}",
                        Convert.ToString(users), Convert.ToString(currentUserId)));
                    return mc;
                }

                mc.Add(BPMHelper.GetMember(Convert.ToString(commDt.Rows[0]["Cocode"]), nextUser));
            }
            catch (Exception ex)
            {
                new APLogService().Log(LogLevel.Information, ex, string.Format("ProcessManager.GetNextUserId:TaskID={0},users={1},currentUserId={2}", context.EnterStep.TaskID, users, currentUserId));
                throw ex;
            }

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
            try
            {
                return BPMHelper.GetMember(Convert.ToString(cocode), Convert.ToString(empno));
            }
            catch (Exception ex)
            {
                new APLogService().Log(LogLevel.Information, ex, string.Format("ProcessManager.GetMember:cocode={0},empno={1}", cocode, empno));
                throw ex;
            }
        }
        /// <summary>
        /// 轉換成BPM Member格式
        /// </summary>
        /// <param name="context"></param>
        /// <param name="users">工號(分號隔開)</param>
        /// <returns></returns>
        public static MemberCollection ConvertToMembers(Context context, object users)
        {
            return ConvertToMembers(context, users, null);
        }
        /// <summary>
        /// 轉換成BPM Member格式
        /// </summary>
        /// <param name="context"></param>
        /// <param name="users">工號(分號隔開)</param>
        /// <param name="cocode">公司別</param>
        /// <returns></returns>
        public static MemberCollection ConvertToMembers(Context context, object users, object cocode)
        {
            var result = new MemberCollection();
            var userEmpnos = Convert.ToString(users);

            if (string.IsNullOrEmpty(userEmpnos)) return result;

            try
            {
                var companyCode = Convert.ToString(cocode);
                if (string.IsNullOrEmpty(companyCode))
                {
                    var commDt = context.FormDataSet.Tables["APP_EFORM_COMMON"];
                    companyCode = Convert.ToString(commDt.Rows[0]["Cocode"]);
                }

                var empnos = userEmpnos.Split(';');
                foreach (var empno in empnos)
                {
                    if (string.IsNullOrEmpty(empno)) continue;

                    result.Add(BPMHelper.GetMember(Convert.ToString(cocode), Convert.ToString(empno)));
                }
            }
            catch (Exception ex)
            {
                new APLogService().Log(LogLevel.Information, ex, string.Format("cocode:{0},users:{1}", cocode, userEmpnos));
            }

            return result;
        }
        /// <summary>
        /// 比對兩個MemberCollection內是否有重複的Account
        /// </summary>
        /// <param name="mc1"></param>
        /// <param name="mc2"></param>
        /// <returns></returns>
        public static bool IsAccountRepeat(MemberCollection mc1, MemberCollection mc2)
        {
            if (mc1 == null || mc2 == null) return false;
            if (!mc1.Any() || !mc2.Any()) return false;

            var totalCount = mc1.Count + mc2.Count;
            var items = mc1.Select(x => x.UserAccount);
            items = items.Concat(mc2.Select(x => x.UserAccount));
            items = items.Distinct().ToList();

            return totalCount != items.Count();
        }
        /// <summary>
        /// 移除指定節點尚未簽核的資料
        /// </summary>
        /// <param name="context"></param>
        /// <param name="assignNodeName">指定的節點名稱</param>
        public static void RemoveUnFinishProc(Context context, string assignNodeName)
        {
            new APLogService().Log(LogLevel.Warning, $"context.Step.NodeName:{context.Step.NodeName},assignNodeName:{assignNodeName}");
            if (context.Step.NodeName != assignNodeName) return;//當前非指定節點不處理

            var sql = "DELETE BPMDB.dbo.BPMInstProcSteps WHERE taskid = @taskid and NodeName = @nodeName and StepID <> @stepid and FinishAt is null";
            var sqlParams = new { taskid = context.Step.TaskID, nodeName = context.Step.NodeName, stepid = context.Step.StepID };
            var commDt = context.FormDataSet.Tables["APP_EFORM_COMMON"];
            try
            {
                new APLogService().Log(LogLevel.Warning, $"{commDt.Rows[0]["Folio"]}({commDt.Rows[0]["FormInstID"]})移除指定節點尚未簽核的資料:{JsonConvert.SerializeObject(sqlParams)}");
                using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMDBConnString))
                {
                    ee.Execute(sql, sqlParams);
                }
            }
            catch (Exception ex)
            {                
                new APLogService().Log(LogLevel.Warning, $"{commDt.Rows[0]["Folio"]}({commDt.Rows[0]["FormInstID"]})移除指定節點尚未簽核的資料失敗:{JsonConvert.SerializeObject(sqlParams)}");
                throw;
            }
        }
    }
}
