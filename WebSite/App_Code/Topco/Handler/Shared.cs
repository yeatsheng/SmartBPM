using System;
using System.Web;
using System.Linq;
using System.Collections.Generic;
using Newtonsoft.Json;
using Topco.Utility.Service.Authentication;

/// <summary>
/// Shared 的摘要描述
/// </summary>
namespace Topco.Handler
{
    public class Shared : YZServiceHandler
    {
        private readonly SharedService _sharedSrv;
        private readonly ProcessService _procSrv;
        private readonly ProjectService _projSrv;

        public Shared()
        {
            _sharedSrv = new SharedService();
            _procSrv = new ProcessService();
            _projSrv = new ProjectService();
        }
        /// <summary>
        /// 取得簽核腳色
        /// </summary>
        /// <param name="context"></param>
        /// <returns></returns>
        public object getBPRoleUser(HttpContext context)
        {
            var yzReq = new YZRequest(context);
            var cocode = yzReq.GetString("rolecocode", "A");
            var roleid = yzReq.GetString("roleid");
            var members = _bpmSrv.GetBPRoleUser(cocode, roleid);
            var data = members.Select(m => new
            {
                userId = m.UserAccount,
                userName = m.UserDisplayName
            });

            return JsonConvert.SerializeObject(data);
        }
        /// <summary>
        /// 取得會簽人員資訊
        /// </summary>
        /// <param name="context"></param>
        /// <returns></returns>
        public object GetCoSigns(HttpContext context)
        {
            var yzReq = new YZRequest(context);
            var data = yzReq.GetFromPostData<CoSignPostModel>();
            var result = new SelectCoSignService().GetCoSigns(data.formCocode, data.userids);

            return result;
        }
        /// <summary>
        /// 刪除表單
        /// </summary>
        /// <param name="context"></param>
        /// <returns></returns>
        public object DeleteForm(HttpContext context)
        {
            var yzReq = new YZRequest(context);
            var data = yzReq.GetFromPostData<HandleFormModel>();

            using (var conn = _bpmClientSrv.GetConnection())
            {
                if (data.taskid.HasValue)
                {
                    try
                    {
                        _bpmClientSrv.HandleTask(conn, data.taskid.Value, Topco.Utility.Services.TaskAction.Delete);
                    }
                    catch (BPM.BPMException bpmEx)
                    {
                        switch (bpmEx.ExceptionType)
                        {
                            case BPM.BPMExceptionType.TaskDeleteErrPermDenied:
                                _logSrv.Log(Topco.Utility.Services.LogLevel.Warning, bpmEx, string.Format("{0}刪除表單失敗，啟用共用帳號協助刪除", conn.UID));
                                using (var svConn = _bpmClientSrv.GetConnection(_configSrv.GetSetting("BPMServerName"), _configSrv.GetSetting("BPMServerUID"), _configSrv.GetSetting("BPMServerPWD"), _configSrv.GetSetting("BPMServerPort")))
                                {
                                    _bpmClientSrv.HandleTask(svConn, data.taskid.Value, Topco.Utility.Services.TaskAction.Delete);
                                }
                                break;
                            default:
                                throw bpmEx;
                        }
                    }

                    try
                    {
                        _sharedSrv.DoExtAfterFormDelete(data.taskid.Value);
                    }
                    catch (Exception ex)
                    {
                        _bpmSrv.CancelDelete(data.taskid.Value);
                        throw ex;
                    }
                    return null;

                }

                if (!string.IsNullOrEmpty(data.dfaftid))
                {
                    _bpmClientSrv.DeleteDraft(conn, data.dfaftid);
                }
            }
            return null;
        }
        /// <summary>
        /// 設定關卡補充資訊
        /// </summary>
        /// <param name="context"></param>
        /// <returns></returns>
        public object SetExtraStepInfo(HttpContext context)
        {
            var yzReq = new YZRequest(context);
            var data = yzReq.GetFromPostData<ExtraStepDataModel>();

            _sharedSrv.SetExtraStepInfo(data);

