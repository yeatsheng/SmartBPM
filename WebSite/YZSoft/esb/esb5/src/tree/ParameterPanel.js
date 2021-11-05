Ext.define('YZSoft.esb.esb5.src.tree.ParameterPanel', {
    extend: 'Ext.tree.Panel',
    rootVisible: false, //隱藏根節點
    useArrows: true,
    xtype: 'tree-grid',
    constructor: function (config) {
        var me = this;
        var cfg = {
            plugins: cellEditing = Ext.create('Ext.grid.plugin.CellEditing', {
                clicksToEdit: 1
            }),
            store: config.store,
            columns: [{
                xtype: 'treecolumn',
                text: RS.$('All_ColumnName'),
                dataIndex: 'columnName',
                flex: 2
            },{
                text: RS.$('All_ColumnType'),
                dataIndex: 'columnType',
                flex: 2
            },{
                text: RS.$('All_Rename'),
                dataIndex: 'rename',
                editor: true,
                flex: 2
            },{
                text: RS.$('All_Value'),
                dataIndex: 'defaultValue',
                editor: true,
                flex: 4
            },{
                hideable: false,
                sortable: false,
                xtype: 'checkcolumn',
                header: RS.$('All_SetAsDefault'),
                dataIndex: 'isShow',
                flex: 1,
                renderer: function (val, m, rec) {
                    return (new Ext.grid.column.CheckColumn).renderer(val);
                },
                listeners: {
                    scope: this,
                    checkchange: function (cloumn, rowIndex, checked, eOpts) {
                        me.onClicked(rowIndex);
                    }
                }
            }],
            listeners: {
                //在發生編輯事件時觸發，如果有子節點則該節點不可以編輯
                beforeedit: function (editor, e) {
                    if (e.record.data.seedList == null) {
                        return true;
                    }
                    else {
                        return false;
                    }
                }
            }
        };
        Ext.apply(cfg, config);
        me.callParent([cfg]);
    },
    onClicked: function (index) {
        var me = this;
        var treeItem = me.getView().getStore().data.items;
        //讀取觸發事件的行
        var node = treeItem[index];
        var parentNode = node.parentNode;
        //復選框事件
        if (node.data.isShow == true) {
            //被勾選(如果有父節點，則逐級勾選父節點)
            me.onChonsenCheck(treeItem, node);
        }
        else {
            //取消勾選(如果擁有子節點則取消子節點的選中)
            if (node.childNodes.length > 0) {
                Ext.each(node.childNodes, function (item) {
                    item.data.isShow = false;  //取消其他節點勾選
                });
            }
        }
        //重新整理視圖
        me.getView().refresh();
    },
    //當一個節點被勾選的時候執行
    onChonsenCheck: function (treeItem, node) {
        var me = this;
        if (node.childNodes.length > 0) {     //當勾選節點擁有子節點時
            Ext.each(treeItem, function (item) {
                if (item != node) {
                    item.data.isShow = false;  //取消其他節點勾選
                }
            });
        }
        //逐級勾選父節點
        me.onChonsenParent(node);
    },
    //逐級勾選父節點
    onChonsenParent: function (node) {
        var me = this;
        var parentNode = node.parentNode;
        if (parentNode != null) {
            parentNode.data.isShow = true;
            me.onChonsenParent(parentNode);
        }
    },
    //當一個節點被取消勾選的時候執行
    onCancelCheck: function (node) {
        var me = this;
        var childNodes = node.childNodes;
        if (childNodes.length > 0) {  //當該節點有子節點時，取消子節點的勾選
            Ext.each(childNodes, function (item) {
                item.data.isShow = false;
                me.onCancelCheck(item);
            });
        }
    }
});