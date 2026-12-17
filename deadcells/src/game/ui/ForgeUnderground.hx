// This file has been completely decompiled.
package ui;

import level.ItemGen;
import libs.Process as Pkg_libs_Process;
import libs.data.GetText;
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
import ui.Text;
import ui.UIBox;
import ui.hud.Count;
import ui.hud.Skill;
import libs.Cooldown;
import libs.Cooldown.CdInst;
import libs.Cooldown.__ClosureCtx_23992;
class ForgeUnderground extends Process {
    public var controller: tool.Controller.ControllerAccess;
    public var fb: FlowBox;
    public var title: Text;
    public var subText: Text;
    public var line: HSprite;
    public var cursor: h2d.TileGroup.ScaleGrid;
    public var fBars: h2d.Flow;
    public var fCount: h2d.Flow;
    public var count: Count;
    public var lines: Array<HSprite>;
    public var choiceMask: h2d.Mask;
    public var boxScroller: UIBox;
    public var sliderScroller: HSprite;
    public var interactive: h2d.Interactive;
    public var choicesFlow: h2d.Flow;
    public var emptyText: Text;
    public var choices: Array<{ var canBeUsed: (Void -> Bool); var cb: (Void -> Void); var f: FlowBox; var isDisabled: Bool; var onSelect: (Void -> Void); }>;
    public var currentIdx: Int;
    public var cBaseX: Float;
    public var itemDesc: NewItemDesc;
    public var onClose: (Void -> Void);

