
function DoTransaction(data) {
   
    TOPCO.tempData = data;
    
    if (!validation(data)) return false;

    TOPCO.showLoading();
    $.ajax({
        type: 'Post',
        url: '../../Handlers/eForm010.ashx?DateFormat=text&method=DoTransaction',
        async: false,
        data: JSON.stringify(data['FormData']),
        success: function (result) {
          
            try {
                
                var data = JSON.parse(result);

                if (data.success !== undefined && !data.success) {
                    alert(data.errorMessage);
                    doTransactionresult = false;
                    return;
                }
                if (data.BpStation == "") {
                    TOPCO.setFormValue('FRM010', 'DestinationUserD', data.DestinationUserD);
                    TOPCO.setFormValue('FRM010', 'DestinationUserB', data.DestinationUserB);
                   
                }
               
                
            } catch (e) {
                return false;
            }

            TOPCO.showLoading(false);
        },
        error: function (jqXHR, textStatus, errorThrown) {
            TOPCO.showLoading(false);
            return false;
        }
    });
    return true;
}
function validation(data) {

   
   // if (validateMsg === undefined) return true;

    var msg = '';
    

    return msg == '';
}



function SealTypeChange(val, e, target) {
    
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    debugger
    var coCode = YZSoft.LoginUser.CoCode;
      
    var DocumentTypelist = '';
    var GetDocumentTypeID = '';
   
    if (coCode != "" && coCode != undefined) {

        $.ajax({
            type: 'Get',
            url: '../../Handlers/eForm010.ashx?method=GetDocumentType&cocode=' + coCode + '&SealTypeid=' + val,
            async: false,
            success: function (result) {
                var data = JSON.parse(result);
                DocumentTypelist = data;
                return data.success;
            },
            error: function (jqXHR, textStatus, errorThrown) {
            }
        });

        GetDocumentTypeID = DocumentTypelist.split("§");

       
        var DocumentTypeSelect = document.querySelector("#ddlDocumentTypeId select");

        var option = document.createElement("option");
        // 清空現有的選項
        DocumentTypeSelect.innerHTML = "";
        $('#hidDocumentType input').val('');

        for (var i = 0; i < GetDocumentTypeID.length; i++) {

            var GetDocdetail = '';
            GetDocdetail = GetDocumentTypeID[i].split("Φ");

            var option = new Option(GetDocdetail[1], GetDocdetail[0]);
            DocumentTypeSelect.appendChild(option);

            if ($('#hidDocumentType input').val() == '') {

                $('#hidDocumentType input').val(GetDocdetail[1])
            }
            
        }
          
    }
    
    return true;
}

function DocumentTypeChange(val, e, target) {

    $(target).find('input').val($(target).parent().find('select option:selected').text());
    debugger
    return true;
}

function lblIsGroupProjecttran(val, e, target) {

    if (validateMsg === undefined) return true;

    var IsGroupProjectValueY = '';
    IsGroupProjectValueY = (validateMsg['IsGroupProjectValueY']);
    var IsGroupProjectValueN = '';
    IsGroupProjectValueN = (validateMsg['IsGroupProjectValueN']);


    if (val == '0') {

        $('#lblIsGroupProject').text(IsGroupProjectValueN)
    }
    if (val == '1') {

        $('#lblIsGroupProject').text(IsGroupProjectValueY)
    }
    
}








