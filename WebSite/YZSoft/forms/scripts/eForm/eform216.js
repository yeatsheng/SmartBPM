var formId = "FRM216";

function DoTransaction(data) {
    debugger;
    TOPCO.tempData = data;

    var bpStation = $("#hidBpStation").val();

    if (!validation(data)) return false;
    debugger;
    var resultData = TOPCO.ajax('../../Handlers/eForm216.ashx?method=DoTransaction', data['FormData']);

    TOPCO.setFormValue('FRM216', 'DestinationUserD', resultData.DestinationUserD);

    if (bpStation === "") {
        TOPCO.setFormValue('FRM216', 'DestinationUserB', resultData.cosignusers);
    }

    return true;
}


function validation(data) {
    debugger;
    //if (validateMsg === undefined) return true;
    var msg = '';
    var msgTRUE = '';
    var frm216 = data['FormData']['FRM216'];

    debugger;

    if (frm216['AquaProd'] == '0') {
        if (frm216['PrepFood'] == '0') {
            msg += (validateMsg['CheckPrepFoodValue'] + '\n');
            result = false;
        }
    }

    if (frm216['AquaProd'] == '1' && frm216['processing'] == '1') {//chkAquaProd水產+自製chkprocessing
        //CAS需求 
        if (frm216['AquaProdCASReqID'] == '') {
            msg += (validateMsg['chooseCASValue'] + '\n');
            result = false;
        }        
    }
    else if (frm216['AquaProd'] == '1' && frm216['OEM'] == '1') {//chkAquaProd水產+代工

        if (frm216['ArrivalDate'] == '') {
            msg += (validateMsg['dtpArrivalDateValue'] + '\n');
            result = false;
        }
    }
    else if (frm216['PrepFood'] == '1' && frm216['OEM'] == '1') {//PrepFood調理+代工chkOEM
        if (frm216['ProdName'] == '') {
            msg += (validateMsg['txtProdNameValue'] + '\n');
            result = false;
        }
        if (frm216['ProductSpec'] == '') {
            msg += (validateMsg['txtProductSpecValue'] + '\n');
            result = false;
        }
        if (frm216['CustMatID'] == '') {
            msg += (validateMsg['ddlCustMatIDValue'] + '\n');
            result = false;
        }
        if (frm216['CustPackID'] == '') {
            msg += (validateMsg['ddlCustPackIDValue'] + '\n');
            result = false;
        }
        if (frm216['ReqQty'] == '') {
            msg += (validateMsg['txtReqQtyValue'] + '\n');
            result = false;
        }
        if (frm216['ProdTempZoneID'] == '') {
            msg += (validateMsg['ddlProdTempZoneIDValue'] + '\n');
            result = false;
        }
        if (frm216['CustLabelID'] == '') {
            msg += (validateMsg['ddlCustLabelIDValue'] + '\n');
            result = false;
        }
        if (frm216['EightNutriID'] == '') {
            msg += (validateMsg['ddlEightNutriIDValue'] + '\n');
            result = false;
        }
        if (frm216['PrepOEMProdBased'] == '') {
            msg += (validateMsg['chkPrepOEMProdBasedValue'] + '\n');
            result = false;
        }
        if (frm216['XXXX'] == '') {
            msg += (validateMsg['XXX Value'] + '\n');
            result = false;
        }



    }
    else if (frm216['PrepFood'] == '1' && frm216['processing'] == '1') {//PrepFood調理+加工processing
        debugger;
        if (frm216['FinProdName'] == '') {
            msg += (validateMsg['txtFinProdNameValue'] + '\n');
            result = false;
        }
        if (frm216['FinProdSpec'] == '') {
            msg += (validateMsg['txtFinProdSpecValue'] + '\n');
            result = false;
        }
        if (frm216['PriceUnitID'] == '') {
            msg += (validateMsg['ddlPriceUnitIDValue'] + '\n');
            result = false;
        }
        if (frm216['PrepFoodCASReqID'] == '') {
            msg += (validateMsg['chooseCASValue'] + '\n');
            result = false;
        }

    }
    else {

    }

    debugger;
    if (frm216['ExpCompleteDate'] != "" && frm216['LastDelivDate'] != "") {
        var cleanedExpComplete = frm216['ExpCompleteDate'].replace(/\//g, '').substring(0, 8);
        var cleanedLastDelivDate = frm216['LastDelivDate'].replace(/\//g, '').substring(0, 8);

        if (cleanedLastDelivDate < cleanedExpComplete) {
            msg += (validateMsg['dtpCOMPAREDateValue'] + '\n'); // 日期比大小
            result = false;
        }
    }
    


    //其餘必填欄位
    if (frm216['ExpCompleteDate'] == '') {
        msg += (validateMsg['dtpExpCompleteDateValue'] + '\n');
        result = false;
    }
    if (frm216['AquaProdClickDesc'] == '1') {
        if (frm216['AquaProdDesc'] == '') {
            msg += (validateMsg['txtAquaProdDescValue'] + '\n');
            result = false;
        }
    }

    if (frm216['PrepProdClickDesc'] == '1') {
        if (frm216['PrepProdDesc'] == '') {
            msg += (validateMsg['txtAquaProdDescValue'] + '\n');
            result = false;
        }
    }

    if (frm216['PrepOEMProdClickDesc'] == '1') {
        if (frm216['PrepOEMProdDesc'] == '') {
            msg += (validateMsg['txtAquaProdDescValue'] + '\n');
            result = false;
        }
    }

    var frm216d1row = 0; // 将frm216d1row初始化为0，表示暂时没有有效行数

    for (var i = 0; i < 1000; i++) {
        var frm216D1b = data['FormData']['FRM216_D1'][i];
        if (frm216D1b != undefined) {
            frm216d1row++; // 每次找到有效数据时，增加frm216d1row的值
        }
    }

    for (var i = 0; i < frm216d1row; i++) {
        var frm216D1 = data['FormData']['FRM216_D1'][i];

        if (frm216D1['ReqSalesTarget'] == '') {//銷售對象
            debugger;
            msg += ('[需求規格與重量]序號:' + parseInt(i + 1) + '' + validateMsg['txtReqSalesTargetValue'] + '\n');
            result = false;
        }
        if (frm216D1['ReqSalesSchedule'] == '') {//預計銷售日程
            msg += ('[需求規格與重量]序號:' + parseInt(i + 1) + '' + validateMsg['txtReqSalesScheduleValue'] + '\n');
            result = false;
        }
    }

    if (frm216['PrepFood'] == '1' && frm216['OEM'] == '1') {
        var frm216d3row = 0; // 将frm216d3row初始化为0，表示暂时没有有效行数

        for (var i = 0; i < 1000; i++) {
            var frm216D3b = data['FormData']['FRM216_D3'][i];
            if (frm216D3b != undefined) {
                frm216d3row++; // 每次找到有效数据时，增加frm216d3row的值

                // 在这里创建一个新的frm216D3对象，以便在后续的代码中使用
                var frm216D3 = frm216D3b;

                // 在这里进行frm216D3的属性检查和其他操作
                if (frm216D3['CustRawMat'] == '') {
                    msg += ('[客供原料]序號:' + parseInt(i + 1) + '' + validateMsg['txtCustRawMatValue'] + '\n');
                    result = false;
                }
                if (frm216D3['CustMatName'] == '') {
                    msg += ('[客供原料]序號:' + parseInt(i + 1) + '' + validateMsg['txtCustMatNameValue'] + '\n');
                    result = false;
                }
                if (frm216D3['CustTempZoneID'] == '') {//溫層
                    msg += ('[客供原料]序號:' + parseInt(i + 1) + '' + validateMsg['ddlCustTempZoneIDValue'] + '\n');
                    result = false;
                }
                if (frm216D3['CustQty'] == '') {//數量
                    msg += ('[客供原料]序號:' + parseInt(i + 1) + '' + validateMsg['txtCustQtyValue'] + '\n');
                    result = false;
                }
                if (frm216D3['CustArrivalDate'] == '') {//到貨日
                    msg += ('[客供原料]序號:' + parseInt(i + 1) + '' + validateMsg['txtCustArrivalDateValue'] + '\n');
                    result = false;
                }
            }
        }
    }



    if (msg != '') alert(msg + msgTRUE);

    return msg == '';
}

function ProdCompanyIDValueChange(val, e, target) {
    
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}


function ProdCompanyToProdDeptChange(val, e, target) {
    debugger;
    // var ddlProdCompanyID = $('#ddlProdCompanyID select').val();
    var resultdata = TOPCO.ajax('../../Handlers/eForm216.ashx?method=GetProdCompanyTOProdDept&newcocode=' + val);
    var val123 = resultdata.DisplayValue;

    // 获取对应的下拉选单
    var ddlProdDept = $('#ddlProdDeptID select');

    // 清空下拉选单中的所有选项
    ddlProdDept.empty();

    // 遍历resultdata中的newProdDept数组，添加每个选项到下拉选单中
    for (var i = 0; i < resultdata.newProdDept.length; i++) {
        var option = $('<option/>');
        option.attr('value', resultdata.newProdDept[i].StoredValue);
        option.text(resultdata.newProdDept[i].DisplayValue);
        ddlProdDept.append(option);
    }

    return false;
}



function ddlProdCompanyIDChange(obj) {
    debugger;
    var ddlProdCompanyID = $('#ddlProdCompanyID select').val();


    // 使用 AJAX 异步请求
    $.ajax({
        url: '../../Handlers/eForm216.ashx?method=GetProdCompanyTOProdDept&newcocode=' + ddlProdCompanyID,
        
        type: 'GET',
        dataType: 'json', // 假设返回的是 JSON 数据
        

        success: function (result) {
            // 检查返回值是否包含有效数据
            if (result && result.success === true && result.newProdDept && result.newProdDept.length > 0) {
                // 获取 DisplayValue 的值
                var displayValue = result.newProdDept[0].DisplayValue;

                // 设置下拉列表的选中项文本值
                $('#ddlProdDeptID option:selected').text(displayValue);
            } else {
                //console.error('Invalid data format or missing DisplayValue.');
            }
        }
    });
}




function ProdDeptIDValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}
function MatSourceIDValueChange(val, e, target) {
    debugger;
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}
function AquaProdCASReqIDValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}
function PriceUnitIDValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}
function PrepFoodCASReqIDValueChange(val, e, target) {
    //先去取得代工or加工

    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}
function CustMatIDValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}
function CustPackIDValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}
function ProdTempZoneIDValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}
function CustLabelIDValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}
function EightNutriValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}

function SalesTypeValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}
function InnerBagMatValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}
function TrayValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}
function LabelTypeIDValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}
function QtyOrPackIDValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}
function ForeignPackMatIDValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}
function ForeignLabelIDValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}
function ReqPriceUnitIDValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}
function RawTempZoneIDValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}
function CustTempZoneIDValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}
function AquaProdValueChange(val, e, target) {//水產
    debugger;
    //const chkprocessing = document.getElementById("ext-26");//自製
    //const chkOEM = document.getElementById("ext-27");//代工
    //const chkAquaProd = document.getElementById("ext-24");//水產
    //const chkPrepFood = document.getElementById("ext-25");//調理

    const chkprocessing = document.getElementById("ext-element-26");//自製
    const chkOEM = document.getElementById("ext-element-27");//代工
    const chkAquaProd = document.getElementById("ext-element-24");//水產
    const chkPrepFood = document.getElementById("ext-element-25");//調理

    //水產不可有調理
    if (val == "1" && chkPrepFood.checked) {
        var checkboxalert = valueText["checkboxalert"];
        chkAquaProd.checked = false;
        alert(checkboxalert);
        return false;
    }

    if (chkOEM.checked && val == "1") {//水產 代工
        //沒有需要開啟的div
        document.getElementById("div_change1").style.display = "block";
        document.getElementById("div_change2").style.display = "none";
        document.getElementById("div_change3").style.display = "none";
        document.getElementById("div_change21").style.display = "none";
        document.getElementById("div_change31").style.display = "none";
        document.getElementById("div_change32").style.display = "none";
        document.getElementById("div_change33").style.display = "none";

    }
    if (chkprocessing.checked && val == "1") {//水產 加工
        //不使用else if 可以在上面條件先全部隱藏，這個判斷加工有勾選在開啟一個div
        document.getElementById("div_change1").style.display = "block";
        document.getElementById("div_change2").style.display = "none";
        document.getElementById("div_change3").style.display = "none";
        document.getElementById("div_change21").style.display = "none";
        document.getElementById("div_change31").style.display = "none";
        document.getElementById("div_change32").style.display = "none";
        document.getElementById("div_change33").style.display = "none";
    }
    

    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}

