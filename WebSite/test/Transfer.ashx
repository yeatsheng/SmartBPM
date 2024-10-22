<%@ WebHandler Language="C#" Class="YZApp_ClientData" %>

using System;
using System.Web;
using System.Text;
using System.Data;
using System.Data.SqlClient;
using System.Collections;
using System.Collections.Generic;
using BPM;
using BPM.Client;

public class YZApp_ClientData : IHttpHandler
{
    public void ProcessRequest(HttpContext context)
    {
        YZRequest request = new YZRequest(context);
        JsonItem rv = new JsonItem();
        int stepid = request.GetInt32("pid");
        string FullName = "";
        using (BPMConnection cn = new BPMConnection())
        {
            cn.WebOpen();
            FullName = cn.GetLoginUserPositions()[0].FullName;
        }
        using (BPMConnection cn = new BPMConnection())
        {
            cn.Open("192.168.1.117", "sa", "", 1593);

            BPMProcStep.Transfer(cn, stepid, FullName, "");
            BPMProcStep step = BPMProcStep.LoadNextSteps(cn, stepid)[0];
            stepid = step.StepID;
        }
        rv["success"] = true;
        rv["pid"] = stepid.ToString();
        context.Response.Write(rv.ToString());
    }

    public bool IsReusable
    {
        get
        {
            return false;
        }
    }
}