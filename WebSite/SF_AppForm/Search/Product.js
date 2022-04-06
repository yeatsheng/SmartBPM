Ext.define('SF_AppForm.Search.Product', {//**修改處標記**  若有需要新增第二個頁面時需將Custom改名(不然可能會引用到不同頁面上的Code)
    extend: 'Ext.panel.Panel',
    requires: [
        'YZSoft.src.form.field.PeriodPicker'
    ],
    height: 'auto',
    border: false,
    cls: 'yz-search-panel',
    bodyPadding: '4 5 4 5',

    constructor: function (config) {
        var me = this;
        me.AllSearchField = '產品編號,產品編碼,產品名稱,初期單價,單位,規格,提供廠商,產品類別代號,最低安全庫存,最大庫存上限,目前庫存量'; //**修改處標記**  全部搜尋的欄位
        me.CustomSearchFieldStore = Ext.create('Ext.data.JsonStore', {
            fields: ['name', 'value'],
            data: [
                { name: "全部", value: 'all' }, //all的value不得修改
                //**修改處標記**  底下自行加入可選擇的搜尋欄位 name:顯示名稱 value:查詢的欄位名稱
                { name: "產品編號", value: '產品編號' },
                { name: "產品編碼", value: '產品編碼' },
                { name: "產品名稱", value: '產品名稱' },
                { name: "初期單價", value: '初期單價' },
                { name: "單位", value: '單位' },
                { name: "規格", value: '規格' },
                { name: "提供廠商", value: '提供廠商' },
                { name: "產品類別代號", value: '產品類別代號' },
                { name: "最低安全庫存", value: '最低安全庫存' },
                { name: "最大庫存上限", value: '最大庫存上限' },
                { name: "目前庫存量", value: '目前庫存量' }
                //**修改處標記**
            ]
        });

        me.cmbCustomSearchField = Ext.create('Ext.form.field.ComboBox', {
            fieldLabel: '搜尋欄位',
            queryMode: 'local',
            store: me.CustomSearchFieldStore,
            displayField: 'name',
            valueField: 'value',
            value: 'all',
            editable: false,
            forceSelection: true,
            triggerAction: 'all'
        });

        me.edtKeyword = Ext.create('Ext.form.field.Text', {
            fieldLabel: RS.$('All_Keyword'),
            allowBlank: true
        });

        me.btnSearch = Ext.create('Ext.button.Button', {
            padding: '3 15 3 15',
            margin: 0,
            text: RS.$('All_Search'),
            handler: function () {
                me.onSearchClick();
            }
        });

        me.btnClear = Ext.create('Ext.button.Button', {
            padding: '3 15 3 15',
            margin: '0 0 0 5',
            text: RS.$('All_Reset'),
            handler: function () {
                me.onResetClick();
            }
        });

        var cfg = {
            border: false,
            defaults: {
                border: false,
                layout: { type: 'hbox' },
                defaults: {
                    margin: '1 0',
                    border: false,
                    layout: {
                        type: 'fit'
                    },
                    defaults: {
                        labelWidth: YZSoft.os.isMobile ? 80 : 100,
                        padding: '1 6 1 2'
                    }
                }
            },
            items: [{
                items: [{
                    flex: 1,
                    maxWidth: 320,
                    minWidth: 180,
                    items: [me.cmbCustomSearchField]
                }, {
                    flex: 1,
                    maxWidth: 320,
                    minWidth: 180,
                    items: [me.edtKeyword]
                }, {
                    flex: 1,
                    minWidth: 100,
                    layout: {
                        type: 'hbox'
                    },
                    items: [me.btnSearch, me.btnClear]
                }]
            }]
        };

        Ext.apply(cfg, config);
        me.callParent([cfg]);

        me.relayEvents(me.cmbCustomSearchField, ['specialkey']);
        me.relayEvents(me.edtKeyword, ['specialkey']);

        me.on('specialkey', function (f, e) {
            if (e.getKey() == e.ENTER) {
                me.onSearchClick();
            }
        });
    },

    onSearchClick: function () {
        var me = this,
            store = me.store,
            params = me.store.getProxy().getExtraParams();

        if (me.edtKeyword.getValue() == "")
            return;
        
        Ext.apply(params, {
            SearchType: 'Search',
            SearchField: me.cmbCustomSearchField.getValue(),
            KeyWord: me.edtKeyword.getValue(),
            AllSearchField: me.AllSearchField
        });

        me.store.loadPage(1);
    },

    onResetClick: function () {
        var me = this,
            store = me.store,
            params = me.store.getProxy().getExtraParams();
        me.cmbCustomSearchField.setValue('all');
        me.edtKeyword.setValue('');

        Ext.apply(params, {
            SearchType: 'NoSearch'
        });

        me.store.loadPage(1);
    }
});