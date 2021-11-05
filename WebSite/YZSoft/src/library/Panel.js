
Ext.define('YZSoft.src.library.Panel', {
    extend: 'Ext.panel.Panel',
    serviceUrl: null,
    viewType: 'detail',
    viewStoreConfig: {
        xclass:'YZSoft.src.library.data.FolderStore'
    },
    treeStoreConfig: {
        xclass: 'Ext.data.TreeStore'
    },
    treeConfig: {
        xclass:'YZSoft.src.library.Tree'
    },
    viewConfig: {
        xclass: 'YZSoft.src.library.View',
        region: 'center'
    },
    crumbConfig: {
        xclass: 'YZSoft.src.toolbar.Breadcrumb',
        showIcons: false,
        showMenuIcons: false
    },
    openFolderCheckPerms:['Write'],
    onTreeItemContextMenu: Ext.emptyFn,
    edit: Ext.emptyFn,
    onViewAfterCheckFolderPermision: Ext.emptyFn,

    initComponent: function () {
        var me = this;

        me.callParent(arguments);

        if (me.tree) {
            me.mon(me.tree, {
                scope:me,
                selectionchange: 'onTreeSelectionChange',
                itemcontextmenu: 'onTreeItemContextMenu',
                containercontextmenu: 'onTreeContainerContextMenu'
            });

            me.mon(me.tree.cellEditing, {
                scope: me,
                validateedit: 'onTreeValidateEdit'
            });

            me.tree.getView().on({
                scope: me,
                nodedragover: 'onTreeFolderDragOver',
                beforedrop: 'onTreeFolderBeforeDrop'
            });
        }

        me.mon(me.view, {
            clickopenfolder: 'onViewClickOpenFolder',
            beforeopenfolder: 'onViewBeforeOpenFolder',
            objectdblclick: 'onViewObjectDblClick'
        });

        me.on({
            viewaftercheckfolderpermision: 'onViewAfterCheckFolderPermision'
        })
    },

    createViewStore: function (config) {
        var me = this;

        config = config || {};

        return Ext.create(config.xclass || me.viewStoreConfig.xclass, Ext.apply({
            remoteSort: false,
            autoLoad: false,
            proxy: {
                type: 'ajax',
                url: me.serviceUrl,
                extraParams: {
                    method: 'GetFolderObjects',
                    folderid: null
                }
            }
        }, config, me.viewStoreConfig));
    },

    createTreeStore: function (config) {
        var me = this;

        config = config || {};

        return Ext.create(config.xclass || me.treeStoreConfig.xclass, Ext.apply({
            autoLoad: false,
            proxy: {
                type: 'ajax',
                url: me.serviceUrl,
                extraParams: {
                    method: 'GetFolders',
                    expand: false
                }
            }
        }, config, me.treeStoreConfig));
    },

    createTree: function (config) {
        var me = this;

        config = config || {};

        return Ext.create(config.xclass || me.treeConfig.xclass, Ext.apply({
            libPanel: me,
            store: me.treeStore
        }, config, me.treeConfig));
    },

    createTreePanel: function (config) {
        var me = this;

        config = config || {};

        return Ext.create('Ext.panel.Panel', Ext.apply({
            region: 'west',
            width: 295,
            minWidth: 100,
            maxWidth: 500,
            split: {
                size: 5,
                collapseOnDblClick: false,
                collapsible: true
            },
            collapsible: false,
            layout: 'fit',
            tbar: {
                cls: 'yz-tbar-navigator'
            }
        }, config));
    },

    createView: function (config) {
        var me = this;

        config = config || {};

        return Ext.create(config.xclass || me.viewConfig.xclass, Ext.apply({
            libPanel: me,
            store: me.viewStore
        }, config, me.viewConfig));
    },

    createCrumb: function (config) {
        var me = this;

        config = config || {};

        return Ext.create(config.xclass || me.crumbConfig.xclass, Ext.apply({
            libPanel: me,
            store: me.treeStore
        }, config, me.crumbConfig));
    },

    createCollapseTreeButton: function (config) {
        var me = this;

        return Ext.create('Ext.button.Button', Ext.apply({
            iconCls: 'yz-glyph yz-glyph-collapse',
            tooltip: RS.$('All_Collapse'),
            scope: me,
            handler: function () {
                me.collapseTree();
            }
        }, config));
    },

    createRefreshTreeButton: function (config) {
        var me = this;

        return Ext.create('Ext.button.Button', Ext.apply({
            iconCls: 'yz-glyph yz-glyph-refresh',
            tooltip: RS.$('All_Refresh'),
            handler: function () {
                me.refreshTree();
            }
        },config));
    },

    getTreeRecordPath: function (rec, field) {
        var field = field || 'text',
            separator = '/',
            path = [rec.get(field)],
            parent = rec.parentNode;

        while (!parent.isRoot()) {
            path.unshift(parent.get(field));
            parent = parent.parentNode;
        }
        return path.join(separator);
    },

    getFolderId: function (record) {
        return record.getId()
    },

    getChildFolderId: function (parentfolderid, viewRecord) {
        return this.getFolderId(viewRecord);
    },

    getFolderPath: function (folderid, fn) {
        var me = this;

        YZSoft.Ajax.request({
            url: me.serviceUrl,
            waitMsg: false,
            params: {
                method: 'GetFolderPath',
                folderid: folderid
            },
            success: function (action) {
                fn && fn(action.result);
            }
        });
    },

    isTreeFolderPreventDrag: function (e, record, item, index) {
        return record.isRoot();
    },

    isTreeFolderPreventDrop: function (tagRecord, records, position, dragData, e, eOpts) {
        if (tagRecord.isRoot() && position != 'append')
            return true;
    },

    refreshTree: function (config) {
        var me = this;

        if (!me.tree)
            return;

        me.tree.store.load(Ext.apply({
            loadMask: true
        }, config));
    },

    refreshTreeNode: function (record,config) {
        var me = this;

        if (!me.treeStore)
            return;

        record.set('expanded', true);
        me.treeStore.load(Ext.apply({
            node: record
        },config));
    },

    collapseTree: function () {
        var me = this;

        if (!me.treePanel)
            return;

        me.treePanel.collapse();
    },

    startRenameTreeFolder: function (record) {
        var me = this;

        if (!me.tree)
            return;

        me.tree.cellEditing.startEdit(record, 0);
    },

    onTreeSelectionChange: function (sm, selected, eOpts) {
        var me = this,
            view = me.view;

        if (selected.length != 1)
            return;

        view.openFolder(me.getFolderId(selected[0]));
    },

    onViewClickOpenFolder: function (folderid) {
        var me = this;

        if (me.tree) {
            me.getFolderPath(folderid, function (path) {
                me.tree.expandFolder(path);
            });
        }

        if (me.crumb) {
            //me.crumb.setSelection(node);
        }
    },

    onTreeCreateFolderClicked: function (record) {
        var me = this,
            parentFolderId = me.getFolderId(record);

        record.expand();
        YZSoft.Ajax.request({
            url: me.serviceUrl,
            params: {
                method: 'CreateChildFolder',
                parentFolderId: parentFolderId
            },
            success: function (action) {
                var newrec = record.appendChild(Ext.apply(action.result, {
                    expanded: false,
                    expandable: false
                }));

                me.tree.getSelectionModel().select(newrec);
                me.tree.cellEditing.startEdit(newrec, 0);
            }
        });
    },

    onTreeDeleteFolderClicked: function (rec) {
        var me = this,
            folderid = me.getFolderId(rec),
            nselrec;

        Ext.Msg.show({
            title: RS.$('All_DeleteConfirm_Title'),
            msg: Ext.String.format(RS.$('All_DeleteFolderCfm_Msg'), rec.data.text),
            buttons: Ext.Msg.OKCANCEL,
            defaultButton: 'cancel',
            icon: Ext.Msg.INFO,
            fn: function (btn, text) {
                if (btn != 'ok')
                    return;

                YZSoft.Ajax.request({
                    url: me.serviceUrl,
                    params: {
                        method: 'DeleteFolder',
                        folderid: folderid
                    },
                    waitMsg: {
                        msg: RS.$('All_Deleting'),
                        target: me,
                        start: 0
                     },
                    success: function (action) {
                        nselrec = rec.nextSibling || rec.previousSibling || rec.parentNode;

                        rec.remove();
                        nselrec && me.tree.getSelectionModel().select(nselrec);

                        me.fireEvent('folderdeleted', rec);
                    }
                });
            }
        });
    },

    onTreeValidateEdit: function (editor, context, eOpts) {
        var me = this,
            rec = context.record,
            folderid = me.getFolderId(rec);

        context.value = Ext.String.trim(context.value);

        if (context.originalValue == context.value)
            return;

        if (!context.value) {
            context.cancel = true;
            return;
        }

        var err = $objname(context.value);
        if (err !== true) {
            YZSoft.alert(err);
            context.cancel = true;
            return;
        }

        YZSoft.Ajax.request({
            url: me.serviceUrl,
            params: {
                method: 'RenameFolder',
                folderid: folderid,
                newname: context.value
            },
            success: function (action) {
                var newname = action.result;

                rec.set('text', newname);
                me.fireEvent('treefolderrenamed',folderid, newname);
            },
            failure: function (action) {
                var me = this;
                YZSoft.alert(action.result.errorMessage, function () {
                    me.exception();
                });
            },
            exception: function () {
                rec.set('text', context.originalValue);
            }
        });
    },

    onTreeContainerContextMenu: function (view, e, eOpts) {
        var me = this,
            menu;

        e.preventDefault();

        //menu = Ext.create('Ext.menu.Menu', {
        //    margin: '0 0 10 0',
        //    items: [{
        //        iconCls: 'yz-glyph yz-glyph-refresh',
        //        text: RS.$('All_Refresh'),
        //        handler: function () {
        //            me.refreshTree({
        //                loadMask: true
        //            });
        //        }
        //    }]
        //});

        //menu.showAt(e.getXY());
        //menu.focus();
    },

    onTreeFolderDragOver: function (targetNode, position, dragData, e, eOpts) {
        return !this.isTreeFolderPreventDrop(targetNode, dragData.records, position, dragData, e, eOpts);
    },

    onTreeFolderBeforeDrop: function (node, data, overModel, dropPosition, dropHandlers, eOpts) {
        var me = this,
            tree = me.tree,
            view = tree.getView(),
            targetRec = view.getRecord(node),
            targetFolderId = me.getFolderId(targetRec),
            newParentRec = targetRec,
            ids = [];

        Ext.Array.each(data.records, function (rec) {
            ids.push(me.getFolderId(rec));
        });

        dropHandlers.wait = true;
        YZSoft.Ajax.request({
            method: 'POST',
            exception: false,
            url: me.serviceUrl,
            params: {
                method: 'MoveFolders',
                targetFolderId: targetFolderId,
                position: dropPosition
            },
            jsonData: ids,
            waitMsg: {
                msg: RS.$('All_Moving'),
                target: me
            },
            success: function (action) {
                dropHandlers.processDrop();

                Ext.Array.each(data.records, function (rec) {
                    me.updateTreeRecordPath(rec);
                });
            },
            failure: function (action) {
                YZSoft.alert(action.result.errorMessage);
                dropHandlers.cancelDrop();
            }
        });
    },

    onViewBeforeOpenFolder: function (folderid) {
        var me = this;

        delete me.view.folerPerm;
        YZSoft.Ajax.request({
            url: me.serviceUrl,
            params: {
                method: 'CheckFolderPermisions',
                folderid: folderid,
                perms: me.openFolderCheckPerms.join(',')
            },
            success: function (action) {
                me.fireEvent('viewaftercheckfolderpermision', action.result);
                me.view.folerPerm = action.result;
            }
        });
    },

    onViewObjectDblClick: function (record) {
        this.edit(record);
    }
});