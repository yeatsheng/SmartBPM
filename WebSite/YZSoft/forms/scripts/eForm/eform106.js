var formId = "FRM106";
window.onload = function () {
    // 要設置藍色顏色的所有 radio 按鈕的名稱
    var radioNames = ["OurSideIdentityOptions", "ContractTypeIdOptions", "ContractTargetOptions"];

    // 迭代每個 radio 名稱，設置相應的 radio 按鈕文本顏色為藍色
    radioNames.forEach(function (name) {
        var radioButtons = document.querySelectorAll('[name="' + name + '"]');
        radioButtons.forEach(function (radioButton) {
            radioButton.style.color = 'blue';
        });
    });
};

$(document).ready(function () {
    debugger;
   
    //CodeReview調整
    TOPCO.FnAfterRecedeApply = function (data) {
        try {
            //退件給申請人事件
            //寫主旨
            return folioValInsert(data);
        } catch (error) {
            //console.error('An error occurred in FnAfterRecedeApply:', error);

            return false;
        }
    }

    TOPCO.FnAfterRecedeOther = function (data) {
        try {
            //指定退件人事件
            //寫主旨
            return folioValInsert(data);
        } catch (error) {
            //console.error('An error occurred in FnAfterRecedeOther:', error);
            return false;
        }
    }

});

function folioValInsert(data) {
    TOPCO.tempData = data;

    //點選退件後執行已經更新主旨
    var snValue = data.result.sn;
    //使用暫存方式可以
    var folioVal = $("#hfFolio").val();
    //編碼後再到cs就不會除掉加號
    var encodedFolioVal = encodeURIComponent(folioVal).replace(/%20/g, '+');
    var ajaxUrl = '../../Handlers/eForm106.ashx?method=UpdateFolio&FormInstID=' + snValue + '&folioVal=' + encodedFolioVal;


    var resultDataVal = TOPCO.ajax(ajaxUrl);
   

    return true;
}

