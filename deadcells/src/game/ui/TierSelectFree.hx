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
import libs.misc.Tweenie.TType;
import libs.misc.Tweenie.Tween;
import ui.ControlLabel;
import ui.FlowBox;
import ui.TierSelectFree.TierInfoFree as Pkg_ui_TierSelectFree_TierInfoFree;
import ui.icon.Icon;
import libs.Cooldown;
import libs.Cooldown.CdInst;

class TierInfoFree extends TierInfo {
    public var tierSelectFree: Pkg_libs_Cooldown_TierSelectFree;
    public var statCountText: Text;

    public function new(parent: h2d.Flow, hero: en.Hero, wid: Int, hei: Int, ii: tool.InventItem, mainTier: String, tierSelectFree: Pkg_libs_Cooldown_TierSelectFree) {
        this.tierSelectFree = tierSelectFree;
        this.brutIncrease = this.tactIncrease = this.survIncrease = 0;
        super(parent, hero, wid, hei, ii, mainTier);
        this.statCountText = new Text(this.fName, false, true);
        this.statCountText.set_text(Lang.t.untranslated("00"));
        var paddingLeft: Int = Std.int(super.get_pixelScale() * 10.0);
        this.fName.getProperties(this.statCountText).paddingLeft = paddingLeft;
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
        var calculateScale: ((Int) -> Void) = function(totalScale2: Int): Void {
            var value: Float = 100.0 * (Math.pow(scaleFactor, totalScale2 - 1) - 1.0);
            var n: Int = Std.int((value > 0.0 ? value + 0.5 : (value < 0.0 ? value - 0.5 : 0.0)));
            totalScale[0] = n;
            var heroInventory: tool.Inventory = this.hero.inventory;
            var brutTier: Int = this.get_brutTier();
            var tactTier: Int = this.get_tactTier();
            var survTier: Int = this.get_survTier();
            var scaleHeroLifeToTier: Int = Const.scaleHeroLifeToTier(cast 100, heroInventory, brutTier, tactTier, survTier);
            scaledLife[0] = scaleHeroLifeToTier;
        };
        var tier: String = this.tier;
        switch (tier) {
            case "Brutality":
                calculateScale(this.get_brutTier());
                this.mainInfo.set_text(Lang.t.get("U34_FREE_TIER_SELECT_DMG +::prct::% dmg {BRUTALITY@BR}", { _prct: totalScale[0] }));
            case "Survival":
                calculateScale(this.get_survTier());
                this.mainInfo.set_text(Lang.t.get("U34_FREE_TIER_SELECT_DMG +::prct::% dmg {SURVIVAL@SU}", { _prct: totalScale[0] }));
            case "Tactic":
                calculateScale(this.get_tactTier());
                this.mainInfo.set_text(Lang.t.get("U34_FREE_TIER_SELECT_DMG +::prct::% dmg {TACTIC@TA}", { _prct: totalScale[0] }));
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
        var nativeArray: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }> = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(2);
        nativeArray[0] = cast { acts: [14], label: Lang.t.get("Valider", null), cond: (null : (Void -> Bool)) };
        nativeArray[1] = cast { acts: [16], label: Lang.t.get("Retour", null), cond: (null : (Void -> Bool)) };
        super.createControlLabel(cast hl.types.ArrayObj.alloc(nativeArray));
        this.updateTexts();
    }

    public override function get_tiersHei(): Int {
        return super.get_tiersHei() - this.get_infoHei();
    }

    public function get_infoHei(): Int {
        return Std.int(this.get_pixelScale() * 24.0);
    }

