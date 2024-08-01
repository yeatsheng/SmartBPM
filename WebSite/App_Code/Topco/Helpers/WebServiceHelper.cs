using System.IO;
using System.Web.Services.Description;
using Microsoft.CSharp;
using System.CodeDom.Compiler;
using System.CodeDom;
using System.Net;
using System.Text;
using System;

/// <summary>  
/// 動態調用WebService  
/// </summary>  
/// <param name="url">WebService網址</param>  
/// <param name="classname">類明</param>  
/// <param name="methodname">方法名(模組名)</param>  
/// <param name="args">參數列表</param>  
/// <returns>object</returns>  
class WebServiceHelper
{
    public static object InvokeWebService(string url, string classname, string methodname, object[] args)
    {
        string @namespace = "ServiceBase.WebService.DynamicWebLoad";
        if (classname == null || classname == "")
        {
            classname = WebServiceHelper.GetClassName(url);
        }
        //取得服務描述語言(WSDL)(WSDL)  
        WebClient wc = new WebClient();
        Stream stream = wc.OpenRead(url + "?WSDL");
        ServiceDescription sd = ServiceDescription.Read(stream);
        ServiceDescriptionImporter sdi = new ServiceDescriptionImporter();
        sdi.AddServiceDescription(sd, "", "");
        CodeNamespace cn = new CodeNamespace(@namespace);
        //產生客戶端代理類語法  
        CodeCompileUnit ccu = new CodeCompileUnit();
        ccu.Namespaces.Add(cn);
        sdi.Import(cn, ccu);
        CSharpCodeProvider csc = new CSharpCodeProvider();
        ICodeCompiler icc = csc.CreateCompiler();
        //設定編輯器的參數  
        CompilerParameters cplist = new CompilerParameters();
        cplist.GenerateExecutable = false;
        cplist.GenerateInMemory = true;
        cplist.ReferencedAssemblies.Add("System.dll");
        cplist.ReferencedAssemblies.Add("System.XML.dll");
        cplist.ReferencedAssemblies.Add("System.Web.Services.dll");
        cplist.ReferencedAssemblies.Add("System.Data.dll");
        //編輯代理類  
        CompilerResults cr = icc.CompileAssemblyFromDom(cplist, ccu);
        if (true == cr.Errors.HasErrors)
        {
            System.Text.StringBuilder sb = new StringBuilder();
            foreach (CompilerError ce in cr.Errors)
            {
                sb.Append(ce.ToString());
                sb.Append(System.Environment.NewLine);
            }
            throw new Exception(sb.ToString());
        }
        //產生代理實例,並調用方法  
        System.Reflection.Assembly assembly = cr.CompiledAssembly;
        Type t = assembly.GetType(@namespace + "." + classname, true, true);
        object obj = Activator.CreateInstance(t);
        System.Reflection.MethodInfo mi = t.GetMethod(methodname);
        return mi.Invoke(obj, args);
    }

    private static string GetClassName(string url)
    {
        string[] parts = url.Split('/');
        string[] pps = parts[parts.Length - 1].Split('.');
        return pps[0];
    }
} 
