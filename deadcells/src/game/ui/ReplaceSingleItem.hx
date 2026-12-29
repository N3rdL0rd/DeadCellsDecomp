// This file has been completely decompiled.
package ui;

import libs.Process as Pkg_libs_Process;
import libs.heaps.GamePad;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpritePivot;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.ControlLabel;
import ui.FlowBox;
import ui.NewItemDesc;
import ui.Process;
import ui.SynergyUIHandler;
import libs.Cooldown;
import libs.Cooldown.CdInst;
class ReplaceSingleItem extends Process {
    public static var tArrow: Float = 1.0;

    public var controller: tool.Controller.ControllerAccess;
    public var wrapper: h2d.Layers;
    public var fb: FlowBox;
    public var selection: h2d.TileGroup.ScaleGrid;
    public var source: Entity;
    public var item: tool.InventItem;
    public var oldItem: tool.InventItem;
    public var endCb: ((Bool) -> Void);
    public var isBackpack: Bool;
    public var niDesc: NewItemDesc;
    public var oiDesc: NewItemDesc;
    public var backPackSprite: h2d.Bitmap;
    public var line: HSprite;
    public var redCross: HSprite;
    public var arrowLeft: HSprite;
    public var showUIonDispose: Bool;

    public function new(source: Entity, newItem: tool.InventItem, oldItem: tool.InventItem, cb: ((Bool) -> Void), isBackpack: Bool = false) {
        this.showUIonDispose = true;
        super(Main.ME);
        this.source = source;
        this.item = newItem;
        this.endCb = cb;
        this.isBackpack = isBackpack;
        super.createRootInLayers(Main.ME.root, Const.ROOT_DP_MENU);
        pr.Game.ME.hud.hide(null);
        pr.Game.ME.modalPause();
        this.controller = Boot.ME.controller.createAccess("replaceTalisman", true);
        this.fb = FlowBox.createBoxValidationWithBiomeParam(null, cast 2, cast 4);
        this.root.addChild(this.fb);
        this.wrapper = new h2d.Layers(this.fb);
        var zzSmooth0: Null<Bool> = null;
        var wrapper2: h2d.Object<Dynamic> = this.wrapper;
        var hSprite: HSprite = new HSprite(Assets.ui, "walterWhite", 0);
        if (wrapper2 != null) {
            wrapper2.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = 0.0;
        pivot2.centerFactorY = 0.0;
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (zzSmooth0 != null) {
            hSprite.smooth = zzSmooth0;
        }
        this.line = hSprite;
        var layoutKey: String = "co_alphaLine";
        var v02: Null<Float> = (cast Data.gui.byId.get(layoutKey) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + layoutKey;
        }
        this.line.alpha = cast(v02, Float);
        if (isBackpack) {
            var backpackTile: h2d.Tile = Assets.ui.getTile("btnBackpack");
            backpackTile.dx = -Std.int(1.25 * backpackTile.width);
            backpackTile.dy = -Std.int(0.1 * backpackTile.height);
            this.backPackSprite = new h2d.Bitmap(backpackTile, this.wrapper);
            var backPackSprite2: h2d.Bitmap = this.backPackSprite;
            var var130: Float = Main.ME.pixelScale * 1.5;
            backPackSprite2.posChanged = true;
            backPackSprite2.scaleX = var130;
            backPackSprite2.posChanged = true;
            backPackSprite2.scaleY = var130;
            this.wrapper.addChild(this.backPackSprite);
        }
        this.oldItem = oldItem;
        this.niDesc = new NewItemDesc(this, this.item, this.wrapper, true);
        this.oiDesc = new NewItemDesc(this, oldItem, this.wrapper);
        SynergyUIHandler.setExcludedItems([oldItem]);
        this.oiDesc.alpha = 0.5;
        var var46: Null<Float> = 0.5;
        var var58: Null<Float> = 0.5;
        var wrapper3: h2d.Object<Dynamic> = this.wrapper;
        if (var58 == null) {
            var58 = 0.0;
        }
        if (var46 == null) {
            var46 = 0.0;
        }
        var zzSmooth1: Null<Bool> = null;
        var hSprite3: HSprite = new HSprite(Assets.ui, "redCross", 0);
        if (wrapper3 != null) {
            wrapper3.addChild(hSprite3);
        }
        var pivot3: SpritePivot = hSprite3.pivot;
        pivot3.centerFactorX = cast(var46, Float);
        pivot3.centerFactorY = cast(var58, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (zzSmooth1 != null) {
            hSprite3.smooth = zzSmooth1;
        }
        this.redCross = hSprite3;
        this.selection = new h2d.TileGroup.ScaleGrid(Assets.ui.getTile("boxSelect"), 8, 8, null);
        this.wrapper.addChild(this.selection);
        var var167: Null<Float> = 0.5;
        var var67: Null<Float> = 0.5;
        var wrapper4: h2d.Object<Dynamic> = this.wrapper;
        if (var67 == null) {
            var67 = 0.0;
        }
        if (var167 == null) {
            var167 = 0.0;
        }
        var zzSmooth2: Null<Bool> = null;
        var hSprite2: HSprite = new HSprite(Assets.ui, "arrowDown", 0);
        if (wrapper4 != null) {
            wrapper4.addChild(hSprite2);
        }
        var pivot4: SpritePivot = hSprite2.pivot;
        pivot4.centerFactorX = cast(var167, Float);
        pivot4.centerFactorY = cast(var67, Float);
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        if (zzSmooth2 != null) {
            hSprite2.smooth = zzSmooth2;
        }
        this.arrowLeft = hSprite2;
        var var184: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }> = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(3);
        var184[0] = cast { acts: [10, 12, 26, 27], label: Lang.t.get("Défiler", null), cond: function(): Bool {
        var arg0NiDesc: NewItemDesc = this.niDesc;
        if (!((arg0NiDesc.scrollableMask == null ? false : arg0NiDesc.scrollableContentHeight > arg0NiDesc.scrollableMask.height))) {
            var arg0OiDesc: NewItemDesc = this.oiDesc;
            if (arg0OiDesc.scrollableMask == null) {
                return false;
            }
            return arg0OiDesc.scrollableContentHeight > arg0OiDesc.scrollableMask.height;
        }
        return true;
    } };
        var184[1] = cast { acts: [14], label: Lang.t.get("Valider", null), cond: (null : (Void -> Bool)) };
        var184[2] = cast { acts: [16], label: Lang.t.get("Retour", null), cond: (null : (Void -> Bool)) };
        super.createControlLabel(cast hl.types.ArrayObj.alloc(var184));
        Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_select.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
        this.onResize();
        var fb2: FlowBox = this.fb;
        var stageHei: Int;
        stageHei = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        fb2.posChanged = true;
        fb2.y -= stageHei;
        this.fControlLabel.alpha = 0.0;
        
        
        
        

        var _tween: Tween = this.tw.create_(function(): Dynamic { return this.fb.y; }, function(_setV: Dynamic) {
        var arg0Fb: FlowBox = this.fb;
        arg0Fb.posChanged = true;
        arg0Fb.y = cast(_setV, Float);
    }, null, this.fb.y + ((Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height())), TType.TBurnIn, 150.0);
        _tween.onEnd = function() {
        
        
        
        

        var _tween: Tween = Tweenie.inlineL357(this.tw, function(): Dynamic { return this.fControlLabel.alpha; }, function(_setV: Dynamic): Void { this.fControlLabel.alpha = cast(_setV, Float); }, null, 1.0, 100.0);
    };
    }

    public function showArrow(): Void {
        var cd2: Cooldown = this.cd;
        cd2._setCd(197132288, ReplaceSingleItem.tArrow * this.cd.baseFps, false, null);
        var m: Int = 15;
        var arrowLeft2: HSprite = this.arrowLeft;
        arrowLeft2.posChanged = true;
        arrowLeft2.x = this.oiDesc.x + this.oiDesc.wid * 0.5;
        var tw2: Tweenie = this.tw;
        var var85: Int = (this.fb.get_innerHeight() >> 1) - Std.int(this.get_pixelScale() * m);
        var var88: Int = this.fb.get_innerHeight() >> 1;
        var var92: Float = this.get_pixelScale() * m;
        
        
        
        

        var var34: Null<Float> = (var85 : Float);
        var var35: Int = Std.int(var92);
        var var36: TType = TType.TLinear;
        var _tween: Tween = tw2.create_(function(): Dynamic { return this.arrowLeft.y; }, function(_setV: Dynamic) {
        var arg0ArrowLeft: HSprite = this.arrowLeft;
        arg0ArrowLeft.posChanged = true;
        arg0ArrowLeft.y = cast(_setV, Float);
    }, var34, var88 + var35, var36, ReplaceSingleItem.tArrow * 1000.0);
        var tw3: Tweenie = this.tw;
        
        
        
        

        _tween = tw3.create_(function(): Dynamic { return this.arrowLeft.alpha; }, function(_setV: Dynamic): Void { this.arrowLeft.alpha = cast(_setV, Float); }, cast 0, 1.0, TType.TLinear, ReplaceSingleItem.tArrow * 1000.0);
    }

    public function onValidate(): Void {
        this.cd._setCd(33554432, 0.3 * this.cd.baseFps, false, null);
        if (this.oldItem != null) {
            this.item.posID = this.oldItem.posID;
        } else {
            if (this.isBackpack) {
                this.item.posID = 2;
            } else {
                throw "Illegal ReplaceSingleItem UI: no item to replace (and not in backpack).";
            }
        }
        if (this.oldItem != null) {
            var i: tool.InventItem = pr.Game.ME.hero.dropAndUpdateItem(this.oldItem);
            (new en.inter.ItemDrop(this.source._level, pr.Game.ME.hero.cx, pr.Game.ME.hero.cy, i, false, false)).init();
        }
        this.endCb(true);
        pr.Game.ME.hero.onEquipedItemsChange();
        this.cd._setCd(33554432, 0.3 * this.cd.baseFps, false, null);
        SynergyUIHandler.resetIncludedAndExcluded();
        this.tw.create_(function(): Dynamic { return this.fControlLabel.alpha; }, function(cd2: Dynamic): Void { this.fControlLabel.alpha = cast(cd2, Float); }, null, 0.0, null, 100.0);
        this.tw.create_(function(): Dynamic { return this.fb.y; }, function(cd2: Dynamic) {
        var arg0Fb: FlowBox = this.fb;
        arg0Fb.posChanged = true;
        arg0Fb.y = cast(cd2, Float);
    }, null, this.fb.y - (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height()), TType.TBurnIn, 150.0).onEnd = function(): Void { this.destroyed = true; };
        if (pr.Game.ME != null) {
            pr.Game.ME.resume();
        }
        if (this.controller != null) {
            this.controller.dispose();
        }
        this.controller = null;
        this.endCb(false);
    }

    public override function onDispose(): Void {
        super.onDispose();
        if (this.controller != null) {
            this.controller.dispose();
        }
        this.controller = null;
        if (pr.Game.ME != null && this.showUIonDispose) {
            pr.Game.ME.hud.show(null);
        }
    }

    public override function onResize(): Void {
        inline function setPos(o: h2d.Object<Dynamic>, x: Float, y: Float): Void {
            o.posChanged = true;
            o.x = x;
            o.posChanged = true;
            o.y = y;
        }
        super.onResize();
        this.niDesc.onResize();
        this.oiDesc.onResize();
        var wid: Int = Std.int(this.oiDesc.wid + Std.int(this.get_pixelScale() * 10.0));
        var hei: Int = Std.int(this.oiDesc.hei + this.niDesc.hei + Std.int(this.get_pixelScale() * 10.0));
        var line2: HSprite = this.line;
        line2.posChanged = true;
        line2.scaleX = wid;
        var line4: HSprite = this.line;
        var pixelScale2: Float = this.get_pixelScale();
        line4.posChanged = true;
        line4.scaleY = pixelScale2;
        var line5: HSprite = this.line;
        var line3: HSprite = this.line;
        var var28: h2d.col.IPoint;
        if (!line3.destroyed && line3.lib != null && line3.groupName != null && line3.frameData != null) {
            var frameData2: FrameData = line3.frameData;
            line3.rawTile.setPosition(frameData2.x, frameData2.y);
            line3.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            var28 = new h2d.col.IPoint();
            if (line3.pivot.isUsingCoord()) {
                var28.x = -Std.int(line3.pivot.coordX + realX2);
                var28.y = -Std.int(line3.pivot.coordY + realY2);
            } else {
                if (line3.pivot.isUsingFactor()) {
                    var28.x = -Std.int(realWid2 * line3.pivot.centerFactorX + realX2);
                    var28.y = -Std.int(realHei2 * line3.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = line3.rawTile.width;
            var rawTileHeight: Float = line3.rawTile.height;
            var28 = new h2d.col.IPoint();
            if (line3.pivot.isUsingCoord()) {
                var28.x = -Std.int(line3.pivot.coordX);
                var28.y = -Std.int(line3.pivot.coordY);
            } else {
                if (line3.pivot.isUsingFactor()) {
                    var28.x = -Std.int(rawTileWidth * line3.pivot.centerFactorX);
                    var28.y = -Std.int(rawTileHeight * line3.pivot.centerFactorY);
                }
            }
        }
        line3.rawTile.dx = var28.x;
        line3.rawTile.dy = var28.y;
                setPos(line5, 0.0, Std.int(hei - line3.rawTile.height * this.line.scaleY) >> 1);
        if (this.backPackSprite != null) {
            var backPackSprite2: h2d.Bitmap = this.backPackSprite;
            var var160: Float = Main.ME.pixelScale * 1.5;
            backPackSprite2.posChanged = true;
            backPackSprite2.scaleX = var160;
            backPackSprite2.posChanged = true;
            backPackSprite2.scaleY = var160;
            var backPackSprite3: h2d.Bitmap = this.backPackSprite;
            backPackSprite3.posChanged = true;
            backPackSprite3.x = this.line.x;
            backPackSprite3.posChanged = true;
            backPackSprite3.y = this.line.y;
        }
        var oiDesc2: NewItemDesc = this.oiDesc;
        oiDesc2.posChanged = true;
        oiDesc2.x = wid - this.oiDesc.wid >> 1;
        oiDesc2.posChanged = true;
        oiDesc2.y = hei - this.oiDesc.hei;
        var niDesc2: NewItemDesc = this.niDesc;
        var oiDescX: Float = this.oiDesc.x;
        var var188: Int = (hei >> 1) - this.niDesc.hei;
        var var42: Int = Std.int(this.get_pixelScale() * 3.0);
        niDesc2.posChanged = true;
        niDesc2.x = oiDescX;
        niDesc2.posChanged = true;
        niDesc2.y = var188 - var42;
        var arrowLeft2: HSprite = this.arrowLeft;
        var pixelScale3: Float = this.get_pixelScale();
        arrowLeft2.posChanged = true;
        arrowLeft2.scaleX = pixelScale3;
        arrowLeft2.posChanged = true;
        arrowLeft2.scaleY = pixelScale3;
        var redCross2: HSprite = this.redCross;
        var pixelScale4: Float = this.get_pixelScale();
        redCross2.posChanged = true;
        redCross2.scaleX = pixelScale4;
        redCross2.posChanged = true;
        redCross2.scaleY = pixelScale4;
        var redCross3: HSprite = this.redCross;
        redCross3.posChanged = true;
        redCross3.x = this.oiDesc.x + (this.oiDesc.wid >> 1);
        redCross3.posChanged = true;
        redCross3.y = this.oiDesc.y + (this.oiDesc.hei >> 1);
        var nextSelX: Float = this.selection.parent.globalToLocal(this.oiDesc.localToGlobal(null)).x;
        var nextSelY: Float = this.selection.parent.globalToLocal(this.oiDesc.localToGlobal(null)).y;
        var selection3: h2d.TileGroup.ScaleGrid = this.selection;
        var pixelScale5: Float = this.get_pixelScale();
        selection3.posChanged = true;
        selection3.scaleX = pixelScale5;
        selection3.posChanged = true;
        selection3.scaleY = pixelScale5;
        var selection4: h2d.TileGroup.ScaleGrid = this.selection;
        var var247: Float = nextSelX - Std.int(this.get_pixelScale() * 4.0);
        var var254: Float = nextSelY - Std.int(this.get_pixelScale() * 4.0);
        selection4.posChanged = true;
        selection4.x = var247;
        selection4.posChanged = true;
        selection4.y = var254;
        var selection5: h2d.TileGroup.ScaleGrid = this.selection;
        selection5.set_width(Std.int((this.oiDesc.wid + (Std.int(this.get_pixelScale() * 7.0))) / (this.get_pixelScale())));
        var selection2: h2d.TileGroup.ScaleGrid = this.selection;
        selection2.set_height(Std.int((this.oiDesc.hei + (Std.int(this.get_pixelScale() * 7.0))) / (this.get_pixelScale())));
        this.fb.reflow();
        var fb2: FlowBox = this.fb;
        var var51: Float = Std.int(((Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width())) - wid) >> 1;
        var var298: Int = Std.int(this.fControlLabel.y - hei) >> 1;
        fb2.posChanged = true;
        fb2.x = var51;
        fb2.posChanged = true;
        fb2.y = var298;
        this.showArrow();
    }

    public override function update(): Void {
        inline function setY(o: h2d.Layers, v: Float): Void {
            o.posChanged = true;
            o.y = v;
        }
        super.update();
        if (!this.cd.fastCheck.exists(33554432) && this.controller != null) {
            var controller5: tool.Controller.ControllerAccess = this.controller;
            var var157: Bool = controller5.isDown(27);
            var var238: Bool;
            if (!var157) {
                var controller2: tool.Controller.ControllerAccess;
                controller2 = this.controller;
                var238 = controller2.isDown(12);
            } else {
                var238 = true;
            }
            var var430: Bool;
            if (!var238) {
                {
                var controller6: tool.Controller.ControllerAccess;
                controller6 = this.controller;
                var var245: Int;
                var245 = (Main.ME.options.invertCameraMovements ? -1 : 1);
                var cameraSticks: Array<Int>;
                cameraSticks = controller6.getCameraSticks(true);
                var rightDeadZone2: Null<Float>;
                rightDeadZone2 = controller6.rightDeadZone;
                var var262: Float = controller6.axisValue(31, 29, cameraSticks, rightDeadZone2, var245);
                var430 = var262 < 0.0;
                }
            } else {
                var430 = true;
            }
            if (var430) {
                var niDesc2: NewItemDesc;
                niDesc2 = this.niDesc;
                var var431: Bool;
                var431 = niDesc2.scrollableMask == null ? false : niDesc2.scrollableContentHeight > niDesc2.scrollableMask.height;
                if (var431) {
                    var scrollableContent2: h2d.Layers;
                    scrollableContent2 = niDesc2.scrollableContent;
                    setY(scrollableContent2, (scrollableContent2.y - Std.int(niDesc2.get_pixelScale() * 5.0)));
                    if (niDesc2.scrollableContent.y > 0.0) {
                        var scrollableContent3: h2d.Layers;
                        scrollableContent3 = niDesc2.scrollableContent;
                        scrollableContent3.posChanged = true;
                        scrollableContent3.y = 0.0;
                    }
                    if ((niDesc2.scrollableContent.y + niDesc2.scrollableContentHeight) < niDesc2.scrollableMask.height) {
                        var scrollableContent4: h2d.Layers;
                        scrollableContent4 = niDesc2.scrollableContent;
                        scrollableContent4.posChanged = true;
                        scrollableContent4.y = niDesc2.scrollableMask.height - niDesc2.scrollableContentHeight;
                    }
                }
                var oiDesc2: NewItemDesc;
                oiDesc2 = this.oiDesc;
                var var466: Bool;
                var466 = oiDesc2.scrollableMask == null ? false : oiDesc2.scrollableContentHeight > oiDesc2.scrollableMask.height;
                if (var466) {
                    var scrollableContent5: h2d.Layers;
                    scrollableContent5 = oiDesc2.scrollableContent;
                    setY(scrollableContent5, (scrollableContent5.y - Std.int(oiDesc2.get_pixelScale() * 5.0)));
                    if (oiDesc2.scrollableContent.y > 0.0) {
                        var scrollableContent6: h2d.Layers;
                        scrollableContent6 = oiDesc2.scrollableContent;
                        scrollableContent6.posChanged = true;
                        scrollableContent6.y = 0.0;
                    }
                    if ((oiDesc2.scrollableContent.y + oiDesc2.scrollableContentHeight) < oiDesc2.scrollableMask.height) {
                        var scrollableContent7: h2d.Layers;
                        scrollableContent7 = oiDesc2.scrollableContent;
                        scrollableContent7.posChanged = true;
                        scrollableContent7.y = oiDesc2.scrollableMask.height - oiDesc2.scrollableContentHeight;
                    }
                }
            }
            var controller7: tool.Controller.ControllerAccess = this.controller;
            var var580: Bool = controller7.isDown(26);
            var var663: Bool;
            if (!var580) {
                var controller3: tool.Controller.ControllerAccess;
                controller3 = this.controller;
                var663 = controller3.isDown(10);
            } else {
                var663 = true;
            }
            var var877: Bool;
            if (!var663) {
                {
                var controller8: tool.Controller.ControllerAccess;
                controller8 = this.controller;
                var var673: Int;
                var673 = (Main.ME.options.invertCameraMovements ? -1 : 1);
                var cameraSticks2: Array<Int>;
                cameraSticks2 = controller8.getCameraSticks(true);
                var rightDeadZone3: Null<Float>;
                rightDeadZone3 = controller8.rightDeadZone;
                var var692: Float = controller8.axisValue(31, 29, cameraSticks2, rightDeadZone3, var673);
                var877 = var692 > 0.0;
                }
            } else {
                var877 = true;
            }
            if (var877) {
                var niDesc3: NewItemDesc;
                niDesc3 = this.niDesc;
                var var880: Bool;
                var880 = niDesc3.scrollableMask == null ? false : niDesc3.scrollableContentHeight > niDesc3.scrollableMask.height;
                if (var880) {
                    var scrollableContent8: h2d.Layers;
                    scrollableContent8 = niDesc3.scrollableContent;
                    setY(scrollableContent8, (scrollableContent8.y + Std.int(niDesc3.get_pixelScale() * 5.0)));
                    if (niDesc3.scrollableContent.y > 0.0) {
                        var scrollableContent9: h2d.Layers;
                        scrollableContent9 = niDesc3.scrollableContent;
                        scrollableContent9.posChanged = true;
                        scrollableContent9.y = 0.0;
                    }
                    if ((niDesc3.scrollableContent.y + niDesc3.scrollableContentHeight) < niDesc3.scrollableMask.height) {
                        var scrollableContent10: h2d.Layers;
                        scrollableContent10 = niDesc3.scrollableContent;
                        scrollableContent10.posChanged = true;
                        scrollableContent10.y = niDesc3.scrollableMask.height - niDesc3.scrollableContentHeight;
                    }
                }
                var oiDesc3: NewItemDesc;
                oiDesc3 = this.oiDesc;
                var var916: Bool;
                var916 = oiDesc3.scrollableMask == null ? false : oiDesc3.scrollableContentHeight > oiDesc3.scrollableMask.height;
                if (var916) {
                    var scrollableContent11: h2d.Layers;
                    scrollableContent11 = oiDesc3.scrollableContent;
                    setY(scrollableContent11, (scrollableContent11.y + Std.int(oiDesc3.get_pixelScale() * 5.0)));
                    if (oiDesc3.scrollableContent.y > 0.0) {
                        var scrollableContent12: h2d.Layers;
                        scrollableContent12 = oiDesc3.scrollableContent;
                        scrollableContent12.posChanged = true;
                        scrollableContent12.y = 0.0;
                    }
                    if ((oiDesc3.scrollableContent.y + oiDesc3.scrollableContentHeight) < oiDesc3.scrollableMask.height) {
                        var scrollableContent13: h2d.Layers;
                        scrollableContent13 = oiDesc3.scrollableContent;
                        scrollableContent13.posChanged = true;
                        scrollableContent13.y = oiDesc3.scrollableMask.height - oiDesc3.scrollableContentHeight;
                    }
                }
            }
            var controller9: tool.Controller.ControllerAccess = this.controller;
            var var1030: Bool = controller9.isPressed(14);
            if (var1030) {
                this.onValidate();
            } else {
                var controller4: tool.Controller.ControllerAccess;
                controller4 = this.controller;
                var var1113: Bool = controller4.isPressed(16);
                if (var1113) {
                    Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_back.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
                    this.cd._setCd(33554432, 0.3 * this.cd.baseFps, false, null);
                    SynergyUIHandler.resetIncludedAndExcluded();
                    

                    
                    
                    

                    

                    this.tw.create_(function(): Dynamic { return this.fControlLabel.alpha; }, function(var1: Dynamic): Void { this.fControlLabel.alpha = cast(var1, Float); }, null, 0.0, null, 100.0);
                    

                    
                    
                    

                    

                    this.tw.create_(function(): Dynamic { return this.fb.y; }, function(var1: Dynamic) {
        var arg0Fb: FlowBox = this.fb;
        arg0Fb.posChanged = true;
        arg0Fb.y = cast(var1, Float);
    }, null, this.fb.y - (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height()), TType.TBurnIn, 150.0).onEnd = function(): Void { this.destroyed = true; };
                    if (pr.Game.ME != null) {
                        pr.Game.ME.resume();
                    }
                    if (this.controller != null) {
                        this.controller.dispose();
                    }
                    this.controller = null;
                    this.endCb(false);
                }
            }
        }
        if (!this.cd.fastCheck.exists(197132288)) {
            this.showArrow();
        }
    }
}
