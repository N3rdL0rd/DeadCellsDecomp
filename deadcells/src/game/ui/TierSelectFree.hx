// This file has been completely decompiled.
package ui;

import ui.TierSelectFree as Pkg_libs_Cooldown_TierSelectFree;
import libs.data.GetText;
import libs.misc.Tweenie;
import ui.Text;
import ui.TierSelect.TierInfo;

import libs.Process as Pkg_libs_Process;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import libs.misc.TType;
import libs.misc.Tweenie.Tween;
import ui.ControlLabel;
import ui.FlowBox;
import ui.TierSelectFree.TierInfoFree as Pkg_ui_TierSelectFree_TierInfoFree;
import ui.icon.Icon;
import libs.Cooldown;
import libs.Cooldown.CdInst;
enum __ClosureCtx_24375 {
    Ctx(arg0: Float, arg1: Array<Float>, arg2: Array<Int>, arg3: TierInfoFree);
}

class TierInfoFree extends TierInfo {
    public var tierSelectFree: Pkg_libs_Cooldown_TierSelectFree;
    public var statCountText: Text;

    public function new(parent: h2d.Flow, hero: en.Hero, wid: Int, hei: Int, ii: tool.InventItem, mainTier: String, tierSelectFree: Pkg_libs_Cooldown_TierSelectFree) {
        this.tierSelectFree = tierSelectFree;
        this.brutIncrease = this.tactIncrease = this.survIncrease = 0;
        super(parent, hero, wid, hei, ii, mainTier);
        this.statCountText = new Text(this.fName, false, true);
        this.statCountText.set_text(Lang.t.untranslated("00"));
        var var29: Int = Std.int(super.get_pixelScale() * 10.0);
        this.fName.getProperties(this.statCountText).paddingLeft = var29;
        this.fName.reflow();
        this.updateTexts();
    }

    public override function get_brutTier(): Int {
        return this.tierSelectFree.chosenBrut;
    }

    public override function get_tactTier(): Int {
        return this.tierSelectFree.chosenTact;
    }

    public override function get_survTier(): Int {
        return this.tierSelectFree.chosenSurv;
    }

    public function get_curTier(): Int {
        return this.tierSelectFree.getChosenTier(this.tier);
    }

    public override function updateTexts(): Void {
        var scaleFactor: Float = 1.15;
        var totalScale: Array<Float> = ([] : Array<Float>);
        var scaledLife: Array<Int> = ([] : Array<Int>);
        var calculateScale: ((Int) -> Void) = (__lam0: Int) -> __anon_37639(__ClosureCtx_24375.Ctx(scaleFactor, totalScale, scaledLife, this), __lam0);
        var tier2: String = this.tier;
        switch (tier2) {
            case "Brutality":
                calculateScale(this.get_brutTier());
                this.mainInfo.set_text(GetText.inlineL113(Lang.t, "U34_FREE_TIER_SELECT_DMG +::prct::% dmg {BRUTALITY@BR}", { _prct: totalScale[0] }));
            case "Survival":
                calculateScale(this.get_survTier());
                this.mainInfo.set_text(GetText.inlineL113(Lang.t, "U34_FREE_TIER_SELECT_DMG +::prct::% dmg {SURVIVAL@SU}", { _prct: totalScale[0] }));
            case "Tactic":
                calculateScale(this.get_tactTier());
                this.mainInfo.set_text(GetText.inlineL113(Lang.t, "U34_FREE_TIER_SELECT_DMG +::prct::% dmg {TACTIC@TA}", { _prct: totalScale[0] }));
        }
        if (this.statCountText != null) {
            var statCountStr: String = "";
            if (this.get_curTier() < 10) {
                statCountStr = "0";
            }
            statCountStr = statCountStr + this.get_curTier();
            this.statCountText.set_text(Lang.t.untranslated(statCountStr));
        }
        this.hero.overrideMaxLife(scaledLife[0]);
    }

    public override function getBaseLife(): Int {
        return Const.scaleHeroLifeToTier(cast 100, this.hero.inventory, 1, 1, 1);
    }

    public override function setSelected(tw: Tweenie, selected: Bool, instant: Bool = false): Void {
        super.setSelected(tw, selected, instant);
        var arrowAlpha: Float = (selected ? 1.0 : 0.0);
    }

    public static function __anon_37639(scaleFactor: __ClosureCtx_24375, totalScale: Int): Void {
        var var20: Float = 100.0 * (Math.pow((switch (scaleFactor) { case __ClosureCtx_24375.Ctx(__param, _, _, _): __param; }), totalScale - 1) - 1.0);
        var var26: Int = Std.int((var20 > 0.0 ? var20 + 0.5 : (var20 < 0.0 ? var20 - 0.5 : 0.0)));
        var var8: Array<Float> = (switch (scaleFactor) { case __ClosureCtx_24375.Ctx(_, __param, _, _): __param; });
        var8[0] = var26;
        var heroInventory: tool.Inventory = (switch (scaleFactor) { case __ClosureCtx_24375.Ctx(_, _, _, __param): __param; }).hero.inventory;
        var brutTier: Int = (switch (scaleFactor) { case __ClosureCtx_24375.Ctx(_, _, _, __param): __param; }).get_brutTier();
        var tactTier: Int = (switch (scaleFactor) { case __ClosureCtx_24375.Ctx(_, _, _, __param): __param; }).get_tactTier();
        var survTier: Int = (switch (scaleFactor) { case __ClosureCtx_24375.Ctx(_, _, _, __param): __param; }).get_survTier();
        var scaleHeroLifeToTier2: Int = Const.scaleHeroLifeToTier(cast 100, heroInventory, brutTier, tactTier, survTier);
        var var15: Array<Int> = (switch (scaleFactor) { case __ClosureCtx_24375.Ctx(_, _, __param, _): __param; });
        var15[0] = scaleHeroLifeToTier2;
    }
}

