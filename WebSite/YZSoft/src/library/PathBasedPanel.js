
Ext.define('YZSoft.src.library.PathBasedPanel', {
    extend: 'YZSoft.src.library.Panel',

    initComponent: function () {
        var me = this;

        me.callParent(arguments);

        me.on({
            scope: me,
            treefolderrenamed: 'onTreeFolderRenamed'
        });
    },

    getFolderId: function (record) {
        return record.isRoot() ? null : record.getId()
    },

    getChildFolderId: function (parentfolderid, viewRecord) {
        var rv = [];

        if (parentfolderid)
            rv.push(parentfolderid);

        rv.push(viewRecord.getId());

        return rv.join('/');
    },

    getFolderPath: function (folderid, fn) {
        fn && fn(folderid);
    },

    updateTreeRecordPath: function (rec, newname) {
        var me = this,
            path = me.getTreeRecordPath(rec);

        rec.set('id', path);
        rec.set('rsid', rec.data.rsid.substring(0, rec.data.rsid.indexOf('://') + 3) + path);

        Ext.Array.each(rec.childNodes, function (rec) {
            me.updateTreeRecordPath(rec);
        });
    },

    onTreeFolderRenamed: function (folderid, newname) {
        var me = this,
            rec;

        if (me.treeStore) {
            rec = me.treeStore.getNodeById(folderid);
            if (rec)
                me.updateTreeRecordPath(rec);
        }
    }
});