function applyDoTransaction(data, idx) {
    var tid = $("#hfDataTid").val();
    var bpStation = $("#hfBpStation").val();
    if (bpStation == "") {
        if (idx == 1) {//送件才新增
            atcSalesmanValue(data);
        }
    }
   
    TOPCO.tempData = data;

    if (!validation(data)) return false;

    //insert
    //使用暫存方式可以，避免退件後還有合約單號重複insert更新到新的contractcode，12/13新增
    //是退件且再申請關卡 不可以執行下一段，漏洞如果再會簽人員就退件hfContractCode一樣是空，重送時負責業務部門會被寫入空6/7新增
    var hfContractCode = $("#hfContractCode").val();
    if (hfContractCode == "" ) {
        var resultData = TOPCO.ajax('../../Handlers/eForm106.ashx?method=ContractCodeDoTransaction', data['FormData']);
        if (bpStation == "" && tid == "") {//只有第一關卡會選擇負責業務，此時寫入即可否則會寫入空值?
            //暫存重開會儲存空
            //TOPCO.setFormValue('FRM106', 'SalesmanDeptNo', globalSalesmanDeptnoValue);//20240529儲存負責業務部門
            //TOPCO.setFormValue('FRM106', 'SalesmanDeptABBV', globalSalesmanDEPTABBVValue);
            //20240607新增，需求選擇2另外儲存底下欄位
            if (globalSALESMANEMPNOValue != "") {
                TOPCO.setFormValue('FRM106', 'SalesmanEmpNo', globalSALESMANEMPNOValue);
                TOPCO.setFormValue('FRM106', 'SalesmanEmpName', globalSALESMANEMPNAMEValue);
                //暫存沒有存到業務部門
                TOPCO.setFormValue('FRM106', 'SalesmanDeptNo', globalSalesmanDeptnoValue);//20240529儲存負責業務部門
                TOPCO.setFormValue('FRM106', 'SalesmanDeptABBV', globalSalesmanDEPTABBVValue);
            }

        }
        var DestinationUserVal = resultData.cosignusers + ";";
        TOPCO.setFormValue('FRM106', 'DestinationUserA', DestinationUserVal);
        //要新增一段需求=2，儲存自動帶出的值(SalesmanDeptNo、SalesmanDeptABBV)

        //加條件，globalSalesmanDeptnoValue為空代表負責業務沒有點選，需求選項=2會自動帶入負責業務

    }
    


    var resultData = TOPCO.ajax('../../Handlers/eForm106.ashx?method=DoTransaction', data['FormData']);
    if (resultData == null) {
        return false;
    }

    TOPCO.setFormValue('FRM106', 'DestinationUserL', resultData.DestinationUserL);


    //可以加一個是退件在寫入一次欄位內人員
    var tid = $("#hfDataTid").val();//新發時候 tid==''
    if (tid != "" && tid != undefined) {
        //TOPCO.setFormValue('FRM106', 'DestinationUserA', resultData.cosignusers);//除了新發單寫入會簽人員其餘時間會寫入空
    } else {
        var DestinationUserVal = resultData.cosignusers + ";";
        TOPCO.setFormValue('FRM106', 'DestinationUserA', DestinationUserVal);
    }

    //原先會簽人員邏輯只在負責業務與申請人不同時啟用，底下新增欄位：若有值就寫入
    if (resultData.cosignusers != "") {
        var DestinationUserVal = resultData.cosignusers + ";";
        TOPCO.setFormValue('FRM106', 'DestinationUserA', DestinationUserVal);
    }
    var frm106 = data['FormData']['FRM106'];
    var frm106D1b;

   
    //var frm106 = data['FormData']['FRM106'];
    //var frm106D1b;
    //不使用固定1000
    //var OtherSideFullNameValue = '';
    //for (var i = 0; i < 1000; i++) {
    //    frm106D1b = data['FormData']['FRM106_D1'][i];
    //    if (frm106D1b != undefined && frm106D1b['OtherSideFullName'] != undefined) {
    //        if (OtherSideFullNameValue !== '') {
    //            OtherSideFullNameValue += ', ';
    //        }

    //        OtherSideFullNameValue += frm106D1b['OtherSideFullName'];
    //    }
    //}
    //CodeReview調整
    var OtherSideFullNameValue = '';
    var frm106D1Array = data['FormData']['FRM106_D1'];
    var frm106D1Length = frm106D1Array.length;
    var fullNames = [];

    for (var i = 0; i < frm106D1Length; i++) {
        var frm106D1b = frm106D1Array[i];
        if (frm106D1b != undefined && frm106D1b['OtherSideFullName'] != undefined) {
            fullNames.push(frm106D1b['OtherSideFullName']);
        }
    }

    OtherSideFullNameValue = fullNames.join(', ');


    var OurSideIdentityId = frm106['OurSideIdentityId'];//對方身分
    var ContractTargetId = frm106['ContractTargetId'];//標的
    var ContractTypeId = frm106['ContractTypeId'];//保密非保密(NOTK/K)
    var space = ' ';


    //rblTypeId2C非接單後發包=2,NonOrderType function無法儲存
    var TypeId2C = frm106['TypeId2C'];
    if (TypeId2C == "2") {

        var NonOrderType = frm106['NonOrderType'];
        var NonOrderTypeId = frm106['NonOrderTypeId'];
        if (NonOrderTypeId == "2A") {
            TOPCO.setFormValue('FRM106', "NonOrderType", "內部顧問");
        }
        if (NonOrderTypeId == "2B") {

            TOPCO.setFormValue('FRM106', "NonOrderType", "產學合作");
        }
        if (NonOrderTypeId == "2C") {

            TOPCO.setFormValue('FRM106', "NonOrderType", "其他");
        }
    }

    //1B
    if (OurSideIdentityId == "1" && ContractTargetId == "B") {

    }
    //2a 參考rblIsSpotDistributionExclusive是Y/N，寫入SpotDistributionExclusiveItemId欄位值為Y1、Y2、Y3
    var IsSpotDistributionExclusive = frm106['IsSpotDistributionExclusive'];
    var SpotDistributionExclusiveItemId = frm106['SpotDistributionExclusiveItemId'];
    if (IsSpotDistributionExclusive == "Y") {
        if (SpotDistributionExclusiveItemId == "1") {
            TOPCO.setFormValue('FRM106', "SpotDistributionExclusiveItemId", "Y1");
        }
        if (SpotDistributionExclusiveItemId == "2") {
            TOPCO.setFormValue('FRM106', "SpotDistributionExclusiveItemId", "Y2");
        }
        if (SpotDistributionExclusiveItemId == "3") {
            TOPCO.setFormValue('FRM106', "SpotDistributionExclusiveItemId", "Y3");
        }
    }

    var IsCommAgencyExclusive = frm106['IsCommAgencyExclusive'];
    var CommAgencyExclusiveItemId = frm106['CommAgencyExclusiveItemId'];
    if (IsCommAgencyExclusive == "Y") {
        if (CommAgencyExclusiveItemId == "1") {
            TOPCO.setFormValue('FRM106', "CommAgencyExclusiveItemId", "Y1");
        }
        if (CommAgencyExclusiveItemId == "2") {
            TOPCO.setFormValue('FRM106', "CommAgencyExclusiveItemId", "Y2");
        }
        if (CommAgencyExclusiveItemId == "3") {
            TOPCO.setFormValue('FRM106', "CommAgencyExclusiveItemId", "Y3");
        }
    }

    //3D
    if (OurSideIdentityId == "3" && ContractTargetId == "D") {
        var LeaseSubjectMatterId = frm106['LeaseSubjectMatterId'];
        if (LeaseSubjectMatterId == "1") {
            TOPCO.setFormValue('FRM106', "LeaseSubjectMatter", "不動產");
        }

    }
    //5A
    if (OurSideIdentityId === "5" && ContractTargetId === "A") {
        var OurInvoiceObjectId = frm106['OurInvoiceObjectId'];
        var OurInvoiceObject = '';

        switch (OurInvoiceObjectId) {
            case "1":
                OurInvoiceObject = "通路商";
                break;
            case "2":
                OurInvoiceObject = "消費者";
                break;
            case "3":
                OurInvoiceObject = "其他";
                break;
            default:
            // 如果OurInvoiceObjectId不符合上述情況，你可以在這裡處理一個預設值。
        }

        if (OurInvoiceObject !== '') {
            TOPCO.setFormValue('FRM106', "OurInvoiceObject", OurInvoiceObject);
        }
    }

    /*var titleFolio = "合約撰擬及審閱單 - ";*/
    var titleFolio = valueText["titleFolioText"];
    TOPCO.setFormValue('APP_EFORM_COMMON', 'Folio', titleFolio);
    TOPCO.setFormValue('FRM106', 'SalesmanDeptNo', frm106['SalesmanDeptNo']);

    if (ContractTypeId == "K") {//保密合約
        TOPCO.setFormValue('FRM106', 'ContractType', valueText["ConfidentialValueText"]);//保密合約改'保密'
        TOPCO.setFormValue('FRM106', "ContractName", valueText["ConfidentialValueText"]);//此欄位也儲存"保密"字樣
        var FolioK = titleFolio + OtherSideFullNameValue + space + valueText["ConfidentialValueText"];
        TOPCO.setFormValue('APP_EFORM_COMMON', 'Folio', FolioK);
    }
    else if (ContractTypeId == "NOTK") {//非保密合約
        TOPCO.setFormValue('FRM106', 'ContractType', valueText["ContractNameNOTKValueText"]);
        if (OurSideIdentityId == "1" && ContractTargetId == "A") {
            var Folio1A = titleFolio + OtherSideFullNameValue + space + frm106['ContractName'] + space + frm106['TransPattern1A'] + space + frm106['TransPattern1A_OtherDesc'] + frm106['ProductName1A'];
            TOPCO.setFormValue('APP_EFORM_COMMON', 'Folio', Folio1A);
        }
        else if (OurSideIdentityId == "1" && ContractTargetId == "B") {
            var Folio1B = titleFolio + OtherSideFullNameValue + " " + frm106['ContractName'] + " " + frm106['ProjectName'];
            TOPCO.setFormValue('APP_EFORM_COMMON', 'Folio', Folio1B);
        }
        else if (OurSideIdentityId == "1" && ContractTargetId == "C") {
            var Folio1C = titleFolio + OtherSideFullNameValue + " " + frm106['ContractName'] + " " + frm106['OurWorkContent'] + frm106['OurWorkContent_OtherDesc'] + frm106['OurWorkContentDeviceName'] + frm106['OurWorkContentCapacity'] + frm106['OurWorkContentSite'] + frm106['OurWorkContentCorTreatmentPlant'];
            TOPCO.setFormValue('APP_EFORM_COMMON', 'Folio', Folio1C);
        }
        else if (OurSideIdentityId == "2" && ContractTargetId == "A") {
            var Folio2A = titleFolio + OtherSideFullNameValue + " " + frm106['ContractName'] + " " + frm106['TransPattern2A'] + " " + frm106['TransPattern2A_OtherDesc'] + frm106['ProductName2A'];
            TOPCO.setFormValue('APP_EFORM_COMMON', 'Folio', Folio2A);
        }
        else if (OurSideIdentityId == "2" && ContractTargetId == "B") {
            var Folio2B = titleFolio + OtherSideFullNameValue + " " + frm106['ContractName'] + " " + frm106['OwnerProjectName'];
            TOPCO.setFormValue('APP_EFORM_COMMON', 'Folio', Folio2B);
        }
        else {
            var FolioAll = titleFolio + OtherSideFullNameValue + space + frm106['ContractName'];
            TOPCO.setFormValue('APP_EFORM_COMMON', 'Folio', FolioAll);
        }
    }
    else {
        var FolioAll = titleFolio + OtherSideFullNameValue + space + frm106['ContractName'];
        TOPCO.setFormValue('APP_EFORM_COMMON', 'Folio', FolioAll);
    }

    /*var bpStation = $("#hfBpStation").val();*/
    if (bpStation == '' && tid == "") {//新發單+沒退件過
        var originalTextElement = document.getElementById('lblContractUseTimes');
        var value = originalTextElement.textContent;
        var cleanedValue = value.replace(/[\[\]"]/g, ''); // 移除方括號和雙引號
        var targetNumber = parseFloat(cleanedValue);

        //寫入筆數
        //退件後重發單不需要再寫一次筆數，此為新發單
        TOPCO.setFormValue('FRM106', 'ContractUseTimes', targetNumber);//這種方式要pageload有databind才能存

        //申請人非負責業務送單時將負責業務加入第一位會簽人員
        //var applyEmpno = YZSoft.LoginUser.Account;
        if (frm106['ContractRequirementId'] != "2") {
            //需求不等於2比對負責業務跟申請人寫入，需求等於2在選案號的時候已經寫入，否則寫入欄位只會剩負責業務
            if (YZSoft.LoginUser.Account != frm106['SalesmanEmpNo']) {
                //配合使用TOPCO.appendCosignUsers DestinationUserA工號後面需要分號，寫入時加上
                var DestinationUserVal = frm106['SalesmanEmpNo'] + ";";
                TOPCO.setFormValue('FRM106', 'DestinationUserA', DestinationUserVal);
            }
        }
        
    }
    if (bpStation == '' && tid != "") { //退件
        var originalTextElement = document.getElementById('lblContractUseTimes');
        var value = originalTextElement.textContent;
        var cleanedValue = value.replace(/[\[\]"]/g, ''); // 移除方括號和雙引號
        var targetNumber = parseFloat(cleanedValue);
    }

    //1207新增-需求等於[新約]1、[不接續前一案號]3不儲存立案人
    var ContractRequirementId = frm106['ContractRequirementId'];
    if (ContractRequirementId == "1" || ContractRequirementId == "3") {

        var space = "";
        TOPCO.setFormValue('FRM106', 'FilerNo', space);
        TOPCO.setFormValue('FRM106', 'FilerName', space);

        const lblContractUseTimes = document.getElementById('lblContractUseTimes');

        // 判断元素是否存在
        if (lblContractUseTimes) {
            debugger;
            // 獲取元素的文本内容
            const textContent = lblContractUseTimes.textContent;
            // 從文本内容中提取[]中的值
            const match = textContent.match(/\[(\d+)\]/);
            // 判斷是否匹配成功
            if (match) {
                // 獲取匹配到的值
                const valueInsideBrackets = match[1];
                // 將值设置到指定字段中
                TOPCO.setFormValue('FRM106', 'ContractUseTimes', valueInsideBrackets);
                //除存案號
                if (data.FormData.FRM106.ContractCode == '')
                    data.FormData.FRM106.ContractCode = $('#atcContractCode_txt_Text').val();
                TOPCO.setFormValue('FRM106', 'ContractCode', $('#atcContractCode_txt_Text').val());
                
            }
            if (bpStation == "B") { 
                //2024/03/13測試關卡B寫入1 需求是1、3才寫入1
                TOPCO.setFormValue('FRM106', 'ContractUseTimes', "1");
            }
            
        }

    }
    return true;

}

//單獨將update status4移出來，其餘變更contract表方式不變
function toDOupdateCONTRACT(Title, CoCode, LegalTaker, LegalTakerName) {

    // 錯誤 var tr33 = data.FormData.FRM106.ContractRequirementId;
    var caseNumberElement = document.getElementById('CaseNumber');
    var caseNumberValue = caseNumberElement.textContent || caseNumberElement.innerText;
    var secretTitle = "";

    //取得文件的radiobutton所選值
    var radioButtons = document.querySelectorAll('input[name="rblContractTypeId"]');
    var selectedValue;
    for (var i = 0; i < radioButtons.length; i++) {
        if (radioButtons[i].checked) {
            selectedValue = radioButtons[i].value;
            break;
        }
    }
    if (selectedValue !== undefined) {
        if (selectedValue == "K") {
            secretTitle = "保密";
        }
        else {
            secretTitle = Title;
        }

    } else {
        secretTitle = Title;
    }

    

    if (caseNumberElement) {
        //20240612test
        //var resultData = TOPCO.ajax('../../Handlers/eForm106.ashx?method=DoTransaction&caseNumberElement=' + caseNumberValue);
        var resultData = TOPCO.ajax('../../Handlers/eForm106.ashx?method=UPDATEtoCONTRACTCONTRACT&caseNumberElement=' + caseNumberValue + '&Title=' + secretTitle + '&CoCode=' + CoCode + '&LegalTaker=' + LegalTaker + '&LegalTakerName=' + LegalTakerName);

    }
    
}
function approveDoTransaction(data,action) {
    TOPCO.tempData = data;

    if (action == '送件') {
        var resultData = TOPCO.ajax('../../Handlers/eForm106.ashx?method=DoTransaction', data['FormData']);
    }
    var resultData1 = TOPCO.ajax('../../Handlers/eForm106.ashx?method=DoTransaction', data['FormData']);


    var bpStation = $("#hfBpStation").val();
    /*var ContractCode = frm106['ContractCode'];*/
    if (bpStation == "FINISH" ) {//1212新增，更新合約用印狀態，20240327移除關卡"L"的條件(階層主管不需要更新用印狀態5)


        // 获取具有ID为"CaseNumber"的元素
        var caseNumberElement = document.getElementById("CaseNumber");
        var COCODE = "A";
        // 检查元素是否存在
        if (caseNumberElement) {
            // 获取元素的文本内容（即元素的值）
            var caseNumberValue = caseNumberElement.textContent || caseNumberElement.innerText;
            //var url = '../../Handlers/eForm106.ashx?method=SQLUpdate&cocode=' + COCODE + '&ContractCode=' + caseNumberValue;
            var resultDataVal = TOPCO.ajax('../../Handlers/eForm106.ashx?method=SQLUpdate&cocode=' + COCODE + '&ContractCode=' + caseNumberValue);

        }
    }


    ////法務主管(B)關卡 且 「需求」選擇"既有合約(續約、增補、終止)-接續前一案號" 且 有合約資料：應更新SignetStatus = 
    //if (bpStation == "B") {
    //    if (caseNumberElement) {
    //        // 获取元素的文本内容（即元素的值）
    //        var caseNumberValue = caseNumberElement.textContent || caseNumberElement.innerText;
    //        //var url = '../../Handlers/eForm106.ashx?method=SQLUpdate&cocode=' + COCODE + '&ContractCode=' + caseNumberValue;
    //        var resultDataVal = TOPCO.ajax('../../Handlers/eForm106.ashx?method=SQLUpdate&cocode=' + COCODE + '&ContractCode=' + caseNumberValue);

    //    }
    //}

    //20240528approve寫入欄位值
    var frm106 = data['FormData']['FRM106'];
    var frm106D1b;


    var OtherSideFullNameValue = '';

    for (var i = 0; i < 1000; i++) {
        frm106D1b = data['FormData']['FRM106_D1'][i];
        if (frm106D1b != undefined && frm106D1b['OtherSideFullName'] != undefined) {
            if (OtherSideFullNameValue !== '') {
                OtherSideFullNameValue += ', ';
            }

            OtherSideFullNameValue += frm106D1b['OtherSideFullName'];
        }
    }


    var OurSideIdentityId = frm106['OurSideIdentityId'];//對方身分
    var ContractTargetId = frm106['ContractTargetId'];//標的
    var ContractTypeId = frm106['ContractTypeId'];//保密非保密(NOTK/K)
    var space = ' ';


    //rblTypeId2C非接單後發包=2,NonOrderType function無法儲存
    var TypeId2C = frm106['TypeId2C'];
    if (TypeId2C == "2") {

        var NonOrderType = frm106['NonOrderType'];
        var NonOrderTypeId = frm106['NonOrderTypeId'];
        if (NonOrderTypeId == "2A") {
            TOPCO.setFormValue('FRM106', "NonOrderType", "內部顧問");
        }
        if (NonOrderTypeId == "2B") {

            TOPCO.setFormValue('FRM106', "NonOrderType", "產學合作");
        }
        if (NonOrderTypeId == "2C") {

            TOPCO.setFormValue('FRM106', "NonOrderType", "其他");
        }
    }

    //1B
    if (OurSideIdentityId == "1" && ContractTargetId == "B") {

    }
    //2a 參考rblIsSpotDistributionExclusive是Y/N，寫入SpotDistributionExclusiveItemId欄位值為Y1、Y2、Y3
    var IsSpotDistributionExclusive = frm106['IsSpotDistributionExclusive'];
    var SpotDistributionExclusiveItemId = frm106['SpotDistributionExclusiveItemId'];
    if (IsSpotDistributionExclusive == "Y") {
        if (SpotDistributionExclusiveItemId == "1") {
            TOPCO.setFormValue('FRM106', "SpotDistributionExclusiveItemId", "Y1");
        }
        if (SpotDistributionExclusiveItemId == "2") {
            TOPCO.setFormValue('FRM106', "SpotDistributionExclusiveItemId", "Y2");
        }
        if (SpotDistributionExclusiveItemId == "3") {
            TOPCO.setFormValue('FRM106', "SpotDistributionExclusiveItemId", "Y3");
        }
    }

    var IsCommAgencyExclusive = frm106['IsCommAgencyExclusive'];
    var CommAgencyExclusiveItemId = frm106['CommAgencyExclusiveItemId'];
    if (IsCommAgencyExclusive == "Y") {
        if (CommAgencyExclusiveItemId == "1") {
            TOPCO.setFormValue('FRM106', "CommAgencyExclusiveItemId", "Y1");
        }
        if (CommAgencyExclusiveItemId == "2") {
            TOPCO.setFormValue('FRM106', "CommAgencyExclusiveItemId", "Y2");
        }
        if (CommAgencyExclusiveItemId == "3") {
            TOPCO.setFormValue('FRM106', "CommAgencyExclusiveItemId", "Y3");
        }
    }

    //3D
    if (OurSideIdentityId == "3" && ContractTargetId == "D") {
        var LeaseSubjectMatterId = frm106['LeaseSubjectMatterId'];
        if (LeaseSubjectMatterId == "1") {
            TOPCO.setFormValue('FRM106', "LeaseSubjectMatter", "不動產");
        }

    }
    //5A
    if (OurSideIdentityId === "5" && ContractTargetId === "A") {
        var OurInvoiceObjectId = frm106['OurInvoiceObjectId'];
        var OurInvoiceObject = '';

        switch (OurInvoiceObjectId) {
            case "1":
                OurInvoiceObject = "通路商";
                break;
            case "2":
                OurInvoiceObject = "消費者";
                break;
            case "3":
                OurInvoiceObject = "其他";
                break;
            default:
            // 如果OurInvoiceObjectId不符合上述情況，你可以在這裡處理一個預設值。
        }

        if (OurInvoiceObject !== '') {
            TOPCO.setFormValue('FRM106', "OurInvoiceObject", OurInvoiceObject);
        }
    }

    /*var titleFolio = "合約撰擬及審閱單 - ";*/
    var titleFolio = valueText["titleFolioText"];
    TOPCO.setFormValue('APP_EFORM_COMMON', 'Folio', titleFolio);

    if (ContractTypeId == "K") {//保密合約
        TOPCO.setFormValue('FRM106', 'ContractType', valueText["ConfidentialValueText"]);//保密合約改'保密'
        TOPCO.setFormValue('FRM106', "ContractName", valueText["ConfidentialValueText"]);//此欄位也儲存"保密"字樣
        var FolioK = titleFolio + OtherSideFullNameValue + space + valueText["ConfidentialValueText"];
        TOPCO.setFormValue('APP_EFORM_COMMON', 'Folio', FolioK);
    }
    else if (ContractTypeId == "NOTK") {//非保密合約
        TOPCO.setFormValue('FRM106', 'ContractType', valueText["ContractNameNOTKValueText"]);
        if (OurSideIdentityId == "1" && ContractTargetId == "A") {
            var Folio1A = titleFolio + OtherSideFullNameValue + space + frm106['ContractName'] + space + frm106['TransPattern1A'] + space + frm106['TransPattern1A_OtherDesc'] + frm106['ProductName1A'];
            TOPCO.setFormValue('APP_EFORM_COMMON', 'Folio', Folio1A);
        }
        else if (OurSideIdentityId == "1" && ContractTargetId == "B") {
            var Folio1B = titleFolio + OtherSideFullNameValue + " " + frm106['ContractName'] + " " + frm106['ProjectName'];
            TOPCO.setFormValue('APP_EFORM_COMMON', 'Folio', Folio1B);
        }
        else if (OurSideIdentityId == "1" && ContractTargetId == "C") {
            var Folio1C = titleFolio + OtherSideFullNameValue + " " + frm106['ContractName'] + " " + frm106['OurWorkContent'] + frm106['OurWorkContent_OtherDesc'] + frm106['OurWorkContentDeviceName'] + frm106['OurWorkContentCapacity'] + frm106['OurWorkContentSite'] + frm106['OurWorkContentCorTreatmentPlant'];
            TOPCO.setFormValue('APP_EFORM_COMMON', 'Folio', Folio1C);
        }
        else if (OurSideIdentityId == "2" && ContractTargetId == "A") {
            var Folio2A = titleFolio + OtherSideFullNameValue + " " + frm106['ContractName'] + " " + frm106['TransPattern2A'] + " " + frm106['TransPattern2A_OtherDesc'] + frm106['ProductName2A'];
            TOPCO.setFormValue('APP_EFORM_COMMON', 'Folio', Folio2A);
        }
        else if (OurSideIdentityId == "2" && ContractTargetId == "B") {
            var Folio2B = titleFolio + OtherSideFullNameValue + " " + frm106['ContractName'] + " " + frm106['OwnerProjectName'];
            TOPCO.setFormValue('APP_EFORM_COMMON', 'Folio', Folio2B);
        }
        else {
            var FolioAll = titleFolio + OtherSideFullNameValue + space + frm106['ContractName'];
            TOPCO.setFormValue('APP_EFORM_COMMON', 'Folio', FolioAll);
        }
    }
    else {
        var FolioAll = titleFolio + OtherSideFullNameValue + space + frm106['ContractName'];
        TOPCO.setFormValue('APP_EFORM_COMMON', 'Folio', FolioAll);
    }

    /*var bpStation = $("#hfBpStation").val();*/
    if (bpStation == '' && tid == "") {//新發單+沒退件過
        var originalTextElement = document.getElementById('lblContractUseTimes');
        var value = originalTextElement.textContent;
        var cleanedValue = value.replace(/[\[\]"]/g, ''); // 移除方括號和雙引號
        var targetNumber = parseFloat(cleanedValue);

        //寫入筆數
        //退件後重發單不需要再寫一次筆數，此為新發單
        TOPCO.setFormValue('FRM106', 'ContractUseTimes', targetNumber);//這種方式要pageload有databind才能存

        //申請人非負責業務送單時將負責業務加入第一位會簽人員
        //var applyEmpno = YZSoft.LoginUser.Account;
        if (YZSoft.LoginUser.Account != frm106['SalesmanEmpNo']) {
            var DestinationUserVal = frm106['SalesmanEmpNo'] + ";";
            TOPCO.setFormValue('FRM106', 'DestinationUserA', DestinationUserVal);
        }
        //if (frm106['ContractRequirementId'] != '2') {//需求不等於2再比對申請人跟業務，等於2會自動寫入所選案號原先的會簽人員
            
        //}
        
    }
    if (bpStation == '' && tid != "") { //退件
        var originalTextElement = document.getElementById('lblContractUseTimes');
        var value = originalTextElement.textContent;
        var cleanedValue = value.replace(/[\[\]"]/g, ''); // 移除方括號和雙引號
        var targetNumber = parseFloat(cleanedValue);
    }

    //1207新增-需求等於[新約]1、[不接續前一案號]3不儲存立案人
    var ContractRequirementId = frm106['ContractRequirementId'];
    if (ContractRequirementId == "1" || ContractRequirementId == "3") {
        var space = "";
        TOPCO.setFormValue('FRM106', 'FilerNo', space);
        TOPCO.setFormValue('FRM106', 'FilerName', space);

        const lblContractUseTimes = document.getElementById('lblContractUseTimes');


        if (lblContractUseTimes) {
            const textContent = lblContractUseTimes.textContent;
            const match = textContent.match(/\[(\d+)\]/);
            if (match) {
                const valueInsideBrackets = match[1];
                TOPCO.setFormValue('FRM106', 'ContractUseTimes', valueInsideBrackets);
                //除存案號
                if (data.FormData.FRM106.ContractCode == '')
                    data.FormData.FRM106.ContractCode = $('#atcContractCode_txt_Text').val();
                TOPCO.setFormValue('FRM106', 'ContractCode', $('#atcContractCode_txt_Text').val());

            }
            if (bpStation == "B") {
                //2024/03/13測試關卡B寫入1 需求是1、3才寫入1
                TOPCO.setFormValue('FRM106', 'ContractUseTimes', "1");
            }

        }

    }

    return true;
}

function addD1Row() {

    var grid = agent.findGridFromTableName('', 'FRM106_D1');//取得BPM明細物件
    grid.appendBlock(0);//增加一行明細
}

function delD1Row(obj) {
    var grid = agent.findGridFromTableName('', 'FRM106_D1');//取得BPM明細物件
    var $btn = $(obj);//取得所按下的刪除按鈕物件
    var no = parseInt($btn.parent().parent().find('td').first().find('span').html());//取得XGridLineNo編號
    grid.deleteBlocks(no - 1, 1);//刪除該行資料列
}

function validation(data) {

    if (validateMsg === undefined) return true;
    var msg = '';

    var msgConfirm = '';
    var frm106 = data['FormData']['FRM106'];

    var attachmentsContainer = document.getElementById("uceFormFileUpload_attAttachFiles");
    var attachmentItems = attachmentsContainer.getElementsByClassName("yz-xform-field-attachments-item");
    // 計算數量
    var attachmentCount = attachmentItems.length;

    var bpStation = $("#hfBpStation").val();
    if (bpStation == 'B') {
        if (frm106['LegalEmpNo'] == '') {
            msg += (validateMsg['atcLegalEmpNoValue'] + '\n');
            result = false;
        }
    }

    if (bpStation == 'D') {
        msgConfirm += (validateMsg['Notice2Value'] + '\n');
        result = window.confirm(msgConfirm);
        //result = true;

        // 判斷使用者是否點擊了取消
        if (!result) {
            //console.log("使用者點擊了取消");
            return false;
        }

        //if (attachmentCount > 0) {
        //    msgConfirm += (validateMsg['Notice2Value'] + '\n');
        //    result = window.confirm(msgConfirm);
        //    //result = true;

        //    // 判斷使用者是否點擊了取消
        //    if (!result) {
        //        //console.log("使用者點擊了取消");
        //        return false;
        //    }

        //}


    }
    //動作：需求等於2選擇合約案號後，將合約案號及負責業務刪除重新選擇導致負責業務沒有抓取到值
    var salesmanTxtValue = $('#atcSalesman_txt_Text').val();
    if (frm106['SalesmanEmpNo'] == '' && salesmanTxtValue == "") {
        msg += (validateMsg['atcSalesmanEmpNoValue'] + '\n');
        result = false;
    }
    if (!frm106['OurSideItemId'].includes('1')) {
        msg += (validateMsg['chkOurSideItemIdAValue'] + '\n');
        result = false;
    }
    if (frm106['OurSideItemId'].includes('2')) {
        if (frm106['OurSideItemDesc'] == '') {
            msg += (validateMsg['txtOurSideItemDescValue'] + '\n');
            result = false;
        }
    }
    if (frm106['ContractEffectiveDate'] == '') {
        msg += (validateMsg['txtContractEffectiveDateValue'] + '\n');
        result = false;
    }


    if (frm106['FormInstID'] == "" || frm106['FormInstID'] == undefined) {//無單號是新發單
        if (frm106['ContractRequirementId'] == '2') {
            if (frm106['ContractCode'] == '') {
                msg += (validateMsg['atcContractCodeValue'] + '\n');
                result = false;
            }
        }
        if (frm106['ContractRequirementId'] != '2') {//需求
            //判斷不同條件前先判斷文件是否有選擇
            if (frm106['ContractTypeId'] == '') {
                msg += (validateMsg['chkContractTypeValue'] + '\n');
                result = false;
            }
            else {//再來看是保密還是非保密
                if (frm106['ContractTypeId'] == 'NOTK') {
                    //if (frm106['ContractName'] == '') {
                    //    msg += (validateMsg['txtContractNameValue'] + '\n');
                    //    result = false;
                    //}
                    //if (frm106['ContractTargetId'] == '') {
                    //    msg += (validateMsg['txtContractTargetIdValue'] + '\n');
                    //    result = false;
                    //}
                    if (frm106['ContractTargetId'] == 'F') {
                        if (frm106['ContractTarget_OtherDesc'] == '') {
                            msg += (validateMsg['txtContractTarget_OtherDescValue'] + '\n');
                            result = false;
                        }
                    }
                }
            }
            

        }


        if (frm106['ContractTypeId'] == 'NOTK') {
            if (frm106['ContractName'] == '') {
                msg += (validateMsg['txtContractNameValue'] + '\n');
                result = false;
            }
            if (frm106['ContractTargetId'] == '') {
                msg += (validateMsg['txtContractTargetIdValue'] + '\n');
                result = false;
            }
        }
        if (frm106['OurSideIdentityId'] == '') {
            msg += (validateMsg['txtOurSideIdentityIdValue'] + '\n');
            result = false;
        }
        if (frm106['OurSideIdentityId'] == '6') {
            if (frm106['OurSideIdentity_OtherDesc'] == '') {
                msg += (validateMsg['txtOurSideIdentity_OtherDescValue'] + '\n');
                result = false;
            }
        }

        //1A
        if (frm106['OurSideIdentityId'] == '1' && frm106['ContractTargetId'] == 'A') {
            if (frm106['TransPatternId1A'] == '') {
                msg += (validateMsg['rblTransPatternId1AValue'] + '\n');
                result = false;
            }
            if (frm106['TransPatternId1A'] == '4') {
                if (frm106['TransPattern1A_OtherDesc'] == '') {
                    msg += (validateMsg['TransPattern1A_OtherDescValue'] + '\n');
                    result = false;
                }
            }
            if (frm106['ProductName1A'] == '') {
                msg += (validateMsg['txtProductName1AValue'] + '\n');
                result = false;
            }
            if (frm106['Supplier'] == '') {
                msg += (validateMsg['txtSupplierValue'] + '\n');
                result = false;
            }
            if (frm106['DeliveryDateAndPrice'] == '') {
                msg += (validateMsg['rblDeliveryDateAndPriceIdValue'] + '\n');
                result = false;
            }
            if (frm106['PaymentTerms1A'] == '') {
                msg += (validateMsg['allPaymentTermsValue'] + '\n');
                result = false;
            }
            if (frm106['DeliveryDateAndPriceId'] == '2') {//單次交易合約
                if (frm106['DeliveryDateAndPriceDeliveryDate'] == '') {//交貨日
                    msg += (validateMsg['dtpDeliveryDateAndPriceDeliveryDateValue'] + '\n');
                    result = false;
                }
                if (frm106['DeliveryDateAndPriceExtaxPrice'] == '') {//未稅金額
                    msg += (validateMsg['txtDeliveryDateAndPriceExtaxPriceValue'] + '\n');
                    result = false;
                }
                if (attachmentCount < 1) {//附件數量
                    msg += (validateMsg['AttachFilesValue_1A'] + '\n');
                    result = false;
                }
            }
            if (frm106['DeliveryDateAndPriceId'] == '3') {//其他必填text
                if (frm106['DeliveryDateAndPrice_OtherDesc'] == '') {
                    msg += (validateMsg['txtDeliveryDateAndPrice_OtherDescValue'] + '\n');
                    result = false;
                }
            }

            if (frm106['OurResponsibilitiesId1A'] == '') {
                msg += (validateMsg['chkOurResponsibilitiesId1AValue'] + '\n');
                result = false;
            }
            if (frm106['OurResponsibilitiesId1A'].includes('4')) {
                if (frm106['OurResponsibilities1A_OtherDesc'] == '') {
                    msg += (validateMsg['OtherDesc'] + '\n'); //請填寫其他
                    result = false;
                }
            }

            if (frm106['OurResponsibilitiesId1A'].includes('3')) {
                if (frm106['OurResponsibilitiesStartDate1A'] == '' || frm106['OurResponsibilitiesEndDate1A'] == '') {//開始
                    msg += (validateMsg['dtpOurResponsibilitiesStartDate1AValue'] + '\n');
                    result = false;
                }
                //if (frm106['OurResponsibilitiesStartDate1A'] > frm106['OurResponsibilitiesEndDate1A']) {
                //    msg += (validateMsg['checkdateSE'] + '\n');//日期比大小
                //    result = false;
                //}
            }

            if (frm106['QualityBasisId1A'] == '') {
                msg += (validateMsg['chkQualityBasisId1AValue'] + '\n');
                result = false;
            }
            if (frm106['QualityBasisId1A'] == '3') {
                if (frm106['QualityBasis1A_OtherDesc'] == '') {
                    msg += (validateMsg['txtQualityBasis1A_OtherDescValue'] + '\n');
                    result = false;
                }
            }
            //if (frm106['IsHasCustomerUsePeriod'] == '') {
            //    msg += (validateMsg['rblIsHasCustomerUsePeriodValue'] + '\n');
            //    result = false;
            //}
            if (frm106['IsSetLimitofOurTotalLiability1A'] == '') {
                msg += (validateMsg['rblIsSetLimitofOurTotalLiability1AValue'] + '\n');
                result = false;
            }
            if (frm106['IsHasCustomerUsePeriod'] == 'Y') {//如為寄庫交易，客戶領用期限
                if (frm106['CustomerUsePeriodAfterDeliveryDesc'] == '') {
                    msg += (validateMsg['txtCustomerUsePeriodAfterDeliveryDescValue'] + '\n');
                    result = false;
                }
            }
            if (frm106['IsSetLimitofOurTotalLiability1A'] == 'Y') {
                if (frm106['LimitofOurTotalLiabilityDesc1A'] == '') {
                    msg += (validateMsg['txtLimitofOurTotalLiabilityDesc1AValue'] + '\n'); //請填寫上限
                    result = false;
                }
            }
            //20240402新增需求選項=2、3且沒有其他附件控卡時，控卡請上傳原約
            if (frm106['ContractRequirementId'] == '2' || frm106['ContractRequirementId'] == '3') {

                if (attachmentCount < 1) {//附件數量
                    msg += (validateMsg['alertMsgValue'] + '\n');
                    result = false;
                }
            }
        }

        //1B
        else if (frm106['OurSideIdentityId'] == '1' && frm106['ContractTargetId'] == 'B') {
            if (frm106['ProjectName'] == '') {
                msg += (validateMsg['txtProjectNameValue'] + '\n');
                result = false;
            }
            if (frm106['IsJointBiddingOrContracting'] == '') {
                msg += (validateMsg['rblIsJointBiddingOrContractingValue'] + '\n');
                result = false;
            }
            if (frm106['OurResponsibilitiesId1B'] == '') {
                msg += (validateMsg['chkOurResponsibilitiesId1BValue'] + '\n');
                result = false;
            }
            if (frm106['OurResponsibilitiesId1B'].includes('5')) {
                if (frm106['OurResponsibilitiesStartDate1B'] == '' | frm106['OurResponsibilitiesEndDate1B'] == '') {
                    msg += (validateMsg['DateRange'] + '\n');
                    result = false;
                }
                //if (frm106['OurResponsibilitiesStartDate1B'] > frm106['OurResponsibilitiesEndDate1B']) {
                //    msg += (validateMsg['checkdateSE'] + '\n');//日期比大小
                //    result = false;
                //}
            }
            if (frm106['StartDate1B'] == '' | frm106['EndDate1B'] == '' | frm106['TrialPeriodStartDate'] == '' | frm106['TrialPeriodEndDate'] == '' | frm106['EstimatedAccDate'] == '') {
                msg += (validateMsg['dtpStartDate1BValue'] + '\n');
                result = false;
            }
            //移除日期比大小
            //if (frm106['StartDate1B'] > frm106['EndDate1B'] | frm106['StartDate1B'] > frm106['TrialPeriodStartDate'] | frm106['StartDate1B'] > frm106['TrialPeriodEndDate'] | frm106['StartDate1B'] > frm106['EstimatedAccDate']) {
            //    msg += (validateMsg['checkAllDate'] + '\n');
            //    result = false;
            //}
            if (frm106['CurrentProjectProgress'] == '') {
                msg += (validateMsg['txtCurrentProjectProgressValue'] + '\n');
                result = false;
            }

            if (frm106['ExtaxTotalPrice1B'] == '') {
                msg += (validateMsg['txtExtaxTotalPrice1BValue'] + '\n');
                result = false;
            }
            if (frm106['PricingModelId'] == '') {
                msg += (validateMsg['rblPricingModelIdValue'] + '\n');
                result = false;
            }
            if (frm106['PricingModelId'] == '4') {
                if (frm106['PricingModel_OtherDesc'] == '') {
                    msg += (validateMsg['txtPricingModel_OtherDesc'] + '\n');
                    result = false;
                }
            }
            if (frm106['PaymentTerms1B'] == '') {
                msg += (validateMsg['allPaymentTermsValue'] + '\n'); //請填寫付款條件
                result = false;
            }
            if (frm106['IsHasOwnerPaymentItem'] == '') {
                msg += (validateMsg['rblIsHasOwnerPaymentItemValue'] + '\n');
                result = false;
            }
            if (frm106['IsHasOwnerPaymentItem'] == 'YES') {
                if (frm106['IsOwnerPaymentItemNotedInTheQuotation'] == 'N') {
                    if (frm106['OwnerPaymentItemDesc'] == '') {
                        msg += (validateMsg['txtOwnerPaymentItemDescValue'] + '\n');
                        result = false;
                    }
                }

            }
            //履約擔保
            if (frm106['PerfBondId'] == '') {
                msg += (validateMsg['chkPerfBondIdValue'] + '\n');
                result = false;
            }
            if (frm106['PerfBondId'].includes('1')) {
                if (frm106['PerfBondProjectPeriodQuota'] == '') {
                    msg += (validateMsg['txtPerfBondProjectPeriodQuotaValue'] + '\n');
                    result = false;
                }

                if (frm106['PerfBondProjectPeriod'] == '') {
                    msg += (validateMsg['chkPerfBondProjectPeriodValue'] + '\n');
                    result = false;
                }
                if (frm106['PerfBondProjectPeriod'] == '3') {
                    if (frm106['PerfBondProjectPeriod_OtherDesc'] == '') {
                        msg += (validateMsg['txtPerfBondProjectPeriod_OtherDescValue'] + '\n');
                        result = false;
                    }
                }
            }
            if (frm106['PerfBondId'].includes('2')) {
                if (frm106['PerfBondWarrantyQuota'] == '') {
                    msg += (validateMsg['txtPerfBondWarrantyQuotaValue'] + '\n');
                    result = false;
                }
                if (frm106['PerfBondWarranty'] == '') {
                    msg += (validateMsg['chkPerfBondWarrantyValue'] + '\n');
                    result = false;
                }
                if (frm106['PerfBondWarranty'] == '3') {
                    if (frm106['PerfBondWarranty_OtherDesc'] == '') {
                        msg += (validateMsg['txtPerfBondWarranty_OtherDescValue'] + '\n');
                        result = false;
                    }
                }

            }
            if (frm106['PerfBondId'].includes('3')) {
                if (frm106['PerfBond_OtherDesc'] == '') {
                    msg += (validateMsg['txtPerfBond_OtherDescValue'] + '\n');
                    result = false;
                }
            }

            //是否同意逾期違約金
            if (frm106['IsAgreeLiquidatedDamages'] == '') {
                msg += (validateMsg['rblIsAgreeLiquidatedDamagesValue'] + '\n');
                result = false;
            }
            if (frm106['IsAgreeLiquidatedDamages'] == 'Y') {
                if (frm106['AgreeLiquidatedDamagesDays'] == '') {
                    msg += (validateMsg['txtAgreeLiquidatedDamagesDaysValue'] + '\n');
                    result = false;
                }
            }
            if (frm106['IsAgreeLiquidatedDamages'] == 'Y') {
                if (frm106['AgreeLiquidatedDamagesDaysPerth'] == '') {
                    msg += (validateMsg['txtAgreeLiquidatedDamagesDaysPerthValue'] + '\n');
                    result = false;
                }
            }
            if (frm106['IsAgreeLiquidatedDamages'] == 'Y') {
                if (frm106['AgreeLiquidatedDamagesCumUpperLimitPerth'] == '') {
                    msg += (validateMsg['txtAgreeLiquidatedDamagesCumUpperLimitPerth'] + '\n');
                    result = false;
                }
            }
            //設定我方總賠償責任上限
            if (frm106['IsSetLimitofOurTotalLiability1B'] == '') {
                msg += (validateMsg['rblIsSetLimitofOurTotalLiability1BValue'] + '\n');
                result = false;
            }
            if (frm106['IsSetLimitofOurTotalLiability1B'] == 'Y') {
                if (frm106['LimitofOurTotalLiabilityDesc1B'] == '') {
                    msg += (validateMsg['txtLimitofOurTotalLiabilityDesc1BValue'] + '\n');
                    result = false;
                }
            }
            if (attachmentCount < 2) {
                msg += (validateMsg['AttachFilesValue_1B'] + '\n');
                result = false;
            }
        }

        //1C
        else if (frm106['OurSideIdentityId'] == '1' && frm106['ContractTargetId'] == 'C') {
            if (frm106['OurWorkContentId'] == '') {
                msg += (validateMsg['rblOurWorkContentIdValue'] + '\n');
                result = false;
            }
            if (frm106['OurWorkContentId'] == '1') {
                if (frm106['OurWorkContentDeviceName'] == '') {
                    msg += (validateMsg['txtOurWorkContentDeviceName'] + '\n');
                    result = false;
                }
            }
            if (frm106['OurWorkContentId'] == '2') {
                if (frm106['OurWorkContentCaseFullName'] == '') {
                    msg += (validateMsg['txtOurWorkContentCaseFullName'] + '\n');
                    result = false;
                }
            }
            if (frm106['OurWorkContentId'] == '3') {
                if (frm106['OurWorkContentCapacity'] == '' || frm106['OurWorkContentSite'] == '') {
                    msg += (validateMsg['txtOurWorkContentCapacity'] + '\n');
                    result = false;
                }
            }
            if (frm106['OurWorkContentId'] == '4') {
                if (frm106['OurWorkContentCorTreatmentPlant'] == '') {
                    msg += (validateMsg['txtOurWorkContentCorTreatmentPlant'] + '\n');
                    result = false;
                }
                //20240129— 有顯示（1 + C）區塊 且 「我方工作內容」選擇"廢棄物清除(rblOurWorkContentId=4)" 且 「附加檔案」數量<1，提示「「我方工作內容」選擇廢棄物清除：請上傳處理場許可證!」
                if (attachmentCount < 1) {
                    msg += (validateMsg['AttachFilesValue_1COurWorkContentId'] + '\n');
                    result = false;
                }

            }
            if (frm106['OurWorkContentId'] != '4') {
                //20240402新增需求選項=2、3且沒有其他附件控卡時，控卡請上傳原約
                if (frm106['ContractRequirementId'] == '2' || frm106['ContractRequirementId'] == '3') {
                    if (attachmentCount < 1) {//附件數量
                        msg += (validateMsg['alertMsgValue'] + '\n');
                        result = false;
                    }
                }
            }
            
            if (frm106['OurWorkContentId'] == '6') {
                if (frm106['txtOurWorkContent_OtherDesc'] == '') {
                    msg += (validateMsg['txtOurWorkContent_OtherDescValue'] + '\n');
                    result = false;
                }
            }
            if (frm106['StartDate1C'] == '') {
                msg += (validateMsg['dtpStartDate1CValue'] + '\n');
                result = false;
            }
            if (frm106['EndDate1C'] == '') {
                msg += (validateMsg['dtpStartDate1CValue'] + '\n');
                result = false;
            }
            //if (frm106['StartDate1C'] > frm106['EndDate1C']) {
            //    msg += (validateMsg['checkdateSE'] + '\n');//日期比大小
            //    result = false;
            //}
            if (frm106['ExtaxTotalPrice1C'] == '') {
                msg += (validateMsg['txtExtaxTotalPrice1CValue'] + '\n');
                result = false;
            }
            if (frm106['PaymentTerms1C'] == '') {
                msg += (validateMsg['allPaymentTermsValue'] + '\n');
                result = false;
            }
            if (frm106['IsSetLimitofOurTotalLiability1C'] == '') {
                msg += (validateMsg['rblIsSetLimitofOurTotalLiability1CValue'] + '\n');
                result = false;
            }
            if (frm106['IsSetLimitofOurTotalLiability1C'] == 'Y') {
                if (frm106['LimitofOurTotalLiabilityDesc1C'] == '') {
                    msg += (validateMsg['txtLimitofOurTotalLiabilityDesc1CValue'] + '\n');
                    result = false;
                }
            }
            if (attachmentCount < 1) {
                msg += (validateMsg['AttachFilesValue_1C'] + '\n');
                result = false;
            }

        }

        //2a
        else if (frm106['OurSideIdentityId'] == '2' && frm106['ContractTargetId'] == 'A') {
            if (frm106['TransPatternId2A'] == '') {
                msg += (validateMsg['rblTransPatternId2AValue'] + '\n');
                result = false;
            }
            if (frm106['TransPatternId2A'] == '5') {
                if (frm106['TransPattern2A_OtherDesc'] == '') {
                    msg += (validateMsg['allOtherDescValue'] + '\n');
                    result = false;
                }
            }

            if (frm106['TransPatternId2A'] == '1') {
                if (frm106['SpotDistributionAuthAreaId'] == '') {
                    msg += (validateMsg['chkSpotDistributionAuthAreaIdValue'] + '\n');

                    result = false;
                }
                if (frm106['SpotDistributionAuthAreaId'] == '7') {
                    if (frm106['SpotDistributionAuthArea_OtherDesc'] == '') {//QualityBasis2A_OtherDesc
                        msg += (validateMsg['txtSpotDistributionAuthArea_OtherDescValue'] + '\n');
                        result = false;
                    }
                }
                if (frm106['IsSpotDistributionExclusive'] == '') {
                    msg += (validateMsg['rblIsSpotDistributionExclusiveValue'] + '\n');
                    result = false;
                }
                if (frm106['IsSpotDistributionExclusive'] == 'Y') {
                    if (frm106['SpotDistributionExclusiveItemId'] == '') {
                        msg += (validateMsg['rblSpotDistributionExclusiveItemIdValue'] + '\n');
                        result = false;
                    }
                    if (frm106['SpotDistributionExclusiveItemId'] == '3') {
                        if (attachmentCount < 1) {
                            msg += (validateMsg['AttachFilesValue_2A1'] + '\n');
                            result = false;
                        }
                    }
                    if (frm106['SpotDistributionExclusiveItemId'] == 'Y1') {
                        if (frm106['SpotDistributionExclusiveItem_Y1Desc'] =='') {
                            msg += (validateMsg['alertSpotDistributionExclusiveItem_Y1Desc'] + '\n');
                            result = false;
                        }
                    }
                }
                if (frm106['IsSpotDistributionOperateCompetProd'] == '') {
                    msg += (validateMsg['rblIsSpotDistributionOperateCompetProdValue'] + '\n');
                    result = false;
                }
                if (frm106['IsSpotDistributionOperateCompetProd'] == 'N') {
                    if (frm106['SpotDistributionOperateCompetProdDesc'] == '') {
                        msg += (validateMsg['txtSpotDistributionOperateCompetProdDescValue'] + '\n');
                        result = false;
                    }
                }


            }


            if (frm106['TransPatternId2A'] == '2') {
                if (frm106['CommAgencyAuthorizedAreaId'] == '') {
                    msg += (validateMsg['chkSpotDistributionAuthAreaIdValue'] + '\n');
                    result = false;
                }
                if (frm106['CommAgencyAuthorizedAreaId'] == '7') {
                    if (frm106['CommAgencyAuthorizedArea_OtherDesc'] == '') {
                        msg += (validateMsg['allOtherDescValue'] + '\n');
                        result = false;
                    }
                }
                if (frm106['IsCommAgencyExclusive'] == '') {
                    msg += (validateMsg['rblIsSpotDistributionExclusiveValue'] + '\n');
                    result = false;
                }
                if (frm106['IsCommAgencyExclusive'] == 'Y') {
                    if (frm106['CommAgencyExclusiveItemId'] == '') {
                        msg += (validateMsg['rblSpotDistributionExclusiveItemIdValue'] + '\n');
                        result = false;
                    }
                    if (frm106['CommAgencyExclusiveItemId'] == '3') {
                        if (attachmentCount < 1) {
                            msg += (validateMsg['AttachFilesValue_2A2'] + '\n');
                            result = false;
                        }
                    }
                }
                if (frm106['IsCommAgencyOperateCompetitiveProd'] == '') {
                    msg += (validateMsg['rblIsCommAgencyOperateCompetitiveProdValue'] + '\n');
                    result = false;
                }
                if (frm106['IsCommAgencyOperateCompetitiveProd'] == 'N') {
                    if (frm106['CommAgencyOperateCompetitiveProdDesc'] == '') {
                        msg += (validateMsg['txtSpotDistributionOperateCompetProdDescValue'] + '\n');
                        result = false;
                    }
                }
                if (frm106['CommAgencyTaxCommId'] == '') {
                    msg += (validateMsg['rblCommAgencyTaxCommIdValue'] + '\n');
                    result = false;
                }
                if (frm106['CommAgencyTaxCommId'] == '2') {
                    if (frm106['CommAgencyExtaxOrderAmount'] == '') {
                        msg += (validateMsg['CommAgencyExtaxOrderAmountValue'] + '\n');
                        result = false;
                    }
                }
                if (frm106['CommAgencyTaxCommId'] == '1') {
                    if (frm106['CommAgencyTaxOrderAmount'] == '') {
                        msg += (validateMsg['CommAgencyTaxOrderAmountValue'] + '\n');
                        result = false;
                    }
                }
                if (frm106['CommAgencyPaymentTermId2A'] == '') {
                    msg += (validateMsg['rblCommAgencyPaymentTermId2AValue'] + '\n');
                    result = false;
                }
                if (frm106['CommAgencyPaymentTermId2A'] == '4') {
                    if (frm106['CommAgencyPaymentTerm2A_OtherDesc'] == '' | frm106['CommAgencyPaymentTermDays2A'] == '') {
                        msg += (validateMsg['txtCommAgencyPaymentTerm2A_OtherDescValue'] + '\n');
                        result = false;
                    }
                }
                if (frm106['CommAgencyEffect'] == '') {
                    msg += (validateMsg['txtCommAgencyEffectValue'] + '\n');
                    result = false;
                }
            }
            if (frm106['TransPatternId2A'] == '3' || frm106['TransPatternId2A'] == '4') {
                if (frm106['ProcurementOrOEMDeliveryDateId'] == '') {
                    msg += (validateMsg['rblProcurementOrOEMDeliveryDateIdValue'] + '\n');
                    result = false;
                }
                if (frm106['ProcurementOrOEMDeliveryDateId'] == '2') {
                    if (frm106['ProcurementOrOEMDeliveryDate'] == '') {
                        msg += (validateMsg['dtpProcurementOrOEMDeliveryDateValue'] + '\n');
                        result = false;
                    }
                }
                if (frm106['ProcurementOrOEMDeliveryDateId'] == '3') {
                    if (frm106['ProcurementOrOEMDeliveryDate_OtherDesc'] == '') {
                        msg += (validateMsg['allOtherDescValue'] + '\n');
                        result = false;
                    }

                }
                if (frm106['ProcurementOrOEMPriceItemId'] == '') {
                    msg += (validateMsg['rblProcurementOrOEMPriceItemIdValue'] + '\n');
                    result = false;
                }
                if (frm106['ProcurementOrOEMPriceItemId'] == '2') {
                    if (frm106['ProcurementOrOEMUntaxedAmount'] == '') {
                        msg += (validateMsg['txtProcurementOrOEMUntaxedAmount'] + '\n');
                        result = false;
                    }
                }
            }


            if (frm106['ProductName2A'] == '') {
                msg += (validateMsg['txtProductName2AValue'] + '\n');
                result = false;
            }
            if (frm106['IsProductOriginalFactoryOrMfr'] == 'N') {
                if (frm106['ProductOriginalFactoryOrMfr'] == '') {
                    msg += (validateMsg['txtProductOriginalFactoryOrMfrValue'] + '\n');
                    result = false;
                }
            }
            

            if (frm106['PaymentTerms2A'] == '') {
                msg += (validateMsg['txtPaymentTerms2AValue'] + '\n');
                result = false;
            }

            if (frm106['QualityBasis2AId'] == '') {
                msg += (validateMsg['chkQualityBasis2AIdValue'] + '\n');
                result = false;
            }
            if (frm106['QualityBasis2AId'] == '3') {
                if (frm106['QualityBasis2A_OtherDesc'] == '') {
                    msg += (validateMsg['allOtherDescValue'] + '\n');
                    result = false;
                }
            }
            if (frm106['IsSetLiquidatedDamages'] == '') {
                msg += (validateMsg['rblIsSetLiquidatedDamagesValue'] + '\n');
                result = false;
            }
            if (frm106['IsSetLiquidatedDamages'] == 'Y') {
                if (frm106['LiquidatedDamagesDailyPercent'] == '') {
                    msg += (validateMsg['txtLiquidatedDamagesDailyPercentValue'] + '\n');
                    result = false;
                }
            }
            //對方責任事項
            if (frm106['OtherSideResponsibilitiesId'] == '') {
                msg += (validateMsg['chkOtherSideResponsibilitiesIdValue'] + '\n');
                result = false;
            }
            if (frm106['OtherSideResponsibilitiesId'].includes('3')) {
                if (frm106['OtherSideResponsibilitiesAfterAcceptMonth'] == '') {
                    msg += (validateMsg['check12A'] + '\n'); //請填寫交貨幾個月內製造
                    result = false;
                }
            }
            if (frm106['OtherSideResponsibilitiesId'].includes('4')) {
                if (frm106['OtherSideResponsibilitiesDeliveryMonth'] == '') {
                    msg += (validateMsg['check22A'] + '\n'); //請填寫驗收後幾個月保固
                    result = false;
                }
            }
            if (frm106['OtherSideResponsibilitiesId'].includes('5')) {
                if (frm106['OtherSideResponsibilities_OtherDesc'] == '') {
                    msg += (validateMsg['check32A'] + '\n'); //請填寫其他
                    result = false;
                }
            }
            //20240402新增需求選項=2、3且沒有其他附件控卡時，控卡請上傳原約
            if (frm106['ContractRequirementId'] == '2' || frm106['ContractRequirementId'] == '3') {
                if (attachmentCount < 1) {//附件數量
                    msg += (validateMsg['alertMsgValue'] + '\n');
                    result = false;
                }
            }
        }

        //2b
        else if (frm106['OurSideIdentityId'] == '2' && frm106['ContractTargetId'] == 'B') {
            if (frm106['OwnerProjectName'] == '') {
                msg += (validateMsg['txtOwnerProjectNameValue'] + '\n');
                result = false;
            }
            if (frm106['OwnerProjectContent'] == '') {
                msg += (validateMsg['txtOwnerProjectContentValue'] + '\n');
                result = false;
            }
            if (frm106['SupAgreedItems'] == '') {
                msg += (validateMsg['txtSupAgreedItemsValue'] + '\n');
                result = false;
            }
            if (attachmentCount < 2) {
                msg += (validateMsg['AttachFilesValue_2B'] + '\n');
                result = false;
            }
            //20240402新增需求選項=2、3且沒有其他附件控卡時，控卡請上傳原約
            if (frm106['ContractRequirementId'] == '2' || frm106['ContractRequirementId'] == '3') {
                if (attachmentCount < 1) {//附件數量
                    msg += (validateMsg['alertMsgValue'] + '\n');
                    result = false;
                }
            }
        }
        //2C
        else if (frm106['OurSideIdentityId'] == '2' && frm106['ContractTargetId'] == 'C') {
            if (frm106['TypeId2C'] == '') {
                msg += (validateMsg['rblTypeId2CValue'] + '\n');
                result = false;
            }
            if (frm106['TypeId2C'] == '2') {
                if (frm106['NonOrderTypeId'] == '') {
                    msg += (validateMsg['rblNonOrderTypeIdValue'] + '\n');
                    result = false;
                }
                if (frm106['NonOrderTypeId'] == '2C') {
                    if (frm106['OtherContent'] != '') {
                        //— 有顯示（2 + C）區塊 且 「類型」選擇”非接單後的發包”的其他 且 「其他發包內容」非空 且「附加檔案」數量<1，提示「有填寫「其他發包內容」：請上傳 報價單、採購單 和我方採購單!」
                        if (attachmentCount < 1) {
                            msg += (validateMsg['AttachFilesValue_2C3'] + '\n');//（上傳報價單、採購單和我方採購單）
                            result = false;
                        }
                    }
                }
                if (frm106['NonOrderTypeId'] != '2C') {
                    //20240402新增需求選項=2、3且沒有其他附件控卡時，控卡請上傳原約
                    if (frm106['ContractRequirementId'] == '2' || frm106['ContractRequirementId'] == '3') {
                        if (attachmentCount < 1) {//附件數量
                            msg += (validateMsg['alertMsgValue'] + '\n');
                            result = false;
                        }
                    }
                }
                
            }
            if (frm106['TypeId2C'] == '1') {
                if (frm106['OurOrderContent'] == '') {
                    msg += (validateMsg['txtOurOrderContentValue'] + '\n');
                    result = false;
                }
                if (attachmentCount < 2) {
                    msg += (validateMsg['AttachFilesValue_2C1'] + '\n');
                    result = false;
                }
            }
            if (frm106['NonOrderTypeId'] == '2C') {
                if (frm106['NonOrder_OtherDesc'] == '') {
                    msg += (validateMsg['allOtherDescValue'] + '\n');
                    result = false;
                }
            }
            if (frm106['TypeId2C'] == '2' && frm106['NonOrderTypeId'] == '2A') {
                if (frm106['InternalConsMatters'] == '') {
                    msg += (validateMsg['txtInternalConsMattersValue'] + '\n');
                    result = false;
                }
                if (frm106['InternalConsFee'] == '') {
                    msg += (validateMsg['txtInternalConsFeeValue'] + '\n');
                    result = false;
                }
                if (frm106['InternalConsPaymentTerms'] == '') {
                    msg += (validateMsg['allPaymentTermsValue'] + '\n');
                    result = false;
                }
                if (frm106['InternalConsStartDate'] == '' | frm106['InternalConsEndDate'] == '') {
                    msg += (validateMsg['DateRange'] + '\n');
                    result = false;
                }
                //if (frm106['InternalConsStartDate'] > frm106['InternalConsEndDate']) {
                //    msg += (validateMsg['checkdateSE'] + '\n');//日期比大小
                //    result = false;
                //}
            }
            if (frm106['TypeId2C'] == '2' && frm106['NonOrderTypeId'] == '2B') {
                if (frm106['IndustryUnivCoopProjectName'] == '') {
                    msg += (validateMsg['txtIndustryUnivCoopProjectNameValue'] + '\n');
                    result = false;
                }
                if (frm106['IndustryUnivCoopTotalCost'] == '') {
                    msg += (validateMsg['txtIndustryUnivCoopTotalCostValue'] + '\n');
                    result = false;
                }
                if (frm106['IndustryUnivCoopPaymentTerms'] == '') {
                    msg += (validateMsg['allPaymentTermsValue'] + '\n');
                    result = false;
                }
                if (frm106['IndustryUnivCoopStartDate'] == '' | frm106['IndustryUnivCoopEndDate'] == '') {
                    msg += (validateMsg['DateRange'] + '\n');
                    result = false;
                }
                //if (frm106['IndustryUnivCoopStartDate'] > frm106['IndustryUnivCoopEndDate']) {
                //    msg += (validateMsg['checkdateSE'] + '\n');//日期比大小
                //    result = false;
                //}
                if (frm106['IndustryUnivCoopIPRId'] == '') {
                    msg += (validateMsg['rblIndustryUnivCoopIPRIdValue'] + '\n');
                    result = false;
                }
                if (frm106['IndustryUnivCoopIPRId'] == '4') {
                    if (frm106['IndustryUnivCoopIPR_OtherDesc'] == '') {
                        msg += (validateMsg['txtIndustryUnivCoopIPR_OtherDescValue'] + '\n');
                        result = false;
                    }
                }
                if (attachmentCount < 1) {
                    msg += (validateMsg['AttachFilesValue_2C2'] + '\n');
                    result = false;
                }
            }
            if (frm106['TypeId2C'] == '2' && frm106['NonOrderTypeId'] == '2C') {
                if (frm106['OtherContent'] == '') {
                    msg += (validateMsg['txtOtherContentValue'] + '\n');
                    result = false;
                }


                //if (attachmentCount < 3) {
                //    msg += (validateMsg['AttachFilesValue_2C3'] + '\n');//（上傳報價單、採購單和我方採購單）
                //    result = false;
                //}
            }

        }
        //3d
        else if (frm106['OurSideIdentityId'] == '3' && frm106['ContractTargetId'] == 'D') {

            if (frm106['LeaseSubjectMatterId'] == '') {
                msg += (validateMsg['rblLeaseSubjectMatterIdValue'] + '\n');
                result = false;
            }
            if (frm106['LeaseSubjectMatterId'] == '1') {//租賃標的物
                if (frm106['LeaseSubjectMatterAddress'] == '') {//地址 txtLeaseSubjectMatterAddress
                    msg += (validateMsg['txtLeaseSubjectMatterAddressValue'] + '\n');
                    result = false;
                }
                
                //控卡不動產承租目的
                if (frm106['LeasePurposeId'] == '') {
                    msg += (validateMsg['rblLeasePurposeIdValue'] + '\n');
                    result = false;
                }
                if (frm106['LeasePurposeId'] == '5') {//其他
                    if (frm106['LeasePurpose_OtherDesc'] == '') {
                        msg += (validateMsg['txtLeasePurpose_OtherDescValue'] + '\n');
                        result = false;
                    }
                }
            }
            if (frm106['LeaseSubjectMatterId'] == '3') {//租賃標的物
                if (frm106['LeaseSubjectMatter_OtherDesc'] == '') {
                    msg += (validateMsg['txtLeaseSubjectMatter_OtherDescValue'] + '\n');
                    result = false;
                }
            }
            //20240129-有顯示（3 + D）區塊 且 「租賃標的物」選擇不動產，提示「租賃標的物」選擇不動產：請上傳謄本、產權證明!」
            if (frm106['LeaseSubjectMatterId'] == '1') {
                msgConfirm += (validateMsg['Notice3Value'] + '\n');
                result = window.confirm(msgConfirm);
                //result = true;

                // 判斷使用者是否點擊了取消
                if (!result) {
                    //console.log("使用者點擊了取消");
                    return false;
                }
            }
            if (frm106['LeaseSubjectMatterId'] != '1') {
                //20240402新增需求選項=2、3且沒有其他附件控卡時，控卡請上傳原約
                if (frm106['ContractRequirementId'] == '2' || frm106['ContractRequirementId'] == '3') {
                    if (attachmentCount < 1) {//附件數量
                        msg += (validateMsg['alertMsgValue'] + '\n');
                        result = false;
                    }
                }
            }
            
            if (frm106['MonthlyRent'] == '') {
                msg += (validateMsg['txtMonthlyRentValue'] + '\n');
                result = false;
            }
            if (frm106['MonthlyRentTotalRent'] == '') {
                msg += (validateMsg['txtMonthlyRentTotalRentValue'] + '\n');
                result = false;
            }
            if (frm106['Deposit'] == '') {
                msg += (validateMsg['txtDepositValue'] + '\n');
                result = false;
            }
            if (frm106['OtherFee'] == '') {
                msg += (validateMsg['txtOtherFeeValue'] + '\n');
                result = false;
            }
            if (frm106['LeaseStartDate'] == '') {
                msg += (validateMsg['dtpLeaseStartDateValue'] + '\n');
                result = false;
            }
            if (frm106['LeaseEndDate'] == '') {
                msg += (validateMsg['dtpLeaseEndDateValue'] + '\n');
                result = false;
            }
            //if (frm106['LeaseStartDate'] > frm106['LeaseEndDate']) {
            //    msg += (validateMsg['checkdateSE'] + '\n');//日期比大小
            //    result = false;
            //}

        }
        //4e
        else if (frm106['OurSideIdentityId'] == '4' && frm106['ContractTargetId'] == 'E') {
            if (frm106['TypeId4E'] == '') {
                msg += (validateMsg['rblTypeId4EValue'] + '\n');
                result = false;
            }
            if (frm106['TypeId4E'] == '1') {
                if (frm106['CreditBankLineofCredit'] == '') {
                    msg += (validateMsg['txtCreditBankLineofCreditValue'] + '\n');
                    result = false;
                }
                if (frm106['CreditBankStartDate'] == '' | frm106['CreditBankEndDate'] == '') {
                    msg += (validateMsg['DateRange'] + '\n');
                    result = false;
                }
                //if (frm106['CreditBankStartDate'] > frm106['CreditBankEndDate']) {
                //    msg += (validateMsg['checkdateSE'] + '\n');//日期比大小
                //    result = false;
                //}
                if (frm106['CreditBankGuarId'] == '') {
                    msg += (validateMsg['chkCreditBankGuarIdValue'] + '\n');
                    result = false;
                }
                if (frm106['CreditBankGuarId'] == '4') {
                    if (frm106['CreditBankGuar_OtherDesc'] == '') {
                        msg += (validateMsg['txtCreditBankGuar_OtherDescValue'] + '\n');
                        result = false;
                    }
                }
                if (frm106['CreditBankGuarId'] == '1') {
                    if (frm106['CreditBankGuar_JointGuarantor'] == '') {
                        msg += (validateMsg['txtCreditBankGuar_JointGuarantorValue'] + '\n');
                        result = false;
                    }
                }
                if (frm106['IsApplyEndGuaranteeAmount'] == '') {
                    msg += (validateMsg['IsApplyEndGuaranteeAmountValue'] + '\n');
                    result = false;
                }
            }
            if (frm106['TypeId4E'] == '2') {
                if (frm106['NonAccreditedBankDesc'] == '') {
                    msg += (validateMsg['txtNonAccreditedBankDescValue'] + '\n');
                    result = false;
                }
            }
            if (frm106['TypeId4E'] == '3') {
                if (frm106['InvestmentRelatedDesc'] == '') {
                    msg += (validateMsg['txtInvestmentRelatedDescValue'] + '\n');
                    result = false;
                }
            }
            
  
            //20240402新增需求選項=2、3且沒有其他附件控卡時，控卡請上傳原約
            if (frm106['ContractRequirementId'] == '2' || frm106['ContractRequirementId'] == '3') {
                if (attachmentCount < 1) {//附件數量
                    msg += (validateMsg['alertMsgValue'] + '\n');
                    result = false;
                }
            }
        }

        //5A
        else if (frm106['OurSideIdentityId'] == '5' && frm106['ContractTargetId'] == 'A') {
            if (frm106['TransPatternId5A'] == '') {
                msg += (validateMsg['rblTransPatternId5AValue'] + '\n');
                result = false;
            }
            if (frm106['TransPatternId5A'] == '3') {
                if (frm106['TransPattern5A_OtherDesc'] == '') {
                    msg += (validateMsg['allOtherDescValue'] + '\n');
                    result = false;
                }
            }
            if (frm106['AccessTypeId'] == '') {
                msg += (validateMsg['chkAccessTypeIdValue'] + '\n');
                result = false;
            }
            if (frm106['ChannelExtraction'] == '') {
                msg += (validateMsg['txtChannelExtractionValue'] + '\n');
                result = false;
            }
            if (frm106['OurInvoiceObjectId'] == '') {
                msg += (validateMsg['rblOurInvoiceObjectIdValue'] + '\n');
                result = false;
            }
            if (frm106['OurInvoiceObjectId'] == '3') {
                if (frm106['OurInvoiceObject_OtherDesc'] == '') {
                    msg += (validateMsg['allOtherDescValue'] + '\n');
                    result = false;
                }
            }
            if (frm106['PaymentTerms5A'] == '') {
                msg += (validateMsg['allPaymentTermsValue'] + '\n');
                result = false;
            }
            if (frm106['IsSetLimitofOurTotalLiability5A'] == '') {
                msg += (validateMsg['rblIsSetLimitofOurTotalLiability5AValue'] + '\n');
                result = false;
            }
            if (frm106['IsSetLimitofOurTotalLiability5A'] == 'Y') {
                if (frm106['LimitofOurTotalLiabilityDesc5A'] == '') {
                    msg += (validateMsg['txtLimitofOurTotalLiabilityDesc5AValue'] + '\n');
                    result = false;
                }
            }
            if (frm106['ProductsOnTheShelves'] == '') {
                msg += (validateMsg['txtProductsOnTheShelvesValue'] + '\n');
                result = false;
            }
            if (attachmentCount < 1) {
                msg += (validateMsg['AttachFilesValue_5A'] + '\n');
                result = false;
            }
            //20240402新增需求選項=2、3且沒有其他附件控卡時，控卡請上傳原約
            if (frm106['ContractRequirementId'] == '2' || frm106['ContractRequirementId'] == '3') {
                if (attachmentCount < 1) {//附件數量
                    msg += (validateMsg['alertMsgValue'] + '\n');
                    result = false;
                }
            }
        }

        //16 + K
        else if (frm106['ContractTypeId'] == 'K') {
            if (frm106['ExpectedCooperationContent'] == '') {
                msg += (validateMsg['txtExpectedCooperationContentValue'] + '\n');
                result = false;
            }
            if (frm106['OurInfo'] == '') {
                msg += (validateMsg['txtOurInfoValue'] + '\n');
                result = false;
            }
            if (frm106['OtherPartyInfo'] == '') {
                msg += (validateMsg['txtOtherPartyInfoValue'] + '\n');
                result = false;
            }
            if (frm106['IsProvidedToThirdParty'] == '') {
                msg += (validateMsg['rblIsProvidedToThirdPartyValue'] + '\n');
                result = false;
            }
            if (frm106['IsProvidedToThirdParty'] == 'Y') {
                if (frm106['ProvidedToThirdParty'] == '') {
                    msg += (validateMsg['txtProvidedToThirdPartyValue'] + '\n');
                    result = false;
                }
            }
            if (frm106['ConfidentialityPeriodStartDate'] == '' | frm106['ConfidentialityPeriodEndDate'] == '') {
                msg += (validateMsg['dtpConfidentialityDateRange'] + '\n');
                result = false;
            }
            //if (frm106['ConfidentialityPeriodStartDate'] > frm106['ConfidentialityPeriodEndDate']) {
            //    msg += (validateMsg['checkdateSE'] + '\n');//日期比大小
            //    result = false;
            //}
            //20240402新增需求選項=2、3且沒有其他附件控卡時，控卡請上傳原約
            if (frm106['ContractRequirementId'] == '2' || frm106['ContractRequirementId'] == '3') {
                if (attachmentCount < 1) {//附件數量
                    msg += (validateMsg['alertMsgValue'] + '\n');
                    result = false;
                }
            }
        }

        else {//all
            if (frm106['BackgroundFactDesc'] == '' && frm106['ContractTypeId'] != '' && frm106['ContractTargetId'] != '') {
                msg += (validateMsg['txtBackgroundFactDescValue'] + '\n');
                result = false;
            }
            if (frm106['TwowayCooperationModel'] == '' && frm106['ContractTypeId'] != '' && frm106['ContractTargetId'] != '') {
                msg += (validateMsg['txtTwowayCooperationModelValue'] + '\n');
                result = false;
            }
            if (frm106['PaymentTerms'] == '' && frm106['ContractTypeId'] != '' && frm106['ContractTargetId'] != '') {
                msg += (validateMsg['allPaymentTermsValue'] + '\n');
                result = false;
            }
            //20240402新增需求選項=2、3且沒有其他附件控卡時，控卡請上傳原約
            if (frm106['ContractRequirementId'] == '2' || frm106['ContractRequirementId'] == '3') { 
                if (attachmentCount < 1) {//附件數量
                    msg += (validateMsg['alertMsgValue'] + '\n');
                    result = false;
                }
            }
        }





    }



    var frm106d1row = '';
    for (var i = 0; i < 1000; i++) {

        var frm106D1b = data['FormData']['FRM106_D1'][i];
        if (frm106D1b != undefined) {
            frm106d1row = frm106D1b['RelationRowGuid'];
        }
        
    }
    if (frm106d1row == "") {
        msg += (validateMsg['frm106d1rowNULL'] + '\n');
        result = false;
    }
    for (var i = 0; i < frm106d1row; i++) {
        var frm106D1 = data['FormData']['FRM106_D1'][i];

        if (frm106D1['OtherSideCompilation'] == '') {
            msg += ('序號:' + parseInt(i + 1) + '' + validateMsg['txtOtherSideCompilationValue'] + '\n');
            result = false;
        }

        if (frm106D1['OtherSideFullName'] == '') {
            msg += ('序號:' + parseInt(i + 1) + '' + validateMsg['txtOtherSideFullNameValue'] + '\n');
            result = false;
        }
    }
    


    if (msg != '' ) {
        alert(msg);
    }
    //if (msgConfirm != '') alert(msgConfirm);

    return msg == '';
    //return false;
}

//1A
function TransPatternId1AValueChange(val, e, target) {
    if (val == "4") {
        $('#txtTransPattern1A_OtherDesc input').attr('disabled', false);
    }
    else {
        $('#txtTransPattern1A_OtherDesc input').attr('disabled', true);
        $('#txtTransPattern1A_OtherDesc input').val('');
    }
    //顯示隱藏div框
    if (val == "2") {
        $("#div_1AHasCustomer").show();
    }
    else {
        $("#div_1AHasCustomer").hide();
    }

    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return true;
}
function DeliveryDateAndPriceIdValueChange(val, e, target) {
    if (val == "2") {
        $('#txtDeliveryDateAndPriceDeliveryDate input').attr('disabled', false);
        $('#txtDeliveryDateAndPriceExtaxPrice input').attr('disabled', false);
        $('#txtDeliveryDateAndPrice_OtherDesc input').attr('disabled', true);
        $('#txtDeliveryDateAndPrice_OtherDesc input').val('');

        document.getElementById("txtDeliveryDateAndPriceDeliveryDate").style.display = "block";
        document.getElementById("txtDeliveryDateAndPriceExtaxPrice").style.display = "block";
        document.getElementById("XLabel55").style.display = "block";

        // 獲取新增附件的父元素
        var attachmentsContainer = document.getElementById('uceFormFileUpload_attAttachFiles');
        // 創建一个新的段落元素
        var errorMessageElement = document.createElement('p');
        // 設置段落元素的文本和樣式
        errorMessageElement.textContent = valueErrorMessageText["ErrorMessage1"];
        errorMessageElement.classList.add('TableText', 'font-red');
        // 將段落元素插入到新增附件的下方
        attachmentsContainer.parentNode.insertBefore(errorMessageElement, attachmentsContainer.nextSibling);



    }
    else if (val == "3") {
        $('#txtDeliveryDateAndPrice_OtherDesc input').attr('disabled', false);
        $('#txtDeliveryDateAndPriceDeliveryDate input').attr('disabled', true);
        $('#txtDeliveryDateAndPriceExtaxPrice input').attr('disabled', true);
        $('#txtDeliveryDateAndPriceDeliveryDate input').val('');
        $('#txtDeliveryDateAndPriceExtaxPrice input').val('');

        document.getElementById("txtDeliveryDateAndPriceDeliveryDate").style.display = "none";
        document.getElementById("txtDeliveryDateAndPriceExtaxPrice").style.display = "none";
        document.getElementById("XLabel55").style.display = "none";

        //20240129新增附加檔案下面提示
        var attachmentsContainer = document.getElementById('uceFormFileUpload_attAttachFiles');
        // 移除特定字样的段落元素
        $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage1 + '")').remove();
    }
    else if (val == "1") {
        $('#txtDeliveryDateAndPrice_OtherDesc input').val('');
        $('#txtDeliveryDateAndPriceDeliveryDate input').val('');
        $('#txtDeliveryDateAndPriceExtaxPrice input').val('');
        $('#txtDeliveryDateAndPriceDeliveryDate input').attr('disabled', true);
        $('#txtDeliveryDateAndPriceExtaxPrice input').attr('disabled', true);
        $('#txtDeliveryDateAndPrice_OtherDesc input').attr('disabled', true);

        document.getElementById("txtDeliveryDateAndPriceDeliveryDate").style.display = "none";
        document.getElementById("txtDeliveryDateAndPriceExtaxPrice").style.display = "none";
        document.getElementById("XLabel55").style.display = "none";

        //20240129新增附加檔案下面提示
        var attachmentsContainer = document.getElementById('uceFormFileUpload_attAttachFiles');
        // 移除特定字样的段落元素
        $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage1 + '")').remove();
    }
    else {
        document.getElementById("txtDeliveryDateAndPriceDeliveryDate").style.display = "none";
        document.getElementById("txtDeliveryDateAndPriceExtaxPrice").style.display = "none";
        document.getElementById("XLabel55").style.display = "none";

        //20240129新增附加檔案下面提示
        var attachmentsContainer = document.getElementById('uceFormFileUpload_attAttachFiles');
        // 移除特定字样的段落元素
        $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage1 + '")').remove();
    }

    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return true;
}
function QualityBasisId1AValueChange(val, e, target) {
    var selectedValues = [];
    $(target).parent().find(':checked').each(function () {
        selectedValues.push($(this).next('label:first').html());
    });
    $(target).find('input').val(selectedValues.join('; '));

    if (val.includes("3")) {
        $('#txtQualityBasis1A_OtherDesc input').attr('disabled', false);
    }
    else {
        $('#txtQualityBasis1A_OtherDesc input').attr('disabled', true);
        $('#txtQualityBasis1A_OtherDesc input').val('');
    }


    return true;
}

function IsHasCustomerUsePeriodValueChange(val, e, target) {

    if (val == "Y") {
        $('#txtCustomerUsePeriodAfterDeliveryDesc input').attr('disabled', false);
        document.getElementById("txtCustomerUsePeriodAfterDeliveryDesc").style.display = "block";
    } else {
        $('#txtCustomerUsePeriodAfterDeliveryDesc input').attr('disabled', true);
        $('#txtCustomerUsePeriodAfterDeliveryDesc input').val('');
        document.getElementById("txtCustomerUsePeriodAfterDeliveryDesc").style.display = "none";
    }


}
function OurResponsibilitiesId1AValueChange(val, e, target) {
    var value = val.replaceAll(',', ';');
    var selectedValues = [];
    $(target).parent().find(':checked').each(function () {
        selectedValues.push($(this).next('label:first').html());
    });


    if (value.includes("4")) {
        $('#txtOurResponsibilities1A_OtherDesc input').attr('disabled', false);
        $('#XLabel52 input').attr('disabled', false);
    }
    else {
        $('#txtOurResponsibilities1A_OtherDesc input').attr('disabled', true);
        $('#txtOurResponsibilities1A_OtherDesc input').val('');
        $('#XLabel52 input').attr('disabled', true);
        $('#XLabel52 input').val('');
    }
    if (value.includes("3")) {
        document.getElementById("txtOurResponsibilitiesStartDate1A").style.display = "block";
        document.getElementById("txtOurResponsibilitiesEndDate1A").style.display = "block";
        document.getElementById("dtpdash1a1").style.display = "block";
        document.getElementById("XLabel52").style.display = "block";
        
    }
    else {;
        document.getElementById("txtOurResponsibilitiesStartDate1A").style.display = "none";
        document.getElementById("txtOurResponsibilitiesEndDate1A").style.display = "none";
        document.getElementById("dtpdash1a1").style.display = "none";
        document.getElementById("XLabel52").style.display = "none";
        $('#txtOurResponsibilitiesStartDate1A input').val('');
        $('#txtOurResponsibilitiesEndDate1A input').val('');
    }


    return value;
}
function IsSetLimitofOurTotalLiability1AValueChange(val, e, target) {
    if (val == "Y") {
        $('#txtLimitofOurTotalLiabilityDesc1A input').attr('disabled', false);
        document.getElementById("txtLimitofOurTotalLiabilityDesc1A").style.display = "block";
        document.getElementById("lblTitl6_1A").style.display = "block";
        document.getElementById("lblTitl7_1A").style.display = "block";
    }
    else {
        $('#txtLimitofOurTotalLiabilityDesc1A input').attr('disabled', true);
        document.getElementById("txtLimitofOurTotalLiabilityDesc1A").style.display = "none";
        $('#txtLimitofOurTotalLiabilityDesc1A input').val('');
        document.getElementById("lblTitl6_1A").style.display = "none";
        document.getElementById("lblTitl7_1A").style.display = "none";

    }
}

//1b
function IsJointBiddingOrContractingValueChange(val, e, target) {
    if (val == "Y") {
        document.getElementById("lbl_1bremind").style.display = "block";
    }
    else {
        document.getElementById("lbl_1bremind").style.display = "none";
    }
}

function OurResponsibilitiesId1BValueChange(val, e, target) {//1B-我方責任事項
    //if (val.includes("5")) {
    //    $('#dtpOurResponsibilitiesStartDate1B input').attr('disabled', false);
    //    $('#dtpOurResponsibilitiesEndDate1B input').attr('disabled', false);
    //    document.getElementById("dtpOurResponsibilitiesStartDate1B").style.display = "block";
    //    document.getElementById("dtpOurResponsibilitiesEndDate1B").style.display = "block";
    //    document.getElementById("dtpdash1b").style.display = "block";
    //}
    //else {
    //    $('#dtpOurResponsibilitiesStartDate1B input').attr('disabled', true);
    //    $('#dtpOurResponsibilitiesEndDate1B input').attr('disabled', true);
    //    $('#dtpOurResponsibilitiesStartDate1B input').val('');
    //    $('#dtpOurResponsibilitiesEndDate1B input').val('');
    //    document.getElementById("dtpOurResponsibilitiesStartDate1B").style.display = "none";
    //    document.getElementById("dtpOurResponsibilitiesEndDate1B").style.display = "none";
    //    document.getElementById("dtpdash1b").style.display = "none";
    //}
    if (val.includes("5")) {
        
        document.getElementById("XLabel72").style.display = "block";
        $('#txtOurResponsibilitiesStartDate1B input').attr('disabled', false);
        $('#txtOurResponsibilitiesEndDate1B input').attr('disabled', false);
        document.getElementById("txtOurResponsibilitiesStartDate1B").style.display = "block";
        document.getElementById("txtOurResponsibilitiesEndDate1B").style.display = "block";
        document.getElementById("dtpdash1b").style.display = "block";
    }
    else {
        document.getElementById("XLabel72").style.display = "none";
        $('#txtOurResponsibilitiesStartDate1B input').attr('disabled', true);
        $('#txtOurResponsibilitiesEndDate1B input').attr('disabled', true);
        $('#txtOurResponsibilitiesStartDate1B input').val('');
        $('#txtOurResponsibilitiesEndDate1B input').val('');
        document.getElementById("txtOurResponsibilitiesStartDate1B").style.display = "none";
        document.getElementById("txtOurResponsibilitiesEndDate1B").style.display = "none";
        document.getElementById("dtpdash1b").style.display = "none";
    }
    //20240129新增附加檔案下面提示
    if (val != "") {
        // 獲取新增附件的父元素
        var attachmentsContainer = document.getElementById('uceFormFileUpload_attAttachFiles');
        // 移除特定字样的段落元素
        $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage2 + '")').remove();
        // 創建一个新的段落元素
        var errorMessageElement = document.createElement('p');
        // 設置段落元素的文本和样式
        errorMessageElement.textContent = valueErrorMessageText["ErrorMessage2"];
        errorMessageElement.classList.add('TableText', 'font-red');
        // 將段落元素插入到新增附件的下方
        attachmentsContainer.parentNode.insertBefore(errorMessageElement, attachmentsContainer.nextSibling);

    }
    else {
        var attachmentsContainer = document.getElementById('uceFormFileUpload_attAttachFiles');
        // 移除特定字样的段落元素
        $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage2 + '")').remove();
    }

    var selectedValues = [];
    $(target).parent().find(':checked').each(function () {
        selectedValues.push($(this).next('label:first').html());
    });
    $(target).find('input').val(selectedValues.join('; '));
    return true;
}
function PricingModelIdValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());

    if (val == "4") {
        $('#txtPricingModel_OtherDesc input').attr('disabled', false);

    }
    else {
        $('#txtPricingModel_OtherDesc input').attr('disabled', true);
        $('#txtPricingModel_OtherDesc input').val('');
    }


    return true;
}

function IsHasOwnerPaymentItemValueChange(val, e, target) {
    if (val == "NO") {
        $('#rblIsOwnerPaymentItemNotedInTheQuotation_Y input').prop('checked', false);
        $('#rblIsOwnerPaymentItemNotedInTheQuotation_N input').prop('checked', false);
        $('#rblIsOwnerPaymentItemNotedInTheQuotation_Y input').attr('disabled', true);
        $('#rblIsOwnerPaymentItemNotedInTheQuotation_N input').attr('disabled', true);
        $('#txtOwnerPaymentItemDesc input').attr('disabled', true);
        $('#txtOwnerPaymentItemDesc input').val('');
    }
    else if (val == "YES") {
        $('#rblIsOwnerPaymentItemNotedInTheQuotation_Y input').attr('disabled', false);
        $('#rblIsOwnerPaymentItemNotedInTheQuotation_N input').attr('disabled', false);
        $('#rblIsOwnerPaymentItemNotedInTheQuotation_Y input').prop('checked', true);
        $('#txtOwnerPaymentItemDesc input').attr('disabled', false);
    }
    else {
        $('#txtOwnerPaymentItemDesc input').attr('disabled', true);
        $('#txtOwnerPaymentItemDesc input').val('');
        //開啟表單控制後面選項不可點選
        $('#rblIsOwnerPaymentItemNotedInTheQuotation_Y input').attr('disabled', true);
        $('#rblIsOwnerPaymentItemNotedInTheQuotation_N input').attr('disabled', true);
    }
}

function IsOwnerPaymentItemNotedInTheQuotationValueChange(val, e, target) {
    if (val == "N") {
        $('#txtOwnerPaymentItemDesc input').attr('disabled', false);
    }
    else {
        $('#txtOwnerPaymentItemDesc input').attr('disabled', true);
        $('#txtOwnerPaymentItemDesc input').val('');
    }
}

function IsAgreeLiquidatedDamagesValueChange(val, e, target) {
    if (val == "Y") {
        $('#txtAgreeLiquidatedDamagesDays input').attr('disabled', false);
        $('#txtAgreeLiquidatedDamagesDaysPerth input').attr('disabled', false);
        $('#txtAgreeLiquidatedDamagesCumUpperLimitPerth input').attr('disabled', false);
        document.getElementById("txtAgreeLiquidatedDamagesDays").style.display = "block";
        document.getElementById("txtAgreeLiquidatedDamagesDaysPerth").style.display = "block";
        document.getElementById("txtAgreeLiquidatedDamagesCumUpperLimitPerth").style.display = "block";

        document.getElementById("lblTitl1_1B").style.display = "block";
        document.getElementById("lblTitl2_1B").style.display = "block";
        document.getElementById("XLabel9").style.display = "block";
        document.getElementById("lblTitl3_1B").style.display = "block";
        document.getElementById("XLabel7").style.display = "block";
    }
    else {
        $('#txtAgreeLiquidatedDamagesDays input').attr('disabled', true);
        $('#txtAgreeLiquidatedDamagesDaysPerth input').attr('disabled', true);
        $('#txtAgreeLiquidatedDamagesCumUpperLimitPerth input').attr('disabled', true);
        $('#txtAgreeLiquidatedDamagesDays input').val('');
        $('#txtAgreeLiquidatedDamagesDaysPerth input').val('');
        $('#txtAgreeLiquidatedDamagesCumUpperLimitPerth input').val('');
        document.getElementById("txtAgreeLiquidatedDamagesDays").style.display = "none";
        document.getElementById("txtAgreeLiquidatedDamagesDaysPerth").style.display = "none";
        document.getElementById("txtAgreeLiquidatedDamagesCumUpperLimitPerth").style.display = "none";

        document.getElementById("lblTitl1_1B").style.display = "none";
        document.getElementById("lblTitl2_1B").style.display = "none";
        document.getElementById("XLabel9").style.display = "none";
        document.getElementById("lblTitl3_1B").style.display = "none";
        document.getElementById("XLabel7").style.display = "none";
    }

}
function IsSetLimitofOurTotalLiability1BValueChange(val, e, target) {
    if (val == "Y") {
        $('#txtLimitofOurTotalLiabilityDesc1B input').attr('disabled', false);
        document.getElementById("txtLimitofOurTotalLiabilityDesc1B").style.display = "block";
        document.getElementById("lblTitl4_1B").style.display = "block";
        document.getElementById("lblTitl5_1B").style.display = "block";
    }
    else {
        $('#txtLimitofOurTotalLiabilityDesc1B input').attr('disabled', true);
        document.getElementById("txtLimitofOurTotalLiabilityDesc1B").style.display = "none";
        $('#txtLimitofOurTotalLiabilityDesc1B input').val('');
        document.getElementById("lblTitl4_1B").style.display = "none";
        document.getElementById("lblTitl5_1B").style.display = "none";
    }
}

function PerfBondIdValueChange(val, e, target) {

    // 獲取所有具有特定ID前缀的複選框
    var checkboxes = document.querySelectorAll('input[id^="chkPerfBondProjectPeriod_"]');
    // 遍历複選框並設置置不可選中
    for (var i = 0; i < checkboxes.length; i++) {
        checkboxes[i].disabled = true;
    }

    var checkerfBondProjectPeriod = document.querySelectorAll('input[id^="chkPerfBondWarranty_"]');
    for (var i = 0; i < checkerfBondProjectPeriod.length; i++) {
        checkerfBondProjectPeriod[i].disabled = true;
    }

    if (val.includes("3")) {
        $('#txtPerfBond_OtherDesc input').attr('disabled', false);
    } else {
        $('#txtPerfBond_OtherDesc input').attr('disabled', true);
        $('#txtPerfBond_OtherDesc input').val('');
    }

    if (val.includes("2")) {
        $('#txtPerfBondWarrantyQuota input').attr('disabled', false);

        var checkBondProjectPeriod = document.querySelectorAll('input[id^="chkPerfBondWarranty_"]');
        for (var i = 0; i < checkBondProjectPeriod.length; i++) {
            checkBondProjectPeriod[i].disabled = false;
        }


    } else {
        $('#txtPerfBondWarrantyQuota input').attr('disabled', true);
        $('#txtPerfBondWarrantyQuota input').val('');

        var checkBondProjectPeriod = document.querySelectorAll('input[id^="chkPerfBondWarranty_"]');
        for (var i = 0; i < checkBondProjectPeriod.length; i++) {
            checkBondProjectPeriod[i].checked = false;
        }

        $('#txtPerfBondWarranty_OtherDesc input').val('');
    }

    if (val.includes("1")) {
        $('#txtPerfBondProjectPeriodQuota input').attr('disabled', false);

        var checkboxes = document.querySelectorAll('input[id^="chkPerfBondProjectPeriod_"]');
        for (var i = 0; i < checkboxes.length; i++) {
            checkboxes[i].disabled = false;
        }

    } else {
        $('#txtPerfBondProjectPeriodQuota input').attr('disabled', true);
        $('#txtPerfBondProjectPeriodQuota input').val('');


        var checkboxes = document.querySelectorAll('input[id^="chkPerfBondProjectPeriod_"]');
        for (var i = 0; i < checkboxes.length; i++) {
            checkboxes[i].checked = false;
        }

        $('#txtPerfBondProjectPeriod_OtherDesc input').val('');
    }
    var selectedValues = [];
    $(target).parent().find(':checked').each(function () {
        selectedValues.push($(this).next('label:first').html());
    });
    $(target).find('input').val(selectedValues.join('; '));
    return true;
}
function PerfBondProjectPeriodIdValueChange(val, e, target) {
    if (val.includes("3")) {
        $('#txtPerfBondProjectPeriod_OtherDesc input').attr('disabled', false);
    }
    else {
        $('#txtPerfBondProjectPeriod_OtherDesc input').attr('disabled', true);
        $('#txtPerfBondProjectPeriod_OtherDesc input').val('');
    }

    var selectedValues = [];
    $(target).parent().find(':checked').each(function () {
        selectedValues.push($(this).next('label:first').html());
    });
    $(target).find('input').val(selectedValues.join('; '));
    return true;
}
function PerfBondWarrantyIdValueChange(val, e, target) {

    if (val.includes("3")) {
        $('#txtPerfBondWarranty_OtherDesc input').attr('disabled', false);
    }
    else {
        $('#txtPerfBondWarranty_OtherDesc input').attr('disabled', true);
        $('#txtPerfBondWarranty_OtherDesc input').val('');
    }

    var selectedValues = [];
    $(target).parent().find(':checked').each(function () {
        selectedValues.push($(this).next('label:first').html());
    });
    $(target).find('input').val(selectedValues.join('; '));
    return true;
}
//1c
function OurWorkContentIdValueChange(val, e, target) {
    // 移除特定字样的段落元素
    var removeErrorMessage = function () {
        // 獲取新增附件的父元素
        var attachmentsContainer = document.getElementById('uceFormFileUpload_attAttachFiles');
        $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage3 + '")').remove();
    };

    if (val == "1") {
        $('#txtOurWorkContentDeviceName input').attr('disabled', false);
        $('#txtOurWorkContentCaseFullName input').attr('disabled', true);
        $('#txtOurWorkContentCapacity input').attr('disabled', true);
        $('#txtOurWorkContentSite input').attr('disabled', true);
        $('#txtOurWorkContentCorTreatmentPlant input').attr('disabled', true);
        $('#txtOurWorkContent_OtherDesc input').attr('disabled', true);
        $('#txtOurWorkContentCaseFullName input').val('');
        $('#txtOurWorkContentCapacity input').val('');
        $('#txtOurWorkContentSite input').val('');
        $('#txtOurWorkContentCorTreatmentPlant input').val('');
        $('#txtOurWorkContent_OtherDesc input').val('');
        //20240129新增附加檔案下面提示
        removeErrorMessage();
    }
    else if (val == "2") {
        $('#txtOurWorkContentDeviceName input').attr('disabled', true);
        $('#txtOurWorkContentCaseFullName input').attr('disabled', false);
        $('#txtOurWorkContentCapacity input').attr('disabled', true);
        $('#txtOurWorkContentSite input').attr('disabled', true);
        $('#txtOurWorkContentCorTreatmentPlant input').attr('disabled', true);
        $('#txtOurWorkContent_OtherDesc input').attr('disabled', true);
        $('#txtOurWorkContentDeviceName input').val('');
        $('#txtOurWorkContentCapacity input').val('');
        $('#txtOurWorkContentSite input').val('');
        $('#txtOurWorkContentCorTreatmentPlant input').val('');
        $('#txtOurWorkContent_OtherDesc input').val('');
        //20240129新增附加檔案下面提示
        removeErrorMessage();
    }
    else if (val == "3") {
        $('#txtOurWorkContentDeviceName input').attr('disabled', true);
        $('#txtOurWorkContentCaseFullName input').attr('disabled', true);
        $('#txtOurWorkContentCapacity input').attr('disabled', false);
        $('#txtOurWorkContentSite input').attr('disabled', false);
        $('#txtOurWorkContentCorTreatmentPlant input').attr('disabled', true);
        $('#txtOurWorkContent_OtherDesc input').attr('disabled', true);
        $('#txtOurWorkContentCaseFullName input').val('');
        $('#txtOurWorkContentDeviceName input').val('');
        $('#txtOurWorkContentCorTreatmentPlant input').val('');
        $('#txtOurWorkContent_OtherDesc input').val('');
        //20240129新增附加檔案下面提示
        removeErrorMessage();
        
    }
    else if (val == "4") {
        $('#txtOurWorkContentDeviceName input').attr('disabled', true);
        $('#txtOurWorkContentCaseFullName input').attr('disabled', true);
        $('#txtOurWorkContentCapacity input').attr('disabled', true);
        $('#txtOurWorkContentSite input').attr('disabled', true);
        $('#txtOurWorkContentCorTreatmentPlant input').attr('disabled', false);
        $('#txtOurWorkContent_OtherDesc input').attr('disabled', true);
        $('#txtOurWorkContentDeviceName input').val('');
        $('#txtOurWorkContentCapacity input').val('');
        $('#txtOurWorkContentSite input').val('');
        $('#txtOurWorkContent_OtherDesc input').val('');

        //20240129新增附加檔案下面提示
        var attachmentsContainer = document.getElementById('uceFormFileUpload_attAttachFiles');
        $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage3 + '")').remove();
        var errorMessageElement = document.createElement('p');
        errorMessageElement.textContent = valueErrorMessageText["ErrorMessage3"];
        errorMessageElement.classList.add('TableText', 'font-red');
        // 将段落元素插入到新增附件的下方
        attachmentsContainer.parentNode.insertBefore(errorMessageElement, attachmentsContainer.nextSibling);
    }
    else if (val == "5") {
        $('#txtOurWorkContentDeviceName input').attr('disabled', true);
        $('#txtOurWorkContentCaseFullName input').attr('disabled', true);
        $('#txtOurWorkContentCapacity input').attr('disabled', true);
        $('#txtOurWorkContentSite input').attr('disabled', true);
        $('#txtOurWorkContentCorTreatmentPlant input').attr('disabled', true);
        $('#txtOurWorkContent_OtherDesc input').attr('disabled', true);
        $('#txtOurWorkContentDeviceName input').val('');
        $('#txtOurWorkContentCaseFullName input').val('');
        $('#txtOurWorkContentCapacity input').val('');
        $('#txtOurWorkContentSite input').val('');
        $('#txtOurWorkContentCorTreatmentPlant input').val('');
        $('#txtOurWorkContent_OtherDesc input').val('');
        //20240129新增附加檔案下面提示
        removeErrorMessage();
    }

    else if (val == "6") {
        $('#txtOurWorkContentDeviceName input').attr('disabled', true);
        $('#txtOurWorkContentCaseFullName input').attr('disabled', true);
        $('#txtOurWorkContentCapacity input').attr('disabled', true);
        $('#txtOurWorkContentSite input').attr('disabled', true);
        $('#txtOurWorkContentCorTreatmentPlant input').attr('disabled', true);
        $('#txtOurWorkContent_OtherDesc input').attr('disabled', false);
        $('#txtOurWorkContentDeviceName input').val('');
        $('#txtOurWorkContentCaseFullName input').val('');
        $('#txtOurWorkContentCapacity input').val('');
        $('#txtOurWorkContentSite input').val('');
        $('#txtOurWorkContentCorTreatmentPlant input').val('');
        //20240129新增附加檔案下面提示
        removeErrorMessage();
    }
    else {
        $('#txtOurWorkContentDeviceName input').attr('disabled', true);
        $('#txtOurWorkContentCaseFullName input').attr('disabled', true);
        $('#txtOurWorkContentCapacity input').attr('disabled', true);
        $('#txtOurWorkContentSite input').attr('disabled', true);
        $('#txtOurWorkContentCorTreatmentPlant input').attr('disabled', true);
        $('#txtOurWorkContent_OtherDesc input').attr('disabled', true);

        $('#txtOurWorkContentDeviceName input').val('');
        $('#txtOurWorkContentCaseFullName input').val('');
        $('#txtOurWorkContentCapacity input').val('');
        $('#txtOurWorkContentSite input').val('');
        $('#txtOurWorkContentCorTreatmentPlant input').val('');
        $('#txtOurWorkContent_OtherDesc input').val('');
        //20240129新增附加檔案下面提示
        removeErrorMessage();
        }

    if (val != "") {
        //20240129新增附加檔案下面提示
        var attachmentsContainer = document.getElementById('uceFormFileUpload_attAttachFiles');
        //$(attachmentsContainer.parentNode).find('.TableText.font-red:contains("有選擇「我方工作內容」：請上傳報價單和訂單!")').remove();
        $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage4 + '")').remove();//1c
        var errorMessageElement = document.createElement('p');
        errorMessageElement.textContent = valueErrorMessageText["ErrorMessage4"];
        errorMessageElement.classList.add('TableText', 'font-red');
        attachmentsContainer.parentNode.insertBefore(errorMessageElement, attachmentsContainer.nextSibling);
    }
    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return true;
}
function IsSetLimitofOurTotalLiability1CValueChange(val, e, target) {
    if (val == "Y") {
        $('#txtLimitofOurTotalLiabilityDesc1C input').attr('disabled', false);
        document.getElementById("txtLimitofOurTotalLiabilityDesc1C").style.display = "block";
        document.getElementById("lblTitl8_1C").style.display = "block";
        document.getElementById("lblTitl9_1C").style.display = "block";
    }
    else {
        $('#txtLimitofOurTotalLiabilityDesc1C input').attr('disabled', true);
        document.getElementById("txtLimitofOurTotalLiabilityDesc1C").style.display = "none";
        $('#txtLimitofOurTotalLiabilityDesc1C input').val('');
        document.getElementById("lblTitl8_1C").style.display = "none";
        document.getElementById("lblTitl9_1C").style.display = "none";
    }
}