            return null;
        }
        public object OrderEmp(HttpContext context)
        {
            try
            {
                var yzReq = new YZRequest(context);
                var data = yzReq.GetFromPostData<OrderEmpModel>();
                var consignData = data.empnos.Split(';').Select(x => new APP_EFORM_COSIGN
                {
                    CosignUser = x
                });

                data.empnos = _procSrv.GetBPCoSignAllUsers(consignData);
                return data;
            }
            catch (Exception ex)
            {
                var errMsg = string.Empty;
                _logSrv.Log(Topco.Utility.Services.LogLevel.Information, ex, errMsg);
                throw ex;
            }
        }
        public object GetPermission(HttpContext context)
        {
            try
            {
                var yzReq = new YZRequest(context);
                var qData = yzReq.GetFromPostData<PermissionQueryModel>();

                qData.Empno = qData.Empno ?? LoginUser.UserID;
                qData.Detpno = qData.Detpno ?? LoginUser.UserDeptNo;

                using (var ee = _dbSrv.CreateExecutionEngine(Topco.DAL.Services.DB.ConnStringEnum.BPMDBConnString))
                {
                    var isCheck = _sharedSrv.HasCheckFormPermission(ee, qData);

                    if (!isCheck)
                    {
                        return new PermissionModel
                        {
                            AllowCopy = "Y",
                            AllowPrint = "Y",
                            AllowReadFiles = "Y",
                            AllowReadForm = "Y"
                        };
                    }

                    return _sharedSrv.GetFormPermission(ee, qData);
                }
            }
            catch (Exception ex)
            {
                _logSrv.Log(Topco.Utility.Services.LogLevel.Information, ex);
                throw ex;
            }
        }
        /// <summary>
        /// 取得對應的表單簽核歷程
        /// </summary>
        /// <param name="context"></param>
        public object SignHistory(HttpContext context)
        {
            try
            {
                var yzReq = new YZRequest(context);
                var data = yzReq.GetFromPostData<HandleFormModel>();

                if (data == null || !data.taskid.HasValue) return null;

                return _sharedSrv.GetSignHistory(data.taskid.Value);
            }
            catch (Exception ex)
            {
                _logSrv.Log(Topco.Utility.Services.LogLevel.Information, ex);
            }
            return null;
        }
        /// <summary>
        /// 取得附加檔案相關資訊
        /// </summary>
        /// <param name="context"></param>
        /// <returns></returns>
        public object AttachFileInfo(HttpContext context)
        {
            try
            {
                var yzReq = new YZRequest(context);
                var data = yzReq.GetFromPostData<HandleFormModel>();

                if (data == null || !data.taskid.HasValue) return null;

                return _sharedSrv.GetAttachFileInfo(data.taskid.Value, data.BindTable, data.BindColumn);
            }
            catch (Exception ex)
            {
                _logSrv.Log(Topco.Utility.Services.LogLevel.Information, ex);
            }
            return null;
        }
        /// <summary>
        /// 送LOG資訊給GrayLog
        /// </summary>
        /// <param name="context"></param>
        /// <returns></returns>
        public void SendLog(HttpContext context)
        {
            try
            {
                var yzReq = new YZRequest(context);
                var data = yzReq.GetFromPostData<LogModel>();

                _logSrv.Log(data.Level, data.Message);
            }
            catch (Exception ex)
            {
                _logSrv.Log(Topco.Utility.Services.LogLevel.Information, ex);
            }
        }
        /// <summary>
        /// 取得使用者資訊
        /// </summary>
        /// <param name="context"></param>
        /// <returns></returns>
        public object UserInfo(HttpContext context)
        {
            try
            {
                var yzReq = new YZRequest(context);
                var assignDeptno = yzReq.GetString("deptno", string.Empty);
                var tamSrv = new TAMService();

                using (var ee = _dbSrv.CreateExecutionEngine(Topco.DAL.Services.DB.ConnStringEnum.JPSConnString))
                {
                    var infos = tamSrv.GetUserProfiles(ee, LoginUser.CoCode, LoginUser.UserID);

                    if (string.IsNullOrEmpty(assignDeptno)) return infos.FirstOrDefault();

                    return infos.FirstOrDefault(x => x.UserDeptNo == assignDeptno);
                }
            }
            catch (Exception ex)
            {
                _logSrv.Log(Topco.Utility.Services.LogLevel.Information, ex);
            }
            return null;
        }
        /// <summary>
        /// 透過表單連結取得附加檔案資訊
        /// </summary>
        /// <param name="context"></param>
        /// <returns></returns>
        public object GetFormFilesInfo(HttpContext context)
        {
            try
            {
                var yzReq = new YZRequest(context);
                var data = yzReq.GetFromPostData<FormFilesInfoQueryModel>();

                return _sharedSrv.GetFormFilesInfo(data);
            }
            catch (Exception ex)
            {
                _logSrv.Log(Topco.Utility.Services.LogLevel.Information, ex);
            }
            return null;
        }
        /// 將剛發出的流程回朔至指定流程
        /// </summary>
        /// <param name="context"></param>
        /// <returns></returns>
        public object StepRollBack(HttpContext context)
        {
            var taskId = string.Empty;
            var stepId = string.Empty;
            var result = new Result
            {
                success = false,
                msg = PageLangs.Get("StepRollBackException", "流程處理失敗，請通知資訊單位人員")
            };

            try
            {
                var yzReq = new YZRequest(context);
                var data = yzReq.GetFromPostData<TaskInfoModel>();

                taskId = Convert.ToString(data.TaskID.Value);
                stepId = Convert.ToString(data.StepID.Value);

                if (_bpmSrv.StepRollBack(data.TaskID.Value, data.StepID.Value)) return new Result { success = true };

            }
            catch (Exception ex)
            {
                _logSrv.Log(Topco.Utility.Services.LogLevel.Warning, ex, string.Format("TaskID={0},StepID={1}", taskId, stepId));
            }

            return result;
        }
        /// <summary>
        /// 取得專案簽核人資料
        /// </summary>
        /// <param name="context"></param>
        /// <returns></returns>
        public object GetSignUsers(HttpContext context)
        {
            var yzReq = new YZRequest(context);
            var postData = yzReq.GetFromPostData<ProjectQueryModel>();
            try
            {
                var result = _projSrv.GetSignUsers(postData, context.Request.UrlReferrer.Query);
                return new Result
                {
                    success = true,
                    msg = string.Join(";", result.Select(x => x.EmpNo))
                };
            }
            catch (Exception ex)
            {
                _logSrv.Log(Topco.Utility.Services.LogLevel.Information, ex, JsonConvert.ToString(postData));
                return new Result
                {
                    success = false,
                    msg = ex.Message
                };
            }
        }
    }
}