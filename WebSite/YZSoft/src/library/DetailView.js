
Ext.define('YZSoft.src.library.DetailView', {
    extend: 'Ext.grid.Panel',
    requires: [
        'YZSoft.src.library.table.DetailTable'
    ],
    viewType: 'yzdetailtable',
    libPanel: null,

    initComponent: function () {
        var me = this;

        me.callParent(arguments);
    }
});