//2A  
function TransPatternId2AValueChange(val, e, target) {
    if (val == "1") {//現品經銷
        document.getElementById("div_SpotDistribution").style.display = "block";
        document.getElementById("div_SpotDistribution2").style.display = "block";
        document.getElementById("div_brokerage").style.display = "none";
        document.getElementById("div_brokerage2").style.display = "none";
        document.getElementById("div_PurchasingOEM").style.display = "none";
        document.getElementById("div_PurchasingOEM2").style.display = "none";

        document.getElementById("chkCommAgencyAuthorizedAreaId_0").checked = false;
        document.getElementById("chkCommAgencyAuthorizedAreaId_1").checked = false;
        document.getElementById("chkCommAgencyAuthorizedAreaId_2").checked = false;
        document.getElementById("chkCommAgencyAuthorizedAreaId_3").checked = false;
        document.getElementById("chkCommAgencyAuthorizedAreaId_4").checked = false;
        document.getElementById("chkCommAgencyAuthorizedAreaId_5").checked = false;
        document.getElementById("chkCommAgencyAuthorizedAreaId_6").checked = false;

        $('#rblIsSpotDistributionExclusive_Y input').attr('disabled', false);
        $('#rblIsSpotDistributionExclusive_N input').attr('disabled', false);
        //$('#rblSpotDistributionExclusiveItemId_0 input').attr('disabled', false);
        //$('#rblSpotDistributionExclusiveItemId_1 input').attr('disabled', false);
        //$('#rblSpotDistributionExclusiveItemId_2 input').attr('disabled', false);
        var attachmentsContainer = document.getElementById('uceFormFileUpload_attAttachFiles');
        //$(attachmentsContainer.parentNode).find('.TableText.font-red:contains("「佣金代理」選擇約定客戶：請上傳客戶名單!」")').remove();
        $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage11 + '")').remove();
    }
    else if (val == "2") {//佣金代理	
        document.getElementById("div_brokerage").style.display = "block";
        document.getElementById("div_brokerage2").style.display = "block";
        document.getElementById("div_SpotDistribution").style.display = "none";
        document.getElementById("div_SpotDistribution2").style.display = "none";
        document.getElementById("div_PurchasingOEM").style.display = "none";
        document.getElementById("div_PurchasingOEM2").style.display = "none";

        document.getElementById("chkSpotDistributionAuthAreaId_0").checked = false;
        document.getElementById("chkSpotDistributionAuthAreaId_1").checked = false;
        document.getElementById("chkSpotDistributionAuthAreaId_2").checked = false;
        document.getElementById("chkSpotDistributionAuthAreaId_3").checked = false;
        document.getElementById("chkSpotDistributionAuthAreaId_4").checked = false;
        document.getElementById("chkSpotDistributionAuthAreaId_5").checked = false;
        document.getElementById("chkSpotDistributionAuthAreaId_6").checked = false;

        $('#rblIsSpotDistributionExclusive_Y input').attr('disabled', true);
        $('#rblIsSpotDistributionExclusive_N input').attr('disabled', true);
        //$('#rblSpotDistributionExclusiveItemId_3 input').attr('disabled', true);
        //$('#rblSpotDistributionExclusiveItemId_1 input').attr('disabled', true);
        //$('#rblSpotDistributionExclusiveItemId_2 input').attr('disabled', true);

        var attachmentsContainer = document.getElementById('uceFormFileUpload_attAttachFiles');
        // 移除特定字样的段落元素
        //$(attachmentsContainer.parentNode).find('.TableText.font-red:contains("「現品經銷」選擇約定客戶：請上傳客戶名單!」")').remove();
        $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage12 + '")').remove();
    }
    else if (val == "3" || val == "4") {//代工4、採購3
        document.getElementById("div_PurchasingOEM").style.display = "block";
        document.getElementById("div_PurchasingOEM2").style.display = "block";
        document.getElementById("div_SpotDistribution").style.display = "none";
        document.getElementById("div_SpotDistribution2").style.display = "none";
        document.getElementById("div_brokerage").style.display = "none";
        document.getElementById("div_brokerage2").style.display = "none";
        document.getElementById("chkCommAgencyAuthorizedAreaId_0").checked = false;
        document.getElementById("chkCommAgencyAuthorizedAreaId_1").checked = false;
        document.getElementById("chkCommAgencyAuthorizedAreaId_2").checked = false;
        document.getElementById("chkCommAgencyAuthorizedAreaId_3").checked = false;
        document.getElementById("chkCommAgencyAuthorizedAreaId_4").checked = false;
        document.getElementById("chkCommAgencyAuthorizedAreaId_5").checked = false;
        document.getElementById("chkCommAgencyAuthorizedAreaId_6").checked = false;

        var attachmentsContainer = document.getElementById('uceFormFileUpload_attAttachFiles');
        // 移除特定字样的段落元素
        //$(attachmentsContainer.parentNode).find('.TableText.font-red:contains("「現品經銷」選擇約定客戶：請上傳客戶名單!」")').remove();
        //$(attachmentsContainer.parentNode).find('.TableText.font-red:contains("「佣金代理」選擇約定客戶：請上傳客戶名單!」")').remove();
        $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage11 + '")').remove();
        $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage12 + '")').remove();
    }
    else if (val == "5") {
        document.getElementById("div_brokerage").style.display = "none";
        document.getElementById("div_brokerage2").style.display = "none";
        document.getElementById("div_PurchasingOEM").style.display = "none";
        document.getElementById("div_PurchasingOEM2").style.display = "none";
        document.getElementById("div_SpotDistribution").style.display = "none";
        document.getElementById("div_SpotDistribution2").style.display = "none";
        document.getElementById("div_brokerage").style.display = "none";
        document.getElementById("div_brokerage2").style.display = "none";
        document.getElementById("chkCommAgencyAuthorizedAreaId_0").checked = false;
        document.getElementById("chkCommAgencyAuthorizedAreaId_1").checked = false;
        document.getElementById("chkCommAgencyAuthorizedAreaId_2").checked = false;
        document.getElementById("chkCommAgencyAuthorizedAreaId_3").checked = false;
        document.getElementById("chkCommAgencyAuthorizedAreaId_4").checked = false;
        document.getElementById("chkCommAgencyAuthorizedAreaId_5").checked = false;
        document.getElementById("chkCommAgencyAuthorizedAreaId_6").checked = false;

        var attachmentsContainer = document.getElementById('uceFormFileUpload_attAttachFiles');
        // 移除特定字样的段落元素
        //$(attachmentsContainer.parentNode).find('.TableText.font-red:contains("「現品經銷」選擇約定客戶：請上傳客戶名單!」")').remove();
        //$(attachmentsContainer.parentNode).find('.TableText.font-red:contains("「佣金代理」選擇約定客戶：請上傳客戶名單!」")').remove();
        $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage11 + '")').remove();
        $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage12 + '")').remove();
    }
    else {

    }

    if (val == "5") {
        $('#txtTransPattern2A_OtherDesc input').attr('disabled', false);
    }
    else {
        $('#txtTransPattern2A_OtherDesc input').attr('disabled', true);
        $('#txtTransPattern2A_OtherDesc input').val('');//清空
    }


    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return true;
}
function ContractRequirementIdValueNewChange(val, e, target) { //需求
    debugger;
    var bpStation = $("#hfBpStation").val();
    var FormInstID = document.getElementById("uceFormApplyInfoHR_lblFormInstID");
    //如果可以在js判斷退件狀態，可以在js控制將案號顯示=>20240523將判斷寫在pagelosd

    if (bpStation == '' || bpStation == "A") {
        if (val == "2") {
            //去撈立案人合約資料
            atcSelectEmpnoOnChange();
            document.getElementById("atcFilerNo").style.display = "block";
            document.getElementById("div_title1").style.display = "block";
            document.getElementById("div_title2").style.display = "block";
            $('#CaseNumber input').attr('disabled', false);
            document.getElementById("CaseNumber").style.display = "block";


            //debugger;
            ////document.getElementById("CaseNumber").innerHTML = $('#atcContractCode_txt_Text').val();
            //document.getElementById("CaseNumber").innerHTML = $('#atcContractCode_txt_Value').val();

            document.getElementById("div_atcContractCode").style.display = "block";
            document.getElementById("atcContractCode").style.display = "block";
            //$("#div_atcContractCode").show();
            //$("#atcContractCode").show();


            //$('#rblContractTypeId_2 input').prop('checked', true);
            //$('#rblContractTypeId_2 input').attr('disabled', false);

            $('#rblContractTargetId_1 input').attr('disabled', false);
            $('#rblContractTargetId_2 input').attr('disabled', false);
            $('#rblContractTargetId_3 input').attr('disabled', false);
            $('#rblContractTargetId_4 input').attr('disabled', false);
            $('#rblContractTargetId_5 input').attr('disabled', false);
            $('#rblContractTargetId_6 input').attr('disabled', false);
            $('#txtContractName input').attr('disabled', false);
            document.getElementById("div_16k").style.display = "none";
            //選擇既有合約接續案號將標的顯示
            $("#div_ContractTarget").show();

            // 判断元素是否有值
            if (lblContractUseTimes.textContent.trim() !== '') {
                // 獲取元素的文本内容
                const textContent = lblContractUseTimes.textContent;

                // 檢查文本内容是否已经被包裹在 []
                if (!(/^\[.*\]$/.test(textContent))) {
                    // 在有值的情况下，添加 [] 並重新設置文本值
                    lblContractUseTimes.textContent = `[${textContent}]`;
                }
            }
            else {
                // 如果元素为空，則將其内容设为包含1的數组
                lblContractUseTimes.textContent = '[1]';
            }

            var msgConfirm = '';
            msgConfirm += (validateMsg['alertMsgValue'] + '\n');
            result = window.confirm(msgConfirm);

            ////選擇需求2後將負責業務控制唯獨
            //document.querySelectorAll('#atcSalesman input[type="text"]').forEach(function (input) {
            //    input.readOnly = true;
            //});
        }

        //避免在草稿夾非保密合約合約名稱被清空
        const radios = document.getElementsByName('rblContractTypeId');
        let selectedValue = null;
        // 遍歷所有的 radio button，找到被選中的那一個
        for (const radio of radios) {
            if (radio.checked) {
                selectedValue = radio.value;
                break;
            }
        }
        if (val == "1") {
            //草稿隱藏合約案號選項
            document.getElementById("atcFilerNo").style.display = "none";
            document.getElementById("div_title1").style.display = "none";
            document.getElementById("CaseNumber").style.display = "none";
            document.getElementById("atcContractCode").style.display = "none";
            document.getElementById("lblContractUseTimes").style.display = "none";

            $("#lblContractUseTimes").hide();
            $("#CaseNumber").hide();

            

            if (FormInstID == "" || FormInstID == null) {//新增判斷FormInstID空代表新發單，不含退件
                $('#atcContractCode input').val('');
                if (selectedValue != "NOTK") {
                    $('#txtContractName input').val('');
                }
                
                //$('#rblContractTypeId_1 input').prop('checked', false);
                //$('#rblContractTypeId_2 input').prop('checked', false);

                // 獲取具有指定id的元素
                var element = document.getElementById("CaseNumber");
                // 清空元素的内容
                element.innerHTML = "";
                $('#lblContractUseTimes input').val('');
                document.getElementById("lblContractUseTimes").innerHTML = '';
            }
            //選擇新約、不接續案號隱藏標的
            $("#div_ContractTarget").hide();

            ////選擇需求2後將負責業務控制唯獨，這裡控制可使用
            //document.querySelectorAll('#atcSalesman input[type="text"]').forEach(function (input) {
            //    input.readOnly = false;
            //});

        }
        if (val == "3") {
            //草稿隱藏合約案號選項
            document.getElementById("atcFilerNo").style.display = "none";
            document.getElementById("div_title1").style.display = "none";
            document.getElementById("CaseNumber").style.display = "none";
            document.getElementById("atcContractCode").style.display = "none";
            document.getElementById("lblContractUseTimes").style.display = "none";

            $("#lblContractUseTimes").hide();
            $("#CaseNumber").hide();

            if (FormInstID == "" || FormInstID == null) {//新增判斷FormInstID空代表新發單，不含退件
                $('#atcContractCode input').val('');
                if (selectedValue != "NOTK") {
                    $('#txtContractName input').val('');
                }

                //$('#rblContractTypeId_1 input').prop('checked', false);
                //$('#rblContractTypeId_2 input').prop('checked', false);

                // 獲取具有指定id的元素
                var element = document.getElementById("CaseNumber");
                // 清空元素的内容
                element.innerHTML = "";
                $('#lblContractUseTimes input').val('');
                document.getElementById("lblContractUseTimes").innerHTML = '';
            }
            //選擇新約、不接續案號隱藏標的
            $("#div_ContractTarget").hide();

            //20240402新增需求=3的提示，20240524移除需求=3的訊息提示"請上傳原約"，20240527加回需求等於3的提示訊息
            var msgConfirm = '';
            msgConfirm += (validateMsg['alertMsgValue'] + '\n');
            result = window.confirm(msgConfirm);

            ////選擇需求2後將負責業務控制唯獨，這裡控制可使用
            //document.querySelectorAll('#atcSalesman input[type="text"]').forEach(function (input) {
            //    input.readOnly = false;
            //});
        }
    }
    else if (bpStation != '') {//只開啟次數顯示通常發生在b關卡後
        //新約的狀態，次數只會有一次，接續前一案號的選項會另外計算次數
        if (val == "2") {//既有合約
            //簽核時、選項是2
            document.getElementById("div_atcContractCode").style.display = "none";

            // 获取具有 id 为 "lblContractUseTimes" 的元素
            const lblContractUseTimes = document.getElementById('lblContractUseTimes');

            // 判斷元素是否有值
            if (lblContractUseTimes.textContent.trim() !== '') {
                // 獲取元素的文本内容
                const textContent = lblContractUseTimes.textContent;
                // 在有值的情况下，添加 [] 并重新設置文本值
                lblContractUseTimes.textContent = `[${textContent}]`;
            }
        }
        else {//=1、3
            document.getElementById("div_title1").style.display = "none";
            document.getElementById("div_title2").style.display = "none";
            document.getElementById("div_atcContractCode").style.display = "none";
            //// 獲取具有 id 为 "lblContractUseTimes" 的元素
            const lblContractUseTimes = document.getElementById('lblContractUseTimes');
            debugger;
            // 判断元素是否有值
            if (lblContractUseTimes.textContent.trim() !== '') {
                // 獲取元素的文本内容
                const textContent = lblContractUseTimes.textContent;

                // 在有值的情况下，添加 [] 并重新设置文本值
                lblContractUseTimes.textContent = `[${textContent}]`;
            }
            else {
                var tid = $("#hfDataTid").val();
                if (bpStation == "B") {

                    
                } else {
                    // 如果元素為空，則將其内容設為包含1的数组
                    lblContractUseTimes.textContent = '[1]';
                }

                
            }
         }

    }
    else {
        //// 獲取具有 id 为 "lblContractUseTimes" 的元素
        const lblContractUseTimes = document.getElementById('lblContractUseTimes');
        debugger;
        // 判断元素是否有值
        if (lblContractUseTimes.textContent.trim() !== '') {
            // 獲取元素的文本内容
            const textContent = lblContractUseTimes.textContent;

            // 在有值的情况下，添加 [] 并重新设置文本值
            lblContractUseTimes.textContent = `[${textContent}]`;
        }
    }

    

    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return true;
}