    public function new() {
        var var13: Bool;
        var var127: CdInst;
        var var91: Bool;
        var var314: Int;
        var var99: (Void -> Float);
        var var101: ((Float) -> Void);
        var var327: Int;
        this.onClose = null;
        this.cBaseX = Math.NaN;
        super(Main.ME);
        if (pr.Game.ME == null) {
            throw "A game is needed for this UI!";
        }
        if (pr.Game.ME.hero != null) {
            var hero2: en.Hero = pr.Game.ME.hero;
            var13 = !(hero2.life > 0 && !hero2.destroyed);
        } else {
            var13 = true;
        }
        if (var13) {
            throw "A hero is needed for this UI!";
        }
        Main.ME.user.story.counters.set("sawForge", 1);
        pr.Game.ME.modalPause(false);
        pr.Game.ME.hud.hide(null);
        super.createRootInLayers(this.parent.root, Const.ROOT_DP_MENU);
        var controller2: tool.Controller = Boot.ME.controller;
        this.controller = controller2.createAccess("forge", true);
        this.choices = ([] : Array<{ var canBeUsed: (Void -> Bool); var cb: (Void -> Void); var f: FlowBox; var isDisabled: Bool; var onSelect: (Void -> Void); }>);
        this.currentIdx = 0;
        var cd2: Cooldown = this.cd;
        var var35: Float = Math.ffloor(0.15 * this.cd.baseFps * 1000.0);
        var35 /= 1000.0;
        var var38: CdInst = cd2._getCdObject(33554432);
        if (var38 == null || !(var35 < var38.frames) || !false) {
            if (var35 <= 0.0) {
                if (var38 != null) {
                    cd2.cdList.remove(var38);
                    var38.frames = 0.0;
                    var38.cb = null;
                    cd2.fastCheck.remove(var38.k);
                }
            } else {
                cd2.fastCheck.set(33554432, true);
                if (var38 != null) {
                    var38.frames = var35;
                } else {
                    cd2.cdList.push(new CdInst(33554432, var35));
                }
            }
            var zzCb0: (Void -> Dynamic) = null;
            if (zzCb0 != null) {
                if (var35 <= 0.0) {
                    (zzCb0 : () -> Dynamic)();
                } else {
                    var127 = cd2._getCdObject(33554432);
                    if (var127 == null) {
                        throw 'cannot bind onComplete(${33554432}): cooldown ${33554432} isn\'t running';
                    }
                    var127.cb = null;
                }
            }
        }
        this.fb = FlowBox.createBoxValidationWithBiomeParam(null, cast 10, cast 10);
        this.root.addChildAt(this.fb, 1);
        this.fb.set_isVertical(true);
        this.fb.set_horizontalAlign(h2d.FlowAlign.Middle);
        this.title = Assets.makeMedievalText(GetText.inlineL113(Lang.t, "FORGE MINEURE", null), null, this.fb, null);
        this.title.set_textAlign(h2d.Align.MultilineCenter);
        var fb2: FlowBox = this.fb;
        var hSprite: HSprite = new HSprite(Assets.ui, "walterWhite", 0, null);
        if (fb2 != null) {
            fb2.addChild(hSprite);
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
        this.subText = Assets.makeText(null, null, true, this.fb);
        this.cursor = new h2d.TileGroup.ScaleGrid(Assets.ui.getTile("boxSelect", 0, (null : libs.heaps.slib.TileFlipMode)), 8, 8, null);
        var var176: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }> = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(2);
        var176[0] = cast { acts: [14], label: Lang.t.get("Valider", null), cond: function(): Bool {
        var var11: Bool;
        if (this.choices.length != 0) {
            var var13: Array<{ var canBeUsed: (Void -> Bool); var cb: (Void -> Void); var f: FlowBox; var isDisabled: Bool; var onSelect: (Void -> Void); }> = ([] : Array<{ var canBeUsed: (Void -> Bool); var cb: (Void -> Void); var f: FlowBox; var isDisabled: Bool; var onSelect: (Void -> Void); }>);
            for (var8 in this.choices) {
                if (!var8.isDisabled) {
                    var13.push(var8);
                }
            }
            var11 = var13.length == 0;
        } else {
            var11 = true;
        }
        return !var11;
    } };
        var176[1] = cast { acts: [16], label: Lang.t.get("Retour", null), cond: null };
        super.createControlLabel(cast hl.types.ArrayObj.alloc(var176));
        this.fCount = new h2d.Flow(null);
        this.fCount.set_horizontalAlign(h2d.FlowAlign.Right);
        this.root.addChildAt(this.fCount, 1);
        this.count = new Count(Assets.ui.getTile("iconGold", 0, (null : libs.heaps.slib.TileFlipMode)), this.fCount);
        this.choices = ([] : Array<{ var canBeUsed: (Void -> Bool); var cb: (Void -> Void); var f: FlowBox; var isDisabled: Bool; var onSelect: (Void -> Void); }>);
        this.fBars = new h2d.Flow(this.fb);
        this.fBars.set_isVertical(true);
        this.fBars.set_horizontalAlign(h2d.FlowAlign.Left);
        this.fb.getProperties(this.fBars).horizontalAlign = h2d.FlowAlign.Left;
        this.fBars.onBeforeReflow = () -> this.fBars.set_verticalSpacing(Std.int(this.get_pixelScale() * 5.0));
        this.count.setValue(pr.Game.ME.data.money, false);
        this.subText.set_text(GetText.inlineL113(Lang.t, "Reforgez un objet équipé pour tenter d'obtenir de meilleurs {modificateurs@AF} ou pour augmenter sa puissance.", null));
        var count2: Count = this.count;
        var get2: Int = cast(Text.COLORS.get("GO"), Int);
        count2.text.set_textColor(get2);
        this.initUndergroundForge();
        if (this.choices[this.currentIdx] != null) {
            if (this.choices[this.currentIdx].onSelect != null) {
                this.choices[this.currentIdx].onSelect();
            }
        }
        Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_select.wav", hxd.res.Sound) : hxd.res.Sound), null);
        this.currentIdx = 0;
        if (this.choices.length != 0) {
            var var288: Array<{ var canBeUsed: (Void -> Bool); var cb: (Void -> Void); var f: FlowBox; var isDisabled: Bool; var onSelect: (Void -> Void); }> = ([] : Array<{ var canBeUsed: (Void -> Bool); var cb: (Void -> Void); var f: FlowBox; var isDisabled: Bool; var onSelect: (Void -> Void); }>);
            for (var292 in this.choices) {
                if (!var292.isDisabled) {
                    var288.push(var292);
                }
            }
            var91 = var288.length == 0;
        } else {
            var91 = true;
        }
        if (!var91) {
            while (this.currentIdx < this.choices.length) {
                if (!this.choices[this.currentIdx].isDisabled) {
                    break;
                }
                this.currentIdx++;
            }
        }
        this.onResize();
        var fb3: FlowBox = this.fb;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var314 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var314 = hxd.Window.getInstance().get_height();
        }
        fb3.posChanged = true;
        fb3.y -= var314;
        this.fCount.alpha = this.fControlLabel.alpha = 0.0;
        var tw2: Tweenie = this.tw;
        var var98: (Void -> Dynamic) = () -> this.fb.y;
        if (var98 == null) {
            var99 = null;
        } else {
            var99 = () -> cast(var98(), Float);
        }
        var var100: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0Fb: FlowBox = this.fb;
        arg0Fb.posChanged = true;
        arg0Fb.y = cast(_setV, Float);
    };
        var101 = var100;
        var fbY: Float = this.fb.y;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var327 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var327 = hxd.Window.getInstance().get_height();
        }
        var _tween: Tween = tw2.create_(var99, var101, null, fbY + var327, TType.TBurnIn, 150.0);
        _tween.onEnd = function() {
        var var4: (Void -> Float);
        var var6: ((Float) -> Void);
        var var17: (Void -> Float);
        var var19: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var var3: (Void -> Dynamic) = () -> this.fCount.alpha;
        if (var3 == null) {
            var4 = null;
        } else {
            var4 = () -> cast(var3(), Float);
        }
        var var5: ((Dynamic) -> Void) = (_setV) -> this.fCount.alpha = cast(_setV, Float);
        var6 = var5;
        var _tween: Tween = Tweenie.inlineL357(arg0Tw, var4, var6, null, 1.0, 100.0);
        var arg0Tw2: Tweenie = this.tw;
        var var16: (Void -> Dynamic) = () -> this.fControlLabel.alpha;
        if (var16 == null) {
            var17 = null;
        } else {
            var17 = () -> cast(var16(), Float);
        }
        var var18: ((Dynamic) -> Void) = (_setV) -> this.fControlLabel.alpha = cast(_setV, Float);
        var19 = var18;
        _tween = Tweenie.inlineL357(arg0Tw2, var17, var19, null, 1.0, 100.0);
    };
    }

    public function initUndergroundForge(): Void {
        var var81: pr.Game;
        var hero2: en.Hero;
        var var101: pr.Game;
        var hero3: en.Hero;
        var var49: Bool;
        this.choiceMask = new h2d.Mask(0, 0, this.fBars);
        this.interactive = new h2d.Interactive(0.0, 0.0, this.choiceMask, null);
        this.interactive.onWheel = function(e: hxd.Event) {
        var arg0ChoicesFlow: h2d.Flow;
        var var55: Float;
        var arg0ChoicesFlow2: h2d.Flow;
        var var67: Float;
        var arg0ChoicesFlow3: h2d.Flow;
        var arg0ChoicesFlow4: h2d.Flow;
        var outerHeight2: Int;
        var choiceMaskHeight: Int;
        var var101: (Void -> Float);
        var var24: ((Float) -> Void);
        var outerHeight: Int = this.choicesFlow.get_outerHeight();
        if (this.choiceMask.height < outerHeight) {
            var arg0SliderScroller2: HSprite = this.sliderScroller;
            var boxScrollerY: Float = this.boxScroller.y;
            var arg0BoxScroller: UIBox = this.boxScroller;
            var var13: Float = arg0BoxScroller.hei + Std.int(arg0BoxScroller.padV * arg0BoxScroller.get_pixelScale()) * 2;
            var var41: Float = this.choicesFlow.y / (this.choicesFlow.get_outerHeight() - this.choiceMask.height);
            arg0SliderScroller2.posChanged = true;
            arg0SliderScroller2.y = boxScrollerY + var13 * -var41;
            if (e.wheelDelta > 0.0) {
                arg0ChoicesFlow = this.choicesFlow;
                var55 = arg0ChoicesFlow.y - Std.int(this.get_pixelScale() * 20.0);
                arg0ChoicesFlow.posChanged = true;
                arg0ChoicesFlow.y = var55;
            } else {
                if (e.wheelDelta < 1.0) {
                    arg0ChoicesFlow2 = this.choicesFlow;
                    var67 = arg0ChoicesFlow2.y + Std.int(this.get_pixelScale() * 20.0);
                    arg0ChoicesFlow2.posChanged = true;
                    arg0ChoicesFlow2.y = var67;
                }
            }
            var choicesFlowY: Float = this.choicesFlow.y;
            if (choicesFlowY > 0.0) {
                arg0ChoicesFlow3 = this.choicesFlow;
                arg0ChoicesFlow3.posChanged = true;
                arg0ChoicesFlow3.y = 0.0;
            }
            var choicesFlowY2: Float = this.choicesFlow.y;
            if (choicesFlowY2 < -this.choicesFlow.get_outerHeight() + this.choiceMask.height) {
                arg0ChoicesFlow4 = this.choicesFlow;
                outerHeight2 = this.choicesFlow.get_outerHeight();
                choiceMaskHeight = this.choiceMask.height;
                arg0ChoicesFlow4.posChanged = true;
                arg0ChoicesFlow4.y = -outerHeight2 + choiceMaskHeight;
            }
            var arg0Tw: Tweenie = this.tw;
            var boxScrollerY2: Float = this.boxScroller.y;
            var arg0BoxScroller2: UIBox = this.boxScroller;
            var hei2: Int = arg0BoxScroller2.hei;
            var var100: Float = arg0BoxScroller2.padV * arg0BoxScroller2.get_pixelScale();
            var var22: (Void -> Dynamic) = () -> this.sliderScroller.y;
            if (var22 == null) {
                var101 = null;
            } else {
                var101 = () -> cast(var22(), Float);
            }
            var var23: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0SliderScroller: HSprite = this.sliderScroller;
        arg0SliderScroller.posChanged = true;
        arg0SliderScroller.y = cast(_setV, Float);
        };
            var24 = var23;
            var _tween: Tween = Tweenie.inlineL357(arg0Tw, var101, var24, null, boxScrollerY2 + (hei2 + Std.int(var100) * 2) * -(this.choicesFlow.y / (this.choicesFlow.get_outerHeight() - this.choiceMask.height)), 200.0);
        }
    };
        this.boxScroller = UIBox.drawBoxMain(0.0, 0.0, 0, 0, 856613, null);
        this.choiceMask.addChild(this.boxScroller);
        var var17: Null<Float> = 0.5;
        var var18: Null<Float> = 0.5;
        var choiceMask2: h2d.Mask = this.choiceMask;
        if (var18 == null) {
            var18 = 0.0;
        }
        if (var17 == null) {
            var17 = 0.0;
        }
        var hSprite: HSprite = new HSprite(Assets.ui, "sliderButtonOff", 0, null);
        if (choiceMask2 != null) {
            choiceMask2.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var17, Float);
        pivot2.centerFactorY = cast(var18, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        var zzSmooth1: Null<Bool> = null;
        if (zzSmooth1 != null) {
            hSprite.smooth = zzSmooth1;
        }
        this.sliderScroller = hSprite;
        this.choicesFlow = new h2d.Flow(this.choiceMask);
        this.choicesFlow.set_isVertical(true);
        this.lines = ([] : Array<HSprite>);
        var fs: Array<h2d.Flow> = ([] : Array<h2d.Flow>);
        var inventoryNbWeapons: Int = pr.Game.ME.hero.inventory.nbWeapons;
        for (i in 0...inventoryNbWeapons) {
            var81 = pr.Game.ME;
            hero2 = var81.hero;
            fs.push(this.addItem(var81.hero.inventory.getEquippedWeaponOn(i), this.choicesFlow));
        }
        fs.push(this.addItem(pr.Game.ME.hero.inventory.getBackpackWeapon(), this.choicesFlow));
        var inventoryNbActives: Int = pr.Game.ME.hero.inventory.nbActives;
        for (i in 0...inventoryNbActives) {
            var101 = pr.Game.ME;
            hero3 = var101.hero;
            fs.push(this.addItem(var101.hero.inventory.getActiveOn(i), this.choicesFlow));
        }
        this.choicesFlow.addChild(this.cursor);
        this.choicesFlow.getProperties(this.cursor).set_isAbsolute(true);
        this.choicesFlow.onBeforeReflow = () -> {
        var f: h2d.Flow;
        var var47: ForgeUnderground;
        var fb2: FlowBox;
        var fbMinWidth: Int;
        var lFrameData: FrameData;
        var realX2: Float;
        var realY2: Float;
        var realWid2: Float;
        var realHei2: Float;
        var var25: h2d.col.IPoint;
        var rawTileWidth: Float;
        var rawTileHeight: Float;
        var var124: ForgeUnderground;
        var pixelScale: (Void -> Float);
        var pixelScale2: Float;
        var var1: Int = 0;
        while (true) {
            var length2: Int = fs.length;
            if (var1 >= length2) {
                break;
            }
            f = fs[var1];
            var1++;
            if (f != null) {
                f.reflow();
            }
        }
        this.choicesFlow.set_verticalSpacing(Std.int(this.get_pixelScale() * 5.0));
        for (l in this.lines) {
            var47 = this;
            fb2 = var47.fb;
            fbMinWidth = cast(var47.fb.minWidth, Int);
            if (!l.destroyed && l.lib != null && l.groupName != null && l.frameData != null) {
                lFrameData = l.frameData;
                l.rawTile.setPosition(lFrameData.x, lFrameData.y);
                l.rawTile.setSize(lFrameData.wid, lFrameData.hei);
                realX2 = lFrameData.realX;
                realY2 = lFrameData.realY;
                realWid2 = lFrameData.realWid;
                realHei2 = lFrameData.realHei;
                var25 = new h2d.col.IPoint();
                if (!l.pivot.isUndefined && !l.pivot.usingFactor) {
                    var25.x = -Std.int(l.pivot.coordX + realX2);
                    var25.y = -Std.int(l.pivot.coordY + realY2);
                } else {
                    if (!l.pivot.isUndefined && l.pivot.usingFactor) {
                        var25.x = -Std.int(realWid2 * l.pivot.centerFactorX + realX2);
                        var25.y = -Std.int(realHei2 * l.pivot.centerFactorY + realY2);
                    }
                }
            } else {
                rawTileWidth = l.rawTile.width;
                rawTileHeight = l.rawTile.height;
                var25 = new h2d.col.IPoint();
                if (!l.pivot.isUndefined && !l.pivot.usingFactor) {
                    var25.x = -Std.int(l.pivot.coordX);
                    var25.y = -Std.int(l.pivot.coordY);
                } else {
                    if (!l.pivot.isUndefined && l.pivot.usingFactor) {
                        var25.x = -Std.int(rawTileWidth * l.pivot.centerFactorX);
                        var25.y = -Std.int(rawTileHeight * l.pivot.centerFactorY);
                    }
                }
            }
            l.rawTile.dx = var25.x;
            l.rawTile.dy = var25.y;
            l.posChanged = true;
            l.scaleX = (fbMinWidth >> 1) / l.rawTile.width;
            var124 = this;
            pixelScale = var124.get_pixelScale;
            pixelScale2 = var124.get_pixelScale();
            l.posChanged = true;
            l.scaleY = pixelScale2;
        }
        return;
    };
        this.choicesFlow.onAfterReflow = function() {
        var var12: Bool;
        if (this.choices.length != 0) {
            var var16: Array<{ var canBeUsed: (Void -> Bool); var cb: (Void -> Void); var f: FlowBox; var isDisabled: Bool; var onSelect: (Void -> Void); }> = ([] : Array<{ var canBeUsed: (Void -> Bool); var cb: (Void -> Void); var f: FlowBox; var isDisabled: Bool; var onSelect: (Void -> Void); }>);
            for (var9 in this.choices) {
                if (!var9.isDisabled) {
                    var16.push(var9);
                }
            }
            var12 = var16.length == 0;
        } else {
            var12 = true;
        }
        if (var12) {
            return;
        }
        while (this.choices[this.currentIdx].isDisabled) {
            this.currentIdx--;
            this.select(true, false);
        }
    };
        if (this.choices.length != 0) {
            var var120: Array<{ var canBeUsed: (Void -> Bool); var cb: (Void -> Void); var f: FlowBox; var isDisabled: Bool; var onSelect: (Void -> Void); }> = ([] : Array<{ var canBeUsed: (Void -> Bool); var cb: (Void -> Void); var f: FlowBox; var isDisabled: Bool; var onSelect: (Void -> Void); }>);
            for (var47 in this.choices) {
                if (!var47.isDisabled) {
                    var120.push(var47);
                }
            }
            var49 = var120.length == 0;
        } else {
            var49 = true;
        }
        if (var49) {
            this.emptyText = Assets.makeText(GetText.inlineL113(Lang.t, "Pas d'améliorations possible avec votre équipement actuel", null), null, true, null);
            this.emptyText.set_textAlign(h2d.Align.Center);
            this.choiceMask.addChild(this.emptyText);
        }
    }

    public function addItem(i: tool.InventItem, parent: h2d.Flow): h2d.Flow {
        var var47: (Void -> Void);
        var var116: (Void -> Void);
        if (i == null || !i.canBeForged()) {
            return null;
        }
        if (this.choices.length > 0) {
            var choicesFlow2: h2d.Flow = this.choicesFlow;
            var l: HSprite = new HSprite(Assets.ui, "walterWhite", 0, null);
            if (choicesFlow2 != null) {
                choicesFlow2.addChild(l);
            }
            var lPivot: SpritePivot = l.pivot;
            lPivot.centerFactorX = 0.0;
            lPivot.centerFactorY = 0.0;
            lPivot.usingFactor = true;
            lPivot.isUndefined = false;
            var zzSmooth2: Null<Bool> = null;
            if (zzSmooth2 != null) {
                l.smooth = zzSmooth2;
            }
            var v02: Null<Float> = (cast Data.gui.byId.get("co_alphaLine") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v02 == null) {
                throw "Castle - GUI : there is no float value for " + "co_alphaLine";
            }
            l.alpha = cast(v02, Float);
            this.lines.push(l);
        }
        var itemFlow: h2d.Flow = new h2d.Flow(parent);
        itemFlow.set_verticalAlign(h2d.FlowAlign.Left);
        var icon: Skill = new Skill(null, itemFlow, false);
        icon.useItem(i);
        var choiceFlow: h2d.Flow = new h2d.Flow(itemFlow);
        choiceFlow.set_isVertical(true);
        var rerollFlow: FlowBox = FlowBox.createBoxMain(choiceFlow, 6, 7, 0);
        rerollFlow.set_verticalAlign(h2d.FlowAlign.Middle);
        rerollFlow.box.alpha = 0.2;
        var rerollText: Text = Assets.makeText(GetText.inlineL113(Lang.t, "Reforger les {modificateurs@AF}", null), null, true, rerollFlow);
        var rerollGold: Text = Assets.makeText(null, null, true, rerollFlow);
        rerollFlow.getProperties(rerollGold).horizontalAlign = h2d.FlowAlign.Right;
        var var44: (Void -> Bool) = function(): Bool {
        var cost: Int = i.getForgeRerollCost();
        if (i.getAdjustedItemLevel() <= 1) {
            return false;
        }
        return pr.Game.ME != null && pr.Game.ME.data != null && pr.Game.ME.data.money >= cost;
    };
        var var45: (Void -> Bool) = () -> {
        var cost: Int = i.getForgeRerollCost();
        this.reforge(i, null);
        rerollFlow.reflow();
        Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/inter/pick_buy.wav", hxd.res.Sound) : hxd.res.Sound), null);
        pr.Game.ME.hero.substractMoney(cost);
        this.count.setValue(pr.Game.ME.data.money, true);
        this.setItemDesc(i);
        return true;
    };
        var47 = var45;
        var choiceReroll: { var canBeUsed: (Void -> Bool); var cb: (Void -> Void); var f: FlowBox; var isDisabled: Bool; var onSelect: (Void -> Void); } = this.registerChoice(rerollFlow, var44, var47, () -> this.setItemDesc(i));
        rerollFlow.set_enableInteractive(true);
        rerollFlow.interactive.set_cursor(hxd.Cursor.Button);
        rerollFlow.interactive.propagateEvents = true;
        rerollFlow.interactive.onClick = (this_) -> {
        this.currentIdx = this.choices.indexOf(choiceReroll, null);
        this.select(true, false);
        this.onValidate();
        return;
    };
        rerollFlow.interactive.onMove = (__lam0: hxd.Event) -> __anon_36927(__ClosureCtx_23992.Ctx(this, choiceReroll), __lam0);
        rerollFlow.onBeforeReflow = () -> {
        var var25: String;
        var var71: Int;
        var cost: Int = i.getForgeRerollCost();
        var adjustedItemLevel: Int = i.getAdjustedItemLevel();
        choiceReroll.isDisabled = adjustedItemLevel <= 1;
        rerollFlow.set_visible(!choiceReroll.isDisabled);
        var notEnoughMoney: Bool = pr.Game.ME.data.money < cost;
        var var43: Int = Std.int(cast(this.fb.minWidth, Int) * 0.45);
        var maxWidth: Null<Int> = rerollFlow.set_maxWidth(var43);
        rerollFlow.set_minWidth(maxWidth);
        rerollFlow.alpha = (notEnoughMoney ? 0.5 : 1.0);
        icon.onResize();
        var var53: Float = Skill.ICONBG_SIZE + (icon.mainBg == null ? 0 : 12);
        var var56: Int = Std.int(icon.get_pixelScale() * var53);
        rerollFlow.set_minHeight(var56);
        rerollText.onResize();
        rerollText.set_textColor((notEnoughMoney ? 8355711 : 16777215));
        if (cost == 0) {
            var25 = "";
        } else {
            var25 = Lang.t.untranslated(cost + "{iconCoin@img}");
        }
        rerollGold.set_text(var25);
        rerollGold.onResize();
        if (notEnoughMoney) {
            var71 = cast(Text.COLORS.get("LO"), Int);
        } else {
            var71 = cast(Text.COLORS.get("GO"), Int);
        }
        rerollGold.set_textColor(var71);
        return;
    };
        var refineFlow: FlowBox = FlowBox.createBoxMain(choiceFlow, 6, 7, 0);
        refineFlow.set_verticalAlign(h2d.FlowAlign.Middle);
        refineFlow.box.alpha = 0.2;
        var refineText: Text = Assets.makeText(null, null, true, refineFlow);
        var refineGold: Text = Assets.makeText(null, null, true, refineFlow);
        refineFlow.getProperties(refineGold).horizontalAlign = h2d.FlowAlign.Right;
        var var113: (Void -> Bool) = function(): Bool {
        var var21: Bool;
        var cost: Int = i.getForgeRefineCost();
        if (!i.canBeForged()) {
            return false;
        }
        if (Main.ME.user == null || i.getUpgradeLevel() >= Main.ME.user.itemMeta.f_getMaxUpgradeLevel()) {
            return false;
        }
        if (pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.numForgeRefine >= 0) {
            var var33: Int = 0;
            var affixesLength: Int = i.affixes.length;
            for (lPivot in 0...affixesLength) {
                if (i.affixes[lPivot] == "ForgeRefined") {
                    var33++;
                }
            }
            var21 = var33 >= pr.Game.ME.data.cgData.numForgeRefine + 1;
        } else {
            var21 = false;
        }
        if (var21) {
            return false;
        }
        var var44: String = "ForgeRefined";
        var var45: Int = 0;
        var var46: Int = 0;
        var affixesLength2: Int = i.affixes.length;
        for (var49 in 0...affixesLength2) {
            if (i.affixes[var49] == "ForgeRefined") {
                var45++;
            }
        }
        if (var45 >= Main.ME.user.itemMeta.getForgeMaxRefineCount() && (pr.Game.ME.data.cgData == null || pr.Game.ME.data.cgData.numForgeRefine == -1)) {
            return false;
        }
        if (i.hasAffix("Legendary")) {
            return false;
        }
        return pr.Game.ME.data.money >= cost;
    };
        var var115: (Void -> Bool) = () -> {
        var cost: Int = i.getForgeRefineCost();
        this.reforge(i, 1);
        i.removeAllAffixes("Rerolled");
        i.addAffix("ForgeRefined");
        Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/inter/pick_buy.wav", hxd.res.Sound) : hxd.res.Sound), null);
        pr.Game.ME.hero.substractMoney(cost);
        pr.Game.ME.hud.moneyCount.setValue(pr.Game.ME.data.money, true);
        this.count.setValue(pr.Game.ME.data.money, true);
        this.setItemDesc(i);
        return true;
    };
        var116 = var115;
        var choiceRefine: { var canBeUsed: (Void -> Bool); var cb: (Void -> Void); var f: FlowBox; var isDisabled: Bool; var onSelect: (Void -> Void); } = this.registerChoice(refineFlow, var113, var116, () -> this.setItemDesc(i));
        refineFlow.set_enableInteractive(true);
        refineFlow.interactive.set_cursor(hxd.Cursor.Button);
        refineFlow.interactive.propagateEvents = true;
        refineFlow.interactive.onClick = (this_) -> {
        this.currentIdx = this.choices.indexOf(choiceRefine, null);
        this.select(true, false);
        this.onValidate();
        return;
    };
        refineFlow.interactive.onMove = (__lam0: hxd.Event) -> __anon_36933(__ClosureCtx_23992.Ctx(this, choiceRefine), __lam0);
        refineFlow.onBeforeReflow = () -> {
        var choicesFlow2: Int;
        var affixesLength: Int;
        var var21: String;
        var var25: Bool;
        var var82: String;
        var var26: Bool;
        var var148: String;
        var var160: Int;
        var cost: Int = i.getForgeRefineCost();
        if (i.getUpgradeLevel() < Main.ME.user.itemMeta.f_getMaxUpgradeLevel() && !i.hasAffix("Legendary")) {
            if (pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.numForgeRefine >= 0) {
                choicesFlow2 = 0;
                affixesLength = i.affixes.length;
                for (var18 in 0...affixesLength) {
                    var21 = i.affixes[var18];
                    if (var21 == "ForgeRefined") {
                        choicesFlow2++;
                    }
                }
                var25 = choicesFlow2 >= pr.Game.ME.data.cgData.numForgeRefine + 1;
            } else {
                var25 = false;
            }
        } else {
            var25 = true;
        }
        if (!var25) {
            var var73: Int = 0;
            var affixesLength2: Int = i.affixes.length;
            for (var78 in 0...affixesLength2) {
                var82 = i.affixes[var78];
                if (var82 == "ForgeRefined") {
                    var73++;
                }
            }
            var26 = var73 >= Main.ME.user.itemMeta.getForgeMaxRefineCount() && (pr.Game.ME.data.cgData == null || pr.Game.ME.data.cgData.numForgeRefine == -1);
        } else {
            var26 = true;
        }
        choiceRefine.isDisabled = var26;
        refineFlow.set_visible(!choiceRefine.isDisabled);
        var notEnoughMoney: Bool = pr.Game.ME.data.money < cost;
        var var111: Int = Std.int(cast(this.fb.minWidth, Int) * 0.45);
        var maxWidth: Null<Int> = refineFlow.set_maxWidth(var111);
        refineFlow.set_minWidth(maxWidth);
        refineFlow.alpha = (notEnoughMoney ? 0.5 : 1.0);
        icon.onResize();
        var var122: Float = Skill.ICONBG_SIZE + (icon.mainBg == null ? 0 : 12);
        var var125: Int = Std.int(icon.get_pixelScale() * var122);
        refineFlow.set_minHeight(var125);
        var var132: Int = Std.int(this.get_pixelScale() * 2.0);
        refineFlow.getProperties(refineText).paddingTop = -var132;
        var var140: String = GetText.inlineL113(Lang.t, "Augmenter en qualité \"::q::\"", { _q: Lang.getRawItemUpgradeSuffix(i.getUpgradeLevel() + 1, false) });
        refineText.set_text(var140);
        refineText.onResize();
        refineText.set_textColor((notEnoughMoney ? 8355711 : 16777215));
        if (cost == 0) {
            var148 = "";
        } else {
            var148 = Lang.t.untranslated(cost + "{iconCoin@img}");
        }
        refineGold.set_text(var148);
        refineGold.onResize();
        if (notEnoughMoney) {
            var160 = cast(Text.COLORS.get("LO"), Int);
        } else {
            var160 = cast(Text.COLORS.get("GO"), Int);
        }
        refineGold.set_textColor(var160);
        return;
    };
        choiceFlow.onBeforeReflow = () -> {
        rerollFlow.reflow();
        refineFlow.reflow();
        var var7: Int = Std.int(this.get_pixelScale() * 3.0);
        choiceFlow.set_verticalSpacing(var7);
        return;
    };
        itemFlow.onBeforeReflow = () -> {
        choiceFlow.reflow();
        var var7: Int = Std.int(this.get_pixelScale() * 3.0);
        itemFlow.set_horizontalSpacing(var7);
        icon.onResize();
        return;
    };
        itemFlow.reflow();
        return itemFlow;
    }

    public function reforge(i: tool.InventItem, bonusUpLevel: Null<Int> = 0): Void {
        var dataAffix: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId2: haxe.ds.StringMap<Dynamic>;
        var var54: Int;
        var var10: Array<String>;
        var dataAffix2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId3: haxe.ds.StringMap<Dynamic>;
        var containAvancedAffix: Bool;
        var ig: ItemGen = new ItemGen(Std.random(999999), false);
        if (bonusUpLevel == 0) {
            var original: tool.InventItem = i.clone(true, null);
            var keptAffixes: Array<String> = ([] : Array<String>);
            var k: String = null;
            for (k_it in i.affixes) {
                k = k_it;
                dataAffix = Data.affix;
                byId2 = dataAffix.byId;
                if ((cast dataAffix.byId.get(k) : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).keepOnReroll) {
                    keptAffixes.push(k);
                }
            }
            var up: Int = i.getUpgradeLevel();
            var legendary: Bool = i.hasAffix("Legendary");
            var colorless: Bool = i.hasAffix("Colorless");
            var retries: Int = 50;
            while (true) {
                ig.generateStats(i, Main.ME.user, up + cast(bonusUpLevel, Int), legendary, colorless, false, keptAffixes);
                var54 = retries;
                retries--;
                if (var54 > 0 && i.getAffixSimilarityRatio(original) >= 0.7) {
                    continue;
                }
                break;
            }
            for (k in keptAffixes) {
                i.addAffix(k, true);
            }
            i.addAffix("Rerolled");
        } else {
            var aff: Int = i.getMiscAffixCount();
            i.addAffix("QualityUp");
            var var66: Int = i.getMiscAffixCount() - aff;
            if (var66 > 0) {
                var10 = ([] : Array<String>);
                for (var75 in i.affixes) {
                    dataAffix2 = Data.affix;
                    byId3 = dataAffix2.byId;
                    if ((cast dataAffix2.byId.get(var75) : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).group == 3) {
                        var10.push(var75);
                    }
                }
                containAvancedAffix = var10.length > 0;
                ig.tryAddAffixes(i, var66, i.hasAffix("Legendary"), false, containAvancedAffix);
            }
        }
        pr.Game.ME.hero.onEquipedItemsChange(true);
    }

    public function setItemDesc(i: tool.InventItem): Void {
        if (this.itemDesc == null) {
            var nWid: Null<Float> = null;
            var nSyn: Null<Bool> = null;
            var nNeu: Null<Bool> = null;
            this.itemDesc = new NewItemDesc(this, i, nWid, null, nSyn, nNeu);
            this.itemDesc.onResize(cast -1, this.choiceMask.height);
            this.fb.addChild(this.itemDesc);
            this.fb.getProperties(this.itemDesc).set_isAbsolute(true);
        } else {
            this.itemDesc.setItem(i);
            this.itemDesc.onResize(cast -1, this.choiceMask.height);
        }
    }

    public function registerChoice(f: FlowBox, canBeUsed: (Void -> Bool), cb: (Void -> Void), onSelect: (Void -> Void)): { var canBeUsed: (Void -> Bool); var cb: (Void -> Void); var f: FlowBox; var isDisabled: Bool; var onSelect: (Void -> Void); } {
        var c: { var canBeUsed: (Void -> Bool); var cb: (Void -> Void); var f: FlowBox; var isDisabled: Bool; var onSelect: (Void -> Void); } = { f: f, canBeUsed: canBeUsed, cb: cb, onSelect: onSelect, isDisabled: false };
        this.choices.push(c);
        return c;
    }

    public function select(instant: Bool, scroll: Bool = true): Void {
        var var17: Bool;
        var var19: Bool;
        var var24: h2d.Tile;
        var fBox3: UIBox;
        var var234: Float;
        var fBox4: UIBox;
        var choicesFlow2: h2d.Flow;
        var tw2: Tweenie;
        var v02: Null<Float>;
        var var58: (Void -> Dynamic);
        var var309: (Void -> Float);
        var var59: ((Dynamic) -> Void);
        var var60: ((Float) -> Void);
        var _tween: Tween;
        var fBox5: UIBox;
        var var333: Float;
        var fBox6: UIBox;
        var tw3: Tweenie;
        var v03: Null<Float>;
        var var379: (Void -> Dynamic);
        var var380: (Void -> Float);
        var var381: ((Dynamic) -> Void);
        var var382: ((Float) -> Void);
        var tw4: Tweenie;
        var v04: Null<Float>;
        var var403: (Void -> Dynamic);
        var var404: (Void -> Float);
        var var405: ((Dynamic) -> Void);
        var var406: ((Float) -> Void);
        var var424: (Void -> Float);
        var var426: ((Float) -> Void);
        var cursor2: h2d.TileGroup.ScaleGrid = this.cursor;
        if (this.choices.length != 0) {
            var var65: Array<{ var canBeUsed: (Void -> Bool); var cb: (Void -> Void); var f: FlowBox; var isDisabled: Bool; var onSelect: (Void -> Void); }> = ([] : Array<{ var canBeUsed: (Void -> Bool); var cb: (Void -> Void); var f: FlowBox; var isDisabled: Bool; var onSelect: (Void -> Void); }>);
            for (var14 in this.choices) {
                if (!var14.isDisabled) {
                    var65.push(var14);
                }
            }
            var17 = var65.length == 0;
        } else {
            var17 = true;
        }
        cursor2.set_visible(!var17);
        if (this.choices.length != 0) {
            var var80: Array<{ var canBeUsed: (Void -> Bool); var cb: (Void -> Void); var f: FlowBox; var isDisabled: Bool; var onSelect: (Void -> Void); }> = ([] : Array<{ var canBeUsed: (Void -> Bool); var cb: (Void -> Void); var f: FlowBox; var isDisabled: Bool; var onSelect: (Void -> Void); }>);
            for (var85 in this.choices) {
                if (!var85.isDisabled) {
                    var80.push(var85);
                }
            }
            var19 = var80.length == 0;
        } else {
            var19 = true;
        }
        if (var19) {
            return;
        }
        if (this.currentIdx < 0) {
            this.currentIdx = this.choices.length - 1;
        }
        var currentIdx2: Int = this.currentIdx;
        if (currentIdx2 >= this.choices.length) {
            this.currentIdx = 0;
        }
        this.tw.completeAll();
        if (this.choices[this.currentIdx] != null) {
            var pt: h2d.col.Point = this.cursor.parent.globalToLocal(this.choices[this.currentIdx].f.localToGlobal(null));
            if (this.choices[this.currentIdx].canBeUsed()) {
                var24 = Assets.ui.getTile("boxSelect", 0, (null : libs.heaps.slib.TileFlipMode));
            } else {
                var24 = Assets.ui.getTile("boxSelectRed", 0, (null : libs.heaps.slib.TileFlipMode));
            }
            this.cursor.tile = var24;
            var cursor4: h2d.TileGroup.ScaleGrid = this.cursor;
            var var133: Float = pt.x - Std.int(this.get_pixelScale() * 3.0);
            var var138: Float = pt.y - Std.int(this.get_pixelScale() * 3.0);
            cursor4.posChanged = true;
            cursor4.x = var133;
            cursor4.posChanged = true;
            cursor4.y = var138;
            var cursor5: h2d.TileGroup.ScaleGrid = this.cursor;
            var fBox: UIBox = this.choices[this.currentIdx].f.box;
            var var157: Int = fBox.wid + Std.int(fBox.padH * fBox.get_pixelScale()) * 2;
            var var162: Int = Std.int(this.get_pixelScale() * 6.0);
            var pixelScale: Float = this.get_pixelScale();
            cursor5.set_width(Std.int((var157 + var162) / pixelScale));
            var cursor3: h2d.TileGroup.ScaleGrid = this.cursor;
            var fBox2: UIBox = this.choices[this.currentIdx].f.box;
            var var184: Int = fBox2.hei + Std.int(fBox2.padV * fBox2.get_pixelScale()) * 2;
            var var189: Int = Std.int(this.get_pixelScale() * 6.0);
            var pixelScale2: Float = this.get_pixelScale();
            cursor3.set_height(Std.int((var184 + var189) / pixelScale2));
            this.choices[this.currentIdx].onSelect();
            var newY: Float = this.choicesFlow.y;
            var ptY: Float = this.choicesFlow.globalToLocal(this.choices[this.currentIdx].f.localToGlobal(null)).y;
            if (scroll) {
                fBox3 = this.choices[this.currentIdx].f.box;
                var234 = newY + ptY + fBox3.hei + Std.int(fBox3.padV * fBox3.get_pixelScale()) * 2;
                if (this.choiceMask.height * 0.75 < var234 && -(this.choicesFlow.get_outerHeight() - this.choiceMask.height) < newY) {
                    fBox4 = this.choices[this.currentIdx].f.box;
                    newY = -(ptY + fBox4.hei + Std.int(fBox4.padV * fBox4.get_pixelScale()) * 2 - this.choiceMask.height * 0.75);
                } else {
                    if (newY + ptY < this.choiceMask.height * 0.15 && newY < 0.0) {
                        newY = -(ptY - this.choiceMask.height * 0.15);
                    }
                }
                if (newY < -(this.choicesFlow.get_outerHeight() - this.choiceMask.height)) {
                    newY = -(this.choicesFlow.get_outerHeight() - this.choiceMask.height);
                }
                if (newY > 0.0) {
                    newY = 0.0;
                }
                if (instant) {
                    choicesFlow2 = this.choicesFlow;
                    choicesFlow2.posChanged = true;
                    choicesFlow2.y = newY;
                } else {
                    tw2 = this.tw;
                    v02 = (cast Data.gui.byId.get("ts_speedCursor") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                    if (v02 == null) {
                        throw "Castle - GUI : there is no float value for " + "ts_speedCursor";
                    }
                    var58 = () -> this.choicesFlow.y;
                    if (var58 == null) {
                        var309 = null;
                    } else {
                        var309 = () -> cast(var58(), Float);
                    }
                    var59 = function(_setV: Dynamic) {
        var arg0ChoicesFlow: h2d.Flow = this.choicesFlow;
        arg0ChoicesFlow.posChanged = true;
        arg0ChoicesFlow.y = cast(_setV, Float);
    };
                    var60 = var59;
                    _tween = tw2.create_(var309, var60, null, newY, TType.TEaseOut, cast(v02, Float) * 1000.0);
                }
            } else {
                fBox5 = this.choices[this.currentIdx].f.box;
                var333 = newY + ptY + fBox5.hei + Std.int(fBox5.padV * fBox5.get_pixelScale()) * 2;
                if (this.choiceMask.height < var333 && -(this.choicesFlow.get_outerHeight() - this.choiceMask.height) < newY) {
                    fBox6 = this.choices[this.currentIdx].f.box;
                    newY = -(ptY + fBox6.hei + Std.int(fBox6.padV * fBox6.get_pixelScale()) * 2 - this.choiceMask.height);
                    tw3 = this.tw;
                    v03 = (cast Data.gui.byId.get("ts_speedCursor") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                    if (v03 == null) {
                        throw "Castle - GUI : there is no float value for " + "ts_speedCursor";
                    }
                    var379 = () -> this.choicesFlow.y;
                    if (var379 == null) {
                        var380 = null;
                    } else {
                        var380 = () -> cast(var379(), Float);
                    }
                    var381 = function(_setV: Dynamic) {
        var arg0ChoicesFlow: h2d.Flow = this.choicesFlow;
        arg0ChoicesFlow.posChanged = true;
        arg0ChoicesFlow.y = cast(_setV, Float);
    };
                    var382 = var381;
                    _tween = tw3.create_(var380, var382, null, newY, TType.TEaseOut, cast(v03, Float) * 1000.0);
                } else {
                    if (newY + ptY < 0.0 && newY < 0.0) {
                        newY = -ptY;
                        tw4 = this.tw;
                        v04 = (cast Data.gui.byId.get("ts_speedCursor") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                        if (v04 == null) {
                            throw "Castle - GUI : there is no float value for " + "ts_speedCursor";
                        }
                        var403 = () -> this.choicesFlow.y;
                        if (var403 == null) {
                            var404 = null;
                        } else {
                            var404 = () -> cast(var403(), Float);
                        }
                        var405 = function(_setV: Dynamic) {
        var arg0ChoicesFlow: h2d.Flow = this.choicesFlow;
        arg0ChoicesFlow.posChanged = true;
        arg0ChoicesFlow.y = cast(_setV, Float);
    };
                        var406 = var405;
                        _tween = tw4.create_(var404, var406, null, -ptY, TType.TEaseOut, cast(v04, Float) * 1000.0);
                    }
                }
            }
            var tw5: Tweenie = this.tw;
            var boxScrollerY: Float = this.boxScroller.y;
            var boxScroller2: UIBox = this.boxScroller;
            var hei2: Int = boxScroller2.hei;
            var var422: Float = boxScroller2.padV * boxScroller2.get_pixelScale();
            var var423: (Void -> Dynamic) = () -> this.sliderScroller.y;
            if (var423 == null) {
                var424 = null;
            } else {
                var424 = () -> cast(var423(), Float);
            }
            var var425: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0SliderScroller: HSprite = this.sliderScroller;
        arg0SliderScroller.posChanged = true;
        arg0SliderScroller.y = cast(_setV, Float);
    };
            var426 = var425;
            _tween = Tweenie.inlineL357(tw5, var424, var426, null, boxScrollerY + (hei2 + Std.int(var422) * 2) * -(newY / (this.choicesFlow.get_outerHeight() - this.choiceMask.height)), 200.0);
        }
    }

    public function currentIsFirst(): Bool {
        var i: Int = 0;
        while (i < this.choices.length) {
            if (!this.choices[i].isDisabled) {
                return this.choices[this.currentIdx] == this.choices[i];
            }
            i++;
        }
        return false;
    }

    public function currentIsLast(): Bool {
        var i: Int = 0;
        while (i < this.choices.length) {
            if (!this.choices[this.choices.length - i - 1].isDisabled) {
                return this.choices[this.currentIdx] == this.choices[this.choices.length - i - 1];
            }
            i++;
        }
        return false;
    }

    public function onValidate(): Void {
        var cd2: Cooldown;
        var var46: Float;
        var var25: (Void -> Float);
        var var26: (Void -> Void);
        var var50: Float;
        var var51: Float;
        var var28: CdInst;
        var f3: FlowBox;
        var cBaseX2: Float;
        var var80: CdInst;
        if (!this.choices[this.currentIdx].canBeUsed()) {
            Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_error2.wav", hxd.res.Sound) : hxd.res.Sound), cast 1);
            if (!this.cd.fastCheck.exists(75497472)) {
                this.cBaseX = this.choices[this.currentIdx].f.x;
                cd2 = this.cd;
                var46 = 0.4 * this.cd.baseFps;
                var25 = function(): Float {
        var f2: FlowBox = this.choices[this.currentIdx].f;
        var arg0CBaseX: Float = this.cBaseX;
        f2.posChanged = true;
        f2.x = arg0CBaseX;
        return arg0CBaseX;
    };
                var26 = var25;
                var50 = Math.ffloor(var46 * 1000.0) / 1000.0;
                var51 = var50;
                var28 = cd2._getCdObject(75497472);
                if (var28 == null || !(var50 < var28.frames) || !false) {
                    if (var50 <= 0.0) {
                        if (var28 != null) {
                            cd2.cdList.remove(var28);
                            var28.frames = 0.0;
                            var28.cb = null;
                            cd2.fastCheck.remove(var28.k);
                        }
                    } else {
                        cd2.fastCheck.set(75497472, true);
                        if (var28 != null) {
                            var28.frames = var50;
                        } else {
                            cd2.cdList.push(new CdInst(75497472, var50));
                        }
                    }
                    if (var26 != null) {
                        if (var51 <= 0.0) {
                            f3 = this.choices[this.currentIdx].f;
                            cBaseX2 = this.cBaseX;
                            f3.posChanged = true;
                            f3.x = cBaseX2;
                        } else {
                            var80 = cd2._getCdObject(75497472);
                            if (var80 == null) {
                                throw 'cannot bind onComplete(${75497472}): cooldown ${75497472} isn\'t running';
                            }
                            var80.cb = var26;
                        }
                    }
                }
            }
        } else {
            this.choices[this.currentIdx].cb();
            this.onResize();
        }
    }

    public override function onResize(): Void {
        var var98: Int;
        var var115: Int;
        var var141: Int;
        var var61: h2d.col.IPoint;
        var var368: Int;
        super.onResize();
        this.fControlLabel.reflow();
        this.count.onResize();
        this.fCount.reflow();
        var fCount2: h2d.Flow = this.fCount;
        var var85: Float = this.fControlLabel.x + this.fControlLabel.get_outerWidth() - this.fCount.get_outerWidth();
        var var94: Float = this.fControlLabel.y - this.fCount.get_outerHeight() - Std.int(this.get_pixelScale() * 10.0);
        fCount2.posChanged = true;
        fCount2.x = var85;
        fCount2.posChanged = true;
        fCount2.y = var94;
        var fb2: FlowBox = this.fb;
        var fb3: FlowBox = this.fb;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var98 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var98 = hxd.Window.getInstance().get_width();
        }
        var v02: Null<Float> = (cast Data.gui.byId.get("co_windowWid") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + "co_windowWid";
        }
        fb2.set_minWidth(fb3.set_maxWidth(Std.int(var98 * (cast(v02, Float) * 0.01))));
        for (c in this.choices) {
            c.f.reflow();
        }
        this.choicesFlow.reflow();
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var115 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var115 = hxd.Window.getInstance().get_width();
        }
        var v03: Null<Float> = (cast Data.gui.byId.get("co_windowWid") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v03 == null) {
            throw "Castle - GUI : there is no float value for " + "co_windowWid";
        }
        var var129: Int = Std.int(var115 * (cast(v03, Float) * 0.01));
        var interactive2: h2d.Interactive = this.interactive;
        this.choiceMask.width = var129;
        interactive2.width = var129;
        if (this.choicesFlow.get_outerHeight() < Std.int(this.get_pixelScale() * 147.0)) {
            var141 = Std.int(this.get_pixelScale() * 147.0);
        } else {
            var141 = Std.int(this.get_pixelScale() * 200.0);
        }
        var interactive3: h2d.Interactive = this.interactive;
        this.choiceMask.height = var141;
        interactive3.height = var141;
        this.boxScroller.onResize(Std.int(this.get_pixelScale() * 10.0), this.choiceMask.height * 0.9);
        var boxScroller2: UIBox = this.boxScroller;
        var boxScroller3: UIBox = this.boxScroller;
        var var167: Float = (boxScroller3.wid + Std.int(boxScroller3.padH * boxScroller3.get_pixelScale()) * 2) * 0.5;
        boxScroller2.posChanged = true;
        boxScroller2.x = var167;
        boxScroller2.posChanged = true;
        boxScroller2.y = this.choiceMask.height * 0.05;
        var sliderScroller2: HSprite = this.sliderScroller;
        var pixelScale: Float = this.get_pixelScale();
        sliderScroller2.posChanged = true;
        sliderScroller2.scaleX = pixelScale;
        sliderScroller2.posChanged = true;
        sliderScroller2.scaleY = pixelScale;
        var sliderScroller3: HSprite = this.sliderScroller;
        var boxScrollerX: Float = this.boxScroller.x;
        var boxScroller4: UIBox = this.boxScroller;
        var var194: Float = boxScrollerX + (boxScroller4.wid + Std.int(boxScroller4.padH * boxScroller4.get_pixelScale()) * 2 >> 1);
        sliderScroller3.posChanged = true;
        sliderScroller3.x = var194;
        sliderScroller3.posChanged = true;
        var var47: Float = this.boxScroller.y;
        sliderScroller3.y = var47;
        this.boxScroller.set_visible(this.sliderScroller.set_visible(this.choicesFlow.get_outerHeight() > this.choiceMask.height));
        var choicesFlow2: h2d.Flow = this.choicesFlow;
        var outerHeight: Int = this.choicesFlow.get_outerHeight();
        if (this.choiceMask.height < outerHeight) {
            var boxScroller5: UIBox = this.boxScroller;
            var47 = boxScroller5.wid + Std.int(boxScroller5.padH * boxScroller5.get_pixelScale()) * 2 + this.boxScroller.x + Std.int(this.get_pixelScale() * 10.0);
        } else {
            var47 = 0.0;
        }
        choicesFlow2.posChanged = true;
        choicesFlow2.x = var47;
        if (this.emptyText != null) {
            var emptyText3: Text = this.emptyText;
            emptyText3.maxWidthWanted = this.choiceMask.width;
            emptyText3.onResize();
            this.emptyText.onResize();
            var emptyText4: Text = this.emptyText;
            var choiceMaskHeight: Int = this.choiceMask.height;
            var emptyText2: Text = this.emptyText;
            var var245: Int = Std.int(emptyText2.get_textHeight() * emptyText2.scaleY);
            emptyText4.posChanged = true;
            emptyText4.y = choiceMaskHeight - var245 >> 1;
        }
        this.title.onResize();
        var var256: Int = Std.int(this.get_pixelScale() * 5.0);
        this.fb.getProperties(this.title).paddingBottom = var256;
        this.subText.onResize();
        var var264: Int = Std.int(this.get_pixelScale() * 10.0);
        var properties: h2d.Flow.FlowProperties = this.fb.getProperties(this.subText);
        this.fb.getProperties(this.subText).paddingBottom = var264;
        properties.paddingTop = var264;
        var line3: HSprite = this.line;
        var fbMinWidth: Null<Int> = this.fb.minWidth;
        var pixelScale2: Float = this.get_pixelScale();
        var var278: Int = cast(fbMinWidth, Int) - Std.int(pixelScale2 * 12.0);
        var line2: HSprite = this.line;
        if (!line2.destroyed && line2.lib != null && line2.groupName != null && line2.frameData != null) {
            var frameData2: FrameData = line2.frameData;
            line2.rawTile.setPosition(frameData2.x, frameData2.y);
            line2.rawTile.setSize(frameData2.wid, frameData2.hei);
            var47 = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            var61 = new h2d.col.IPoint();
            if (!line2.pivot.isUndefined && !line2.pivot.usingFactor) {
                var61.x = -Std.int(line2.pivot.coordX + var47);
                var61.y = -Std.int(line2.pivot.coordY + realY2);
            } else {
                if (!line2.pivot.isUndefined && line2.pivot.usingFactor) {
                    var61.x = -Std.int(realWid2 * line2.pivot.centerFactorX + var47);
                    var61.y = -Std.int(realHei2 * line2.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var47 = line2.rawTile.width;
            var rawTileHeight: Float = line2.rawTile.height;
            var61 = new h2d.col.IPoint();
            if (!line2.pivot.isUndefined && !line2.pivot.usingFactor) {
                var61.x = -Std.int(line2.pivot.coordX);
                var61.y = -Std.int(line2.pivot.coordY);
            } else {
                if (!line2.pivot.isUndefined && line2.pivot.usingFactor) {
                    var61.x = -Std.int(var47 * line2.pivot.centerFactorX);
                    var61.y = -Std.int(rawTileHeight * line2.pivot.centerFactorY);
                }
            }
        }
        line2.rawTile.dx = var61.x;
        line2.rawTile.dy = var61.y;
        line3.posChanged = true;
        line3.scaleX = var278 / line2.rawTile.width;
        var line4: HSprite = this.line;
        var pixelScale3: Float = this.get_pixelScale();
        line4.posChanged = true;
        line4.scaleY = pixelScale3;
        this.fb.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        this.fb.reflow();
        var fb4: FlowBox = this.fb;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var368 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var368 = hxd.Window.getInstance().get_width();
        }
        var47 = var368 - this.fb.get_outerWidth() >> 1;
        var var382: Int = Std.int(this.fCount.y - this.fb.get_outerHeight()) >> 1;
        fb4.posChanged = true;
        fb4.x = var47;
        fb4.posChanged = true;
        fb4.y = var382;
        if (this.itemDesc != null) {
            this.itemDesc.onResize(cast -1, this.choiceMask.height);
            var itemDesc2: NewItemDesc = this.itemDesc;
            var fbBox: UIBox = this.fb.box;
            var var404: Int = fbBox.wid + Std.int(fbBox.padH * fbBox.get_pixelScale()) * 2 - this.itemDesc.wid;
            var fbPaddingRight: Int = this.fb.paddingRight;
            itemDesc2.posChanged = true;
            itemDesc2.x = var404 - fbPaddingRight;
            var itemDesc3: NewItemDesc = this.itemDesc;
            itemDesc3.posChanged = true;
            itemDesc3.y = this.fBars.y;
        }
        var cursor2: h2d.TileGroup.ScaleGrid = this.cursor;
        var pixelScale4: Float = this.get_pixelScale();
        cursor2.posChanged = true;
        cursor2.scaleX = pixelScale4;
        cursor2.posChanged = true;
        cursor2.scaleY = pixelScale4;
        this.select(true);
    }

    public override function onDispose(): Void {
        super.onDispose();
        if (pr.Game.ME != null) {
            pr.Game.ME.hud.show(null);
        }
        if (this.controller != null) {
            this.controller.dispose();
        }
        this.controller = null;
    }

    public override function update(): Void {
        var var104: Array<{ var canBeUsed: (Void -> Bool); var cb: (Void -> Void); var f: FlowBox; var isDisabled: Bool; var onSelect: (Void -> Void); }>;
        var var15: Bool;
        var controller5: tool.Controller.ControllerAccess;
        var parent3: tool.Controller;
        var var146: Int;
        var var154: Bool;
        var var158: Int;
        var var29: Bool;
        var var170: Int;
        var var31: Bool;
        var var180: Bool;
        var var200: Bool;
        var var207: Bool;
        var controller6: tool.Controller.ControllerAccess;
        var parent4: tool.Controller;
        var var249: Int;
        var var259: Bool;
        var var263: Int;
        var var273: Bool;
        var var277: Int;
        var var32: Bool;
        var var287: Bool;
        var var309: Bool;
        var cd2: Cooldown;
        var cdList2: Array<CdInst>;
        var k2: Int;
        var f2: FlowBox;
        var currentIdx2: Int;
        var currentIdx3: Int;
        var cd3: Cooldown;
        var var358: Float;
        var var361: CdInst;
        var var380: CdInst;
        var cd4: Cooldown;
        var var405: Float;
        var var408: CdInst;
        var var429: CdInst;
        var controller7: tool.Controller.ControllerAccess;
        var parent5: tool.Controller;
        var var487: Int;
        var var497: Bool;
        var var501: Int;
        var var511: Bool;
        var var515: Int;
        var var525: Bool;
        var var526: Bool;
        var var546: Bool;
        var var553: Bool;
        var controller8: tool.Controller.ControllerAccess;
        var parent6: tool.Controller;
        var var595: Int;
        var var605: Bool;
        var var609: Int;
        var var619: Bool;
        var var623: Int;
        var var52: Bool;
        var var633: Bool;
        var var655: Bool;
        var cd5: Cooldown;
        var cdList3: Array<CdInst>;
        var k3: Int;
        var f3: FlowBox;
        var currentIdx4: Int;
        var currentIdx5: Int;
        var cd6: Cooldown;
        var var720: Float;
        var var723: CdInst;
        var var744: CdInst;
        var cd7: Cooldown;
        var var770: Float;
        var var773: CdInst;
        var var794: CdInst;
        var controller9: tool.Controller.ControllerAccess;
        var parent7: tool.Controller;
        var var851: Int;
        var var861: Bool;
        var var865: Int;
        var var875: Bool;
        var var879: Int;
        var var889: Bool;
        var var890: Bool;
        var var910: Bool;
        var controller2: tool.Controller.ControllerAccess;
        var parent8: tool.Controller;
        var var952: Int;
        var var962: Bool;
        var var966: Int;
        var var975: Bool;
        var var979: Int;
        var var55: Bool;
        var var989: Bool;
        var var1009: Bool;
        var var1012: Bool;
        var cd8: Cooldown;
        var cdList4: Array<CdInst>;
        var k4: Int;
        var controller10: tool.Controller.ControllerAccess;
        var parent9: tool.Controller;
        var var1078: Int;
        var var1088: Bool;
        var var1092: Int;
        var var1102: Bool;
        var var1106: Int;
        var var56: Bool;
        var var1116: Bool;
        var controller11: tool.Controller.ControllerAccess;
        var parent10: tool.Controller;
        var var1162: Int;
        var var1172: Bool;
        var var1176: Int;
        var var1186: Bool;
        var var1190: Int;
        var var57: Bool;
        var var1200: Bool;
        var controller3: tool.Controller.ControllerAccess;
        var var1205: Int;
        var cameraSticks: Array<Int>;
        var rightDeadZone2: Null<Float>;
        var parent11: tool.Controller;
        var var1226: Int;
        var var1235: Bool;
        var var1239: Int;
        var var1248: Bool;
        var var1252: Int;
        var var67: Bool;
        var var1223: Float;
        var parent2: tool.Controller;
        var var1292: Int;
        var var1302: Bool;
        var var1306: Int;
        var var68: Bool;
        var var1318: Int;
        var var70: Bool;
        var var1356: Float;
        var parent12: tool.Controller;
        var parentGc: GamePad;
        var var1366: Float;
        var var1367: Float;
        var var1370: Int;
        var device2: hxd.Pad;
        var var1379: Float;
        var var1384: Float;
        var var1385: Float;
        var var1391: Bool;
        var itemDesc2: NewItemDesc;
        var var1392: Bool;
        var scrollableContent2: h2d.Layers;
        var var1403: Float;
        var scrollableContentY: Float;
        var scrollableContent3: h2d.Layers;
        var var1414: Float;
        var scrollableContent4: h2d.Layers;
        var controller12: tool.Controller.ControllerAccess;
        var parent13: tool.Controller;
        var var1466: Int;
        var var1476: Bool;
        var var1480: Int;
        var var1490: Bool;
        var var1494: Int;
        var var1504: Bool;
        var var1505: Bool;
        var controller4: tool.Controller.ControllerAccess;
        var var1513: Int;
        var cameraSticks2: Array<Int>;
        var rightDeadZone3: Null<Float>;
        var parent14: tool.Controller;
        var var1537: Int;
        var var1547: Bool;
        var var1551: Int;
        var var1561: Bool;
        var var1565: Int;
        var var1575: Bool;
        var var1532: Float;
        var parent15: tool.Controller;
        var var1607: Int;
        var var1617: Bool;
        var var1621: Int;
        var var86: Bool;
        var var1634: Int;
        var var87: Bool;
        var var1674: Float;
        var parent16: tool.Controller;
        var parentGc2: GamePad;
        var var1685: Float;
        var var1686: Float;
        var var1694: Int;
        var device3: hxd.Pad;
        var var1704: Float;
        var var1709: Float;
        var var1712: Float;
        var var1718: Bool;
        var itemDesc3: NewItemDesc;
        var var1721: Bool;
        var scrollableContent5: h2d.Layers;
        var var1733: Float;
        var scrollableContentY2: Float;
        var scrollableContent6: h2d.Layers;
        var var1744: Float;
        var scrollableContent7: h2d.Layers;
        var parent17: tool.Controller;
        var var1796: Int;
        var var1806: Bool;
        var var1810: Int;
        var var1820: Bool;
        var var1824: Int;
        var var1834: Bool;
        var var1835: Bool;
        var tw2: Tweenie;
        var var91: (Void -> Dynamic);
        var var92: (Void -> Float);
        var var93: ((Dynamic) -> Void);
        var var94: ((Float) -> Void);
        var tw3: Tweenie;
        var var1855: (Void -> Dynamic);
        var var1856: (Void -> Float);
        var var1857: ((Dynamic) -> Void);
        var var1858: ((Float) -> Void);
        var tw4: Tweenie;
        var var1866: (Void -> Dynamic);
        var var1867: (Void -> Float);
        var var1868: ((Dynamic) -> Void);
        var var1869: ((Float) -> Void);
        var fbY: Float;
        var var1876: Int;
        super.update();
        if (!this.cd.fastCheck.exists(33554432) && this.controller != null) {
            if (this.choices.length != 0) {
                var104 = ([] : Array<{ var canBeUsed: (Void -> Bool); var cb: (Void -> Void); var f: FlowBox; var isDisabled: Bool; var onSelect: (Void -> Void); }>);
                for (var13 in this.choices) {
                    if (!var13.isDisabled) {
                        var104.push(var13);
                    }
                }
                var15 = var104.length == 0;
            } else {
                var15 = true;
            }
            if (!var15) {
                if (!this.currentIsLast()) {
                    controller5 = this.controller;
                    if (!controller5.manualLock && !controller5.parent.isLocked && (controller5.parent.exclusiveId == null || controller5.parent.exclusiveId == controller5.id) && !(Sys.time() < controller5.parent.suspendTimer)) {
                        parent3 = controller5.parent;
                        if (!parent3.padIsDown(parent3.get_bindings().padA[12]) && !parent3.padIsDown(parent3.get_bindings().padB[12]) && !parent3.padIsDown(parent3.get_bindings().padC[12])) {
                            var146 = parent3.get_bindings().primary[12];
                            if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var146 >= 0) {
                                var154 = hxd.Key.isDown(var146);
                            } else {
                                var154 = false;
                            }
                            if (!var154) {
                                var158 = parent3.get_bindings().secondary[12];
                                if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var158 >= 0) {
                                    var29 = hxd.Key.isDown(var158);
                                } else {
                                    var29 = false;
                                }
                            } else {
                                var29 = true;
                            }
                            if (!var29) {
                                var170 = parent3.get_bindings().third[12];
                                if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var170 >= 0) {
                                    var31 = hxd.Key.isDown(var170);
                                } else {
                                    var31 = false;
                                }
                                var180 = var31;
                            } else {
                                var180 = true;
                            }
                        } else {
                            var180 = true;
                        }
                        var200 = var180 || parent3.padIsDown(parent3.defaultInputsForDir(12)[0]) || parent3.padIsDown(parent3.defaultInputsForDir(12)[1]);
                    } else {
                        var200 = false;
                    }
                    var207 = var200 && !this.cd.fastCheck.exists(54525952);
                } else {
                    controller6 = this.controller;
                    if (!controller6.manualLock && !controller6.parent.isLocked && (controller6.parent.exclusiveId == null || controller6.parent.exclusiveId == controller6.id) && !(Sys.time() < controller6.parent.suspendTimer)) {
                        parent4 = controller6.parent;
                        if (!parent4.padIsPressed(parent4.get_bindings().padA[12]) && !parent4.padIsPressed(parent4.get_bindings().padB[12]) && !parent4.padIsPressed(parent4.get_bindings().padC[12])) {
                            var249 = parent4.get_bindings().primary[12];
                            if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var249 >= 0) {
                                var259 = hxd.Key.isPressed(var249);
                            } else {
                                var259 = false;
                            }
                            if (!var259) {
                                var263 = parent4.get_bindings().secondary[12];
                                if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var263 >= 0) {
                                    var273 = hxd.Key.isPressed(var263);
                                } else {
                                    var273 = false;
                                }
                            } else {
                                var273 = true;
                            }
                            if (!var273) {
                                var277 = parent4.get_bindings().third[12];
                                if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var277 >= 0) {
                                    var32 = hxd.Key.isPressed(var277);
                                } else {
                                    var32 = false;
                                }
                                var287 = var32;
                            } else {
                                var287 = true;
                            }
                        } else {
                            var287 = true;
                        }
                        var207 = var287 || parent4.padIsPressed(parent4.defaultInputsForDir(12)[0]) || parent4.padIsPressed(parent4.defaultInputsForDir(12)[1]);
                    } else {
                        var207 = false;
                    }
                }
                if (var207) {
                    var309 = Math.isNaN(this.cBaseX);
                    if (!var309) {
                        cd2 = this.cd;
                        for (var34 in cd2.cdList) {
                            if (var34.k == 75497472) {
                                cdList2 = cast cd2.cdList;
                                cd2.cdList.remove(var34);
                                var34.frames = 0.0;
                                var34.cb = null;
                                k2 = var34.k;
                                cd2.fastCheck.remove(var34.k);
                                break;
                            }
                        }
                        f2 = this.choices[this.currentIdx].f;
                        f2.posChanged = true;
                        f2.x = this.cBaseX;
                        this.cBaseX = Math.NaN;
                    }
                    Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound) : hxd.res.Sound), 0.5);
                    while (true) {
                        currentIdx2 = this.currentIdx;
                        this.currentIdx++;
                        this.select(false);
                        currentIdx3 = this.currentIdx;
                        if (!this.choices[this.currentIdx].isDisabled) {
                            break;
                        }
                    }
                    cd3 = this.cd;
                    var358 = Math.ffloor((this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * this.cd.baseFps * 1000.0) / 1000.0;
                    var361 = cd3._getCdObject(54525952);
                    if (var361 == null || !(var358 < var361.frames) || !false) {
                        if (var358 <= 0.0) {
                            if (var361 != null) {
                                cd3.cdList.remove(var361);
                                var361.frames = 0.0;
                                var361.cb = null;
                                cd3.fastCheck.remove(var361.k);
                            }
                        } else {
                            cd3.fastCheck.set(54525952, true);
                            if (var361 != null) {
                                var361.frames = var358;
                            } else {
                                cd3.cdList.push(new CdInst(54525952, var358));
                            }
                        }
                        var zzCb1: (Void -> Dynamic) = null;
                        if (zzCb1 != null) {
                            if (var358 <= 0.0) {
                                (zzCb1 : () -> Dynamic)();
                            } else {
                                var380 = cd3._getCdObject(54525952);
                                if (var380 == null) {
                                    throw 'cannot bind onComplete(${54525952}): cooldown ${54525952} isn\'t running';
                                }
                                var380.cb = null;
                            }
                        }
                    }
                    cd4 = this.cd;
                    var405 = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
                    var408 = cd4._getCdObject(218103808);
                    if (var408 == null || !(var405 < var408.frames) || !false) {
                        if (var405 <= 0.0) {
                            if (var408 != null) {
                                cd4.cdList.remove(var408);
                                var408.frames = 0.0;
                                var408.cb = null;
                                cd4.fastCheck.remove(var408.k);
                            }
                        } else {
                            cd4.fastCheck.set(218103808, true);
                            if (var408 != null) {
                                var408.frames = var405;
                            } else {
                                cd4.cdList.push(new CdInst(218103808, var405));
                            }
                        }
                        var zzCb2: (Void -> Dynamic) = null;
                        if (zzCb2 != null) {
                            if (var405 <= 0.0) {
                                (zzCb2 : () -> Dynamic)();
                            } else {
                                var429 = cd4._getCdObject(218103808);
                                if (var429 == null) {
                                    throw 'cannot bind onComplete(${218103808}): cooldown ${218103808} isn\'t running';
                                }
                                var429.cb = null;
                            }
                        }
                    }
                }
                if (!this.currentIsFirst()) {
                    controller7 = this.controller;
                    if (!controller7.manualLock && !controller7.parent.isLocked && (controller7.parent.exclusiveId == null || controller7.parent.exclusiveId == controller7.id) && !(Sys.time() < controller7.parent.suspendTimer)) {
                        parent5 = controller7.parent;
                        if (!parent5.padIsDown(parent5.get_bindings().padA[10]) && !parent5.padIsDown(parent5.get_bindings().padB[10]) && !parent5.padIsDown(parent5.get_bindings().padC[10])) {
                            var487 = parent5.get_bindings().primary[10];
                            if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var487 >= 0) {
                                var497 = hxd.Key.isDown(var487);
                            } else {
                                var497 = false;
                            }
                            if (!var497) {
                                var501 = parent5.get_bindings().secondary[10];
                                if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var501 >= 0) {
                                    var511 = hxd.Key.isDown(var501);
                                } else {
                                    var511 = false;
                                }
                            } else {
                                var511 = true;
                            }
                            if (!var511) {
                                var515 = parent5.get_bindings().third[10];
                                if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var515 >= 0) {
                                    var525 = hxd.Key.isDown(var515);
                                } else {
                                    var525 = false;
                                }
                                var526 = var525;
                            } else {
                                var526 = true;
                            }
                        } else {
                            var526 = true;
                        }
                        var546 = var526 || parent5.padIsDown(parent5.defaultInputsForDir(10)[0]) || parent5.padIsDown(parent5.defaultInputsForDir(10)[1]);
                    } else {
                        var546 = false;
                    }
                    var553 = var546 && !this.cd.fastCheck.exists(54525952);
                } else {
                    controller8 = this.controller;
                    if (!controller8.manualLock && !controller8.parent.isLocked && (controller8.parent.exclusiveId == null || controller8.parent.exclusiveId == controller8.id) && !(Sys.time() < controller8.parent.suspendTimer)) {
                        parent6 = controller8.parent;
                        if (!parent6.padIsPressed(parent6.get_bindings().padA[10]) && !parent6.padIsPressed(parent6.get_bindings().padB[10]) && !parent6.padIsPressed(parent6.get_bindings().padC[10])) {
                            var595 = parent6.get_bindings().primary[10];
                            if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var595 >= 0) {
                                var605 = hxd.Key.isPressed(var595);
                            } else {
                                var605 = false;
                            }
                            if (!var605) {
                                var609 = parent6.get_bindings().secondary[10];
                                if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var609 >= 0) {
                                    var619 = hxd.Key.isPressed(var609);
                                } else {
                                    var619 = false;
                                }
                            } else {
                                var619 = true;
                            }
                            if (!var619) {
                                var623 = parent6.get_bindings().third[10];
                                if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var623 >= 0) {
                                    var52 = hxd.Key.isPressed(var623);
                                } else {
                                    var52 = false;
                                }
                                var633 = var52;
                            } else {
                                var633 = true;
                            }
                        } else {
                            var633 = true;
                        }
                        var553 = var633 || parent6.padIsPressed(parent6.defaultInputsForDir(10)[0]) || parent6.padIsPressed(parent6.defaultInputsForDir(10)[1]);
                    } else {
                        var553 = false;
                    }
                }
                if (var553) {
                    var655 = Math.isNaN(this.cBaseX);
                    if (!var655) {
                        cd5 = this.cd;
                        for (var661 in cd5.cdList) {
                            if (var661.k == 75497472) {
                                cdList3 = cast cd5.cdList;
                                cd5.cdList.remove(var661);
                                var661.frames = 0.0;
                                var661.cb = null;
                                k3 = var661.k;
                                cd5.fastCheck.remove(var661.k);
                                break;
                            }
                        }
                        f3 = this.choices[this.currentIdx].f;
                        f3.posChanged = true;
                        f3.x = this.cBaseX;
                        this.cBaseX = Math.NaN;
                    }
                    Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound) : hxd.res.Sound), 0.5);
                    while (true) {
                        currentIdx4 = this.currentIdx;
                        this.currentIdx--;
                        this.select(false);
                        currentIdx5 = this.currentIdx;
                        if (!this.choices[this.currentIdx].isDisabled) {
                            break;
                        }
                    }
                    cd6 = this.cd;
                    var720 = Math.ffloor((this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * this.cd.baseFps * 1000.0) / 1000.0;
                    var723 = cd6._getCdObject(54525952);
                    if (var723 == null || !(var720 < var723.frames) || !false) {
                        if (var720 <= 0.0) {
                            if (var723 != null) {
                                cd6.cdList.remove(var723);
                                var723.frames = 0.0;
                                var723.cb = null;
                                cd6.fastCheck.remove(var723.k);
                            }
                        } else {
                            cd6.fastCheck.set(54525952, true);
                            if (var723 != null) {
                                var723.frames = var720;
                            } else {
                                cd6.cdList.push(new CdInst(54525952, var720));
                            }
                        }
                        var zzCb3: (Void -> Dynamic) = null;
                        if (zzCb3 != null) {
                            if (var720 <= 0.0) {
                                (zzCb3 : () -> Dynamic)();
                            } else {
                                var744 = cd6._getCdObject(54525952);
                                if (var744 == null) {
                                    throw 'cannot bind onComplete(${54525952}): cooldown ${54525952} isn\'t running';
                                }
                                var744.cb = null;
                            }
                        }
                    }
                    cd7 = this.cd;
                    var770 = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
                    var773 = cd7._getCdObject(218103808);
                    if (var773 == null || !(var770 < var773.frames) || !false) {
                        if (var770 <= 0.0) {
                            if (var773 != null) {
                                cd7.cdList.remove(var773);
                                var773.frames = 0.0;
                                var773.cb = null;
                                cd7.fastCheck.remove(var773.k);
                            }
                        } else {
                            cd7.fastCheck.set(218103808, true);
                            if (var773 != null) {
                                var773.frames = var770;
                            } else {
                                cd7.cdList.push(new CdInst(218103808, var770));
                            }
                        }
                        var zzCb4: (Void -> Dynamic) = null;
                        if (zzCb4 != null) {
                            if (var770 <= 0.0) {
                                (zzCb4 : () -> Dynamic)();
                            } else {
                                var794 = cd7._getCdObject(218103808);
                                if (var794 == null) {
                                    throw 'cannot bind onComplete(${218103808}): cooldown ${218103808} isn\'t running';
                                }
                                var794.cb = null;
                            }
                        }
                    }
                }
                controller9 = this.controller;
                if (!controller9.manualLock && !controller9.parent.isLocked && (controller9.parent.exclusiveId == null || controller9.parent.exclusiveId == controller9.id) && !(Sys.time() < controller9.parent.suspendTimer)) {
                    parent7 = controller9.parent;
                    if (!parent7.padIsDown(parent7.get_bindings().padA[12]) && !parent7.padIsDown(parent7.get_bindings().padB[12]) && !parent7.padIsDown(parent7.get_bindings().padC[12])) {
                        var851 = parent7.get_bindings().primary[12];
                        if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var851 >= 0) {
                            var861 = hxd.Key.isDown(var851);
                        } else {
                            var861 = false;
                        }
                        if (!var861) {
                            var865 = parent7.get_bindings().secondary[12];
                            if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var865 >= 0) {
                                var875 = hxd.Key.isDown(var865);
                            } else {
                                var875 = false;
                            }
                        } else {
                            var875 = true;
                        }
                        if (!var875) {
                            var879 = parent7.get_bindings().third[12];
                            if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var879 >= 0) {
                                var889 = hxd.Key.isDown(var879);
                            } else {
                                var889 = false;
                            }
                            var890 = var889;
                        } else {
                            var890 = true;
                        }
                    } else {
                        var890 = true;
                    }
                    var910 = var890 || parent7.padIsDown(parent7.defaultInputsForDir(12)[0]) || parent7.padIsDown(parent7.defaultInputsForDir(12)[1]);
                } else {
                    var910 = false;
                }
                if (!var910) {
                    controller2 = this.controller;
                    if (!controller2.manualLock && !controller2.parent.isLocked && (controller2.parent.exclusiveId == null || controller2.parent.exclusiveId == controller2.id) && !(Sys.time() < controller2.parent.suspendTimer)) {
                        parent8 = controller2.parent;
                        if (!parent8.padIsDown(parent8.get_bindings().padA[10]) && !parent8.padIsDown(parent8.get_bindings().padB[10]) && !parent8.padIsDown(parent8.get_bindings().padC[10])) {
                            var952 = parent8.get_bindings().primary[10];
                            if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var952 >= 0) {
                                var962 = hxd.Key.isDown(var952);
                            } else {
                                var962 = false;
                            }
                            if (!var962) {
                                var966 = parent8.get_bindings().secondary[10];
                                if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var966 >= 0) {
                                    var975 = hxd.Key.isDown(var966);
                                } else {
                                    var975 = false;
                                }
                            } else {
                                var975 = true;
                            }
                            if (!var975) {
                                var979 = parent8.get_bindings().third[10];
                                if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var979 >= 0) {
                                    var55 = hxd.Key.isDown(var979);
                                } else {
                                    var55 = false;
                                }
                                var989 = var55;
                            } else {
                                var989 = true;
                            }
                        } else {
                            var989 = true;
                        }
                        var1009 = var989 || parent8.padIsDown(parent8.defaultInputsForDir(10)[0]) || parent8.padIsDown(parent8.defaultInputsForDir(10)[1]);
                    } else {
                        var1009 = false;
                    }
                    var1012 = !var1009;
                } else {
                    var1012 = false;
                }
                if (var1012) {
                    cd8 = this.cd;
                    for (var1019 in cd8.cdList) {
                        if (var1019.k == 218103808) {
                            cdList4 = cast cd8.cdList;
                            cd8.cdList.remove(var1019);
                            var1019.frames = 0.0;
                            var1019.cb = null;
                            k4 = var1019.k;
                            cd8.fastCheck.remove(var1019.k);
                            break;
                        }
                    }
                }
                if (this.choices[this.currentIdx] != null) {
                    controller10 = this.controller;
                    if (!controller10.manualLock && !controller10.parent.isLocked && (controller10.parent.exclusiveId == null || controller10.parent.exclusiveId == controller10.id) && !(Sys.time() < controller10.parent.suspendTimer)) {
                        parent9 = controller10.parent;
                        if (!parent9.padIsPressed(parent9.get_bindings().padA[14]) && !parent9.padIsPressed(parent9.get_bindings().padB[14]) && !parent9.padIsPressed(parent9.get_bindings().padC[14])) {
                            var1078 = parent9.get_bindings().primary[14];
                            if (parent9.mode & tool.Controller.ENABLE_KEY != 0 && var1078 >= 0) {
                                var1088 = hxd.Key.isPressed(var1078);
                            } else {
                                var1088 = false;
                            }
                            if (!var1088) {
                                var1092 = parent9.get_bindings().secondary[14];
                                if (parent9.mode & tool.Controller.ENABLE_KEY != 0 && var1092 >= 0) {
                                    var1102 = hxd.Key.isPressed(var1092);
                                } else {
                                    var1102 = false;
                                }
                            } else {
                                var1102 = true;
                            }
                            if (!var1102) {
                                var1106 = parent9.get_bindings().third[14];
                                if (parent9.mode & tool.Controller.ENABLE_KEY != 0 && var1106 >= 0) {
                                    var56 = hxd.Key.isPressed(var1106);
                                } else {
                                    var56 = false;
                                }
                                var1116 = var56;
                            } else {
                                var1116 = true;
                            }
                        } else {
                            var1116 = true;
                        }
                    } else {
                        var1116 = false;
                    }
                } else {
                    var1116 = false;
                }
                if (var1116) {
                    this.onValidate();
                }
                controller11 = this.controller;
                if (!controller11.manualLock && !controller11.parent.isLocked && (controller11.parent.exclusiveId == null || controller11.parent.exclusiveId == controller11.id) && !(Sys.time() < controller11.parent.suspendTimer)) {
                    parent10 = controller11.parent;
                    if (!parent10.padIsDown(parent10.get_bindings().padA[27]) && !parent10.padIsDown(parent10.get_bindings().padB[27]) && !parent10.padIsDown(parent10.get_bindings().padC[27])) {
                        var1162 = parent10.get_bindings().primary[27];
                        if (parent10.mode & tool.Controller.ENABLE_KEY != 0 && var1162 >= 0) {
                            var1172 = hxd.Key.isDown(var1162);
                        } else {
                            var1172 = false;
                        }
                        if (!var1172) {
                            var1176 = parent10.get_bindings().secondary[27];
                            if (parent10.mode & tool.Controller.ENABLE_KEY != 0 && var1176 >= 0) {
                                var1186 = hxd.Key.isDown(var1176);
                            } else {
                                var1186 = false;
                            }
                        } else {
                            var1186 = true;
                        }
                        if (!var1186) {
                            var1190 = parent10.get_bindings().third[27];
                            if (parent10.mode & tool.Controller.ENABLE_KEY != 0 && var1190 >= 0) {
                                var57 = hxd.Key.isDown(var1190);
                            } else {
                                var57 = false;
                            }
                            var1200 = var57;
                        } else {
                            var1200 = true;
                        }
                    } else {
                        var1200 = true;
                    }
                } else {
                    var1200 = false;
                }
                if (!var1200) {
                    controller3 = this.controller;
                    var1205 = (Main.ME.options.invertCameraMovements ? -1 : 1);
                    cameraSticks = controller3.getCameraSticks(true);
                    rightDeadZone2 = controller3.rightDeadZone;
                    if (!controller3.manualLock && !controller3.parent.isLocked && (controller3.parent.exclusiveId == null || controller3.parent.exclusiveId == controller3.id) && !(Sys.time() < controller3.parent.suspendTimer)) {
                        parent11 = controller3.parent;
                        var1226 = parent11.get_bindings().primary[31];
                        if (parent11.mode & tool.Controller.ENABLE_KEY != 0 && var1226 >= 0) {
                            var1235 = hxd.Key.isDown(var1226);
                        } else {
                            var1235 = false;
                        }
                        if (!var1235) {
                            var1239 = parent11.get_bindings().secondary[31];
                            if (parent11.mode & tool.Controller.ENABLE_KEY != 0 && var1239 >= 0) {
                                var1248 = hxd.Key.isDown(var1239);
                            } else {
                                var1248 = false;
                            }
                        } else {
                            var1248 = true;
                        }
                        if (!var1248) {
                            var1252 = parent11.get_bindings().third[31];
                            if (parent11.mode & tool.Controller.ENABLE_KEY != 0 && var1252 >= 0) {
                                var67 = hxd.Key.isDown(var1252);
                            } else {
                                var67 = false;
                            }
                        } else {
                            var67 = true;
                        }
                        if (!(!var67 && !parent11.padIsDown(parent11.get_bindings().padA[31]) && !parent11.padIsDown(parent11.get_bindings().padB[31])) || parent11.padIsDown(parent11.get_bindings().padC[31])) {
                            var1223 = -1.0 * var1205;
                        } else {
                            parent2 = controller3.parent;
                            var1292 = parent2.get_bindings().primary[29];
                            if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var1292 >= 0) {
                                var1302 = hxd.Key.isDown(var1292);
                            } else {
                                var1302 = false;
                            }
                            if (!var1302) {
                                var1306 = parent2.get_bindings().secondary[29];
                                if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var1306 >= 0) {
                                    var68 = hxd.Key.isDown(var1306);
                                } else {
                                    var68 = false;
                                }
                            } else {
                                var68 = true;
                            }
                            if (!var68) {
                                var1318 = parent2.get_bindings().third[29];
                                if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var1318 >= 0) {
                                    var70 = hxd.Key.isDown(var1318);
                                } else {
                                    var70 = false;
                                }
                            } else {
                                var70 = true;
                            }
                            if (!(!var70 && !parent2.padIsDown(parent2.get_bindings().padA[29]) && !parent2.padIsDown(parent2.get_bindings().padB[29])) || parent2.padIsDown(parent2.get_bindings().padC[29])) {
                                var1223 = 1.0 * var1205;
                            } else {
                                if (controller3.parent.gc == null) {
                                    var1223 = 0.0;
                                } else {
                                    var1356 = 0.0;
                                    for (var1360 in cameraSticks) {
                                        parent12 = controller3.parent;
                                        parentGc = controller3.parent.gc;
                                        if (rightDeadZone2 == null) {
                                            var1366 = -1.0;
                                        } else {
                                            var1367 = cast(rightDeadZone2, Float);
                                            var1366 = (var1367 < 0.0 ? 0.0 : (var1367 > 1.0 ? 1.0 : var1367));
                                        }
                                        if (parentGc.device != null) {
                                            var1370 = GamePad.MAPPING[var1360];
                                            if (var1370 > -1 && var1370 < parentGc.device.values.length) {
                                                device2 = parentGc.device;
                                                var1379 = parentGc.device.values[var1370];
                                            } else {
                                                var1379 = 0.0;
                                            }
                                            if (var1366 < 0.0) {
                                                var1384 = parentGc.deadZone;
                                            } else {
                                                var1384 = var1366;
                                            }
                                            var1385 = (-var1384 < var1379 && var1379 < var1384 ? 0.0 : var1379);
                                        } else {
                                            var1385 = 0.0;
                                        }
                                        var1356 += var1385;
                                    }
                                    var1223 = var1356 * var1205;
                                }
                            }
                        }
                    } else {
                        var1223 = 0.0;
                    }
                    var1391 = var1223 < 0.0;
                } else {
                    var1391 = true;
                }
                if (var1391) {
                    itemDesc2 = this.itemDesc;
                    if (itemDesc2.scrollableMask == null) {
                        var1392 = false;
                    } else {
                        var1392 = itemDesc2.scrollableContentHeight > itemDesc2.scrollableMask.height;
                    }
                    if (var1392) {
                        scrollableContent2 = itemDesc2.scrollableContent;
                        var1403 = scrollableContent2.y - Std.int(itemDesc2.get_pixelScale() * 5.0);
                        scrollableContent2.posChanged = true;
                        scrollableContent2.y = var1403;
                        scrollableContentY = itemDesc2.scrollableContent.y;
                        if (scrollableContentY > 0.0) {
                            scrollableContent3 = itemDesc2.scrollableContent;
                            scrollableContent3.posChanged = true;
                            scrollableContent3.y = 0.0;
                        }
                        var1414 = itemDesc2.scrollableContent.y + itemDesc2.scrollableContentHeight;
                        if (var1414 < itemDesc2.scrollableMask.height) {
                            scrollableContent4 = itemDesc2.scrollableContent;
                            scrollableContent4.posChanged = true;
                            scrollableContent4.y = itemDesc2.scrollableMask.height - itemDesc2.scrollableContentHeight;
                        }
                    }
                }
                controller12 = this.controller;
                if (!controller12.manualLock && !controller12.parent.isLocked && (controller12.parent.exclusiveId == null || controller12.parent.exclusiveId == controller12.id) && !(Sys.time() < controller12.parent.suspendTimer)) {
                    parent13 = controller12.parent;
                    if (!parent13.padIsDown(parent13.get_bindings().padA[26]) && !parent13.padIsDown(parent13.get_bindings().padB[26]) && !parent13.padIsDown(parent13.get_bindings().padC[26])) {
                        var1466 = parent13.get_bindings().primary[26];
                        if (parent13.mode & tool.Controller.ENABLE_KEY != 0 && var1466 >= 0) {
                            var1476 = hxd.Key.isDown(var1466);
                        } else {
                            var1476 = false;
                        }
                        if (!var1476) {
                            var1480 = parent13.get_bindings().secondary[26];
                            if (parent13.mode & tool.Controller.ENABLE_KEY != 0 && var1480 >= 0) {
                                var1490 = hxd.Key.isDown(var1480);
                            } else {
                                var1490 = false;
                            }
                        } else {
                            var1490 = true;
                        }
                        if (!var1490) {
                            var1494 = parent13.get_bindings().third[26];
                            if (parent13.mode & tool.Controller.ENABLE_KEY != 0 && var1494 >= 0) {
                                var1504 = hxd.Key.isDown(var1494);
                            } else {
                                var1504 = false;
                            }
                            var1505 = var1504;
                        } else {
                            var1505 = true;
                        }
                    } else {
                        var1505 = true;
                    }
                } else {
                    var1505 = false;
                }
                if (!var1505) {
                    controller4 = this.controller;
                    var1513 = (Main.ME.options.invertCameraMovements ? -1 : 1);
                    cameraSticks2 = controller4.getCameraSticks(true);
                    rightDeadZone3 = controller4.rightDeadZone;
                    if (!controller4.manualLock && !controller4.parent.isLocked && (controller4.parent.exclusiveId == null || controller4.parent.exclusiveId == controller4.id) && !(Sys.time() < controller4.parent.suspendTimer)) {
                        parent14 = controller4.parent;
                        var1537 = parent14.get_bindings().primary[31];
                        if (parent14.mode & tool.Controller.ENABLE_KEY != 0 && var1537 >= 0) {
                            var1547 = hxd.Key.isDown(var1537);
                        } else {
                            var1547 = false;
                        }
                        if (!var1547) {
                            var1551 = parent14.get_bindings().secondary[31];
                            if (parent14.mode & tool.Controller.ENABLE_KEY != 0 && var1551 >= 0) {
                                var1561 = hxd.Key.isDown(var1551);
                            } else {
                                var1561 = false;
                            }
                        } else {
                            var1561 = true;
                        }
                        if (!var1561) {
                            var1565 = parent14.get_bindings().third[31];
                            if (parent14.mode & tool.Controller.ENABLE_KEY != 0 && var1565 >= 0) {
                                var1575 = hxd.Key.isDown(var1565);
                            } else {
                                var1575 = false;
                            }
                        } else {
                            var1575 = true;
                        }
                        if (!(!var1575 && !parent14.padIsDown(parent14.get_bindings().padA[31]) && !parent14.padIsDown(parent14.get_bindings().padB[31])) || parent14.padIsDown(parent14.get_bindings().padC[31])) {
                            var1532 = -1.0 * var1513;
                        } else {
                            parent15 = controller4.parent;
                            var1607 = parent15.get_bindings().primary[29];
                            if (parent15.mode & tool.Controller.ENABLE_KEY != 0 && var1607 >= 0) {
                                var1617 = hxd.Key.isDown(var1607);
                            } else {
                                var1617 = false;
                            }
                            if (!var1617) {
                                var1621 = parent15.get_bindings().secondary[29];
                                if (parent15.mode & tool.Controller.ENABLE_KEY != 0 && var1621 >= 0) {
                                    var86 = hxd.Key.isDown(var1621);
                                } else {
                                    var86 = false;
                                }
                            } else {
                                var86 = true;
                            }
                            if (!var86) {
                                var1634 = parent15.get_bindings().third[29];
                                if (parent15.mode & tool.Controller.ENABLE_KEY != 0 && var1634 >= 0) {
                                    var87 = hxd.Key.isDown(var1634);
                                } else {
                                    var87 = false;
                                }
                            } else {
                                var87 = true;
                            }
                            if (!(!var87 && !parent15.padIsDown(parent15.get_bindings().padA[29]) && !parent15.padIsDown(parent15.get_bindings().padB[29])) || parent15.padIsDown(parent15.get_bindings().padC[29])) {
                                var1532 = 1.0 * var1513;
                            } else {
                                if (controller4.parent.gc == null) {
                                    var1532 = 0.0;
                                } else {
                                    var1674 = 0.0;
                                    for (var1678 in cameraSticks2) {
                                        parent16 = controller4.parent;
                                        parentGc2 = controller4.parent.gc;
                                        if (rightDeadZone3 == null) {
                                            var1685 = -1.0;
                                        } else {
                                            var1686 = cast(rightDeadZone3, Float);
                                            var1685 = (var1686 < 0.0 ? 0.0 : (var1686 > 1.0 ? 1.0 : var1686));
                                        }
                                        if (parentGc2.device != null) {
                                            var1694 = GamePad.MAPPING[var1678];
                                            if (var1694 > -1 && var1694 < parentGc2.device.values.length) {
                                                device3 = parentGc2.device;
                                                var1704 = parentGc2.device.values[var1694];
                                            } else {
                                                var1704 = 0.0;
                                            }
                                            if (var1685 < 0.0) {
                                                var1709 = parentGc2.deadZone;
                                            } else {
                                                var1709 = var1685;
                                            }
                                            var1712 = (-var1709 < var1704 && var1704 < var1709 ? 0.0 : var1704);
                                        } else {
                                            var1712 = 0.0;
                                        }
                                        var1674 += var1712;
                                    }
                                    var1532 = var1674 * var1513;
                                }
                            }
                        }
                    } else {
                        var1532 = 0.0;
                    }
                    var1718 = var1532 > 0.0;
                } else {
                    var1718 = true;
                }
                if (var1718) {
                    itemDesc3 = this.itemDesc;
                    if (itemDesc3.scrollableMask == null) {
                        var1721 = false;
                    } else {
                        var1721 = itemDesc3.scrollableContentHeight > itemDesc3.scrollableMask.height;
                    }
                    if (var1721) {
                        scrollableContent5 = itemDesc3.scrollableContent;
                        var1733 = scrollableContent5.y + Std.int(itemDesc3.get_pixelScale() * 5.0);
                        scrollableContent5.posChanged = true;
                        scrollableContent5.y = var1733;
                        scrollableContentY2 = itemDesc3.scrollableContent.y;
                        if (scrollableContentY2 > 0.0) {
                            scrollableContent6 = itemDesc3.scrollableContent;
                            scrollableContent6.posChanged = true;
                            scrollableContent6.y = 0.0;
                        }
                        var1744 = itemDesc3.scrollableContent.y + itemDesc3.scrollableContentHeight;
                        if (var1744 < itemDesc3.scrollableMask.height) {
                            scrollableContent7 = itemDesc3.scrollableContent;
                            scrollableContent7.posChanged = true;
                            scrollableContent7.y = itemDesc3.scrollableMask.height - itemDesc3.scrollableContentHeight;
                        }
                    }
                }
            }
            var controller13: tool.Controller.ControllerAccess = this.controller;
            if (!controller13.manualLock && !controller13.parent.isLocked && (controller13.parent.exclusiveId == null || controller13.parent.exclusiveId == controller13.id) && !(Sys.time() < controller13.parent.suspendTimer)) {
                parent17 = controller13.parent;
                if (!parent17.padIsPressed(parent17.get_bindings().padA[16]) && !parent17.padIsPressed(parent17.get_bindings().padB[16]) && !parent17.padIsPressed(parent17.get_bindings().padC[16])) {
                    var1796 = parent17.get_bindings().primary[16];
                    if (parent17.mode & tool.Controller.ENABLE_KEY != 0 && var1796 >= 0) {
                        var1806 = hxd.Key.isPressed(var1796);
                    } else {
                        var1806 = false;
                    }
                    if (!var1806) {
                        var1810 = parent17.get_bindings().secondary[16];
                        if (parent17.mode & tool.Controller.ENABLE_KEY != 0 && var1810 >= 0) {
                            var1820 = hxd.Key.isPressed(var1810);
                        } else {
                            var1820 = false;
                        }
                    } else {
                        var1820 = true;
                    }
                    if (!var1820) {
                        var1824 = parent17.get_bindings().third[16];
                        if (parent17.mode & tool.Controller.ENABLE_KEY != 0 && var1824 >= 0) {
                            var1834 = hxd.Key.isPressed(var1824);
                        } else {
                            var1834 = false;
                        }
                        var1835 = var1834;
                    } else {
                        var1835 = true;
                    }
                } else {
                    var1835 = true;
                }
            } else {
                var1835 = false;
            }
            if (var1835) {
                Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_back.wav", hxd.res.Sound) : hxd.res.Sound), cast 1);
                tw2 = this.tw;
                var91 = () -> this.fCount.alpha;
                if (var91 == null) {
                    var92 = null;
                } else {
                    var92 = () -> cast(var91(), Float);
                }
                var93 = (var1) -> this.fCount.alpha = cast(var1, Float);
                var94 = var93;
                tw2.create_(var92, var94, null, 0.0, null, 100.0);
                tw3 = this.tw;
                var1855 = () -> this.fControlLabel.alpha;
                if (var1855 == null) {
                    var1856 = null;
                } else {
                    var1856 = () -> cast(var1855(), Float);
                }
                var1857 = (var1) -> this.fControlLabel.alpha = cast(var1, Float);
                var1858 = var1857;
                tw3.create_(var1856, var1858, null, 0.0, null, 100.0);
                tw4 = this.tw;
                var1866 = () -> this.fb.y;
                if (var1866 == null) {
                    var1867 = null;
                } else {
                    var1867 = () -> cast(var1866(), Float);
                }
                var1868 = function(var1: Dynamic) {
        var arg0Fb: FlowBox = this.fb;
        arg0Fb.posChanged = true;
        arg0Fb.y = cast(var1, Float);
    };
                var1869 = var1868;
                fbY = this.fb.y;
                if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
                    var1876 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
                } else {
                    var1876 = hxd.Window.getInstance().get_height();
                }
                tw4.create_(var1867, var1869, null, fbY - var1876, TType.TBurnIn, 150.0).onEnd = () -> this.destroyed = true;
                if (pr.Game.ME != null) {
                    pr.Game.ME.resume();
                }
                if (this.controller != null) {
                    this.controller.dispose();
                }
                this.controller = null;
                if (this.onClose != null) {
                    this.onClose();
                }
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.cd.fastCheck.exists(75497472)) {
            var f2: FlowBox = this.choices[this.currentIdx].f;
            var var29: Float = this.cBaseX + Math.cos(this.ftime / 1.25) * 10.0;
            f2.posChanged = true;
            f2.x = var29;
        }
        var var33: Float = this.ftime * 0.1;
        var v02: Null<Float> = (cast Data.gui.byId.get("co_blinkCursorSpeed") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + "co_blinkCursorSpeed";
        }
        var var39: Float = 0.2 * Math.cos(var33 * cast(v02, Float));
        this.cursor.alpha = 0.8 + var39;
    }

    public static function __anon_36927(arg0: __ClosureCtx_23992, choiceReroll: hxd.Event): Void {
        var currentIdx2: Int = (switch (arg0) { case __ClosureCtx_23992.Ctx(__param, _): __param; }).currentIdx;
        if (currentIdx2 != (switch (arg0) { case __ClosureCtx_23992.Ctx(__param, _): __param; }).choices.indexOf((switch (arg0) { case __ClosureCtx_23992.Ctx(_, __param): __param; }), null)) {
            Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound) : hxd.res.Sound), 0.5);
        }
        (switch (arg0) { case __ClosureCtx_23992.Ctx(__param, _): __param; }).currentIdx = (switch (arg0) { case __ClosureCtx_23992.Ctx(__param, _): __param; }).choices.indexOf((switch (arg0) { case __ClosureCtx_23992.Ctx(_, __param): __param; }), null);
        (switch (arg0) { case __ClosureCtx_23992.Ctx(__param, _): __param; }).select(true, false);
    }

    public static function __anon_36933(arg0: __ClosureCtx_23992, choiceRefine: hxd.Event): Void {
        var currentIdx2: Int = (switch (arg0) { case __ClosureCtx_23992.Ctx(__param, _): __param; }).currentIdx;
        if (currentIdx2 != (switch (arg0) { case __ClosureCtx_23992.Ctx(__param, _): __param; }).choices.indexOf((switch (arg0) { case __ClosureCtx_23992.Ctx(_, __param): __param; }), null)) {
            Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound) : hxd.res.Sound), 0.5);
        }
        (switch (arg0) { case __ClosureCtx_23992.Ctx(__param, _): __param; }).currentIdx = (switch (arg0) { case __ClosureCtx_23992.Ctx(__param, _): __param; }).choices.indexOf((switch (arg0) { case __ClosureCtx_23992.Ctx(_, __param): __param; }), null);
        (switch (arg0) { case __ClosureCtx_23992.Ctx(__param, _): __param; }).select(true, false);
    }
}
