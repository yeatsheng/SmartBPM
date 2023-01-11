using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

public class ExtraStepDataModel
{
    public int TaskID { get; set; }
    public int StepID { get; set; }
    public bool? HasReportTo { get; set; }
}