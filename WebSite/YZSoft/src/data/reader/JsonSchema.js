
Ext.define('YZSoft.src.data.reader.JsonSchema', {
    extend: 'Ext.data.reader.Json',

    buildExtractors: function (force) {
        var me = this;

        me.callParent(arguments);
        me.getRoot = me.getRootFn;
    },

    getRootFn: function (raw) {
        var me = this,
            rv = [];

        if (raw == null)
            return null;

        if (raw.type === 'object') {
            Ext.Object.each(raw.properties, function (propName, value) {
                rv.push(Ext.apply({}, {
                    propertyName: propName,
                }, value));
            });
        }
        else if (raw.type === 'array') {
            var items = Ext.Array.from(raw.items);

            if (items.length == 1 && items[0].type == 'object') {
                Ext.Object.each(items[0].properties, function (propName, value) {
                    rv.push(Ext.apply({}, {
                        propertyName: propName,
                    }, value));
                });
            }
        }

        return rv;
    }
});
