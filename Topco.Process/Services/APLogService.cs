using System;
using Topco.Utility.Services;

namespace Topco.Process
{
    public class APLogService : ILogService
    {
        private readonly IBPMClientService _bpmConn;
        private readonly ILogService _logSrv;

        public APLogService()
        {
            _bpmConn = new BPMClientService();
            _logSrv = new BPMLogService(_bpmConn.GetConnection());
        }

        public void Log(LogLevel logLevel, string message)
        {
            _logSrv.Log(logLevel, message);
        }

        public void Log(LogLevel logLevel, string message, params object[] args)
        {
            _logSrv.Log(logLevel, message, args);
        }

        public void Log(LogLevel logLevel, Exception exception, string message = "")
        {
            _logSrv.Log(logLevel, exception, message);
        }

        public void Log(LogLevel logLevel, Exception exception, string message, params object[] args)
        {
            _logSrv.Log(logLevel, exception, message, args);
        }
    }
}
