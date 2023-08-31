function tempDoTransaction(data) {
    TOPCO.tempData = data;

    sWeightChange();
    saveMBOItem(data);

    //if (!validation(data)) return false;

    var resultData = TOPCO.ajax('../../Handlers/eForm038.ashx?method=DoTransactionTempSave', data['FormData']);

    return true;
}
function applyDoTransaction(data) {
    TOPCO.tempData = data;

    sWeightChange();
    saveMBOItem(data);

    if (!validation(data)) return false;

    var resultData = TOPCO.ajax('../../Handlers/eForm038.ashx?method=DoTransaction', data['FormData']);
    TOPCO.setFormValue('FRM038', 'DestinationUserB', resultData.DestinationUserB);

    return true;
}
function approveDoTransaction(data) {
    TOPCO.tempData = data;
    let bpStation = $('#hfBPStation').val();
    if (bpStation == 'FINISH') {
        var resultData = TOPCO.ajax('../../Handlers/eForm038.ashx?method=DoTransaction', data['FormData']);
    }

    return true;
}

function validation(data) {
    let msg = '';
    let frm038 = data['FormData']['FRM038'];
    let frm038d1s = data['FormData']['FRM038_D1'];
    let faceARequire = $('#hfWTFace1').val();
    let faceBRequire = $('#hfWTFace2').val();
    let faceACount = $('#hidFaceACurrentIndex').val() - 1;

    for (var i = 0; i < frm038d1s.length; i++) {
        let frm038d1 = frm038d1s[i];
        let face = frm038d1['Face'];
        let faceText = face == 'A' ? CommonMsg["FaceA"] : CommonMsg["FaceB"];
        let seqIdx = face == 'A' ? i + 1 : i + 1 - faceACount;

        if (frm038d1['Obj_des'] == '' || frm038d1['Obj_des'].replace(/(^\s*)|(\s*$)/g, "").length == 0) {
            msg += faceText + CommonMsg["SeqTitle"] + seqIdx + CommonMsg["SeqUnit"] + validateMsg["txtObj_des_" + face] + '\r\n';
        }
        else if (frm038d1['Obj_des'].length > 400) {
            msg += faceText + CommonMsg["SeqTitle"] + seqIdx + CommonMsg["SeqUnit"] + validateMsg["checkLengthObj_des_" + face] + ',' + validateMsg["wordsCountLimit"] + '400\r\n';
        }

        if (frm038d1['KPI_no'] == undefined || frm038d1['KPI_no'] == '' || frm038d1['KPI_no'].replace(/(^\s*)|(\s*$)/g, "").length == 0) {
            msg += faceText + CommonMsg["SeqTitle"] + seqIdx + CommonMsg["SeqUnit"] + validateMsg["txtKPI_no"] + '\r\n';
        }

        if (frm038d1['KPI_des'] == '' || frm038d1['KPI_des'].replace(/(^\s*)|(\s*$)/g, "").length == 0) {
            msg += faceText + CommonMsg["SeqTitle"] + seqIdx + CommonMsg["SeqUnit"] + validateMsg["txtKPI_des_" + face] + '\r\n';
        }
        else if (frm038d1['KPI_des'].length > 400) {
            msg += faceText + CommonMsg["SeqTitle"] + seqIdx + CommonMsg["SeqUnit"] + validateMsg["checkLengthKPI_des_" + face] + ',' + validateMsg["wordsCountLimit"] + '400\r\n';
        }

        if (frm038d1['plan_memo'] == '' || frm038d1['plan_memo'].replace(/(^\s*)|(\s*$)/g, "").length == 0) {
            msg += faceText + CommonMsg["SeqTitle"] + seqIdx + CommonMsg["SeqUnit"] + validateMsg["txtplan_memo"] + '\r\n';
        }
        else if (frm038d1['plan_memo'].length > 2000) {
            msg += faceText + CommonMsg["SeqTitle"] + seqIdx + CommonMsg["SeqUnit"] + validateMsg["checkLengthplan_memo"] + ',' + validateMsg["wordsCountLimit"] + '2000\r\n';
        }

        if (frm038d1['s_weight'] == '' || frm038d1['s_weight'].replace(/(^\s*)|(\s*$)/g, "").length == 0) {
            msg += faceText + CommonMsg["SeqTitle"] + seqIdx + CommonMsg["SeqUnit"] + validateMsg["txts_weight"] + '\r\n';
        }
        if (frm038d1['standa_a'] == '' || frm038d1['standa_a'].replace(/(^\s*)|(\s*$)/g, "").length == 0) {
            msg += faceText + CommonMsg["SeqTitle"] + seqIdx + CommonMsg["SeqUnit"] + validateMsg["txtstanda_a"] + '\r\n';
        }
        else if (frm038d1['standa_a'].length > 200) {
            msg += faceText + CommonMsg["SeqTitle"] + seqIdx + CommonMsg["SeqUnit"] + validateMsg["checkLengthstanda_a"] + ',' + validateMsg["wordsCountLimit"] + '200\r\n';
        }

        if (frm038d1['standa_b'] == '' || frm038d1['standa_b'].replace(/(^\s*)|(\s*$)/g, "").length == 0) {
            msg += faceText + CommonMsg["SeqTitle"] + seqIdx + CommonMsg["SeqUnit"] + validateMsg["txtstanda_b"] + '\r\n';
        }
        else if (frm038d1['standa_b'].length > 200) {
            msg += faceText + CommonMsg["SeqTitle"] + seqIdx + CommonMsg["SeqUnit"] + validateMsg["checkLengthstanda_b"] + ',' + validateMsg["wordsCountLimit"] + '200\r\n';
        }

        if (frm038d1['standa_c'] == '' || frm038d1['standa_c'].replace(/(^\s*)|(\s*$)/g, "").length == 0) {
            msg += faceText + CommonMsg["SeqTitle"] + seqIdx + CommonMsg["SeqUnit"] + validateMsg["txtstanda_c"] + '\r\n';
        }
        else if (frm038d1['standa_c'].length > 200) {
            msg += faceText + CommonMsg["SeqTitle"] + seqIdx + CommonMsg["SeqUnit"] + validateMsg["checkLengthstanda_c"] + ',' + validateMsg["wordsCountLimit"] + '200\r\n';
        }
    }
    if ($('#tbWeight_FaceA').val() != faceARequire) {
        msg += validateMsg["txtweight_faceA"] + ' ' + faceARequire + '%\r\n';
    }
    if ($('#tbWeight_FaceB').val() != faceBRequire) {
        msg += validateMsg["txtweight_faceB"] + ' ' + faceBRequire + '%\r\n';
    }
    if (frm038['Future'] == '' || frm038['Future'].replace(/(^\s*)|(\s*$)/g, "").length == 0) {
        msg += validateMsg["txtfuture"] + '\r\n';
    }

    if (msg.length > 0) {
        alert(msg);
        return false;
    }

    return true;
}

