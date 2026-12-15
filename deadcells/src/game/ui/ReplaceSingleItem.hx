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
        var var249: Int;
        var var92: (Void -> Float);
        var var94: ((Float) -> Void);
        var var262: Int;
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
        var wrapper2: h2d.Layers = this.wrapper;
        var hSprite: HSprite = new HSprite(Assets.ui, "walterWhite", 0, null);
        if (wrapper2 != null) {
            wrapper2.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = 0.0;
        pivot2.centerFactorY = 0.0;
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        var zzSmooth0: Null<Bool> = null;
        if (zzSmooth0 != null) {
            hSprite.smooth = zzSmooth0;
        }
        this.line = hSprite;
        var v02: Null<Float> = (cast Data.gui.byId.get("co_alphaLine") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + "co_alphaLine";
        }
        this.line.alpha = cast(v02, Float);
        if (isBackpack) {
            var backpackTile: h2d.Tile = Assets.ui.getTile("btnBackpack", 0, (null : libs.heaps.slib.TileFlipMode));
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
        var wrapper3: h2d.Layers = this.wrapper;
        if (var58 == null) {
            var58 = 0.0;
        }
        if (var46 == null) {
            var46 = 0.0;
        }
        var hSprite3: HSprite = new HSprite(Assets.ui, "redCross", 0, null);
        if (wrapper3 != null) {
            wrapper3.addChild(hSprite3);
        }
        var pivot3: SpritePivot = hSprite3.pivot;
        pivot3.centerFactorX = cast(var46, Float);
        pivot3.centerFactorY = cast(var58, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        var zzSmooth1: Null<Bool> = null;
        if (zzSmooth1 != null) {
            hSprite3.smooth = zzSmooth1;
        }
        this.redCross = hSprite3;
        this.selection = new h2d.TileGroup.ScaleGrid(Assets.ui.getTile("boxSelect", 0, (null : libs.heaps.slib.TileFlipMode)), 8, 8, null);
        this.wrapper.addChild(this.selection);
        var var167: Null<Float> = 0.5;
        var var67: Null<Float> = 0.5;
        var wrapper4: h2d.Layers = this.wrapper;
        if (var67 == null) {
            var67 = 0.0;
        }
        if (var167 == null) {
            var167 = 0.0;
        }
        var hSprite2: HSprite = new HSprite(Assets.ui, "arrowDown", 0, null);
        if (wrapper4 != null) {
            wrapper4.addChild(hSprite2);
        }
        var pivot4: SpritePivot = hSprite2.pivot;
        pivot4.centerFactorX = cast(var167, Float);
        pivot4.centerFactorY = cast(var67, Float);
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        var zzSmooth2: Null<Bool> = null;
        if (zzSmooth2 != null) {
            hSprite2.smooth = zzSmooth2;
        }
        this.arrowLeft = hSprite2;
        var var184: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }> = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(3);
        var184[0] = cast { acts: [10, 12, 26, 27], label: Lang.t.get("Défiler", null), cond: function(): Bool {
        var var2: Bool;
        var arg0NiDesc: NewItemDesc = this.niDesc;
        if (arg0NiDesc.scrollableMask == null) {
            var2 = false;
        } else {
            var2 = arg0NiDesc.scrollableContentHeight > arg0NiDesc.scrollableMask.height;
        }
        if (!var2) {
            var arg0OiDesc: NewItemDesc = this.oiDesc;
            if (arg0OiDesc.scrollableMask == null) {
                return false;
            }
            return arg0OiDesc.scrollableContentHeight > arg0OiDesc.scrollableMask.height;
        }
        return true;
    } };
        var184[1] = cast { acts: [14], label: Lang.t.get("Valider", null), cond: null };
        var184[2] = cast { acts: [16], label: Lang.t.get("Retour", null), cond: null };
        super.createControlLabel(cast hl.types.ArrayObj.alloc(var184));
        Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_select.wav", hxd.res.Sound) : hxd.res.Sound), null);
        this.onResize();
        var fb2: FlowBox = this.fb;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var249 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var249 = hxd.Window.getInstance().get_height();
        }
        fb2.posChanged = true;
        fb2.y -= var249;
        this.fControlLabel.alpha = 0.0;
        var tw2: Tweenie = this.tw;
        var var91: (Void -> Dynamic) = () -> this.fb.y;
        if (var91 == null) {
            var92 = null;
        } else {
            var92 = () -> cast(var91(), Float);
        }
        var var93: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0Fb: FlowBox = this.fb;
        arg0Fb.posChanged = true;
        arg0Fb.y = cast(_setV, Float);
    };
        var94 = var93;
        var fbY: Float = this.fb.y;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var262 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var262 = hxd.Window.getInstance().get_height();
        }
        var _tween: Tween = tw2.create_(var92, var94, null, fbY + var262, TType.TBurnIn, 150.0);
        _tween.onEnd = function() {
        var var4: (Void -> Float);
        var var6: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var var3: (Void -> Dynamic) = () -> this.fControlLabel.alpha;
        if (var3 == null) {
            var4 = null;
        } else {
            var4 = () -> cast(var3(), Float);
        }
        var var5: ((Dynamic) -> Void) = (_setV) -> this.fControlLabel.alpha = cast(_setV, Float);
        var6 = var5;
        var _tween: Tween = Tweenie.inlineL357(arg0Tw, var4, var6, null, 1.0, 100.0);
    };
    }

    public function showArrow(): Void {
        var var61: CdInst;
        var var93: (Void -> Float);
        var var33: ((Float) -> Void);
        var var101: (Void -> Float);
        var var103: ((Float) -> Void);
        var cd2: Cooldown = this.cd;
        var var45: Float = Math.ffloor(ReplaceSingleItem.tArrow * this.cd.baseFps * 1000.0) / 1000.0;
        var var9: CdInst = cd2._getCdObject(197132288);
        if (var9 == null || !(var45 < var9.frames) || !false) {
            if (var45 <= 0.0) {
                if (var9 != null) {
                    cd2.cdList.remove(var9);
                    var9.frames = 0.0;
                    var9.cb = null;
                    cd2.fastCheck.remove(var9.k);
                }
            } else {
                cd2.fastCheck.set(197132288, true);
                if (var9 != null) {
                    var9.frames = var45;
                } else {
                    cd2.cdList.push(new CdInst(197132288, var45));
                }
            }
            var zzCb0: (Void -> Dynamic) = null;
            if (zzCb0 != null) {
                if (var45 <= 0.0) {
                    (zzCb0 : () -> Dynamic)();
                } else {
                    var61 = cd2._getCdObject(197132288);
                    if (var61 == null) {
                        throw 'cannot bind onComplete(${197132288}): cooldown ${197132288} isn\'t running';
                    }
                    var61.cb = null;
                }
            }
        }
        var m: Int = 15;
        var arrowLeft2: HSprite = this.arrowLeft;
        arrowLeft2.posChanged = true;
        arrowLeft2.x = this.oiDesc.x + this.oiDesc.wid * 0.5;
        var tw2: Tweenie = this.tw;
        var var85: Int = (this.fb.get_innerHeight() >> 1) - Std.int(this.get_pixelScale() * m);
        var var88: Int = this.fb.get_innerHeight() >> 1;
        var var92: Float = this.get_pixelScale() * m;
        var var31: (Void -> Dynamic) = () -> this.arrowLeft.y;
        if (var31 == null) {
            var93 = null;
        } else {
            var93 = () -> cast(var31(), Float);
        }
        var var32: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0ArrowLeft: HSprite = this.arrowLeft;
        arg0ArrowLeft.posChanged = true;
        arg0ArrowLeft.y = cast(_setV, Float);
    };
        var33 = var32;
        var var34: Null<Float> = (var85 : Float);
        var var35: Int = Std.int(var92);
        var var36: TType = TType.TLinear;
        var _tween: Tween = tw2.create_(var93, var33, var34, var88 + var35, var36, ReplaceSingleItem.tArrow * 1000.0);
        var tw3: Tweenie = this.tw;
        var var100: (Void -> Dynamic) = () -> this.arrowLeft.alpha;
        if (var100 == null) {
            var101 = null;
        } else {
            var101 = () -> cast(var100(), Float);
        }
        var var102: ((Dynamic) -> Void) = (_setV) -> this.arrowLeft.alpha = cast(_setV, Float);
        var103 = var102;
        _tween = tw3.create_(var101, var103, cast 0, 1.0, TType.TLinear, ReplaceSingleItem.tArrow * 1000.0);
    }

    public function onValidate(): Void {
        var var68: CdInst;
        var var135: CdInst;
        var var37: (Void -> Float);
        var var39: ((Float) -> Void);
        var var156: (Void -> Float);
        var var158: ((Float) -> Void);
        var var164: Int;
        var cd2: Cooldown = this.cd;
        var var52: Float = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
        var var8: CdInst = cd2._getCdObject(33554432);
        if (var8 == null || !(var52 < var8.frames) || !false) {
            if (var52 <= 0.0) {
                if (var8 != null) {
                    cd2.cdList.remove(var8);
                    var8.frames = 0.0;
                    var8.cb = null;
                    cd2.fastCheck.remove(var8.k);
                }
            } else {
                cd2.fastCheck.set(33554432, true);
                if (var8 != null) {
                    var8.frames = var52;
                } else {
                    cd2.cdList.push(new CdInst(33554432, var52));
                }
            }
            var zzCb1: (Void -> Dynamic) = null;
            if (zzCb1 != null) {
                if (var52 <= 0.0) {
                    (zzCb1 : () -> Dynamic)();
                } else {
                    var68 = cd2._getCdObject(33554432);
                    if (var68 == null) {
                        throw 'cannot bind onComplete(${33554432}): cooldown ${33554432} isn\'t running';
                    }
                    var68.cb = null;
                }
            }
        }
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
        var cd3: Cooldown = this.cd;
        var var111: Float = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
        var var114: CdInst = cd3._getCdObject(33554432);
        if (var114 == null || !(var111 < var114.frames) || !false) {
            if (var111 <= 0.0) {
                if (var114 != null) {
                    cd3.cdList.remove(var114);
                    var114.frames = 0.0;
                    var114.cb = null;
                    cd3.fastCheck.remove(var114.k);
                }
            } else {
                cd3.fastCheck.set(33554432, true);
                if (var114 != null) {
                    var114.frames = var111;
                } else {
                    cd3.cdList.push(new CdInst(33554432, var111));
                }
            }
            var zzCb2: (Void -> Dynamic) = null;
            if (zzCb2 != null) {
                if (var111 <= 0.0) {
                    (zzCb2 : () -> Dynamic)();
                } else {
                    var135 = cd3._getCdObject(33554432);
                    if (var135 == null) {
                        throw 'cannot bind onComplete(${33554432}): cooldown ${33554432} isn\'t running';
                    }
                    var135.cb = null;
                }
            }
        }
        SynergyUIHandler.resetIncludedAndExcluded();
        var tw2: Tweenie = this.tw;
        var var36: (Void -> Dynamic) = () -> this.fControlLabel.alpha;
        if (var36 == null) {
            var37 = null;
        } else {
            var37 = () -> cast(var36(), Float);
        }
        var var38: ((Dynamic) -> Void) = (cd2) -> this.fControlLabel.alpha = cast(cd2, Float);
        var39 = var38;
        tw2.create_(var37, var39, null, 0.0, null, 100.0);
        var tw3: Tweenie = this.tw;
        var var155: (Void -> Dynamic) = () -> this.fb.y;
        if (var155 == null) {
            var156 = null;
        } else {
            var156 = () -> cast(var155(), Float);
        }
        var var157: ((Dynamic) -> Void) = function(cd2: Dynamic) {
        var arg0Fb: FlowBox = this.fb;
        arg0Fb.posChanged = true;
        arg0Fb.y = cast(cd2, Float);
    };
        var158 = var157;
        var fbY: Float = this.fb.y;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var164 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var164 = hxd.Window.getInstance().get_height();
        }
        tw3.create_(var156, var158, null, fbY - var164, TType.TBurnIn, 150.0).onEnd = () -> this.destroyed = true;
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
        var var28: h2d.col.IPoint;
        var var289: Int;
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
        if (!line3.destroyed && line3.lib != null && line3.groupName != null && line3.frameData != null) {
            var frameData2: FrameData = line3.frameData;
            line3.rawTile.setPosition(frameData2.x, frameData2.y);
            line3.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            var28 = new h2d.col.IPoint();
            if (!line3.pivot.isUndefined && !line3.pivot.usingFactor) {
                var28.x = -Std.int(line3.pivot.coordX + realX2);
                var28.y = -Std.int(line3.pivot.coordY + realY2);
            } else {
                if (!line3.pivot.isUndefined && line3.pivot.usingFactor) {
                    var28.x = -Std.int(realWid2 * line3.pivot.centerFactorX + realX2);
                    var28.y = -Std.int(realHei2 * line3.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = line3.rawTile.width;
            var rawTileHeight: Float = line3.rawTile.height;
            var28 = new h2d.col.IPoint();
            if (!line3.pivot.isUndefined && !line3.pivot.usingFactor) {
                var28.x = -Std.int(line3.pivot.coordX);
                var28.y = -Std.int(line3.pivot.coordY);
            } else {
                if (!line3.pivot.isUndefined && line3.pivot.usingFactor) {
                    var28.x = -Std.int(rawTileWidth * line3.pivot.centerFactorX);
                    var28.y = -Std.int(rawTileHeight * line3.pivot.centerFactorY);
                }
            }
        }
        line3.rawTile.dx = var28.x;
        line3.rawTile.dy = var28.y;
        var var152: Int = Std.int(hei - line3.rawTile.height * this.line.scaleY) >> 1;
        line5.posChanged = true;
        line5.x = 0.0;
        line5.posChanged = true;
        line5.y = var152;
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
        var oiDescWid: Int = this.oiDesc.wid;
        var var264: Int = Std.int(this.get_pixelScale() * 7.0);
        var pixelScale6: Float = this.get_pixelScale();
        selection5.set_width(Std.int((oiDescWid + var264) / pixelScale6));
        var selection2: h2d.TileGroup.ScaleGrid = this.selection;
        var oiDescHei: Int = this.oiDesc.hei;
        var var47: Int = Std.int(this.get_pixelScale() * 7.0);
        var pixelScale7: Float = this.get_pixelScale();
        selection2.set_height(Std.int((oiDescHei + var47) / pixelScale7));
        this.fb.reflow();
        var fb2: FlowBox = this.fb;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var289 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var289 = hxd.Window.getInstance().get_width();
        }
        var var51: Float = Std.int(var289 - wid) >> 1;
        var var298: Int = Std.int(this.fControlLabel.y - hei) >> 1;
        fb2.posChanged = true;
        fb2.x = var51;
        fb2.posChanged = true;
        fb2.y = var298;
        this.showArrow();
    }

    public override function update(): Void {
        var parent3: tool.Controller;
        var var123: Int;
        var var131: Bool;
        var var135: Int;
        var var22: Bool;
        var var147: Int;
        var var24: Bool;
        var var157: Bool;
        var controller2: tool.Controller.ControllerAccess;
        var parent4: tool.Controller;
        var var201: Int;
        var var211: Bool;
        var var215: Int;
        var var224: Bool;
        var var228: Int;
        var var27: Bool;
        var var238: Bool;
        var controller6: tool.Controller.ControllerAccess;
        var var245: Int;
        var cameraSticks: Array<Int>;
        var rightDeadZone2: Null<Float>;
        var parent5: tool.Controller;
        var var266: Int;
        var var275: Bool;
        var var279: Int;
        var var288: Bool;
        var var292: Int;
        var var36: Bool;
        var var262: Float;
        var parent2: tool.Controller;
        var var331: Int;
        var var341: Bool;
        var var345: Int;
        var var38: Bool;
        var var357: Int;
        var var40: Bool;
        var var395: Float;
        var parent6: tool.Controller;
        var parentGc: GamePad;
        var var405: Float;
        var var406: Float;
        var var409: Int;
        var device2: hxd.Pad;
        var var418: Float;
        var var423: Float;
        var var424: Float;
        var var430: Bool;
        var niDesc2: NewItemDesc;
        var var431: Bool;
        var scrollableContent2: h2d.Layers;
        var var442: Float;
        var scrollableContentY: Float;
        var scrollableContent3: h2d.Layers;
        var var453: Float;
        var scrollableContent4: h2d.Layers;
        var oiDesc2: NewItemDesc;
        var var466: Bool;
        var scrollableContent5: h2d.Layers;
        var var478: Float;
        var scrollableContentY2: Float;
        var scrollableContent6: h2d.Layers;
        var var489: Float;
        var scrollableContent7: h2d.Layers;
        var parent7: tool.Controller;
        var var541: Int;
        var var551: Bool;
        var var555: Int;
        var var565: Bool;
        var var569: Int;
        var var579: Bool;
        var var580: Bool;
        var controller3: tool.Controller.ControllerAccess;
        var parent8: tool.Controller;
        var var624: Int;
        var var634: Bool;
        var var638: Int;
        var var648: Bool;
        var var652: Int;
        var var662: Bool;
        var var663: Bool;
        var controller8: tool.Controller.ControllerAccess;
        var var673: Int;
        var cameraSticks2: Array<Int>;
        var rightDeadZone3: Null<Float>;
        var parent9: tool.Controller;
        var var697: Int;
        var var707: Bool;
        var var711: Int;
        var var721: Bool;
        var var725: Int;
        var var57: Bool;
        var var692: Float;
        var parent10: tool.Controller;
        var var766: Int;
        var var776: Bool;
        var var780: Int;
        var var58: Bool;
        var var793: Int;
        var var59: Bool;
        var var833: Float;
        var parent11: tool.Controller;
        var parentGc2: GamePad;
        var var844: Float;
        var var845: Float;
        var var853: Int;
        var device3: hxd.Pad;
        var var863: Float;
        var var868: Float;
        var var871: Float;
        var var877: Bool;
        var niDesc3: NewItemDesc;
        var var880: Bool;
        var scrollableContent8: h2d.Layers;
        var var892: Float;
        var scrollableContentY3: Float;
        var scrollableContent9: h2d.Layers;
        var var903: Float;
        var scrollableContent10: h2d.Layers;
        var oiDesc3: NewItemDesc;
        var var916: Bool;
        var scrollableContent11: h2d.Layers;
        var var928: Float;
        var scrollableContentY4: Float;
        var scrollableContent12: h2d.Layers;
        var var939: Float;
        var scrollableContent13: h2d.Layers;
        var parent12: tool.Controller;
        var var991: Int;
        var var1001: Bool;
        var var1005: Int;
        var var1015: Bool;
        var var1019: Int;
        var var1029: Bool;
        var var1030: Bool;
        var controller4: tool.Controller.ControllerAccess;
        var parent13: tool.Controller;
        var var1074: Int;
        var var1084: Bool;
        var var1088: Int;
        var var1098: Bool;
        var var1102: Int;
        var var1112: Bool;
        var var1113: Bool;
        var cd2: Cooldown;
        var var1127: Float;
        var var71: CdInst;
        var var1146: CdInst;
        var tw2: Tweenie;
        var var79: (Void -> Dynamic);
        var var80: (Void -> Float);
        var var81: ((Dynamic) -> Void);
        var var82: ((Float) -> Void);
        var tw3: Tweenie;
        var var1165: (Void -> Dynamic);
        var var1166: (Void -> Float);
        var var1167: ((Dynamic) -> Void);
        var var1168: ((Float) -> Void);
        var fbY: Float;
        var var1174: Int;
        super.update();
        if (!this.cd.fastCheck.exists(33554432) && this.controller != null) {
            var controller5: tool.Controller.ControllerAccess = this.controller;
            if (!controller5.manualLock && !controller5.parent.isLocked && (controller5.parent.exclusiveId == null || controller5.parent.exclusiveId == controller5.id) && !(Sys.time() < controller5.parent.suspendTimer)) {
                parent3 = controller5.parent;
                if (!parent3.padIsDown(parent3.get_bindings().padA[27]) && !parent3.padIsDown(parent3.get_bindings().padB[27]) && !parent3.padIsDown(parent3.get_bindings().padC[27])) {
                    var123 = parent3.get_bindings().primary[27];
                    if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var123 >= 0) {
                        var131 = hxd.Key.isDown(var123);
                    } else {
                        var131 = false;
                    }
                    if (!var131) {
                        var135 = parent3.get_bindings().secondary[27];
                        if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var135 >= 0) {
                            var22 = hxd.Key.isDown(var135);
                        } else {
                            var22 = false;
                        }
                    } else {
                        var22 = true;
                    }
                    if (!var22) {
                        var147 = parent3.get_bindings().third[27];
                        if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var147 >= 0) {
                            var24 = hxd.Key.isDown(var147);
                        } else {
                            var24 = false;
                        }
                        var157 = var24;
                    } else {
                        var157 = true;
                    }
                } else {
                    var157 = true;
                }
            } else {
                var157 = false;
            }
            if (!var157) {
                controller2 = this.controller;
                if (!controller2.manualLock && !controller2.parent.isLocked && (controller2.parent.exclusiveId == null || controller2.parent.exclusiveId == controller2.id) && !(Sys.time() < controller2.parent.suspendTimer)) {
                    parent4 = controller2.parent;
                    if (!parent4.padIsDown(parent4.get_bindings().padA[12]) && !parent4.padIsDown(parent4.get_bindings().padB[12]) && !parent4.padIsDown(parent4.get_bindings().padC[12])) {
                        var201 = parent4.get_bindings().primary[12];
                        if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var201 >= 0) {
                            var211 = hxd.Key.isDown(var201);
                        } else {
                            var211 = false;
                        }
                        if (!var211) {
                            var215 = parent4.get_bindings().secondary[12];
                            if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var215 >= 0) {
                                var224 = hxd.Key.isDown(var215);
                            } else {
                                var224 = false;
                            }
                        } else {
                            var224 = true;
                        }
                        if (!var224) {
                            var228 = parent4.get_bindings().third[12];
                            if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var228 >= 0) {
                                var27 = hxd.Key.isDown(var228);
                            } else {
                                var27 = false;
                            }
                            var238 = var27;
                        } else {
                            var238 = true;
                        }
                    } else {
                        var238 = true;
                    }
                } else {
                    var238 = false;
                }
            } else {
                var238 = true;
            }
            if (!var238) {
                controller6 = this.controller;
                var245 = (Main.ME.options.invertCameraMovements ? -1 : 1);
                cameraSticks = controller6.getCameraSticks(true);
                rightDeadZone2 = controller6.rightDeadZone;
                if (!controller6.manualLock && !controller6.parent.isLocked && (controller6.parent.exclusiveId == null || controller6.parent.exclusiveId == controller6.id) && !(Sys.time() < controller6.parent.suspendTimer)) {
                    parent5 = controller6.parent;
                    var266 = parent5.get_bindings().primary[31];
                    if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var266 >= 0) {
                        var275 = hxd.Key.isDown(var266);
                    } else {
                        var275 = false;
                    }
                    if (!var275) {
                        var279 = parent5.get_bindings().secondary[31];
                        if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var279 >= 0) {
                            var288 = hxd.Key.isDown(var279);
                        } else {
                            var288 = false;
                        }
                    } else {
                        var288 = true;
                    }
                    if (!var288) {
                        var292 = parent5.get_bindings().third[31];
                        if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var292 >= 0) {
                            var36 = hxd.Key.isDown(var292);
                        } else {
                            var36 = false;
                        }
                    } else {
                        var36 = true;
                    }
                    if (!(!var36 && !parent5.padIsDown(parent5.get_bindings().padA[31]) && !parent5.padIsDown(parent5.get_bindings().padB[31])) || parent5.padIsDown(parent5.get_bindings().padC[31])) {
                        var262 = -1.0 * var245;
                    } else {
                        parent2 = controller6.parent;
                        var331 = parent2.get_bindings().primary[29];
                        if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var331 >= 0) {
                            var341 = hxd.Key.isDown(var331);
                        } else {
                            var341 = false;
                        }
                        if (!var341) {
                            var345 = parent2.get_bindings().secondary[29];
                            if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var345 >= 0) {
                                var38 = hxd.Key.isDown(var345);
                            } else {
                                var38 = false;
                            }
                        } else {
                            var38 = true;
                        }
                        if (!var38) {
                            var357 = parent2.get_bindings().third[29];
                            if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var357 >= 0) {
                                var40 = hxd.Key.isDown(var357);
                            } else {
                                var40 = false;
                            }
                        } else {
                            var40 = true;
                        }
                        if (!(!var40 && !parent2.padIsDown(parent2.get_bindings().padA[29]) && !parent2.padIsDown(parent2.get_bindings().padB[29])) || parent2.padIsDown(parent2.get_bindings().padC[29])) {
                            var262 = 1.0 * var245;
                        } else {
                            if (controller6.parent.gc == null) {
                                var262 = 0.0;
                            } else {
                                var395 = 0.0;
                                for (var399 in cameraSticks) {
                                    parent6 = controller6.parent;
                                    parentGc = controller6.parent.gc;
                                    if (rightDeadZone2 == null) {
                                        var405 = -1.0;
                                    } else {
                                        var406 = cast(rightDeadZone2, Float);
                                        var405 = (var406 < 0.0 ? 0.0 : (var406 > 1.0 ? 1.0 : var406));
                                    }
                                    if (parentGc.device != null) {
                                        var409 = GamePad.MAPPING[var399];
                                        if (var409 > -1 && var409 < parentGc.device.values.length) {
                                            device2 = parentGc.device;
                                            var418 = parentGc.device.values[var409];
                                        } else {
                                            var418 = 0.0;
                                        }
                                        if (var405 < 0.0) {
                                            var423 = parentGc.deadZone;
                                        } else {
                                            var423 = var405;
                                        }
                                        var424 = (-var423 < var418 && var418 < var423 ? 0.0 : var418);
                                    } else {
                                        var424 = 0.0;
                                    }
                                    var395 += var424;
                                }
                                var262 = var395 * var245;
                            }
                        }
                    }
                } else {
                    var262 = 0.0;
                }
                var430 = var262 < 0.0;
            } else {
                var430 = true;
            }
            if (var430) {
                niDesc2 = this.niDesc;
                if (niDesc2.scrollableMask == null) {
                    var431 = false;
                } else {
                    var431 = niDesc2.scrollableContentHeight > niDesc2.scrollableMask.height;
                }
                if (var431) {
                    scrollableContent2 = niDesc2.scrollableContent;
                    var442 = scrollableContent2.y - Std.int(niDesc2.get_pixelScale() * 5.0);
                    scrollableContent2.posChanged = true;
                    scrollableContent2.y = var442;
                    scrollableContentY = niDesc2.scrollableContent.y;
                    if (scrollableContentY > 0.0) {
                        scrollableContent3 = niDesc2.scrollableContent;
                        scrollableContent3.posChanged = true;
                        scrollableContent3.y = 0.0;
                    }
                    var453 = niDesc2.scrollableContent.y + niDesc2.scrollableContentHeight;
                    if (var453 < niDesc2.scrollableMask.height) {
                        scrollableContent4 = niDesc2.scrollableContent;
                        scrollableContent4.posChanged = true;
                        scrollableContent4.y = niDesc2.scrollableMask.height - niDesc2.scrollableContentHeight;
                    }
                }
                oiDesc2 = this.oiDesc;
                if (oiDesc2.scrollableMask == null) {
                    var466 = false;
                } else {
                    var466 = oiDesc2.scrollableContentHeight > oiDesc2.scrollableMask.height;
                }
                if (var466) {
                    scrollableContent5 = oiDesc2.scrollableContent;
                    var478 = scrollableContent5.y - Std.int(oiDesc2.get_pixelScale() * 5.0);
                    scrollableContent5.posChanged = true;
                    scrollableContent5.y = var478;
                    scrollableContentY2 = oiDesc2.scrollableContent.y;
                    if (scrollableContentY2 > 0.0) {
                        scrollableContent6 = oiDesc2.scrollableContent;
                        scrollableContent6.posChanged = true;
                        scrollableContent6.y = 0.0;
                    }
                    var489 = oiDesc2.scrollableContent.y + oiDesc2.scrollableContentHeight;
                    if (var489 < oiDesc2.scrollableMask.height) {
                        scrollableContent7 = oiDesc2.scrollableContent;
                        scrollableContent7.posChanged = true;
                        scrollableContent7.y = oiDesc2.scrollableMask.height - oiDesc2.scrollableContentHeight;
                    }
                }
            }
            var controller7: tool.Controller.ControllerAccess = this.controller;
            if (!controller7.manualLock && !controller7.parent.isLocked && (controller7.parent.exclusiveId == null || controller7.parent.exclusiveId == controller7.id) && !(Sys.time() < controller7.parent.suspendTimer)) {
                parent7 = controller7.parent;
                if (!parent7.padIsDown(parent7.get_bindings().padA[26]) && !parent7.padIsDown(parent7.get_bindings().padB[26]) && !parent7.padIsDown(parent7.get_bindings().padC[26])) {
                    var541 = parent7.get_bindings().primary[26];
                    if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var541 >= 0) {
                        var551 = hxd.Key.isDown(var541);
                    } else {
                        var551 = false;
                    }
                    if (!var551) {
                        var555 = parent7.get_bindings().secondary[26];
                        if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var555 >= 0) {
                            var565 = hxd.Key.isDown(var555);
                        } else {
                            var565 = false;
                        }
                    } else {
                        var565 = true;
                    }
                    if (!var565) {
                        var569 = parent7.get_bindings().third[26];
                        if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var569 >= 0) {
                            var579 = hxd.Key.isDown(var569);
                        } else {
                            var579 = false;
                        }
                        var580 = var579;
                    } else {
                        var580 = true;
                    }
                } else {
                    var580 = true;
                }
            } else {
                var580 = false;
            }
            if (!var580) {
                controller3 = this.controller;
                if (!controller3.manualLock && !controller3.parent.isLocked && (controller3.parent.exclusiveId == null || controller3.parent.exclusiveId == controller3.id) && !(Sys.time() < controller3.parent.suspendTimer)) {
                    parent8 = controller3.parent;
                    if (!parent8.padIsDown(parent8.get_bindings().padA[10]) && !parent8.padIsDown(parent8.get_bindings().padB[10]) && !parent8.padIsDown(parent8.get_bindings().padC[10])) {
                        var624 = parent8.get_bindings().primary[10];
                        if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var624 >= 0) {
                            var634 = hxd.Key.isDown(var624);
                        } else {
                            var634 = false;
                        }
                        if (!var634) {
                            var638 = parent8.get_bindings().secondary[10];
                            if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var638 >= 0) {
                                var648 = hxd.Key.isDown(var638);
                            } else {
                                var648 = false;
                            }
                        } else {
                            var648 = true;
                        }
                        if (!var648) {
                            var652 = parent8.get_bindings().third[10];
                            if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var652 >= 0) {
                                var662 = hxd.Key.isDown(var652);
                            } else {
                                var662 = false;
                            }
                            var663 = var662;
                        } else {
                            var663 = true;
                        }
                    } else {
                        var663 = true;
                    }
                } else {
                    var663 = false;
                }
            } else {
                var663 = true;
            }
            if (!var663) {
                controller8 = this.controller;
                var673 = (Main.ME.options.invertCameraMovements ? -1 : 1);
                cameraSticks2 = controller8.getCameraSticks(true);
                rightDeadZone3 = controller8.rightDeadZone;
                if (!controller8.manualLock && !controller8.parent.isLocked && (controller8.parent.exclusiveId == null || controller8.parent.exclusiveId == controller8.id) && !(Sys.time() < controller8.parent.suspendTimer)) {
                    parent9 = controller8.parent;
                    var697 = parent9.get_bindings().primary[31];
                    if (parent9.mode & tool.Controller.ENABLE_KEY != 0 && var697 >= 0) {
                        var707 = hxd.Key.isDown(var697);
                    } else {
                        var707 = false;
                    }
                    if (!var707) {
                        var711 = parent9.get_bindings().secondary[31];
                        if (parent9.mode & tool.Controller.ENABLE_KEY != 0 && var711 >= 0) {
                            var721 = hxd.Key.isDown(var711);
                        } else {
                            var721 = false;
                        }
                    } else {
                        var721 = true;
                    }
                    if (!var721) {
                        var725 = parent9.get_bindings().third[31];
                        if (parent9.mode & tool.Controller.ENABLE_KEY != 0 && var725 >= 0) {
                            var57 = hxd.Key.isDown(var725);
                        } else {
                            var57 = false;
                        }
                    } else {
                        var57 = true;
                    }
                    if (!(!var57 && !parent9.padIsDown(parent9.get_bindings().padA[31]) && !parent9.padIsDown(parent9.get_bindings().padB[31])) || parent9.padIsDown(parent9.get_bindings().padC[31])) {
                        var692 = -1.0 * var673;
                    } else {
                        parent10 = controller8.parent;
                        var766 = parent10.get_bindings().primary[29];
                        if (parent10.mode & tool.Controller.ENABLE_KEY != 0 && var766 >= 0) {
                            var776 = hxd.Key.isDown(var766);
                        } else {
                            var776 = false;
                        }
                        if (!var776) {
                            var780 = parent10.get_bindings().secondary[29];
                            if (parent10.mode & tool.Controller.ENABLE_KEY != 0 && var780 >= 0) {
                                var58 = hxd.Key.isDown(var780);
                            } else {
                                var58 = false;
                            }
                        } else {
                            var58 = true;
                        }
                        if (!var58) {
                            var793 = parent10.get_bindings().third[29];
                            if (parent10.mode & tool.Controller.ENABLE_KEY != 0 && var793 >= 0) {
                                var59 = hxd.Key.isDown(var793);
                            } else {
                                var59 = false;
                            }
                        } else {
                            var59 = true;
                        }
                        if (!(!var59 && !parent10.padIsDown(parent10.get_bindings().padA[29]) && !parent10.padIsDown(parent10.get_bindings().padB[29])) || parent10.padIsDown(parent10.get_bindings().padC[29])) {
                            var692 = 1.0 * var673;
                        } else {
                            if (controller8.parent.gc == null) {
                                var692 = 0.0;
                            } else {
                                var833 = 0.0;
                                for (var837 in cameraSticks2) {
                                    parent11 = controller8.parent;
                                    parentGc2 = controller8.parent.gc;
                                    if (rightDeadZone3 == null) {
                                        var844 = -1.0;
                                    } else {
                                        var845 = cast(rightDeadZone3, Float);
                                        var844 = (var845 < 0.0 ? 0.0 : (var845 > 1.0 ? 1.0 : var845));
                                    }
                                    if (parentGc2.device != null) {
                                        var853 = GamePad.MAPPING[var837];
                                        if (var853 > -1 && var853 < parentGc2.device.values.length) {
                                            device3 = parentGc2.device;
                                            var863 = parentGc2.device.values[var853];
                                        } else {
                                            var863 = 0.0;
                                        }
                                        if (var844 < 0.0) {
                                            var868 = parentGc2.deadZone;
                                        } else {
                                            var868 = var844;
                                        }
                                        var871 = (-var868 < var863 && var863 < var868 ? 0.0 : var863);
                                    } else {
                                        var871 = 0.0;
                                    }
                                    var833 += var871;
                                }
                                var692 = var833 * var673;
                            }
                        }
                    }
                } else {
                    var692 = 0.0;
                }
                var877 = var692 > 0.0;
            } else {
                var877 = true;
            }
            if (var877) {
                niDesc3 = this.niDesc;
                if (niDesc3.scrollableMask == null) {
                    var880 = false;
                } else {
                    var880 = niDesc3.scrollableContentHeight > niDesc3.scrollableMask.height;
                }
                if (var880) {
                    scrollableContent8 = niDesc3.scrollableContent;
                    var892 = scrollableContent8.y + Std.int(niDesc3.get_pixelScale() * 5.0);
                    scrollableContent8.posChanged = true;
                    scrollableContent8.y = var892;
                    scrollableContentY3 = niDesc3.scrollableContent.y;
                    if (scrollableContentY3 > 0.0) {
                        scrollableContent9 = niDesc3.scrollableContent;
                        scrollableContent9.posChanged = true;
                        scrollableContent9.y = 0.0;
                    }
                    var903 = niDesc3.scrollableContent.y + niDesc3.scrollableContentHeight;
                    if (var903 < niDesc3.scrollableMask.height) {
                        scrollableContent10 = niDesc3.scrollableContent;
                        scrollableContent10.posChanged = true;
                        scrollableContent10.y = niDesc3.scrollableMask.height - niDesc3.scrollableContentHeight;
                    }
                }
                oiDesc3 = this.oiDesc;
                if (oiDesc3.scrollableMask == null) {
                    var916 = false;
                } else {
                    var916 = oiDesc3.scrollableContentHeight > oiDesc3.scrollableMask.height;
                }
                if (var916) {
                    scrollableContent11 = oiDesc3.scrollableContent;
                    var928 = scrollableContent11.y + Std.int(oiDesc3.get_pixelScale() * 5.0);
                    scrollableContent11.posChanged = true;
                    scrollableContent11.y = var928;
                    scrollableContentY4 = oiDesc3.scrollableContent.y;
                    if (scrollableContentY4 > 0.0) {
                        scrollableContent12 = oiDesc3.scrollableContent;
                        scrollableContent12.posChanged = true;
                        scrollableContent12.y = 0.0;
                    }
                    var939 = oiDesc3.scrollableContent.y + oiDesc3.scrollableContentHeight;
                    if (var939 < oiDesc3.scrollableMask.height) {
                        scrollableContent13 = oiDesc3.scrollableContent;
                        scrollableContent13.posChanged = true;
                        scrollableContent13.y = oiDesc3.scrollableMask.height - oiDesc3.scrollableContentHeight;
                    }
                }
            }
            var controller9: tool.Controller.ControllerAccess = this.controller;
            if (!controller9.manualLock && !controller9.parent.isLocked && (controller9.parent.exclusiveId == null || controller9.parent.exclusiveId == controller9.id) && !(Sys.time() < controller9.parent.suspendTimer)) {
                parent12 = controller9.parent;
                if (!parent12.padIsPressed(parent12.get_bindings().padA[14]) && !parent12.padIsPressed(parent12.get_bindings().padB[14]) && !parent12.padIsPressed(parent12.get_bindings().padC[14])) {
                    var991 = parent12.get_bindings().primary[14];
                    if (parent12.mode & tool.Controller.ENABLE_KEY != 0 && var991 >= 0) {
                        var1001 = hxd.Key.isPressed(var991);
                    } else {
                        var1001 = false;
                    }
                    if (!var1001) {
                        var1005 = parent12.get_bindings().secondary[14];
                        if (parent12.mode & tool.Controller.ENABLE_KEY != 0 && var1005 >= 0) {
                            var1015 = hxd.Key.isPressed(var1005);
                        } else {
                            var1015 = false;
                        }
                    } else {
                        var1015 = true;
                    }
                    if (!var1015) {
                        var1019 = parent12.get_bindings().third[14];
                        if (parent12.mode & tool.Controller.ENABLE_KEY != 0 && var1019 >= 0) {
                            var1029 = hxd.Key.isPressed(var1019);
                        } else {
                            var1029 = false;
                        }
                        var1030 = var1029;
                    } else {
                        var1030 = true;
                    }
                } else {
                    var1030 = true;
                }
            } else {
                var1030 = false;
            }
            if (var1030) {
                this.onValidate();
            } else {
                controller4 = this.controller;
                if (!controller4.manualLock && !controller4.parent.isLocked && (controller4.parent.exclusiveId == null || controller4.parent.exclusiveId == controller4.id) && !(Sys.time() < controller4.parent.suspendTimer)) {
                    parent13 = controller4.parent;
                    if (!parent13.padIsPressed(parent13.get_bindings().padA[16]) && !parent13.padIsPressed(parent13.get_bindings().padB[16]) && !parent13.padIsPressed(parent13.get_bindings().padC[16])) {
                        var1074 = parent13.get_bindings().primary[16];
                        if (parent13.mode & tool.Controller.ENABLE_KEY != 0 && var1074 >= 0) {
                            var1084 = hxd.Key.isPressed(var1074);
                        } else {
                            var1084 = false;
                        }
                        if (!var1084) {
                            var1088 = parent13.get_bindings().secondary[16];
                            if (parent13.mode & tool.Controller.ENABLE_KEY != 0 && var1088 >= 0) {
                                var1098 = hxd.Key.isPressed(var1088);
                            } else {
                                var1098 = false;
                            }
                        } else {
                            var1098 = true;
                        }
                        if (!var1098) {
                            var1102 = parent13.get_bindings().third[16];
                            if (parent13.mode & tool.Controller.ENABLE_KEY != 0 && var1102 >= 0) {
                                var1112 = hxd.Key.isPressed(var1102);
                            } else {
                                var1112 = false;
                            }
                            var1113 = var1112;
                        } else {
                            var1113 = true;
                        }
                    } else {
                        var1113 = true;
                    }
                } else {
                    var1113 = false;
                }
                if (var1113) {
                    Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_back.wav", hxd.res.Sound) : hxd.res.Sound), null);
                    cd2 = this.cd;
                    var1127 = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
                    var71 = cd2._getCdObject(33554432);
                    if (var71 == null || !(var1127 < var71.frames) || !false) {
                        if (var1127 <= 0.0) {
                            if (var71 != null) {
                                cd2.cdList.remove(var71);
                                var71.frames = 0.0;
                                var71.cb = null;
                                cd2.fastCheck.remove(var71.k);
                            }
                        } else {
                            cd2.fastCheck.set(33554432, true);
                            if (var71 != null) {
                                var71.frames = var1127;
                            } else {
                                cd2.cdList.push(new CdInst(33554432, var1127));
                            }
                        }
                        var zzCb3: (Void -> Dynamic) = null;
                        if (zzCb3 != null) {
                            if (var1127 <= 0.0) {
                                (zzCb3 : () -> Dynamic)();
                            } else {
                                var1146 = cd2._getCdObject(33554432);
                                if (var1146 == null) {
                                    throw 'cannot bind onComplete(${33554432}): cooldown ${33554432} isn\'t running';
                                }
                                var1146.cb = null;
                            }
                        }
                    }
                    SynergyUIHandler.resetIncludedAndExcluded();
                    tw2 = this.tw;
                    var79 = () -> this.fControlLabel.alpha;
                    if (var79 == null) {
                        var80 = null;
                    } else {
                        var80 = () -> cast(var79(), Float);
                    }
                    var81 = (var1) -> this.fControlLabel.alpha = cast(var1, Float);
                    var82 = var81;
                    tw2.create_(var80, var82, null, 0.0, null, 100.0);
                    tw3 = this.tw;
                    var1165 = () -> this.fb.y;
                    if (var1165 == null) {
                        var1166 = null;
                    } else {
                        var1166 = () -> cast(var1165(), Float);
                    }
                    var1167 = function(var1: Dynamic) {
        var arg0Fb: FlowBox = this.fb;
        arg0Fb.posChanged = true;
        arg0Fb.y = cast(var1, Float);
    };
                    var1168 = var1167;
                    fbY = this.fb.y;
                    if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
                        var1174 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
                    } else {
                        var1174 = hxd.Window.getInstance().get_height();
                    }
                    tw3.create_(var1166, var1168, null, fbY - var1174, TType.TBurnIn, 150.0).onEnd = () -> this.destroyed = true;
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