function ContractRequirementIdValue(val, e, target) {//需求載入時
    debugger;
    var bpStation = $("#hfBpStation").val();
    var hfDataTid = $("#hfDataTid").val();
    if (bpStation == '') {//發單 要加上退件
        if (val == "2") {//既有合約
            document.getElementById("atcFilerNo").style.display = "block";
            document.getElementById("div_title1").style.display = "block";
            $('#CaseNumber input').attr('disabled', false);
            document.getElementById("CaseNumber").style.display = "block";

            $('#lblContractUseTimes input').attr('disabled', false);
            //document.getElementById("lblContractUseTimes").style.display = "block";

            document.getElementById("atcContractCode").style.display = "block";

            $('#rblContractTypeId_2 input').prop('checked', true);
            $('#rblContractTypeId_2 input').attr('disabled', false);
            $('#rblContractTargetId_1 input').attr('disabled', false);
            $('#rblContractTargetId_2 input').attr('disabled', false);
            $('#rblContractTargetId_3 input').attr('disabled', false);
            $('#rblContractTargetId_4 input').attr('disabled', false);
            $('#rblContractTargetId_5 input').attr('disabled', false);
            $('#rblContractTargetId_6 input').attr('disabled', false);
            $('#txtContractName input').attr('disabled', false);
            //非保密合約把16 + K隱藏
            document.getElementById("div_16k").style.display = "none";

            ////選擇需求2後將負責業務控制唯獨
            //document.querySelectorAll('#atcSalesman input[type="text"]').forEach(function (input) {
            //    input.readOnly = true;
            //});
            //再將負責業務清空原先需等於1時所選值
            document.getElementById('atcSalesman_txt_Text').value = '';
            document.getElementById('atcSalesman_txt_Value').value = '';
        }
        if (val == "1" || val == "3") {//新約 移除需求3 加回來
            document.getElementById("atcFilerNo").style.display = "none";
            document.getElementById("div_title1").style.display = "none";
            document.getElementById("CaseNumber").style.display = "none";
            document.getElementById("atcContractCode").style.display = "none";
            document.getElementById("lblContractUseTimes").style.display = "none";
            ////選擇需求2後將負責業務控制唯獨，這裡控制可使用
            //document.querySelectorAll('#atcSalesman input[type="text"]').forEach(function (input) {
            //    input.readOnly = false;
            //});

        }
    }
    else if (bpStation == 'FINISH' || bpStation == 'L') {//這兩個關卡寫在approve的js function
        if (val == "2") {//既有合約
            document.getElementById("atcFilerNo").style.display = "block";
            document.getElementById("div_title1").style.display = "block";
            $('#CaseNumber input').attr('disabled', false);
            document.getElementById("CaseNumber").style.display = "block";
            document.getElementById("atcContractCode").style.display = "block";

            $('#rblContractTypeId_2 input').prop('checked', true);
            $('#rblContractTypeId_2 input').attr('disabled', false);
            $('#rblContractTargetId_1 input').attr('disabled', false);
            $('#rblContractTargetId_2 input').attr('disabled', false);
            $('#rblContractTargetId_3 input').attr('disabled', false);
            $('#rblContractTargetId_4 input').attr('disabled', false);
            $('#rblContractTargetId_5 input').attr('disabled', false);
            $('#rblContractTargetId_6 input').attr('disabled', false);
            $('#txtContractName input').attr('disabled', false);
            //非保密合約把16 + K隱藏
            document.getElementById("div_16k").style.display = "none";
        }
        else {
           
        }
    }
    else if (bpStation != "") {//20240215新增：錯誤APPLY關卡B  需求=2，沒有使用次數，但DB欄位有寫入
        if (val == "2") {//既有合約
            //簽核時、選項是2
            document.getElementById("div_atcContractCode").style.display = "none";

            // 获取具有 id 为 "lblContractUseTimes" 的元素
            const lblContractUseTimes = document.getElementById('lblContractUseTimes');

            // 判断元素是否有值
            if (lblContractUseTimes.textContent.trim() !== '') {
                // 获取元素的文本内容
                const textContent = lblContractUseTimes.textContent;

                // 在有值的情况下，添加 [] 并重新设置文本值
                lblContractUseTimes.textContent = `[${textContent}]`;
            }

        }
        else {//=1、3
            // 获取具有 id 为 "lblContractUseTimes" 的元素
            const lblContractUseTimes = document.getElementById('lblContractUseTimes');

            // 判断元素是否有值
            if (lblContractUseTimes.textContent.trim() !== '') {
                // 獲取元素的文本内容
                const textContent = lblContractUseTimes.textContent;

                // 在有值的情况下，添加 [] 並重新設置文本值
                lblContractUseTimes.textContent = `[${textContent}]`;
            }
            //20240319避免關卡B在第一次開啟就顯示使用次數(使用案號CaseNumber為空判斷)
            var caseNumberElement = document.getElementById("CaseNumber");
            if (caseNumberElement) {
                var caseNumber = caseNumberElement.textContent.trim();
            }

            if (val == "1" && caseNumber == "") {
                $("#lblContractUseTimes").hide();
            }
        }
    }
    else {

    }

    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return true;
}
function ContractRequirementIdUSEReturn(val, e, target) {
    debugger;
    var bpStation = $("#hfBpStation").val();
    var hfDataTid = $("#hfDataTid").val();
    //20240529新增
    const lblContractUseTimes = document.getElementById('lblContractUseTimes');

    // 判斷元素是否有值加[]
    if (lblContractUseTimes.textContent.trim() !== '') {
        // 獲取元素的文本内容
        const textContent = lblContractUseTimes.textContent;

        // 在有值的情况下，添加 [] 并重新設置文本值
        lblContractUseTimes.textContent = `[${textContent}]`;
    }


    if (bpStation == '' && hfDataTid != '') {//需求-20240523退件重送申請人關卡
        if (val == "2") {//既有合約
            document.getElementById("atcFilerNo").style.display = "block";
            document.getElementById("div_title1").style.display = "block";
            $('#CaseNumber input').attr('disabled', false);
            document.getElementById("CaseNumber").style.display = "block";
            $('#lblContractUseTimes input').attr('disabled', false);
            $('#rblContractTargetId_1 input').attr('disabled', false);
            $('#rblContractTargetId_2 input').attr('disabled', false);
            $('#rblContractTargetId_3 input').attr('disabled', false);
            $('#rblContractTargetId_4 input').attr('disabled', false);
            $('#rblContractTargetId_5 input').attr('disabled', false);
            $('#rblContractTargetId_6 input').attr('disabled', false);
            $('#txtContractName input').attr('disabled', false);
            //非保密合約把16 + K隱藏
            document.getElementById("div_16k").style.display = "none";


        }
        if (val == "1" || val == "3") {//新約 移除需求3 加回來

            // 20240809退件合約案號移到最前面
            var divToMove = document.querySelector('.col-3');
            var targetDiv = document.getElementById('div_title1');
            targetDiv.parentNode.insertBefore(divToMove, targetDiv);

            //document.getElementById("div_title1").style.display = "none";
            //document.getElementById("CaseNumber").style.display = "none";
            //document.getElementById("lblContractUseTimes").style.display = "none";


            //// 获取具有 id 为 "lblContractUseTimes" 的元素
            //const lblContractUseTimes = document.getElementById('lblContractUseTimes');

            //// 判断元素是否有值
            //if (lblContractUseTimes.textContent.trim() !== '') {
            //    // 获取元素的文本内容
            //    const textContent = lblContractUseTimes.textContent;

            //    // 在有值的情况下，添加 [] 并重新设置文本值
            //    lblContractUseTimes.textContent = `[${textContent}]`;
            //}

        }
        
    }
    else {
        // 20240809簽核中合約案號移到最前面
        var divToMove = document.querySelector('.col-3');
        var targetDiv = document.getElementById('div_title1');
        targetDiv.parentNode.insertBefore(divToMove, targetDiv);

    }

    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return true;
}