function PrepFoodValueChange(val, e, target) {//調理
    debugger;
    //const chkprocessing = document.getElementById("ext-26");//自製
    //const chkOEM = document.getElementById("ext-27");//代工
    //const chkAquaProd = document.getElementById("ext-24");//水產
    //const chkPrepFood = document.getElementById("ext-25");//調理

    const chkprocessing = document.getElementById("ext-element-26");//自製
    const chkOEM = document.getElementById("ext-element-27");//代工
    const chkAquaProd = document.getElementById("ext-element-24");//水產
    const chkPrepFood = document.getElementById("ext-element-25");//調理

    //選調理品檢查不可有水產品
    if (val == "1" && chkAquaProd.checked) {
        var checkboxalert = valueText["checkboxalert"];
        chkPrepFood.checked = false;
        alert(checkboxalert);

        return false;
    }

    if (chkOEM.checked && val == "1") {//調理 代工
        document.getElementById("div_change3").style.display = "block";//1228調整顯示藍色區塊(水產加工-需求資料)
        document.getElementById("div_change31").style.display = "block";
        document.getElementById("div_change32").style.display = "block";
        document.getElementById("div_change33").style.display = "block";
        document.getElementById("div_change2").style.display = "none";
        document.getElementById("div_change21").style.display = "none";
    }
    else if (chkprocessing.checked && val == "1") {//調理 加工
        document.getElementById("div_change3").style.display = "none";
        document.getElementById("div_change31").style.display = "none";
        document.getElementById("div_change32").style.display = "none";
        document.getElementById("div_change33").style.display = "none";
        document.getElementById("div_change1").style.display = "none";
        document.getElementById("div_change2").style.display = "block";
        document.getElementById("div_change21").style.display = "block";

    } else {

    }

    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}
