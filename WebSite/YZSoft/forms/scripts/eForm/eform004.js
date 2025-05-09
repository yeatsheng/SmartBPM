function applyDoTransaction(data) {

    TOPCO.tempData = data;

    if (!validation(data)) return false;

    

    return true;
}
function validation(data) {
    var msg = '';
    

    if (msg != '') alert(msg);

    return msg == '';
}