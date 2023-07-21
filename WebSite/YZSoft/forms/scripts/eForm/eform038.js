function addD1Row(face) {
    var grid = agent.findGridFromTableName('', 'FRM038_D1');//取得BPM明細物件
    var length = agent.findGridFromTableName('', 'FRM038_D1').getBlockCountDom();//獲取當前明細表總行數

    //    grid.insertBlockAbove(0, 1);//在第一行前面添加一行
    //    $("div[id=lblExpfinishDateD]").eq(0).find('span').text(formatInputDate(new Date($('#dtpExpfinishDate input').val())));
    //    $("div[id=hidExpfinishDateD]").eq(0).find('input').val(formatInputDate(new Date($('#dtpExpfinishDate input').val())));
    //    $("div[id=lblExpfinishHourD]").eq(0).find('span').text($('#txtExpfinishHour input').val());
    //    if ($('#dtpActfinishDate input').val() != '') {
    //        $("div[id=lblActfinishDateD]").eq(0).find('span').text(formatInputDate(new Date($('#dtpActfinishDate input').val())));
    //        $("div[id=hidActfinishDateD]").eq(0).find('input').val(formatInputDate(new Date($('#dtpActfinishDate input').val())));
    //    }
    //    if ($('#dtpDeliveryDate input').val() != '') {
    //        $("div[id=lblDeliveryDateD]").eq(0).find('span').text(formatInputDate(new Date($('#dtpDeliveryDate input').val())));
    //        $("div[id=hidDeliveryDateD]").eq(0).find('input').val(formatInputDate(new Date($('#dtpDeliveryDate input').val())));
    //    }

    //    var $uctUpdateList_hidData = $("div[id=uctUpdateList_hidData]").eq(0).find('textarea');
    //    $uctUpdateList_hidData.val($('#txtUpdateList textarea').val());
    //    XFormOnChange(document.getElementById('uctUpdateList_hidData'));

    //    $("div[id=lblExpfinishDateD]").eq(0).find('span').addClass('text-primary');
    //    $("div[id=lblExpfinishHourD]").eq(0).find('span').addClass('text-primary');
    //    $("div[id=lblActfinishDateD]").eq(0).find('span').addClass('text-primary');
    //    $("div[id=lblDeliveryDateD]").eq(0).find('span').addClass('text-primary');
    //    $("div[id=lblUpdateList]").eq(0).find('span').addClass('text-primary');
    //    $("div[id=uctUpdateList_lblData]").eq(0).addClass('text-primary');
    //    $("div[id=lblXDateTime]").eq(0).find('span').text(today);
    //    $("div[id=hidXDateTime]").eq(0).find('input').val(today);
    //    $("div[id=hidDocSeq]").eq(0).find('input').val($('#hidDataTid').val() + '_' + length);
    //    for (var i = 1; i < grid.Blocks.length; i++) {
    //        $("div[id=lblExpfinishDateD]").eq(i).find('span').removeClass('text-primary');
    //        $("div[id=lblExpfinishHourD]").eq(i).find('span').removeClass('text-primary');
    //        $("div[id=lblActfinishDateD]").eq(i).find('span').removeClass('text-primary');
    //        $("div[id=lblDeliveryDateD]").eq(i).find('span').removeClass('text-primary');
    //        $("div[id=lblUpdateList]").eq(i).find('span').removeClass('text-primary');
    //        $("div[id=uctUpdateList_lblData]").eq(i).removeClass('text-primary');
    //    }
    //    //$('#dtpExpfinishDate input').val('');
    //    //$('#txtExpfinishHour input').val('');
    //    //$('#dtpActfinishDate input').val('');
    //    //$('#dtpDeliveryDate input').val('');
    //    $('#txtUpdateList textarea').val('');

    //    PostSave(this, false);
    //}
}

function addMBOItem(face, defMBOs) {
    appendMBOItem($("#mboFace" + face + "Table"), face, defMBOs);
}