function OEMValueChange(val, e, target) {//自製
    debugger;

    // 取得需求類別框元素
    const chkAquaProd = document.getElementById("ext-24");//水產
    const chkPrepFood = document.getElementById("ext-25");//調理
    const chkprocessing = document.getElementById("ext-26");//自製
    const chkOEM = document.getElementById("ext-27");//代工
    //代工加工擇1
    if (val == "1" && chkprocessing.checked) {
        var checkOEMValueChangealert1 = valueText["checkOEMValueChangealert1Value"];
        chkOEM.checked = false; //1226
        alert(checkOEMValueChangealert1);
        return false;
    }
    //if (chkAquaProd.checked && val == "1" ) {//水產 代工 1226
    //    document.getElementById("div_change1").style.display = "block";
    //    document.getElementById("div_change2").style.display = "none";
    //    document.getElementById("div_change3").style.display = "none";
    //    document.getElementById("div_change21").style.display = "none";
    //    document.getElementById("div_change31").style.display = "none";
    //    document.getElementById("div_change32").style.display = "none";
    //    document.getElementById("div_change33").style.display = "none";
    //}
    //else if (chkPrepFood.checked && val == "1") {//調理 代工
    //    debugger;
    //    document.getElementById("div_change1").style.display = "none";
    //    document.getElementById("div_change2").style.display = "none";//1226
    //    document.getElementById("div_change3").style.display = "block";
    //    document.getElementById("div_change21").style.display = "none";//1226
    //    document.getElementById("div_change31").style.display = "block";
    //    document.getElementById("div_change32").style.display = "block";
    //    document.getElementById("div_change33").style.display = "block";
    //}
    if (chkAquaProd.checked && val == "1") {//水產 代工
       
        document.getElementById("div_change1").style.display = "block";//1227調整顯示藍色區塊(水產加工-需求資料)
        document.getElementById("div_change2").style.display = "none";
        document.getElementById("div_change3").style.display = "none";
        document.getElementById("div_change21").style.display = "none";
        document.getElementById("div_change31").style.display = "none";
        document.getElementById("div_change32").style.display = "none";
        document.getElementById("div_change33").style.display = "none";
        //// Get the element containing the Arrival Date
        //var arrivalDateElement = document.getElementById('dtpArrivalDate');

        //// Check if the element exists
        //if (arrivalDateElement) {
        //    // Get the original content of the Arrival Date element
        //    var originalContent = arrivalDateElement.innerHTML;

        //    // Add the span with the specified class and text before the original content
        //    arrivalDateElement.innerHTML = '<span class="font-red">*</span>' + originalContent;
        //}
        // //Get the element containing the text "原料到貨日"


        // 获取所有包含 "原料到貨日" 文字的元素
        var elements = document.querySelectorAll('.col-2.Title.bg-gray');

        // 遍历元素列表
        elements.forEach(function (element) {
            // 获取元素的文本内容
            var textContent = element.textContent || element.innerText;

            // 检查文本内容是否包含 "原料到貨日"
            if (textContent.includes('原料到貨日')) {
                // 创建新的 span 元素
                var spanElement = document.createElement('span');
                spanElement.className = 'font-red';
                spanElement.innerHTML = '*';

                // 在目标元素前面插入新的 span 元素
                element.insertBefore(spanElement, element.firstChild);

                // 如果需要在原文本后添加 *，可以使用以下行
                // element.innerHTML = '*' + element.innerHTML;

                // 输出修改后的结果
                console.log('修改后的元素:', element);
            }
        });





    }
    else if (chkPrepFood.checked && val == "1") {//調理 代工
        document.getElementById("div_change3").style.display = "block";
        document.getElementById("div_change31").style.display = "block";
        document.getElementById("div_change32").style.display = "block";
        document.getElementById("div_change33").style.display = "block";
        document.getElementById("div_change2").style.display = "none";
        document.getElementById("div_change21").style.display = "none";

    }
    else {
    }

    if (chkPrepFood.checked && val == "" && chkprocessing.checked) {//調理 + 代工val=空 檢查加工=1
        document.getElementById("div_change2").style.display = "block";
        document.getElementById("div_change21").style.display = "block";
        document.getElementById("div_change3").style.display = "none";
        document.getElementById("div_change31").style.display = "none";
        document.getElementById("div_change32").style.display = "none";
        document.getElementById("div_change33").style.display = "none";
    }
    else if (chkprocessing.checked == false && val == "") {//加工=空 代工=空
        document.getElementById("div_change2").style.display = "none";
        document.getElementById("div_change21").style.display = "none";
        document.getElementById("div_change3").style.display = "none";
        document.getElementById("div_change31").style.display = "none";
        document.getElementById("div_change32").style.display = "none";
        document.getElementById("div_change33").style.display = "none";
    }
    else {
    }

    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}
