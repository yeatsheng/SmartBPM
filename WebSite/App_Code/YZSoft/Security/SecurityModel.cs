using System;
using System.Collections.Generic;
using System.Web;

/// <summary>
///dWaterWellKnowPermision 的摘要說明

/// </summary>
public enum SecurityModel
{
    RBAC, //RBAC權限模型
    Role,  //角色權限模型（例如：流程小組權限模型）
    Empty
}
