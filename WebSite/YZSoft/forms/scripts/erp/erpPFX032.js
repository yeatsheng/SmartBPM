function getFormatDate(val, stre, el) {
    $(el).find('span').append(val.substring(0, 4) + "/" + val.substring(4, 6) + "/" + val.substring(6, 8));
    return false;
}
function addD2Row() {
    var grid = agent.findGridFromTableName('', 'ERPPFX032_D2');
    grid.appendBlock(0);
}

function delD2Row(obj) {
    var index = parseInt($(obj).parent().parent().find('td span').first().html());
    if (isNaN(index)) return;
    var grid = agent.findGridFromTableName('', 'ERPPFX032_D2');
    grid.deleteBlocks(index - 1, 1);
}

function delD2FirstRow() {
    var grid = agent.findGridFromTableName('', 'ERPPFX032_D2');
    grid.deleteBlocks(0, 1);
}
