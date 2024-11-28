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
        private readonly BPMService _bpmSrv;

        public Shared()
        {
            _sharedSrv = new SharedService();
            _procSrv = new ProcessService();
            _projSrv = new ProjectService();
            _bpmSrv = new BPMService();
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
            LoginUser = new TAMService(context).LoginUser;

            #region 刪除暫存表單
            if (!string.IsNullOrEmpty(data.dfaftid) && !data.taskid.HasValue && !data.stepid.HasValue)
            {
                var isSuccess = _bpmSrv.DeleteDraft(data.dfaftid);
                var msg = isSuccess ? PageLangs.Get("DeleteFormMsg2", "刪除成功") : PageLangs.Get("DeleteFormMsg1", "刪除表單失敗");
                return new HandlerResultModel
                {
                    success = isSuccess,
                    msg = msg
                };
            }
            #endregion

            if (!data.taskid.HasValue || !data.stepid.HasValue)
            {
                var info = "刪除表單失敗：無完整對應資料可以進行處理 ";
                if (data.taskid.HasValue) info += string.Format("taskid:{0} ", data.taskid.Value);
                if (data.stepid.HasValue) info += string.Format("stepid:{0} ", data.stepid.Value);
                _logSrv.Log(Topco.Utility.Services.LogLevel.Information, info);
                return new HandlerResultModel
                {
                    msg = PageLangs.Get("DeleteFormMsg1", "刪除表單失敗")
                };
            }

            var stepInfo = _bpmSrv.GetProcStep(data.taskid.Value, data.stepid.Value);

            if (stepInfo.OwnerAccount != LoginUser.UserID && stepInfo.AgentAccount != LoginUser.UserID && stepInfo.ConsignOwnerAccount != LoginUser.UserID)
            {
                _logSrv.Log(Topco.Utility.Services.LogLevel.Information, string.Format("{0}刪除表單失敗：非表單當前簽核人員", LoginUser.UserID));
                return new HandlerResultModel
                {
                    msg = PageLangs.Get("DeleteFormMsg1", "刪除表單失敗")
                };
            }

            if (stepInfo == null)
            {
                _logSrv.Log(Topco.Utility.Services.LogLevel.Information, string.Format("{0}刪除表單失敗：查無對應表單流程資料 taskid:{1},stepid:{2}", LoginUser.UserID, data.taskid.Value, data.stepid.Value));
                return new HandlerResultModel
                {
                    msg = PageLangs.Get("DeleteFormMsg1", "刪除表單失敗")
                };
            }

            using (var conn = _bpmClientSrv.GetConnection())
            {
                var bpmProc = new BPM.Client.BPMProcess();
                bpmProc.Load(conn, stepInfo.ProcessName, Version.Parse(stepInfo.ProcessVersion));

                var matchNode = bpmProc.Nodes.FirstOrDefault(x => x.Name == stepInfo.NodeName);

                if (matchNode == null)
                {
                    _logSrv.Log(Topco.Utility.Services.LogLevel.Information, string.Format("{0}刪除表單失敗：抓取不到對應的流程檔案節點資訊 taskid:{1},stepid:{2},ProcessName:{3},Version:{4},NodeName:{5}"
                        , LoginUser.UserID, data.taskid.Value, data.stepid.Value, stepInfo.ProcessName, stepInfo.ProcessVersion, stepInfo.NodeName));
                    return new HandlerResultModel
                    {
                        msg = PageLangs.Get("DeleteFormMsg1", "刪除表單失敗")
                    };
                }

                var jsonPermission = Newtonsoft.Json.Linq.JValue.FromObject(matchNode).Value<Newtonsoft.Json.Linq.JArray>("Permision");
                var nodePermission = YZJsonHelper.JsonDeserialize<List<string>>(jsonPermission.ToString());

                if (!nodePermission.Contains("Abort") && !nodePermission.Contains("Delete"))
                {
                    _logSrv.Log(Topco.Utility.Services.LogLevel.Information, string.Format("{0}刪除表單失敗：該關卡沒有開啟刪除設定 taskid:{1},stepid:{2},ProcessName:{3},Version:{4},NodeName:{5}"
                       , LoginUser.UserID, data.taskid.Value, data.stepid.Value, stepInfo.ProcessName, stepInfo.ProcessVersion, stepInfo.NodeName));
                    return new HandlerResultModel
                    {
                        msg = PageLangs.Get("DeleteFormMsg1", "刪除表單失敗")
                    };
                }

                #region 刪除表單任務
                try
                {
                    _bpmClientSrv.HandleTask(conn, data.taskid.Value, Topco.Utility.Services.TaskAction.Delete);
                }
                catch (BPM.BPMException bpmEx)
                {
                    switch (bpmEx.ExceptionType)
                    {
                        case BPM.BPMExceptionType.TaskDeleteErrPermDenied:
                            _logSrv.Log(Topco.Utility.Services.LogLevel.Warning, bpmEx, string.Format("{0}刪除表單({1})失敗，啟用共用帳號協助刪除", LoginUser.UserID, data.taskid.Value));
                            using (var svConn = _bpmClientSrv.GetConnection(_configSrv.GetSetting("BPMServerName"), _configSrv.GetSetting("BPMServerUID"), _configSrv.GetSetting("BPMServerPWD"), _configSrv.GetSetting("BPMServerPort")))
                            {
                                _bpmClientSrv.HandleTask(svConn, data.taskid.Value, Topco.Utility.Services.TaskAction.Delete);
                            }
                            break;
                        default:
                            throw bpmEx;
                    }
                }
                #endregion
            }

            #region 刪除表單後，需要額外做的資料異動處理
            try
            {
                _sharedSrv.DoExtAfterFormDelete(data.taskid.Value);
            }
            catch (Exception ex)
            {
                _logSrv.Log(Topco.Utility.Services.LogLevel.Information, string.Format("{0}刪除表單後，額外做的資料異動處理失敗 taskid:{1}", LoginUser.UserID, data.taskid.Value));
                _bpmSrv.CancelDelete(data.taskid.Value);
                return new HandlerResultModel
                {
                    msg = PageLangs.Get("DeleteFormMsg1", "刪除表單失敗")
                };
            }
            #endregion

            return new HandlerResultModel
            {
                success = true,
                msg = PageLangs.Get("DeleteFormMsg2", "刪除成功")
            };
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

                if (data.StepID.HasValue) stepId = Convert.ToString(data.StepID.Value);

                if (_bpmSrv.StepRollBack(data.TaskID, data.StepID)) return new Result { success = true };

            }
            catch (Exception ex)
            {
                _logSrv.Log(Topco.Utility.Services.LogLevel.Warning, ex, string.Format("TaskID={0},StepID={1}", taskId, stepId));
            }

            return result;
        }
        /// <summary>
        /// 取得階層主管關卡所有簽核人員
        /// </summary>
        /// <param name="context"></param>
        /// <returns></returns>
        public object GetFoodChainAllUsers(HttpContext context)
        {
            try
            {
                var yzReq = new YZRequest(context);
                var formid = yzReq.GetString("formid", string.Empty);
                var cocode = yzReq.GetString("cocode", string.Empty);
                var bpChainId = yzReq.GetString("bpChainId", string.Empty);
                var initialDeptno = yzReq.GetString("initialDeptno", string.Empty);
                var initialUserId = yzReq.GetString("initialUserId", string.Empty);
                var appendUserId = yzReq.GetString("appendUserId", string.Empty);

                return _procSrv.GetFoodChainAllUsers(cocode: cocode, formid: formid, bpChainId: bpChainId, initialDeptno: initialDeptno, initialUserId: initialUserId, appendUserId: appendUserId);
            }
            catch (Exception ex)
            {
                _logSrv.Log(Topco.Utility.Services.LogLevel.Information, ex);
                throw ex;
            }
        }
        /// <summary>
        /// 將關卡轉交給當前登入人員
        /// </summary>
        /// <param name="context"></param>
        /// <returns></returns>
        public object TransferLoginUser(HttpContext context)
        {
            var nextStepId = _bpmSrv.Transfer(stepId: int.Parse(pid));
            return new
            {
                success = true,
                pid = nextStepId
            };
        }
    }
}