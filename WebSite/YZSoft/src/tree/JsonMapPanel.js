
Ext.define('YZSoft.src.tree.JsonMapPanel', {
    extend: 'Ext.container.Container',
    requires: [
        'YZSoft.src.ast.Walk',
        'YZSoft.src.ast.ParamsParser',
        'YZSoft.src.ast.JSM.JSM2JsonConvert',
        'YZSoft.src.ast.JSM.JsonMappingReader'
    ],
    style:'border-left:solid 1px #cacbcc;border-right:solid 1px #cacbcc;z-index:999;',
    layout: 'fit',
    config: {
        fromTree: null,
        toTree: null,
        editor:null,
    },
    fromRecordHighlightCls: 'yz-jsonschema-item-highlight',

    initComponent: function () {
        var me = this;

        me.jsmParser = Ext.create('YZSoft.src.ast.JSM.Parser', {
            jsmCode: me.jsmCode
//            jsmCode: "\
//{\
//    Purchase: {\
//        Amount: payload.Purchase.Amount,\
//        Date: payload.Purchase.Date\
//    },\
//    PurchaseDetail: map(payload.PurchaseDetail, function (purchaseDetail, indexOfPurchaseDetail) {\
//        ProdName: purchaseDetail.ProdName,\
//            Supervisors: map(purchaseDetail.Supervisors, function (supervisor, indexOfSupervisor) {\
//                Price: supervisor.Price,\
//                    Qty: supervisor.Qty,\
//                        SubTotal: supervisor.SubTotal\
//            }),\
//                ProdCode: purchaseDetail.Supervisors.Price,\
//                    SubTotal: purchaseDetail.SubTotal\
//    })\
//}"
//            jsmCode: "\
//            {\
//                Purchase: {\
//            hhh: payload.Purchase.Amount == payload.Purchase.Price,\
//            ggg: -payload.Purchase.Amount,\
//            fff: ++payload.Purchase.Amount,\
//            eee: payload.Purchase.Amount&&payload.Purchase.Price,\
//            ddd: payload.Purchase.Amount&payload.Purchase.Price,\
//                    Amount: (payload.Purchase.Amount + 1) + Math.abs(payload.Purchase.Amount1,aaa+bbb,aaa(ccc),function(ddd){}),\
//            ccc: (a? 1:payload.Purchase.Amount),\
//                    Date: payload.Purchase.Date\
//                }\
//            }\
//"
//        });

//            jsmCode: "\
//            {\
//                Purchase: {\
//                    Amount: payload.Purchase.Amount,\
//                    aaa:{\
//                        Price: payload.Purchase.Price\
//                    }\
//                },\
//                PurchaseDetail: map(payload.PurchaseDetail, function (purchaseDetail, indexOfPurchaseDetail) {\
//                    ProdName: purchaseDetail.ProdName,\
//                    Supervisors: map(purchaseDetail.Supervisors, function (supervisor, indexOfSupervisor) {\
//                        Price: supervisor.Price,\
//                        Qty: supervisor.Qty,\
//                        SubTotal: supervisor.SubTotal\
//                    }),\
//                    ProdCode: purchaseDetail.Supervisors.Price,\
//                    SubTotal: purchaseDetail.SubTotal\
//                })\
//            }\
//"
//        });

//        jsmCode: "\
//            {\
//                Form: {\
//                    bbb: QueryParams.aaa \
//                },\
//                Payload: {\
//                    checked: Payload.checked,\
//                    CCC: map(Payload.BBB, function (bBB, indexOfBBB) {\
//                        'c21(1)': bBB.b11, \
//                        eee: map(bBB.eee, function (eEE, indexOfEEE) {\
//                            'e22': eEE.e11 \
//                        })\
//                    })\
//                },\
//            }\
//"
    });

        me.jsmParser.on({
            astchanged: function (ast) {
                var doc = me.editor.codeEditor.doc;

                Ext.each(doc.getAllMarks(), function (mask) {
                    mask.clear();
                });

                doc.eachLine(function (line) {
                    doc.removeLineClass(line, 'wrap', 'yz-syntax-error');
                });

                var abc = [];
                //YZSoft.src.ast.Walk.simple(ast, {
                //        ReturnStatement: function (node) {
                //            if (node.Argument.Type = "ObjectExpression") {

                //            }
                //        },
                //        Property: function (node) {
                //            //var pms = YZSoft.src.ast.ParamsParser.parse(node.Value);
                //            //var s = Ext.String.format('{0} : {1}', node.Key.Name, pms.join(' & '));
                //            //abc.push(s);
                //            //                     Ext.log(s);
                //        }

                //    });
                //var pnl = Ext.create('YZSoft.esb.designer.Panel', {
                //    region: 'center'
                //});

                var jsonMapping = YZSoft.src.ast.JSM.JSM2JsonConvert.convert(ast);
                me.updateMapping(jsonMapping);
                //abc.push(Ext.encode(jsonMapping));

                //alert(abc.join('\r\n'));
            },
            parseFailed: function (result) {
                var doc = me.editor.codeEditor.doc;

                Ext.each(doc.getAllMarks(), function (mask) {
                    mask.clear();
                });

                doc.eachLine(function (line) {
                    doc.removeLineClass(line, 'wrap', 'yz-syntax-error');
                });

                doc.addLineClass(result.LineNumber - 1, 'wrap', 'yz-syntax-error');
                doc.markText({
                    line: result.LineNumber - 1,
                    ch: 0
                }, {
                    line: result.LineNumber - 1,
                    ch:1000
                }, {
                    title: result.Description
                });
            }
        });

        me.drawContainer = Ext.create('YZSoft.src.tree.nodelink.DrawContainer', {
            bodyStyle: 'background-color:transparent;'
            //sprites: [{
            //    xclass: 'YZSoft.src.tree.nodelink.Link',
            //    fromX: 0,
            //    fromY: 0,
            //    toX: 500,
            //    toY: 500
            //}],

        });

        me.items = [{
            xtype: 'container',
            layout: 'fit',
            margin:'0 -6',
            //style:'background-color:transparent;border:solid 1px green;',
            items:[
                me.drawContainer
            ]
        }];

        me.callParent(arguments);

        me.on({
            scope:me,
            mapdrop:'onMapDrop'
        });

        //Ext.defer(function () {
        //    var a = me.getFromTree().getRootNode().childNodes[1].childNodes[0];
        //    var b = me.getToTree().getRootNode().childNodes[1].childNodes[0];
        //    var c = me.getFromTree().getRootNode().childNodes[2].childNodes[0];
        //    var d = me.getToTree().getRootNode().childNodes[2].childNodes[7].childNodes[1];
        //    var e = me.getFromTree().getRootNode().childNodes[2].childNodes[7];
        //    var f = me.getToTree().getRootNode().childNodes[2].childNodes[8];

        //    var surface = me.drawContainer.getSurface('main');

        //    surface.add(Ext.create('YZSoft.src.tree.nodelink.Link', {
        //        fromTree: me.getFromTree(),
        //        fromRecord: a,
        //        toTree: me.getToTree(),
        //        toRecord: b
        //    }));

        //    surface.add(Ext.create('YZSoft.src.tree.nodelink.Link', {
        //        fromTree: me.getFromTree(),
        //        fromRecord: c,
        //        toTree: me.getToTree(),
        //        toRecord: d
        //    }));

        //    surface.add(Ext.create('YZSoft.src.tree.nodelink.RangeLink', {
        //        fromTree: me.getFromTree(),
        //        fromRecord: e,
        //        toTree: me.getToTree(),
        //        toRecord: f
        //    }));

        //    me.drawContainer.renderFrame();
        //}, 1);

        me.editor.onCodeMirror({
            keyup: function () {
                me.jsmParser.setJsmCode(me.editor.getValue());
            }
        });

        me.editor.on({
            mapdropprocessed: function () {
                me.jsmParser.setJsmCode(me.editor.getValue());
            }
        });

        me.toTree.on({
            itemmouseenter: function (view, record) {
                var sprites = me.drawContainer.getSpritesBy(function (sprite) {
                    if (sprite.isLink || sprite.isRangeLink) {
                        return sprite.getToRecord() === record;
                    }
                });

                me.highlightLinks(sprites);
            },
            itemmouseleave: function (view, record) {
                var sprites = me.drawContainer.getSpritesBy(function (sprite) {
                    if (sprite.isLink || sprite.isRangeLink) {
                        return sprite.getToRecord() === record;
                    }
                });

                me.unhighlightLinks(sprites);
            }
        });
    },

    onMapDrop: function (fromTree, fromRecord, toTree, toRecord) {
        var me = this,
            surface = me.drawContainer.getSurface('main');

        if (fromRecord.isArray() && toRecord.isArray()) {
            surface.add(Ext.create('YZSoft.src.tree.nodelink.RangeLink', {
                fromTree: fromTree,
                fromRecord: fromRecord,
                toTree: toTree,
                toRecord: toRecord
            }));
        }
        else {
            surface.add(Ext.create('YZSoft.src.tree.nodelink.Link', {
                fromTree: fromTree,
                fromRecord: fromRecord,
                toTree: toTree,
                toRecord: toRecord
            }));
        }

        me.drawContainer.renderFrame();
    },

    deleteMapByToRecord: function (record) {
        var me = this,
            surfaces = me.drawContainer.getItems(),
            removeSprites;
        
        removeSprites = me.drawContainer.getSpritesBy(function (sprite) {
            if (sprite.isLink || sprite.isRangeLink) {
                return sprite.getToRecord() === record;
            }
        });

        Ext.each(removeSprites, function (sprite) {
            sprite.remove();
            sprite.destroy();
        });

        me.drawContainer.renderFrame();
    },

    updateMapping: function (json) {
        var me = this,
            surface = me.drawContainer.getSurface('main'),
            fromTree = me.getFromTree(),
            toTree = me.getToTree();

        me.drawContainer.removeAll(true);
        YZSoft.src.ast.JSM.JsonMappingReader.walk(json, function (path, obj, vars, ancestors) {
            if (obj.isMap)
                me.createRangeLink(path, obj, vars, ancestors);
            if (obj.isProperty)
                me.createLineLink(path, obj, vars, ancestors);
        });

        me.drawContainer.renderFrame();
    },

    getRecordFromPath: function (tree, path, separator) {
        separator = separator || '.';

        path = Ext.isString(path) ? path.split(separator):path;

        var rec = tree.getRootNode();

        Ext.each(path, function (objname) {
            rec = Ext.Array.findBy(rec.childNodes, function (childNode) {
                return childNode.data.propertyName == objname;
            });

            if (!rec)
                return false;
        });

        return rec;
    },

    createRangeLink: function (path, obj, vars, ancestors) {
        var me = this,
            surface = me.drawContainer.getSurface('main'),
            fromTree = me.getFromTree(),
            toTree = me.getToTree(),
            toRecord = me.getRecordFromPath(toTree, path),
            fromfield = obj.src,
            fromRecord;

        if (!toRecord)
            return;

        fromfield = YZSoft.src.ast.JSM.JsonMappingReader.resolveParams(fromfield, vars);
        fromRecord = me.getRecordFromPath(fromTree, fromfield);

        if (fromRecord) {
            surface.add(Ext.create('YZSoft.src.tree.nodelink.RangeLink', {
                fromTree: fromTree,
                fromRecord: fromRecord,
                toTree: toTree,
                toRecord: toRecord
            }));
        }
    },

    createLineLink: function (path, obj, vars, ancestors) {
        var me = this,
            surface = me.drawContainer.getSurface('main'),
            fromTree = me.getFromTree(),
            toTree = me.getToTree(),
            toRecord = me.getRecordFromPath(toTree, path),
            fromFields, fromRecord;

        if (!toRecord)
            return;

        Ext.each(obj.params, function (fromfield) {
            fromfield = YZSoft.src.ast.JSM.JsonMappingReader.resolveParams(fromfield, vars);
            fromRecord = me.getRecordFromPath(fromTree, fromfield);

            if (fromRecord) {
                surface.add(Ext.create('YZSoft.src.tree.nodelink.Link', {
                    fromTree: fromTree,
                    fromRecord: fromRecord,
                    toTree: toTree,
                    toRecord: toRecord
                }));
            }
        });
    },

    highlightLinks: function (sprites) {
        var me = this;

        Ext.each(sprites, function (sprite) {
            sprite.getFromRecord().addCls(me.fromRecordHighlightCls);

            if (sprite.isLink) {
                sprite.setAttributes({
                    strokeStyle: '#00a2df'
                });

                //sprite.sprites.startArrow.setAttributes({
                //    strokeStyle: '#333'
                //});

                //sprite.sprites.endArrow.setAttributes({
                //    strokeStyle: '#333'
                //});
            }

            if (sprite.isRangeLink) {
                sprite.setAttributes({
                    fillOpacity: 0.2
                });
            }
        });

        me.drawContainer.renderFrame();
    },

    unhighlightLinks: function (sprites) {
        var me = this;

        Ext.each(sprites, function (sprite) {
            sprite.getFromRecord().removeCls(me.fromRecordHighlightCls);

            if (sprite.isLink) {
                sprite.setAttributes({
                    strokeStyle: '#d7dde1'
                });

                //sprite.sprites.startArrow.setAttributes({
                //    strokeStyle: '#00a2df'
                //});

                //sprite.sprites.endArrow.setAttributes({
                //    strokeStyle: '#00a2df'
                //});
            }

            if (sprite.isRangeLink) {
                sprite.setAttributes({
                    fillOpacity: 0.1
                });
            }
        });

        me.drawContainer.renderFrame();
    }
});