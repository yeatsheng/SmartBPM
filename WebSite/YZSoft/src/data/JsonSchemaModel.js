
Ext.define('YZSoft.src.data.JsonSchemaModel', {
    extend: 'Ext.data.Model',
    fields: [
    ],
    typeDisplayNames: {
        string: 'String',
        number: 'Number',
        integer: 'Integer',
        object: 'Object',
        array: function (item, scope) {
            var me = scope,
                items = Ext.Array.from(item.items),
                childTypes = [],
                type;

            Ext.each(items, function (item) {
                childTypes.push(me.getTypeDisplayName(item));
            });

            if (Ext.isArray(item.items))
                type = 'Tuple';
            else
                type = 'Array';

            return Ext.String.format('{0}<{1}>', type, childTypes.join(','));
        },
        boolean: 'Boolean',
        null: 'None'
    },

    constructor: function (data, session) {
        var me = this;

        if (data.type) {
            data.tag = data;
            me[data.type + 'Convert'](data);
        }

        me.callParent(arguments);
    },

    isArray: function () {
        var me = this,
            items = Ext.Array.from(me.data.tag.items);

        return me.data.type == 'array' && items.length == 1 && items[0].type == 'object';
    },

    getTypeDisplayName: function (item) {
        var me = this,
            displayName = me.typeDisplayNames[item.type];

        if (Ext.isString(displayName))
            return displayName;
        else
            return displayName(item, me);
    },

    stringConvert: function (data) {
        var me = this;

        Ext.apply(data, {
            text: Ext.String.format('{0}<span class="yz-jsonschema-type-sp">:</span><span class="yz-jsonschema-type">{1}</span>', data.propertyName, me.getTypeDisplayName(data)),
            leaf: true
        });
    },
    numberConvert: function (data) {
        var me = this;

        Ext.apply(data, {
            text: Ext.String.format('{0}<span class="yz-jsonschema-type-sp">:</span><span class="yz-jsonschema-type">{1}</span>', data.propertyName, me.getTypeDisplayName(data)),
            leaf: true
        });
    },
    integerConvert: function (data) {
        var me = this;

        Ext.apply(data, {
            text: Ext.String.format('{0}<span class="yz-jsonschema-type-sp">:</span><span class="yz-jsonschema-type">{1}</span>', data.propertyName, me.getTypeDisplayName(data)),
            leaf: true
        });
    },
    objectConvert: function (data) {
        var me = this;

        Ext.apply(data, {
            text: Ext.String.format('{0}<span class="yz-jsonschema-type-sp">:</span><span class="yz-jsonschema-type">{1}</span>', data.propertyName, me.getTypeDisplayName(data)),
            leaf: false,
            expanded: true
        });
    },
    arrayConvert: function (data) {
        var me = this,
            items = Ext.Array.from(data.items);

        Ext.apply(data, {
            text: Ext.String.format('{0}<span class="yz-jsonschema-type-sp">:</span><span class="yz-jsonschema-type">{1}</span>', data.propertyName, Ext.String.htmlEncode(me.getTypeDisplayName(data)))
        });

        if (items.length == 1 && items[0].type == 'object') {
            Ext.apply(data, {
                leaf: false,
                expanded: true
            });
        }
        else {
            Ext.apply(data, {
                leaf: true
            });
        }
    },
    booleanConvert: function (data) {
        var me = this;

        Ext.apply(data, {
            text: Ext.String.format('{0}<span class="yz-jsonschema-type-sp">:</span><span class="yz-jsonschema-type">{1}</span>', data.propertyName, me.getTypeDisplayName(data)),
            leaf: true
        });
    },
    nullConvert: function (data) {
        var me = this;

        Ext.apply(data, {
            text: Ext.String.format('{0}<span class="yz-jsonschema-type-sp">:</span><span class="yz-jsonschema-type">{1}</span>', data.propertyName, me.getTypeDisplayName(data)),
            leaf: true
        });
    },

    getJsonSchama: function () {
        return this.data.tag;
    },

    getTypeDescriptsPath: function () {
        var rv = [];

        (function c(record) {
            if (record.isRoot())
                return;

            rv.push({
                name: record.data.propertyName,
                schema: record.getJsonSchama()
            });

            c(record.parentNode);
        })(this);

        return rv.reverse();
    },

    getMemberPath: function () {
        var rv = [];

        (function c(record) {
            if (record.isRoot())
                return;

            rv.push(record.data.propertyName);

            c(record.parentNode);
        })(this);

        return rv.reverse();
    },

    indexOfProperty: function (propertyName) {
        var me = this;

        for (var i = 0; i < me.childNodes.length; i++) {
            if (me.childNodes[i].data.propertyName == propertyName)
                return i;
        }

        return -1;
    },

    getChildByName: function (propertyName) {
        var me = this,
            index = me.indexOfProperty(propertyName);

        return index == -1 ? null : me.childNodes[index];
    },

    getChildByPath: function (path) {
        var me = this,
            path = Ext.isString(path) ? path.split('.') : path,
            rv = this;

        Ext.each(path, function (propertyName) {
            rv = rv && rv.getChildByName(propertyName);
        });

        return rv;
    }
});