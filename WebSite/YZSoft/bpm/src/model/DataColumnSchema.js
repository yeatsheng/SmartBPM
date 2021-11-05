Ext.define('YZSoft.bpm.src.model.DataColumnSchema', {
    extend: 'Ext.data.Model',
    fields: [
        { name: 'TableName' },
        { name: 'ColumnName' },
        //重要，新加表，未設置以下項，值會是undefined,在cellEdit中會自動變成空文字''
        { name: 'DefaultValue', defaultValue: null },
        { name: 'SaveValue', defaultValue: null },
        { name: 'FilterValue', defaultValue: null }
    ]
});