function appendMBOItem(selectedTable, face, defMBOs) {
    if (face == 'A') {
        let indexA = $('#hidFaceACurrentIndex').val();

        if (defMBOs != undefined) {
            selectedTable.append(getDefaultAppendMBOItemFaceAHtml(indexA, defMBOs));
        } else {
            selectedTable.append(getAppendMBOItemFaceAHtml(indexA));
        }

        $('#hidFaceACurrentIndex').val(parseInt(indexA) + 1);
    }
    else if (face == 'B') {
        let indexB = $('#hidFaceBCurrentIndex').val();
        if (defMBOs != undefined) {
            selectedTable.append(getDefaultAppendMBOItemFaceBHtml(indexB, defMBOs));
        } else {
            selectedTable.append(getAppendMBOItemFaceBHtml(indexB));
        }
        $('#hidFaceBCurrentIndex').val(parseInt(indexB) + 1);
    }
}

function deleteMBOItem(face, itemSeq) {
    if (face == 'A') {
        let indexA = $('#hidFaceACurrentIndex').val();
        $("#mboFaceATable #mboItemA_" + itemSeq).remove();
        $('#hidFaceACurrentIndex').val(parseInt(indexA) - 1);
        refreshIndex($("#mboFaceATable"), 'A');

    }
    else if (face == 'B') {
        let indexB = $('#hidFaceBCurrentIndex').val();
        $("#mboFaceATable #mboItemB_" + itemSeq).remove();
        $('#hidFaceBCurrentIndex').val(parseInt(indexB) - 1);
        refreshIndex($("#mboFaceBTable"), 'B');
    }
}

function refreshIndex(table, face) {
    for (var i = 0; i < table.find('div[name=MBOItem]').length; i++) {
        let newIdx = parseInt(i) + 1;
        table.find('div[name=MBOItem]').eq(i).attr('id', 'mboItem' + face + '_' + newIdx);
        table.find('div[name=MBOItem]').eq(i).find('div[name=docSeq]').html(newIdx);
        table.find('div[name=MBOItem]').eq(i).find('a[name=delMBO]').attr('onclick', 'deleteMBOItem("' + face + '","' + newIdx + '")');
    }
}

