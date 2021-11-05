/*
config
*/
Ext.define('YZSoft.connections.AdminPanel', {
    extend: 'YZSoft.src.zone.Panel',
    requires: [
        'YZSoft.bpm.src.model.ConnectionInfo'
    ],
    serviceUrl: YZSoft.$url('YZSoft.Services.REST/Connections/Admin.ashx'),
    defaultView: 'icon',
    folderSecurityResType: 'ConnectionFolder',
    folderPerms: [{
        PermName: 'Read',
        PermType: 'Module',
        PermDisplayName: RS.$('All_Perm_Read')
    }, {
        PermName: 'Write',
        PermType: 'Module',
        PermDisplayName: RS.$('All_Perm_Write')
    }],

    constructor: function (config) {
        var me = this,
            cfg;

        me.viewStore = me.createViewStore({
            model: 'YZSoft.bpm.src.model.ConnectionInfo'
        });

        me.treeStore = me.createTreeStore({
        });

        me.tree = me.createTree({
            root: {
                text: RS.$('All_ExtServerLib'),
                expanded: false,
                rsid: YZSoft.WellKnownRSID.ExtServerRoot
            }
        });

        me.btnCollapseTree = me.createCollapseTreeButton();
        me.btnRefreshTree = me.createRefreshTreeButton();

        me.treePanel = me.createTreePanel({
            tbar: {
                cls: 'yz-tbar-navigator',
                items: [me.btnCollapseTree, '->', me.btnRefreshTree]
            },
            items:[me.tree]
        });

        me.view = me.createView();
        me.crumb = me.createCrumb();

        me.btnDetailView1 = Ext.create('Ext.button.Button', {
            iconCls: 'yz-glyph yz-glyph-e61d',
            handler: function () {
                me.view.setViewType('detail');
            }
        });

        me.navBar = Ext.create('Ext.container.Container', {
            region: 'north',
            margin: '3 20 3 0',
            layout: {
                type: 'hbox',
                align: 'middle'
            },
            items: [me.crumb, { xtype: 'tbfill' }]
        });

        addServerItems = [{
            iconCls: 'yz-glyph yz-glyph-e622',
            text: 'SQLServer',
            handler: function (item) {
                me.addNewConnection('SQLServer');
            }
        }, {
            iconCls: 'yz-glyph yz-glyph-e620',
            text: 'WebService',
            handler: function (item) {
                me.addNewConnection('WebService');
            }
        }];

        me.btnNew = Ext.create('Ext.button.Button', {
            iconCls: 'yz-glyph yz-glyph-e61d',
            text: RS.$('All_Add'),
            disabled: true,
            menu: {
                items: addServerItems
            }
        });

        me.btnEdit = Ext.create('YZSoft.src.button.Button', {
            iconCls: 'yz-glyph yz-glyph-edit',
            text: RS.$('All_Edit'),
            //sm: me.grid.getSelectionModel(),
            //updateStatus: function () {
            //    this.setDisabled(!YZSoft.UIHelper.IsOptEnable(null, me.grid, '', 1, 1));
            //},
            handler: function () {
                var recs = me.view.getActiveView().getSelectionModel().getSelection();
                if (recs.length == 1) {
                    me.edit(recs[0]);
                }
            }
        });

        me.btnDelete = Ext.create('YZSoft.src.button.Button', {
            iconCls: 'yz-glyph yz-glyph-delete',
            text: RS.$('All_Delete'),
            //sm: me.grid.getSelectionModel(),
            //updateStatus: function () {
            //    this.setDisabled(!YZSoft.UIHelper.IsOptEnable(me, me.grid, 'Write', 1, -1));
            //},
            handler: function () {
                me.deleteViewSelection('name');
            }
        });

        me.btnRefresh = Ext.create('Ext.button.Button', {
            iconCls: 'yz-glyph yz-glyph-refresh',
            text: RS.$('All_Refresh'),
            handler: function () {
                me.viewStore.reload({
                    loadMask: true
                });
            }
        });


        me.btnDetailView = Ext.create('Ext.button.Button', {
            iconCls: 'yz-glyph yz-glyph-e61d',
            handler: function () {
                me.view.setViewType('detail');
            }
        });

        me.btnIconView = Ext.create('Ext.button.Button', {
            iconCls: 'yz-glyph yz-glyph-e61d',
            handler: function () {
                me.view.setViewType('icon');
            }
        });

        cfg = {
            layout: 'border',
            tbar: {
                cls: 'yz-tbar-module',
                items: [me.btnNew, me.btnEdit, me.btnDelete, '|', me.btnRefresh, '->', me.btnDetailView, me.btnIconView]
            },
            items: [me.treePanel, me.navBar, me.view]
        };

        Ext.apply(cfg, config);
        me.callParent([cfg]);
    },

    createDetailView: function (config) {
        var me = this;

        return Ext.create('YZSoft.src.library.DetailView', Ext.apply({
            selModel: {
                mode: 'MULTI'
            },
            viewConfig: {
                markDirty: false,
                stripeRows: true
            },
            columns: {
                defaults: {
                },
                items: [
                    { xtype: 'rownumberer' },
                    { text: RS.$('All_Name'), dataIndex: 'name', width: 200, editor: { xtype: 'textfield' }, formatter: 'text', folder:true },
                    { text: RS.$('All_Type'), dataIndex: 'type', flex: 1, scope: me, renderer: me.renderType }
                ]
            },
            listeners: {
                //itemdblclick: function (view, record, item, index, e, eOpts) {
                //    me.edit(record);
                //},
                itemcontextmenu: function (view, record, item, index, e) {
                    e.stopEvent();

                    var grid = view.grid;
                    var menu = Ext.create('Ext.menu.Menu', {
                        margin: '0 0 10 0',
                        items: [{
                            iconCls: 'yz-glyph yz-glyph-e61d',
                            text: RS.$('All_Add'),
                            disabled: !me.perm.Write,
                            menu: {
                                items: addServerItems
                            }
                        }, {
                            iconCls: 'yz-glyph yz-glyph-edit',
                            text: RS.$('All_Edit'),
                            disabled: !YZSoft.UIHelper.IsOptEnable(me, grid, '', 1, 1),
                            handler: function () {
                                me.edit(record);
                            }
                        }, '-', {
                            iconCls: 'yz-glyph yz-glyph-clone',
                            text: RS.$('All_Clone'),
                            disabled: !YZSoft.UIHelper.IsOptEnable(me, grid, 'Write', 1, -1),
                            handler: function () {
                                me.cloneSelection(grid, 'Name');
                            }
                        }, {
                            iconCls: 'yz-glyph yz-glyph-e60e',
                            text: RS.$('All_MoveStoreObjects'),
                            disabled: !YZSoft.UIHelper.IsOptEnable(null, grid, 'Write', 1, -1),
                            handler: function () {
                                me.moveObjects({
                                    grid: grid,
                                    nameField: 'Name',
                                    dlgConfig: {
                                        cancopy: false
                                    }
                                });
                            }
                        }, '-', {
                            iconCls: 'yz-glyph yz-glyph-delete',
                            text: RS.$('All_Delete'),
                            disabled: !YZSoft.UIHelper.IsOptEnable(me, grid, 'Write', 1, -1),
                            handler: function () {
                                me.deleteSelection(grid, 'Name');
                            }
                        }, {
                            iconCls: 'yz-glyph yz-glyph-rename',
                            text: RS.$('All_Rename'),
                            disabled: !YZSoft.UIHelper.IsOptEnable(me, grid, 'Write', 1, 1),
                            handler: function () {
                                me.cellEditing.startEdit(record, 1);
                            }
                        }, {
                            iconCls: 'yz-glyph yz-glyph-refresh',
                            text: RS.$('All_Refresh'),
                            handler: function () {
                                grid.getStore().reload({
                                    loadMask: true
                                });
                            }
                        }]
                    });
                    menu.showAt(e.getXY());
                    menu.focus();
                },
                containercontextmenu: function (view, e, eOpts) {
                    e.stopEvent();

                    var grid = view.grid;
                    var menu = Ext.create('Ext.menu.Menu', {
                        margin: '0 0 10 0',
                        items: [{
                            iconCls: 'yz-glyph yz-glyph-e61d',
                            text: RS.$('All_Add'),
                            disabled: !me.perm.Write,
                            menu: {
                                items: addServerItems
                            }
                        }, '-', {
                            iconCls: 'yz-glyph yz-glyph-delete',
                            text: RS.$('All_Delete'),
                            disabled: !YZSoft.UIHelper.IsOptEnable(me, grid, 'Write', 1, -1),
                            handler: function () {
                                me.deleteSelection(me.grid, 'Name');
                            }
                        }, {
                            iconCls: 'yz-glyph yz-glyph-refresh',
                            text: RS.$('All_Refresh'),
                            handler: function () {
                                grid.getStore().reload({
                                    loadMask: true
                                });
                            }
                        }]
                    });

                    menu.showAt(e.getXY());
                    menu.focus();
                }
            }
        }, config));
    },

    createIconView: function (config) {
        var me = this;

        return Ext.create('YZSoft.src.zone.IconView', Ext.apply({
        }, config));
    },


    //afterRender: function () {
    //    var me = this;
    //    me.callParent(arguments);

    //    YZSoft.Ajax.request({
    //        url: YZSoft.$url('YZSoft.Services.REST/BPM/SystemAccessControl.ashx'),
    //        params: {
    //            method: 'CheckPermisions',
    //            rsid: me.parentRsid,
    //            perms: 'Write'
    //        },
    //        success: function (action) {
    //            var perm = me.perm = action.result;
    //            me.btnNew.setDisabled(!perm.Write);
    //        }
    //    });
    //},

    onActivate: function (times) {
        if (times != 0)
            this.viewStore.reload($S.loadMask.activate);
    },

    renderType: function (value, metaData, record) {
        return value;
        return RS.$('Connection_Type_' + value);
    },

    onViewBeforeOpenFolder: function () {
        var me = this;

        me.callParent(arguments);
        me.btnNew.setDisabled(true);
    },

    onViewAfterCheckFolderPermision: function (perm) {
        this.btnNew.setDisabled(!perm.Write);
    },

    addNewConnection: function (cnType) {
        var me = this,
            dlgXClass = Ext.String.format('YZSoft.connections.{0}.Dlg', cnType);

        Ext.create(dlgXClass, {
            autoShow: true,
            folder: me.view.folderid,
            fn: function (data) {
                me.viewStore.reload({
                    loadMask: false,
                    callback: function (records, operation, success) {
                        if (success) {
                            var record = me.viewStore.getById(data.name)
                            record && me.view.getActiveView().getSelectionModel().select(record);
                        }
                    }
                });
            }
        });
    },

    edit: function (rec) {
        var me = this,
            dlgXClass = Ext.String.format('YZSoft.connections.{0}.Dlg', rec.data.type);

        Ext.create(dlgXClass, {
            autoShow: true,
            folder: me.view.folderid,
            objectName: rec.getId(),
            title: Ext.String.format('{0} - {1}', 'SQL Server連接', rec.getId()),
            //readOnly: !me.perm.Write,
            fn: function (data) {
                me.viewStore.reload({
                    loadMask: false,
                    callback: function (records, operation, success) {
                        if (success) {
                            var record = me.viewStore.getById(data.name)
                            record && me.view.getActiveView().getSelectionModel().select(record);
                        }
                    }
                });
            }
        });
    }
});
