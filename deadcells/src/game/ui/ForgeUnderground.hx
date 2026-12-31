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
    public var cursor: h2d.ScaleGrid;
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
        var fn: Bool;
        if (pr.Game.ME.hero != null) {
            var hero: en.Hero = pr.Game.ME.hero;
            fn = !(hero.life > 0 && !hero.destroyed);
        } else {
            fn = true;
        }
        if (fn) {
            throw "A hero is needed for this UI!";
        }
        Main.ME.user.story.counters.set("sawForge", 1);
        pr.Game.ME.modalPause(false);
        pr.Game.ME.hud.hide(null);
        super.createRootInLayers(this.parent.root, Const.ROOT_DP_MENU);
        var controller: tool.Controller = Boot.ME.controller;
        this.controller = controller.createAccess("forge", true);
        this.choices = ([] : Array<{ var canBeUsed: (Void -> Bool); var cb: (Void -> Void); var f: FlowBox; var isDisabled: Bool; var onSelect: (Void -> Void); }>);
        this.currentIdx = 0;
        var cd2: Cooldown = this.cd;
        cd2._setCd(33554432, 0.15 * this.cd.baseFps, false, null);
        this.fb = FlowBox.createBoxValidationWithBiomeParam(null, cast 10, cast 10);
        this.root.addChildAt(this.fb, 1);
        this.fb.set_isVertical(true);
        this.fb.set_horizontalAlign(h2d.Flow.FlowAlign.Middle);
        this.title = Assets.makeMedievalText(GetText.inlineL113(Lang.t, "FORGE MINEURE", null), null, this.fb, null);
        this.title.set_textAlign(h2d.Text.Align.MultilineCenter);
        var zzSmooth: Null<Bool> = null;
        var fb2: h2d.Object = this.fb;
        var hSprite: HSprite = new HSprite(Assets.ui, "walterWhite", 0);
        if (fb2 != null) {
            fb2.addChild(hSprite);
        }
        var pivot: SpritePivot = hSprite.pivot;
        pivot.centerFactorX = 0.0;
        pivot.centerFactorY = 0.0;
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        if (zzSmooth != null) {
            hSprite.smooth = zzSmooth;
        }
        this.line = hSprite;
        var rpGuiKey = "co_alphaLine";
        var v02: Null<Float> = (cast Data.gui.byId.get(rpGuiKey) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + rpGuiKey;
        }
        this.line.alpha = cast(v02, Float);
        this.subText = Assets.makeText(null, null, true, this.fb);
        this.cursor = new h2d.ScaleGrid(Assets.ui.getTile("boxSelect"), 8, 8, null);
        super.createControlLabel([cast { acts: [14], label: Lang.t.get("Valider", null), cond: function(): Bool {
        var flag: Bool;
        if (this.choices.length != 0) {
            var fn: Array<{ var canBeUsed: (Void -> Bool); var cb: (Void -> Void); var f: FlowBox; var isDisabled: Bool; var onSelect: (Void -> Void); }> = ([] : Array<{ var canBeUsed: (Void -> Bool); var cb: (Void -> Void); var f: FlowBox; var isDisabled: Bool; var onSelect: (Void -> Void); }>);
            for (choice in this.choices) {
                if (!choice.isDisabled) {
                    fn.push(choice);
                }
            }
            flag = fn.length == 0;
        } else {
            flag = true;
        }
        return !flag;
    } },
            cast { acts: [16], label: Lang.t.get("Retour", null), cond: (null : (Void -> Bool)) }]);
        this.fCount = new h2d.Flow(null);
        this.fCount.set_horizontalAlign(h2d.Flow.FlowAlign.Right);
        this.root.addChildAt(this.fCount, 1);
        this.count = new Count(Assets.ui.getTile("iconGold"), this.fCount);
        this.choices = ([] : Array<{ var canBeUsed: (Void -> Bool); var cb: (Void -> Void); var f: FlowBox; var isDisabled: Bool; var onSelect: (Void -> Void); }>);
        this.fBars = new h2d.Flow(this.fb);
        this.fBars.set_isVertical(true);
        this.fBars.set_horizontalAlign(h2d.Flow.FlowAlign.Left);
        this.fb.getProperties(this.fBars).horizontalAlign = h2d.Flow.FlowAlign.Left;
        this.fBars.onBeforeReflow = function(): Void { this.fBars.set_verticalSpacing(Std.int(this.get_pixelScale() * 5.0)); };
        this.count.setValue(pr.Game.ME.data.money, false);
        this.subText.set_text(GetText.inlineL113(Lang.t, "Reforgez un objet équipé pour tenter d'obtenir de meilleurs {modificateurs@AF} ou pour augmenter sa puissance.", null));
        var count: Count = this.count;
        var get2: Int = cast(Text.COLORS.get("GO"), Int);
        count.text.set_textColor(get2);
        this.initUndergroundForge();
        if (this.choices[this.currentIdx] != null) {
            if (this.choices[this.currentIdx].onSelect != null) {
                this.choices[this.currentIdx].onSelect();
            }
        }
        Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_select.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
        this.currentIdx = 0;
        var flag2: Bool;
        if (this.choices.length != 0) {
            var fn2: Array<{ var canBeUsed: (Void -> Bool); var cb: (Void -> Void); var f: FlowBox; var isDisabled: Bool; var onSelect: (Void -> Void); }> = ([] : Array<{ var canBeUsed: (Void -> Bool); var cb: (Void -> Void); var f: FlowBox; var isDisabled: Bool; var onSelect: (Void -> Void); }>);
            for (choice2 in this.choices) {
                if (!choice2.isDisabled) {
                    fn2.push(choice2);
                }
            }
            flag2 = fn2.length == 0;
        } else {
            flag2 = true;
        }
        if (!flag2) {
            while (this.currentIdx < this.choices.length && this.choices[this.currentIdx].isDisabled) {
                this.currentIdx++;
            }
        }
        this.onResize();
        var fb3: FlowBox = this.fb;
        var customStageHeight: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        fb3.y -= customStageHeight;
        this.fCount.alpha = this.fControlLabel.alpha = 0.0;
        var tw2: Tweenie = this.tw;

        var _tween: Tween = tw2.create_(function(): Dynamic { return this.fb.y; }, function(_setV: Dynamic) {
        var arg0Fb: FlowBox = this.fb;
        arg0Fb.y = cast(_setV, Float);
    }, null, this.fb.y + (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height()), TType.TBurnIn, 150.0);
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
        var me: pr.Game;
        this.interactive.onWheel = function(e: hxd.Event) {
        var arg0ChoicesFlow: h2d.Flow;
        var y: Float;
        var arg0ChoicesFlow2: h2d.Flow;
        var y2: Float;
        var arg0ChoicesFlow3: h2d.Flow;
        var arg0ChoicesFlow4: h2d.Flow;
        var outerHeight2: Int;
        var choiceMaskHeight: Int;
        var me: (Void -> Float);
        var fn: ((Float) -> Void);
        var outerHeight: Int = this.choicesFlow.get_outerHeight();
        if (this.choiceMask.height < outerHeight) {
            var arg0SliderScroller2: HSprite = this.sliderScroller;
            var boxScrollerY: Float = this.boxScroller.y;
            var arg0BoxScroller: UIBox = this.boxScroller;
            var value: Float = arg0BoxScroller.hei + Std.int(arg0BoxScroller.padV * arg0BoxScroller.get_pixelScale()) * 2;
            var value2: Float = this.choicesFlow.y / (this.choicesFlow.get_outerHeight() - this.choiceMask.height);
            arg0SliderScroller2.y = boxScrollerY + value * -value2;
            if (e.wheelDelta > 0.0) {
                arg0ChoicesFlow = this.choicesFlow;
                y = arg0ChoicesFlow.y - Std.int(this.get_pixelScale() * 20.0);
                arg0ChoicesFlow.y = y;
            } else {
                if (e.wheelDelta < 1.0) {
                    arg0ChoicesFlow2 = this.choicesFlow;
                    y2 = arg0ChoicesFlow2.y + Std.int(this.get_pixelScale() * 20.0);
                    arg0ChoicesFlow2.y = y2;
                }
            }
            var choicesFlowY: Float = this.choicesFlow.y;
            if (choicesFlowY > 0.0) {
                arg0ChoicesFlow3 = this.choicesFlow;
                arg0ChoicesFlow3.y = 0.0;
            }
            var choicesFlowY2: Float = this.choicesFlow.y;
            if (choicesFlowY2 < -this.choicesFlow.get_outerHeight() + this.choiceMask.height) {
                arg0ChoicesFlow4 = this.choicesFlow;
                outerHeight2 = this.choicesFlow.get_outerHeight();
                choiceMaskHeight = this.choiceMask.height;
                arg0ChoicesFlow4.y = -outerHeight2 + choiceMaskHeight;
            }
            var arg0Tw: Tweenie = this.tw;
            var boxScrollerY2: Float = this.boxScroller.y;
            var arg0BoxScroller2: UIBox = this.boxScroller;
            var hei: Int = arg0BoxScroller2.hei;
            var value3: Float = arg0BoxScroller2.padV * arg0BoxScroller2.get_pixelScale();
            var _tween: Tween = arg0Tw.create_(function(): Dynamic { return this.sliderScroller.y; }, function(_setV: Dynamic) {
        var arg0SliderScroller: HSprite = this.sliderScroller;
        arg0SliderScroller.y = cast(_setV, Float);
        }, null, boxScrollerY2 + (hei + Std.int(value3) * 2) * -(this.choicesFlow.y / (this.choicesFlow.get_outerHeight() - this.choiceMask.height)), null, 200.0);
        }
    };
        this.boxScroller = UIBox.drawBoxMain(0.0, 0.0, 0, 0, 856613, null);
        this.choiceMask.addChild(this.boxScroller);
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 0.5;
        var zzSmooth: Null<Bool> = null;
        var choiceMask: h2d.Object = this.choiceMask;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        var hSprite: HSprite = new HSprite(Assets.ui, "sliderButtonOff", 0, null);
        if (choiceMask != null) {
            choiceMask.addChild(hSprite);
        }
        var pivot: SpritePivot = hSprite.pivot;
        pivot.centerFactorX = cast(centerFactorX, Float);
        pivot.centerFactorY = cast(centerFactorY, Float);
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        if (zzSmooth != null) {
            hSprite.smooth = zzSmooth;
        }
        this.sliderScroller = hSprite;
        this.choicesFlow = new h2d.Flow(this.choiceMask);
        this.choicesFlow.set_isVertical(true);
        this.lines = ([] : Array<HSprite>);
        var fs: Array<h2d.Flow> = ([] : Array<h2d.Flow>);
        for (i in 0...pr.Game.ME.hero.inventory.nbWeapons) {
            var me2: pr.Game = pr.Game.ME;
            var hero2: en.Hero = me2.hero;
            fs.push(this.addItem(hero2.inventory.getEquippedWeaponOn(i), this.choicesFlow));
        }
        fs.push(this.addItem(pr.Game.ME.hero.inventory.getBackpackWeapon(), this.choicesFlow));
        for (i in 0...pr.Game.ME.hero.inventory.nbActives) {
            me = pr.Game.ME;
            var hero3: en.Hero = me.hero;
            fs.push(this.addItem(hero3.inventory.getActiveOn(i), this.choicesFlow));
        }
        this.choicesFlow.addChild(this.cursor);
        this.choicesFlow.getProperties(this.cursor).set_isAbsolute(true);
        this.choicesFlow.onBeforeReflow = () -> {
        var f: h2d.Flow;
        var this2: ForgeUnderground;
        var pixelScale: (Void -> Float);
        for (f in fs) {
            if (f != null) {
                f.reflow();
            }
        }
        this.choicesFlow.set_verticalSpacing(Std.int(this.get_pixelScale() * 5.0));
        for (l in this.lines) {
            this2 = this;
            var fb2: FlowBox = this2.fb;
            var fbMinWidth: Int = cast(fb2.minWidth, Int) >> 1;
            var iPoint: h2d.col.IPoint;
            if (!l.destroyed && l.lib != null && l.groupName != null && l.frameData != null) {
                var lFrameData: FrameData = l.frameData;
                l.rawTile.setPosition(lFrameData.x, lFrameData.y);
                l.rawTile.setSize(lFrameData.wid, lFrameData.hei);
                var realX2: Float = lFrameData.realX;
                var realY2: Float = lFrameData.realY;
                var realWid: Float = lFrameData.realWid;
                var realHei: Float = lFrameData.realHei;
                iPoint = new h2d.col.IPoint();
                var rpPivot = l.pivot;
                if (!rpPivot.isUndefined && !rpPivot.usingFactor) {
                    iPoint.x = -Std.int(l.pivot.coordX + realX2);
                    iPoint.y = -Std.int(l.pivot.coordY + realY2);
                } else {
                    var rpPivot2 = l.pivot;
                    if (!rpPivot2.isUndefined && rpPivot2.usingFactor) {
                        iPoint.x = -Std.int(realWid * l.pivot.centerFactorX + realX2);
                        iPoint.y = -Std.int(realHei * l.pivot.centerFactorY + realY2);
                    }
                }
            } else {
                var rawTileWidth: Float = l.rawTile.width;
                var rawTileHeight: Float = l.rawTile.height;
                iPoint = new h2d.col.IPoint();
                var rpPivot3 = l.pivot;
                if (!rpPivot3.isUndefined && !rpPivot3.usingFactor) {
                    iPoint.x = -Std.int(l.pivot.coordX);
                    iPoint.y = -Std.int(l.pivot.coordY);
                } else {
                    var rpPivot4 = l.pivot;
                    if (!rpPivot4.isUndefined && rpPivot4.usingFactor) {
                        iPoint.x = -Std.int(rawTileWidth * l.pivot.centerFactorX);
                        iPoint.y = -Std.int(rawTileHeight * l.pivot.centerFactorY);
                    }
                }
            }
            l.rawTile.dx = iPoint.x;
            l.rawTile.dy = iPoint.y;
            l.scaleX = fbMinWidth / l.rawTile.width;
            var this3: ForgeUnderground = this;
            pixelScale = this3.get_pixelScale;
            var pixelScale2: Float = this3.get_pixelScale();
            l.scaleY = pixelScale2;
        }
        return;
    };
        this.choicesFlow.onAfterReflow = function() {
        var flag: Bool;
        if (this.choices.length != 0) {
            var fn2: Array<{ var canBeUsed: (Void -> Bool); var cb: (Void -> Void); var f: FlowBox; var isDisabled: Bool; var onSelect: (Void -> Void); }> = ([] : Array<{ var canBeUsed: (Void -> Bool); var cb: (Void -> Void); var f: FlowBox; var isDisabled: Bool; var onSelect: (Void -> Void); }>);
            for (choice in this.choices) {
                if (!choice.isDisabled) {
                    fn2.push(choice);
                }
            }
            flag = fn2.length == 0;
        } else {
            flag = true;
        }
        if (flag) {
            return;
        }
        while (this.choices[this.currentIdx].isDisabled) {
            this.currentIdx--;
            this.select(true, false);
        }
    };
        var flag2: Bool;
        if (this.choices.length != 0) {
            var fn3: Array<{ var canBeUsed: (Void -> Bool); var cb: (Void -> Void); var f: FlowBox; var isDisabled: Bool; var onSelect: (Void -> Void); }> = ([] : Array<{ var canBeUsed: (Void -> Bool); var cb: (Void -> Void); var f: FlowBox; var isDisabled: Bool; var onSelect: (Void -> Void); }>);
            for (this2 in this.choices) {
                if (!this2.isDisabled) {
                    fn3.push(this2);
                }
            }
            flag2 = fn3.length == 0;
        } else {
            flag2 = true;
        }
        if (flag2) {
            this.emptyText = Assets.makeText(GetText.inlineL113(Lang.t, "Pas d'améliorations possible avec votre équipement actuel", null), null, true, null);
            this.emptyText.set_textAlign(h2d.Text.Align.Center);
            this.choiceMask.addChild(this.emptyText);
        }
    }

    public function addItem(i: tool.InventItem, parent: h2d.Flow): h2d.Flow {
        if (i == null || !i.canBeForged()) {
            return null;
        }
        if (this.choices.length > 0) {
            var zzSmooth: Null<Bool> = null;
            var choicesFlow: h2d.Object = this.choicesFlow;
            var l: HSprite = new HSprite(Assets.ui, "walterWhite", 0, null);
            if (choicesFlow != null) {
                choicesFlow.addChild(l);
            }
            var lPivot: SpritePivot = l.pivot;
            lPivot.centerFactorX = 0.0;
            lPivot.centerFactorY = 0.0;
            lPivot.usingFactor = true;
            lPivot.isUndefined = false;
            if (zzSmooth != null) {
                l.smooth = zzSmooth;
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
        itemFlow.set_verticalAlign(h2d.Flow.FlowAlign.Left);
        var icon: Skill = new Skill(null, itemFlow, false);
        icon.useItem(i);
        var choiceFlow: h2d.Flow = new h2d.Flow(itemFlow);
        choiceFlow.set_isVertical(true);
        var rerollFlow: FlowBox = FlowBox.createBoxMain(choiceFlow, 6, 7, 0);
        rerollFlow.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        rerollFlow.box.alpha = 0.2;
        var rerollText: Text = Assets.makeText(GetText.inlineL113(Lang.t, "Reforger les {modificateurs@AF}", null), null, true, rerollFlow);
        var rerollGold: Text = Assets.makeText(null, null, true, rerollFlow);
        rerollFlow.getProperties(rerollGold).horizontalAlign = h2d.Flow.FlowAlign.Right;
        var fn: (Void -> Bool) = function(): Bool {
        var cost: Int = i.getForgeRerollCost();
        if (i.getAdjustedItemLevel() <= 1) {
            return false;
        }
        if (pr.Game.ME != null && pr.Game.ME.data != null && pr.Game.ME.data.money >= cost) {
            return true;
        }
        return false;
    };
        var pickBuy: (Void -> Bool) = () -> {
        var cost: Int = i.getForgeRerollCost();
        this.reforge(i, null);
        rerollFlow.reflow();
        Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/inter/pick_buy.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
        pr.Game.ME.hero.substractMoney(cost);
        this.count.setValue(pr.Game.ME.data.money, true);
        this.setItemDesc(i);
        return true;
    };
        var pickBuy2: (Void -> Void);
        pickBuy2 = pickBuy;
        var choiceReroll: { var canBeUsed: (Void -> Bool); var cb: (Void -> Void); var f: FlowBox; var isDisabled: Bool; var onSelect: (Void -> Void); } = this.registerChoice(rerollFlow, fn, pickBuy2, () -> this.setItemDesc(i));
        rerollFlow.set_enableInteractive(true);
        rerollFlow.interactive.set_cursor(hxd.Cursor.Button);
        rerollFlow.interactive.propagateEvents = true;
        rerollFlow.interactive.onClick = (this_) -> {
        this.currentIdx = this.choices.indexOf(choiceReroll, null);
        this.select(true, false);
        this.onValidate();
        return;
    };
        rerollFlow.interactive.onMove = function(event: hxd.Event): Void {
            var currentIdx: Int = this.currentIdx;
            if (currentIdx != this.choices.indexOf(choiceReroll, null)) {
                Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5);
            }
            this.currentIdx = this.choices.indexOf(choiceReroll, null);
            this.select(true, false);
        };
        rerollFlow.onBeforeReflow = () -> {
        var untranslated: String;
        var color2: Int;
        var cost: Int = i.getForgeRerollCost();
        var adjustedItemLevel: Int = i.getAdjustedItemLevel();
        choiceReroll.isDisabled = adjustedItemLevel <= 1;
        rerollFlow.set_visible(!choiceReroll.isDisabled);
        var notEnoughMoney: Bool = pr.Game.ME.data.money < cost;
        var n2: Int = Std.int(cast(this.fb.minWidth, Int) * 0.45);
        var maxWidth: Null<Int> = rerollFlow.set_maxWidth(n2);
        rerollFlow.set_minWidth(maxWidth);
        rerollFlow.alpha = (notEnoughMoney ? 0.5 : 1.0);
        icon.onResize();
        var value: Float = Skill.ICONBG_SIZE + (icon.mainBg == null ? 0 : 12);
        var n3: Int = Std.int(icon.get_pixelScale() * value);
        rerollFlow.set_minHeight(n3);
        rerollText.onResize();
        rerollText.set_textColor((notEnoughMoney ? 8355711 : 16777215));
        untranslated = (cost == 0 ? "" : Lang.t.untranslated(cost + "{iconCoin@img}"));
        rerollGold.set_text(untranslated);
        rerollGold.onResize();
        color2 = (notEnoughMoney ? cast(Text.COLORS.get("LO"), Int) : cast(Text.COLORS.get("GO"), Int));
        rerollGold.set_textColor(color2);
        return;
    };
        var refineFlow: FlowBox = FlowBox.createBoxMain(choiceFlow, 6, 7, 0);
        refineFlow.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        refineFlow.box.alpha = 0.2;
        var refineText: Text = Assets.makeText(null, null, true, refineFlow);
        var refineGold: Text = Assets.makeText(null, null, true, refineFlow);
        refineFlow.getProperties(refineGold).horizontalAlign = h2d.Flow.FlowAlign.Right;
        var fn2: (Void -> Bool) = function(): Bool {
        var affixe: Bool;
        var cost: Int = i.getForgeRefineCost();
        if (!i.canBeForged()) {
            return false;
        }
        if (Main.ME.user == null || i.getUpgradeLevel() >= Main.ME.user.itemMeta.f_getMaxUpgradeLevel()) {
            return false;
        }
        if (pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.numForgeRefine >= 0) {
            var n4: Int = 0;
            for (lPivot in 0...i.affixes.length) {
                if (i.affixes[lPivot] == "ForgeRefined") {
                    n4++;
                }
            }
            affixe = n4 >= pr.Game.ME.data.cgData.numForgeRefine + 1;
        } else {
            affixe = false;
        }
        if (affixe) {
            return false;
        }
        var fn: String = "ForgeRefined";
        var pickBuy: Int = 0;
        for (i2 in 0...i.affixes.length) {
            if (i.affixes[i2] == "ForgeRefined") {
                pickBuy++;
            }
        }
        if (pickBuy >= Main.ME.user.itemMeta.getForgeMaxRefineCount() && (pr.Game.ME.data.cgData == null || pr.Game.ME.data.cgData.numForgeRefine == -1)) {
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
        var pickBuy3: (Void -> Bool) = () -> {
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
        var pickBuy4: (Void -> Void);
        pickBuy4 = pickBuy3;
        var choiceRefine: { var canBeUsed: (Void -> Bool); var cb: (Void -> Void); var f: FlowBox; var isDisabled: Bool; var onSelect: (Void -> Void); } = this.registerChoice(refineFlow, fn2, pickBuy4, () -> this.setItemDesc(i));
        refineFlow.set_enableInteractive(true);
        refineFlow.interactive.set_cursor(hxd.Cursor.Button);
        refineFlow.interactive.propagateEvents = true;
        refineFlow.interactive.onClick = (this_) -> {
        this.currentIdx = this.choices.indexOf(choiceRefine, null);
        this.select(true, false);
        this.onValidate();
        return;
    };
        refineFlow.interactive.onMove = function(event: hxd.Event): Void {
            var currentIdx: Int = this.currentIdx;
            if (currentIdx != this.choices.indexOf(choiceRefine, null)) {
                Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5);
            }
            this.currentIdx = this.choices.indexOf(choiceRefine, null);
            this.select(true, false);
        };
        refineFlow.onBeforeReflow = () -> {
        var choicesFlow: Int;
        var affixesLength: Int;
        var affixe: String;
        var untranslated: Bool;
        var affixe2: String;
        var isDisabled2: Bool;
        var untranslated2: String;
        var color3: Int;
        var cost: Int = i.getForgeRefineCost();
        if (i.getUpgradeLevel() < Main.ME.user.itemMeta.f_getMaxUpgradeLevel() && !i.hasAffix("Legendary")) {
            if (pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.numForgeRefine >= 0) {
                choicesFlow = 0;
                affixesLength = i.affixes.length;
                for (i3 in 0...affixesLength) {
                    affixe = i.affixes[i3];
                    if (affixe == "ForgeRefined") {
                        choicesFlow++;
                    }
                }
                untranslated = choicesFlow >= pr.Game.ME.data.cgData.numForgeRefine + 1;
            } else {
                untranslated = false;
            }
        } else {
            untranslated = true;
        }
        if (!untranslated) {
            var n5: Int = 0;
            for (i4 in 0...i.affixes.length) {
                affixe2 = i.affixes[i4];
                if (affixe2 == "ForgeRefined") {
                    n5++;
                }
            }
            isDisabled2 = n5 >= Main.ME.user.itemMeta.getForgeMaxRefineCount() && (pr.Game.ME.data.cgData == null || pr.Game.ME.data.cgData.numForgeRefine == -1);
        } else {
            isDisabled2 = true;
        }
        choiceRefine.isDisabled = isDisabled2;
        refineFlow.set_visible(!choiceRefine.isDisabled);
        var notEnoughMoney: Bool = pr.Game.ME.data.money < cost;
        var n6: Int = Std.int(cast(this.fb.minWidth, Int) * 0.45);
        var maxWidth: Null<Int> = refineFlow.set_maxWidth(n6);
        refineFlow.set_minWidth(maxWidth);
        refineFlow.alpha = (notEnoughMoney ? 0.5 : 1.0);
        icon.onResize();
        var value2: Float = Skill.ICONBG_SIZE + (icon.mainBg == null ? 0 : 12);
        var n7: Int = Std.int(icon.get_pixelScale() * value2);
        refineFlow.set_minHeight(n7);
        var n8: Int = Std.int(this.get_pixelScale() * 2.0);
        refineFlow.getProperties(refineText).paddingTop = -n8;
        var inlineL113: String = GetText.inlineL113(Lang.t, "Augmenter en qualité \"::q::\"", { _q: Lang.getRawItemUpgradeSuffix(i.getUpgradeLevel() + 1, false) });
        refineText.set_text(inlineL113);
        refineText.onResize();
        refineText.set_textColor((notEnoughMoney ? 8355711 : 16777215));
        untranslated2 = (cost == 0 ? "" : Lang.t.untranslated(cost + "{iconCoin@img}"));
        refineGold.set_text(untranslated2);
        refineGold.onResize();
        color3 = (notEnoughMoney ? cast(Text.COLORS.get("LO"), Int) : cast(Text.COLORS.get("GO"), Int));
        refineGold.set_textColor(color3);
        return;
    };
        choiceFlow.onBeforeReflow = () -> {
        rerollFlow.reflow();
        refineFlow.reflow();
        var n: Int = Std.int(this.get_pixelScale() * 3.0);
        choiceFlow.set_verticalSpacing(n);
        return;
    };
        itemFlow.onBeforeReflow = () -> {
        choiceFlow.reflow();
        var n: Int = Std.int(this.get_pixelScale() * 3.0);
        itemFlow.set_horizontalSpacing(n);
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
                if ((cast dataAffix.byId.get(k) : Rows.AffixRow).keepOnReroll) {
                    keptAffixes.push(k);
                }
            }
            var up: Int = i.getUpgradeLevel();
            var legendary: Bool = i.hasAffix("Legendary");
            var colorless: Bool = i.hasAffix("Colorless");
            var retries: Int = 50;
            while (true) {
                ig.generateStats(i, Main.ME.user, up + cast(bonusUpLevel, Int), legendary, colorless, keptAffixes);
                var retries2: Int;
                retries2 = retries;
                retries--;
                if (retries2 > 0 && i.getAffixSimilarityRatio(original) >= 0.7) {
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
            var n: Int = i.getMiscAffixCount() - aff;
            if (n > 0) {
                var list: Array<String>;
                list = ([] : Array<String>);
                for (affixe in i.affixes) {
                    var dataAffix2: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataAffix2 = Data.affix;
                    var byId3: haxe.ds.StringMap<Dynamic>;
                    byId3 = dataAffix2.byId;
                    if ((cast dataAffix2.byId.get(affixe) : Rows.AffixRow).group == 3) {
                        list.push(affixe);
                    }
                }
                var containAvancedAffix: Bool;
                containAvancedAffix = list.length > 0;
                ig.tryAddAffixes(i, n, i.hasAffix("Legendary"), false, containAvancedAffix);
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
        var cursor2: h2d.ScaleGrid = this.cursor;
        var flag: Bool;
        if (this.choices.length != 0) {
            var fn: Array<{ var canBeUsed: (Void -> Bool); var cb: (Void -> Void); var f: FlowBox; var isDisabled: Bool; var onSelect: (Void -> Void); }> = ([] : Array<{ var canBeUsed: (Void -> Bool); var cb: (Void -> Void); var f: FlowBox; var isDisabled: Bool; var onSelect: (Void -> Void); }>);
            for (choice in this.choices) {
                if (!choice.isDisabled) {
                    fn.push(choice);
                }
            }
            flag = fn.length == 0;
        } else {
            flag = true;
        }
        cursor2.set_visible(!flag);
        var flag2: Bool;
        if (this.choices.length != 0) {
            var fn2: Array<{ var canBeUsed: (Void -> Bool); var cb: (Void -> Void); var f: FlowBox; var isDisabled: Bool; var onSelect: (Void -> Void); }> = ([] : Array<{ var canBeUsed: (Void -> Bool); var cb: (Void -> Void); var f: FlowBox; var isDisabled: Bool; var onSelect: (Void -> Void); }>);
            for (choice2 in this.choices) {
                if (!choice2.isDisabled) {
                    fn2.push(choice2);
                }
            }
            flag2 = fn2.length == 0;
        } else {
            flag2 = true;
        }
        if (flag2) {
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
            var tile: h2d.Tile = (this.choices[this.currentIdx].canBeUsed() ? Assets.ui.getTile("boxSelect") : Assets.ui.getTile("boxSelectRed"));
            this.cursor.tile = tile;
            var cursor4: h2d.ScaleGrid = this.cursor;
            var x: Float = pt.x - Std.int(this.get_pixelScale() * 3.0);
            var y: Float = pt.y - Std.int(this.get_pixelScale() * 3.0);
            cursor4.x = x;
            cursor4.y = y;
            var cursor5: h2d.ScaleGrid = this.cursor;
            var fBox: UIBox = this.choices[this.currentIdx].f.box;
            var n: Int = fBox.wid + Std.int(fBox.padH * fBox.get_pixelScale()) * 2;
            var n2: Int = Std.int(this.get_pixelScale() * 6.0);
            var pixelScale: Float = (n + n2) / this.get_pixelScale();
            cursor5.set_width(Std.int(pixelScale));
            var cursor3: h2d.ScaleGrid = this.cursor;
            var fBox2: UIBox = this.choices[this.currentIdx].f.box;
            var n3: Int = fBox2.hei + Std.int(fBox2.padV * fBox2.get_pixelScale()) * 2;
            var n4: Int = Std.int(this.get_pixelScale() * 6.0);
            var pixelScale2: Float = (n3 + n4) / this.get_pixelScale();
            cursor3.set_height(Std.int(pixelScale2));
            this.choices[this.currentIdx].onSelect();
            var newY: Float = this.choicesFlow.y;
            var ptY: Float = this.choicesFlow.globalToLocal(this.choices[this.currentIdx].f.localToGlobal(null)).y;
            var _tween: Tween;
            if (scroll) {
                var fBox3: UIBox = this.choices[this.currentIdx].f.box;
                var value: Float = newY + ptY + (fBox3.hei + Std.int(fBox3.padV * fBox3.get_pixelScale()) * 2);
                if (this.choiceMask.height * 0.75 < value && -(this.choicesFlow.get_outerHeight() - this.choiceMask.height) < newY) {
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
                    var choicesFlow: h2d.Flow = this.choicesFlow;
                    choicesFlow.y = newY;
                } else {
                    var tw2: Tweenie = this.tw;
                    var layoutKey: String = "ts_speedCursor";
                    var v02: Null<Float> = (cast Data.gui.byId.get(layoutKey) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                    if (v02 == null) {
                        throw "Castle - GUI : there is no float value for " + layoutKey;
                    }
                    _tween = tw2.create_(function(): Dynamic { return this.choicesFlow.y; }, function(_setV: Dynamic) {
        var arg0ChoicesFlow: h2d.Flow = this.choicesFlow;
        arg0ChoicesFlow.y = cast(_setV, Float);
    }, null, newY, TType.TEaseOut, cast(v02, Float) * 1000.0);
                }
            } else {
                var fBox5: UIBox = this.choices[this.currentIdx].f.box;
                var value2: Float = newY + ptY + (fBox5.hei + Std.int(fBox5.padV * fBox5.get_pixelScale()) * 2);
                if (this.choiceMask.height < value2 && -(this.choicesFlow.get_outerHeight() - this.choiceMask.height) < newY) {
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
        arg0ChoicesFlow.y = cast(_setV, Float);
    }, null, targetY2, TType.TEaseOut, cast(v04, Float) * 1000.0);
                    }
                }
            }
            var tw5: Tweenie = this.tw;
            var boxScrollerY: Float = this.boxScroller.y;
            var boxScroller: UIBox = this.boxScroller;
            var hei: Int = boxScroller.hei;
            var value3: Float = boxScroller.padV * boxScroller.get_pixelScale();
            _tween = Tweenie.inlineL357(tw5, function(): Dynamic { return this.sliderScroller.y; }, function(_setV: Dynamic) {
        var arg0SliderScroller: HSprite = this.sliderScroller;
        arg0SliderScroller.y = cast(_setV, Float);
    }, null, boxScrollerY + (hei + Std.int(value3) * 2) * -(newY / (this.choicesFlow.get_outerHeight() - this.choiceMask.height)), 200.0);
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
        {
            var fCount: h2d.Flow = this.fCount;
            var x: Float = this.fControlLabel.x + this.fControlLabel.get_outerWidth() - this.fCount.get_outerWidth();
            var y: Float = this.fControlLabel.y - this.fCount.get_outerHeight() - Std.int(this.get_pixelScale() * 10.0);
            fCount.posChanged = true;
            @:bypassAccessor fCount.x = x;
            fCount.posChanged = true;
            @:bypassAccessor fCount.y = y;
        }
        var fb2: FlowBox = this.fb;
        var fb3: FlowBox = this.fb;
        var customStageWidth: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var rtGui737 = "co_windowWid";
        var v02: Null<Float> = (cast Data.gui.byId.get(rtGui737) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + rtGui737;
        }
        fb2.set_minWidth(fb3.set_maxWidth(Std.int(customStageWidth * (cast(v02, Float) * 0.01))));
        for (c in this.choices) {
            c.f.reflow();
        }
        this.choicesFlow.reflow();
        var customStageWidth2: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var rtGui1391 = "co_windowWid";
        var v03: Null<Float> = (cast Data.gui.byId.get(rtGui1391) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v03 == null) {
            throw "Castle - GUI : there is no float value for " + rtGui1391;
        }
        var width: Int = Std.int(customStageWidth2 * (cast(v03, Float) * 0.01));
        var interactive2: h2d.Interactive = this.interactive;
        interactive2.width = this.choiceMask.width = width;
        var height: Int = (this.choicesFlow.get_outerHeight() < Std.int(this.get_pixelScale() * 147.0) ? Std.int(this.get_pixelScale() * 147.0) : Std.int(this.get_pixelScale() * 200.0));
        var interactive3: h2d.Interactive = this.interactive;
        interactive3.height = this.choiceMask.height = height;
        this.boxScroller.onResize(Std.int(this.get_pixelScale() * 10.0), this.choiceMask.height * 0.9);
        {
            {
                var boxScroller2: UIBox = this.boxScroller;
                var boxScroller3: UIBox = this.boxScroller;
                var x2: Float = (boxScroller3.wid + Std.int(boxScroller3.padH * boxScroller3.get_pixelScale()) * 2) * 0.5;
                boxScroller2.posChanged = true;
                @:bypassAccessor boxScroller2.x = x2;
                boxScroller2.posChanged = true;
                @:bypassAccessor boxScroller2.y = this.choiceMask.height * 0.05;
            }
            {
                var sliderScroller2: HSprite = this.sliderScroller;
                var pixelScale: Float = this.get_pixelScale();
                sliderScroller2.posChanged = true;
                @:bypassAccessor sliderScroller2.scaleX = pixelScale;
                sliderScroller2.posChanged = true;
                @:bypassAccessor sliderScroller2.scaleY = pixelScale;
            }
            {
                var sliderScroller3: HSprite = this.sliderScroller;
                var boxScrollerX: Float = this.boxScroller.x;
                var boxScroller4: UIBox = this.boxScroller;
                var x3: Float = boxScrollerX + (boxScroller4.wid + Std.int(boxScroller4.padH * boxScroller4.get_pixelScale()) * 2 >> 1);
                sliderScroller3.posChanged = true;
                @:bypassAccessor sliderScroller3.x = x3;
                sliderScroller3.posChanged = true;
                var y2: Float = this.boxScroller.y;
                @:bypassAccessor sliderScroller3.y = y2;
                this.boxScroller.set_visible(this.sliderScroller.set_visible(this.choicesFlow.get_outerHeight() > this.choiceMask.height));
            }
            var y2:Float;
        var choicesFlow: h2d.Flow = this.choicesFlow;
            var outerHeight: Int = this.choicesFlow.get_outerHeight();
            if (this.choiceMask.height < outerHeight) {
                var boxScroller5: UIBox = this.boxScroller;
                y2 = boxScroller5.wid + Std.int(boxScroller5.padH * boxScroller5.get_pixelScale()) * 2 + this.boxScroller.x + Std.int(this.get_pixelScale() * 10.0);
            } else {
                y2 = 0.0;
            }
            choicesFlow.posChanged = true;
            @:bypassAccessor choicesFlow.x = y2;
        }
        if (this.emptyText != null) {
            var emptyText3: Text = this.emptyText;
            var ctlWidth: Float = this.choiceMask.width;
            emptyText3.maxWidthWanted = ctlWidth;
            emptyText3.onResize();
            this.emptyText.onResize();
            var emptyText4: Text = this.emptyText;
            var choiceMaskHeight: Int = this.choiceMask.height;
            var emptyText2: Text = this.emptyText;
            var n: Int = Std.int(emptyText2.get_textHeight() * emptyText2.scaleY);
            var ctlY:Float = choiceMaskHeight - n >> 1;
            emptyText4.posChanged = true;
            @:bypassAccessor emptyText4.y = ctlY;
        }
        this.title.onResize();
        var paddingBottom: Int = Std.int(this.get_pixelScale() * 5.0);
        this.fb.getProperties(this.title).paddingBottom = paddingBottom;
        this.subText.onResize();
        var paddingBottom2: Int = Std.int(this.get_pixelScale() * 10.0);
        var properties: h2d.Flow.FlowProperties = this.fb.getProperties(this.subText);
        properties.paddingTop = this.fb.getProperties(this.subText).paddingBottom = paddingBottom2;
        {
            var line3: HSprite = this.line;
            var fbMinWidth: Null<Int> = this.fb.minWidth;

            var ctlGap = this.get_pixelScale() * 12.0;
            var n2: Int = cast(fbMinWidth, Int) - Std.int(ctlGap);
            var line2: HSprite = this.line;
            var iPoint: h2d.col.IPoint;
            if (!line2.destroyed && line2.lib != null && line2.groupName != null && line2.frameData != null) {
                var frameData: FrameData = line2.frameData;
                line2.rawTile.setPosition(frameData.x, frameData.y);
                line2.rawTile.setSize(frameData.wid, frameData.hei);
                var realX: Float = frameData.realX;
                var realY2: Float = frameData.realY;
                var realWid: Float = frameData.realWid;
                var realHei: Float = frameData.realHei;
                iPoint = new h2d.col.IPoint();
                var ctlPivot = line2.pivot;
                if (!ctlPivot.isUndefined && !ctlPivot.usingFactor) {
                    @:bypassAccessor iPoint.x = -Std.int(line2.pivot.coordX + realX);
                    @:bypassAccessor iPoint.y = -Std.int(line2.pivot.coordY + realY2);
                } else {
                    var ctlPivot = line2.pivot;
                    if (!ctlPivot.isUndefined && ctlPivot.usingFactor) {
                        @:bypassAccessor iPoint.x = -Std.int(realWid * line2.pivot.centerFactorX + realX);
                        @:bypassAccessor iPoint.y = -Std.int(realHei * line2.pivot.centerFactorY + realY2);
                    }
                }
            } else {
                var realX: Float = line2.rawTile.width;
                var rawTileHeight: Float = line2.rawTile.height;
                iPoint = new h2d.col.IPoint();
                var ctlPivot = line2.pivot;
                if (!ctlPivot.isUndefined && !ctlPivot.usingFactor) {
                    @:bypassAccessor iPoint.x = -Std.int(line2.pivot.coordX);
                    @:bypassAccessor iPoint.y = -Std.int(line2.pivot.coordY);
                } else {
                    var ctlPivot = line2.pivot;
                    if (!ctlPivot.isUndefined && ctlPivot.usingFactor) {
                        @:bypassAccessor iPoint.x = -Std.int(realX * line2.pivot.centerFactorX);
                        @:bypassAccessor iPoint.y = -Std.int(rawTileHeight * line2.pivot.centerFactorY);
                    }
                }
            }
            line2.rawTile.dx = iPoint.x;
            line2.rawTile.dy = iPoint.y;
            line3.posChanged = true;
            @:bypassAccessor line3.scaleX = n2 / line2.rawTile.width;
            }
        {
            var line4: HSprite = this.line;
                var pixelScale3: Float = this.get_pixelScale();
                line4.posChanged = true;
                @:bypassAccessor line4.scaleY = pixelScale3;
        }
        this.fb.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        this.fb.reflow();
        {
            var fb4: FlowBox = this.fb;
            var customStageWidth3: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
            var y2:Float = customStageWidth3 - this.fb.get_outerWidth() >> 1;
            var y3: Float = Std.int(this.fCount.y - this.fb.get_outerHeight()) >> 1;
            fb4.posChanged = true;
            @:bypassAccessor fb4.x = y2;
            fb4.posChanged = true;
            @:bypassAccessor fb4.y = y3;
        }
        if (this.itemDesc != null) {
            this.itemDesc.onResize(cast -1, this.choiceMask.height);
            var itemDesc2: NewItemDesc = this.itemDesc;
            var fbBox: UIBox = this.fb.box;
            var n3: Int = fbBox.wid + Std.int(fbBox.padH * fbBox.get_pixelScale()) * 2 - this.itemDesc.wid;
            var fbPaddingRight: Int = this.fb.paddingRight;
            var ctlX:Float = n3 - fbPaddingRight;
            itemDesc2.posChanged = true;
            @:bypassAccessor itemDesc2.x = ctlX;
            var itemDesc3: NewItemDesc = this.itemDesc;
            itemDesc3.posChanged = true;
            @:bypassAccessor itemDesc3.y = this.fBars.y;
        }
        var cursor: h2d.ScaleGrid = this.cursor;
        var pixelScale4: Float = this.get_pixelScale();
        cursor.posChanged = true;
        @:bypassAccessor cursor.scaleX = pixelScale4;
        cursor.posChanged = true;
        @:bypassAccessor cursor.scaleY = pixelScale4;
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
            var flag: Bool;
            if (this.choices.length != 0) {
                var fn: Array<{ var canBeUsed: (Void -> Bool); var cb: (Void -> Void); var f: FlowBox; var isDisabled: Bool; var onSelect: (Void -> Void); }>;
                fn = ([] : Array<{ var canBeUsed: (Void -> Bool); var cb: (Void -> Void); var f: FlowBox; var isDisabled: Bool; var onSelect: (Void -> Void); }>);
                for (choice in this.choices) {
                    if (!choice.isDisabled) {
                        fn.push(choice);
                    }
                }
                flag = fn.length == 0;
            } else {
                flag = true;
            }
            if (!flag) {
                var isPressedDir: Bool;
                if (!this.currentIsLast()) {
                    var controller5: tool.Controller.ControllerAccess;
                    controller5 = this.controller;
                    var rtInputAction1100: Int = 12;
                    var isDownDir: Bool = controller5.isDownDir(12);
                    isPressedDir = isDownDir && !this.cd.fastCheck.exists(54525952);
                } else {
                    var controller6: tool.Controller.ControllerAccess;
                    controller6 = this.controller;
                    var rtInputAction3499: Int = 12;
                    isPressedDir = controller6.isPressedDir(12);
                }
                if (isPressedDir) {
                    if (!Math.isNaN(this.cBaseX)) {
                        var cd2: Cooldown;
                        cd2 = this.cd;
                        for (item in cd2.cdList) {
                            if (item.k == 75497472) {
                                var cdList2: Array<CdInst>;
                                cdList2 = cast cd2.cdList;
                                cd2.cdList.remove(item);
                                item.frames = 0.0;
                                item.cb = null;
                                var k2: Int;
                                k2 = item.k;
                                cd2.fastCheck.remove(item.k);
                                break;
                            }
                        }
                        var f2: FlowBox;
                        f2 = this.choices[this.currentIdx].f;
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
                var isPressedDir2: Bool;
                if (!this.currentIsFirst()) {
                    var controller7: tool.Controller.ControllerAccess;
                    controller7 = this.controller;
                    var rtInputAction7953: Int = 10;
                    var isDownDir2: Bool = controller7.isDownDir(10);
                    isPressedDir2 = isDownDir2 && !this.cd.fastCheck.exists(54525952);
                } else {
                    var controller8: tool.Controller.ControllerAccess;
                    controller8 = this.controller;
                    var rtInputAction10357: Int = 10;
                    isPressedDir2 = controller8.isPressedDir(10);
                }
                if (isPressedDir2) {
                    if (!Math.isNaN(this.cBaseX)) {
                        var cd5: Cooldown;
                        cd5 = this.cd;
                        for (item2 in cd5.cdList) {
                            if (item2.k == 75497472) {
                                var cdList3: Array<CdInst>;
                                cdList3 = cast cd5.cdList;
                                cd5.cdList.remove(item2);
                                item2.frames = 0.0;
                                item2.cb = null;
                                var k3: Int;
                                k3 = item2.k;
                                cd5.fastCheck.remove(item2.k);
                                break;
                            }
                        }
                        var f3: FlowBox;
                        f3 = this.choices[this.currentIdx].f;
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
                var isDownDir3: Bool = controller9.isDownDir(12);
                var flag2: Bool;
                if (!isDownDir3) {
                    var controller2: tool.Controller.ControllerAccess;
                    controller2 = this.controller;
                    var rtInputAction16953: Int = 10;
                    var isDownDir4: Bool = controller2.isDownDir(10);
                    flag2 = !isDownDir4;
                } else {
                    flag2 = false;
                }
                if (flag2) {
                    var cd8: Cooldown;
                    cd8 = this.cd;
                    for (item3 in cd8.cdList) {
                        if (item3.k == 218103808) {
                            var cdList4: Array<CdInst>;
                            cdList4 = cast cd8.cdList;
                            cd8.cdList.remove(item3);
                            item3.frames = 0.0;
                            item3.cb = null;
                            var k4: Int;
                            k4 = item3.k;
                            cd8.fastCheck.remove(item3.k);
                            break;
                        }
                    }
                }
                var isPressed: Bool;
                if (this.choices[this.currentIdx] != null) {
                    var controller10: tool.Controller.ControllerAccess;
                    controller10 = this.controller;
                    var rtInputAction20196: Int = 14;
                    isPressed = controller10.isPressed(14);
                } else {
                    isPressed = false;
                }
                if (isPressed) {
                    this.onValidate();
                }
                var controller11: tool.Controller.ControllerAccess;
                controller11 = this.controller;
                var rtInputAction22545: Int = 27;
                var isDown: Bool = controller11.isDown(27);
                var flag3: Bool;
                if (!isDown) {
                    var controller3: tool.Controller.ControllerAccess;
                    controller3 = this.controller;
                    var n: Int;
                    n = (Main.ME.options.invertCameraMovements ? -1 : 1);
                    var cameraSticks: Array<Int>;
                    cameraSticks = controller3.getCameraSticks(true);
                    var rightDeadZone2: Null<Float>;
                    rightDeadZone2 = controller3.rightDeadZone;
                    var axisValue: Float = controller3.axisValue(31, 29, cameraSticks, rightDeadZone2, n);
                    flag3 = axisValue < 0.0;
                } else {
                    flag3 = true;
                }
                if (flag3) {
                    var itemDesc2: NewItemDesc;
                    itemDesc2 = this.itemDesc;
                    if (((itemDesc2.scrollableMask == null ? false : itemDesc2.scrollableContentHeight > itemDesc2.scrollableMask.height))) {
                        var scrollableContent2: h2d.Layers;
                        scrollableContent2 = itemDesc2.scrollableContent;
                        var moveY: Float = (scrollableContent2.y - Std.int(itemDesc2.get_pixelScale() * 5.0));
                        scrollableContent2.y = moveY;
                        if (itemDesc2.scrollableContent.y > 0.0) {
                            var scrollableContent3: h2d.Layers;
                            scrollableContent3 = itemDesc2.scrollableContent;
                            scrollableContent3.y = 0.0;
                        }
                        if ((itemDesc2.scrollableContent.y + itemDesc2.scrollableContentHeight) < itemDesc2.scrollableMask.height) {
                            var scrollableContent4: h2d.Layers;
                            scrollableContent4 = itemDesc2.scrollableContent;
                            scrollableContent4.y = itemDesc2.scrollableMask.height - itemDesc2.scrollableContentHeight;
                        }
                    }
                }
                var controller12: tool.Controller.ControllerAccess;
                controller12 = this.controller;
                var rtInputAction33382: Int = 26;
                var isDown2: Bool = controller12.isDown(26);
                var flag4: Bool;
                if (!isDown2) {
                    var controller4: tool.Controller.ControllerAccess;
                    controller4 = this.controller;
                    var n2: Int;
                    n2 = (Main.ME.options.invertCameraMovements ? -1 : 1);
                    var cameraSticks2: Array<Int>;
                    cameraSticks2 = controller4.getCameraSticks(true);
                    var rightDeadZone3: Null<Float>;
                    rightDeadZone3 = controller4.rightDeadZone;
                    var axisValue2: Float = controller4.axisValue(31, 29, cameraSticks2, rightDeadZone3, n2);
                    flag4 = axisValue2 > 0.0;
                } else {
                    flag4 = true;
                }
                if (flag4) {
                    var itemDesc3: NewItemDesc;
                    itemDesc3 = this.itemDesc;
                    if (((itemDesc3.scrollableMask == null ? false : itemDesc3.scrollableContentHeight > itemDesc3.scrollableMask.height))) {
                        var scrollableContent5: h2d.Layers;
                        scrollableContent5 = itemDesc3.scrollableContent;
                        var moveY: Float = (scrollableContent5.y + Std.int(itemDesc3.get_pixelScale() * 5.0));
                        scrollableContent5.y = moveY;
                        if (itemDesc3.scrollableContent.y > 0.0) {
                            var scrollableContent6: h2d.Layers;
                            scrollableContent6 = itemDesc3.scrollableContent;
                            scrollableContent6.y = 0.0;
                        }
                        if ((itemDesc3.scrollableContent.y + itemDesc3.scrollableContentHeight) < itemDesc3.scrollableMask.height) {
                            var scrollableContent7: h2d.Layers;
                            scrollableContent7 = itemDesc3.scrollableContent;
                            scrollableContent7.y = itemDesc3.scrollableMask.height - itemDesc3.scrollableContentHeight;
                        }
                    }
                }
            }
            var controller13: tool.Controller.ControllerAccess = this.controller;
            var rtInputAction44229: Int = 16;
            var isPressed2: Bool = controller13.isPressed(16);
            if (isPressed2) {
                Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_back.wav", hxd.res.Sound); }) : hxd.res.Sound), cast 1);

                this.tw.create_(function(): Dynamic { return this.fCount.alpha; }, function(alpha: Dynamic): Void { this.fCount.alpha = cast(alpha, Float); }, null, 0.0, null, 100.0);

                this.tw.create_(function(): Dynamic { return this.fControlLabel.alpha; }, function(alpha: Dynamic): Void { this.fControlLabel.alpha = cast(alpha, Float); }, null, 0.0, null, 100.0);

                this.tw.create_(function(): Dynamic { return this.fb.y; }, function(alpha: Dynamic) {
        var arg0Fb: FlowBox = this.fb;
        arg0Fb.y = cast(alpha, Float);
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
            var x: Float = this.cBaseX + Math.cos(this.ftime / 1.25) * 10.0;
            f2.x = x;
        }
        var value: Float = this.ftime * 0.1;
        var v02: Null<Float> = (cast Data.gui.byId.get("co_blinkCursorSpeed") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + "co_blinkCursorSpeed";
        }
        var value2: Float = 0.2 * Math.cos(value * cast(v02, Float));
        this.cursor.alpha = 0.8 + value2;
    }
}
