/*
config:
storeZoneType
funcPanelXClass
securityResType
folderPerms
*/
Ext.define('YZSoft.bpm.src.zone.NavigatorTree', {
    extend: 'Ext.tree.Panel',
    requires: [
        'YZSoft.bpm.src.model.StoreFolder'
    ],
    border: false,
    storeZoneType: '',
    securityResType: '',
    funcPanelXClass: '',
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

        me.store = Ext.create('Ext.data.TreeStore', Ext.apply({
            autoLoad: false,
            model: 'YZSoft.bpm.src.model.StoreFolder',
            proxy: {
                type: 'ajax',
                url: YZSoft.$url('YZSoft.Services.REST/BPM/StoreService.ashx'),
                extraParams: {
                    method: 'GetFolders',
                    zone: config.storeZoneType,
                    expand: false
                }
            }
        }, config.store));

        //me.cellEditing = Ext.create('Ext.grid.plugin.CellEditing', {
        //    clicksToEdit: false,
        //    listeners: {
        //        validateedit: function (editor, context, eOpts) {
        //            me.onValidateEdit(editor, context, eOpts);
        //        }
        //    }
        //});

        me.dd = Ext.create('Ext.tree.plugin.TreeViewDragDrop', {
            dragZone: {
                isPreventDrag: function (e, record, item, index) {
                    return record.isPreventDrag();
                }
            },
            dropZone: {
                indicatorCls: 'yz-tree-ddindicator'
            }
        });

        cfg = {
            header: false,
            plugins: [me.cellEditing],
            rootVisible: true,
            useArrows: true,
            store: me.store,
            hideHeaders: true,
            columns: [{
                xtype: 'treecolumn',
                dataIndex: 'text',
                flex: 1,
                editor: { xtype: 'textfield' }
            }],
            root: Ext.apply({
                text: 'root',
                path: 'root',
                rsid: '',
                expanded: false
            }, config.root),
            viewConfig: {
                plugins: [me.dd],
                listeners: {
                    scope: me,
                    nodedragover: 'onNodeDragOver',
                    beforedrop: 'onBeforeItemDrop'
                }
            }
        };

        delete config.root;

        Ext.apply(cfg, config);
        me.callParent([cfg]);

        me.on({
            single: true,
            afterrender: function (tree, eOpts) {
                var root = this.getRootNode(),
                    store = this.getStore(),
                    sm = this.getSelectionModel();

                sm.select(root);
                store.load({
                    loadMask: $S.loadMask.first.loadMask,
                    callback: function () {
                        root.expand(false);
                    }
                });
            }
        });

        //me.on({
        //    scope: me,
        //    itemcontextmenu: 'onItemContextMenu'
        //});
    },

    //onNodeDragOver: function (targetNode, position, dragData, e, eOpts) {
    //    return targetNode.isPreventDrop(dragData.records, position, dragData, e, eOpts) ? false : true;
    //},

    onBeforeItemDrop: function (node, data, overModel, dropPosition, dropHandlers, eOpts) {
        var me = this,
            tree = me,
            view = tree.getView(),
            targetRec = view.getRecord(node),
            targetPath = targetRec.data.path,
            targetPath = targetPath == 'root' ? '' : targetPath,
            newParentRec = targetRec,
            paths = [];

        Ext.Array.each(data.records, function (rec) {
            paths.push(rec.data.path);
        });

        dropHandlers.wait = true;
        YZSoft.Ajax.request({
            method: 'POST',
            exception: false,
            url: YZSoft.$url('YZSoft.Services.REST/BPM/StoreService.ashx'),
            params: {
                method: 'MoveFolders',
                zone: me.storeZoneType,
                targetPath: targetPath,
                position: dropPosition
            },
            jsonData: paths,
            waitMsg: {
                msg: RS.$('All_Moving'),
                target: me
            },
            success: function (action) {
                dropHandlers.processDrop();

                Ext.Array.each(data.records, function (rec) {
                    rec.updatePath();
                });
            },
            failure: function (action) {
                YZSoft.alert(action.result.errorMessage);
                dropHandlers.cancelDrop();
            }
        });
    }
});