function OEMValueChangeApprove(val, e, target) {//自製
    debugger;

    // 取得需求類別框元素
    const chkAquaProd = document.getElementById("ext-24");//水產
    const chkPrepFood = document.getElementById("ext-25");//調理
    const chkprocessing = document.getElementById("ext-26");//自製
    const chkOEM = document.getElementById("ext-27");//代工
    
    if (chkAquaProd.checked && val == "1") {//水產 代工

        document.getElementById("div_change1").style.display = "block";//1227調整顯示藍色區塊(水產加工-需求資料)
        document.getElementById("div_change2").style.display = "none";
        document.getElementById("div_change3").style.display = "none";
        document.getElementById("div_change21").style.display = "none";
        document.getElementById("div_change31").style.display = "none";
        document.getElementById("div_change32").style.display = "none";
        document.getElementById("div_change33").style.display = "none";

        // 获取所有包含 "原料到貨日" 文字的元素
        var elements = document.querySelectorAll('.col-2.Title.bg-gray');

        // 遍历元素列表
        elements.forEach(function (element) {
            // 获取元素的文本内容
            var textContent = element.textContent || element.innerText;

            // 检查文本内容是否包含 "原料到貨日"
            if (textContent.includes('原料到貨日')) {
                // 创建新的 span 元素
                var spanElement = document.createElement('span');
                spanElement.className = 'font-red';
                spanElement.innerHTML = '*';

                // 在目标元素前面插入新的 span 元素
                element.insertBefore(spanElement, element.firstChild);

                // 如果需要在原文本后添加 *，可以使用以下行
                // element.innerHTML = '*' + element.innerHTML;

                // 输出修改后的结果
                console.log('修改后的元素:', element);
            }
        });
    }
    else if (chkPrepFood.checked && val == "1") {//調理 代工
        document.getElementById("div_change3").style.display = "block";
        document.getElementById("div_change31").style.display = "block";
        document.getElementById("div_change32").style.display = "block";
        document.getElementById("div_change33").style.display = "block";
        document.getElementById("div_change2").style.display = "none";
        document.getElementById("div_change21").style.display = "none";

    }
    else {
    }

    if (chkPrepFood.checked && val == "" && chkprocessing.checked) {//調理 + 代工val=空 檢查加工=1
        document.getElementById("div_change2").style.display = "block";
        document.getElementById("div_change21").style.display = "block";
        document.getElementById("div_change3").style.display = "none";
        document.getElementById("div_change31").style.display = "none";
        document.getElementById("div_change32").style.display = "none";
        document.getElementById("div_change33").style.display = "none";
    }
    else if (chkprocessing.checked == false && val == "") {//加工=空 代工=空
        document.getElementById("div_change2").style.display = "none";
        document.getElementById("div_change21").style.display = "none";
        document.getElementById("div_change3").style.display = "none";
        document.getElementById("div_change31").style.display = "none";
        document.getElementById("div_change32").style.display = "none";
        document.getElementById("div_change33").style.display = "none";
    }
    else {
    }

    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}