function addMBOItem(face, defMBOs) {
    appendMBOItem($("#mboFace" + face + "Table"), face, defMBOs);
    saveMBOItem();
}

function appendMBOItem(selectedTable, face, defMBOs) {
    let index = $('#hidFace' + face + 'CurrentIndex').val();

    if (defMBOs != undefined) {
        selectedTable.append(getAppendMBOItemHtmlWithMBOData(face, index, defMBOs));
    } else {
        selectedTable.append(getAppendMBOItemHtml(face, index));
    }

    $('#hidFace' + face + 'CurrentIndex').val(parseInt(index) + 1);
}

function deleteMBOItem(face, itemSeq) {
    let index = $('#hidFace' + face + 'CurrentIndex').val();
    $('#mboFace' + face + 'Table #mboItem' + face + '_' + itemSeq).remove();
    $('#hidFace' + face + 'CurrentIndex').val(parseInt(index) - 1);
    refreshIndex($('#mboFace' + face + 'Table'), face);
    saveMBOItem();
    sWeightChange();
}

function refreshIndex(table, face) {
    for (var i = 0; i < table.find('div[name=MBOItem]').length; i++) {
        let newIdx = parseInt(i) + 1;
        table.find('div[name=MBOItem]').eq(i).attr('id', 'mboItem' + face + '_' + newIdx);
        table.find('div[name=MBOItem]').eq(i).find('td[name=docSeq]').html(newIdx);
        table.find('div[name=MBOItem]').eq(i).find('a[name=delMBO]').attr('onclick', 'deleteMBOItem("' + face + '","' + newIdx + '")');
    }
}

