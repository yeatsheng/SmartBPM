function applyDoTransaction(data) {

    TOPCO.tempData = data;

    if (!validation(data)) return false;

    TOPCO.showLoading();
    
}
function validation(data) {
    var msg = '';
    var frm036 = data['FormData']['FRM036'];

    

    if (msg != '') alert(msg);

    return msg == '';
}