using BPM.Client;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using Topco.DAL;
using Topco.DAL.Services.Encrypt;
using Topco.Utility.Services;

namespace Topco.Process
{
    public class BPMClientService : Utility.Services.IBPMClientService
    {
        private readonly IEncryptService _encrySrv;
        private readonly IConfigService _configSrv;

        public string BPMIP { get { return _configSrv.GetSetting("BPMIP"); } }
        public string BPMPort { get { return _configSrv.GetSetting("BPMPort"); } }
        public string BPMAC { get { return _configSrv.GetSetting("BPMAC"); } }
        public string BPMPWD { get { return _configSrv.GetSetting("BPMPWD"); } }

        public BPMClientService()
        {
            _encrySrv = new EncryptService();
            _configSrv = new ConfigService();
        }

        public BPMConnection GetConnection()
        {
            return GetConnection(BPMIP, BPMAC, BPMPWD, BPMPort);
        }

        public BPMConnection GetConnection(string ip, string uid, string pwd, int port = 1580, bool isDecrypt = true)
        {
            var result = new BPMConnection();

            if (isDecrypt) pwd = _encrySrv.Decrypt(pwd);

            result.Open(ip, uid, pwd, port);

            return result;
        }

        public BPMConnection GetConnection(string ip, string uid, string pwd, string port, bool isDecrypt = true)
        {
            if (int.TryParse(port, out var p)) return GetConnection(ip, uid, pwd, p, isDecrypt);

            return GetConnection(ip, uid, pwd);
        }

        public string GetMemberFullName(string cocode, string empno)
        {
            throw new NotImplementedException();
        }

        public string GetMemberFullName(BPMConnection conn, string cocode, string empno)
        {
            throw new NotImplementedException();
        }

        public string GetMemberFullName(string cocode, string deptno, string empno)
        {
            throw new NotImplementedException();
        }

        public string GetMemberFullName(BPMConnection conn, string cocode, string deptno, string empno)
        {
            throw new NotImplementedException();
        }

        public MemberCollection GetRoleMember(string cocode, string roleName)
        {
            throw new NotImplementedException();
        }

        public MemberCollection GetRoleMember(BPMConnection conn, string cocode, string roleName)
        {
            throw new NotImplementedException();
        }

        public PostResult PostForm(BPMConnection conn, string processName, string actionName, string recevierFullName, params DataTable[] dts)
        {
            throw new NotImplementedException();
        }

        public PostResult PostForm<T>(BPMConnection conn, string procName, string cocode, string applyDeptno, string applyUserId, T formData, APP_EFORM_COMMON commonData = null)
        {
            throw new NotImplementedException();
        }

        public void HandleTask(BPMConnection conn, int taskid, TaskAction action)
        {
            throw new NotImplementedException();
        }

        public void DeleteDraft(BPMConnection conn, string draftGuid)
        {
            throw new NotImplementedException();
        }
    }
}