function processingValueChange(val, e, target) {//加工=>改自製
    debugger;

    
    // 获取复选框元素
    const chkAquaProd = document.getElementById("ext-24");//水產
    const chkPrepFood = document.getElementById("ext-25");//調理
    const chkprocessing = document.getElementById("ext-26");//自製
    const chkOEM = document.getElementById("ext-27");//代工
    //代工加工擇1
    if (val == "1" && chkOEM.checked) {
        var checkOEMValueChangealert1 = valueText["checkOEMValueChangealert1Value"];
        chkprocessing.checked = false;
        alert(checkOEMValueChangealert1);
        return false;
    }
    if (chkPrepFood.checked && val == "1") {//調理 加工
        document.getElementById("div_change3").style.display = "none";
        document.getElementById("div_change31").style.display = "none";
        document.getElementById("div_change32").style.display = "none";
        document.getElementById("div_change33").style.display = "none";
        document.getElementById("div_change1").style.display = "none";
        document.getElementById("div_change2").style.display = "block";
        document.getElementById("div_change21").style.display = "block";

        //document.getElementById("div_change1").style.display = "none";
        //document.getElementById("div_change2").style.display = "block";
        //document.getElementById("div_change21").style.display = "block";
        //document.getElementById("div_change3").style.display = "block";
        //document.getElementById("div_change31").style.display = "block";
        //document.getElementById("div_change32").style.display = "block";
        //document.getElementById("div_change33").style.display = "block";
    }
    else if (chkAquaProd.checked && val == "1") {//水產 加工(自製)
        debugger;
        document.getElementById("div_change1").style.display = "block";
        document.getElementById("div_change2").style.display = "none";
        document.getElementById("div_change3").style.display = "none";
        document.getElementById("div_change21").style.display = "none";
        document.getElementById("div_change31").style.display = "none";
        document.getElementById("div_change32").style.display = "none";
        document.getElementById("div_change33").style.display = "none";

        //移除原料到貨日前面星號
        // 获取所有包含 "原料到貨日" 文字的元素
        var elements = document.querySelectorAll('.col-2.Title.bg-gray');

        // 遍历元素列表
        elements.forEach(function (element) {
            // 获取元素的文本内容
            var textContent = element.textContent || element.innerText;

            // 检查文本内容是否包含 "原料到貨日"
            if (textContent.includes('原料到貨日')) {
                // 查找当前元素内的第一个子元素，即可能存在的 <span class="font-red">*</span>
                var spanElement = element.querySelector('span.font-red');

                // 如果找到了 <span class="font-red">*</span>，则移除
                if (spanElement) {
                    spanElement.remove();
                }

                // 输出修改后的结果
                console.log('修改后的元素:', element);
            }
        });


    }
    //else if (chkPrepFood.checked && val == "1") {//調理 加工
    //    document.getElementById("div_change3").style.display = "none";
    //    document.getElementById("div_change31").style.display = "none";
    //    document.getElementById("div_change32").style.display = "none";
    //    document.getElementById("div_change33").style.display = "none";
    //    document.getElementById("div_change1").style.display = "none";
    //    document.getElementById("div_change2").style.display = "block";
    //    document.getElementById("div_change21").style.display = "block";

    //}
    else {

    }

    //if (chkPrepFood.checked && val == "" && chkOEM.checked) {//調理 + 加工val=空 檢查代工=1
    //    document.getElementById("div_change2").style.display = "none";
    //    document.getElementById("div_change21").style.display = "none";
    //    document.getElementById("div_change3").style.display = "block";
    //    document.getElementById("div_change31").style.display = "block";
    //    document.getElementById("div_change32").style.display = "block";
    //    document.getElementById("div_change33").style.display = "block";
    //}
    //else if (chkAquaProd.checked && val == "" && chkOEM.checked) {//水產 加工val=空 檢查代工=1
    //    //全部隱藏 水產+代工 沒東西
    //    document.getElementById("div_change1").style.display = "none";
    //    document.getElementById("div_change2").style.display = "none";
    //    document.getElementById("div_change21").style.display = "none";
    //    document.getElementById("div_change3").style.display = "none";
    //    document.getElementById("div_change31").style.display = "none";
    //    document.getElementById("div_change32").style.display = "none";
    //    document.getElementById("div_change33").style.display = "none";
    //}
    //else if (val == "" && chkOEM.checked == false) {//加工=空 代工=空
    //    debugger;
    //    document.getElementById("div_change1").style.display = "none";
    //    document.getElementById("div_change2").style.display = "none";
    //    document.getElementById("div_change21").style.display = "none";
    //    document.getElementById("div_change3").style.display = "none";
    //    document.getElementById("div_change31").style.display = "none";
    //    document.getElementById("div_change32").style.display = "none";
    //    document.getElementById("div_change33").style.display = "none";
    //}
    //else {

    //}

    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}
