
Ext.define('YZSoft.src.library.View', {
    extend: 'Ext.container.Container',
    layout: 'card',
    libPanel: null,
    store: null,
    folderid: -1,

    initComponent: function () {
        var me = this,
            libPanel = me.libPanel,
            viewType = libPanel.viewType || 'detail';

        me.views = {};
        me.views[viewType] = me.getView(viewType);
        me.items = [me.views[viewType]];

        me.callParent(arguments);

        me.dispatchEvents();

        me.on({
            childfolderdblclick: 'onChildFolderDblClick'
        });
    },

    dispatchEvents:function() {
        var me = this;

        me.on({
            itemdblclick(view, record, item, index, e, eOpts) {
                if (record.data.$$$isFolder)
                    me.fireEvent('childfolderdblclick', record);
                else
                    me.fireEvent('objectdblclick', record);
            },
            itemclick: function (view, record, item, index, e, eOpts) {
                if (record.data.$$$isFolder)
                    me.fireEvent('childfolderclick', record);
                else
                    me.fireEvent('objectclick', record);
            }
        });
    },

    getActiveView: function () {
        return this.getLayout().getActiveItem();
    },

    setActiveView: function (view) {
        return this.getLayout().setActiveItem(view);
    },

    relayEventsToActiveView: function (events) {
        var me = this;

        Ext.each(events, function (eventName) {
            me.on(eventName, function () {
                me.getActiveView().fireEventArgs(eventName, arguments);
            });
        });
    },

    getView: function (type) {
        var me = this,
            libPanel = me.libPanel,
            store = me.store,
            type = type || 'detail',
            createFn = Ext.String.format('create{0}View', Ext.String.capitalize(type)),
            view;

        view = me.views[type];
        if (!view) {
            view = libPanel[createFn].call(libPanel, {
                type: type,
                folderView: me,
                store: store
            });
            me.views[type] = view;

            me.relayEvents(view, [
                'itemdblclick',
                'itemclick'
            ]);
        }

        return view;
    },

    destroyView: function (view) {
        var me = this.
            type = view.view;

        delete me.views[type];
        activeView.destroy();
    },

    setViewType: function (type) {
        var me = this,
            activeView = me.getActiveView(),
            view;

        if (activeView.type == type)
            return;

        Ext.suspendLayouts();

        view = me.getView(type);
        me.add(view);
        me.setActiveView(view);
        if (activeView) {
            me.remove(activeView);
            delete me.views[activeView.type];
            activeView.destroy();
        }

        Ext.resumeLayouts(true);
    },

    onChildFolderDblClick: function (record) {
        var me = this,
            libPanel = me.libPanel,
            childfolderid = libPanel.getChildFolderId(me.folderid, record);

        me.openFolder(childfolderid, function () {
            me.fireEvent('clickopenfolder', childfolderid);
        });
    },

    openFolder: function (folderid, fn) {
        var me = this,
            store = me.store;

        if (me.folderid == folderid)
            return;

        me.fireEvent('beforeopenfolder', folderid);
        me.folderid = folderid;
        store.loadPage(1, {
            loadMask: false,
            params: {
                folderid: folderid
            },
            callback: function (records, operation, success) {
                if (success) {
                    fn && fn();
                }
            }
        });
    }
});