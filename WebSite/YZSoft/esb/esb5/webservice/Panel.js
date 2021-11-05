Ext.define('YZSoft.esb.esb5.webservice.Panel', {
    extend: 'Ext.panel.Panel',
    layout: 'border',
    border: false,
    title: RS.$('ESB_SettingDataSource_Title'),
    defaults: {
        collapsible: true,
        split: true,
        bodyPadding: 15
    },
    jointype: '',
    sourceId: '',
    sourceName: '',
    sourceType: '',
    connectId: '',
    functionName: '',
    caption: '',
    parameterData: [],
    schemaData: [],
    requires: [
        'YZSoft.esb.esb5.src.model.Source',
        'YZSoft.esb.esb5.src.model.Connect'
    ],
    constructor: function (config) {
        var me = this;
        //rfc源
        me.functionStore = Ext.create('Ext.data.Store', {
            fields: ['name'],
            proxy: {
                type: 'memory'
            }
        });
        //建立視圖
        var listView = Ext.create('Ext.view.View', {
            type: 'type',
            tpl: Ext.create('Ext.XTemplate',
                '<tpl for=".">',
                    '<div class="process">',
                        '<ul><li><a href="#" class="yz-process"><strong>{name}</strong></a></li></ul>',
                    '</div><br/>',
                '</tpl>'
            ),
            itemSelector: 'div.process',
            overItemCls: 'process-hover',
            multiSelect: false,
            store: me.functionStore,
            scrollable: true,
            height: '600px',
            listeners: {
                scope: me,
                itemclick: function (view, record, item, index, e, eOpts) {
                    me.onGetParameter(record.data.name);
                }
            }
        });
        //查詢輸入框
        var queryText = Ext.create('Ext.form.field.Text', {
            xtype: 'textfield',
            name: 'query',
            value: config.functionName,
            width: '80%'
        });
        //連接按鈕
        me.connectTbar = Ext.create('Ext.toolbar.Toolbar', {
            border: false,
            renderTo: document.body,
            items: [{
                iconCls: 'yz-glyph yz-glyph-ea2d',
                text: RS.$('All_Connection'),
                scope: this,
                handler: function () {
                    me.onShowJoinWin();
                }
            }]
        });
        //查詢按鈕
        me.queryTbar = Ext.create('Ext.toolbar.Toolbar', {
            border: false,
            items: [
                queryText,
                {
                    iconCls: 'yz-glyph yz-glyph-search',
                    text: RS.$('All_SearchQuery'),
                    scope: this,
                    handler: function () {
                        me.onJoinConnect(me.jointype, me.sourceId, me.connectId, queryText.getValue());
                    }
                }
            ]
        });
        //左側（顯示連接區域）
        me.leftDiv = Ext.create('Ext.panel.Panel', {
            border: false,
            region: 'west',
            width: '20%',
            collapsible: false,
            title: RS.$('All_ConnectToServer'),
            layout: 'fit',
            items: [listView],
            tbar: {
                xtype: 'container',
                items: [me.connectTbar, me.queryTbar]
            }
        });
        //右上（顯示參數配置區域）
        me.upDiv = Ext.create('Ext.tab.Panel', {
            border: false,
            region: 'center',
            titleCollapse: true,
            collapsible: false,
            layout: 'fit'
        });
        //右下（顯示結果區域）
        me.downDiv = Ext.create('Ext.panel.Panel', {
            border: false,
            region: 'south',
            titleCollapse: true,
            collapsed: true,
            collapsible: true,
            split: true,
            bodyPadding: 15,
            title: RS.$('ESB_ResultView'),
            height: '60%',
            layout: 'fit'
        });
        //右側（顯示操作區域）
        me.rightDiv = Ext.create('Ext.panel.Panel', {
            border: false,
            region: 'center',
            title: RS.$('ESB_ParamsConfig'),
            layout: 'border',
            collapsible: false,
            bodyPadding: 0,
            items: [me.upDiv, me.downDiv]
        });
        //編輯模式下的顯示邏輯
        if (config.jointype == 'TheEdit') {
            me.onShowParamTab(config.parameterData, config.functionName);
            me.onShowSchemaTab(config.schemaData, config.functionName);
            me.onJoinConnect(config.jointype, config.sourceId, config.connectId, config.functionName);
        }
        else {
            me.queryTbar.disable();
        }
        //渲染頁面
        Ext.apply(config, {
            tbar: [{
                iconCls: 'yz-glyph yz-glyph-e612',
                text: RS.$('ESB_ResultList'),
                scope: this,
                handler: function () {
                    //關閉配置窗口
                    me.destroy();
                }
            }],
            items: [
                me.leftDiv, me.rightDiv
            ]
        });
        this.callParent([config]);
    },
    //顯示選擇連接窗口
    onShowJoinWin: function () {
        var me = this;
        var joinPanel = Ext.create('YZSoft.esb.esb5.source.JoinPanel', {
            width: 500,
            closemethod: 'hide',
            plain: false,
            modal: true,
            title: RS.$('All_ConnectToServer'),
            sourceType: me.sourceType,
            sourceId: me.sourceId,
            sourceName: me.sourceName,
            connectId: me.connectId,
            //設置監聽事件
            listeners: {
                opanConnect: function (connectId) {
                    //連接到資料庫
                    me.connectId = connectId;
                    me.queryTbar.enable();
                    //關閉面板
                    joinPanel.close();
                    //連接
                    me.onJoinConnect(me.jointype, me.sourceId, connectId, '');
                }
            }
        });
        joinPanel.show();
    },
    //連接服務
    onJoinConnect: function (jointype, sourceId, connectId, functionName) {
        var me = this;
        YZSoft.Ajax.request({
            url: 'YZSoft.Services.REST/ESB5/WebService.ashx',
            params: { method: 'JoinService', jointype: jointype, sourceId: sourceId, connectId: connectId, functionName: functionName },
            success: function (data) {
                me.functionStore.loadData(data.result.funcarray);
            },
            failure: function (data) {
                Ext.Msg.show({
                    title: RS.$('All_AccessPrompt'),
                    msg: data.result.errorMessage,
                    buttons: Ext.Msg.OK
                });
            }
        });
    },
    //返回參數字段
    onGetParameter: function (functionName) {
        var me = this;
        YZSoft.Ajax.request({
            method: 'POST',
            url: 'YZSoft.Services.REST/ESB5/WebService.ashx',
            params: { method: 'GetParameter', functionName: functionName, connectId: me.connectId },
            waitMsg: { msg: RS.$('ESB_GettingParams'), target: me, start: 0 },
            success: function (data) {
                me.functionName = functionName;
                me.onShowParamTab(data.result.parameter, functionName);
            },
            failure: function (data) {
                Ext.Msg.show({
                    title: RS.$('ESB_AccessFailed'),
                    msg: data.result.errorMessage,
                    buttons: Ext.Msg.OK
                });
                return false;
            }
        });
    },
    //返回參數字段
    onGetSchema: function (functionName) {
        var me = this;
        YZSoft.Ajax.request({
            method: 'POST',
            url: 'YZSoft.Services.REST/ESB5/WebService.ashx',
            params: { method: 'GetSchema', functionName: functionName, connectId: me.connectId },
            jsonData: me.onGetParamData(),
            waitMsg: { msg: RS.$('ESB_GettingOutputSchema'), target: me, start: 0 },
            success: function (data) {
                me.onShowSchemaTab(data.result.schema, functionName);
            },
            failure: function (data) {
                Ext.Msg.show({
                    title: RS.$('All_Error'),
                    msg: data.result.errorMessage,
                    buttons: Ext.Msg.OK
                });
                return false;
            }
        });
    },
    //顯示輸入參數面板
    onShowParamTab: function (data, functionName) {
        var me = this;
        //輸入參數源
        me.parameterStore = Ext.create('Ext.data.TreeStore', {
            fields: ['columnName', 'columnType', 'rename', 'defaultValue', 'isShow'],
            data: data,
            proxy: {
                type: 'memory',
                reader: {
                    type: 'json',
                    rootProperty: 'seedList'
                }
            }
        });
        me.parameterTree = Ext.create('YZSoft.esb.esb5.src.tree.ParameterPanel', {
            border: false,
            store: me.parameterStore
        })
        //填充選項卡
        var newTab = {
            layout: 'fit',
            title: Ext.String.format('{0}-{1}', RS.$('All_InParamsConfig'), functionName),
            items: [me.parameterTree],
            border: false,
            tbar: [{
                iconCls: 'yz-glyph yz-glyph-edit',
                text: RS.$('ESB_ConfigOutParams'),
                scope: this,
                handler: function () {
                    me.onGetSchema(functionName);
                }
            }]
        };
        //清空參數面板
        me.upDiv.removeAll();
        //清空結果面板
        me.downDiv.removeAll();
        //收縮結果面板
        me.downDiv.collapse();
        //新增參數面板
        me.upDiv.add(newTab).show();
    },
    //顯示輸出參數面板
    onShowSchemaTab: function (data, functionName) {
        var me = this;
        //輸出參數源
        me.schemaStore = Ext.create('Ext.data.TreeStore', {
            fields: ['columnName', 'columnType', 'rename', 'isShow'],
            data: data,
            proxy: {
                type: 'memory',
                reader: {
                    type: 'json',
                    rootProperty: 'seedList'
                }
            }
        });
        //輸出參數樹
        me.schemaTree = Ext.create('YZSoft.esb.esb5.src.tree.SchemaPanel', {
            border: false,
            store: me.schemaStore
        });
        var newTab = {
            layout: 'fit',
            title: Ext.String.format('{0}-{1}', RS.$('ESB_OutParamsConfig'), functionName),
            items: [me.schemaTree],
            border: false,
            tbar: [{
                iconCls: 'yz-glyph yz-glyph-e982',
                text: RS.$('All_Run'),
                scope: this,
                handler: function () {
                    //輸出參數
                    me.flag = true;
                    var schemaData = me.onGetSchemaData();
                    if (me.flag) {
                        Ext.Msg.show({
                            title: RS.$('ESB_RunFailed'),
                            msg: RS.$('ESB_CheckShowColumn'),
                            buttons: Ext.Msg.OK
                        });
                        return false;
                    }
                    //輸出參數
                    var paramData = me.onGetParamData();
                    me.onRunService(functionName, paramData, schemaData);
                }
            }]
        };
        //清空參數面板
        if (me.upDiv.items.length > 1) {
            me.upDiv.remove(1);
        }
        //清空結果面板
        me.downDiv.removeAll();
        //收縮結果面板
        me.downDiv.collapse();
        //新增參數面板
        me.upDiv.add(newTab).show();
    },
    //讀取服務
    onRunService: function (functionName, parameterArray, schemaArray) {
        var me = this;
        var array = {
            parameter: parameterArray,
            schema: schemaArray
        };
        YZSoft.Ajax.request({
            method: 'POST',
            url: 'YZSoft.Services.REST/ESB5/WebService.ashx',
            params: { method: 'GetResult', functionName: functionName, connectId: me.connectId },
            jsonData: [array],
            waitMsg: { msg: RS.$('ESB_Accessing'), target: me.rightDiv, start: 0 },
            success: function (data) {
                me.resultGrid = Ext.create('YZSoft.esb.esb5.src.grid.ResultPanel', {
                    data: data.result.children,
                    defaultSize: 10,
                    sourceName: me.sourceName,
                    caption: me.caption,
                    scrollable: true,
                    multiSelect: true,
                    sortableColumns: false,
                    height: 300,
                    listeners: {
                        SaveSource: function (sourceName, caption) {
                            me.onSaveSource(sourceName, caption, functionName);
                        }
                    }
                });
                me.downDiv.removeAll();
                me.downDiv.add(me.resultGrid);
                //展開結果面板
                me.downDiv.expand();
            },
            failure: function (data) {
                Ext.Msg.show({
                    title: RS.$('ESB_AccessFailed'),
                    msg: data.result.errorMessage,
                    buttons: Ext.Msg.OK
                });
                return false;
            }
        });
    },
    //讀取輸入參數配置訊息
    onGetParamData: function () {
        var me = this;
        //輸出參數
        var parameterItems = me.parameterTree.getRootNode().childNodes;
        var data = [];
        Ext.each(parameterItems, function (item) {
            data.push(me.onRuturnParamJson(item));
        });
        return data;
    },
    //讀取輸出參數配置訊息
    onGetSchemaData: function () {
        var me = this;
        var schemaItems = me.schemaTree.getRootNode().childNodes;
        var data = [];
        Ext.each(schemaItems, function (item) {
            if (item.data.isShow) {
                data.push(me.onReturnSchemaJson(item));
            }
        });
        return data;
    },
    //讀取輸入參數單行資料
    onRuturnParamJson: function (root) {
        var me = this;
        //讀取所有子項
        var paren = {};
        paren.columnName = root.data.columnName;
        paren.rename = root.data.rename;
        paren.value = root.data.defaultValue;
        paren.isShow = root.data.isShow;
        if (root.childNodes != null && root.childNodes.length > 0) {
            paren.children = [];
            Ext.each(root.childNodes, function (item) {
                paren.children.push(me.onRuturnParamJson(item));
            });
        }
        else {
            paren.children = null;
        }
        return paren;
    },
    //讀取輸出參數單行資料
    onReturnSchemaJson: function (root) {
        var me = this;
        //讀取所有子項
        var paren = {};
        paren.columnName = root.data.columnName;
        paren.rename = root.data.rename;
        paren.isShow = root.data.isShow;
        if (root.childNodes != null && root.childNodes.length > 0) {
            paren.children = [];
            Ext.each(root.childNodes, function (item) {
                paren.children.push(me.onReturnSchemaJson(item));
            });
        }
        else {
            paren.children = null;
            if (root.data.isShow) {
                me.flag = false;
            }
        }
        return paren;
    },
    //保存資料
    onSaveSource: function (sourceName, caption, functionName) {
        var me = this;
        var array = {
            parameter: me.onGetParamData(),
            schema: me.onGetSchemaData()
        };
        YZSoft.Ajax.request({
            method: 'POST',
            url: 'YZSoft.Services.REST/ESB5/WebService.ashx',
            params: { method: 'SaveSource', jointype: me.jointype, connectId: me.connectId, sourceId: me.sourceId, sourceName: sourceName, caption: caption, functionName: functionName },
            jsonData: [array],
            waitMsg: { msg: RS.$('All_Saving'), target: me.resultGrid.showJoinWin, start: 0 },
            success: function (data) {
                me.resultGrid.onCloseSaveWin();
                me.destroy();
            },
            failure: function (data) {
                Ext.Msg.show({
                    title: RS.$('All_SaveFailed'),
                    msg: data.result.errorMessage,
                    buttons: Ext.Msg.OK
                });
            }
        });
    }
});