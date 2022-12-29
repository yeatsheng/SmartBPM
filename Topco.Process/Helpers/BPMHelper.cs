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
    /// <summary>
    /// BPM擴充處理
    /// </summary>
    public class BPMHelper
    {
        /// <summary>
        /// 取得BPM部門資訊
        /// </summary>
        /// <param name="cocode"></param>
        /// <param name="empno"></param>
        /// <returns></returns>
        public static OU GetOU(string cocode, string empno)
        {
            var member = GetMember(cocode, empno);
            if (member == null) return new OU();

            return member.ParentOU;
        }
        /// <summary>
        /// 取得BPM人員資訊
        /// </summary>
        /// <param name="cocode"></param>
        /// <param name="empno"></param>
        /// <returns></returns>
        public static Member GetMember(string cocode, string empno)
        {
            var logsrv = new APLogService();
            var members = OrgSvr.SearchMember(empno, 100, false);

            if (members.Count == 0)
            {
                logsrv.Log(LogLevel.Information, string.Format("GetMember查無此人資料: cocode={0},empno={1}", cocode, empno));
                return new Member();
            }

            foreach (Member member in members)
            {
                if (!member.ParentOU.Code.StartsWith(cocode)) continue;

                return member;
            }

            logsrv.Log(LogLevel.Information, string.Format("GetMember查無此人在該公司資料: cocode={0},empno={1}", cocode, empno));

            return members[0];
        }
        /// <summary>
        /// 取得BPM部門代號
        /// </summary>
        /// <param name="cocode"></param>
        /// <param name="empno"></param>
        /// <returns></returns>
        public static string GetDeptno(string cocode, string empno)
        {
            return GetOU(cocode, empno).Code.Split('-').LastOrDefault();
        }
        /// <summary>
        /// 取得BPM腳色人員資料
        /// </summary>
        /// <param name="cocode"></param>
        /// <param name="roleId"></param>
        /// <returns></returns>
        public static MemberCollection GetBPRoleUser(string cocode, string roleId)
        {
            var result = new MemberCollection();
            var code = string.Format("{0}-00000", cocode);
            var company = OU.TryGetOUFromCode(code);
            var roleFullName = string.Format("{0}/{1}", company.FullName, roleId);
            var members = Role.FromFullName(roleFullName).Members;

            foreach (Member member in members)
            {
                if (member.FullName.Contains(company.FullName)) result.Add(member);
            }

            return result;
        }
    }
}