function ContractRequirementIdApprove(val, e, target) {//需求 待辦夾 approve
    debugger;
    //或是可以將lblContractUseTimes[]直接加在最下面
    var bpStation = $("#hfBpStation").val();
    if (bpStation == '' || bpStation == 'L' || bpStation == 'A' || bpStation == 'FINISH') {
        //20240524加上關卡L收件夾跟FINISH 少了會簽關卡A也是使用APPROVE
        //這個funcction用在approve，bpStation == ''申請人代辦夾使用  
        if (val == "2") {//既有合約
            document.getElementById("atcFilerNo").style.display = "block";
            document.getElementById("div_title1").style.display = "block";
            $('#CaseNumber input').attr('disabled', false);
            document.getElementById("CaseNumber").style.display = "block";

            $('#lblContractUseTimes input').attr('disabled', false);
            document.getElementById("lblContractUseTimes").style.display = "block";

            //20240215代辦夾approve不顯示
            document.getElementById("div_atcContractCode").style.display = "none";
            document.getElementById("atcContractCode").style.display = "none";
            // 獲取具有 id 为 "lblContractUseTimes" 的元素加入[]
            const lblContractUseTimes = document.getElementById('lblContractUseTimes');
            if (lblContractUseTimes.textContent.trim() !== '') {
                const textContent = lblContractUseTimes.textContent;
                lblContractUseTimes.textContent = `[${textContent}]`;
            }


            //$('#rblContractTypeId_2 input').prop('checked', true);//需求等於2不需要控制文件點選1
            //但需要判斷文件等於保密合約k印藏標的區塊
            $('#rblContractTypeId_2 input').attr('disabled', false);
            $('#rblContractTargetId_1 input').attr('disabled', false);
            $('#rblContractTargetId_2 input').attr('disabled', false);
            $('#rblContractTargetId_3 input').attr('disabled', false);
            $('#rblContractTargetId_4 input').attr('disabled', false);
            $('#rblContractTargetId_5 input').attr('disabled', false);
            $('#rblContractTargetId_6 input').attr('disabled', false);
            $('#txtContractName input').attr('disabled', false);
            //非保密合約把16 + K隱藏
            document.getElementById("div_16k").style.display = "none";


        }
        if (val == "1" || val == "3") {//新約 移除需求3 加回來
            ////document.getElementById("atcFilerNo").style.display = "none";
            //document.getElementById("div_title1").style.display = "none";
            //document.getElementById("CaseNumber").style.display = "none";
            ////document.getElementById("atcContractCode").style.display = "none";
            //document.getElementById("lblContractUseTimes").style.display = "none";


            document.getElementById("div_title2").style.display = "none";
            document.getElementById("div_title1").style.display = "none";
            //1212新增，簽核畫面和月使用次數沒有[]
            document.getElementById("div_atcContractCode").style.display = "none";

            // 获取具有 id 为 "lblContractUseTimes" 的元素
            const lblContractUseTimes = document.getElementById('lblContractUseTimes');

            // 判斷元素是否有值加入[]
            if (lblContractUseTimes.textContent.trim() !== '') {
                const textContent = lblContractUseTimes.textContent;
                lblContractUseTimes.textContent = `[${textContent}]`;
            }

        }
    }
    else if (bpStation == 'FINISH' || bpStation == 'L') {
        if (val == "2") {//既有合約
            document.getElementById("atcFilerNo").style.display = "block";
            document.getElementById("div_title1").style.display = "block";
            $('#CaseNumber input').attr('disabled', false);
            document.getElementById("CaseNumber").style.display = "block";
            document.getElementById("atcContractCode").style.display = "block";

            $('#rblContractTypeId_2 input').prop('checked', true);
            $('#rblContractTypeId_2 input').attr('disabled', false);
            $('#rblContractTargetId_1 input').attr('disabled', false);
            $('#rblContractTargetId_2 input').attr('disabled', false);
            $('#rblContractTargetId_3 input').attr('disabled', false);
            $('#rblContractTargetId_4 input').attr('disabled', false);
            $('#rblContractTargetId_5 input').attr('disabled', false);
            $('#rblContractTargetId_6 input').attr('disabled', false);
            $('#txtContractName input').attr('disabled', false);
            //非保密合約把16 + K隱藏
            document.getElementById("div_16k").style.display = "none";
        }
        else {
            //1212新增，簽核畫面和月使用次數沒有[]
            document.getElementById("div_atcContractCode").style.display = "none";

            // 获取具有 id 为 "lblContractUseTimes" 的元素
            const lblContractUseTimes = document.getElementById('lblContractUseTimes');

            // 判断元素是否有值
            if (lblContractUseTimes.textContent.trim() !== '') {
                // 获取元素的文本内容
                const textContent = lblContractUseTimes.textContent;

                // 在有值的情况下，添加 [] 并重新设置文本值
                lblContractUseTimes.textContent = `[${textContent}]`;
            }
            document.getElementById("div_title1").style.display = "none";
            document.getElementById("div_title2").style.display = "none";
        }
    }
    else {
        //代辦夾
        document.getElementById("div_title1").style.display = "none";
        document.getElementById("div_title2").style.display = "none";
    }

    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return true;
}
function OurSideItemIdValueChange(val, e, target) {
    if (val.includes("2")) {
        $('#txtOurSideItemDesc input').attr('disabled', false);
    }
    else {
        $('#txtOurSideItemDesc input').attr('disabled', true);
        $('#txtOurSideItemDesc input').val('');//清空
    }


    var selectedValues = [];
    $(target).parent().find(':checked').each(function () {
        selectedValues.push($(this).next('label:first').html());
    });
    $(target).find('input').val(selectedValues.join('; '));
    return true;
}
function OurSideIdentityIdValueChange(val, e, target) {//對方身分
    var $hidContractTargetValue = $('#hidContractTarget input').val();
    var radioButtons = document.querySelectorAll('input[type="radio"][name="rblContractTargetId"]');
    var selectedrblContractTargetIdValue = ""; // 初始化选中的值为空字符串
    //20240129可以在val重選時就清空掉附加檔案底下文字
    var attachmentsContainer = document.getElementById('uceFormFileUpload_attAttachFiles');
    // 移除特定字样的段落元素
    //$(attachmentsContainer.parentNode).find('.TableText.font-red:contains("有選擇「我方責任事項」：請上傳報價單!")').remove();//1b
    //$(attachmentsContainer.parentNode).find('.TableText.font-red:contains("請上傳 業主訂單、得標通知 和報價單!")').remove();//1b
    //$(attachmentsContainer.parentNode).find('.TableText.font-red:contains("「交期、價格」選擇單次交易合約：請上傳報價單和訂單!")').remove();//1a
    //$(attachmentsContainer.parentNode).find('.TableText.font-red:contains("「我方工作內容」選擇廢棄物清除：請上傳處理場許可證!")').remove();//1c
    //$(attachmentsContainer.parentNode).find('.TableText.font-red:contains("有填寫「我方接單後的發包內容」：請上傳 客戶訂單或合約、報價單和我方採購單!")').remove();//2c
    //$(attachmentsContainer.parentNode).find('.TableText.font-red:contains("「現品經銷」選擇約定客戶：請上傳客戶名單!」")').remove();//2a
    //$(attachmentsContainer.parentNode).find('.TableText.font-red:contains("「佣金代理」選擇約定客戶：請上傳客戶名單!」")').remove();//2a
    //$(attachmentsContainer.parentNode).find('.TableText.font-red:contains("有填寫「我方接單後的發包內容」：請上傳 客戶訂單或合約、報價單和我方採購單!")').remove();//2c
    //$(attachmentsContainer.parentNode).find('.TableText.font-red:contains("有填寫「計畫名稱」：請上傳計畫書!")').remove();//2c
    //$(attachmentsContainer.parentNode).find('.TableText.font-red:contains("有填寫「其他發包內容」：請上傳 報價單、採購單 和我方採購單!")').remove();//2c的2b
    //$(attachmentsContainer.parentNode).find('.TableText.font-red:contains("「租賃標的物」選擇不動產：請上傳謄本、產權證明!")').remove();//3d

    $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage2 + '")').remove();
    $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage6 + '")').remove();
    $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage1 + '")').remove();
    $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage3 + '")').remove();
    $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage13 + '")').remove();//2c
    $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage11 + '")').remove();//2a
    $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage12 + '")').remove();//2a
    $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage14 + '")').remove();//2c
    $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage15 + '")').remove();//2c的2b
    $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage16 + '")').remove();//3d
    // 遍历单选按钮元素
    radioButtons.forEach(function (radioButton) {
        if (radioButton.checked) {
            selectedrblContractTargetIdValue = radioButton.value; // 如果單選按鈕被選中，將其值賦给selectedValue變量
        }
    });


    if (selectedrblContractTargetIdValue == "A") {

        if (val == "1") {
            $("#div_all, #div_1B, #div_1C, #div_2A, #div_2B, #div_2C, #div_3D, #div_4E, #div_5A, #div_16k").hide();
            $("#div_1A").show();
            var attachmentsContainer = document.getElementById('uceFormFileUpload_attAttachFiles');
            //$(attachmentsContainer.parentNode).find('.TableText.font-red:contains("請上傳 報價單/商品提報單!")').remove();
            $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage5 + '")').remove();
        }
        else if (val == "2") {
            $("#div_all, #div_1A, #div_1B, #div_1C, #div_2B, #div_2C, #div_3D, #div_4E, #div_5A, #div_16k").hide();
            $("#div_2A").show();
            var attachmentsContainer = document.getElementById('uceFormFileUpload_attAttachFiles');
            //$(attachmentsContainer.parentNode).find('.TableText.font-red:contains("請上傳 報價單/商品提報單!")').remove();//5a
            $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage5 + '")').remove();
        }
        else if (val == "5") {
            $("#div_all, #div_1A, #div_1B, #div_1C, #div_2A, #div_2B, #div_2C, #div_3D, #div_4E, #div_16k").hide();
            $("#div_5A").show();
            //20240129新增附加檔案下面提示
            var attachmentsContainer = document.getElementById('uceFormFileUpload_attAttachFiles');
            //$(attachmentsContainer.parentNode).find('.TableText.font-red:contains("請上傳 報價單/商品提報單!")').remove();
            $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage5 + '")').remove();
            var errorMessageElement = document.createElement('p');
            errorMessageElement.textContent = valueErrorMessageText["ErrorMessage5"];
            errorMessageElement.classList.add('TableText', 'font-red');
            attachmentsContainer.parentNode.insertBefore(errorMessageElement, attachmentsContainer.nextSibling);
        }
        else if (val == "3" || val == "4" || val == "6") {
            $("#div_1A, #div_1B, #div_1C, #div_2A, #div_2B, #div_2C, #div_3D, #div_4E, #div_5A, #div_16k").hide();
            $("#div_all").show();
            var attachmentsContainer = document.getElementById('uceFormFileUpload_attAttachFiles');
            //$(attachmentsContainer.parentNode).find('.TableText.font-red:contains("請上傳 報價單/商品提報單!")').remove();//5a
            $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage5 + '")').remove();
        }
        else if (val == "6") {
            $('#txtOurSideIdentity_OtherDesc input').prop('disabled', false);
            var attachmentsContainer = document.getElementById('uceFormFileUpload_attAttachFiles');
            //$(attachmentsContainer.parentNode).find('.TableText.font-red:contains("請上傳 報價單/商品提報單!")').remove();//5a
            $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage5 + '")').remove();
        }
        else {

        }
    }

    if (selectedrblContractTargetIdValue == "B") {
        if (val == "1") {
            $("#div_all, #div_1A, #div_1C, #div_2A, #div_2B, #div_2C, #div_3D, #div_4E, #div_5A, #div_16k").hide();
            $("#div_1B").show();
            //2b移除附加檔案提示文字
            var attachmentsContainer = document.getElementById('uceFormFileUpload_attAttachFiles');
            $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage7 + '")').remove();

            //20240129新增附加檔案下面提示
            $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage6 + '")').remove();
            var errorMessageElement = document.createElement('p');
            errorMessageElement.textContent = valueErrorMessageText["ErrorMessage6"];
            errorMessageElement.classList.add('TableText', 'font-red');
            attachmentsContainer.parentNode.insertBefore(errorMessageElement, attachmentsContainer.nextSibling);
        }
        else if (val == "2") {
            $("#div_all, #div_1A, #div_1B, #div_1C, #div_2A, #div_2C, #div_3D, #div_4E, #div_5A, #div_16k").hide();
            $("#div_2B").show();
            // 获取新增附件的父元素
            var attachmentsContainer = document.getElementById('uceFormFileUpload_attAttachFiles');
            // 移除特定字样的段落元素
            $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage6 + '")').remove();
            $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage7 + '")').remove();
            // 创建一个新的段落元素
            var errorMessageElement = document.createElement('p');
            // 设置段落元素的文本和样式
            errorMessageElement.textContent = valueErrorMessageText["ErrorMessage7"];
            errorMessageElement.classList.add('TableText', 'font-red');
            // 将段落元素插入到新增附件的下方
            attachmentsContainer.parentNode.insertBefore(errorMessageElement, attachmentsContainer.nextSibling);
        }
        else if (val == "3" || val == "4" || val == "5" || val == "6") {
            $("#div_1A, #div_1B, #div_1C, #div_2A, #div_2B, #div_2C, #div_3D, #div_4E, #div_5A, #div_16k").hide();
            $("#div_all").show();
            //2b移除附加檔案提示文字
            var attachmentsContainer = document.getElementById('uceFormFileUpload_attAttachFiles');
            // 移除特定字样的段落元素
            $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage7 + '")').remove();
            $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage6 + '")').remove();
        }
        else {

        }
    }

    if (selectedrblContractTargetIdValue == "C") {


        if (val == "1") {
            $("#div_all, #div_1A, #div_1B, #div_2A, #div_2B, #div_2C, #div_3D, #div_4E, #div_5A, #div_16k").hide();
            $("#div_1C").show();
            //2c移除附加檔案提示文字
            var attachmentsContainer = document.getElementById('uceFormFileUpload_attAttachFiles');
            $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage13 + '")').remove();
            $('#rblTypeId2C_0 input').prop('checked', false);
            $('#rblTypeId2C_1 input').prop('checked', false);
            //2c 類型-非接單後的發包2b
            $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage14 + '")').remove();
            $('#rblNonOrderTypeId_0 input').prop('checked', false);
            $('#rblNonOrderTypeId_1 input').prop('checked', false);
        }
        else if (val == "2") {
            $("#div_all, #div_1A, #div_1B, #div_1C, #div_2A, #div_2B, #div_3D, #div_4E, #div_5A, #div_16k").hide();
            $("#div_2C").show();

        }
        else if (val == "3" || val == "4" || val == "5" || val == "6") {
            $("#div_1A, #div_1B, #div_1C, #div_2A, #div_2B, #div_2C, #div_3D, #div_4E, #div_5A, #div_16k").hide();
            $("#div_all").show();
            //2c移除附加檔案提示文字
            var attachmentsContainer = document.getElementById('uceFormFileUpload_attAttachFiles');
            $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage13 + '")').remove();
            $('#rblTypeId2C_0 input').prop('checked', false);
            $('#rblTypeId2C_1 input').prop('checked', false);
            //2c 類型-非接單後的發包2b
            $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage14 + '")').remove();
            $('#rblNonOrderTypeId_0 input').prop('checked', false);
            $('#rblNonOrderTypeId_1 input').prop('checked', false);
        }
        else {

        }
    }

    if (selectedrblContractTargetIdValue == "D") {

        if (val == "3") {
            $("#div_all, #div_1A, #div_1B, #div_1C, #div_2A, #div_2B, #div_2C, #div_3D, #div_4E, #div_5A, #div_16k").hide();
            $("#div_3D").show();
            //2b移除附加檔案提示文字
            var attachmentsContainer = document.getElementById('uceFormFileUpload_attAttachFiles');
            // 移除特定字样的段落元素
            $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage7 + '")').remove();
        }
        else {

        }
    }

    if (selectedrblContractTargetIdValue == "E") {

        if (val == "4") {
            $("#div_all, #div_1A, #div_1B, #div_1C, #div_2A, #div_2B, #div_2C, #div_3D, #div_5A, #div_16k").hide();
            $("#div_4E").show();
            //2b移除附加檔案提示文字
            var attachmentsContainer = document.getElementById('uceFormFileUpload_attAttachFiles');
            // 移除特定字样的段落元素
            $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage7 + '")').remove();
        }
        else if (val == "6") {
            $("#div_1A, #div_1B, #div_1C, #div_2A, #div_2B, #div_2C, #div_3D, #div_4E, #div_5A, #div_16k").hide();
            $("#div_all").show();
            //2b移除附加檔案提示文字
            var attachmentsContainer = document.getElementById('uceFormFileUpload_attAttachFiles');
            // 移除特定字样的段落元素
            $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage7 + '")').remove();
        }
        else {

        }
    }

    if (selectedrblContractTargetIdValue == "F") {

        $("#div_all").show();
        $("#div_1A, #div_1B, #div_1C, #div_2A, #div_2B, #div_2C, #div_3D, #div_4E, #div_5A, #div_16k").hide();
        //2b移除附加檔案提示文字
        var attachmentsContainer = document.getElementById('uceFormFileUpload_attAttachFiles');
        // 移除特定字样的段落元素
        $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage7 + '")').remove();
    }


    if (val == "6") {
        $('#txtOurSideIdentity_OtherDesc input').attr('disabled', false);
    }
    else {
        $('#txtOurSideIdentity_OtherDesc input').attr('disabled', true);
        $('#txtOurSideIdentity_OtherDesc input').val('');
    }
    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return true;
}

function ContractTypeIdValueChange(val, e, target) {
    if (val == "NOTK") {
        $('#rblContractTargetId_1 input').attr('disabled', false);
        $('#rblContractTargetId_2 input').attr('disabled', false);
        $('#rblContractTargetId_3 input').attr('disabled', false);
        $('#rblContractTargetId_4 input').attr('disabled', false);
        $('#rblContractTargetId_5 input').attr('disabled', false);
        $('#rblContractTargetId_6 input').attr('disabled', false);
        /*document.getElementById("txtContractName").disabled = false;*/
        $('#txtContractName input').attr('disabled', false);
        document.getElementById("div_16k").style.display = "none";
        $("#div_ContractTarget").show();
    }
    else if (val == "K") {
        $('#rblContractTargetId_1 input').attr('disabled', true);
        $('#rblContractTargetId_2 input').attr('disabled', true);
        $('#rblContractTargetId_3 input').attr('disabled', true);
        $('#rblContractTargetId_4 input').attr('disabled', true);
        $('#rblContractTargetId_5 input').attr('disabled', true);
        $('#rblContractTargetId_6 input').attr('disabled', true);
        $('#txtContractName input').attr('disabled', true);
        /*document.getElementById("txtContractName").value = "";*/
        $('#txtContractName input').val('');
        $('#txtContractTarget_OtherDesc input').attr('disabled', true);
        $('#txtContractTarget_OtherDesc input').val('');
        $('#rblContractTargetId_1 input').prop('checked', false);
        $('#rblContractTargetId_2 input').prop('checked', false);
        $('#rblContractTargetId_3 input').prop('checked', false);
        $('#rblContractTargetId_4 input').prop('checked', false);
        $('#rblContractTargetId_5 input').prop('checked', false);
        $('#rblContractTargetId_6 input').prop('checked', false);

        document.getElementById("div_1A").style.display = "none";
        document.getElementById("div_1B").style.display = "none";
        document.getElementById("div_1C").style.display = "none";
        document.getElementById("div_2A").style.display = "none";
        document.getElementById("div_2B").style.display = "none";
        document.getElementById("div_2C").style.display = "none";
        document.getElementById("div_3D").style.display = "none";
        document.getElementById("div_4E").style.display = "none";
        document.getElementById("div_5A").style.display = "none";
        document.getElementById("div_all").style.display = "none";
        document.getElementById("div_16k").style.display = "block";
        
    }
    else {
        $('#rblContractTargetId_1 input').attr('disabled', true);
        $('#rblContractTargetId_2 input').attr('disabled', true);
        $('#rblContractTargetId_3 input').attr('disabled', true);
        $('#rblContractTargetId_4 input').attr('disabled', true);
        $('#rblContractTargetId_5 input').attr('disabled', true);
        $('#rblContractTargetId_6 input').attr('disabled', true);

        $('#txtContractName input').attr('disabled', true);
        $('#txtContractName input').val('');
        //一併清空標的text
        $('#txtContractTarget_OtherDesc input').attr('disabled', true);
        $('#txtContractTarget_OtherDesc input').val('');
        $('#rblContractTargetId_1 input').prop('checked', false);
        $('#rblContractTargetId_2 input').prop('checked', false);
        $('#rblContractTargetId_3 input').prop('checked', false);
        $('#rblContractTargetId_4 input').prop('checked', false);
        $('#rblContractTargetId_5 input').prop('checked', false);
        $('#rblContractTargetId_6 input').prop('checked', false);

        document.getElementById("div_1A").style.display = "none";
        document.getElementById("div_1B").style.display = "none";
        document.getElementById("div_1C").style.display = "none";
        document.getElementById("div_2A").style.display = "none";
        document.getElementById("div_2B").style.display = "none";
        document.getElementById("div_2C").style.display = "none";
        document.getElementById("div_3D").style.display = "none";
        document.getElementById("div_4E").style.display = "none";
        document.getElementById("div_5A").style.display = "none";
        document.getElementById("div_all").style.display = "none";
        document.getElementById("div_16k").style.display = "none";

    }

    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return true;
}
function ContractTypeIdValue(val, e, target) {
    debugger;
    if (val == "NOTK") {
        $('#rblContractTargetId_1 input').attr('disabled', false);
        $('#rblContractTargetId_2 input').attr('disabled', false);
        $('#rblContractTargetId_3 input').attr('disabled', false);
        $('#rblContractTargetId_4 input').attr('disabled', false);
        $('#rblContractTargetId_5 input').attr('disabled', false);
        $('#rblContractTargetId_6 input').attr('disabled', false);
        $('#txtContractName input').attr('disabled', false);
        //非保密合約把16 + K隱藏
        document.getElementById("div_16k").style.display = "none";
        $("#div_ContractTarget").show();
    }
    else if (val == "K") {

        $('#rblContractTargetId_1 input').attr('disabled', true);
        $('#rblContractTargetId_2 input').attr('disabled', true);
        $('#rblContractTargetId_3 input').attr('disabled', true);
        $('#rblContractTargetId_4 input').attr('disabled', true);
        $('#rblContractTargetId_5 input').attr('disabled', true);
        $('#rblContractTargetId_6 input').attr('disabled', true);
        $('#txtContractName input').attr('disabled', true);
        $('#txtContractName input').val('');

        $('#txtContractTarget_OtherDesc input').attr('disabled', true);
        $('#txtContractTarget_OtherDesc input').val('');
        $('#rblContractTargetId_1 input').prop('checked', false);
        $('#rblContractTargetId_2 input').prop('checked', false);
        $('#rblContractTargetId_3 input').prop('checked', false);
        $('#rblContractTargetId_4 input').prop('checked', false);
        $('#rblContractTargetId_5 input').prop('checked', false);
        $('#rblContractTargetId_6 input').prop('checked', false);
        $("#div_ContractTarget").hide();

        document.getElementById("div_1A").style.display = "none";
        document.getElementById("div_1B").style.display = "none";
        document.getElementById("div_1C").style.display = "none";
        document.getElementById("div_2A").style.display = "none";
        document.getElementById("div_2B").style.display = "none";
        document.getElementById("div_2C").style.display = "none";
        document.getElementById("div_3D").style.display = "none";
        document.getElementById("div_4E").style.display = "none";
        document.getElementById("div_5A").style.display = "none";
        document.getElementById("div_all").style.display = "none";
        document.getElementById("div_16k").style.display = "block";
        document.getElementById("div_ContractTarget").style.display = "none";//保密把標的也關起來
    }
    else {
        $('#txtContractName input').attr('disabled', true);

    }

    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return true;
}
function ContractTargetIdValueChange(val, e, target) {//標的

    var $hidOurSideIdentityValue = $('#hidOurSideIdentity input').val();
    var $rblOurSideIdentityIdValue = $('#rblOurSideIdentityId input').val();

    //20240129可以在val重選時就清空掉附加檔案底下文字
    var attachmentsContainer = document.getElementById('uceFormFileUpload_attAttachFiles');
    // 移除特定字样的段落元素
    $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage2 + '")').remove();
    $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage6 + '")').remove();
    $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage1 + '")').remove();
    $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage3 + '")').remove();
    $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage4 + '")').remove();
    $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage13 + '")').remove();
    $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage12 + '")').remove();
    $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage11 + '")').remove();
    $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage14 + '")').remove();
    $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage15 + '")').remove();
    $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage16 + '")').remove();
    //抓取對方身分值
    var radioButtons = document.querySelectorAll('input[type="radio"][name="rblOurSideIdentityId"]');
    var selectedrblOurSideIdentityIdValue = ""; // 初始化选中的值为空字符串

    // 遍历单选按钮元素
    radioButtons.forEach(function (radioButton) {
        if (radioButton.checked) {
            selectedrblOurSideIdentityIdValue = radioButton.value; // 如果单选按钮被选中，将其值赋给selectedValue变量
        }
    });


    if (selectedrblOurSideIdentityIdValue == "1") {
        if (val == "A") {
            $("#div_all").hide();
            $("#div_1A").show();
            $("#div_1B").hide();
            $("#div_1C").hide();
            $("#div_2A").hide();
            $("#div_2B").hide();
            $("#div_2C").hide();
            $("#div_3D").hide();
            $("#div_4E").hide();
            $("#div_5A").hide();
            $("#div_16k").hide();

            //20240129清空1b我方責任事項
            var table = document.getElementById('ext-36');
            var checkboxes = table.querySelectorAll('input[type="checkbox"]');
            // 遍历每个 checkbox，并将其勾选状态设置为未勾选
            checkboxes.forEach(function (checkbox) {
                checkbox.checked = false;
            });
            //20240129清空1c 我方工作內容
            $('#rblOurWorkContentId_0 input').prop('checked', false);
            $('#rblOurWorkContentId_1 input').prop('checked', false);
            $('#rblOurWorkContentId_2 input').prop('checked', false);
            $('#rblOurWorkContentId_3 input').prop('checked', false);
            $('#rblOurWorkContentId_4 input').prop('checked', false);
            $('#rblOurWorkContentId_5 input').prop('checked', false);

            var attachmentsContainer = document.getElementById('uceFormFileUpload_attAttachFiles');
            //$(attachmentsContainer.parentNode).find('.TableText.font-red:contains("請上傳 業主訂單、得標通知 和報價單!")').remove();//1b
            $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage6 + '")').remove();
        }
        else if (val == "B") {
            $("#div_all").hide();
            $("#div_1A").hide();
            $("#div_1B").show();
            $("#div_1C").hide();
            $("#div_2A").hide();
            $("#div_2B").hide();
            $("#div_2C").hide();
            $("#div_3D").hide();
            $("#div_4E").hide();
            $("#div_5A").hide();
            $("#div_16k").hide();
            //20240129清空1a 交期、價格
            $('#rblDeliveryDateAndPriceId_0 input').prop('checked', false);
            $('#rblDeliveryDateAndPriceId_1 input').prop('checked', false);
            $('#rblDeliveryDateAndPriceId_2 input').prop('checked', false);

            //20240129清空1c 我方工作內容
            $('#rblOurWorkContentId_0 input').prop('checked', false);
            $('#rblOurWorkContentId_1 input').prop('checked', false);
            $('#rblOurWorkContentId_2 input').prop('checked', false);
            $('#rblOurWorkContentId_3 input').prop('checked', false);
            $('#rblOurWorkContentId_4 input').prop('checked', false);
            $('#rblOurWorkContentId_5 input').prop('checked', false);

            //20240129新增附加檔案下面提示
            var attachmentsContainer = document.getElementById('uceFormFileUpload_attAttachFiles');
            $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage6 + '")').remove();
            var errorMessageElement = document.createElement('p');
            errorMessageElement.textContent = valueErrorMessageText["ErrorMessage6"];
            errorMessageElement.classList.add('TableText', 'font-red');
            attachmentsContainer.parentNode.insertBefore(errorMessageElement, attachmentsContainer.nextSibling);
        }
        else if (val == "C") {
            $("#div_all").hide();
            $("#div_1A").hide();
            $("#div_1B").hide();
            $("#div_1C").show();
            $("#div_2A").hide();
            $("#div_2B").hide();
            $("#div_2C").hide();
            $("#div_3D").hide();
            $("#div_4E").hide();
            $("#div_5A").hide();
            $("#div_16k").hide();
            //20240129清空1a 交期、價格
            $('#rblDeliveryDateAndPriceId_0 input').prop('checked', false);
            $('#rblDeliveryDateAndPriceId_1 input').prop('checked', false);
            $('#rblDeliveryDateAndPriceId_2 input').prop('checked', false);
            //20240129清空1b我方責任事項
            var table = document.getElementById('ext-36');
            var checkboxes = table.querySelectorAll('input[type="checkbox"]');
            // 遍歷每个 checkbox，並將其狀態設置為未勾選
            checkboxes.forEach(function (checkbox) {
                checkbox.checked = false;
            });

            var attachmentsContainer = document.getElementById('uceFormFileUpload_attAttachFiles');
            $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage6 + '")').remove();
        }
        else if (val == "D" || val == "E" || val == "F") {
            debugger;
            $("#div_all").show();
            $("#div_1A").hide();
            $("#div_1B").hide();
            $("#div_1C").hide();
            $("#div_2A").hide();
            $("#div_2B").hide();
            $("#div_2C").hide();
            $("#div_3D").hide();
            $("#div_4E").hide();
            $("#div_5A").hide();
            $("#div_16k").hide();
            //20240129清空1a 交期、價格
            $('#rblDeliveryDateAndPriceId_0 input').prop('checked', false);
            $('#rblDeliveryDateAndPriceId_1 input').prop('checked', false);
            $('#rblDeliveryDateAndPriceId_2 input').prop('checked', false);
            //20240129清空1b我方責任事項
            var table = document.getElementById('ext-36');
            var checkboxes = table.querySelectorAll('input[type="checkbox"]');
            //遍歷每個checkbox，並將其設置為未勾選
            checkboxes.forEach(function (checkbox) {
                checkbox.checked = false;
            });
            //20240129清空1c 我方工作內容
            $('#rblOurWorkContentId_0 input').prop('checked', false);
            $('#rblOurWorkContentId_1 input').prop('checked', false);
            $('#rblOurWorkContentId_2 input').prop('checked', false);
            $('#rblOurWorkContentId_3 input').prop('checked', false);
            $('#rblOurWorkContentId_4 input').prop('checked', false);
            $('#rblOurWorkContentId_5 input').prop('checked', false);

            var attachmentsContainer = document.getElementById('uceFormFileUpload_attAttachFiles');
            $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage6 + '")').remove();
        }
        else {
            // Handle other cases if needed
        }
    }

    if (selectedrblOurSideIdentityIdValue == "2") {//2
        if (val == "A") {
            $("#div_all").hide();
            $("#div_1A").hide();
            $("#div_1B").hide();
            $("#div_1C").hide();
            $("#div_2A").show();
            $("#div_2B").hide();
            $("#div_2C").hide();
            $("#div_3D").hide();
            $("#div_4E").hide();
            $("#div_5A").hide();
            $("#div_16k").hide();
            //20240129清空1a 交期、價格
            $('#rblDeliveryDateAndPriceId_0 input').prop('checked', false);
            $('#rblDeliveryDateAndPriceId_1 input').prop('checked', false);
            $('#rblDeliveryDateAndPriceId_2 input').prop('checked', false);
            //20240129清空1b我方責任事項
            var table = document.getElementById('ext-36');
            var checkboxes = table.querySelectorAll('input[type="checkbox"]');
            //遍歷每個checkbox，並將其設置為未勾選
            checkboxes.forEach(function (checkbox) {
                checkbox.checked = false;
            });
            //20240129清空1c 我方工作內容
            $('#rblOurWorkContentId_0 input').prop('checked', false);
            $('#rblOurWorkContentId_1 input').prop('checked', false);
            $('#rblOurWorkContentId_2 input').prop('checked', false);
            $('#rblOurWorkContentId_3 input').prop('checked', false);
            $('#rblOurWorkContentId_4 input').prop('checked', false);
            $('#rblOurWorkContentId_5 input').prop('checked', false);

            //2b移除附加檔案提示文字
            var attachmentsContainer = document.getElementById('uceFormFileUpload_attAttachFiles');
            $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage7 + '")').remove();
            //2c移除附加檔案提示文字
            $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage13 + '")').remove();
            $('#rblTypeId2C_0 input').prop('checked', false);
            $('#rblTypeId2C_1 input').prop('checked', false);
            //2c 類型-非接單後的發包2b
            $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage14 + '")').remove();
            $('#rblNonOrderTypeId_0 input').prop('checked', false);
            $('#rblNonOrderTypeId_1 input').prop('checked', false);

        }
        else if (val == "B") {
            $("#div_all").hide();
            $("#div_1A").hide();
            $("#div_1B").hide();
            $("#div_1C").hide();
            $("#div_2A").hide();
            $("#div_2B").show();
            $("#div_2C").hide();
            $("#div_3D").hide();
            $("#div_4E").hide();
            $("#div_5A").hide();
            $("#div_16k").hide();
            //20240129清空1a 交期、價格
            $('#rblDeliveryDateAndPriceId_0 input').prop('checked', false);
            $('#rblDeliveryDateAndPriceId_1 input').prop('checked', false);
            $('#rblDeliveryDateAndPriceId_2 input').prop('checked', false);
            //20240129清空1b我方責任事項
            var table = document.getElementById('ext-36');
            var checkboxes = table.querySelectorAll('input[type="checkbox"]');
            //遍歷每個checkbox，並將其設置為未勾選
            checkboxes.forEach(function (checkbox) {
                checkbox.checked = false;
            });
            //20240129清空1c 我方工作內容
            $('#rblOurWorkContentId_0 input').prop('checked', false);
            $('#rblOurWorkContentId_1 input').prop('checked', false);
            $('#rblOurWorkContentId_2 input').prop('checked', false);
            $('#rblOurWorkContentId_3 input').prop('checked', false);
            $('#rblOurWorkContentId_4 input').prop('checked', false);
            $('#rblOurWorkContentId_5 input').prop('checked', false);

            // 獲取新增附件的父元素
            var attachmentsContainer = document.getElementById('uceFormFileUpload_attAttachFiles');
            // 移除特定字样的段落元素
            $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage7 + '")').remove();
            // 創建一个新的段落元素
            var errorMessageElement = document.createElement('p');
            // 設置段落元素的文本和样式
            errorMessageElement.textContent = valueErrorMessageText["ErrorMessage7"];
            errorMessageElement.classList.add('TableText', 'font-red');
            // 將段落元素插入到新增附件的下方
            attachmentsContainer.parentNode.insertBefore(errorMessageElement, attachmentsContainer.nextSibling);

            //2c移除附加檔案提示文字
            $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage13 + '")').remove();
            $('#rblTypeId2C_0 input').prop('checked', false);
            $('#rblTypeId2C_1 input').prop('checked', false);
            //2c 類型-非接單後的發包2b
            $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage14 + '")').remove();
            $('#rblNonOrderTypeId_0 input').prop('checked', false);
            $('#rblNonOrderTypeId_1 input').prop('checked', false);

        }
        else if (val == "C") {
            $("#div_all").hide();
            $("#div_1A").hide();
            $("#div_1B").hide();
            $("#div_1C").hide();
            $("#div_2A").hide();
            $("#div_2B").hide();
            $("#div_2C").show();
            $("#div_3D").hide();
            $("#div_4E").hide();
            $("#div_5A").hide();
            $("#div_16k").hide();
            //20240129清空1a 交期、價格
            $('#rblDeliveryDateAndPriceId_0 input').prop('checked', false);
            $('#rblDeliveryDateAndPriceId_1 input').prop('checked', false);
            $('#rblDeliveryDateAndPriceId_2 input').prop('checked', false);
            //20240129清空1b我方責任事項
            var table = document.getElementById('ext-36');
            var checkboxes = table.querySelectorAll('input[type="checkbox"]');
            //遍歷每個checkbox，並將其設置為未勾選
            checkboxes.forEach(function (checkbox) {
                checkbox.checked = false;
            });

            //2b移除附加檔案提示文字
            var attachmentsContainer = document.getElementById('uceFormFileUpload_attAttachFiles');
            // 移除特定字样的段落元素
            $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage7 + '")').remove();
            //2c 類型-非接單後的發包2b
            $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage14 + '")').remove();
            $('#rblNonOrderTypeId_0 input').prop('checked', false);
            $('#rblNonOrderTypeId_1 input').prop('checked', false);
            $('#rblNonOrderTypeId_2 input').prop('checked', false);
            //2c 類型-非接單後的發包2b
            $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage15 + '")').remove();
        }
        else if (val == "D" || val == "E" || val == "F") {
            $("#div_all").show();
            $("#div_1A").hide();
            $("#div_1B").hide();
            $("#div_1C").hide();
            $("#div_2A").hide();
            $("#div_2B").hide();
            $("#div_2C").hide();
            $("#div_3D").hide();
            $("#div_4E").hide();
            $("#div_5A").hide();
            $("#div_16k").hide();
            //20240129清空1a 交期、價格
            $('#rblDeliveryDateAndPriceId_0 input').prop('checked', false);
            $('#rblDeliveryDateAndPriceId_1 input').prop('checked', false);
            $('#rblDeliveryDateAndPriceId_2 input').prop('checked', false);
            //20240129清空1b我方責任事項
            var table = document.getElementById('ext-36');
            var checkboxes = table.querySelectorAll('input[type="checkbox"]');
            // 遍历每个 checkbox，并将其勾选状态设置为未勾选
            checkboxes.forEach(function (checkbox) {
                checkbox.checked = false;
            });
            //20240129清空1c 我方工作內容
            $('#rblOurWorkContentId_0 input').prop('checked', false);
            $('#rblOurWorkContentId_1 input').prop('checked', false);
            $('#rblOurWorkContentId_2 input').prop('checked', false);
            $('#rblOurWorkContentId_3 input').prop('checked', false);
            $('#rblOurWorkContentId_4 input').prop('checked', false);
            $('#rblOurWorkContentId_5 input').prop('checked', false);
            //2b移除附加檔案提示文字
            var attachmentsContainer = document.getElementById('uceFormFileUpload_attAttachFiles');
            $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage7 + '")').remove();
            //2c移除附加檔案提示文字
            $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage13 + '")').remove();
            $('#rblTypeId2C_0 input').prop('checked', false);
            $('#rblTypeId2C_1 input').prop('checked', false);
            //2c 類型-非接單後的發包2b
            $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage14 + '")').remove();
            $('#rblNonOrderTypeId_0 input').prop('checked', false);
            $('#rblNonOrderTypeId_1 input').prop('checked', false);
        }
        else {
            // 处理其他情况的代码
        }
    }

    if (selectedrblOurSideIdentityIdValue == "3") {//3
        if (val == "D") {
            $("#div_all").hide();
            $("#div_1A").hide();
            $("#div_1B").hide();
            $("#div_1C").hide();
            $("#div_2A").hide();
            $("#div_2B").hide();
            $("#div_2C").hide();
            $("#div_3D").show();
            $("#div_4E").hide();
            $("#div_5A").hide();
            $("#div_16k").hide();

        }
        else if (val == "A" || val == "B" || val == "C" || val == "E" || val == "F") {
            $("#div_all").show();
            $("#div_1A").hide();
            $("#div_1B").hide();
            $("#div_1C").hide();
            $("#div_2A").hide();
            $("#div_2B").hide();
            $("#div_2C").hide();
            $("#div_3D").hide();
            $("#div_4E").hide();
            $("#div_5A").hide();
            $("#div_16k").hide();
        }
        else {
            
        }
    }


    if (selectedrblOurSideIdentityIdValue == "4") {//4
        if (val == "E") {
            $("#div_all, #div_1A, #div_1B, #div_1C, #div_2A, #div_2B, #div_2C, #div_3D, #div_5A, #div_16k").hide();
            $("#div_4E").show();
            //2b移除附加檔案提示文字
            var attachmentsContainer = document.getElementById('uceFormFileUpload_attAttachFiles');
            // 移除特定字样的段落元素
            $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage7 + '")').remove();
        }
        else if (val == "A" || val == "B" || val == "C" || val == "D" || val == "F") {
            $("#div_1A, #div_1B, #div_1C, #div_2A, #div_2B, #div_2C, #div_3D, #div_4E, #div_5A, #div_16k").hide();
            $("#div_all").show();
        }
        else {

        }
    }

    if (selectedrblOurSideIdentityIdValue == "5") {//5
        if (val == "A") {
            $("#div_all, #div_1A, #div_1B, #div_1C, #div_2A, #div_2B, #div_2C, #div_3D, #div_4E, #div_5A, #div_16k").hide();
            $("#div_5A").show();
            //20240129新增附加檔案下面提示
            var attachmentsContainer = document.getElementById('uceFormFileUpload_attAttachFiles');
            $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage10 + '")').remove();
            var errorMessageElement = document.createElement('p');
            errorMessageElement.textContent = valueErrorMessageText["ErrorMessage10"];
            errorMessageElement.classList.add('TableText', 'font-red');
            attachmentsContainer.parentNode.insertBefore(errorMessageElement, attachmentsContainer.nextSibling);
        }
        else if (val == "B" || val == "C" || val == "D" || val == "E" || val == "F") {
            $("#div_all").show();
            $("#div_1A, #div_1B, #div_1C, #div_2A, #div_2B, #div_2C, #div_3D, #div_4E, #div_5A, #div_16k").hide();
            var attachmentsContainer = document.getElementById('uceFormFileUpload_attAttachFiles');
            $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage10 + '")').remove();
        }
    }

    if (selectedrblOurSideIdentityIdValue == "6") {//6
        $("#div_1A, #div_1B, #div_1C, #div_2A, #div_2B, #div_2C, #div_3D, #div_4E, #div_5A, #div_16k").hide();
        $("#div_all").show();
        //2b移除附加檔案提示文字
        var attachmentsContainer = document.getElementById('uceFormFileUpload_attAttachFiles');
            // 移除特定字样的段落元素


        //if (val == "E") {
        //    $("#div_1A, #div_1B, #div_1C, #div_2A, #div_2B, #div_2C, #div_3D, #div_4E, #div_5A, #div_16k").hide();
        //    $("#div_all").show();
        //    //2b移除附加檔案提示文字
        //    var attachmentsContainer = document.getElementById('uceFormFileUpload_attAttachFiles');
        //    // 移除特定字样的段落元素
        //}
    }


    if (val == "F") {
        $('#txtContractTarget_OtherDesc input').attr('disabled', false);
    }
    else {
        $('#txtContractTarget_OtherDesc input').attr('disabled', true);
        $('#txtContractTarget_OtherDesc input').val('');//清空
    }

    

    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
}