function getAppendMBOItemFaceAHtml(itemSeq) {
    var mboHtml = "";
    let kpiOptions = TOPCO.ajax('../../Handlers/eForm038.ashx?method=GetKPIOptions&cocode=' + $('#hfCocode').val());
    let ddlKPINo = '<select name="kpiNo" onchange="ddlKPINoChange(this);">';
    ddlKPINo += '<option value=""></option>';
    for (var i = 0; i < kpiOptions.length; i++) {
        ddlKPINo += '<option value="' + kpiOptions[i].KPI_NO + '">' + kpiOptions[i].KPI_DES + '</option>';
    }
    ddlKPINo += '</select>';

    mboHtml += '<div class="row TBborder" name="MBOItem" id="mboItemA_' + itemSeq + '">';
    mboHtml += '        <div class="col-1" name="docSeq">' + itemSeq + '</div>';
    mboHtml += '        <div class="col-11">';
    mboHtml += '            <div class="row">';
    mboHtml += '                <div class="col-5"><textarea name="objDes"></textarea></div>';
    mboHtml += '                <div class="col-5">' + ddlKPINo + '<textarea name="kpiDes" class="hidden"></textarea></div>';
    mboHtml += '                <div class="col-1"><input name="sWeight" style="width:50px" onkeyup="sWeightChange(' + "'A'" + ');" /></div>';
    mboHtml += '                <div class="col-1"><a href="#" name="delMBO" onclick="deleteMBOItem(' + "'A'" + ', ' + itemSeq + ')">✗</a></div>';
    mboHtml += '            </div>';
    mboHtml += '            <div class="row">';
    mboHtml += '                <div class="col-5"><span>行動計畫</span></div>';
    mboHtml += '                <div class="col-5"><span>評量標準</span></div>';
    mboHtml += '                <div class="col-1"></div>';
    mboHtml += '                <div class="col-1"></div>';
    mboHtml += '            </div>';
    mboHtml += '            <div class="row">';
    mboHtml += '                <div class="col-5"><textarea name="planMemo"></textarea></div>';
    mboHtml += '                <div class="col-5">';
    mboHtml += '                    <div class="row">';
    mboHtml += '                        <div class="col-6">挑戰(100)</div>';
    mboHtml += '                        <div class="col-6"><input name="standaA"/></div>';
    mboHtml += '                    </div>';
    mboHtml += '                    <div class="row">';
    mboHtml += '                        <div class="col-6">達成(80)</div>';
    mboHtml += '                        <div class="col-6"><input name="standaB" /></div>';
    mboHtml += '                    </div>';
    mboHtml += '                    <div class="row">';
    mboHtml += '                        <div class="col-6">切腹(60)</div>';
    mboHtml += '                        <div class="col-6"><input name="standaC" /></div>';
    mboHtml += '                    </div>';
    mboHtml += '                </div>';
    mboHtml += '                <div class="col-1"></div>';
    mboHtml += '                <div class="col-1"></div>';
    mboHtml += '            </div>';
    mboHtml += '        </div>';
    mboHtml += '</div>';

    return mboHtml;
}
function getAppendMBOItemFaceBHtml(itemSeq) {
    var mboHtml = "";

    mboHtml += '<div class="row TBborder" name="MBOItem" id="mboItemB_' + itemSeq + '">';
    mboHtml += '        <div class="col-1" name="docSeq">' + itemSeq + '</div>';
    mboHtml += '        <div class="col-11">';
    mboHtml += '            <div class="row">';
    mboHtml += '                <div class="col-5"><textarea name="objDes"></textarea></div>';
    mboHtml += '                <div class="col-5"><textarea name="kpiDes"></textarea></div>';
    mboHtml += '                <div class="col-1"><input name="sWeight" style="width:50px" onkeyup="sWeightChange("A");" /></div>';
    mboHtml += '                <div class="col-1"><a href="#" name="delMBO" onclick="deleteMBOItem(' + "'B'" + ', ' + itemSeq + ')">✗</a></div>';
    mboHtml += '            </div>';
    mboHtml += '            <div class="row">';
    mboHtml += '                <div class="col-5"><span>行動計畫</span></div>';
    mboHtml += '                <div class="col-5"><span>評量標準</span></div>';
    mboHtml += '                <div class="col-1"></div>';
    mboHtml += '                <div class="col-1"></div>';
    mboHtml += '            </div>';
    mboHtml += '            <div class="row">';
    mboHtml += '                <div class="col-5"><textarea name="planMemo"></textarea></div>';
    mboHtml += '                <div class="col-5">';
    mboHtml += '                    <div class="row">';
    mboHtml += '                        <div class="col-6">挑戰(100)</div>';
    mboHtml += '                        <div class="col-6"><input name="standaA"/></div>';
    mboHtml += '                    </div>';
    mboHtml += '                    <div class="row">';
    mboHtml += '                        <div class="col-6">達成(80)</div>';
    mboHtml += '                        <div class="col-6"><input name="standaB" /></div>';
    mboHtml += '                    </div>';
    mboHtml += '                    <div class="row">';
    mboHtml += '                        <div class="col-6">切腹(60)</div>';
    mboHtml += '                        <div class="col-6"><input name="standaC" /></div>';
    mboHtml += '                    </div>';
    mboHtml += '                </div>';
    mboHtml += '                <div class="col-1"></div>';
    mboHtml += '                <div class="col-1"></div>';
    mboHtml += '            </div>';
    mboHtml += '        </div>';
    mboHtml += '</div>';

    return mboHtml;
}
function saveMBOItem() {
    let totalCount = $('div[name=MBOItem]').length;
    for (var i = 0; i < totalCount; i++) {
        let face = $('div[name=MBOItem]').eq(i).parent().eq(0).attr('id').replace('mboFace', '').replace('Table', '')
        let objDesc = $('div[name=MBOItem]').eq(i).find('textarea[name=objDes]').val();
        let kpiNo = $('div[name=MBOItem]').eq(i).find('select[name=kpiNo] :selected').val();
        let kpiDes = $('div[name=MBOItem]').eq(i).find('textarea[name=kpiDes]').val();
        let sWeight = $('div[name=MBOItem]').eq(i).find('input[name=sWeight]').val();
        let planMemo = $('div[name=MBOItem]').eq(i).find('textarea[name=planMemo]').val();
        let standaA = $('div[name=MBOItem]').eq(i).find('input[name=standaA]').val();
        let standaB = $('div[name=MBOItem]').eq(i).find('input[name=standaB]').val();
        let standaC = $('div[name=MBOItem]').eq(i).find('input[name=standaC]').val();

        console.log('index=' + (i + 1) + ', face=' + face + ', objDesc=' + objDesc + ', kpiNo=' + kpiNo + ', kpiDes=' + kpiDes + ', sWeight=' + sWeight + ', planMemo=' + planMemo + ', standaA=' + standaA + ', standaB=' + standaB + ', standaC=' + standaC);
    }
}

