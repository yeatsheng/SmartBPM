using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Topco.Process
{
    public enum BPChainHandleType
    {
        //BPChain Model以FoodChain Report Line為基礎, 按以下幾種型態做為條件.
        Customized = 0,         //直接傳入簽核歷程 (ex. 01162;01110;01005)
        TargetDeptType = 1,     //往上到達的部門類別(群、處、部)
        UpperDeptLevel = 2,     //往上到達的部門層數(1、2、3)
        TargetUser = 3,         //往上值到某人.(這種用法通常只有最頂層有用)
        TargetRankType = 4,     //設定到哪個管理層級. 
        UpperRankLevel = 5,     //往上幾層管理層級數.
        UpperPeopleCount = 6    //往上取得幾個"人".
    }
}