    public override function firstOnResize(): Void {
    var zzSmooth0: Null<Bool> = null;
    var centerFactorX: Null<Float> = 0.5;
    var centerFactorY: Null<Float> = 1.0;
    var selection2: h2d.ScaleGrid = this.selection;
    if (centerFactorY == null) {
        centerFactorY = 0.0;
    }
    if (centerFactorX == null) {
        centerFactorX = 0.0;
    }
    var hSprite: HSprite = new HSprite(Assets.ui, "selectArrowUpOff", 0, null);
    if (selection2 != null) {
        selection2.addChild(hSprite);
    }
    var pivot2: SpritePivot = hSprite.pivot;
    pivot2.centerFactorX = cast(centerFactorX, Float);
    pivot2.centerFactorY = cast(centerFactorY, Float);
    pivot2.usingFactor = true;
    pivot2.isUndefined = false;
    if (zzSmooth0 != null) {
        hSprite.smooth = zzSmooth0;
    }
    this.arrowUp = hSprite;
    var zzSmooth1: Null<Bool> = null;
    var centerFactorX2: Null<Float> = 0.5;
    var centerFactorY2: Null<Float> = 1.0;
    var arrowUp3: h2d.Object = this.arrowUp;
    if (centerFactorY2 == null) {
        centerFactorY2 = 0.0;
    }
    if (centerFactorX2 == null) {
        centerFactorX2 = 0.0;
    }
    var hSprite2: HSprite = new HSprite(Assets.ui, "selectArrowUp", 0, null);
    if (arrowUp3 != null) {
        arrowUp3.addChild(hSprite2);
    }
    var pivot3: SpritePivot = hSprite2.pivot;
    pivot3.centerFactorX = cast(centerFactorX2, Float);
    pivot3.centerFactorY = cast(centerFactorY2, Float);
    pivot3.usingFactor = true;
    pivot3.isUndefined = false;
    if (zzSmooth1 != null) {
        hSprite2.smooth = zzSmooth1;
    }
    this.arrowUpOn = hSprite2;
    var arrowUp2: HSprite = this.arrowUp;
    arrowUp2.x = this.selection.width / 2.0;
    this.arrowUpOn.alpha = 0.0;
    var zzSmooth2: Null<Bool> = null;
    var centerFactorX3: Null<Float> = 0.5;
    var centerFactorY3: Null<Float> = 0.0;
    var selection3: h2d.ScaleGrid = this.selection;
    if (centerFactorY3 == null) {
        centerFactorY3 = 0.0;
    }
    if (centerFactorX3 == null) {
        centerFactorX3 = 0.0;
    }
    var hSprite3: HSprite = new HSprite(Assets.ui, "selectArrowDownOff", 0, null);
    if (selection3 != null) {
        selection3.addChild(hSprite3);
    }
    var pivot4: SpritePivot = hSprite3.pivot;
    pivot4.centerFactorX = cast(centerFactorX3, Float);
    pivot4.centerFactorY = cast(centerFactorY3, Float);
    pivot4.usingFactor = true;
    pivot4.isUndefined = false;
    if (zzSmooth2 != null) {
        hSprite3.smooth = zzSmooth2;
    }
    this.arrowDown = hSprite3;
    var zzSmooth3: Null<Bool> = null;
    var centerFactorX4: Null<Float> = 0.5;
    var centerFactorY4: Null<Float> = 0.0;
    var arrowDown3: h2d.Object = this.arrowDown;
    if (centerFactorY4 == null) {
        centerFactorY4 = 0.0;
    }
    if (centerFactorX4 == null) {
        centerFactorX4 = 0.0;
    }
    var hSprite4: HSprite = new HSprite(Assets.ui, "selectArrowDown", 0, null);
    if (arrowDown3 != null) {
        arrowDown3.addChild(hSprite4);
    }
    var pivot5: SpritePivot = hSprite4.pivot;
    pivot5.centerFactorX = cast(centerFactorX4, Float);
    pivot5.centerFactorY = cast(centerFactorY4, Float);
    pivot5.usingFactor = true;
    pivot5.isUndefined = false;
    if (zzSmooth3 != null) {
        hSprite4.smooth = zzSmooth3;
    }
    this.arrowDownOn = hSprite4;
    var arrowDown2: HSprite = this.arrowDown;
    arrowDown2.x = this.selection.width / 2.0;
    var arrowDown4: HSprite = this.arrowDown;
    arrowDown4.y = this.selection.height / 2.0;
    this.arrowDownOn.alpha = 0.0;
    this.fInfo = new h2d.Flow(null);
    this.fInfo.set_minWidth(this.fInfo.set_maxWidth(this.fTier.maxWidth));
    this.fInfo.set_minHeight(this.fInfo.set_maxHeight(this.get_infoHei()));
    this.fInfo.set_horizontalAlign(this.fInfo.set_verticalAlign(h2d.Flow.FlowAlign.Middle));
    this.fInfo.set_horizontalSpacing(Std.int(this.get_pixelScale() * 20.0));
    this.fb.addChild(this.fInfo);
    this.infoTotalText = Assets.makeText(Lang.t.untranslated(""), null, true, null);
    this.infoTotalText.set_textColor(cast(Text.COLORS.get("ST"), Int));
    this.infoTotalText.set_textAlign(h2d.Text.Align.MultilineCenter);
    this.fInfo.addChild(this.infoTotalText);
    this.infoRecommendedText = Assets.makeText(Lang.t.untranslated(""), null, true, null);
    this.infoRecommendedText.set_textColor(cast(Text.COLORS.get("ST"), Int));
    this.infoRecommendedText.set_textAlign(h2d.Text.Align.MultilineCenter);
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
        var curTierId: Int = this.curTierId;
        if (curTierId != this.tiers.indexOf(tierInfo, null)) {
            var indexOf: Int = this.tiers.indexOf(tierInfo, null);
            this.select(indexOf);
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
        var layoutKey: String;
        super.select(id, instant);
        if (instant) {
            var arrowUp: HSprite = this.arrowUp;
            arrowUp.x = this.selection.width / 2.0;
            var arrowDown2: HSprite = this.arrowDown;
            arrowDown2.x = this.selection.width / 2.0;
            var arrowDown3: HSprite = this.arrowDown;
            arrowDown3.y = this.selection.height;
        } else {
            var tw2: Tweenie = this.tw;
            var value: Float = this.selection.width / 2.0;
            layoutKey = "ts_speedCursor";
            var v02: Null<Float> = (cast Data.gui.byId.get(layoutKey) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v02 == null) {
                throw "Castle - GUI : there is no float value for " + layoutKey;
            }

            var _tween: Tween = tw2.create_(function(): Dynamic { return this.arrowUp.x; }, function(_setV: Dynamic) {
        var arg0ArrowUp: HSprite = this.arrowUp;
        arg0ArrowUp.x = cast(_setV, Float);
    }, null, value, TType.TEaseOut, cast(v02, Float) * 1000.0);
            var tw3: Tweenie = this.tw;
            var value2: Float = this.selection.width / 2.0;
            layoutKey = "ts_speedCursor";
            var v03: Null<Float> = (cast Data.gui.byId.get(layoutKey) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v03 == null) {
                throw "Castle - GUI : there is no float value for " + layoutKey;
            }

            _tween = tw3.create_(function(): Dynamic { return this.arrowDown.x; }, function(_setV: Dynamic) {
        var arg0ArrowDown: HSprite = this.arrowDown;
        arg0ArrowDown.x = cast(_setV, Float);
    }, null, value2, TType.TEaseOut, cast(v03, Float) * 1000.0);
            var tw4: Tweenie = this.tw;
            var selectionHeight: Int = this.selection.height;
            layoutKey = "ts_speedCursor";
            var v04: Null<Float> = (cast Data.gui.byId.get(layoutKey) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v04 == null) {
                throw "Castle - GUI : there is no float value for " + layoutKey;
            }

            var tEaseOut: TType = TType.TEaseOut;
            _tween = tw4.create_(function(): Dynamic { return this.arrowDown.y; }, function(_setV: Dynamic) {
        var arg0ArrowDown: HSprite = this.arrowDown;
        arg0ArrowDown.y = cast(_setV, Float);
    }, null, selectionHeight, tEaseOut, cast(v04, Float) * 1000.0);
        }
        this.updateArrowsVisuals();
    }

    public function scrollIncreaseFeedback(delta: Int): Void {
        var offset: Int = Std.int(this.get_pixelScale() * 8.0) * -delta;
        var v02: Null<Float> = (cast Data.gui.byId.get("ts_speedCursor") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + "ts_speedCursor";
        }
        var movementTime: Float = cast(v02, Float);
        var curSelectionY: Float = this.selection.y;
        var selection: h2d.ScaleGrid = this.selection;
        selection.y += offset;
        var tw2: Tweenie = this.tw;

        var _tween: Tween = tw2.create_(function(): Dynamic { return this.selection.y; }, function(_setV: Dynamic) {
        var arg0Selection: h2d.ScaleGrid = this.selection;
        arg0Selection.y = cast(_setV, Float);
    }, null, curSelectionY, TType.TEaseOut, movementTime * 1000.0);
        var arrowToChange: HSprite = this.arrowUpOn;
        if (delta < 0) {
            arrowToChange = this.arrowDownOn;
        }
        arrowToChange.alpha = 1.0;
        this.selectionAlphaOverride = cast 1;
        var tw3: Tweenie = this.tw;

        _tween = tw3.create_(function(): Dynamic { return arrowToChange.alpha; }, function(_setV: Dynamic): Void { arrowToChange.alpha = cast(_setV, Float); }, null, 0.0, TType.TEaseIn, movementTime * 1.5 * 1000.0);
        _tween.onEnd = function() {
        this.selectionAlphaOverride = null;
        this.selectionBlinkTime = 0.0;
    };
        Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5);
    }

