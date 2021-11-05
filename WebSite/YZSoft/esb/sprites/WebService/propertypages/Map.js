
Ext.define('YZSoft.esb.sprites.webservice.propertypages.Map', {
    extend: 'Ext.container.Container',
    style: 'background-color:#f4f5f6;',

    constructor: function (config) {
        var me = this,
            cfg;

        me.store1 = Ext.create('YZSoft.src.data.JsonSchemaStore', {
            root: {
                propertyName: '根',
                expanded: true,
                "type": "object",
                "title": "schema",
                "properties": {
                    QueryParams: {
                        "type": "object",
                        "properties": {
                            aaa: {
                                type: 'string'
                            }
                        }
                    },
                    Form: {
                        "type": "object",
                        "properties": {
                            bbb: {
                                type: 'string'
                            }
                        }
                    },
                    Payload: {
                        "type": "object",
                        "properties": {
                            "checked": {
                                "$id": "/properties/checked",
                                "type": "boolean",
                                "title": "The Checked Schema",
                                "default": false,
                                "examples": [
                                    false
                                ]
                            },
                            "dimensions": {
                                "$id": "/properties/dimensions",
                                "type": "object",
                                "title": "The Dimensions Schema",
                                "required": [
                                    "width",
                                    "height"
                                ],
                                "properties": {
                                    "width": {
                                        "$id": "/properties/dimensions/properties/width",
                                        "type": "integer",
                                        "title": "The Width Schema",
                                        "default": 0,
                                        "examples": [
                                            5
                                        ]
                                    },
                                    "height": {
                                        "$id": "/properties/dimensions/properties/height",
                                        "type": "integer",
                                        "title": "The Height Schema",
                                        "default": 0,
                                        "examples": [
                                            10
                                        ]
                                    }
                                }
                            },
                            "id": {
                                "$id": "/properties/id",
                                "type": "integer",
                                "title": "The Id Schema",
                                "default": 0,
                                "examples": [
                                    1
                                ]
                            },
                            "name": {
                                "$id": "/properties/name",
                                "type": "string",
                                "title": "The Name Schema",
                                "default": "",
                                "examples": [
                                    "A green door"
                                ],
                                "pattern": "^(.*)$"
                            },
                            "price": {
                                "$id": "/properties/price",
                                "type": "number",
                                "title": "The Price Schema",
                                "default": 0.0,
                                "examples": [
                                    12.5
                                ]
                            },
                            "tags": {
                                "$id": "/properties/tags",
                                "type": "array",
                                "title": "The Tags Schema",
                                "items": {
                                    "$id": "/properties/tags/items",
                                    "type": "string",
                                    "title": "The 0 Schema",
                                    "default": "",
                                    "examples": [
                                        "home",
                                        "green"
                                    ],
                                    "pattern": "^(.*)$"
                                }
                            },
                            "AAA": {
                                "type": "array",
                                "items": [
                                    {
                                        "type": "number"
                                    },
                                    {
                                        "type": "string"
                                    },
                                    {
                                        "type": "object",
                                        "properties": {
                                            "prop": {
                                                "type": "string"
                                            },
                                            "prop(1)": {
                                                "type": "string"
                                            }
                                        }
                                    }
                                ]
                            },
                            "BBB": {
                                "type": "array",
                                "items": [
                                    {
                                        "type": "object",
                                        "properties": {
                                            "b11": {
                                                "type": "string"
                                            },
                                            "b12(1)": {
                                                "type": "string"
                                            },
                                            "eee": {
                                                "type": "array",
                                                "items": {
                                                    "type": "object",
                                                    "properties": {
                                                        "e11": {
                                                            "type": "string"
                                                        },
                                                        "e12": {
                                                            "type": "string"
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                ]
                            },
                            "CCC": {
                                "type": "array",
                                "items": {
                                    "type": "object",
                                    "properties": {
                                        "prop": {
                                            "type": "string"
                                        },
                                        "prop(1)": {
                                            "type": "string"
                                        }
                                    }
                                }
                            },
                            "DDD": {
                                "type": "array",
                                "items": {
                                    "type": "array",
                                    "items": {
                                        "type": "string"
                                    }
                                }
                            },
                            "EEE": {
                                "type": "array",
                                "items": [
                                    {
                                        "type": "string"
                                    }
                                ]
                            },
                            "FFF": {
                                "type": "array",
                                "items": {
                                    "type": "array",
                                    "items": [
                                        {
                                            "type": "string"
                                        }
                                    ]
                                }
                            },
                            "name2": {
                                "type": "string",
                                "title": "The Name Schema",
                                "default": "",
                                "examples": [
                                    "A green door"
                                ],
                                "pattern": "^(.*)$"
                            }
                        }
                    }
                }
            }
        });

        me.tree1 = Ext.create('Ext.tree.Panel', {
            cls: 'yz-tree-jsonschema',
            border: false,
            store: me.store1,
            rootVisible: true,
            useArrows: true,
            hideHeaders: true,
            width: 300,
            listeners: {
                itemcontextmenu: function (view, record, item, index, e, eOpts) {
                    var tree = this,
                        menu;

                    e.stopEvent();

                    menu = {
                        $new: {
                            iconCls: 'yz-glyph yz-glyph-new',
                            text: '新增',
                            handler: function () {
                                record.parentNode.insertChild(0, {
                                    text: 'aaa'
                                });
                            }
                        },
                        $delete: {
                            iconCls: 'yz-glyph yz-glyph-delete',
                            text: RS.$('All_Delete'),
                            handler: function () {
                                tree.getStore().remove(record);
                                tree.fireEvent('yzrecordremove', tree, record);
                            }
                        }
                    };

                    menu = Ext.create('Ext.menu.Menu', {
                        margin: '0 0 10 0',
                        items: [
                            menu.$new,
                            menu.$delete
                        ]
                    });

                    menu.showAt(e.getXY());
                    menu.focus();

                },
                itemdblclick1: function (view, record, item, index, e, eOpts) {
                    //var tree = this;
                    //tree.getStore().remove(record);
                    //record.destroy();
                    //tree.fireEvent('recorddestroy', tree, record);

                    record.parentNode.insertChild(0, {
                        text: 'aaa'
                    });
                }
            }
        });

        me.store2 = Ext.create('YZSoft.src.data.JsonSchemaStore', {
            root: {
                propertyName: '根',
                expanded: true,
                "type": "object",
                "title": "schema",
                "properties": {
                    QueryParams: {
                        "type": "object",
                        "properties": {
                            aaa: {
                                type: 'string'
                            }
                        }
                    },
                    Form: {
                        "type": "object",
                        "properties": {
                            bbb: {
                                type: 'string'
                            }
                        }
                    },
                    Payload: {
                        "type": "object",
                        "properties": {
                            "checked": {
                                "$id": "/properties/checked",
                                "type": "boolean",
                                "title": "The Checked Schema",
                                "default": false,
                                "examples": [
                                    false
                                ]
                            },
                            "dimensions": {
                                "$id": "/properties/dimensions",
                                "type": "object",
                                "title": "The Dimensions Schema",
                                "required": [
                                    "width",
                                    "height"
                                ],
                                "properties": {
                                    "width": {
                                        "$id": "/properties/dimensions/properties/width",
                                        "type": "integer",
                                        "title": "The Width Schema",
                                        "default": 0,
                                        "examples": [
                                            5
                                        ]
                                    },
                                    "height": {
                                        "$id": "/properties/dimensions/properties/height",
                                        "type": "integer",
                                        "title": "The Height Schema",
                                        "default": 0,
                                        "examples": [
                                            10
                                        ]
                                    }
                                }
                            },
                            "id": {
                                "$id": "/properties/id",
                                "type": "integer",
                                "title": "The Id Schema",
                                "default": 0,
                                "examples": [
                                    1
                                ]
                            },
                            "name": {
                                "$id": "/properties/name",
                                "type": "string",
                                "title": "The Name Schema",
                                "default": "",
                                "examples": [
                                    "A green door"
                                ],
                                "pattern": "^(.*)$"
                            },
                            "price": {
                                "$id": "/properties/price",
                                "type": "number",
                                "title": "The Price Schema",
                                "default": 0.0,
                                "examples": [
                                    12.5
                                ]
                            },
                            "tags": {
                                "$id": "/properties/tags",
                                "type": "array",
                                "title": "The Tags Schema",
                                "items": {
                                    "$id": "/properties/tags/items",
                                    "type": "string",
                                    "title": "The 0 Schema",
                                    "default": "",
                                    "examples": [
                                        "home",
                                        "green"
                                    ],
                                    "pattern": "^(.*)$"
                                }
                            },
                            "AAA": {
                                "type": "array",
                                "items": [
                                    {
                                        "type": "number"
                                    },
                                    {
                                        "type": "string"
                                    },
                                    {
                                        "type": "object",
                                        "properties": {
                                            "prop": {
                                                "type": "string"
                                            },
                                            "prop(1)": {
                                                "type": "string"
                                            }
                                        }
                                    }
                                ]
                            },
                            "BBB": {
                                "type": "array",
                                "items": [
                                    {
                                        "type": "object",
                                        "properties": {
                                            "prop": {
                                                "type": "string"
                                            },
                                            "prop(1)": {
                                                "type": "string"
                                            }
                                        }
                                    }
                                ]
                            },
                            "CCC": {
                                "type": "array",
                                "items": {
                                    "type": "object",
                                    "properties": {
                                        "c21": {
                                            "type": "string"
                                        },
                                        "c22(1)": {
                                            "type": "string"
                                        },
                                        "eee": {
                                            "type": "array",
                                            "items": {
                                                "type": "object",
                                                "properties": {
                                                    "e21": {
                                                        "type": "string"
                                                    },
                                                    "e22": {
                                                        "type": "string"
                                                    }
                                                }
                                            }
                                        },
                                        "c23": {
                                            "type": "string"
                                        }
                                    }
                                }
                            },
                            "DDD": {
                                "type": "array",
                                "items": {
                                    "type": "array",
                                    "items": {
                                        "type": "string"
                                    }
                                }
                            },
                            "EEE": {
                                "type": "array",
                                "items": [
                                    {
                                        "type": "string"
                                    }
                                ]
                            },
                            "FFF": {
                                "type": "array",
                                "items": {
                                    "type": "array",
                                    "items": [
                                        {
                                            "type": "string"
                                        }
                                    ]
                                }
                            },
                            "name2": {
                                "type": "string",
                                "title": "The Name Schema",
                                "default": "",
                                "examples": [
                                    "A green door"
                                ],
                                "pattern": "^(.*)$"
                            }
                        }
                    }
                }
            }
        });

        me.tree2 = Ext.create('Ext.tree.Panel', {
            cls: 'yz-tree-jsonschema',
            border: false,
            store: me.store2,
            rootVisible: true,
            useArrows: true,
            hideHeaders: true,
            width: 300,
            listeners: {
                itemcontextmenu: function (view, record, item, index, e, eOpts) {
                    var tree = this,
                        menu;

                    e.stopEvent();

                    menu = {
                        $delete: {
                            iconCls: 'yz-glyph yz-glyph-delete',
                            text: '刪除映射',
                            handler: function () {
                                me.map.deleteMapByToRecord(record);
                                me.editor.deleteProperty(record.getMemberPath());
                            }
                        }
                    };

                    menu = Ext.create('Ext.menu.Menu', {
                        margin: '0 0 10 0',
                        items: [
                            menu.$delete
                        ]
                    });

                    menu.showAt(e.getXY());
                    menu.focus();
                }
            }
        });

        var jsmCode = "\
function aaa(){\r\n\
};\r\n\
\r\n\
var $result = {\r\n\
    Form: {\r\n\
        bbb: QueryParams.aaa \r\n\
    }, \r\n\
    Payload: {\r\n\
        checked: Payload.checked,\r\n\
        CCC: map(Payload.BBB, function (bBB, indexOfBBB) {\r\n\
            return {\r\n\
                'c21(1)': bBB.b11, \r\n\
                eee: map(bBB.eee, function (eEE, indexOfEEE) {\r\n\
                    return {\r\n\
                        'e22': eEE.e11\r\n\
                    };\r\n\
                })\r\n\
            };\r\n\
        })\r\n\
    }\r\n\
}";

        var jsmCode = "\
function aaa(){\r\n\
};\r\n\
\r\n\
var $result = {\r\n\
    Form: {\r\n\
        bbb: QueryParams.aaa \r\n\
    }, \r\n\
    Payload: {\r\n\
        checked: Payload.checked\r\n\
    }\r\n\
}";

        var jsmCode = "\
function aaa(){\r\n\
};\r\n\
\r\n\
var $result = {\r\n\
    Form: {\r\n\
        bbb: QueryParams.aaa \r\n\
    }, \r\n\
    Payload: {\r\n\
        checked: Payload.checked,\r\n\
        CCC: map(Payload.BBB, function (bBB, indexOfBBB) {\r\n\
            return {\r\n\
                eee: [{\r\n\
                    e21: bBB.b11\r\n\
                }]\r\n\
            };\r\n\
        })\r\n\
    }\r\n\
}";

        me.editor = Ext.create('YZSoft.src.form.field.codemirror.JSM', {
            cls: 'yz-form-field-noborder',
            style: 'border-left:solid 1px #d0d0d0;',
            flex: 2,
            enableKeyEvents:true,
            value: jsmCode,
            codemirror: {
                lineNumbers: false
            }
        });

        me.map = Ext.create('YZSoft.src.tree.JsonMapPanel', {
            flex:1,
            fromTree: me.tree1,
            toTree: me.tree2,
            editor: me.editor,
            jsmCode: jsmCode,
            border:true
        });

        me.selectionManager = Ext.create('YZSoft.src.tree.nodelink.RecordSelection', {
            srcTree: me.tree1,
            tagTree: me.tree2
        });

        me.editor.relayEvents(me.selectionManager, ['mapdrop']);
        me.map.relayEvents(me.selectionManager, ['mapdrop']);

        cfg = {
            layout: {
                type: 'hbox',
                align:'stretch'
            },
            items: [me.tree1, me.map, me.tree2, me.editor]
        };

        Ext.apply(cfg, config);
        me.callParent([cfg]);
    }
});