function getAppendMBOItemHtml(face, itemSeq) {
    var mboHtml = "";
    let ddlKPINo = '';
    let txtKPIdes = '';
    let colorClass = '';
    let objDesTitle = '';
    let kpiDesTitle = '';

    if (face == 'A') {
        let kpiOptions = TOPCO.ajax('../../Handlers/eForm038.ashx?method=GetKPIOptions&cocode=' + $('#hfCocode').val());
        ddlKPINo = '<select class="form-select" aria-label="Default select example" name="kpiNo" onchange="ddlKPINoChange(this);">';
        ddlKPINo += '<option value=""></option>';
        for (var i = 0; i < kpiOptions.length; i++) {
            ddlKPINo += '<option value="' + kpiOptions[i].KPI_NO + '">' + kpiOptions[i].KPI_DES + '</option>';
        }
        ddlKPINo += '</select>';
        txtKPIdes = '<textarea name="kpiDes" class="hidden" maxLength="400"></textarea>';
        colorClass = 'Lblue';
        objDesTitle = CommonMsg["titleObjDes_A"];
        kpiDesTitle = CommonMsg["titleKPIDes_A"];
    }
    else if (face == 'B') {
        ddlKPINo = '<select name="kpiNo" class="hidden"><option value="1"></option></select>'
        txtKPIdes = '<textarea rows="3" cols="20" name="kpiDes" maxLength="400"></textarea>';
        colorClass = 'Orange';
        objDesTitle = CommonMsg["titleObjDes_B"];
        kpiDesTitle = CommonMsg["titleKPIDes_B"];
    }

    mboHtml += '<div class="TBContent" name="MBOItem" id="mboItem' + face + '_' + itemSeq + '">';
    mboHtml += '     <table class="table table-bordered">';
    mboHtml += '          <thead>';
    mboHtml += '               <tr class="bg-min-' + colorClass + '">';
    mboHtml += '                   <th class="tg-0pky" style="width:5%;">' + CommonMsg["titleItem"] +'</th>';
    mboHtml += '                   <th class="tg-0pky">' + objDesTitle + '</th>';
    mboHtml += '                   <th class="tg-0pky">' + kpiDesTitle + '</th>';
    mboHtml += '                   <th class="tg-0pky" style="width:8%;">' + CommonMsg["titleSweight"] +'</th>';
    mboHtml += '                   <th class="tg-0pky" style="width:5%;">' + CommonMsg["titleStatus"] +'</td>';
    mboHtml += '               </tr>';
    mboHtml += '          </thead>';
    mboHtml += '          <tbody>';
    mboHtml += '               <tr>';
    mboHtml += '                    <td class="tg-0pky bg-' + colorClass + ' Tb-middle" rowspan="2" name="docSeq">' + itemSeq + '<span class="hidden" name="objType">0</span></td>';
    mboHtml += '                    <td class="tg-0pky"><textarea rows="3" cols="20" name="objDes" maxLength="400"></textarea></td>';
    mboHtml += '                    <td class="tg-0pky">' + ddlKPINo + txtKPIdes + '</td>';
    mboHtml += '                    <td class="tg-0pky Tb-middle" rowspan="2"><input class="TitleInput" name="sWeight" onkeyup="checkInt(this);sWeightChange();" />%</td>';
    mboHtml += '                    <td class="tg-0pky Tb-middle" rowspan="2"><a onclick="deleteMBOItem(' + "'" + face + "'" + ', ' + itemSeq + ')" name="delMBO" style="cursor: pointer;"><img src="../../style/eForm/icon/trash.gif" style="border-width: 0px;"></a></td>';
    mboHtml += '               </tr>';
    mboHtml += '               <tr>';
    mboHtml += '                    <td class="tg-0pky" colspan="2">';
    mboHtml += '                         <table class="table table-bordered">';
    mboHtml += '                         <tbody>';
    mboHtml += '                              <tr class="bg-' + colorClass + '">';
    mboHtml += '                                   <td class="tg-0pky tdPlanMemo">' + CommonMsg["titlePlanMemo"] + '</td>';
    mboHtml += '                                   <td class="tg-0pky" colspan="2">' + CommonMsg["titleKPI"] + '</td>';
    mboHtml += '                                   </tr>';
    mboHtml += '                              <tr>';
    mboHtml += '                              <td class="tg-0pky" rowspan="3"><textarea rows="6" cols="20" name="planMemo" maxLength="2000"></textarea></td>';
    mboHtml += '                              <td class="tg-0pky bg-min-gray Tb-middle" style="width:12%;">' + CommonMsg["titleStandaA"] + '(100)</td>';
    mboHtml += '                              <td class="tg-0pky" style="width:29%;"><textarea name="standaA" class="form-control BPMelementA" maxLength="200"></textarea></td>';
    mboHtml += '                              </tr>';
    mboHtml += '                              <tr>';
    mboHtml += '                              <td class="tg-0pky bg-min-gray Tb-middle">' + CommonMsg["titleStandaB"] + '(80)</td>';
    mboHtml += '                              <td class="tg-0pky" style="width:29%;"><textarea name="standaB" class="form-control BPMelementA" maxLength="200"></textarea></td>';
    mboHtml += '                              </tr>';
    mboHtml += '                              <tr>';
    mboHtml += '                              <td class="tg-0pky bg-min-gray Tb-middle">' + CommonMsg["titleStandaC"] + '(60)</td>';
    mboHtml += '                              <td class="tg-0pky" style="width:29%;"><textarea name="standaC" class="form-control BPMelementA" maxLength="200"></textarea></td>';
    mboHtml += '                              </tr>';
    mboHtml += '                         </tbody>';
    mboHtml += '                         </table>';
    mboHtml += '                    </td>';
    mboHtml += '               </tr>';
    mboHtml += '          </tbody>';
    mboHtml += '     </table>';
    mboHtml += '</div>';



    return mboHtml;
}
function getAppendMBOItemHtmlWithMBOData(face, itemSeq, mboItem) {
    var mboHtml = "";
    let delButton = mboItem.obj_type == '0' ? '<a onclick="deleteMBOItem(' + "'" + face + "'" + ', ' + itemSeq + ')" name="delMBO" style="cursor: pointer;"><img src="../../style/eForm/icon/trash.gif" style="border-width: 0px;"></a>' : '';
    let isReadonly = mboItem.obj_type == '0' ? '' : 'readonly';
    let ddlKPINo = '';
    let txtKPIdes = '';
    let colorClass = '';
    let objDesTitle = '';
    let kpiDesTitle = '';

    if (face == 'A') {
        let kpiOptions = TOPCO.ajax('../../Handlers/eForm038.ashx?method=GetKPIOptions&cocode=' + $('#hfCocode').val());
        ddlKPINo = '<select class="form-select" aria-label="Default select example" name="kpiNo" onchange="ddlKPINoChange(this);">';
        ddlKPINo += '<option value=""></option>';
        for (var i = 0; i < kpiOptions.length; i++) {
            ddlKPINo += '<option value="' + kpiOptions[i].KPI_NO + '" ' + (kpiOptions[i].KPI_NO == mboItem.KPI_no ? "selected" : "") + '>' + kpiOptions[i].KPI_DES + '</option>';
        }
        ddlKPINo += '</select>';
        txtKPIdes = '<textarea name="kpiDes" ' + (mboItem.KPI_no == '1' ? " " : "class=\"hidden\" maxLength=\"400\"") + isReadonly + '>' + (mboItem.KPI_des != null ? mboItem.KPI_des : "") + '</textarea>';
        colorClass = 'Lblue';
        objDesTitle = CommonMsg["titleObjDes_A"];
        kpiDesTitle = CommonMsg["titleKPIDes_A"];
    }
    else if (face == 'B') {
        ddlKPINo = '<select name="kpiNo" class="hidden"><option value="' + mboItem.KPI_no + '"></option></select>'
        txtKPIdes = '<textarea rows="3" cols="20" name="kpiDes"' + isReadonly + ' maxLength="400">' + (mboItem.KPI_des != null ? mboItem.KPI_des : "") + '</textarea>';
        colorClass = 'Orange';
        objDesTitle = CommonMsg["titleObjDes_B"];
        kpiDesTitle = CommonMsg["titleKPIDes_B"];
    }

    mboHtml += '<div class="TBContent" name="MBOItem" id="mboItem' + face + '_' + itemSeq + '">';
    mboHtml += '     <table class="table table-bordered">';
    mboHtml += '          <thead>';
    mboHtml += '               <tr class="bg-min-' + colorClass + '">';
    mboHtml += '                   <th class="tg-0pky" style="width:5%;">' + CommonMsg["titleItem"] +'</th>';
    mboHtml += '                   <th class="tg-0pky">' + objDesTitle + '</th>';
    mboHtml += '                   <th class="tg-0pky">' + kpiDesTitle + '</th>';
    mboHtml += '                   <th class="tg-0pky" style="width:8%;">' + CommonMsg["titleSweight"] +'</th>';
    mboHtml += '                   <th class="tg-0pky" style="width:5%;">' + CommonMsg["titleStatus"] +'</td>';
    mboHtml += '               </tr>';
    mboHtml += '          </thead>';
    mboHtml += '          <tbody>';
    mboHtml += '               <tr class="bg-white">';
    mboHtml += '                    <td class="tg-0pky bg-' + colorClass + ' Tb-middle" rowspan="2" name="docSeq">' + itemSeq + '<span class="hidden" name="objType">' + (mboItem.obj_type != null ? mboItem.obj_type : "") + '</span></td>';
    mboHtml += '                    <td class="tg-0pky"><textarea rows="3" cols="20" name="objDes" ' + isReadonly + '>' + (mboItem.Obj_des != null ? mboItem.Obj_des : "") + '</textarea></td>';
    mboHtml += '                    <td class="tg-0pky">' + ddlKPINo + txtKPIdes + '</td>';
    mboHtml += '                    <td class="tg-0pky Tb-middle" rowspan="2"><input class="TitleInput" name="sWeight" value="' + mboItem.s_weight + '" ' + isReadonly + ' onkeyup="checkInt(this);sWeightChange();" />%</td>';
    mboHtml += '                    <td class="tg-0pky Tb-middle" rowspan="2">' + delButton + '</td>';
    mboHtml += '               </tr>';
    mboHtml += '               <tr>';
    mboHtml += '                    <td class="tg-0pky" colspan="2">';
    mboHtml += '                         <table class="table table-bordered">';
    mboHtml += '                         <tbody>';
    mboHtml += '                              <tr class="bg-' + colorClass + '">';
    mboHtml += '                                   <td class="tg-0pky tdPlanMemo">' + CommonMsg["titlePlanMemo"] + '</td>';
    mboHtml += '                                   <td class="tg-0pky" colspan="2">' + CommonMsg["titleKPI"] + '</td>';
    mboHtml += '                              </tr>';
    mboHtml += '                              <tr>';
    mboHtml += '                              <td class="tg-0pky" rowspan="3"><textarea rows="6" cols="20" name="planMemo" maxLength="2000">' + (mboItem.plan_memo != null ? mboItem.plan_memo : "") + '</textarea></td>';
    mboHtml += '                              <td class="tg-0pky bg-min-gray Tb-middle" style="width:12%;">' + CommonMsg["titleStandaA"] + '(100)</td>';
    mboHtml += '                              <td class="tg-0pky" style="width:29%;"><textarea name="standaA" class="form-control BPMelementA" ' + isReadonly + ' maxLength="200">' + (mboItem.standa_a != null ? mboItem.standa_a : "") + '</textarea></td>';
    mboHtml += '                              </tr>';
    mboHtml += '                              <tr>';
    mboHtml += '                              <td class="tg-0pky bg-min-gray Tb-middle">' + CommonMsg["titleStandaB"] + '(80)</td>';
    mboHtml += '                              <td class="tg-0pky" style="width:29%;"><textarea name="standaB" class="form-control BPMelementA" ' + isReadonly + ' maxLength="200">' + (mboItem.standa_b != null ? mboItem.standa_b : "") + '</textarea></td>';
    mboHtml += '                              </tr>';
    mboHtml += '                              <tr>';
    mboHtml += '                              <td class="tg-0pky bg-min-gray Tb-middle">' + CommonMsg["titleStandaC"] + '(60)</td>';
    mboHtml += '                              <td class="tg-0pky" style="width:29%;"><textarea name="standaC" class="form-control BPMelementA" ' + isReadonly + ' maxLength="200">' + (mboItem.standa_c != null ? mboItem.standa_c : "") + '</textarea></td>';
    mboHtml += '                              </tr>';
    mboHtml += '                         </tbody>';
    mboHtml += '                         </table>';
    mboHtml += '                    </td>';
    mboHtml += '               </tr>';
    mboHtml += '          </tbody>';
    mboHtml += '     </table>';
    mboHtml += '</div>';

    return mboHtml;
}
function saveMBOItem(data) {
    let totalCount = $('div[name=MBOItem]').length;

    var grid = agent.findGridFromTableName('', 'FRM038_D1');//取得BPM明細物件
    var domCount = grid.getBlockCountDom();

    if (totalCount != domCount) {
        agent.findGridFromTableName('', 'FRM038_D1').clearBlocks();
        for (var i = 0; i <= parseInt(totalCount) - 1; i++) {
            grid.appendBlock(0);
        }
    }

    for (var i = 0; i < totalCount; i++) {
        let face = $('div[name=MBOItem]').eq(i).parent().eq(0).attr('id').replace('mboFace', '').replace('Table', '')
        let objDesc = $('div[name=MBOItem]').eq(i).find('textarea[name=objDes]').val();
        let kpiNo = $('div[name=MBOItem]').eq(i).find('select[name=kpiNo] :selected').val();
        let kpiDes = $('div[name=MBOItem]').eq(i).find('textarea[name=kpiDes]').val();
        let sWeight = $('div[name=MBOItem]').eq(i).find('input[name=sWeight]').val();
        let standaA = $('div[name=MBOItem]').eq(i).find('textarea[name=standaA]').val();
        let standaB = $('div[name=MBOItem]').eq(i).find('textarea[name=standaB]').val();
        let standaC = $('div[name=MBOItem]').eq(i).find('textarea[name=standaC]').val();
        let planMemo = $('div[name=MBOItem]').eq(i).find('textarea[name=planMemo]').val();
        let objType = $('div[name=MBOItem]').eq(i).find('span[name=objType]').html();
        let calType = objType == '1' ? 'Y' : 'N';

        //console.log('index=' + (i + 1) + ', face=' + face + ', objDesc=' + objDesc + ', kpiNo=' + kpiNo + ', kpiDes=' + kpiDes + ', sWeight=' + sWeight + ', planMemo=' + planMemo + ', standaA=' + standaA + ', standaB=' + standaB + ', standaC=' + standaC);
        if (kpiNo == "") {
            kpiNo = '1';
        }
        if (sWeight == "") {
            sWeight = '0';
        }

        agent.findGridFromTableName('', 'FRM038_D1').Blocks[i].Eles[1].setValue(face);
        agent.findGridFromTableName('', 'FRM038_D1').Blocks[i].Eles[2].setValue(objDesc);
        agent.findGridFromTableName('', 'FRM038_D1').Blocks[i].Eles[3].setValue(kpiNo);
        agent.findGridFromTableName('', 'FRM038_D1').Blocks[i].Eles[4].setValue(kpiDes);
        agent.findGridFromTableName('', 'FRM038_D1').Blocks[i].Eles[5].setValue(sWeight);
        agent.findGridFromTableName('', 'FRM038_D1').Blocks[i].Eles[6].setValue(standaA);
        agent.findGridFromTableName('', 'FRM038_D1').Blocks[i].Eles[7].setValue(standaB);
        agent.findGridFromTableName('', 'FRM038_D1').Blocks[i].Eles[8].setValue(standaC);
        agent.findGridFromTableName('', 'FRM038_D1').Blocks[i].Eles[9].setValue(planMemo);
        agent.findGridFromTableName('', 'FRM038_D1').Blocks[i].Eles[10].setValue(objType);
        agent.findGridFromTableName('', 'FRM038_D1').Blocks[i].Eles[11].setValue(calType);

        if (data != undefined) {
            data['FormData']['FRM038_D1'][i].Doc_seq = i + 1;
            data['FormData']['FRM038_D1'][i].Face = face;
            data['FormData']['FRM038_D1'][i].Obj_des = objDesc;
            data['FormData']['FRM038_D1'][i].KPI_no = kpiNo;
            data['FormData']['FRM038_D1'][i].KPI_des = kpiDes;
            data['FormData']['FRM038_D1'][i].s_weight = sWeight;
            data['FormData']['FRM038_D1'][i].standa_a = standaA;
            data['FormData']['FRM038_D1'][i].standa_b = standaB;
            data['FormData']['FRM038_D1'][i].standa_c = standaC;
            data['FormData']['FRM038_D1'][i].plan_memo = planMemo;
            data['FormData']['FRM038_D1'][i].obj_type = objType;
            data['FormData']['FRM038_D1'][i].cal_type = calType;
        }
    }
}