function QualityBasis2AIdValueChange(val, e, target) {
    if (val.includes("3")) {
        $('#txtQualityBasis2A_OtherDesc input').attr('disabled', false);
    }
    else {
        $('#txtQualityBasis2A_OtherDesc input').attr('disabled', true);
        $('#txtQualityBasis2A_OtherDesc input').val('');
    }
    var selectedValues = [];
    $(target).parent().find(':checked').each(function () {
        selectedValues.push($(this).next('label:first').html());
    });
    $(target).find('input').val(selectedValues.join('; '));
    return true;
}

function SpotDistributionAuthAreaIdValueChange(val, e, target) {
    if (val.includes("7")) {
        $('#txtSpotDistributionAuthArea_OtherDesc input').attr('disabled', false);
    }
    else {
        $('#txtSpotDistributionAuthArea_OtherDesc input').attr('disabled', true);
        $('#txtSpotDistributionAuthArea_OtherDesc input').val('');
    }


    var selectedValues = [];
    $(target).parent().find(':checked').each(function () {
        selectedValues.push($(this).next('label:first').html());
    });
    $(target).find('input').val(selectedValues.join('; '));
    return true;
}


function CommAgencyAuthorizedAreaIdValueChange(val, e, target) {
    if (val.includes("7")) {
        $('#txtCommAgencyAuthorizedArea_OtherDesc input').attr('disabled', false);
    }
    else {
        $('#txtCommAgencyAuthorizedArea_OtherDesc input').attr('disabled', true);
        $('#txtCommAgencyAuthorizedArea_OtherDesc input').val('');
    }

    var selectedValues = [];
    $(target).parent().find(':checked').each(function () {
        selectedValues.push($(this).next('label:first').html());
    });
    $(target).find('input').val(selectedValues.join('; '));
    return true;
}

function IsCommAgencyExclusiveValueChange(val, e, target) {
    if (val == "N") {
        $('#rblCommAgencyExclusiveItemId input').val('');
        $('#rblCommAgencyExclusiveItemId_1 input').prop('checked', false);
        $('#rblCommAgencyExclusiveItemId_2 input').prop('checked', false);
        $('#rblCommAgencyExclusiveItemId_3 input').prop('checked', false);
        $('#rblCommAgencyExclusiveItemId_1 input').attr('disabled', true);
        $('#rblCommAgencyExclusiveItemId_2 input').attr('disabled', true);
        $('#rblCommAgencyExclusiveItemId_3 input').attr('disabled', true);
    }
    else if (val == "Y") {
        //$('#rblCommAgencyExclusiveItemId_1 input').prop('checked', true);
        $('#rblCommAgencyExclusiveItemId_1 input').attr('disabled', false);
        $('#rblCommAgencyExclusiveItemId_2 input').attr('disabled', false);
        $('#rblCommAgencyExclusiveItemId_3 input').attr('disabled', false);
    }
    else {
        $('#rblCommAgencyExclusiveItemId_1 input').attr('disabled', true);
        $('#rblCommAgencyExclusiveItemId_2 input').attr('disabled', true);
        $('#rblCommAgencyExclusiveItemId_3 input').attr('disabled', true);
    }
}

function IsCommAgencyOperateCompetitiveProd(val, e, target) {
    if (val == "N") {
        $('#txtCommAgencyOperateCompetitiveProdDesc input').attr('disabled', false);
        $('#txtCommAgencyOperateCompetitiveProdDesc input').removeClass('gray-text');
    }
    else {
        $('#txtCommAgencyOperateCompetitiveProdDesc input').attr('disabled', true);
        $('#txtCommAgencyOperateCompetitiveProdDesc input').val('');
        $('#txtCommAgencyOperateCompetitiveProdDesc input').addClass('gray-text');
    }
}

function CommAgencyExclusiveItemIdValueChange(val, e, target) {//佣金代理 獨家 是 val3=約定客戶
    if (val == "Y3") {//約定客戶
        // 獲取新增附件的父元素
        var attachmentsContainer = document.getElementById('uceFormFileUpload_attAttachFiles');
        // 移除特定字样的段落元素
        $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage11 + '")').remove();
        // 創建一个新的段落元素
        var errorMessageElement = document.createElement('p');
        // 設置段落元素的文本和样式
        errorMessageElement.textContent = valueErrorMessageText["ErrorMessage11"];
        errorMessageElement.classList.add('TableText', 'font-red');
        // 將段落元素插入到新增附件的下方
        attachmentsContainer.parentNode.insertBefore(errorMessageElement, attachmentsContainer.nextSibling);
    }
    else {
        var attachmentsContainer = document.getElementById('uceFormFileUpload_attAttachFiles');
        // 移除特定字样的段落元素
        $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage11 + '")').remove();
    }

    if (val == "Y1") {
        $('#txtCommAgencyExclusiveItem_Y1Desc input').attr('disabled', false);
        document.getElementById("txtCommAgencyExclusiveItem_Y1Desc").style.display = "block";
    }
    else {
        $('#txtCommAgencyExclusiveItem_Y1Desc input').attr('disabled', true);
        $('#txtCommAgencyExclusiveItem_Y1Desc input').val('');
        document.getElementById("txtCommAgencyExclusiveItem_Y1Desc").style.display = "none";
    }
    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return true;
}
function IsSpotDistributionExclusiveValueChange(val, e, target) {
    if (val == "N") {
        $('#rblSpotDistributionExclusiveItemId input').val('');
        $('#rblSpotDistributionExclusiveItemId_1 input').prop('checked', false);
        $('#rblSpotDistributionExclusiveItemId_2 input').prop('checked', false);
        $('#rblSpotDistributionExclusiveItemId_3 input').prop('checked', false);
        $('#rblSpotDistributionExclusiveItemId_1 input').attr('disabled', true);
        $('#rblSpotDistributionExclusiveItemId_2 input').attr('disabled', true);
        $('#rblSpotDistributionExclusiveItemId_3 input').attr('disabled', true);
        //清空全區域後面radio
        var attachmentsContainer = document.getElementById('uceFormFileUpload_attAttachFiles');
        // 移除特定字样的段落元素
        $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage12 + '")').remove();
    }
    else if (val == "Y") {
        //$('#rblSpotDistributionExclusiveItemId_1 input').prop('checked', true);
        $('#rblSpotDistributionExclusiveItemId_1 input').attr('disabled', false);
        $('#rblSpotDistributionExclusiveItemId_2 input').attr('disabled', false);
        $('#rblSpotDistributionExclusiveItemId_3 input').attr('disabled', false);
    }
    else {
        $('#rblSpotDistributionExclusiveItemId_1 input').attr('disabled', true);
        $('#rblSpotDistributionExclusiveItemId_2 input').attr('disabled', true);
        $('#rblSpotDistributionExclusiveItemId_3 input').attr('disabled', true);
    }

}

function IsSpotDistributionOperateCompetProdValueChange(val, e, target) {
    if (val == "N") {
        $('#txtSpotDistributionOperateCompetProdDesc input').attr('disabled', false);
        $('#txtSpotDistributionOperateCompetProdDesc input').removeClass('gray-text');
    }
    else {
        $('#txtSpotDistributionOperateCompetProdDesc input').attr('disabled', true);
        $('#txtSpotDistributionOperateCompetProdDesc input').val('');
        $('#txtSpotDistributionOperateCompetProdDesc input').addClass('gray-text');
    }
}
function SpotDistributionExclusiveItemIdValueChange(val, e, target) {
    if (val == "Y3") {//約定客戶
        // 獲取新增附件的父元素
        var attachmentsContainer = document.getElementById('uceFormFileUpload_attAttachFiles');
        // 移除特定字样的段落元素
        $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage12 + '")').remove();
        // 創建一个新的段落元素
        var errorMessageElement = document.createElement('p');
        // 設置段落元素的文本和样式
        errorMessageElement.textContent = valueErrorMessageText["ErrorMessage12"];
        errorMessageElement.classList.add('TableText', 'font-red');
        // 將段落元素插入到新增附件的下方
        attachmentsContainer.parentNode.insertBefore(errorMessageElement, attachmentsContainer.nextSibling);
    }
    else {
        var attachmentsContainer = document.getElementById('uceFormFileUpload_attAttachFiles');
        // 移除特定字样的段落元素
        $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage12 + '")').remove();
    }
    debugger;
    if (val == "Y1") {
        $('#txtSpotDistributionExclusiveItem_Y1Desc input').attr('disabled', false);
        document.getElementById("txtSpotDistributionExclusiveItem_Y1Desc").style.display = "block";
    }
    else {
        $('#txtSpotDistributionExclusiveItem_Y1Desc input').attr('disabled', true);
        $('#txtSpotDistributionExclusiveItem_Y1Desc input').val('');
        document.getElementById("txtSpotDistributionExclusiveItem_Y1Desc").style.display = "none";
    }

    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html()); // 找後面的label
    return true;
}

function SpotDistributionPaymentTermId2AValueChange(val, e, target) {//現品經銷 付款條件
    if (val == "1") {
        $('#txtSpotDistributionPaymentTermDays2A_1Days input').attr('disabled', false);
        document.getElementById("txtSpotDistributionPaymentTermDays2A_1Days").style.display = "block";
        document.getElementById("XLabel50").style.display = "block";
        document.getElementById("XLabel51").style.display = "block";

        $('#txtSpotDistributionPaymentTermDays2A_2Days input').attr('disabled', true);
        document.getElementById("txtSpotDistributionPaymentTermDays2A_2Days").style.display = "none";
        document.getElementById("XLabel53").style.display = "none";
        document.getElementById("XLabel54").style.display = "none";

        $('#txtSpotDistributionPaymentTermDays2A_3Days input').attr('disabled', true);
        document.getElementById("txtSpotDistributionPaymentTermDays2A_3Days").style.display = "none";
        document.getElementById("XLabel59").style.display = "none";
        document.getElementById("XLabel60").style.display = "none";
        document.getElementById("txtSpotDistributionPaymentTermId2A_OtherDesc").style.display = "none";
        
    }
    else if (val == "2")
    {
        $('#txtSpotDistributionPaymentTermDays2A_1Days input').attr('disabled', true);
        document.getElementById("txtSpotDistributionPaymentTermDays2A_1Days").style.display = "none";
        document.getElementById("XLabel50").style.display = "none";
        document.getElementById("XLabel51").style.display = "none";

        $('#txtSpotDistributionPaymentTermDays2A_2Days input').attr('disabled', false);
        document.getElementById("txtSpotDistributionPaymentTermDays2A_2Days").style.display = "block";
        document.getElementById("XLabel53").style.display = "block";
        document.getElementById("XLabel54").style.display = "block";

        $('#txtSpotDistributionPaymentTermDays2A_3Days input').attr('disabled', true);
        document.getElementById("txtSpotDistributionPaymentTermDays2A_3Days").style.display = "none";
        document.getElementById("XLabel59").style.display = "none";
        document.getElementById("XLabel60").style.display = "none";
        document.getElementById("txtSpotDistributionPaymentTermId2A_OtherDesc").style.display = "none";

    }
    else if (val == "4") {
        $('#txtSpotDistributionPaymentTermDays2A_1Days input').attr('disabled', true);
        document.getElementById("txtSpotDistributionPaymentTermDays2A_1Days").style.display = "none";
        document.getElementById("XLabel50").style.display = "none";
        document.getElementById("XLabel51").style.display = "none";

        $('#txtSpotDistributionPaymentTermDays2A_2Days input').attr('disabled', true);
        document.getElementById("txtSpotDistributionPaymentTermDays2A_2Days").style.display = "none";
        document.getElementById("XLabel53").style.display = "none";
        document.getElementById("XLabel54").style.display = "none";

        $('#txtSpotDistributionPaymentTermDays2A_3Days input').attr('disabled', false);
        document.getElementById("txtSpotDistributionPaymentTermDays2A_3Days").style.display = "block";
        document.getElementById("XLabel59").style.display = "block";
        document.getElementById("XLabel60").style.display = "block";
        document.getElementById("txtSpotDistributionPaymentTermId2A_OtherDesc").style.display = "block";

    }
    else
    {
        $('#txtSpotDistributionPaymentTermDays2A_1Days input').attr('disabled', true);
        document.getElementById("txtSpotDistributionPaymentTermDays2A_1Days").style.display = "none";
        document.getElementById("XLabel50").style.display = "none";
        document.getElementById("XLabel51").style.display = "none";

        $('#txtSpotDistributionPaymentTermDays2A_2Days input').attr('disabled', true);
        document.getElementById("txtSpotDistributionPaymentTermDays2A_2Days").style.display = "none";
        document.getElementById("XLabel53").style.display = "none";
        document.getElementById("XLabel54").style.display = "none";

        $('#txtSpotDistributionPaymentTermDays2A_3Days input').attr('disabled', true);
        document.getElementById("txtSpotDistributionPaymentTermDays2A_3Days").style.display = "none";
        document.getElementById("XLabel59").style.display = "none";
        document.getElementById("XLabel60").style.display = "none";
        document.getElementById("txtSpotDistributionPaymentTermId2A_OtherDesc").style.display = "none";

    }


    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return true;
}

function CommAgencyPaymentTermId2AValueChange(val, e, target) {//佣金代理 付款條件 改格式後判斷
    if (val == "1") {
        $('#txtCommAgencyPaymentTermDays2A_1Days input').attr('disabled', false);
        document.getElementById("txtCommAgencyPaymentTermDays2A_1Days").style.display = "block";
        document.getElementById("XLabel63").style.display = "block";
        document.getElementById("XLabel25").style.display = "block";

        $('#txtCommAgencyPaymentTermDays2A_2Days input').attr('disabled', true);
        document.getElementById("txtCommAgencyPaymentTermDays2A_2Days").style.display = "none";
        document.getElementById("XLabel61").style.display = "none";
        document.getElementById("XLabel61").style.display = "none";

        $('#txtCommAgencyPaymentTermDays2A_3Days input').attr('disabled', true);
        document.getElementById("txtCommAgencyPaymentTermDays2A_3Days").style.display = "none";
        document.getElementById("XLabel24").style.display = "none";
        document.getElementById("XLabel64").style.display = "none";
        document.getElementById("txtCommAgencyPaymentTerm2A_OtherDesc").style.display = "none";

    }
    else if (val == "2") {
        $('#txtCommAgencyPaymentTermDays2A_1Days input').attr('disabled', true);
        document.getElementById("txtCommAgencyPaymentTermDays2A_1Days").style.display = "none";
        document.getElementById("XLabel63").style.display = "none";
        document.getElementById("XLabel25").style.display = "none";

        $('#txtCommAgencyPaymentTermDays2A_2Days input').attr('disabled', false);
        document.getElementById("txtCommAgencyPaymentTermDays2A_2Days").style.display = "block";
        document.getElementById("XLabel61").style.display = "block";
        document.getElementById("XLabel62").style.display = "block";

        $('#txtCommAgencyPaymentTermDays2A_3Days input').attr('disabled', true);
        document.getElementById("txtCommAgencyPaymentTermDays2A_3Days").style.display = "none";
        document.getElementById("XLabel24").style.display = "none";
        document.getElementById("XLabel64").style.display = "none";
        document.getElementById("txtCommAgencyPaymentTerm2A_OtherDesc").style.display = "none";

    }
    else if (val == "4") {
        $('#txtCommAgencyPaymentTermDays2A_1Days input').attr('disabled', true);
        document.getElementById("txtCommAgencyPaymentTermDays2A_1Days").style.display = "none";
        document.getElementById("XLabel63").style.display = "none";
        document.getElementById("XLabel25").style.display = "none";

        $('#txtCommAgencyPaymentTermDays2A_2Days input').attr('disabled', true);
        document.getElementById("txtCommAgencyPaymentTermDays2A_2Days").style.display = "none";
        document.getElementById("XLabel61").style.display = "none";
        document.getElementById("XLabel62").style.display = "none";

        $('#txtCommAgencyPaymentTermDays2A_3Days input').attr('disabled', false);
        document.getElementById("txtCommAgencyPaymentTermDays2A_3Days").style.display = "block";
        document.getElementById("XLabel24").style.display = "block";
        document.getElementById("XLabel64").style.display = "block";
        document.getElementById("txtCommAgencyPaymentTerm2A_OtherDesc").style.display = "block";

    }
    else {
        $('#txtCommAgencyPaymentTermDays2A_1Days input').attr('disabled', true);
        document.getElementById("txtCommAgencyPaymentTermDays2A_1Days").style.display = "none";
        document.getElementById("XLabel63").style.display = "none";
        document.getElementById("XLabel25").style.display = "none";

        $('#txtCommAgencyPaymentTermDays2A_2Days input').attr('disabled', true);
        document.getElementById("txtCommAgencyPaymentTermDays2A_2Days").style.display = "none";
        document.getElementById("XLabel61").style.display = "none";
        document.getElementById("XLabel62").style.display = "none";

        $('#txtCommAgencyPaymentTermDays2A_3Days input').attr('disabled', true);
        document.getElementById("txtCommAgencyPaymentTermDays2A_3Days").style.display = "none";
        document.getElementById("XLabel24").style.display = "none";
        document.getElementById("XLabel64").style.display = "none";
        document.getElementById("txtCommAgencyPaymentTerm2A_OtherDesc").style.display = "none";

    }


    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return true;
}