function processingValueChangeApprove(val, e, target) {//加工=>改自製
    debugger;


    // 获取复选框元素
    const chkAquaProd = document.getElementById("ext-24");//水產
    const chkPrepFood = document.getElementById("ext-25");//調理
    const chkprocessing = document.getElementById("ext-26");//自製
    const chkOEM = document.getElementById("ext-27");//代工

    if (chkPrepFood.checked && val == "1") {//調理 加工
        document.getElementById("div_change3").style.display = "none";
        document.getElementById("div_change31").style.display = "none";
        document.getElementById("div_change32").style.display = "none";
        document.getElementById("div_change33").style.display = "none";
        document.getElementById("div_change1").style.display = "none";
        document.getElementById("div_change2").style.display = "block";
        document.getElementById("div_change21").style.display = "block";
    }
    else if (chkAquaProd.checked && val == "1") {//水產 加工(自製)
        debugger;
        document.getElementById("div_change1").style.display = "block";
        document.getElementById("div_change2").style.display = "none";
        document.getElementById("div_change3").style.display = "none";
        document.getElementById("div_change21").style.display = "none";
        document.getElementById("div_change31").style.display = "none";
        document.getElementById("div_change32").style.display = "none";
        document.getElementById("div_change33").style.display = "none";

        //移除原料到貨日前面星號
        // 获取所有包含 "原料到貨日" 文字的元素
        var elements = document.querySelectorAll('.col-2.Title.bg-gray');

        // 遍历元素列表
        elements.forEach(function (element) {
            // 获取元素的文本内容
            var textContent = element.textContent || element.innerText;

            // 检查文本内容是否包含 "原料到貨日"
            if (textContent.includes('原料到貨日')) {
                // 查找当前元素内的第一个子元素，即可能存在的 <span class="font-red">*</span>
                var spanElement = element.querySelector('span.font-red');

                // 如果找到了 <span class="font-red">*</span>，则移除
                if (spanElement) {
                    spanElement.remove();
                }

                // 输出修改后的结果
                console.log('修改后的元素:', element);
            }
        });


    }

    else {

    }

    //if (chkPrepFood.checked && val == "" && chkOEM.checked) {//調理 + 加工val=空 檢查代工=1
    //    document.getElementById("div_change2").style.display = "none";
    //    document.getElementById("div_change21").style.display = "none";
    //    document.getElementById("div_change3").style.display = "block";
    //    document.getElementById("div_change31").style.display = "block";
    //    document.getElementById("div_change32").style.display = "block";
    //    document.getElementById("div_change33").style.display = "block";
    //}
    //else if (chkAquaProd.checked && val == "" && chkOEM.checked) {//水產 加工val=空 檢查代工=1
    //    //全部隱藏 水產+代工 沒東西
    //    document.getElementById("div_change1").style.display = "none";
    //    document.getElementById("div_change2").style.display = "none";
    //    document.getElementById("div_change21").style.display = "none";
    //    document.getElementById("div_change3").style.display = "none";
    //    document.getElementById("div_change31").style.display = "none";
    //    document.getElementById("div_change32").style.display = "none";
    //    document.getElementById("div_change33").style.display = "none";
    //}
    //else if (val == "" && chkOEM.checked == false) {//加工=空 代工=空
    //    debugger;
    //    document.getElementById("div_change1").style.display = "none";
    //    document.getElementById("div_change2").style.display = "none";
    //    document.getElementById("div_change21").style.display = "none";
    //    document.getElementById("div_change3").style.display = "none";
    //    document.getElementById("div_change31").style.display = "none";
    //    document.getElementById("div_change32").style.display = "none";
    //    document.getElementById("div_change33").style.display = "none";
    //}
    //else {

    //}

    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}
