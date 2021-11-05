/*
config:
storeZoneType
funcPanelXClass
securityResType
folderPerms
*/
Ext.define('YZSoft.src.zone.Tree', {
    extend: 'YZSoft.src.library.Tree',

    expandFolder: function (path) {
        var me = this,
            path = Ext.String.format('/{0}/{1}',me.getRootNode().get('text'),path);

        me.expandPath(path, {
            field: 'text',
            select: true
        });
    }
});
