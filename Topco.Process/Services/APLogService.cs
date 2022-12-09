using System;
using System.Linq;
using Topco.DAL.Services.DB;
using Topco.Utility.Services;

namespace Topco.Process
{
    public class APLogService : ILogService
    {
        private readonly IDbService _dbSrv;
        private readonly BatchClientService _bpmSrv;
        private readonly BPM.Client.BPMConnection _bpmConn;

        public APLogService(BPM.Client.BPMConnection bpmConn = null)
        {
            _dbSrv = new DbService();
            _bpmSrv = new BatchClientService();
            _bpmConn = bpmConn;

            if(_bpmConn == null)
            {
                _bpmConn = new BatchClientService().GetConnection();
            }
        }

        public void Dispose()
        {
            if (_bpmConn != null) _bpmConn.Close();
        }

        public void Log(LogLevel logLevel, string message)
        {
            Log(logLevel, message, null);
        }

        public void Log(LogLevel logLevel, string message, params object[] args)
        {
            Log(logLevel, null, message, args);
        }

        public void Log(LogLevel logLevel, Exception exception, string message = "")
        {
            Log(logLevel, exception, message, null);
        }

        public void Log(LogLevel logLevel, Exception exception, string message, params object[] args)
        {
            var sql = @"
                INSERT INTO [dbo].[BPMSysAppLog]([ObjectID],[LogDate],[ClientIP],[UserAccount],[Action],[ActParam1],[ActParam2],[ActParam3],[TickUsed],[Succeed],[Error])
                VALUES(@ObjectID,GETDATE(),@ClientIP,@UserAccount,@Action,@ActParam1,@ActParam2,@ActParam3,@TickUsed,@Succeed,@Error)
            ";
            var error = string.Empty;
            if (!string.IsNullOrEmpty(message)) error += $"{message}\r\n";
            if (exception != null)
            {
                error += $"{exception.Message}\r\n";
                error += $"{exception.StackTrace}\r\n";
            }
            if (args != null && args.Any())
            {
                foreach (var arg in args)
                {
                    var props = arg.GetType().GetProperties();
                    foreach (var prop in props)
                    {
                        error += $"Name:{prop.Name} Value:{prop.GetValue(arg, null)}\r\n";
                    }
                }
            }

            var sqlParams = new
            {
                ObjectID = Guid.NewGuid(),
                ClientIP = string.Empty,
                UserAccount = string.Empty,
                Action = string.Empty,
                ActParam1 = string.Empty,
                ActParam2 = string.Empty,
                ActParam3 = string.Empty,
                TickUsed = 0,
                Succeed = (logLevel == LogLevel.Critical || logLevel == LogLevel.Warning || logLevel == LogLevel.Error) ? false : true,
                Error = error,
            };

            using (var ee = _dbSrv.CreateExecutionEngine(_bpmConn, ConnStringEnum.BPMDBConnString))
            {
                ee.Execute(sql, sqlParams);
            }
        }

    }
}