    public function updateArrowsVisuals(): Void {
        this.arrowUp.set_visible(this.canIncreaseChosenTier(1, this.tiers[this.curTierId].tier));
        this.arrowDown.set_visible(this.canIncreaseChosenTier(-1, this.tiers[this.curTierId].tier));
    }

    public override function update(): Void {
        super.update();
        if (this.controller != null) {
            var controller4: tool.Controller.ControllerAccess = this.controller;
            var isDownDir: Bool = controller4.isDownDir(10);
            if (isDownDir && !this.cd.fastCheck.exists(54525952)) {
                this.increaseChosenTier(1, this.tiers[this.curTierId].tier);
                var cdRecv1 = this.cd;
                var cdFps1 = this.cd;
                cdRecv1._setF(54525952, (this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * cdFps1.baseFps, true, null);
                this.cd._setF(218103808, 0.3 * this.cd.baseFps, true, null);
            }
            var controller2: tool.Controller.ControllerAccess = this.controller;
            var isDownDir2: Bool = controller2.isDownDir(12);
            if (isDownDir2 && !this.cd.fastCheck.exists(54525952)) {
                this.increaseChosenTier(-1, this.tiers[this.curTierId].tier);
                var cdRecv2 = this.cd;
                var cdFps2 = this.cd;
                cdRecv2._setF(54525952, (this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * cdFps2.baseFps, true, null);
                this.cd._setF(218103808, 0.3 * this.cd.baseFps, true, null);
            }
            var controller3: tool.Controller.ControllerAccess = this.controller;
            var isPressed: Bool = controller3.isPressed(16);
            if (isPressed) {
                this.cancel();
            }
        }
        this.hero.updateLifeBar();
    }

    public override function checkForFastCancel(): Void {
        var flag: Bool;
        var flag2: Bool;
        var flag3: Bool;
        var flag4: Bool;
        var isDownDir: Bool;
        var flag5: Bool;
        var flag6: Bool;
        var flag7: Bool;
        var isDownDir2: Bool;
        var flag8: Bool;
        var flag9: Bool;
        var flag10: Bool;
        var isDownDir3: Bool;
        var flag11: Bool;
        var controller2: tool.Controller.ControllerAccess = this.controller;
        var isDownDir4: Bool = controller2.isDownDir(13);
        if (!isDownDir4) {
            var controller3: tool.Controller.ControllerAccess = this.controller;
            var rtInputAction2781: Int = 11;
            isDownDir = controller3.isDownDir(11);
            flag5 = !isDownDir;
        } else {
            flag5 = false;
        }
        if (flag5) {
            var controller4: tool.Controller.ControllerAccess = this.controller;
            var rtInputAction5004: Int = 10;
            isDownDir2 = controller4.isDownDir(10);
            flag8 = !isDownDir2;
        } else {
            flag8 = false;
        }
        if (flag8) {
            var controller5: tool.Controller.ControllerAccess = this.controller;
            var rtInputAction7227: Int = 12;
            isDownDir3 = controller5.isDownDir(12);
            flag11 = !isDownDir3;
        } else {
            flag11 = false;
        }
        if (flag11) {
            var cd2: Cooldown = this.cd;
            for (item in cd2.cdList) {
                if (item.k == 218103808) {
                    cd2.cdList.remove(item);
                    item.frames = 0.0;
                    item.cb = null;
                    cd2.fastCheck.remove(item.k);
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
        var tier2: TierInfo = this.tiers[this.curTierId];
        if (Std.downcast(tier2, Pkg_ui_TierSelectFree_TierInfoFree).get_curTier() == this.maxScrollsForOne && delta > 0) {
            return false;
        }
        var tier3: TierInfo = this.tiers[this.curTierId];
        if (Std.downcast(tier3, Pkg_ui_TierSelectFree_TierInfoFree).get_curTier() == 1 && delta < 0) {
            return false;
        }
        return true;
    }

    public override function validate(): Void {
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
        Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/inter/pick_book.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
        this.closing = true;
        if (pr.Game.ME != null) {
            pr.Game.ME.hud.hideBuffs();
            pr.Game.ME.resume();
        }
        var ts: ui.TierSelect = this;
        var tween: libs.misc.Tween = this.tw.create_(function(): Dynamic { return ts.fControlLabel.alpha; }, function(_setV: Dynamic): Void { ts.fControlLabel.alpha = cast(_setV, Float); }, null, 0.0, null, 100.0);
        var tween2: libs.misc.Tween = this.tw.create_(function(): Dynamic { return ts.fb.y; }, function(_setV: Dynamic): Void { var fb2: FlowBox = ts.fb; fb2.y = cast(_setV, Float); }, null, this.fb.y - (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height()), TType.TBurnIn, 150.0);
        tween2.onEnd = function(): Void { ts.destroyed = true; };
        if (this.controller != null) {
            this.controller.dispose();
        }
        this.controller = null;
    }

    public function cancel(): Void {
        Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_back.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
        this.hero.onEquipedItemsChange(true);
        this.closing = true;
        if (pr.Game.ME != null) {
            pr.Game.ME.hud.hideBuffs();
            pr.Game.ME.resume();
        }
        var ts: ui.TierSelect = this;
        var tween: libs.misc.Tween = this.tw.create_(function(): Dynamic { return ts.fControlLabel.alpha; }, function(_setV: Dynamic): Void { ts.fControlLabel.alpha = cast(_setV, Float); }, null, 0.0, null, 100.0);
        var tween2: libs.misc.Tween = this.tw.create_(function(): Dynamic { return ts.fb.y; }, function(_setV: Dynamic): Void {
            var fb2: ui.FlowBox = ts.fb;
            fb2.y = cast(_setV, Float);
        }, null, this.fb.y - (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height()), TType.TBurnIn, 150.0);
        tween2.onEnd = function(): Void { ts.destroyed = true; };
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
        var delta2: Int = (delta < 0 ? -delta : delta);
        while (i < delta2) {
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
