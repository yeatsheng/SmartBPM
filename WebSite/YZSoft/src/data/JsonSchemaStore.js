
Ext.define('YZSoft.src.data.JsonSchemaStore', {
    extend: 'Ext.data.TreeStore',
    requires: [
        'YZSoft.src.data.JsonSchemaModel',
        'YZSoft.src.data.reader.JsonSchema'
    ],
    implicitModel: 'YZSoft.src.data.JsonSchemaModel',

    constructor: function (config) {
        config = Ext.apply({
            proxy: {
                type: 'memory'
            }
        }, config);

        config.proxy.reader = config.proxy.reader || {};

        Ext.apply(config.proxy.reader, {
            xclass: 'YZSoft.src.data.reader.JsonSchema'
        })

        this.callParent([config]);
    }
});