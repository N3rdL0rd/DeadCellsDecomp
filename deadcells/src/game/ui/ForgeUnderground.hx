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
        this.onClose = null;
        this.cBaseX = Math.NaN;
        super(Main.ME);
        if (pr.Game.ME == null) {
            throw "A game is needed for this UI!";
        }
        var var13: Bool;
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
                    var var127: CdInst;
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
        var hSprite: HSprite = new HSprite(Assets.ui, "walterWhite");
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
        this.cursor = new h2d.TileGroup.ScaleGrid(Assets.ui.getTile("boxSelect"), 8, 8, null);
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
        var176[1] = cast { acts: [16], label: Lang.t.get("Retour", null), cond: (null : (Void -> Bool)) };
        super.createControlLabel(cast hl.types.ArrayObj.alloc(var176));
        this.fCount = new h2d.Flow(null);
        this.fCount.set_horizontalAlign(h2d.FlowAlign.Right);
        this.root.addChildAt(this.fCount, 1);
        this.count = new Count(Assets.ui.getTile("iconGold"), this.fCount);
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
        Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_select.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
        this.currentIdx = 0;
        var var91: Bool;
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
        var var314: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        fb3.posChanged = true;
        fb3.y -= var314;
        this.fCount.alpha = this.fControlLabel.alpha = 0.0;
        var tw2: Tweenie = this.tw;
        
        
        
        

        var fbY: Float = this.fb.y;
        var var327: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        var _tween: Tween = tw2.create_(function(): Dynamic { return this.fb.y; }, function(_setV: Dynamic) {
        var arg0Fb: FlowBox = this.fb;
        arg0Fb.posChanged = true;
        arg0Fb.y = cast(_setV, Float);
    }, null, fbY + var327, TType.TBurnIn, 150.0);
        _tween.onEnd = function() {
        
        
        
        var arg0Tw: Tweenie = this.tw;
        
        
        

        var _tween: Tween = Tweenie.inlineL357(arg0Tw, function(): Dynamic { return this.fCount.alpha; }, function(_setV: Dynamic): Void { this.fCount.alpha = cast(_setV, Float); }, null, 1.0, 100.0);
        var arg0Tw2: Tweenie = this.tw;
        
        
        

        _tween = Tweenie.inlineL357(arg0Tw2, function(): Dynamic { return this.fControlLabel.alpha; }, function(_setV: Dynamic): Void { this.fControlLabel.alpha = cast(_setV, Float); }, null, 1.0, 100.0);
    };
    }

    public function initUndergroundForge(): Void {
        this.choiceMask = new h2d.Mask(0, 0, this.fBars);
        this.interactive = new h2d.Interactive(0.0, 0.0, this.choiceMask, null);
        var var101: pr.Game;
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
            var var81: pr.Game;
            var81 = pr.Game.ME;
            var hero2: en.Hero;
            hero2 = var81.hero;
            fs.push(this.addItem(var81.hero.inventory.getEquippedWeaponOn(i), this.choicesFlow));
        }
        fs.push(this.addItem(pr.Game.ME.hero.inventory.getBackpackWeapon(), this.choicesFlow));
        var inventoryNbActives: Int = pr.Game.ME.hero.inventory.nbActives;
        for (i in 0...inventoryNbActives) {
            var101 = pr.Game.ME;
            var hero3: en.Hero;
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
        var var49: Bool;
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
        if (i == null || !i.canBeForged()) {
            return null;
        }
        if (this.choices.length > 0) {
            var zzSmooth2: Null<Bool> = null;
            var choicesFlow2: h2d.Object<Dynamic> = this.choicesFlow;
            var l: HSprite = new HSprite(Assets.ui, "walterWhite", 0, null);
            if (choicesFlow2 != null) {
                choicesFlow2.addChild(l);
            }
            var lPivot: SpritePivot = l.pivot;
            lPivot.centerFactorX = 0.0;
            lPivot.centerFactorY = 0.0;
            lPivot.usingFactor = true;
            lPivot.isUndefined = false;
            if (zzSmooth2 != null) {
                l.smooth = zzSmooth2;
            }
            var layoutKey: String = "co_alphaLine";
            var v02: Null<Float> = (cast Data.gui.byId.get(layoutKey) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v02 == null) {
                throw "Castle - GUI : there is no float value for " + layoutKey;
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
        if (pr.Game.ME != null && pr.Game.ME.data != null && pr.Game.ME.data.money >= cost) {
            return true;
        }
        return false;
    };
        var var45: (Void -> Bool) = () -> {
        var cost: Int = i.getForgeRerollCost();
        this.reforge(i, null);
        rerollFlow.reflow();
        Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/inter/pick_buy.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
        pr.Game.ME.hero.substractMoney(cost);
        this.count.setValue(pr.Game.ME.data.money, true);
        this.setItemDesc(i);
        return true;
    };
        var var47: (Void -> Void);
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
        rerollFlow.interactive.onMove = function(__lam0: hxd.Event): Void {
            var currentIdx2: Int = this.currentIdx;
            if (currentIdx2 != this.choices.indexOf(choiceReroll, null)) {
                Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5);
            }
            this.currentIdx = this.choices.indexOf(choiceReroll, null);
            this.select(true, false);
        };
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
        var25 = (cost == 0 ? "" : Lang.t.untranslated(cost + "{iconCoin@img}"));
        rerollGold.set_text(var25);
        rerollGold.onResize();
        var71 = (notEnoughMoney ? cast(Text.COLORS.get("LO"), Int) : cast(Text.COLORS.get("GO"), Int));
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
            for (lPivot in 0...i.affixes.length) {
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
        for (var49 in 0...i.affixes.length) {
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
        if (pr.Game.ME.data.money >= cost) {
            return true;
        }
        return false;
    };
        var var115: (Void -> Bool) = () -> {
        var cost: Int = i.getForgeRefineCost();
        this.reforge(i, 1);
        i.removeAllAffixes("Rerolled");
        i.addAffix("ForgeRefined");
        Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/inter/pick_buy.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
        pr.Game.ME.hero.substractMoney(cost);
        pr.Game.ME.hud.moneyCount.setValue(pr.Game.ME.data.money, true);
        this.count.setValue(pr.Game.ME.data.money, true);
        this.setItemDesc(i);
        return true;
    };
        var var116: (Void -> Void);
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
        refineFlow.interactive.onMove = function(__lam0: hxd.Event): Void {
            var currentIdx2: Int = this.currentIdx;
            if (currentIdx2 != this.choices.indexOf(choiceRefine, null)) {
                Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5);
            }
            this.currentIdx = this.choices.indexOf(choiceRefine, null);
            this.select(true, false);
        };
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
            for (var78 in 0...i.affixes.length) {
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
        var148 = (cost == 0 ? "" : Lang.t.untranslated(cost + "{iconCoin@img}"));
        refineGold.set_text(var148);
        refineGold.onResize();
        var160 = (notEnoughMoney ? cast(Text.COLORS.get("LO"), Int) : cast(Text.COLORS.get("GO"), Int));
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
        var ig: ItemGen = new ItemGen(Std.random(999999), false);
        if (bonusUpLevel == 0) {
            var original: tool.InventItem = i.clone(true, null);
            var keptAffixes: Array<String> = ([] : Array<String>);
            var k: String = null;
            for (k_it in i.affixes) {
                k = k_it;
                var dataAffix: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataAffix = Data.affix;
                var byId2: haxe.ds.StringMap<Dynamic>;
                byId2 = dataAffix.byId;
                if ((cast dataAffix.byId.get(k) : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).keepOnReroll) {
                    keptAffixes.push(k);
                }
            }
            var up: Int = i.getUpgradeLevel();
            var legendary: Bool = i.hasAffix("Legendary");
            var colorless: Bool = i.hasAffix("Colorless");
            var retries: Int = 50;
            while (true) {
                ig.generateStats(i, Main.ME.user, up + cast(bonusUpLevel, Int), legendary, colorless, keptAffixes);
                var var54: Int;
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
                var var10: Array<String>;
                var10 = ([] : Array<String>);
                for (var75 in i.affixes) {
                    var dataAffix2: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataAffix2 = Data.affix;
                    var byId3: haxe.ds.StringMap<Dynamic>;
                    byId3 = dataAffix2.byId;
                    if ((cast dataAffix2.byId.get(var75) : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).group == 3) {
                        var10.push(var75);
                    }
                }
                var containAvancedAffix: Bool;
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
        var cursor2: h2d.TileGroup.ScaleGrid = this.cursor;
        var var17: Bool;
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
        var var19: Bool;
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
        if (this.currentIdx >= this.choices.length) {
            this.currentIdx = 0;
        }
        this.tw.completeAll();
        if (this.choices[this.currentIdx] != null) {
            var pt: h2d.col.Point = this.cursor.parent.globalToLocal(this.choices[this.currentIdx].f.localToGlobal(null));
            var var24: h2d.Tile = (this.choices[this.currentIdx].canBeUsed() ? Assets.ui.getTile("boxSelect") : Assets.ui.getTile("boxSelectRed"));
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
            var pixelScale: Float = (var157 + var162) / this.get_pixelScale();
            cursor5.set_width(Std.int(pixelScale));
            var cursor3: h2d.TileGroup.ScaleGrid = this.cursor;
            var fBox2: UIBox = this.choices[this.currentIdx].f.box;
            var var184: Int = fBox2.hei + Std.int(fBox2.padV * fBox2.get_pixelScale()) * 2;
            var var189: Int = Std.int(this.get_pixelScale() * 6.0);
            var pixelScale2: Float = (var184 + var189) / this.get_pixelScale();
            cursor3.set_height(Std.int(pixelScale2));
            this.choices[this.currentIdx].onSelect();
            var newY: Float = this.choicesFlow.y;
            var ptY: Float = this.choicesFlow.globalToLocal(this.choices[this.currentIdx].f.localToGlobal(null)).y;
            var _tween: Tween;
            if (scroll) {
                var fBox3: UIBox = this.choices[this.currentIdx].f.box;
                var var234: Float = newY + ptY + (fBox3.hei + Std.int(fBox3.padV * fBox3.get_pixelScale()) * 2);
                if (this.choiceMask.height * 0.75 < var234 && -(this.choicesFlow.get_outerHeight() - this.choiceMask.height) < newY) {
                    var fBox4: UIBox = this.choices[this.currentIdx].f.box;
                    newY = -(ptY + (fBox4.hei + Std.int(fBox4.padV * fBox4.get_pixelScale()) * 2) - this.choiceMask.height * 0.75);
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
                    var choicesFlow2: h2d.Flow = this.choicesFlow;
                    choicesFlow2.posChanged = true;
                    choicesFlow2.y = newY;
                } else {
                    var tw2: Tweenie = this.tw;
                    var layoutKey: String = "ts_speedCursor";
                    var v02: Null<Float> = (cast Data.gui.byId.get(layoutKey) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                    if (v02 == null) {
                        throw "Castle - GUI : there is no float value for " + layoutKey;
                    }
                    _tween = tw2.create_(function(): Dynamic { return this.choicesFlow.y; }, function(_setV: Dynamic) {
        var arg0ChoicesFlow: h2d.Flow = this.choicesFlow;
        arg0ChoicesFlow.posChanged = true;
        arg0ChoicesFlow.y = cast(_setV, Float);
    }, null, newY, TType.TEaseOut, cast(v02, Float) * 1000.0);
                }
            } else {
                var fBox5: UIBox = this.choices[this.currentIdx].f.box;
                var var333: Float = newY + ptY + (fBox5.hei + Std.int(fBox5.padV * fBox5.get_pixelScale()) * 2);
                if (this.choiceMask.height < var333 && -(this.choicesFlow.get_outerHeight() - this.choiceMask.height) < newY) {
                    var fBox6: UIBox = this.choices[this.currentIdx].f.box;
                    var targetY: Float = -(ptY + (fBox6.hei + Std.int(fBox6.padV * fBox6.get_pixelScale()) * 2) - this.choiceMask.height);
                    newY = targetY;
                    var tw3: Tweenie = this.tw;
                    var layoutKey2: String = "ts_speedCursor";
                    var v03: Null<Float> = (cast Data.gui.byId.get(layoutKey2) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                    if (v03 == null) {
                        throw "Castle - GUI : there is no float value for " + layoutKey2;
                    }
                    _tween = tw3.create_(function(): Dynamic { return this.choicesFlow.y; }, function(_setV: Dynamic) {
        var arg0ChoicesFlow: h2d.Flow = this.choicesFlow;
        arg0ChoicesFlow.posChanged = true;
        arg0ChoicesFlow.y = cast(_setV, Float);
    }, null, targetY, TType.TEaseOut, cast(v03, Float) * 1000.0);
                } else {
                    if (newY + ptY < 0.0 && newY < 0.0) {
                        var targetY2: Float = -ptY;
                        newY = targetY2;
                        var tw4: Tweenie = this.tw;
                        var layoutKey3: String = "ts_speedCursor";
                        var v04: Null<Float> = (cast Data.gui.byId.get(layoutKey3) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                        if (v04 == null) {
                            throw "Castle - GUI : there is no float value for " + layoutKey3;
                        }
                        _tween = tw4.create_(function(): Dynamic { return this.choicesFlow.y; }, function(_setV: Dynamic) {
        var arg0ChoicesFlow: h2d.Flow = this.choicesFlow;
        arg0ChoicesFlow.posChanged = true;
        arg0ChoicesFlow.y = cast(_setV, Float);
    }, null, targetY2, TType.TEaseOut, cast(v04, Float) * 1000.0);
                    }
                }
            }
            var tw5: Tweenie = this.tw;
            var boxScrollerY: Float = this.boxScroller.y;
            var boxScroller2: UIBox = this.boxScroller;
            var hei2: Int = boxScroller2.hei;
            var var422: Float = boxScroller2.padV * boxScroller2.get_pixelScale();
            _tween = Tweenie.inlineL357(tw5, function(): Dynamic { return this.sliderScroller.y; }, function(_setV: Dynamic) {
        var arg0SliderScroller: HSprite = this.sliderScroller;
        arg0SliderScroller.posChanged = true;
        arg0SliderScroller.y = cast(_setV, Float);
    }, null, boxScrollerY + (hei2 + Std.int(var422) * 2) * -(newY / (this.choicesFlow.get_outerHeight() - this.choiceMask.height)), 200.0);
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
        if (!this.choices[this.currentIdx].canBeUsed()) {
            Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_error2.wav", hxd.res.Sound); }) : hxd.res.Sound), cast 1);
            if (!this.cd.fastCheck.exists(75497472)) {
                this.cBaseX = this.choices[this.currentIdx].f.x;
                this.cd._setCd(75497472, 0.4 * this.cd.baseFps, false, function(): Float {
        var f2: FlowBox = this.choices[this.currentIdx].f;
        var arg0CBaseX: Float = this.cBaseX;
        f2.posChanged = true;
        f2.x = arg0CBaseX;
        return arg0CBaseX;
    });
            }
        } else {
            this.choices[this.currentIdx].cb();
            this.onResize();
        }
    }

    public override function onResize(): Void {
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
        var var98: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var v02: Null<Float> = (cast Data.gui.byId.get("co_windowWid") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + "co_windowWid";
        }
        fb2.set_minWidth(fb3.set_maxWidth(Std.int(var98 * (cast(v02, Float) * 0.01))));
        for (c in this.choices) {
            c.f.reflow();
        }
        this.choicesFlow.reflow();
        var var115: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var v03: Null<Float> = (cast Data.gui.byId.get("co_windowWid") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v03 == null) {
            throw "Castle - GUI : there is no float value for " + "co_windowWid";
        }
        var var129: Int = Std.int(var115 * (cast(v03, Float) * 0.01));
        var interactive2: h2d.Interactive = this.interactive;
        this.choiceMask.width = var129;
        interactive2.width = var129;
        var var141: Int = (this.choicesFlow.get_outerHeight() < Std.int(this.get_pixelScale() * 147.0) ? Std.int(this.get_pixelScale() * 147.0) : Std.int(this.get_pixelScale() * 200.0));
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
        var var61: h2d.col.IPoint;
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
        var var368: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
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
        super.update();
        if (!this.cd.fastCheck.exists(33554432) && this.controller != null) {
            var var15: Bool;
            if (this.choices.length != 0) {
                var var104: Array<{ var canBeUsed: (Void -> Bool); var cb: (Void -> Void); var f: FlowBox; var isDisabled: Bool; var onSelect: (Void -> Void); }>;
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
                var var207: Bool;
                if (!this.currentIsLast()) {
                    var controller5: tool.Controller.ControllerAccess;
                    controller5 = this.controller;
                    var rtInputAction1100: Int = 12;
                    var var200: Bool = controller5.isDownDir(12);
                    var207 = var200 && !this.cd.fastCheck.exists(54525952);
                } else {
                    var controller6: tool.Controller.ControllerAccess;
                    controller6 = this.controller;
                    var rtInputAction3499: Int = 12;
                    var207 = controller6.isPressedDir(12);
                }
                if (var207) {
                    if (!Math.isNaN(this.cBaseX)) {
                        var cd2: Cooldown;
                        cd2 = this.cd;
                        for (var34 in cd2.cdList) {
                            if (var34.k == 75497472) {
                                var cdList2: Array<CdInst>;
                                cdList2 = cast cd2.cdList;
                                cd2.cdList.remove(var34);
                                var34.frames = 0.0;
                                var34.cb = null;
                                var k2: Int;
                                k2 = var34.k;
                                cd2.fastCheck.remove(var34.k);
                                break;
                            }
                        }
                        var f2: FlowBox;
                        f2 = this.choices[this.currentIdx].f;
                        f2.posChanged = true;
                        f2.x = this.cBaseX;
                        this.cBaseX = Math.NaN;
                    }
                    Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5);
                    while (true) {
                        var currentIdx2: Int;
                        currentIdx2 = this.currentIdx;
                        this.currentIdx++;
                        this.select(false);
                        var currentIdx3: Int;
                        currentIdx3 = this.currentIdx;
                        if (!this.choices[this.currentIdx].isDisabled) {
                            break;
                        }
                    }
                    var cdRecv1 = this.cd;
                    var cdFps1 = this.cd;
                    cdRecv1._setCd(54525952, (this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * cdFps1.baseFps, false, null);
                    this.cd._setCd(218103808, 0.3 * this.cd.baseFps, false, null);
                }
                var var553: Bool;
                if (!this.currentIsFirst()) {
                    var controller7: tool.Controller.ControllerAccess;
                    controller7 = this.controller;
                    var rtInputAction7953: Int = 10;
                    var var546: Bool = controller7.isDownDir(10);
                    var553 = var546 && !this.cd.fastCheck.exists(54525952);
                } else {
                    var controller8: tool.Controller.ControllerAccess;
                    controller8 = this.controller;
                    var rtInputAction10357: Int = 10;
                    var553 = controller8.isPressedDir(10);
                }
                if (var553) {
                    if (!Math.isNaN(this.cBaseX)) {
                        var cd5: Cooldown;
                        cd5 = this.cd;
                        for (var661 in cd5.cdList) {
                            if (var661.k == 75497472) {
                                var cdList3: Array<CdInst>;
                                cdList3 = cast cd5.cdList;
                                cd5.cdList.remove(var661);
                                var661.frames = 0.0;
                                var661.cb = null;
                                var k3: Int;
                                k3 = var661.k;
                                cd5.fastCheck.remove(var661.k);
                                break;
                            }
                        }
                        var f3: FlowBox;
                        f3 = this.choices[this.currentIdx].f;
                        f3.posChanged = true;
                        f3.x = this.cBaseX;
                        this.cBaseX = Math.NaN;
                    }
                    Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5);
                    while (true) {
                        var currentIdx4: Int;
                        currentIdx4 = this.currentIdx;
                        this.currentIdx--;
                        this.select(false);
                        var currentIdx5: Int;
                        currentIdx5 = this.currentIdx;
                        if (!this.choices[this.currentIdx].isDisabled) {
                            break;
                        }
                    }
                    var cdRecv2 = this.cd;
                    var cdFps2 = this.cd;
                    cdRecv2._setCd(54525952, (this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * cdFps2.baseFps, false, null);
                    this.cd._setCd(218103808, 0.3 * this.cd.baseFps, false, null);
                }
                var controller9: tool.Controller.ControllerAccess;
                controller9 = this.controller;
                var rtInputAction14677: Int = 12;
                var var910: Bool = controller9.isDownDir(12);
                var var1012: Bool;
                if (!var910) {
                    var controller2: tool.Controller.ControllerAccess;
                    controller2 = this.controller;
                    var rtInputAction16953: Int = 10;
                    var var1009: Bool = controller2.isDownDir(10);
                    var1012 = !var1009;
                } else {
                    var1012 = false;
                }
                if (var1012) {
                    var cd8: Cooldown;
                    cd8 = this.cd;
                    for (var1019 in cd8.cdList) {
                        if (var1019.k == 218103808) {
                            var cdList4: Array<CdInst>;
                            cdList4 = cast cd8.cdList;
                            cd8.cdList.remove(var1019);
                            var1019.frames = 0.0;
                            var1019.cb = null;
                            var k4: Int;
                            k4 = var1019.k;
                            cd8.fastCheck.remove(var1019.k);
                            break;
                        }
                    }
                }
                var var1116: Bool;
                if (this.choices[this.currentIdx] != null) {
                    var controller10: tool.Controller.ControllerAccess;
                    controller10 = this.controller;
                    var rtInputAction20196: Int = 14;
                    var1116 = controller10.isPressed(14);
                } else {
                    var1116 = false;
                }
                if (var1116) {
                    this.onValidate();
                }
                var controller11: tool.Controller.ControllerAccess;
                controller11 = this.controller;
                var rtInputAction22545: Int = 27;
                var var1200: Bool = controller11.isDown(27);
                var var1391: Bool;
                if (!var1200) {
                    var controller3: tool.Controller.ControllerAccess;
                    controller3 = this.controller;
                    var var1205: Int;
                    var1205 = (Main.ME.options.invertCameraMovements ? -1 : 1);
                    var cameraSticks: Array<Int>;
                    cameraSticks = controller3.getCameraSticks(true);
                    var rightDeadZone2: Null<Float>;
                    rightDeadZone2 = controller3.rightDeadZone;
                    var var1223: Float = controller3.axisValue(31, 29, cameraSticks, rightDeadZone2, var1205);
                    var1391 = var1223 < 0.0;
                } else {
                    var1391 = true;
                }
                if (var1391) {
                    var itemDesc2: NewItemDesc;
                    itemDesc2 = this.itemDesc;
                    if (((itemDesc2.scrollableMask == null ? false : itemDesc2.scrollableContentHeight > itemDesc2.scrollableMask.height))) {
                        var scrollableContent2: h2d.Layers;
                        scrollableContent2 = itemDesc2.scrollableContent;
                        var moveY: Float = (scrollableContent2.y - Std.int(itemDesc2.get_pixelScale() * 5.0));
                        scrollableContent2.posChanged = true;
                        scrollableContent2.y = moveY;
                        if (itemDesc2.scrollableContent.y > 0.0) {
                            var scrollableContent3: h2d.Layers;
                            scrollableContent3 = itemDesc2.scrollableContent;
                            scrollableContent3.posChanged = true;
                            scrollableContent3.y = 0.0;
                        }
                        if ((itemDesc2.scrollableContent.y + itemDesc2.scrollableContentHeight) < itemDesc2.scrollableMask.height) {
                            var scrollableContent4: h2d.Layers;
                            scrollableContent4 = itemDesc2.scrollableContent;
                            scrollableContent4.posChanged = true;
                            scrollableContent4.y = itemDesc2.scrollableMask.height - itemDesc2.scrollableContentHeight;
                        }
                    }
                }
                var controller12: tool.Controller.ControllerAccess;
                controller12 = this.controller;
                var rtInputAction33382: Int = 26;
                var var1505: Bool = controller12.isDown(26);
                var var1718: Bool;
                if (!var1505) {
                    var controller4: tool.Controller.ControllerAccess;
                    controller4 = this.controller;
                    var var1513: Int;
                    var1513 = (Main.ME.options.invertCameraMovements ? -1 : 1);
                    var cameraSticks2: Array<Int>;
                    cameraSticks2 = controller4.getCameraSticks(true);
                    var rightDeadZone3: Null<Float>;
                    rightDeadZone3 = controller4.rightDeadZone;
                    var var1532: Float = controller4.axisValue(31, 29, cameraSticks2, rightDeadZone3, var1513);
                    var1718 = var1532 > 0.0;
                } else {
                    var1718 = true;
                }
                if (var1718) {
                    var itemDesc3: NewItemDesc;
                    itemDesc3 = this.itemDesc;
                    if (((itemDesc3.scrollableMask == null ? false : itemDesc3.scrollableContentHeight > itemDesc3.scrollableMask.height))) {
                        var scrollableContent5: h2d.Layers;
                        scrollableContent5 = itemDesc3.scrollableContent;
                        var moveY: Float = (scrollableContent5.y + Std.int(itemDesc3.get_pixelScale() * 5.0));
                        scrollableContent5.posChanged = true;
                        scrollableContent5.y = moveY;
                        if (itemDesc3.scrollableContent.y > 0.0) {
                            var scrollableContent6: h2d.Layers;
                            scrollableContent6 = itemDesc3.scrollableContent;
                            scrollableContent6.posChanged = true;
                            scrollableContent6.y = 0.0;
                        }
                        if ((itemDesc3.scrollableContent.y + itemDesc3.scrollableContentHeight) < itemDesc3.scrollableMask.height) {
                            var scrollableContent7: h2d.Layers;
                            scrollableContent7 = itemDesc3.scrollableContent;
                            scrollableContent7.posChanged = true;
                            scrollableContent7.y = itemDesc3.scrollableMask.height - itemDesc3.scrollableContentHeight;
                        }
                    }
                }
            }
            var controller13: tool.Controller.ControllerAccess = this.controller;
            var rtInputAction44229: Int = 16;
            var var1835: Bool = controller13.isPressed(16);
            if (var1835) {
                Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_back.wav", hxd.res.Sound); }) : hxd.res.Sound), cast 1);
                

                
                

                

                this.tw.create_(function(): Dynamic { return this.fCount.alpha; }, function(var1: Dynamic): Void { this.fCount.alpha = cast(var1, Float); }, null, 0.0, null, 100.0);
                

                
                

                

                this.tw.create_(function(): Dynamic { return this.fControlLabel.alpha; }, function(var1: Dynamic): Void { this.fControlLabel.alpha = cast(var1, Float); }, null, 0.0, null, 100.0);
                

                
                

                

                this.tw.create_(function(): Dynamic { return this.fb.y; }, function(var1: Dynamic) {
        var arg0Fb: FlowBox = this.fb;
        arg0Fb.posChanged = true;
        arg0Fb.y = cast(var1, Float);
    }, null, this.fb.y - ((Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height())), TType.TBurnIn, 150.0).onEnd = function(): Void { this.destroyed = true; };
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
            Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5);
        }
        (switch (arg0) { case __ClosureCtx_23992.Ctx(__param, _): __param; }).currentIdx = (switch (arg0) { case __ClosureCtx_23992.Ctx(__param, _): __param; }).choices.indexOf((switch (arg0) { case __ClosureCtx_23992.Ctx(_, __param): __param; }), null);
        (switch (arg0) { case __ClosureCtx_23992.Ctx(__param, _): __param; }).select(true, false);
    }

    public static function __anon_36933(arg0: __ClosureCtx_23992, choiceRefine: hxd.Event): Void {
        var currentIdx2: Int = (switch (arg0) { case __ClosureCtx_23992.Ctx(__param, _): __param; }).currentIdx;
        if (currentIdx2 != (switch (arg0) { case __ClosureCtx_23992.Ctx(__param, _): __param; }).choices.indexOf((switch (arg0) { case __ClosureCtx_23992.Ctx(_, __param): __param; }), null)) {
            Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5);
        }
        (switch (arg0) { case __ClosureCtx_23992.Ctx(__param, _): __param; }).currentIdx = (switch (arg0) { case __ClosureCtx_23992.Ctx(__param, _): __param; }).choices.indexOf((switch (arg0) { case __ClosureCtx_23992.Ctx(_, __param): __param; }), null);
        (switch (arg0) { case __ClosureCtx_23992.Ctx(__param, _): __param; }).select(true, false);
    }
}
