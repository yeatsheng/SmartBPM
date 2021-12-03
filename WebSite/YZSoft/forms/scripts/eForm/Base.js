function triggerClick(index) {
    var targetOwnerCt = window.frameElement.containerPanel.ownerCt.ownerCt;
    targetOwnerCt.post(targetOwnerCt.toolbar.items.items[index].link);
}

function triggerClickByName(name) {
    var index = getToolBarItmeIndex(name);
    triggerClick(index);
}

function gotoInBox() {
    window.parent.location.href = "/TopcoWebCore/InBox";
}

function getToolBarItmeIndex(name) {
    var items = window.frameElement.containerPanel.ownerCt.ownerCt.toolbar.items.items;
    var length = items.length;
    for (var i = 0; i < length; i++) {
        if (items[i].text == name) return i;
    }
    return -1;
}