function getDefaultMBOItems(data) {
    var frm038 = data.FRM038;
    var resultData = TOPCO.ajax('../../Handlers/eForm038.ashx?method=GetDefaultMBO&cocode=' + frm038.Cocode + '&obj_year=' + frm038.Obj_year + '&obj_ver=' + frm038.Obj_ver + '&role_no=' + frm038.Role_no);

    for (var i = 0; i < resultData.length; i++) {
        addMBOItem(resultData[i].Face, resultData[i]);
    }
}

function ddlKPINoChange(kpiOption) {
    let kpiNo = kpiOption.selectedOptions[0].value;
    let kpiDes = kpiOption.selectedOptions[0].text;
    if (kpiNo == '1') {
        $(kpiOption).next().show()
        $(kpiOption).next().val('');
    } else {
        $(kpiOption).next().hide();
        $(kpiOption).next().val(kpiDes);
    }
}
function sWeightChange() {
    let tWeight = 0;
    let faces = ['A', 'B']
    for (var f = 0; f < faces.length; f++) {
        let face = faces[f]
        let sWeights = $("#mboFace" + face + "Table").find('input[name=sWeight]');
        let Weight = 0;
        for (var i = 0; i < sWeights.length; i++) {
            if ($(sWeights[i]).val() == '') {
                Weight += 0;
                tWeight += 0;
            }
            else {
                Weight += parseInt($(sWeights[i]).val());
                tWeight += parseInt($(sWeights[i]).val());
            }
        }
        if (!isNaN(Weight)) {
            $("#tbWeight_Face" + face).val(Weight);
        }
    }
    if (!isNaN(tWeight)) {
        $('#lblTweight').html(tWeight)
    }
}

function generateMBOItemsByTempData(data) {
    for (var i = 0; i < data.length; i++) {
        let frm038d1 = data[i];
        addMBOItem(frm038d1.Face, frm038d1);
    }
}
function checkInt(trigger) {
    var value = trigger.value;

    if (value != null) {
        value = value.replace(/[^\d\.]/g, "");
    }

    $(trigger).val(value)
}