function CommAgencyTaxCommIdValueChange(val, e, target) {
    if (val == "2") {//未稅
        document.getElementById("txtCommAgencyExtaxOrderAmount").style.display = "block";
        document.getElementById("txtCommAgencyTaxOrderAmount").style.display = "none";
    } else {
        document.getElementById("txtCommAgencyExtaxOrderAmount").style.display = "none";
        document.getElementById("txtCommAgencyTaxOrderAmount").style.display = "block";
    }
    if (val == "1") {//含稅
        document.getElementById("txtCommAgencyExtaxOrderAmount").style.display = "none";
        document.getElementById("txtCommAgencyTaxOrderAmount").style.display = "block";
    } else {
        document.getElementById("txtCommAgencyExtaxOrderAmount").style.display = "block";
        document.getElementById("txtCommAgencyTaxOrderAmount").style.display = "none";
    }


    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return true;
}
function ProcurementOrOEMDeliveryDateIdValueChange(val, e, target) {
    if (val == "1") {
        $('#txtProcurementOrOEMDeliveryDate_OtherDesc input').attr('disabled', true);
        document.getElementById("txtProcurementOrOEMDeliveryDate_OtherDesc").style.display = "block";
        document.getElementById("txtProcurementOrOEMDeliveryDate").style.display = "none";
        $('#txtProcurementOrOEMDeliveryDate_OtherDesc input').val('');
        $('#txtProcurementOrOEMDeliveryDate input').val('');
    }
    if (val == "2") {
        document.getElementById("txtProcurementOrOEMDeliveryDate_OtherDesc").style.display = "none";
        document.getElementById("txtProcurementOrOEMDeliveryDate").style.display = "block";
        $('#txtProcurementOrOEMDeliveryDate_OtherDesc input').val('');
    }
    if (val == "3") {
        document.getElementById("txtProcurementOrOEMDeliveryDate").style.display = "none";
        $('#txtProcurementOrOEMDeliveryDate_OtherDesc input').attr('disabled', false);
        document.getElementById("txtProcurementOrOEMDeliveryDate_OtherDesc").style.display = "block";
        $('#txtProcurementOrOEMDeliveryDate input').val('');
    }

    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return true;
}
function ProcurementOrOEMPriceItemIdValueChange(val, e, target) {
    if (val == "1") {
        $('#txtProcurementOrOEMUntaxedAmount input').attr('disabled', true);
        $('#txtProcurementOrOEMUntaxedAmount input').val('');
    } else {
        $('#txtProcurementOrOEMUntaxedAmount input').attr('disabled', false);
    }


    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return true;
}
function ProcurementOrOEMPaymentTermId2AValueChange(val, e, target) {//採購/代工 付款條件

    if (val == "1") {
        $('#txtProcurementOrOEMPaymentTermDays2A_1Days input').attr('disabled', false);
        document.getElementById("txtProcurementOrOEMPaymentTermDays2A_1Days").style.display = "block";
        document.getElementById("XLabel66").style.display = "block";
        document.getElementById("XLabel67").style.display = "block";

        $('#txtProcurementOrOEMPaymentTermDays2A_2Days input').attr('disabled', true);
        document.getElementById("txtProcurementOrOEMPaymentTermDays2A_2Days").style.display = "none";
        document.getElementById("XLabel68").style.display = "none";
        document.getElementById("XLabel69").style.display = "none";

        $('#txtProcurementOrOEMPaymentTermDays2A_3Days input').attr('disabled', true);
        document.getElementById("txtProcurementOrOEMPaymentTermDays2A_3Days").style.display = "none";
        document.getElementById("XLabel70").style.display = "none";
        document.getElementById("XLabel71").style.display = "none";
        document.getElementById("txtProcurementOrOEMPaymentTermDays2A_OtherDesc").style.display = "none";

    }
    else if (val == "2") {
        $('#txtProcurementOrOEMPaymentTermDays2A_1Days input').attr('disabled', true);
        document.getElementById("txtProcurementOrOEMPaymentTermDays2A_1Days").style.display = "none";
        document.getElementById("XLabel66").style.display = "none";
        document.getElementById("XLabel67").style.display = "none";

        $('#txtProcurementOrOEMPaymentTermDays2A_2Days input').attr('disabled', false);
        document.getElementById("txtProcurementOrOEMPaymentTermDays2A_2Days").style.display = "block";
        document.getElementById("XLabel68").style.display = "block";
        document.getElementById("XLabel69").style.display = "block";

        $('#txtProcurementOrOEMPaymentTermDays2A_3Days input').attr('disabled', true);
        document.getElementById("txtProcurementOrOEMPaymentTermDays2A_3Days").style.display = "none";
        document.getElementById("XLabel70").style.display = "none";
        document.getElementById("XLabel71").style.display = "none";
        document.getElementById("txtProcurementOrOEMPaymentTermDays2A_OtherDesc").style.display = "none";

    }
    else if (val == "4") {
        $('#txtProcurementOrOEMPaymentTermDays2A_1Days input').attr('disabled', true);
        document.getElementById("txtProcurementOrOEMPaymentTermDays2A_1Days").style.display = "none";
        document.getElementById("XLabel66").style.display = "none";
        document.getElementById("XLabel67").style.display = "none";

        $('#txtProcurementOrOEMPaymentTermDays2A_2Days input').attr('disabled', true);
        document.getElementById("txtProcurementOrOEMPaymentTermDays2A_2Days").style.display = "none";
        document.getElementById("XLabel68").style.display = "none";
        document.getElementById("XLabel69").style.display = "none";

        $('#txtProcurementOrOEMPaymentTermDays2A_3Days input').attr('disabled', false);
        document.getElementById("txtProcurementOrOEMPaymentTermDays2A_3Days").style.display = "block";
        document.getElementById("XLabel70").style.display = "block";
        document.getElementById("XLabel71").style.display = "block";
        document.getElementById("txtProcurementOrOEMPaymentTermDays2A_OtherDesc").style.display = "block";
    }
    else {
        $('#txtProcurementOrOEMPaymentTermDays2A_1Days input').attr('disabled', true);
        document.getElementById("txtProcurementOrOEMPaymentTermDays2A_1Days").style.display = "none";
        document.getElementById("XLabel66").style.display = "none";
        document.getElementById("XLabel67").style.display = "none";

        $('#txtProcurementOrOEMPaymentTermDays2A_2Days input').attr('disabled', true);
        document.getElementById("txtProcurementOrOEMPaymentTermDays2A_2Days").style.display = "none";
        document.getElementById("XLabel68").style.display = "none";
        document.getElementById("XLabel69").style.display = "none";

        $('#txtProcurementOrOEMPaymentTermDays2A_3Days input').attr('disabled', true);
        document.getElementById("txtProcurementOrOEMPaymentTermDays2A_3Days").style.display = "none";
        document.getElementById("XLabel70").style.display = "none";
        document.getElementById("XLabel71").style.display = "none";
        document.getElementById("txtProcurementOrOEMPaymentTermDays2A_OtherDesc").style.display = "none";

    }


    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return true;
}

function OtherSideResponsibilitiesIdValueChange(val, e, target) {

    if (val.includes("3")) {
        $('#txtOtherSideResponsibilitiesAfterAcceptMonth input').attr('disabled', false);
    } else {
        $('#txtOtherSideResponsibilitiesAfterAcceptMonth input').attr('disabled', true);
        $('#txtOtherSideResponsibilitiesAfterAcceptMonth input').val('');
    }

    if (val.includes("4")) {
        $('#txtOtherSideResponsibilitiesDeliveryMonth input').attr('disabled', false);
    } else {
        $('#txtOtherSideResponsibilitiesDeliveryMonth input').attr('disabled', true);
        $('#txtOtherSideResponsibilitiesDeliveryMonth input').val('');
    }

    if (val.includes("5")) {
        $('#txtOtherSideResponsibilities_OtherDesc input').attr('disabled', false);
    } else {
        $('#txtOtherSideResponsibilities_OtherDesc input').attr('disabled', true);
        $('#txtOtherSideResponsibilities_OtherDesc input').val('');
    }


    var selectedValues = [];
    $(target).parent().find(':checked').each(function () {
        selectedValues.push($(this).next('label:first').html());
    });
    $(target).find('input').val(selectedValues.join('; '));
    return true;
}

function IsSetLiquidatedDamagesValueChange(val, e, target) {
    if (val == "Y") {
        $('#txtLiquidatedDamagesDailyPercent input').attr('disabled', false);
        document.getElementById("txtLiquidatedDamagesDailyPercent").style.display = "block";
        document.getElementById("lblTitl10_2A").style.display = "block";
        document.getElementById("XLabel8").style.display = "block";
    }
    else {
        $('#txtLiquidatedDamagesDailyPercent input').attr('disabled', true);
        $('#txtLiquidatedDamagesDailyPercent input').val('');
        document.getElementById("txtLiquidatedDamagesDailyPercent").style.display = "none";
        document.getElementById("lblTitl10_2A").style.display = "none";
        document.getElementById("XLabel8").style.display = "none";
    }
}

function IsProductOriginalFactoryOrMfrValueChange(val, e, target) { //2a 產品原廠/製造商

    if (val == "N") {
        $('#txtProductOriginalFactoryOrMfr input').attr('disabled', false);
        document.getElementById("txtProductOriginalFactoryOrMfr").style.display = "block";
        //document.getElementById("lblTitl11_2A").style.display = "block";
    }
    else {
        $('#txtProductOriginalFactoryOrMfr input').attr('disabled', true);
        $('#txtProductOriginalFactoryOrMfr input').val('');
        document.getElementById("txtProductOriginalFactoryOrMfr").style.display = "none";
        //document.getElementById("lblTitl11_2A").style.display = "none";
    }
}
//2c
function TypeId2CValueChange(val, e, target) {//我方接單後的發包內容（上傳客戶訂單或合約、報價單和我方採購單）
    var $hidContractTargetValue = $('#hidContractTarget input').val();
    var $hidNonOrderTypeValue = $('#hidNonOrderType input').val();
    var $ddlNonOrderTypeValue = $('#ddlNonOrderType input').val();
    var $hidType2CValue = $('#hidType2C input').val();
    

    if (val == "1") {
        $('#txtOurOrderContent textarea').attr('disabled', false);
        $('#rblNonOrderTypeId input').attr('disabled', true);
        $('#txtInternalConsMatters textarea').attr('disabled', true);
        $('#txtInternalConsFee input').attr('disabled', true);
        $('#txtInternalConsPaymentTerms input').attr('disabled', true);
        /*$('#dtpInternalConsStartDate input').prop('disabled', true);*/
        $('#txtInternalConsStartDate input').prop('disabled', true);
        /*$('#dtpInternalConsEndDate input').prop('disabled', true);*/
        $('#txtInternalConsEndDate input').prop('disabled', true);
        $('#txtIndustryUnivCoopProjectName input').attr('disabled', true);
        $('#txtIndustryUnivCoopTotalCost input').attr('disabled', true);
        $('#txtIndustryUnivCoopPaymentTerms input').attr('disabled', true);
        $('#txtIndustryUnivCoopStartDate input').prop('disabled', true);
        $('#dtpIndustryUnivCoopEndDate input').prop('disabled', true);

        $('#rblNonOrderTypeId_1 input').prop('checked', false);
        $('#rblNonOrderTypeId_2 input').prop('checked', false);
        $('#rblNonOrderTypeId_3 input').prop('checked', false);
        $('#rblNonOrderTypeId_1 input').attr('disabled', true);
        $('#rblNonOrderTypeId_2 input').attr('disabled', true);
        $('#rblNonOrderTypeId_3 input').attr('disabled', true);

        $('#rblIndustryUnivCoopIPRId_1 input').attr('disabled', true);
        $('#rblIndustryUnivCoopIPRId_2 input').attr('disabled', true);
        $('#rblIndustryUnivCoopIPRId_3 input').attr('disabled', true);
        $('#rblIndustryUnivCoopIPRId_4 input').attr('disabled', true);
        $('#txtNonOrder_OtherDesc input').attr('disabled', true);


        $('#txtOtherContent textarea').attr('disabled', true);
        $('#rblNonOrderTypeId input').val('');//清空
        $('#txtInternalConsMatters textarea').val('');
        $('#txtInternalConsFee input').val('');
        $('#txtInternalConsPaymentTerms input').val('');
        /*$('#dtpInternalConsStartDate input').val('');*/
        $('#txtInternalConsStartDate input').val('');
        /*$('#dtpInternalConsEndDate input').val('');*/
        $('#txtInternalConsEndDate input').val('');
        $('#txtIndustryUnivCoopProjectName input').val('');
        $('#txtIndustryUnivCoopTotalCost input').val('');
        $('#txtIndustryUnivCoopPaymentTerms input').val('');
        $('#txtIndustryUnivCoopStartDate input').val('');
        $('#txtIndustryUnivCoopEndDate input').val('');
        $('#rblIndustryUnivCoopIPRId input').val('');
        $('#txtNonOrder_OtherDesc input').val('');
        $('#txtOtherContent textarea').val('');
        //顯示隱藏div框
        $("#div_2COurOrderContentTIL").show();
        //非接單區塊的要隱藏
        $("#div_2CInternalConsultant").hide();
        $("#div_2CIndustryUniversityCooperation").hide();
        $("#div_2COTHER").hide();


        //20240129新增附加檔案下面提示
        // 獲取新增附件的父元素
        var attachmentsContainer = document.getElementById('uceFormFileUpload_attAttachFiles');
        // 移除特定字样的段落元素
        $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage13 + '")').remove();
        // 創建一个新的段落元素
        var errorMessageElement = document.createElement('p');
        // 設置段落元素的文本和样式
        errorMessageElement.textContent = valueErrorMessageText["ErrorMessage13"];
        errorMessageElement.classList.add('TableText', 'font-red');
        // 將段落元素插入到新增附件的下方
        attachmentsContainer.parentNode.insertBefore(errorMessageElement, attachmentsContainer.nextSibling);



    }
    else if (val == "2") {
        $('#rblNonOrderTypeId_1 input').attr('disabled', false);
        $('#rblNonOrderTypeId_2 input').attr('disabled', false);
        $('#rblNonOrderTypeId_3 input').attr('disabled', false);
        /*$('#txtOtherContent textarea').val('');*/
        //顯示隱藏div框
        $("#div_2COurOrderContentTIL").hide();
        if (val == "2" && $hidNonOrderTypeValue == "內部顧問") {
            $('#txtOurOrderContent textarea').attr('disabled', true);
            $('#rblNonOrderTypeId input').attr('disabled', false);
            $('#txtInternalConsMatters textarea').attr('disabled', false);
            $('#txtInternalConsFee input').attr('disabled', false);
            $('#txtInternalConsPaymentTerms input').attr('disabled', false);
            /*document.getElementById('dtpInternalConsStartDate').disabled = false;*/
            /*document.getElementById('txtInternalConsStartDate').disabled = false;*/
            $('#txtInternalConsStartDate input').attr('disabled', false);
            /*$('#dtpInternalConsEndDate input').attr('disabled', false);*/
            $('#txtInternalConsEndDate input').attr('disabled', false);
            $('#txtIndustryUnivCoopProjectName input').attr('disabled', true);
            $('#txtIndustryUnivCoopTotalCost input').attr('disabled', true);
            $('#txtIndustryUnivCoopPaymentTerms input').attr('disabled', true);
            $('#txtIndustryUnivCoopStartDate input').attr('disabled', true);
            $('#txtIndustryUnivCoopEndDate input').attr('disabled', true);

            $('#rblIndustryUnivCoopIPRId_1 input').attr('disabled', true);
            $('#rblIndustryUnivCoopIPRId_2 input').attr('disabled', true);
            $('#rblIndustryUnivCoopIPRId_3 input').attr('disabled', true);
            $('#rblIndustryUnivCoopIPRId_4 input').attr('disabled', true);
            $('#txtNonOrder_OtherDesc input').attr('disabled', true);

            $('#txtOtherContent textarea').attr('disabled', true);
            $('#txtOurOrderContent textarea').val('');
            $('#txtIndustryUnivCoopProjectName input').val('');
            $('#txtIndustryUnivCoopTotalCost input').val('');
            $('#txtIndustryUnivCoopPaymentTerms input').val('');
            $('#txtIndustryUnivCoopStartDate input').val('');
            $('#txtIndustryUnivCoopEndDate input').val('');
            //$('#rblIndustryUnivCoopIPRId input').val('');
            $('#txtNonOrder_OtherDesc input').val('');
            $('#txtOtherContent textarea').val('');
            

        }
        else if (val == "2" && $hidNonOrderTypeValue == "產學合作") {
            $('#txtOurOrderContent textarea').attr('disabled', true);
            $('#rblNonOrderTypeId input').attr('disabled', true);
            $('#txtInternalConsMatters textarea').attr('disabled', true);
            $('#txtInternalConsFee input').attr('disabled', true);
            $('#txtInternalConsPaymentTerms input').attr('disabled', true);
            /*$('#dtpInternalConsStartDate input').attr('disabled', true);*/
            $('#txtInternalConsStartDate input').attr('disabled', true);
            /*$('#dtpInternalConsEndDate input').attr('disabled', true);*/
            $('#txtInternalConsEndDate input').attr('disabled', true);
            $('#txtIndustryUnivCoopProjectName input').attr('disabled', false);
            $('#txtIndustryUnivCoopTotalCost input').attr('disabled', false);
            $('#txtIndustryUnivCoopPaymentTerms input').attr('disabled', false);
            $('#txtIndustryUnivCoopStartDate input').attr('disabled', false);
            $('#txtIndustryUnivCoopEndDate input').attr('disabled', false);

            $('#rblIndustryUnivCoopIPRId_1 input').attr('disabled', false);
            $('#rblIndustryUnivCoopIPRId_2 input').attr('disabled', false);
            $('#rblIndustryUnivCoopIPRId_3 input').attr('disabled', false);
            $('#rblIndustryUnivCoopIPRId_4 input').attr('disabled', false);
            $('#txtNonOrder_OtherDesc input').attr('disabled', false);

            $('#txtOtherContent textarea').attr('disabled', true);

            $('#txtOurOrderContent textarea').val('');
            $('#rblNonOrderTypeId input').val('');
            $('#txtInternalConsMatters textarea').val('');
            $('#txtInternalConsFee input').val('');
            $('#txtInternalConsPaymentTerms input').val('');
            /*$('#dtpInternalConsStartDate input').val('');*/
            $('#txtInternalConsStartDate input').val('');
            /*$('#dtpInternalConsEndDate input').val('');*/
            $('#txtInternalConsEndDate input').val('');
            $('#txtOtherContent textarea').val('');
            //顯示隱藏div框
            $("#div_2COurOrderContentTIL").hide();
        }
        else if (val == "2" && $hidNonOrderTypeValue == "其他") {
            $('#txtOurOrderContent textarea').attr('disabled', true);
            $('#rblNonOrderTypeId input').attr('disabled', true);
            $('#txtInternalConsMatters textarea').attr('disabled', true);
            $('#txtInternalConsFee input').attr('disabled', true);
            $('#txtInternalConsPaymentTerms input').attr('disabled', true);
            /*$('#dtpInternalConsStartDate input').attr('disabled', true);*/
            $('#txtInternalConsStartDate input').attr('disabled', true);
            /*$('#dtpInternalConsEndDate input').attr('disabled', true);*/
            $('#txtInternalConsEndDate input').attr('disabled', true);
            $('#txtIndustryUnivCoopProjectName input').attr('disabled', true);
            $('#txtIndustryUnivCoopTotalCost input').attr('disabled', true);
            $('#txtIndustryUnivCoopPaymentTerms input').attr('disabled', true);
            $('#txtIndustryUnivCoopStartDate input').attr('disabled', true);
            $('#txtIndustryUnivCoopEndDate input').attr('disabled', true);

            $('#rblIndustryUnivCoopIPRId_1 input').attr('disabled', true);
            $('#rblIndustryUnivCoopIPRId_2 input').attr('disabled', true);
            $('#rblIndustryUnivCoopIPRId_3 input').attr('disabled', true);
            $('#rblIndustryUnivCoopIPRId_4 input').attr('disabled', true);
            $('#txtNonOrder_OtherDesc input').attr('disabled', true);

            $('#txtOtherContent textarea').attr('disabled', false);

            $('#txtOurOrderContent textarea').val('');
            $('#rblNonOrderTypeId input').val('');
            $('#txtInternalConsMatters textarea').val('');
            $('#txtInternalConsFee input').val('');
            $('#txtInternalConsPaymentTerms input').val('');
            /* $('#dtpInternalConsStartDate input').val('');*/
            $('#txtInternalConsStartDate input').val('');
            /*$('#dtpInternalConsEndDate input').val('');*/
            $('#txtInternalConsEndDate input').val('');
            $('#txtIndustryUnivCoopProjectName input').val('');
            $('#txtIndustryUnivCoopTotalCost input').val('');
            $('#txtIndustryUnivCoopPaymentTerms input').val('');
            $('#txtIndustryUnivCoopStartDate input').val('');
            $('#txtIndustryUnivCoopEndDate input').val('');
            $('#rblIndustryUnivCoopIPRId input').val('');
            /*$('#txtNonOrder_OtherDesc input').val('');*/
            //顯示隱藏div框
            $("#div_2COurOrderContentTIL").hide();

        }

        var attachmentsContainer = document.getElementById('uceFormFileUpload_attAttachFiles');
        // 移除特定字样的段落元素
        $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage13 + '")').remove();
        //$(attachmentsContainer.parentNode).find('.TableText.font-red:contains("有填寫「我方接單後的發包內容」：請上傳 客戶訂單或合約、報價單和我方採購單!")').remove();
    }

    else {
        $('#rblNonOrderTypeId_1 input').attr('disabled', true);
        $('#rblNonOrderTypeId_2 input').attr('disabled', true);
        $('#rblNonOrderTypeId_3 input').attr('disabled', true);

        $('#rblNonOrderTypeId input').attr('disabled', true);
        $('#txtOurOrderContent textarea').attr('disabled', true);
        $('#rblNonOrderTypeId input').attr('disabled', true);
        $('#txtInternalConsMatters textarea').attr('disabled', true);
        $('#txtInternalConsFee input').attr('disabled', true);
        $('#txtInternalConsPaymentTerms input').attr('disabled', true);
        /*$('#dtpInternalConsStartDate input').prop('disabled', true);*/
        $('#txtInternalConsStartDate input').prop('disabled', true);
        /*$('#dtpInternalConsEndDate input').prop('disabled', true);*/
        $('#txtInternalConsEndDate input').prop('disabled', true);
        $('#txtIndustryUnivCoopProjectName input').attr('disabled', true);
        $('#txtIndustryUnivCoopTotalCost input').attr('disabled', true);
        $('#txtIndustryUnivCoopPaymentTerms input').attr('disabled', true);
        $('#txtIndustryUnivCoopStartDate input').prop('disabled', true);
        $('#txtIndustryUnivCoopEndDate input').prop('disabled', true);

        $('#rblIndustryUnivCoopIPRId_1 input').attr('disabled', true);
        $('#rblIndustryUnivCoopIPRId_2 input').attr('disabled', true);
        $('#rblIndustryUnivCoopIPRId_3 input').attr('disabled', true);
        $('#rblIndustryUnivCoopIPRId_4 input').attr('disabled', true);
        $('#txtNonOrder_OtherDesc input').attr('disabled', true);
        $('#txtOtherContent textarea').attr('disabled', true);

        $('#txtOurOrderContent textarea').val('');
        $('#rblNonOrderTypeId input').val('');
        $('#txtInternalConsMatters textarea').val('');
        $('#txtInternalConsFee input').val('');
        $('#txtInternalConsPaymentTerms input').val('');
        /*$('#dtpInternalConsStartDate input').val('');*/
        $('#txtInternalConsStartDate input').val('');
        /*$('#dtpInternalConsEndDate input').val('');*/
        $('#txtInternalConsEndDate input').val('');
        $('#txtIndustryUnivCoopProjectName input').val('');
        $('#txtIndustryUnivCoopTotalCost input').val('');
        $('#txtIndustryUnivCoopPaymentTerms input').val('');
        $('#txtIndustryUnivCoopStartDate input').val('');
        $('#txtIndustryUnivCoopEndDate input').val('');
        $('#rblIndustryUnivCoopIPRId input').val('');
        $('#txtNonOrder_OtherDesc input').val('');
        $('#txtOtherContent textarea').val('');
        //顯示隱藏div框
        $("#div_2COurOrderContentTIL").hide();
    }

    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return true;
}


function NonOrderTypeIdValueChange(val, e, target) {//內部顧問

    if (val == "2A") {
        $('#txtOurOrderContent textarea').attr('disabled', true);
        $('#rblNonOrderTypeId input').attr('disabled', false);
        $('#txtInternalConsMatters textarea').attr('disabled', false);
        $('#txtInternalConsFee input').attr('disabled', false);
        $('#txtInternalConsPaymentTerms input').attr('disabled', false);
        /*document.getElementById('dtpInternalConsStartDate').disabled = false;*/
        /*document.getElementById('txtInternalConsStartDate').disabled = false;*/
        $('#txtInternalConsStartDate input').attr('disabled', false);
        /*$('#dtpInternalConsEndDate input').attr('disabled', false);*/
        $('#txtInternalConsEndDate input').attr('disabled', false);
        $('#txtIndustryUnivCoopProjectName input').attr('disabled', true);
        $('#txtIndustryUnivCoopTotalCost input').attr('disabled', true);
        $('#txtIndustryUnivCoopPaymentTerms input').attr('disabled', true);
        $('#txtIndustryUnivCoopStartDate input').attr('disabled', true);
        $('#txtIndustryUnivCoopEndDate input').attr('disabled', true);

        $('#rblIndustryUnivCoopIPRId_1 input').attr('disabled', true);
        $('#rblIndustryUnivCoopIPRId_2 input').attr('disabled', true);
        $('#rblIndustryUnivCoopIPRId_3 input').attr('disabled', true);
        $('#rblIndustryUnivCoopIPRId_4 input').attr('disabled', true);
        $('#txtNonOrder_OtherDesc input').attr('disabled', true);

        $('#txtOtherContent textarea').attr('disabled', true);

        $('#txtOurOrderContent textarea').val('');;
        $('#txtIndustryUnivCoopProjectName input').val('');
        $('#txtIndustryUnivCoopTotalCost input').val('');
        $('#txtIndustryUnivCoopPaymentTerms input').val('');
        $('#txtIndustryUnivCoopStartDate input').val('');
        $('#txtIndustryUnivCoopEndDate input').val('');
        $('#rblIndustryUnivCoopIPRId input').val('');
        $('#txtNonOrder_OtherDesc input').val('');
        $('#txtOtherContent textarea').val('');
        $('#rblIndustryUnivCoopIPRId input').val('');//成果的智財權
        $('#txtIndustryUnivCoopIPR_OtherDesc input').val('');
        //顯示及隱藏DIV區塊
        $("#div_2CInternalConsultant").show();
        $("#div_2CIndustryUniversityCooperation").hide();
        $("#div_2COTHER").hide();

        var attachmentsContainer = document.getElementById('uceFormFileUpload_attAttachFiles');
        $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage14 + '")').remove();
        $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage15 + '")').remove();
    }
    else if (val == "2B") {
        $('#txtOurOrderContent textarea').attr('disabled', true);
        $('#rblNonOrderTypeId input').attr('disabled', true);
        $('#txtInternalConsMatters textarea').attr('disabled', true);
        $('#txtInternalConsFee input').attr('disabled', true);
        $('#txtInternalConsPaymentTerms input').attr('disabled', true);
        /*$('#dtpInternalConsStartDate text').attr('disabled', true);*/
        $('#txtInternalConsStartDate text').attr('disabled', true);
        /*$('#dtpInternalConsEndDate text').attr('disabled', true);*/
        $('#txtInternalConsEndDate text').attr('disabled', true);
        $('#txtIndustryUnivCoopProjectName input').attr('disabled', false);
        $('#txtIndustryUnivCoopTotalCost input').attr('disabled', false);
        $('#txtIndustryUnivCoopPaymentTerms input').attr('disabled', false);
        $('#txtIndustryUnivCoopStartDate input').attr('disabled', false);
        $('#txtIndustryUnivCoopEndDate input').attr('disabled', false);

        $('#rblIndustryUnivCoopIPRId_1 input').attr('disabled', false);
        $('#rblIndustryUnivCoopIPRId_2 input').attr('disabled', false);
        $('#rblIndustryUnivCoopIPRId_3 input').attr('disabled', false);
        $('#rblIndustryUnivCoopIPRId_4 input').attr('disabled', false);
        $('#txtNonOrder_OtherDesc input').attr('disabled', true);

        $('#txtOtherContent textarea').attr('disabled', true);

        $('#txtOurOrderContent textarea').val('');
        $('#rblNonOrderTypeId input').val('');
        $('#txtInternalConsMatters textarea').val('');
        $('#txtInternalConsFee input').val('');
        $('#txtInternalConsPaymentTerms input').val('');
        /*$('#dtpInternalConsStartDate input').val('');*/
        $('#txtInternalConsStartDate input').val('');
        /*$('#dtpInternalConsEndDate input').val('');*/
        $('#txtInternalConsEndDate input').val('');
        $('#txtOtherContent textarea').val('');
        $('#txtNonOrder_OtherDesc input').val('');

        //顯示及隱藏DIV區塊
        $("#div_2CInternalConsultant").hide();
        $("#div_2CIndustryUniversityCooperation").show();
        $("#div_2COTHER").hide();

        // 獲取新增附件的父元素
        var attachmentsContainer = document.getElementById('uceFormFileUpload_attAttachFiles');
        // 移除特定字样的段落元素
        $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage14 + '")').remove();
        $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage15 + '")').remove();
        // 創建一个新的段落元素
        var errorMessageElement = document.createElement('p');
        // 設置段落元素的文本和样式
        errorMessageElement.textContent = valueErrorMessageText["ErrorMessage14"]; '';
        errorMessageElement.classList.add('TableText', 'font-red');
        // 將段落元素插入到新增附件的下方
        attachmentsContainer.parentNode.insertBefore(errorMessageElement, attachmentsContainer.nextSibling);

        
    }
    else if (val == "2C") {
        $('#txtOurOrderContent textarea').attr('disabled', true);
        $('#rblNonOrderTypeId input').attr('disabled', true);
        $('#txtInternalConsMatters textarea').attr('disabled', true);
        $('#txtInternalConsFee input').attr('disabled', true);
        $('#txtInternalConsPaymentTerms input').attr('disabled', true);
        /*$('#dtpInternalConsStartDate input').attr('disabled', true);*/
        $('#txtInternalConsStartDate input').attr('disabled', true);
        /*$('#dtpInternalConsEndDate input').attr('disabled', true);*/
        $('#txtInternalConsEndDate input').attr('disabled', true);
        $('#txtIndustryUnivCoopProjectName input').attr('disabled', true);
        $('#txtIndustryUnivCoopTotalCost input').attr('disabled', true);
        $('#txtIndustryUnivCoopPaymentTerms input').attr('disabled', true);
        $('#txtIndustryUnivCoopStartDate input').attr('disabled', true);
        $('#txtIndustryUnivCoopEndDate input').attr('disabled', true);

        $('#rblIndustryUnivCoopIPRId_1 input').attr('disabled', true);
        $('#rblIndustryUnivCoopIPRId_2 input').attr('disabled', true);
        $('#rblIndustryUnivCoopIPRId_3 input').attr('disabled', true);
        $('#rblIndustryUnivCoopIPRId_4 input').attr('disabled', true);
        $('#txtNonOrder_OtherDesc input').attr('disabled', false);

        $('#txtOtherContent textarea').attr('disabled', false);

        $('#txtOurOrderContent textarea').val('');
        $('#rblNonOrderTypeId input').val('');
        $('#txtInternalConsMatters textarea').val('');
        $('#txtInternalConsFee input').val('');
        $('#txtInternalConsPaymentTerms input').val('');
        /*$('#dtpInternalConsStartDate input').val('');*/
        $('#txtInternalConsStartDate input').val('');
        /*$('#dtpInternalConsEndDate input').val('');*/
        $('#txtInternalConsEndDate input').val('');
        $('#txtIndustryUnivCoopProjectName input').val('');
        $('#txtIndustryUnivCoopTotalCost input').val('');
        $('#txtIndustryUnivCoopPaymentTerms input').val('');
        $('#txtIndustryUnivCoopStartDate input').val('');
        $('#txtIndustryUnivCoopEndDate input').val('');
        $('#rblIndustryUnivCoopIPRId input').val('');

        $('#rblIndustryUnivCoopIPRId_4 input').val();//成果的智財權
        $('#txtIndustryUnivCoopIPR_OtherDesc input').val('');

        //顯示及隱藏DIV區塊
        $("#div_2CInternalConsultant").hide();
        $("#div_2CIndustryUniversityCooperation").hide();
        $("#div_2COTHER").show();

        var attachmentsContainer = document.getElementById('uceFormFileUpload_attAttachFiles');
        $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage14 + '")').remove();
        //2c的非接單後發包的2c其他  有填寫「其他發包內容」：請上傳 報價單、採購單 和我方採購單!
        $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage15 + '")').remove();
        // 創建一个新的段落元素
        var errorMessageElement = document.createElement('p');
        // 設置段落元素的文本和样式
        errorMessageElement.textContent = valueErrorMessageText["ErrorMessage15"];
        errorMessageElement.classList.add('TableText', 'font-red');
        // 將段落元素插入到新增附件的下方
        attachmentsContainer.parentNode.insertBefore(errorMessageElement, attachmentsContainer.nextSibling);

    }
    else {
        $('#txtNonOrder_OtherDesc input').attr('disabled', true);
        //顯示及隱藏DIV區塊
        $("#div_2CInternalConsultant").hide();
        $("#div_2CIndustryUniversityCooperation").hide();
        $("#div_2COTHER").hide();
    }

    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return true;
}
function IndustryUnivCoopIPRIdValueChange(val, e, target) {
    if (val == "4") {
        $('#txtIndustryUnivCoopIPR_OtherDesc input').attr('disabled', false);
    }
    else {
        $('#txtIndustryUnivCoopIPR_OtherDesc input').attr('disabled', true);
        $('#txtIndustryUnivCoopIPR_OtherDesc input').val('');
    }

    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return true;
}
//3d
function LeaseSubjectMatterIdValueChange(val, e, target) {

    const $rblLeasePurposeInputs = $('[id^="rblLeasePurposeId_"] input');
    if (val == "1") {
        $('#txtLeaseSubjectMatterAddress input').attr('disabled', false);
        $('#txtLeaseSubjectMatter_OtherDesc input').val('');
        //租賃標的選擇不動產(1)，底下承租目的($rblLeasePurposeInputs_1、2、3..)開放點選
        $rblLeasePurposeInputs.attr('disabled', false);//選1，不動產承租目的可以點選

        //顯示及隱藏DIV區塊
        $("#div_3DLeasePurpose").show();

        //20240129新增附加檔案下面提示
        var attachmentsContainer = document.getElementById('uceFormFileUpload_attAttachFiles');
        $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage16 + '")').remove();//3d
        var errorMessageElement = document.createElement('p');
        errorMessageElement.textContent = valueErrorMessageText["ErrorMessage16"]; '';
        errorMessageElement.classList.add('TableText', 'font-red');
        attachmentsContainer.parentNode.insertBefore(errorMessageElement, attachmentsContainer.nextSibling);
    }
    else if (val == "3") {
        $('#txtLeaseSubjectMatterAddress input').attr('disabled', true);
        $('#txtLeaseSubjectMatterAddress input').val('');//清空
        $('#txtLeaseSubjectMatter_OtherDesc input').attr('disabled', false);
        $rblLeasePurposeInputs.prop('checked', false).attr('disabled', true);
        //顯示及隱藏DIV區塊
        $("#div_3DLeasePurpose").hide();

        var attachmentsContainer = document.getElementById('uceFormFileUpload_attAttachFiles');
        $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage16 + '")').remove();//3d
    }
    else {
        $('#txtLeaseSubjectMatterAddress input').attr('disabled', true);
        $('#txtLeaseSubjectMatter_OtherDesc input').attr('disabled', true);
        $('#txtLeaseSubjectMatterAddress input').val('');
        $('#txtLeaseSubjectMatter_OtherDesc input').val('');
        $rblLeasePurposeInputs.prop('checked', false).attr('disabled', true);
        //顯示及隱藏DIV區塊
        $("#div_3DLeasePurpose").hide();

        var attachmentsContainer = document.getElementById('uceFormFileUpload_attAttachFiles');
        $(attachmentsContainer.parentNode).find('.TableText.font-red:contains("' + valueErrorMessageText.ErrorMessage16 + '")').remove();//3d
    }

    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return true;
}

