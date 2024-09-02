using BPM.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;

/// <summary>
///YZMFAHelper 的摘要说明
/// </summary>
public static class YZMFAHelper
{
    //開發者帳號
    public static string MFAEnable = ConfigurationManager.AppSettings["MFAEnable"] == null
        ? "N"
        : ConfigurationManager.AppSettings["MFAEnable"];

    /// <summary>
    /// 取得使用者MFAEnable
    /// </summary>
    public static bool CheckMFAEnable(string Account)
    {
        try
        {
            string BpmServer = ConfigurationManager.AppSettings["BPMServerName"];
            string BpmServerAccount = ConfigurationManager.AppSettings["BPMAccount"];
            string BpmServerPassword = ConfigurationManager.AppSettings["BPMPwd"];
            int BpmServerPort = Convert.ToInt32(ConfigurationManager.AppSettings["BPMServerPort"]);
            if (MFAEnable == "N")
                return false;
            using (BPMConnection bcn = new BPMConnection())
            {
                bcn.Open(BpmServer, BpmServerAccount, BpmServerPassword, BpmServerPort);
                if (bcn.IsOpen)
                {
                    User u = User.FromAccount(bcn, Account);
                    string UserMFAEnable = u.ExtAttributes["MFAEnable"].ToString();
                    if (string.IsNullOrEmpty(MFAEnable))
                        return false;
                    else
                    {
                        try
                        {
                            return Convert.ToBoolean(UserMFAEnable);
                        }
                        catch
                        {
                            return false;
                        }
                    }
                }
                else
                {
                    return false;
                }
            }
        }
        catch
        {
            return false;
        }
    }


    /// <summary>
    /// 取得使用者MFASecret
    /// </summary>
    public static string GetMFASecret(string Account)
    {
        try
        {
            string BpmServer = ConfigurationManager.AppSettings["BPMServerName"];
            string BpmServerAccount = ConfigurationManager.AppSettings["BPMAccount"];
            string BpmServerPassword = ConfigurationManager.AppSettings["BPMPwd"];
            int BpmServerPort = Convert.ToInt32(ConfigurationManager.AppSettings["BPMServerPort"]);
            using (BPMConnection bcn = new BPMConnection())
            {
                bcn.Open(BpmServer, BpmServerAccount, BpmServerPassword, BpmServerPort);
                if (bcn.IsOpen)
                {
                    User u = User.FromAccount(bcn, Account);
                    string MFASecret = u.ExtAttributes["MFASecret"].ToString();
                    return MFASecret;
                }
                else
                {
                    return "";
                }
            }
        }
        catch
        {
            return "";
        }
    }

    /// <summary>
    /// 更新使用者MFASecret
    /// </summary>
    public static void UpdateUserMFASecret(string Account, string Secret)
    {
        try
        {
            string BpmServer = ConfigurationManager.AppSettings["BPMServerName"];
            string BpmServerAccount = ConfigurationManager.AppSettings["BPMAccount"];
            string BpmServerPassword = ConfigurationManager.AppSettings["BPMPwd"];
            int BpmServerPort = Convert.ToInt32(ConfigurationManager.AppSettings["BPMServerPort"]);
            using (BPMConnection bcn = new BPMConnection())
            {
                bcn.Open(BpmServer, BpmServerAccount, BpmServerPassword, BpmServerPort);
                if (bcn.IsOpen)
                {
                    User u = User.FromAccount(bcn, Account);
                    u.ExtAttributes["MFASecret"] = Secret;
                    User.Update(bcn, Account, u);
                }
            }
        }
        catch
        {
        }
    }
}