class TierSelectFree extends TierSelect {
    public var chosenBrut: Int;
    public var chosenTact: Int;
    public var chosenSurv: Int;
    public var maxTotalScrolls: Null<Int>;
    public var minTotalScrolls: Null<Int>;
    public var curTotalScrolls: Int;
    public var recommendedTotalScrolls: Null<Int>;
    public var maxScrollsForOne: Int;
    public var arrowUp: HSprite;
    public var arrowUpOn: HSprite;
    public var arrowDown: HSprite;
    public var arrowDownOn: HSprite;
    public var fInfo: h2d.Flow;
    public var infoHei: Int;
    public var infoTotalText: Text;
    public var infoRecommendedText: Text;

    public function new(hero: en.Hero, sourceEnt: Entity, maxScrollsForOne: Int = 30, recommendedTotalScrolls: Null<Int>, minTotalScrolls: Null<Int>, maxTotalScrolls: Null<Int>) {
        this.minTotalScrolls = null;
        this.maxTotalScrolls = null;
        this.recommendedTotalScrolls = recommendedTotalScrolls;
        this.maxScrollsForOne = maxScrollsForOne;
        this.maxTotalScrolls = maxTotalScrolls;
        if (maxTotalScrolls == null) {
            this.maxTotalScrolls = 99999;
        }
        this.minTotalScrolls = minTotalScrolls;
        if (minTotalScrolls == null) {
            this.minTotalScrolls = 3;
        }
        this.chosenBrut = hero.brutalityTier;
        this.chosenTact = hero.tacticTier;
        this.chosenSurv = hero.survivalTier;
        super(hero, sourceEnt, tool.InventItem.fromItem("AnyUp", null));
        this.title.set_text(GetText.inlineL113(Lang.t, "U34_CHOOSE_SCROLLS", null));
        var var18: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }> = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(2);
        var18[0] = cast { acts: [14], label: Lang.t.get("Valider", null), cond: null };
        var18[1] = cast { acts: [16], label: Lang.t.get("Retour", null), cond: null };
        super.createControlLabel(cast hl.types.ArrayObj.alloc(var18));
        this.updateTexts();
    }

    public override function get_tiersHei(): Int {
        return super.get_tiersHei() - this.get_infoHei();
    }

    public function get_infoHei(): Int {
        return Std.int(this.get_pixelScale() * 24.0);
    }

    public override function firstOnResize(): Void {
        var var2: Null<Float> = 0.5;
        var var4: Null<Float> = 1.0;
        var selection2: h2d.TileGroup.ScaleGrid = this.selection;
        if (var4 == null) {
            var4 = 0.0;
        }
        if (var2 == null) {
            var2 = 0.0;
        }
        var hSprite: HSprite = new HSprite(Assets.ui, "selectArrowUpOff", 0, null);
        if (selection2 != null) {
            selection2.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var2, Float);
        pivot2.centerFactorY = cast(var4, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        var zzSmooth0: Null<Bool> = null;
        if (zzSmooth0 != null) {
            hSprite.smooth = zzSmooth0;
        }
        this.arrowUp = hSprite;
        var var62: Null<Float> = 0.5;
        var var19: Null<Float> = 1.0;
        var arrowUp3: h2d.Object<Dynamic> = this.arrowUp;
        if (var19 == null) {
            var19 = 0.0;
        }
        if (var62 == null) {
            var62 = 0.0;
        }
        var hSprite2: HSprite = new HSprite(Assets.ui, "selectArrowUp", 0, null);
        if (arrowUp3 != null) {
            arrowUp3.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(var62, Float);
        pivot3.centerFactorY = cast(var19, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        var zzSmooth1: Null<Bool> = null;
        if (zzSmooth1 != null) {
            hSprite2.smooth = zzSmooth1;
        }
        this.arrowUpOn = hSprite2;
        var arrowUp2: HSprite = this.arrowUp;
        arrowUp2.posChanged = true;
        arrowUp2.x = this.selection.width / 2.0;
        this.arrowUpOn.alpha = 0.0;
        var var85: Null<Float> = 0.5;
        var var28: Null<Float> = 0.0;
        var selection3: h2d.TileGroup.ScaleGrid = this.selection;
        if (var28 == null) {
            var28 = 0.0;
        }
        if (var85 == null) {
            var85 = 0.0;
        }
        var hSprite3: HSprite = new HSprite(Assets.ui, "selectArrowDownOff", 0, null);
        if (selection3 != null) {
            selection3.addChild(hSprite3);
        }
        var pivot4: SpritePivot = hSprite3.pivot;
        pivot4.centerFactorX = cast(var85, Float);
        pivot4.centerFactorY = cast(var28, Float);
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        var zzSmooth2: Null<Bool> = null;
        if (zzSmooth2 != null) {
            hSprite3.smooth = zzSmooth2;
        }
        this.arrowDown = hSprite3;
        var var102: Null<Float> = 0.5;
        var var32: Null<Float> = 0.0;
        var arrowDown3: h2d.Object<Dynamic> = this.arrowDown;
        if (var32 == null) {
            var32 = 0.0;
        }
        if (var102 == null) {
            var102 = 0.0;
        }
        var hSprite4: HSprite = new HSprite(Assets.ui, "selectArrowDown", 0, null);
        if (arrowDown3 != null) {
            arrowDown3.addChild(hSprite4);
        }
        var pivot5: SpritePivot = hSprite4.pivot;
        pivot5.centerFactorX = cast(var102, Float);
        pivot5.centerFactorY = cast(var32, Float);
        pivot5.usingFactor = true;
        pivot5.isUndefined = false;
        var zzSmooth3: Null<Bool> = null;
        if (zzSmooth3 != null) {
            hSprite4.smooth = zzSmooth3;
        }
        this.arrowDownOn = hSprite4;
        var arrowDown2: HSprite = this.arrowDown;
        arrowDown2.posChanged = true;
        arrowDown2.x = this.selection.width / 2.0;
        var arrowDown4: HSprite = this.arrowDown;
        arrowDown4.posChanged = true;
        arrowDown4.y = this.selection.height / 2.0;
        this.arrowDownOn.alpha = 0.0;
        this.fInfo = new h2d.Flow(null);
        this.fInfo.set_minWidth(this.fInfo.set_maxWidth(this.fTier.maxWidth));
        this.fInfo.set_minHeight(this.fInfo.set_maxHeight(this.get_infoHei()));
        this.fInfo.set_horizontalAlign(this.fInfo.set_verticalAlign(h2d.FlowAlign.Middle));
        this.fInfo.set_horizontalSpacing(Std.int(this.get_pixelScale() * 20.0));
        this.fb.addChild(this.fInfo);
        this.infoTotalText = Assets.makeText(Lang.t.untranslated(""), null, true, null);
        this.infoTotalText.set_textColor(cast(Text.COLORS.get("ST"), Int));
        this.infoTotalText.set_textAlign(h2d.Align.MultilineCenter);
        this.fInfo.addChild(this.infoTotalText);
        this.infoRecommendedText = Assets.makeText(Lang.t.untranslated(""), null, true, null);
        this.infoRecommendedText.set_textColor(cast(Text.COLORS.get("ST"), Int));
        this.infoRecommendedText.set_textAlign(h2d.Align.MultilineCenter);
        this.fInfo.addChild(this.infoRecommendedText);
        super.firstOnResize();
        this.curTotalScrolls = this.chosenBrut + this.chosenTact + this.chosenSurv;
        this.updateArrowsVisuals();
    }

    public override function onResize(): Void {
        super.onResize();
        this.fInfo.reflow();
    }

    public function updateTexts(): Void {
        this.infoTotalText.set_text(GetText.inlineL113(Lang.t, "U34_SCROLLS_TOTAL : ::v::", { _v: this.curTotalScrolls }));
        this.infoRecommendedText.set_text(GetText.inlineL113(Lang.t, "U34_SCROLLS_RECOMMENDED : ::v::", { _v: this.recommendedTotalScrolls }));
    }

    public override function addTier(wid: Int, hei: Int, ii: tool.InventItem, mainTier: String): Void {
        var tierInfo: Pkg_ui_TierSelectFree_TierInfoFree = new Pkg_ui_TierSelectFree_TierInfoFree(this.fTier, this.hero, wid, hei, ii, mainTier, this);
        tierInfo.inter.onMove = (this_) -> {
        var curTierId2: Int = this.curTierId;
        if (curTierId2 != this.tiers.indexOf(tierInfo, null)) {
            var indexOf2: Int = this.tiers.indexOf(tierInfo, null);
            this.select(indexOf2);
        }
        return;
    };
        tierInfo.inter.onClick = function(e: hxd.Event) {
        if (!this.closing) {
            this.validate();
        }
    };
        this.tiers.push(tierInfo);
        tierInfo.setSelected(this.tw, this.curTierId == this.tiers.indexOf(tierInfo, null), true);
    }

    public override function select(id: Int, instant: Bool = false): Void {
        var var24: (Void -> Float);
        var var26: ((Float) -> Void);
        var var67: (Void -> Float);
        var var69: ((Float) -> Void);
        var var89: (Void -> Float);
        var var91: ((Float) -> Void);
        super.select(id, instant);
        if (instant) {
            var arrowUp2: HSprite = this.arrowUp;
            arrowUp2.posChanged = true;
            arrowUp2.x = this.selection.width / 2.0;
            var arrowDown2: HSprite = this.arrowDown;
            arrowDown2.posChanged = true;
            arrowDown2.x = this.selection.width / 2.0;
            var arrowDown3: HSprite = this.arrowDown;
            arrowDown3.posChanged = true;
            arrowDown3.y = this.selection.height;
        } else {
            var tw2: Tweenie = this.tw;
            var var48: Float = this.selection.width / 2.0;
            var v02: Null<Float> = (cast Data.gui.byId.get("ts_speedCursor") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v02 == null) {
                throw "Castle - GUI : there is no float value for " + "ts_speedCursor";
            }
            var var23: (Void -> Dynamic) = () -> this.arrowUp.x;
            if (var23 == null) {
                var24 = null;
            } else {
                var24 = () -> cast(var23(), Float);
            }
            var var25: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0ArrowUp: HSprite = this.arrowUp;
        arg0ArrowUp.posChanged = true;
        arg0ArrowUp.x = cast(_setV, Float);
    };
            var26 = var25;
            var _tween: Tween = tw2.create_(var24, var26, null, var48, TType.TEaseOut, cast(v02, Float) * 1000.0);
            var tw3: Tweenie = this.tw;
            var var56: Float = this.selection.width / 2.0;
            var v03: Null<Float> = (cast Data.gui.byId.get("ts_speedCursor") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v03 == null) {
                throw "Castle - GUI : there is no float value for " + "ts_speedCursor";
            }
            var var66: (Void -> Dynamic) = () -> this.arrowDown.x;
            if (var66 == null) {
                var67 = null;
            } else {
                var67 = () -> cast(var66(), Float);
            }
            var var68: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0ArrowDown: HSprite = this.arrowDown;
        arg0ArrowDown.posChanged = true;
        arg0ArrowDown.x = cast(_setV, Float);
    };
            var69 = var68;
            _tween = tw3.create_(var67, var69, null, var56, TType.TEaseOut, cast(v03, Float) * 1000.0);
            var tw4: Tweenie = this.tw;
            var selectionHeight: Int = this.selection.height;
            var v04: Null<Float> = (cast Data.gui.byId.get("ts_speedCursor") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v04 == null) {
                throw "Castle - GUI : there is no float value for " + "ts_speedCursor";
            }
            var var88: (Void -> Dynamic) = () -> this.arrowDown.y;
            if (var88 == null) {
                var89 = null;
            } else {
                var89 = () -> cast(var88(), Float);
            }
            var var90: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0ArrowDown: HSprite = this.arrowDown;
        arg0ArrowDown.posChanged = true;
        arg0ArrowDown.y = cast(_setV, Float);
    };
            var91 = var90;
            var var94: TType = TType.TEaseOut;
            _tween = tw4.create_(var89, var91, null, selectionHeight, var94, cast(v04, Float) * 1000.0);
        }
        this.updateArrowsVisuals();
    }

    public function scrollIncreaseFeedback(delta: Int): Void {
        var var47: (Void -> Float);
        var var26: ((Float) -> Void);
        var var55: (Void -> Float);
        var var57: ((Float) -> Void);
        var offset: Int = Std.int(this.get_pixelScale() * 8.0) * -delta;
        var v02: Null<Float> = (cast Data.gui.byId.get("ts_speedCursor") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + "ts_speedCursor";
        }
        var movementTime: Float = cast(v02, Float);
        var curSelectionY: Float = this.selection.y;
        var selection2: h2d.TileGroup.ScaleGrid = this.selection;
        selection2.posChanged = true;
        selection2.y += offset;
        var tw2: Tweenie = this.tw;
        var var24: (Void -> Dynamic) = () -> this.selection.y;
        if (var24 == null) {
            var47 = null;
        } else {
            var47 = () -> cast(var24(), Float);
        }
        var var25: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0Selection: h2d.TileGroup.ScaleGrid = this.selection;
        arg0Selection.posChanged = true;
        arg0Selection.y = cast(_setV, Float);
    };
        var26 = var25;
        var _tween: Tween = tw2.create_(var47, var26, null, curSelectionY, TType.TEaseOut, movementTime * 1000.0);
        var arrowToChange: HSprite = this.arrowUpOn;
        if (delta < 0) {
            arrowToChange = this.arrowDownOn;
        }
        arrowToChange.alpha = 1.0;
        this.selectionAlphaOverride = cast 1;
        var tw3: Tweenie = this.tw;
        var var54: (Void -> Dynamic) = () -> arrowToChange.alpha;
        if (var54 == null) {
            var55 = null;
        } else {
            var55 = () -> cast(var54(), Float);
        }
        var var56: ((Dynamic) -> Void) = (_setV) -> arrowToChange.alpha = cast(_setV, Float);
        var57 = var56;
        _tween = tw3.create_(var55, var57, null, 0.0, TType.TEaseIn, movementTime * 1.5 * 1000.0);
        _tween.onEnd = function() {
        this.selectionAlphaOverride = null;
        this.selectionBlinkTime = 0.0;
    };
        Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound) : hxd.res.Sound), 0.5);
    }

    public function updateArrowsVisuals(): Void {
        this.arrowUp.set_visible(this.canIncreaseChosenTier(1, this.tiers[this.curTierId].tier));
        this.arrowDown.set_visible(this.canIncreaseChosenTier(-1, this.tiers[this.curTierId].tier));
    }

    public override function update(): Void {
        var parent2: tool.Controller;
        var var70: Int;
        var var78: Bool;
        var var82: Int;
        var var18: Bool;
        var var94: Int;
        var var20: Bool;
        var var104: Bool;
        var var124: Bool;
        var cd2: Cooldown;
        var var142: Float;
        var var31: CdInst;
        var var163: CdInst;
        var cd3: Cooldown;
        var var188: Float;
        var var191: CdInst;
        var var212: CdInst;
        var parent3: tool.Controller;
        var var268: Int;
        var var278: Bool;
        var var282: Int;
        var var291: Bool;
        var var295: Int;
        var var37: Bool;
        var var305: Bool;
        var var325: Bool;
        var cd4: Cooldown;
        var var353: Float;
        var var356: CdInst;
        var var377: CdInst;
        var cd5: Cooldown;
        var var403: Float;
        var var406: CdInst;
        var var427: CdInst;
        var parent4: tool.Controller;
        var var483: Int;
        var var493: Bool;
        var var497: Int;
        var var506: Bool;
        var var510: Int;
        var var39: Bool;
        var var520: Bool;
        super.update();
        if (this.controller != null) {
            var controller4: tool.Controller.ControllerAccess = this.controller;
            if (!controller4.manualLock && !controller4.parent.isLocked && (controller4.parent.exclusiveId == null || controller4.parent.exclusiveId == controller4.id) && !(Sys.time() < controller4.parent.suspendTimer)) {
                parent2 = controller4.parent;
                if (!parent2.padIsDown(parent2.get_bindings().padA[10]) && !parent2.padIsDown(parent2.get_bindings().padB[10]) && !parent2.padIsDown(parent2.get_bindings().padC[10])) {
                    var70 = parent2.get_bindings().primary[10];
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var70 >= 0) {
                        var78 = hxd.Key.isDown(var70);
                    } else {
                        var78 = false;
                    }
                    if (!var78) {
                        var82 = parent2.get_bindings().secondary[10];
                        if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var82 >= 0) {
                            var18 = hxd.Key.isDown(var82);
                        } else {
                            var18 = false;
                        }
                    } else {
                        var18 = true;
                    }
                    if (!var18) {
                        var94 = parent2.get_bindings().third[10];
                        if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var94 >= 0) {
                            var20 = hxd.Key.isDown(var94);
                        } else {
                            var20 = false;
                        }
                        var104 = var20;
                    } else {
                        var104 = true;
                    }
                } else {
                    var104 = true;
                }
                var124 = var104 || parent2.padIsDown(parent2.defaultInputsForDir(10)[0]) || parent2.padIsDown(parent2.defaultInputsForDir(10)[1]);
            } else {
                var124 = false;
            }
            if (var124 && !this.cd.fastCheck.exists(54525952)) {
                this.increaseChosenTier(1, this.tiers[this.curTierId].tier);
                cd2 = this.cd;
                var142 = Math.ffloor((this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * this.cd.baseFps * 1000.0) / 1000.0;
                var31 = cd2._getCdObject(54525952);
                if (var31 == null || !(var142 < var31.frames) || !false) {
                    if (var142 <= 0.0) {
                        if (var31 != null) {
                            cd2.cdList.remove(var31);
                            var31.frames = 0.0;
                            var31.cb = null;
                            cd2.fastCheck.remove(var31.k);
                        }
                    } else {
                        cd2.fastCheck.set(54525952, true);
                        if (var31 != null) {
                            var31.frames = var142;
                        } else {
                            cd2.cdList.push(new CdInst(54525952, var142));
                        }
                    }
                    var zzCb0: (Void -> Dynamic) = null;
                    if (zzCb0 != null) {
                        if (var142 <= 0.0) {
                            (zzCb0 : () -> Dynamic)();
                        } else {
                            var163 = cd2._getCdObject(54525952);
                            if (var163 == null) {
                                throw 'cannot bind onComplete(${54525952}): cooldown ${54525952} isn\'t running';
                            }
                            var163.cb = null;
                        }
                    }
                }
                cd3 = this.cd;
                var188 = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
                var191 = cd3._getCdObject(218103808);
                if (var191 == null || !(var188 < var191.frames) || !false) {
                    if (var188 <= 0.0) {
                        if (var191 != null) {
                            cd3.cdList.remove(var191);
                            var191.frames = 0.0;
                            var191.cb = null;
                            cd3.fastCheck.remove(var191.k);
                        }
                    } else {
                        cd3.fastCheck.set(218103808, true);
                        if (var191 != null) {
                            var191.frames = var188;
                        } else {
                            cd3.cdList.push(new CdInst(218103808, var188));
                        }
                    }
                    var zzCb1: (Void -> Dynamic) = null;
                    if (zzCb1 != null) {
                        if (var188 <= 0.0) {
                            (zzCb1 : () -> Dynamic)();
                        } else {
                            var212 = cd3._getCdObject(218103808);
                            if (var212 == null) {
                                throw 'cannot bind onComplete(${218103808}): cooldown ${218103808} isn\'t running';
                            }
                            var212.cb = null;
                        }
                    }
                }
            }
            var controller2: tool.Controller.ControllerAccess = this.controller;
            if (!controller2.manualLock && !controller2.parent.isLocked && (controller2.parent.exclusiveId == null || controller2.parent.exclusiveId == controller2.id) && !(Sys.time() < controller2.parent.suspendTimer)) {
                parent3 = controller2.parent;
                if (!parent3.padIsDown(parent3.get_bindings().padA[12]) && !parent3.padIsDown(parent3.get_bindings().padB[12]) && !parent3.padIsDown(parent3.get_bindings().padC[12])) {
                    var268 = parent3.get_bindings().primary[12];
                    if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var268 >= 0) {
                        var278 = hxd.Key.isDown(var268);
                    } else {
                        var278 = false;
                    }
                    if (!var278) {
                        var282 = parent3.get_bindings().secondary[12];
                        if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var282 >= 0) {
                            var291 = hxd.Key.isDown(var282);
                        } else {
                            var291 = false;
                        }
                    } else {
                        var291 = true;
                    }
                    if (!var291) {
                        var295 = parent3.get_bindings().third[12];
                        if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var295 >= 0) {
                            var37 = hxd.Key.isDown(var295);
                        } else {
                            var37 = false;
                        }
                        var305 = var37;
                    } else {
                        var305 = true;
                    }
                } else {
                    var305 = true;
                }
                var325 = var305 || parent3.padIsDown(parent3.defaultInputsForDir(12)[0]) || parent3.padIsDown(parent3.defaultInputsForDir(12)[1]);
            } else {
                var325 = false;
            }
            if (var325 && !this.cd.fastCheck.exists(54525952)) {
                this.increaseChosenTier(-1, this.tiers[this.curTierId].tier);
                cd4 = this.cd;
                var353 = Math.ffloor((this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * this.cd.baseFps * 1000.0) / 1000.0;
                var356 = cd4._getCdObject(54525952);
                if (var356 == null || !(var353 < var356.frames) || !false) {
                    if (var353 <= 0.0) {
                        if (var356 != null) {
                            cd4.cdList.remove(var356);
                            var356.frames = 0.0;
                            var356.cb = null;
                            cd4.fastCheck.remove(var356.k);
                        }
                    } else {
                        cd4.fastCheck.set(54525952, true);
                        if (var356 != null) {
                            var356.frames = var353;
                        } else {
                            cd4.cdList.push(new CdInst(54525952, var353));
                        }
                    }
                    var zzCb2: (Void -> Dynamic) = null;
                    if (zzCb2 != null) {
                        if (var353 <= 0.0) {
                            (zzCb2 : () -> Dynamic)();
                        } else {
                            var377 = cd4._getCdObject(54525952);
                            if (var377 == null) {
                                throw 'cannot bind onComplete(${54525952}): cooldown ${54525952} isn\'t running';
                            }
                            var377.cb = null;
                        }
                    }
                }
                cd5 = this.cd;
                var403 = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
                var406 = cd5._getCdObject(218103808);
                if (var406 == null || !(var403 < var406.frames) || !false) {
                    if (var403 <= 0.0) {
                        if (var406 != null) {
                            cd5.cdList.remove(var406);
                            var406.frames = 0.0;
                            var406.cb = null;
                            cd5.fastCheck.remove(var406.k);
                        }
                    } else {
                        cd5.fastCheck.set(218103808, true);
                        if (var406 != null) {
                            var406.frames = var403;
                        } else {
                            cd5.cdList.push(new CdInst(218103808, var403));
                        }
                    }
                    var zzCb3: (Void -> Dynamic) = null;
                    if (zzCb3 != null) {
                        if (var403 <= 0.0) {
                            (zzCb3 : () -> Dynamic)();
                        } else {
                            var427 = cd5._getCdObject(218103808);
                            if (var427 == null) {
                                throw 'cannot bind onComplete(${218103808}): cooldown ${218103808} isn\'t running';
                            }
                            var427.cb = null;
                        }
                    }
                }
            }
            var controller3: tool.Controller.ControllerAccess = this.controller;
            if (!controller3.manualLock && !controller3.parent.isLocked && (controller3.parent.exclusiveId == null || controller3.parent.exclusiveId == controller3.id) && !(Sys.time() < controller3.parent.suspendTimer)) {
                parent4 = controller3.parent;
                if (!parent4.padIsPressed(parent4.get_bindings().padA[16]) && !parent4.padIsPressed(parent4.get_bindings().padB[16]) && !parent4.padIsPressed(parent4.get_bindings().padC[16])) {
                    var483 = parent4.get_bindings().primary[16];
                    if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var483 >= 0) {
                        var493 = hxd.Key.isPressed(var483);
                    } else {
                        var493 = false;
                    }
                    if (!var493) {
                        var497 = parent4.get_bindings().secondary[16];
                        if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var497 >= 0) {
                            var506 = hxd.Key.isPressed(var497);
                        } else {
                            var506 = false;
                        }
                    } else {
                        var506 = true;
                    }
                    if (!var506) {
                        var510 = parent4.get_bindings().third[16];
                        if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var510 >= 0) {
                            var39 = hxd.Key.isPressed(var510);
                        } else {
                            var39 = false;
                        }
                        var520 = var39;
                    } else {
                        var520 = true;
                    }
                } else {
                    var520 = true;
                }
            } else {
                var520 = false;
            }
            if (var520) {
                this.cancel();
            }
        }
        this.hero.updateLifeBar();
    }

    public override function checkForFastCancel(): Void {
        var var61: Int;
        var var69: Bool;
        var var73: Int;
        var var18: Bool;
        var var85: Int;
        var var20: Bool;
        var var95: Bool;
        var var115: Bool;
        var parent3: tool.Controller;
        var var157: Int;
        var var167: Bool;
        var var171: Int;
        var var180: Bool;
        var var184: Int;
        var var22: Bool;
        var var194: Bool;
        var var214: Bool;
        var var217: Bool;
        var parent4: tool.Controller;
        var var260: Int;
        var var270: Bool;
        var var274: Int;
        var var284: Bool;
        var var288: Int;
        var var23: Bool;
        var var298: Bool;
        var var318: Bool;
        var var321: Bool;
        var parent5: tool.Controller;
        var var364: Int;
        var var374: Bool;
        var var378: Int;
        var var388: Bool;
        var var392: Int;
        var var24: Bool;
        var var402: Bool;
        var var422: Bool;
        var var425: Bool;
        var controller2: tool.Controller.ControllerAccess = this.controller;
        if (!controller2.manualLock && !controller2.parent.isLocked && (controller2.parent.exclusiveId == null || controller2.parent.exclusiveId == controller2.id) && !(Sys.time() < controller2.parent.suspendTimer)) {
            var parent2: tool.Controller = controller2.parent;
            if (!parent2.padIsDown(parent2.get_bindings().padA[13]) && !parent2.padIsDown(parent2.get_bindings().padB[13]) && !parent2.padIsDown(parent2.get_bindings().padC[13])) {
                var61 = parent2.get_bindings().primary[13];
                if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var61 >= 0) {
                    var69 = hxd.Key.isDown(var61);
                } else {
                    var69 = false;
                }
                if (!var69) {
                    var73 = parent2.get_bindings().secondary[13];
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var73 >= 0) {
                        var18 = hxd.Key.isDown(var73);
                    } else {
                        var18 = false;
                    }
                } else {
                    var18 = true;
                }
                if (!var18) {
                    var85 = parent2.get_bindings().third[13];
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var85 >= 0) {
                        var20 = hxd.Key.isDown(var85);
                    } else {
                        var20 = false;
                    }
                    var95 = var20;
                } else {
                    var95 = true;
                }
            } else {
                var95 = true;
            }
            var115 = var95 || parent2.padIsDown(parent2.defaultInputsForDir(13)[0]) || parent2.padIsDown(parent2.defaultInputsForDir(13)[1]);
        } else {
            var115 = false;
        }
        if (!var115) {
            var controller3: tool.Controller.ControllerAccess = this.controller;
            if (!controller3.manualLock && !controller3.parent.isLocked && (controller3.parent.exclusiveId == null || controller3.parent.exclusiveId == controller3.id) && !(Sys.time() < controller3.parent.suspendTimer)) {
                parent3 = controller3.parent;
                if (!parent3.padIsDown(parent3.get_bindings().padA[11]) && !parent3.padIsDown(parent3.get_bindings().padB[11]) && !parent3.padIsDown(parent3.get_bindings().padC[11])) {
                    var157 = parent3.get_bindings().primary[11];
                    if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var157 >= 0) {
                        var167 = hxd.Key.isDown(var157);
                    } else {
                        var167 = false;
                    }
                    if (!var167) {
                        var171 = parent3.get_bindings().secondary[11];
                        if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var171 >= 0) {
                            var180 = hxd.Key.isDown(var171);
                        } else {
                            var180 = false;
                        }
                    } else {
                        var180 = true;
                    }
                    if (!var180) {
                        var184 = parent3.get_bindings().third[11];
                        if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var184 >= 0) {
                            var22 = hxd.Key.isDown(var184);
                        } else {
                            var22 = false;
                        }
                        var194 = var22;
                    } else {
                        var194 = true;
                    }
                } else {
                    var194 = true;
                }
                var214 = var194 || parent3.padIsDown(parent3.defaultInputsForDir(11)[0]) || parent3.padIsDown(parent3.defaultInputsForDir(11)[1]);
            } else {
                var214 = false;
            }
            var217 = !var214;
        } else {
            var217 = false;
        }
        if (var217) {
            var controller4: tool.Controller.ControllerAccess = this.controller;
            if (!controller4.manualLock && !controller4.parent.isLocked && (controller4.parent.exclusiveId == null || controller4.parent.exclusiveId == controller4.id) && !(Sys.time() < controller4.parent.suspendTimer)) {
                parent4 = controller4.parent;
                if (!parent4.padIsDown(parent4.get_bindings().padA[10]) && !parent4.padIsDown(parent4.get_bindings().padB[10]) && !parent4.padIsDown(parent4.get_bindings().padC[10])) {
                    var260 = parent4.get_bindings().primary[10];
                    if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var260 >= 0) {
                        var270 = hxd.Key.isDown(var260);
                    } else {
                        var270 = false;
                    }
                    if (!var270) {
                        var274 = parent4.get_bindings().secondary[10];
                        if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var274 >= 0) {
                            var284 = hxd.Key.isDown(var274);
                        } else {
                            var284 = false;
                        }
                    } else {
                        var284 = true;
                    }
                    if (!var284) {
                        var288 = parent4.get_bindings().third[10];
                        if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var288 >= 0) {
                            var23 = hxd.Key.isDown(var288);
                        } else {
                            var23 = false;
                        }
                        var298 = var23;
                    } else {
                        var298 = true;
                    }
                } else {
                    var298 = true;
                }
                var318 = var298 || parent4.padIsDown(parent4.defaultInputsForDir(10)[0]) || parent4.padIsDown(parent4.defaultInputsForDir(10)[1]);
            } else {
                var318 = false;
            }
            var321 = !var318;
        } else {
            var321 = false;
        }
        if (var321) {
            var controller5: tool.Controller.ControllerAccess = this.controller;
            if (!controller5.manualLock && !controller5.parent.isLocked && (controller5.parent.exclusiveId == null || controller5.parent.exclusiveId == controller5.id) && !(Sys.time() < controller5.parent.suspendTimer)) {
                parent5 = controller5.parent;
                if (!parent5.padIsDown(parent5.get_bindings().padA[12]) && !parent5.padIsDown(parent5.get_bindings().padB[12]) && !parent5.padIsDown(parent5.get_bindings().padC[12])) {
                    var364 = parent5.get_bindings().primary[12];
                    if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var364 >= 0) {
                        var374 = hxd.Key.isDown(var364);
                    } else {
                        var374 = false;
                    }
                    if (!var374) {
                        var378 = parent5.get_bindings().secondary[12];
                        if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var378 >= 0) {
                            var388 = hxd.Key.isDown(var378);
                        } else {
                            var388 = false;
                        }
                    } else {
                        var388 = true;
                    }
                    if (!var388) {
                        var392 = parent5.get_bindings().third[12];
                        if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var392 >= 0) {
                            var24 = hxd.Key.isDown(var392);
                        } else {
                            var24 = false;
                        }
                        var402 = var24;
                    } else {
                        var402 = true;
                    }
                } else {
                    var402 = true;
                }
                var422 = var402 || parent5.padIsDown(parent5.defaultInputsForDir(12)[0]) || parent5.padIsDown(parent5.defaultInputsForDir(12)[1]);
            } else {
                var422 = false;
            }
            var425 = !var422;
        } else {
            var425 = false;
        }
        if (var425) {
            var cd2: Cooldown = this.cd;
            for (var28 in cd2.cdList) {
                if (var28.k == 218103808) {
                    cd2.cdList.remove(var28);
                    var28.frames = 0.0;
                    var28.cb = null;
                    cd2.fastCheck.remove(var28.k);
                    break;
                }
            }
        }
    }

    public function getChosenTier(tier: String): Int {
        switch (tier) {
            case "Survival":
                return this.chosenSurv;
            case "Tactic":
                return this.chosenTact;
            default:
                return this.chosenBrut;
        }
    }

    public function increaseChosenTier(delta: Int, tier: String): Void {
        this.curTotalScrolls = this.chosenBrut + this.chosenTact + this.chosenSurv;
        if (!this.canIncreaseChosenTier(delta, tier)) {
            return;
        }
        switch (tier) {
            case "Brutality":
                this.chosenBrut += delta;
                if (this.maxScrollsForOne < this.chosenBrut) {
                    this.chosenBrut = this.maxScrollsForOne;
                }
                if (this.chosenBrut < 1) {
                    this.chosenBrut = 1;
                }
            case "Survival":
                this.chosenSurv += delta;
                if (this.maxScrollsForOne < this.chosenSurv) {
                    this.chosenSurv = this.maxScrollsForOne;
                }
                if (this.chosenSurv < 1) {
                    this.chosenSurv = 1;
                }
            case "Tactic":
                this.chosenTact += delta;
                if (this.maxScrollsForOne < this.chosenTact) {
                    this.chosenTact = this.maxScrollsForOne;
                }
                if (this.chosenTact < 1) {
                    this.chosenTact = 1;
                }
        }
        for (tierInfo in this.tiers) {
            tierInfo.updateTexts();
        }
        this.curTotalScrolls = this.chosenBrut + this.chosenTact + this.chosenSurv;
        this.updateTexts();
        this.select(this.curTierId, true);
        this.scrollIncreaseFeedback(delta);
    }

    public function canIncreaseChosenTier(delta: Int, tier: String): Bool {
        if (cast(this.maxTotalScrolls, Int) < this.curTotalScrolls + delta || this.curTotalScrolls + delta < cast(this.minTotalScrolls, Int)) {
            return false;
        }
        var var9: TierInfo = this.tiers[this.curTierId];
        if (Std.downcast(var9, Pkg_ui_TierSelectFree_TierInfoFree).get_curTier() == this.maxScrollsForOne && delta > 0) {
            return false;
        }
        var var28: TierInfo = this.tiers[this.curTierId];
        if (Std.downcast(var28, Pkg_ui_TierSelectFree_TierInfoFree).get_curTier() == 1 && delta < 0) {
            return false;
        }
        return true;
    }

    public override function validate(): Void {
        var var32: (Void -> Float);
        var var34: ((Float) -> Void);
        var var82: (Void -> Float);
        var var84: ((Float) -> Void);
        var var89: Int;
        this.equipTier("BrutalityUp", this.chosenBrut);
        this.equipTier("TacticUp", this.chosenTact);
        this.equipTier("SurvivalUp", this.chosenSurv);
        var k: String = "SurvivalUp";
        var i: tool.InventItem = tool.InventItem.fromItem(k, null);
        HUD.ME.onItemPick(i, this.sourceEnt.get_globalSprX(), this.sourceEnt.get_globalSprY());
        k = "BrutalityUp";
        i = tool.InventItem.fromItem(k, null);
        HUD.ME.onItemPick(i, this.sourceEnt.get_globalSprX(), this.sourceEnt.get_globalSprY());
        k = "TacticUp";
        i = tool.InventItem.fromItem(k, null);
        HUD.ME.onItemPick(i, this.sourceEnt.get_globalSprX(), this.sourceEnt.get_globalSprY());
        pr.Game.ME.log.textBmp(GetText.inlineL113(Lang.t, "U34_SCROLLS_CHOSEN", null), 16762368, Icon.createItemIcon("AnyUp", null), null);
        Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/inter/pick_book.wav", hxd.res.Sound) : hxd.res.Sound), null);
        this.closing = true;
        if (pr.Game.ME != null) {
            pr.Game.ME.hud.hideBuffs();
            pr.Game.ME.resume();
        }
        var tw2: Tweenie = this.tw;
        var var31: (Void -> Dynamic) = () -> this.fControlLabel.alpha;
        if (var31 == null) {
            var32 = null;
        } else {
            var32 = () -> cast(var31(), Float);
        }
        var var33: ((Dynamic) -> Void) = (var1) -> this.fControlLabel.alpha = cast(var1, Float);
        var34 = var33;
        tw2.create_(var32, var34, null, 0.0, null, 100.0);
        var tw3: Tweenie = this.tw;
        var var81: (Void -> Dynamic) = () -> this.fb.y;
        if (var81 == null) {
            var82 = null;
        } else {
            var82 = () -> cast(var81(), Float);
        }
        var var83: ((Dynamic) -> Void) = function(var1: Dynamic) {
        var arg0Fb: FlowBox = this.fb;
        arg0Fb.posChanged = true;
        arg0Fb.y = cast(var1, Float);
    };
        var84 = var83;
        var fbY: Float = this.fb.y;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var89 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var89 = hxd.Window.getInstance().get_height();
        }
        tw3.create_(var82, var84, null, fbY - var89, TType.TBurnIn, 150.0).onEnd = () -> this.destroyed = true;
        if (this.controller != null) {
            this.controller.dispose();
        }
        this.controller = null;
    }

    public function cancel(): Void {
        var var23: (Void -> Float);
        var var25: ((Float) -> Void);
        var var46: (Void -> Float);
        var var48: ((Float) -> Void);
        var var52: Int;
        Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_back.wav", hxd.res.Sound) : hxd.res.Sound), null);
        this.hero.onEquipedItemsChange(true);
        this.closing = true;
        if (pr.Game.ME != null) {
            pr.Game.ME.hud.hideBuffs();
            pr.Game.ME.resume();
        }
        var tw2: Tweenie = this.tw;
        var var22: (Void -> Dynamic) = () -> this.fControlLabel.alpha;
        if (var22 == null) {
            var23 = null;
        } else {
            var23 = () -> cast(var22(), Float);
        }
        var var24: ((Dynamic) -> Void) = (var1) -> this.fControlLabel.alpha = cast(var1, Float);
        var25 = var24;
        tw2.create_(var23, var25, null, 0.0, null, 100.0);
        var tw3: Tweenie = this.tw;
        var var45: (Void -> Dynamic) = () -> this.fb.y;
        if (var45 == null) {
            var46 = null;
        } else {
            var46 = () -> cast(var45(), Float);
        }
        var var47: ((Dynamic) -> Void) = function(var1: Dynamic) {
        var arg0Fb: FlowBox = this.fb;
        arg0Fb.posChanged = true;
        arg0Fb.y = cast(var1, Float);
    };
        var48 = var47;
        var fbY: Float = this.fb.y;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var52 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var52 = hxd.Window.getInstance().get_height();
        }
        tw3.create_(var46, var48, null, fbY - var52, TType.TBurnIn, 150.0).onEnd = () -> this.destroyed = true;
        if (this.controller != null) {
            this.controller.dispose();
        }
        this.controller = null;
    }

    public function equipTier(itemKind: String, count: Int): Void {
        var equippedCount: Int = this.hero.inventory.countItemKind(itemKind) + 1;
        if (count == equippedCount) {
            return;
        }
        var delta: Int = count - equippedCount;
        var remove: Bool = delta < 0;
        var i: Int = 0;
        var var16: Int = (delta < 0 ? -delta : delta);
        while (i < var16) {
            i++;
            if (remove) {
                this.hero.inventory.removeOne(itemKind);
            } else {
                var ii: tool.InventItem = tool.InventItem.fromItem(itemKind, null);
                this.hero.inventory.add(ii);
            }
        }
        this.hero.computeTiers();
    }
}