function addD1Row() {
    debugger;
    var grid = agent.findGridFromTableName('', 'FRM216_D1');//取得BPM明細物件
    grid.appendBlock(0);//增加一行明細
}

function delD1Row(obj) {
    debugger;
    var grid = agent.findGridFromTableName('', 'FRM216_D1');//取得BPM明細物件
    var $btn = $(obj);//取得所按下的刪除按鈕物件
    var no = parseInt($btn.parent().parent().find('td').first().find('span').html());//取得XGridLineNo編號
    grid.deleteBlocks(no - 1, 1);//刪除該行資料列
}

function addD2Row() {
    debugger;
    var grid = agent.findGridFromTableName('', 'FRM216_D2');
    grid.appendBlock(0);
}

function delD2Row(obj) {
    debugger;
    var grid = agent.findGridFromTableName('', 'FRM216_D2');
    var $btn = $(obj);
    var no = parseInt($btn.parent().parent().find('td').first().find('span').html());
    grid.deleteBlocks(no - 1, 1);
}
function addD3Row() {
    debugger;
    var grid = agent.findGridFromTableName('', 'FRM216_D3');
    grid.appendBlock(0);
}

function delD3Row(obj) {
    debugger;
    var grid = agent.findGridFromTableName('', 'FRM216_D3');
    var $btn = $(obj);
    var no = parseInt($btn.parent().parent().find('td').first().find('span').html());
    grid.deleteBlocks(no - 1, 1);
}
function addD4Row() {
    debugger;
    var grid = agent.findGridFromTableName('', 'FRM216_D4');
    grid.appendBlock(0);
}

function delD4Row(obj) {
    debugger;
    var grid = agent.findGridFromTableName('', 'FRM216_D4');
    var $btn = $(obj);
    var no = parseInt($btn.parent().parent().find('td').first().find('span').html());
    grid.deleteBlocks(no - 1, 1);
}
function addD5Row() {
    debugger;
    var grid = agent.findGridFromTableName('', 'FRM216_D5');
    grid.appendBlock(0);
}

function delD5Row(obj) {
    debugger;
    var grid = agent.findGridFromTableName('', 'FRM216_D5');
    var $btn = $(obj);
    var no = parseInt($btn.parent().parent().find('td').first().find('span').html());
    grid.deleteBlocks(no - 1, 1);
}
function addD6Row() {
    debugger;
    var grid = agent.findGridFromTableName('', 'FRM216_D6');
    grid.appendBlock(0);
}

function delD6Row(obj) {
    debugger;
    var grid = agent.findGridFromTableName('', 'FRM216_D6');
    var $btn = $(obj);
    var no = parseInt($btn.parent().parent().find('td').first().find('span').html());
    grid.deleteBlocks(no - 1, 1);
}