function LeasePurposeIdValueChange(val, e, target) {//不動產承租目的
    if (val == "5") {
        $('#txtLeasePurpose_OtherDesc input').attr('disabled', false);
    }
    else {
        $('#txtLeasePurpose_OtherDesc input').attr('disabled', true);
        $('#txtLeasePurpose_OtherDesc input').val('');
    }
    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return true;
}
//4e

function TypeId4EValueChange(val, e, target) {
    if (val == "1") {
        $('#txtCreditBankLineofCredit input').attr('disabled', false);
        $('#txtCreditBankStartDate input').attr('disabled', false);
        $('#txtCreditBankEndDate input').attr('disabled', false);
        document.getElementById('chkCreditBankGuarId_0').disabled = false;
        document.getElementById('chkCreditBankGuarId_1').disabled = false;
        document.getElementById('chkCreditBankGuarId_2').disabled = false;
        document.getElementById('chkCreditBankGuarId_3').disabled = false;
        $('#txtCreditBankGuar_OtherDesc input').attr('disabled', false);

        $('#txtNonAccreditedBankDesc textarea').attr('disabled', true);
        $('#txtInvestmentRelatedDesc textarea').attr('disabled', true);

        $('#txtNonAccreditedBankDesc textarea').val('');
        $('#txtInvestmentRelatedDesc textarea').val('');
        //顯示及隱藏DIV區塊
        $("#div_4EBankTrusting").show();
        $("#div_4ENonAccredited").hide();
        $("#div_4EInvestmentRelated").hide();
    }
    else if (val == "2") {
        $('#txtCreditBankLineofCredit input').attr('disabled', true);
        $('#txtCreditBankStartDate input').attr('disabled', true);
        $('#txtCreditBankEndDate input').attr('disabled', true);
        $('#hidCreditBankGuar').attr('disabled', true);
        $('#hidCreditBankGuar input').attr('disabled', true)
        $('#txtCreditBankGuar_OtherDesc input').attr('disabled', true);

        document.getElementById("chkCreditBankGuarId_0").checked = false;
        document.getElementById("chkCreditBankGuarId_1").checked = false;
        document.getElementById("chkCreditBankGuarId_2").checked = false;
        document.getElementById("chkCreditBankGuarId_3").checked = false;
        document.getElementById('chkCreditBankGuarId_0').disabled = true;
        document.getElementById('chkCreditBankGuarId_1').disabled = true;
        document.getElementById('chkCreditBankGuarId_2').disabled = true;
        document.getElementById('chkCreditBankGuarId_3').disabled = true;

        $('#txtNonAccreditedBankDesc textarea').attr('disabled', false);
        $('#txtInvestmentRelatedDesc textarea').attr('disabled', true);

        $('#txtCreditBankLineofCredit input').val('');
        $('#txtCreditBankStartDate input').val('');
        $('#txtCreditBankEndDate input').val('');
        $('#chkCreditBankGuarId_1 input').val('');
        $('#chkCreditBankGuarId_2 input').val('');
        $('#chkCreditBankGuarId_3 input').val('');
        $('#chkCreditBankGuarId_4 input').val('');
        $('#txtCreditBankGuar_OtherDesc input').val('');

        $('#txtInvestmentRelatedDesc textarea').val('');
        //顯示及隱藏DIV區塊
        $("#div_4EBankTrusting").hide();
        $("#div_4ENonAccredited").show();
        $("#div_4EInvestmentRelated").hide();
    }
    else if (val == "3") {
        $('#txtCreditBankLineofCredit input').attr('disabled', true);
        $('#txtCreditBankStartDate input').attr('disabled', true);
        $('#dtpCreditBankEndDate input').attr('disabled', true);
        $('#txtCreditBankGuar_OtherDesc input').attr('disabled', true);

        document.getElementById("chkCreditBankGuarId_0").checked = false;
        document.getElementById("chkCreditBankGuarId_1").checked = false;
        document.getElementById("chkCreditBankGuarId_2").checked = false;
        document.getElementById("chkCreditBankGuarId_3").checked = false;
        document.getElementById('chkCreditBankGuarId_0').disabled = true;
        document.getElementById('chkCreditBankGuarId_1').disabled = true;
        document.getElementById('chkCreditBankGuarId_2').disabled = true;
        document.getElementById('chkCreditBankGuarId_3').disabled = true;

        $('#txtNonAccreditedBankDesc textarea').attr('disabled', true);
        $('#txtInvestmentRelatedDesc textarea').attr('disabled', false);

        $('#txtCreditBankLineofCredit input').val('');
        $('#txtCreditBankStartDate input').val('');
        $('#txtCreditBankEndDate input').val('');
        $('#chkCreditBankGuarId_1 input').val('');
        $('#chkCreditBankGuarId_2 input').val('');
        $('#chkCreditBankGuarId_3 input').val('');
        $('#chkCreditBankGuarId_4 input').val('');
        $('#txtCreditBankGuar_OtherDesc input').val('');

        $('#txtNonAccreditedBankDesc textarea').val('');
        //顯示及隱藏DIV區塊
        $("#div_4EBankTrusting").hide();
        $("#div_4ENonAccredited").hide();
        $("#div_4EInvestmentRelated").show();
    }
    else {
        $('#txtCreditBankLineofCredit input').val('');
        $('#txtCreditBankStartDate input').val('');
        $('#txtCreditBankEndDate input').val('');
        $('#chkCreditBankGuarId input').val('');
        $('#txtCreditBankGuar_OtherDesc input').val('');
        $('#txtInvestmentRelatedDesc textarea').val('');
        $('#txtNonAccreditedBankDesc textarea').val('');

        $('#txtNonAccreditedBankDesc textarea').attr('disabled', true);
        $('#txtInvestmentRelatedDesc textarea').attr('disabled', true);
        $('#txtCreditBankLineofCredit input').attr('disabled', true);
        $('txtCreditBankStartDate input').attr('disabled', true);
        $('#txtCreditBankEndDate input').attr('disabled', true);
        $('#hidCreditBankGuar').attr('disabled', true);
        $('#hidCreditBankGuar input').attr('disabled', true)
        $('#txtCreditBankGuar_OtherDesc input').attr('disabled', true);
        document.getElementById('chkCreditBankGuarId_0').disabled = true;
        document.getElementById('chkCreditBankGuarId_1').disabled = true;
        document.getElementById('chkCreditBankGuarId_2').disabled = true;
        document.getElementById('chkCreditBankGuarId_3').disabled = true;
        $('#txtInvestmentRelatedDesc textarea').attr('disabled', true);
        $('#txtCreditBankLineofCredit input').attr('disabled', true);
        $('#txtCreditBankStartDate input').attr('disabled', true);
        $('#txtCreditBankEndDate input').attr('disabled', true);
        $('#txtCreditBankGuar_OtherDesc input').attr('disabled', true);
        document.getElementById('chkCreditBankGuarId_0').disabled = true;
        document.getElementById('chkCreditBankGuarId_1').disabled = true;
        document.getElementById('chkCreditBankGuarId_2').disabled = true;
        document.getElementById('chkCreditBankGuarId_3').disabled = true;
        $('#txtNonAccreditedBankDesc textarea').attr('disabled', true);
        //顯示及隱藏DIV區塊
        $("#div_4EBankTrusting").hide();
        $("#div_4ENonAccredited").hide();
        $("#div_4EInvestmentRelated").hide();
    }


    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return true;
}
function CreditBankGuarIdValueChange(val, e, target) {
    debugger;
    var selectedValues = [];
    $(target).parent().find(':checked').each(function () {
        selectedValues.push($(this).next('label:first').html());
    });
    $(target).find('input').val(selectedValues.join('; '));

    var showOtherDesc = val.includes("4");
    var showJointGuarantor = val.includes("1");

    if (showOtherDesc) {
        $('#txtCreditBankGuar_OtherDesc input').attr('disabled', false);
        $("#txtCreditBankGuar_OtherDesc").show();
    } else {
        $('#txtCreditBankGuar_OtherDesc input').attr('disabled', true).val('');
        $("#txtCreditBankGuar_OtherDesc").hide();
    }

    if (showJointGuarantor) {
        $('#txtCreditBankGuar_JointGuarantor input').attr('disabled', false);
        $("#txtCreditBankGuar_JointGuarantor").show();
    } else {
        $('#txtCreditBankGuar_JointGuarantor input').attr('disabled', true).val('');
        $("#txtCreditBankGuar_JointGuarantor").hide();
    }

    return true;
}

//function CreditBankGuarIdValueChange(val, e, target) {
//    debugger;
//    var selectedValues = [];
//    $(target).parent().find(':checked').each(function () {
//        selectedValues.push($(this).next('label:first').html());
//    });
//    $(target).find('input').val(selectedValues.join('; '));

//    if (val.includes("4")) {
//        $('#txtCreditBankGuar_OtherDesc input').attr('disabled', false);
//        $("#txtCreditBankGuar_OtherDesc").show();
//    }
//    else if (val.includes("1"))
//    {
//        $('#txtCreditBankGuar_JointGuarantor input').attr('disabled', false);
//        $("#txtCreditBankGuar_JointGuarantor").show();
//    }
//    else {
//        $('#txtCreditBankGuar_OtherDesc input').attr('disabled', true);
//        $('#txtCreditBankGuar_OtherDesc input').val('');
//        $("#txtCreditBankGuar_OtherDesc").hide();
//        $('#txtCreditBankGuar_JointGuarantor input').attr('disabled', true);
//        $('#txtCreditBankGuar_JointGuarantor input').val('');
//        $("#txtCreditBankGuar_JointGuarantor").hide();
//    }

//    return true;
//}
//5a
function TransPatternId5AValueChange(val, e, target) {
    if (val == "3") {
        $('#txtTransPattern5A_OtherDesc input').attr('disabled', false);
    }
    else {
        $('#txtTransPattern5A_OtherDesc input').attr('disabled', true);
        $('#txtTransPattern5A_OtherDesc input').val('');
    }

    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return true;
}

function AccessTypeIdValueChange(val, e, target) {
    var selectedValues = [];
    $(target).parent().find(':checked').each(function () {
        selectedValues.push($(this).next('label:first').html());
    });
    $(target).find('input').val(selectedValues.join('; '));
    return true;
}
function OurInvoiceObjectIdValueChange(val, e, target) {
    $('#txtOurInvoiceObject_OtherDesc input').attr('disabled', val !== "3");
    if (val !== "3") {
        $('#txtOurInvoiceObject_OtherDesc input').val('');
    }

    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return true;
}

function IsSetLimitofOurTotalLiability5AValueChange(val, e, target) {
    const enableInput = val === "Y";
    const displayElement = enableInput ? "block" : "none";

    $('#txtLimitofOurTotalLiabilityDesc5A input').prop('disabled', !enableInput);
    $('#txtLimitofOurTotalLiabilityDesc5A').css('display', displayElement);
    $('#lblTitl11_5A, #lblTitl12_5A').css('display', displayElement);

    if (!enableInput) {
        $('#txtLimitofOurTotalLiabilityDesc5A input').val('');
    }
}
function IsProvidedToThirdPartyValueChange(val, e, target) {
    if (val == "Y") {
        $('#txtProvidedToThirdParty input').attr('disabled', false);
        document.getElementById("txtProvidedToThirdParty").style.display = "block";

    }
    else {
        $('#txtProvidedToThirdParty input').attr('disabled', true);
        document.getElementById("txtProvidedToThirdParty").style.display = "none";
        $('#txtProvidedToThirdParty input').val('');

    }
}

//格式化日期字串為yyyy-MM-dd
function formatInputDate(date) {
    var year = date.getFullYear();
    var mon = date.getMonth() + 1;
    var day = date.getDate();

    return year + "-" + (mon < 10 ? ('0' + mon) : mon) + "-" + (day < 10 ? ('0' + day) : day);
}
function GetFormatDate(val, stre, el) {
    $(el).find('span').append(val.substring(0, 10).replace(/-/g, '/'));
    return false;
}


function atcLegalEmpNoOnChange(e, row, text) {
    var resultData = TOPCO.ajax('../../Handlers/eForm106.ashx?method=DoTransaction', data['FormData']);
    var bpStation = $("#hfBpStation").val();
    if (bpStation == 'B') {
        $('#rblContractTypeId').prop('readonly', false);
        $("#rblContractTargetId").prop("readonly", false);
    }

    TOPCO.showLoading();
}
//20240605新增
function atcSalesmanValue(data) { //atcSalesman
    debugger;
    var tempSalesmanEmpNo = $('#hidSalesmanEmpno input').val();//來源是需求等於2選擇案號後暫存
    var tempSalesmanEmpName = $('#hidSalesmanEmpName input').val();

    var cosign = data.FormData.APP_EFORM_COSIGN;
    var frm106 = data['FormData']['FRM106'];
    for (var i = 0; i < cosign.length; i++) {
        if (cosign[i].CosignUser == tempSalesmanEmpNo) {
            return;
        }
        //if (cosign[i].CosignUser == frm106['SalesmanEmpNo'].toString()) {
        //    return;
        //}
    }
    //if (frm106['SalesmanEmpNo'] != '') {
    //    //申請人跟負責業務不同寫入負責業務到APP_EFORM_COSIGN
    //    if (YZSoft.LoginUser.Account != frm106['SalesmanEmpNo']) {
    //        let newData = {
    //            CosignUser: frm106['SalesmanEmpNo'],
    //            CosignUserName: frm106['SalesmanEmpName'],
    //            RelationRowGuid: '',
    //            RowPrimaryKeys: ''
    //        };
    //        data.FormData.APP_EFORM_COSIGN.push(newData);
    //    }

    //}

    if (frm106['ContractRequirementId'] == "2") {//防止先選擇負責業務後再選取需求等於2，案號帶來的負責業務蓋不過去
        var tempSalesmanEmpNo = $('#hidSalesmanEmpno input').val();//來源是需求等於2選擇案號後暫存
        var tempSalesmanEmpName = $('#hidSalesmanEmpName input').val();
        var loginuser = YZSoft.LoginUser.Account;
        if (tempSalesmanEmpNo != ""  && loginuser != tempSalesmanEmpNo) {
            //加上負責業務與申請人不相等才新增負責業務到會簽
            let newData = {
                CosignUser: tempSalesmanEmpNo,
                CosignUserName: tempSalesmanEmpName,
                RelationRowGuid: '',
                RowPrimaryKeys: ''
            };
            data.FormData.APP_EFORM_COSIGN.push(newData);
        }


    }
    else {
        if (frm106['SalesmanEmpNo'] != '') {
            //申請人跟負責業務不同寫入負責業務到APP_EFORM_COSIGN
            if (YZSoft.LoginUser.Account != frm106['SalesmanEmpNo']) {
                let newData = {
                    CosignUser: frm106['SalesmanEmpNo'],
                    CosignUserName: frm106['SalesmanEmpName'],
                    RelationRowGuid: '',
                    RowPrimaryKeys: ''
                };
                data.FormData.APP_EFORM_COSIGN.push(newData);
            }

        }
    }

    ////需求等於2重撈 20240621取消重撈，塞值在撈取案號時發生
    //var radios = document.getElementsByName('rblContractRequirementId');
    //var selectedRadio = null;
    //for (var i = 0; i < radios.length; i++) {
    //    if (radios[i].checked) {
    //        selectedRadio = radios[i];
    //        break;
    //    }
    //}

    //if (selectedRadio.value == "2") {
    //    if (tempSalesmanEmpNo != '') {
    //        //申請人跟負責業務不同寫入負責業務到APP_EFORM_COSIGN
    //        if (YZSoft.LoginUser.Account != tempSalesmanEmpNo) {
    //            let newData = {
    //                CosignUser: tempSalesmanEmpNo,
    //                CosignUserName: tempSalesmanEmpName,
    //                RelationRowGuid: '',
    //                RowPrimaryKeys: ''
    //            };
    //            data.FormData.APP_EFORM_COSIGN.push(newData);
    //        }

    //    }
    //}

}

// 全局變量儲存 deptno 的值
var globalSalesmanDeptnoValue = '';
var globalSalesmanDEPTABBVValue = '';

var globalSALESMANEMPNOValue = '';
var globalSALESMANEMPNAMEValue = '';
function atcSalesmanEmpNoOnChange(e, row, text) {
    debugger;
    if (typeof row === 'undefined') {
        // row 为 undefined 的处理逻辑
        valueText["errorSalesmanEmpNoOnChangeValue"];
        return;
    }
    //暫存在欄位
    $('#hidSalesmanEmpno input').val(row.EMPNO);
    $('#hidSalesmanEmpName input').val(row.EMPNAMEC);

    var ext_no = row.EXT_NO;
    var empno = row.EMPNO;
    var deptno = row.DEPTNO;
    var deptabbv = row.DEPTABBV;
    var empnamec = row.EMPNAMEC;
    globalSalesmanDeptnoValue = deptno; // 存储 deptno 的值
    globalSalesmanDEPTABBVValue = deptabbv;
    globalSALESMANEMPNOValue = empno;
    globalSALESMANEMPNAMEValue = empnamec;

    //$('#txtSalesmanExtNo input').val(ext_no);

    $('#txtSalesmanExtNo input').val(ext_no);
    // 隱藏元素並設置值
    $('#txtSalesmanDeptNo input').val(deptno);
    //$('#txtSalesmanDeptNo input').val(deptno).parent().hide();

    ////20240604選擇負責業務寫入會簽欄位/先隱藏參考169(atcAccompanyValue)
    //var cosignVal = '"' + empnamec + '"(' + empno + ')' + ';';
    //$('#ucSelectCoSign_macCoSign').val(cosignVal);
    //TOPCO.setFormValue('APP_EFORM_COSIGN', 'CosignUser', empno);


    TOPCO.showLoading();
    $.ajax({
        type: 'Get',
        url: '../../Handlers/eForm106.ashx?method=GetSalesmanEmpNo&EmpNo=' + empno,
        success: function (result) {
            var data = JSON.parse(result);
            if (data.success != true) {
                TOPCO.showLoading(false);
                return;
            }

            TOPCO.showLoading(false);
        },
        error: function (jqXHR, textStatus, errorThrown) {
            TOPCO.showLoading(false);
            alert(queryFormError);
        }
    });
}
//立案人
function atcSelectEmpnoOnChange(e, row, text) {
    debugger;
    //// 新增判斷，如果 row 傳來是 undefined 就不繼續執行
    //if (row === undefined) {
    //    return;
    //}

    var $table = $('#atcContractCode');
    TOPCO.clearAutoComplete($table); //清空自動完成舊資料來源選項
    var empno = '';
    var cocode = '';
    //if (cocode == "" && empno == "") return;
    if (row == undefined) empno = YZSoft.LoginUser.Account; //所選的工號沒在立案人預設帶登入者
    else empno = row.EMPNO; //取得立案人工號 若是要取其他欄位就是row.欄位名稱

    if (row == undefined) cocode = YZSoft.LoginUser.CoCode;
    else cocode = row.COCODE;


    if (empno == '') return; //立案人工號為空就不繼續執行
    //var cacheName = atcContractCode_txt_Text_parameter.extraParams.cacheName;
    //var url = '../../Handlers/eForm106.ashx?method=GetFrom&cacheName=' + cacheName + '&empno=' + empno + '&cocode=' + cocode;
    //TOPCO.ajax(url);
    //div_atcContractCode.style.display = "block";

    // 新增判斷，檢查 atcContractCode_txt_Text_parameter 和 extraParams 是否已定義
    if (typeof atcContractCode_txt_Text_parameter !== 'undefined' &&
        atcContractCode_txt_Text_parameter !== null &&
        typeof atcContractCode_txt_Text_parameter.extraParams !== 'undefined' &&
        atcContractCode_txt_Text_parameter.extraParams !== null &&
        typeof atcContractCode_txt_Text_parameter.extraParams.cacheName !== 'undefined') {

        var cacheName = atcContractCode_txt_Text_parameter.extraParams.cacheName;
        var url = '../../Handlers/eForm106.ashx?method=GetFrom&cacheName=' + cacheName + '&empno=' + empno + '&cocode=' + cocode;
        TOPCO.ajax(url);
        div_atcContractCode.style.display = "block";
    } else {
        //console.error("atcContractCode_txt_Text_parameter 或其 extraParams.cacheName 未定義");
        return;
    }
}

//需求選擇2帶出合約資訊要更新負責業務資料
function choContractCodeToChangeSalseman() {
    //裡面需要業務 部門


}
//立案人用在需求=2帶資料後塞入欄位
function atcContractCodeOnChange(e, row, text) {
    debugger;
    //暫存在欄位
    $('#hidSalesmanEmpno input').val(row.SALESMANEMPNO);
    $('#hidSalesmanEmpName input').val(row.SALESMANEMPNAME);
    var ContractCode = row.CONTRACTCODE;
    var ContractName = row.CONTRACTNAME;
    var COCODE = row.COCODE;
    var value1 = "A";
    var SALESMANEMPNO = row.SALESMANEMPNO;
    var SALESMANEMPNAME = row.SALESMANEMPNAME;
    var SALESMANEXTNO = row.SALESMANEXTNO;
    var CONTRACTTYPEID = row.CONTRACTTYPEID;
    //取得對應案號的會簽人員塞入會簽欄位
    //var COSIGNUSER = row.COSIGNUSER;
    //var textArea = document.getElementById("ucSelectCoSign_macCoSign");
    //textArea.value = COSIGNUSER;

    //0607新增撈取
    var APPLYDEPTNAME = row.APPLYDEPTNAME;//"人力發展部"
    var APPLYDEPTNO = row.APPLYDEPTNO;//"00232"
    var APPLYUSER = row.APPLYUSER; //"04251"
    var APPLYUSERNAME = row.APPLYUSERNAME;// "李正崑"

    if (COCODE == undefined) COCODE = YZSoft.LoginUser.CoCode;
    else COCODE = row.COCODE;

    document.getElementById("CaseNumber").innerHTML = ContractCode;
    $('#txtContractName input').val(ContractName);
    $('#txtSalesmanExtNo input').val(SALESMANEXTNO);

    //$('#atcSalesman input').val(SALESMANEMPNAME);//塞到atc，但這樣的寫法會讓SalesmanEmpNo儲存中文值
    $('#atcSalesman_txt_Text').val(SALESMANEMPNAME);


    $('#txtSalesmanEmpNo input').val(SALESMANEMPNO);
    $('#atcSalesmanEmpNo input').val(SALESMANEMPNO);

    

    globalSALESMANEMPNOValue = row.SALESMANEMPNO;
    globalSALESMANEMPNAMEValue = row.SALESMANEMPNAME;
    globalSalesmanDeptnoValue = row.APPLYDEPTNO;
    globalSalesmanDEPTABBVValue = row.APPLYDEPTNAME;

    
    

    if (ContractName == "保密") {
        $('#rblContractTypeId_1 input').prop('checked', true);
        $('#txtContractName input').val('');//20240605是保密合約ContractName不顯示保密字樣所以清掉

        //開啟需顯示區域
        document.getElementById("div_16k").style.display = "block";
        //標的radio不可使用
        $('#rblContractTargetId_1 input').attr('disabled', true);
        $('#rblContractTargetId_2 input').attr('disabled', true);
        $('#rblContractTargetId_3 input').attr('disabled', true);
        $('#rblContractTargetId_4 input').attr('disabled', true);
        $('#rblContractTargetId_5 input').attr('disabled', true);
        $('#rblContractTargetId_6 input').attr('disabled', true);
        // 取得所有的RadioButton元素
        var radioButtons = document.querySelectorAll('input[type="radio"][name="rblContractTypeId"]');

        //// 遍歷每個RadioButton元素
        //radioButtons.forEach(function (radioButton) {
        //    // 確認是否為目標RadioButton，若是則禁用
        //    if (radioButton.value === "K" || radioButton.value === "NOTK") {
        //        radioButton.disabled = true;
        //    }
        //});

        //保密的會簽在fillCosignUsers塞不進去，fillCosignUsers的TOPCO.appendCosignUsers(cosignUsers);在非保密合約才生效?
        ////取得對應案號的會簽人員塞入會簽欄位
        //var COSIGNUSER = row.COSIGNUSER;
        //var textArea = document.getElementById("ucSelectCoSign_macCoSign");
        //textArea.value = COSIGNUSER;

    }
    else {
        $('#rblContractTypeId_2 input').prop('checked', true);//替換案號時自動變更文件的radiobutton
    }


    var url = '../../Handlers/eForm106.ashx?method=GetCnt&cocode=' + COCODE + '&ContractCode=' + ContractCode;

    sendAjaxRequest(url, ajaxCallback);

    // 點選完核約案號後隐藏atcContractCode的选项，重新點選立案人會在顯示合約案號選項
    //div_atcContractCode.style.display = "none";

    //單號變動顯示使用次數
    document.getElementById("lblContractUseTimes").style.display = "block";

    //// 一併更新 atcSalesmanEmpNoOnChange負責業務
    //var salesmanRow = {
    //    EMPNO: row.SALESMANEMPNO,
    //    EMPNAMEC: row.SALESMANEMPNAME
    //};
    //atcSalesmanEmpNoOnChange(e, salesmanRow, text);
}

function ajaxCallback(response) {
    console.log(response); // 输出返回值到控制台
    const cleanedResponse = `[${response.replace(/\\/g, '').replace(/"/g, '')}]`;
    document.getElementById("lblContractUseTimes").textContent = cleanedResponse;
}

function sendAjaxRequest(url, callback) {
    var xhr = new XMLHttpRequest();
    xhr.onreadystatechange = function () {
        if (xhr.readyState === 4 && xhr.status === 200) {
            callback(xhr.responseText);
        }
    };
    xhr.open("GET", url, true);
    xhr.send();
}

function getFormInstIDValue(contractCodeVal, callback) {
    TOPCO.ajax({
        url: '../../Handlers/eForm106.ashx?method=GetDBOldFormInstIDVal&contractCodeVal=' + contractCodeVal,
        method: 'GET',
        success: function (response) {
            try {
                const resultVal = JSON.parse(response);
                if (resultVal.success) {
                    callback(null, resultVal.FormInstIDValue);
                } else {
                    callback(new Error('Failed to get FormInstIDValue'), null);
                }
            } catch (error) {
                callback(error, null);
            }
        },
        error: function (xhr, status, error) {
            callback(error, null);
        }
    });
}

function getCosignUsers(formInstIDValue, callback) {
    debugger;
    if (formInstIDValue === undefined) {
        return;
    }
    TOPCO.ajax({
        url: '../../Handlers/eForm106.ashx?method=GetDBOldCosignUsers&FormInstIDValue=' + formInstIDValue,
        method: 'GET',
        success: function (response) {
            try {
                const result = JSON.parse(response);
                callback(null, result);
            } catch (error) {
                callback(error, null);
            }
        },
        error: function (xhr, status, error) {
            callback(error, null);
        }
    });
}

function fillCosignUsers() {
    debugger;

    var macCoSignText = document.getElementById("ucSelectCoSign_macCoSign");
    macCoSignText.disabled = false;

    // 取 ContractCodeVal
    var element = document.getElementById('atcContractCode_txt_Value');
    var ContractCodeVal = element.value;
    if (!ContractCodeVal) {
        return; // 終止函數執行
    }

    var resultVal = TOPCO.ajax('../../Handlers/eForm106.ashx?method=GetDBOldFormInstIDVal&ContractCodeVal=' + ContractCodeVal);//案號取單號
    var result = TOPCO.ajax('../../Handlers/eForm106.ashx?method=GetDBOldCosignUsers&FormInstIDValue=' + resultVal.FormInstIDValue);//單號取會簽
    //var cosignUsers = result.cosignusers


    //新選負責業務跟舊的會簽人員都寫入
    var cosignUsers = result.cosignusers ? result.cosignusers.split(';') : [];
    var newUser = $('#hidSalesmanEmpno input').val();

    if (cosignUsers.length === 0 && (!newUser || newUser.trim() === '')) {
        return;
    }

    // 如果newUser有值，將其放在cosignUsers的第一位
    if (newUser && newUser.trim() !== '') {
        cosignUsers = [newUser].concat(cosignUsers.filter(user => user !== newUser));
    }
    //最後如果名單中有申請人須將申請人移除
    var loginuser = YZSoft.LoginUser.Account;
    // 移除包含 loginuser 的項
    cosignUsers = cosignUsers.filter(user => user !== loginuser);

    // 去除重複項
    cosignUsers = [...new Set(cosignUsers)];

    // 拼接成字符串
    cosignUsers = cosignUsers.join(';');
    cosignUsers = cosignUsers.replace(/;+/g, ';').replace(/^;|;$/g, '');

    TOPCO.appendCosignUsers(cosignUsers);
    TOPCO.setFormValue('FRM106', 'DestinationUserA', cosignUsers);


    //第二種
    ////如果有新選負責業務則只寫進新選的負責業務
    //var cosignUsers = result.cosignusers ? result.cosignusers.split(';') : [];
    //var newUser = $('#hidSalesmanEmpno input').val();
    //// 如果newUser有值，直接使用newUser
    //if (newUser && newUser.trim() !== '') {
    //    cosignUsers = [newUser]; // 直接使用newUser蓋cosignUsers
    //} else if (cosignUsers.length === 0) {
    //    return; // 如果cosignUsers和newUser空或null，终止
    //}
    //// 拼接成字符串並移除多餘的分号
    //cosignUsers = [...new Set(cosignUsers)].join(';');
    //// 移除多余的分号
    //cosignUsers = cosignUsers.replace(/;+/g, ';').replace(/^;|;$/g, '');
    //TOPCO.appendCosignUsers(cosignUsers);
    //TOPCO.setFormValue('FRM106', 'DestinationUserA', cosignUsers);


    
}



function lockReadOnlyEnableFileUpload() {
    //20240529新增退件唯獨但啟用附加檔案
    debugger;
    // 遍歷頁面上的所有按鈕，排除ID包含"_XButton"的按鈕(重送、刪除、回收件夾)
    document.querySelectorAll('button:not([id*="XButton"])').forEach(function (button) {
        // 將每個按鈕的disabled屬性設置為true
        button.disabled = false;
    });
    // d1明細的新增刪除
    document.querySelectorAll('.btn-secondary').forEach(function (button) {
        button.disabled = true;
    });


    // 遍歷頁面上的所有表單元素
    document.querySelectorAll('input, textarea, select').forEach(function (element) {
        // 檢查元素是否不是附加檔案的元素
        if (!element.closest('#divFormFileUpload') && element.id !== 'txtContractName') {//避開附件按鈕 加上非保密合約後面text單獨禁用
            // 如果不是，將其disabled屬性設置為true
            element.disabled = true;
        }
    });

    // 遍歷頁面上的所有單選按鈕，並將其disabled属性設置為true
    document.querySelectorAll('input[type="radio"]').forEach(function (radio) {
        radio.disabled = true;
    });
    // 特殊處理textarea元素ucSelectCoSign_macCoSign，將其disabled屬性設置為false
    var coSignTextarea = document.getElementById('ucSelectCoSign_macCoSign');
    if (coSignTextarea) {
        coSignTextarea.disabled = false;
    }
    //意見欄位打開
    var uceFormComment = document.getElementById('uceFormComment_txtComment');
    if (uceFormComment) {
        uceFormComment.disabled = false;
    }
    //// 如果需要，你還可以禁用所有按鈕，以防止用戶點擊它們
    //document.querySelectorAll('button').forEach(function (button) {
    //    button.disabled = true;
    //});

}
