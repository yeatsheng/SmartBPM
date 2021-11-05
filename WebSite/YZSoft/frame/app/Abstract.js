/*
應用基礎類
應用由左側導航功能表和右側功能模組組成
*/
Ext.define('YZSoft.frame.app.Abstract',{
    extend: 'Ext.container.Container',
    onToggleMenu: Ext.emptyFn,

    initComponent: function () {
        var me = this;

        me.callParent(arguments);

        me.on({
            single: true,
            order: 'after',
            boxready: function (to, from, opt) {
                me.on({
                    activate: function () {
                        me.moduleContainer.fireEvent('activate');
                    }
                });
            }
        });

        me.on({
            scope:me,
            togglemenu: 'onToggleMenu'
        });
    }
});