function getDefaultMBOItems(data) {
    var frm038 = data.FRM038;
    var resultData = TOPCO.ajax('../../Handlers/eForm038.ashx?method=GetDefaultMBO&cocode=' + frm038.Cocode + '&obj_year=' + frm038.Obj_year + '&obj_ver=' + frm038.Obj_ver + '&role_no=' + frm038.Role_no);

    for (var i = 0; i < resultData.length; i++) {
        addMBOItem(resultData[i].FACE, resultData[i]);
    }
}

function getDefaultAppendMBOItemFaceAHtml(itemSeq, mboItem) {
    var mboHtml = "";

    mboHtml += '<div class="row TBborder" name="MBOItem" id="mboItemA_' + itemSeq + '">';
    mboHtml += '        <div class="col-1" name="docSeq">' + itemSeq + '</div>';
    mboHtml += '        <div class="col-11">';
    mboHtml += '            <div class="row">';
    mboHtml += '                <div class="col-5"><textarea name="objDes" readonly>' + mboItem.OBJ_DES + '</textarea></div>';
    mboHtml += '                <div class="col-5"><textarea name="kpiDes" readonly>' + mboItem.KPI_DES + '</textarea></div>';
    mboHtml += '                <div class="col-5"><select name="kpiNo" class="hidden"><option value="' + mboItem.KPI_NO + '"></option></select><textarea name="kpiDes" readonly>' + mboItem.KPI_DES + '</textarea></div>';    mboHtml += '                <div class="col-1"></div>';
    mboHtml += '            </div>';
    mboHtml += '            <div class="row">';
    mboHtml += '                <div class="col-5"><span>行動計畫</span></div>';
    mboHtml += '                <div class="col-5"><span>評量標準</span></div>';
    mboHtml += '                <div class="col-1"></div>';
    mboHtml += '                <div class="col-1"></div>';
    mboHtml += '            </div>';
    mboHtml += '            <div class="row">';
    mboHtml += '                <div class="col-5"><textarea name="planMemo"></textarea></div>';
    mboHtml += '                <div class="col-5">';
    mboHtml += '                    <div class="row">';
    mboHtml += '                        <div class="col-6">挑戰(100)</div>';
    mboHtml += '                        <div class="col-6"><input name="standaA" value="' + mboItem.STANDA_A + '" readonly /></div>';
    mboHtml += '                    </div>';
    mboHtml += '                    <div class="row">';
    mboHtml += '                        <div class="col-6">達成(80)</div>';
    mboHtml += '                        <div class="col-6"><input name="standaB" value="' + mboItem.STANDA_B + '" readonly /></div>';
    mboHtml += '                    </div>';
    mboHtml += '                    <div class="row">';
    mboHtml += '                        <div class="col-6">切腹(60)</div>';
    mboHtml += '                        <div class="col-6"><input name="standaC" value="' + mboItem.STANDA_C + '" readonly /></div>';
    mboHtml += '                    </div>';
    mboHtml += '                </div>';
    mboHtml += '                <div class="col-1"></div>';
    mboHtml += '                <div class="col-1"></div>';
    mboHtml += '            </div>';
    mboHtml += '        </div>';
    mboHtml += '</div>';

    return mboHtml;
}
function getDefaultAppendMBOItemFaceBHtml(itemSeq, mboItem) {
    var mboHtml = "";

    mboHtml += '<div class="row TBborder" name="MBOItem" id="mboItemA_' + itemSeq + '">';
    mboHtml += '        <div class="col-1" name="docSeq">' + itemSeq + '</div>';
    mboHtml += '        <div class="col-11">';
    mboHtml += '            <div class="row">';
    mboHtml += '                <div class="col-5"><textarea name="objDes" readonly>' + mboItem.OBJ_DES + '</textarea></div>';
    mboHtml += '                <div class="col-5"><select name="kpiNo" class="hidden"><option value="' + mboItem.KPI_NO + '"></option></select><textarea name="kpiDes" readonly>' + mboItem.KPI_DES + '</textarea></div>';
    mboHtml += '                <div class="col-1"><input name="sWeight" style="width:50px" value="' + mboItem.S_WEIGHT + '" readonly /></div>';
    mboHtml += '                <div class="col-1"></div>';
    mboHtml += '            </div>';
    mboHtml += '            <div class="row">';
    mboHtml += '                <div class="col-5"><span>行動計畫</span></div>';
    mboHtml += '                <div class="col-5"><span>評量標準</span></div>';
    mboHtml += '                <div class="col-1"></div>';
    mboHtml += '                <div class="col-1"></div>';
    mboHtml += '            </div>';
    mboHtml += '            <div class="row">';
    mboHtml += '                <div class="col-5"><textarea name="planMemo"></textarea></div>';
    mboHtml += '                <div class="col-5">';
    mboHtml += '                    <div class="row">';
    mboHtml += '                        <div class="col-6">挑戰(100)</div>';
    mboHtml += '                        <div class="col-6"><input name="standaA" value="' + mboItem.STANDA_A + '" readonly /></div>';
    mboHtml += '                    </div>';
    mboHtml += '                    <div class="row">';
    mboHtml += '                        <div class="col-6">達成(80)</div>';
    mboHtml += '                        <div class="col-6"><input name="standaB" value="' + mboItem.STANDA_B + '" readonly /></div>';
    mboHtml += '                    </div>';
    mboHtml += '                    <div class="row">';
    mboHtml += '                        <div class="col-6">切腹(60)</div>';
    mboHtml += '                        <div class="col-6"><input name="standaC" value="' + mboItem.STANDA_C + '" readonly /></div>';
    mboHtml += '                    </div>';
    mboHtml += '                </div>';
    mboHtml += '                <div class="col-1"></div>';
    mboHtml += '                <div class="col-1"></div>';
    mboHtml += '            </div>';
    mboHtml += '        </div>';
    mboHtml += '</div>';

    return mboHtml;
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
function sWeightChange(face) {
    debugger;
    let sWeights = $("#mboFace" + face + "Table").find('input[name=sWeight]');
    let tWeight = 0;
    for (var i = 0; i < sWeights.length; i++) {
        tWeight += parseInt($(sWeights[i]).val());
    }
}