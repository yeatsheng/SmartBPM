
Ext.define('YZSoft.src.zone.Panel', {
    extend: 'YZSoft.src.library.PathBasedPanel',
    treeConfig: {
        xclass: 'YZSoft.src.zone.Tree'
    },

    onTreeItemContextMenu: function (view, record, item, index, e) {
        var me = this,
            isRoot = record.isRoot(),
            folderid = me.getFolderId(record),
            menu, perm, menufolder, menuroot;

        e.stopEvent();

        YZSoft.Ajax.request({
            url: me.serviceUrl,
            params: {
                method: 'CheckFolderPermisions',
                folderid: folderid,
                perms: 'Write'
            },
            success: function (action) {
                perm = record.data.perm = action.result;

                menu = {
                    $new: {
                        iconCls: 'yz-glyph yz-glyph-e649',
                        text: RS.$('All_NewChildFolder'),
                        disabled: !perm.Write,
                        handler: function () {
                            me.onTreeCreateFolderClicked(record);
                        }
                    },
                    $delete: {
                        iconCls: 'yz-glyph yz-glyph-delete',
                        text: RS.$('All_Delete'),
                        disabled: !perm.Write,
                        handler: function () {
                            me.onTreeDeleteFolderClicked(record);
                        }
                    },
                    rename: {
                        iconCls: 'yz-glyph yz-glyph-rename',
                        text: RS.$('All_Rename'),
                        disabled: !perm.Write,
                        handler: function () {
                            me.startRenameTreeFolder(record);
                        }
                    },
                    refresh: {
                        iconCls: 'yz-glyph yz-glyph-refresh',
                        text: RS.$('All_Refresh'),
                        handler: function () {
                            me.refreshTreeNode(record);
                        }
                    },
                    property: {
                        iconCls: 'yz-glyph yz-glyph-property',
                        text: RS.$('All_Property'),
                        handler: function () {
                            me.onTreeFolderPropertyClicked(record);
                        }
                    },
                    sp: {
                        xtype: 'menuseparator'
                    }
                };

                menufolder = [
                    menu.$new,
                    menu.sp,
                    menu.$delete,
                    menu.rename,
                    menu.refresh,
                    menu.sp,
                    menu.property
                ];

                menuroot = [
                    menu.$new,
                    menu.refresh,
                    menu.sp,
                    menu.property
                ];

                menu = Ext.create('Ext.menu.Menu', {
                    margin: '0 0 10 0',
                    items: isRoot ? menuroot : menufolder
                });

                menu.showAt(e.getXY());
                menu.focus();
            }
        });
    },

    onTreeFolderPropertyClicked: function (record) {
        var me = this,
            path = me.getFolderId(record);

        Ext.create('YZSoft.bpm.src.zone.FolderDlg', {
            autoShow: true,
            title: !path ? Ext.String.format('{0} - {1}', record.data.text, RS.$('All_Root')) : Ext.String.format('{0} - {1}', RS.$('All_Folder'), record.data.text),
            rsid: record.data.rsid,
            readOnly: !record.data.perm.Write,
            path: path,
            securityResType: me.folderSecurityResType,
            perms: me.folderPerms,
            fn: function () {
                me.treeStore.load({
                    node: record
                });
            }
        });
    },

    deleteViewSelection: function (nameField, versionField, callback) {
        var me = this,
            view = me.view.getActiveView(),
            folder = view.folderid,
            store = view.getStore(),
            recs = view.getSelectionModel().getSelection(),
            items = [];

        if (recs.length == 0)
            return;

        Ext.each(recs, function (rec) {
            items.push({
                ObjectName: nameField ? rec.data[nameField] : rec.getId(),
                Version: versionField ? rec.data[versionField] : undefined
            });
        });

        Ext.Msg.show({
            title: RS.$('All_DeleteConfirm_Title'),
            msg: RS.$('All_DelCfmMulti_Msg'),
            buttons: Ext.Msg.OKCANCEL,
            defaultButton: 'cancel',
            icon: Ext.Msg.INFO,
            fn: function (btn, text) {
                if (btn != 'ok')
                    return;

                YZSoft.Ajax.request({
                    method: 'POST',
                    url: me.serviceUrl,
                    params: {
                        method: 'DeleteObjects',
                        folder: folder
                    },
                    jsonData: items,
                    waitMsg: {
                        msg: RS.$('All_Deleting'),
                        target: me,
                        start: 0
                    },
                    success: function (action) {
                        store.reload({
                            loadMask: {
                                msg: Ext.String.format(RS.$('All_Deleted_Multi'), recs.length),
                                msgCls: 'yz-mask-msg-success',
                                target: me,
                                start: 0
                            },
                            callback: callback
                        });
                    },
                    failure: function (action) {
                        var mbox = Ext.Msg.show({
                            title: RS.$('All_Warning'),
                            msg: RS.$1(action.result.errorMessage),
                            buttons: Ext.Msg.OK,
                            icon: Ext.Msg.WARNING
                        });

                        store.reload({ mbox: mbox });
                    }
                });
            }
        });
    }
});