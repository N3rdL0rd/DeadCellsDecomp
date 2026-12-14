// This file has been completely decompiled.
package ui;

import level.ItemGen;
import libs.Cooldown;
import libs.Cooldown.CdInst;
import ui.HUD;
import libs.Delayer;
import libs.Process as Pkg_libs_Process;
import libs.Rand;
import libs.data.GetText;
import libs.data.GetText.LocaleString;
import libs.heaps.HParticle;
import libs.heaps.HParticle.ParticlePool;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpritePivot;
import libs.misc.Cinematic;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import steam.Api;
import ui.Bar;
import ui.ControlLabel;
import ui.FlowBox;
import ui.Process;
import ui.RewardPopup;
import ui.Text;
import ui.UIBox;
import ui.hud.Skill;

enum __ClosureCtx_23716 {
    Ctx(arg0: Null<Int>, arg1: CollectorPanel);
}

enum __ClosureCtx_23726 {
    Ctx(arg0: Int, arg1: Int, arg2: CollectorPanel);
}

enum __ClosureCtx_23733 {
    Ctx(arg0: ListEntry, arg1: tool.ItemMetaManager.ItemProgress, arg2: Bool, arg3: Bar, arg4: h2d.Bitmap, arg5: CollectorPanel);
}

enum __ClosureCtx_23736 {
    Ctx(arg0: tool.ItemMetaManager.ItemProgress, arg1: CollectorPanel);
}

class CollectorPanel extends Process {
    public static var ME: CollectorPanel;

    public var collectorNpc: en.inter.npc.CollectorPanelNpc;
    public var mainFlow: FlowBox;
    public var mainFlowTween: Tween;
    public var title: Text;
    public var separator: HSprite;
    public var subFlow: h2d.Flow;
    public var leftFlow: h2d.Flow;
    public var rightFlow: h2d.Flow;
    public var controller: tool.Controller.ControllerAccess;
    public var cm: Cinematic;
    public var filterEntries: Bool;
    public var fxSb: h2d.SpriteBatch;
    public var fxPool: ParticlePool;
    public var metaList: MetaList;
    public var cellCount: CellCount;
    public var itemDesc: ItemDesc;
    public var toHighlight: Array<Int>;
    public var cpBaseX: Float;
    public var adds: Int;

    public function new(collectorNpc: en.inter.npc.CollectorPanelNpc) {
        var titleText: String;
        var var218: String;
        var var260: Int;
        var var92: (Void -> Float);
        var var94: ((Float) -> Void);
        var var272: Int;
        var i: Int;
        this.adds = 0;
        this.cpBaseX = Math.NaN;
        super(Main.ME);
        CollectorPanel.ME = this;
        this.collectorNpc = collectorNpc;
        pr.Game.ME.hero.revealBlueprints();
        super.createRootInLayers(Main.ME.root, Const.ROOT_DP_MENU);
        HUD.ME.hide(null);
        pr.Game.ME.modalPause(false);
        this.controller = Boot.ME.controller.createAccess("genericCollector", true);
        this.cm = new Cinematic(60);
        this.mainFlow = FlowBox.createBoxValidationWithBiomeParam(null, cast 8, cast 10);
        this.mainFlow.set_isVertical(true);
        this.mainFlow.set_horizontalAlign(h2d.FlowAlign.Middle);
        this.root.addChild(this.mainFlow);
        if (Std.is(collectorNpc, en.inter.npc.Collector)) {
            titleText = GetText.inlineL113(Lang.t, "LE COLLECTEUR", null);
        } else {
            if (Std.is(collectorNpc, en.inter.npc.CollectorShanoa)) {
                titleText = GetText.inlineL113(Lang.t, "DLCP_COLLECTOR_SHANOA_NAME", null);
            } else {
                titleText = GetText.inlineL113(Lang.t, "PAS LE COLLECTEUR", null);
            }
        }
        this.title = Assets.makeMedievalText(titleText, null, this.mainFlow, null);
        var mainFlow2: FlowBox = this.mainFlow;
        var hSprite: HSprite = new HSprite(Assets.ui, "walterWhite", 0, null);
        if (mainFlow2 != null) {
            mainFlow2.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = 0.0;
        pivot2.centerFactorY = 0.0;
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.separator = hSprite;
        var v02: Null<Float> = (cast Data.gui.byId.get("co_alphaLine") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + "co_alphaLine";
        }
        this.separator.alpha = cast(v02, Float);
        this.subFlow = new h2d.Flow(this.mainFlow);
        this.subFlow.set_isVertical(false);
        this.subFlow.set_verticalAlign(h2d.FlowAlign.Top);
        this.leftFlow = new h2d.Flow(this.subFlow);
        this.leftFlow.set_isVertical(true);
        this.leftFlow.set_verticalAlign(h2d.FlowAlign.Top);
        this.rightFlow = new h2d.Flow(this.subFlow);
        this.rightFlow.set_isVertical(true);
        this.rightFlow.set_verticalAlign(h2d.FlowAlign.Top);
        this.metaList = new MetaList(this.leftFlow, this.baseFilter, this.userFilter, this.getEmptyStr(), collectorNpc);
        this.cellCount = new CellCount(this.rightFlow);
        this.itemDesc = new ItemDesc(this.rightFlow);
        pr.Game.ME.user.userStats.checkWeaponsUnlockedAchievement();
        pr.Game.ME.user.userStats.checkActivesUnlockedAchievement();
        this.metaList.onBatchDone = this.onMetaListBatchDone;
        this.metaList.onAllBatchesDone = this.onMetaListAllBatchesDone;
        this.filterEntries = true;
        var assetsFx2: SpriteLib = Assets.fx;
        if (assetsFx2.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.fxSb = new h2d.SpriteBatch(assetsFx2.pages[0], this.leftFlow);
        this.leftFlow.getProperties(this.fxSb).set_isAbsolute(true);
        this.fxSb.blendMode = h2d.BlendMode.Add;
        this.fxSb.hasRotationScale = true;
        this.fxSb.smooth = false;
        var assetsFx: SpriteLib = Assets.fx;
        if (assetsFx.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.fxPool = new ParticlePool(assetsFx.pages[0], 2048, 30);
        var var77: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; } = { acts: [14], label: Lang.t.get("Valider", null), cond: null };
        if (this.filterEntries) {
            var218 = Lang.t.get("Afficher objets débloqués", null);
        } else {
            var218 = Lang.t.get("Masquer objets débloqués", null);
        }
        var get2: String = Lang.t.get("Retour", null);
        var var228: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }> = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(3);
        var228[0] = cast var77;
        var228[1] = cast { acts: [21], label: var218, cond: null };
        var228[2] = cast { acts: [16], label: get2, cond: null };
        super.createControlLabel(cast hl.types.ArrayObj.alloc(var228));
        var mainFlow3: FlowBox = this.mainFlow;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var260 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var260 = hxd.Window.getInstance().get_height();
        }
        mainFlow3.posChanged = true;
        mainFlow3.y -= var260;
        this.fControlLabel.alpha = 0.0;
        var tw2: Tweenie = this.tw;
        var var91: (Void -> Dynamic) = () -> this.mainFlow.y;
        if (var91 == null) {
            var92 = null;
        } else {
            var92 = () -> cast(var91(), Float);
        }
        var var93: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0MainFlow: FlowBox = this.mainFlow;
        arg0MainFlow.posChanged = true;
        arg0MainFlow.y = cast(_setV, Float);
    };
        var94 = var93;
        var mainFlowY: Float = this.mainFlow.y;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var272 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var272 = hxd.Window.getInstance().get_height();
        }
        var _tween: Tween = tw2.create_(var92, var94, null, mainFlowY + var272, TType.TBurnIn, 150.0);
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
        this.toHighlight = cast hl.types.ArrayBase.allocI32(new hl.Bytes(0), 0);
        for (b in pr.Game.ME.hero.blueprints) {
            i = this.metaList.getIndex(b);
            if (i >= 0 && this.toHighlight.indexOf(i, null) < 0) {
                if (this.metaList.entries[i].visible) {
                    this.toHighlight.push(i);
                    this.metaList.entries[i].content.set_visible(false);
                }
            }
        }
        pr.Game.ME.hero.blueprints = ([] : Array<String>);
        if (this.toHighlight.length > 0) {
            this.toHighlight.sort((a, b) -> a - b);
            this.highlightNextBluePrint();
            this.controller.manualLock = true;
        }
        this.onResize();
    }

    public function get_itemPops(): Int {
        return this.collectorNpc.itemPops;
    }

    public function set_itemPops(v: Int): Int {
        this.collectorNpc.itemPops = v;
        return v;
    }

    public function onMetaListBatchDone(): Void {
        this.metaList.filterEntries(this.filterEntries, null);
    }

    public function onMetaListAllBatchesDone(): Void {
        this.updateEntries();
        this.onResize();
    }

    public function highlightNextBluePrint(): Void {
        var i: Null<Int> = this.toHighlight.shift();
        this.metaList.select(cast(i, Int), true, true, (__anon_36505).bind(__ClosureCtx_23716.Ctx(i, this)));
    }

    public function baseFilter(data: tool.ItemMetaManager.ItemProgress): Bool {
        if (!data.hasTag("Deprecated") && !data.hasTag("NoCollectorPanel")) {
            var group2: Int = (cast Data.item.byId.get(data.itemId) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }).group;
            if (group2 == 9 && (cast Data.item.byId.get(data.itemId) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }).cellCost > 0 || (cast Data.item.byId.get(data.itemId) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }).group == 6 || (cast Data.item.byId.get(data.itemId) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }).group == 5 || (cast Data.item.byId.get(data.itemId) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }).group == 4 || (cast Data.item.byId.get(data.itemId) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }).group == 3 || (cast Data.item.byId.get(data.itemId) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }).group == 1 || (cast Data.item.byId.get(data.itemId) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }).group == 0 || (cast Data.item.byId.get(data.itemId) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }).group == 12) {
                return true;
            }
            return (cast Data.item.byId.get(data.itemId) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }).group == 13 && (cast Data.item.byId.get(data.itemId) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }).cellCost > 0;
        }
        return false;
    }

    public function userFilter(data: tool.ItemMetaManager.ItemProgress): Bool {
        if (data.unlocked) {
            return false;
        }
        var reqItemId: String = (cast Data.item.byId.get(data.itemId) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }).commonProps.reqItem;
        if (reqItemId == null) {
            return true;
        }
        return pr.Game.ME.user.itemMeta.hasUnlockedItem(reqItemId);
    }

    public function getEmptyStr(): String {
        return GetText.inlineL113(Lang.t, "\"Reviens me voir quand tu auras trouvé de nouveaux parchemins...\"", null);
    }

    public function canInvest(data: tool.ItemMetaManager.ItemProgress): Bool {
        if (pr.Game.ME.user.itemMeta.canInvestOnItem(data.itemId) && pr.Game.ME.hero.cells > 0) {
            return !data.unlocked;
        }
        return false;
    }

    public function updateEntry(data: tool.ItemMetaManager.ItemProgress, e: ListEntry, showAsDone: Bool): Void {
        var eStateBar: Bar;
        var dataInvestedCells: Float;
        var var28: Int;
        var eStateBar2: Bar;
        var langT: GetText;
        var var33: Int;
        if (!data.unlocked && !showAsDone) {
            if (pr.Game.ME.user.itemMeta.canInvestOnItem(data.itemId)) {
                eStateBar = e.stateBar;
                dataInvestedCells = data.investedCells;
                if (data.unlocked) {
                    var28 = -1;
                } else {
                    var28 = (cast Data.item.byId.get(data.itemId) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }).cellCost;
                }
                eStateBar.updatePrimary(0.0, dataInvestedCells / var28);
                eStateBar2 = e.stateBar;
                langT = Lang.t;
                if (data.unlocked) {
                    var33 = -1;
                } else {
                    var33 = (cast Data.item.byId.get(data.itemId) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }).cellCost;
                }
                eStateBar2.setText(langT.untranslated(var33 - data.investedCells));
            } else {
                e.stateBar.showLock();
            }
        } else {
            e.stateBar.showUnlock();
        }
        e.newTag.set_visible(data.isNew);
    }

    public function makeDesc(data: tool.ItemMetaManager.ItemProgress, flow: h2d.Flow): (Void -> Void) {
        var var15: String = "";
        var var107: String;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind2: tool.InventItemKind;
        var var23: String = "";
        var var22: String = "";
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind3: tool.InventItemKind;
        var tier22: String;
        var var25: Bool;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind4: tool.InventItemKind;
        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind5: tool.InventItemKind;
        var var26: Bool;
        var var198: Bool;
        var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind6: tool.InventItemKind;
        var var29: String = "";
        var tier13: String;
        var var237: String;
        var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind7: tool.InventItemKind;
        var tier23: String;
        var var260: Bool;
        var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind8: tool.InventItemKind;
        var dataItem9: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind9: tool.InventItemKind;
        var var30: Bool;
        var var306: Bool;
        var dataItem10: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind10: tool.InventItemKind;
        var var32: String = "";
        var tier14: String;
        var var346: String;
        var dataItem11: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind11: tool.InventItemKind;
        var tier24: String;
        var var369: Bool;
        var dataItem12: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind12: tool.InventItemKind;
        var dataItem13: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind13: tool.InventItemKind;
        var var33: Bool;
        var var415: Bool;
        var dataItem14: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind14: tool.InventItemKind;
        var var35: String = "";
        var tier15: String;
        var var455: String;
        var dataItem15: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind15: tool.InventItemKind;
        var var478: Bool;
        var dataItem16: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind16: tool.InventItemKind;
        var var36: String = "";
        var tier16: String;
        var dataItem17: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind17: tool.InventItemKind;
        var tier25: String;
        var var37: Bool;
        var dataItem18: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind18: tool.InventItemKind;
        var tier17: String;
        var var562: String;
        var dataItem19: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind19: tool.InventItemKind;
        var var38: Bool;
        var dataItem20: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind20: tool.InventItemKind;
        var var39: String = "";
        var tier18: String;
        var dataItem21: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind21: tool.InventItemKind;
        var tier26: String;
        var var40: Bool;
        var dataItem22: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind22: tool.InventItemKind;
        var tier19: String;
        var var668: String;
        var dataItem23: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind23: tool.InventItemKind;
        var var41: Bool;
        var dataItem24: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind24: tool.InventItemKind;
        var tier110: String;
        var var714: String;
        var dataItem25: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind25: tool.InventItemKind;
        var var42: Bool;
        var var790: String;
        var itemDlc: String;
        var enumFromCdbId: tool.DLCId;
        var var848: Bool;
        var var75: Int;
        var var76: Int;
        var steamId: Int;
        var isDlcInstalled2: Bool;
        var var890: Bool;
        var dlcEnum: tool.DLCId;
        var n: Int;
        var i: tool.InventItem = tool.InventItem.fromItem(data.itemId, null);
        var fTitle: h2d.Flow = new h2d.Flow(flow);
        if (i._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var iKind: tool.InventItemKind = i.kind;
            switch (iKind) {
                case Weapon(enumParam940):
                    var15 = enumParam940;
                case Active(enumParam941):
                    var15 = enumParam941;
                case Talisman(enumParam942):
                    var15 = enumParam942;
                case BagItem(enumParam943):
                    var15 = enumParam943;
                case __D_Passive:
                    var15 = null;
                case Consumable(enumParam944):
                    var15 = enumParam944;
                case PreciousLoot(enumParam945):
                    var15 = enumParam945;
                case Meta(enumParam946):
                    var15 = enumParam946;
                case Perk(enumParam947):
                    var15 = enumParam947;
                case Skin(enumParam948):
                    var15 = enumParam948;
                case Head(enumParam949):
                    var15 = enumParam949;
                case Aspect(enumParam950):
                    var15 = enumParam950;
                case BossRushStatueUnlock(enumParam951):
                    var15 = enumParam951;
            }
            i._itemData = dataItem.byId.get(var15);
        }
        var group2: Int = i._itemData.group;
        if (group2 == 9) {
            var107 = Lang.t.get("Amélioration {permanente@PE}", null);
        } else {
            if (i._itemData == null) {
                dataItem2 = Data.item;
                iKind2 = i.kind;
                switch (iKind2) {
                    case Weapon(var16):
                        var23 = var16;
                        var22 = var16;
                    case Active(var113):
                        var23 = var113;
                        var22 = var113;
                    case Talisman(var114):
                        var23 = var114;
                        var22 = var114;
                    case BagItem(var115):
                        var23 = var115;
                        var22 = var115;
                    case __D_Passive:
                        var22 = null;
                    case Consumable(var117):
                        var23 = var117;
                        var22 = var117;
                    case PreciousLoot(var118):
                        var23 = var118;
                        var22 = var118;
                    case Meta(var119):
                        var23 = var119;
                        var22 = var119;
                    case Perk(var120):
                        var23 = var120;
                        var22 = var120;
                    case Skin(var121):
                        var23 = var121;
                        var22 = var121;
                    case Head(var122):
                        var23 = var122;
                        var22 = var122;
                    case Aspect(var123):
                        var23 = var123;
                        var22 = var123;
                    case BossRushStatueUnlock(var124):
                        var23 = var124;
                        var22 = var124;
                }
                i._itemData = dataItem2.byId.get(var22);
            }
            var tier12: String = i._itemData.tier1;
            var var130: String = "Brutality";
            if (tier12 != "Brutality") {
                if (i._itemData == null) {
                    dataItem3 = Data.item;
                    iKind3 = i.kind;
                    switch (iKind3) {
                        case Weapon(var135):
                            var23 = var135;
                            var130 = var135;
                        case Active(var136):
                            var23 = var136;
                            var130 = var136;
                        case Talisman(var137):
                            var23 = var137;
                            var130 = var137;
                        case BagItem(var138):
                            var23 = var138;
                            var130 = var138;
                        case __D_Passive:
                            var130 = null;
                        case Consumable(var140):
                            var23 = var140;
                            var130 = var140;
                        case PreciousLoot(var141):
                            var23 = var141;
                            var130 = var141;
                        case Meta(var142):
                            var23 = var142;
                            var130 = var142;
                        case Perk(var143):
                            var23 = var143;
                            var130 = var143;
                        case Skin(var144):
                            var23 = var144;
                            var130 = var144;
                        case Head(var145):
                            var23 = var145;
                            var130 = var145;
                        case Aspect(var146):
                            var23 = var146;
                            var130 = var146;
                        case BossRushStatueUnlock(var147):
                            var23 = var147;
                            var130 = var147;
                    }
                    i._itemData = dataItem3.byId.get(var130);
                }
                tier22 = i._itemData.tier2;
                var130 = "Brutality";
                var25 = tier22 == "Brutality";
            } else {
                var25 = true;
            }
            if (var25) {
                if (i._itemData == null) {
                    dataItem4 = Data.item;
                    iKind4 = i.kind;
                    switch (iKind4) {
                        case Weapon(var157):
                            var23 = var157;
                            var130 = var157;
                        case Active(var158):
                            var23 = var158;
                            var130 = var158;
                        case Talisman(var159):
                            var23 = var159;
                            var130 = var159;
                        case BagItem(var160):
                            var23 = var160;
                            var130 = var160;
                        case __D_Passive:
                            var130 = null;
                        case Consumable(var162):
                            var23 = var162;
                            var130 = var162;
                        case PreciousLoot(var163):
                            var23 = var163;
                            var130 = var163;
                        case Meta(var164):
                            var23 = var164;
                            var130 = var164;
                        case Perk(var165):
                            var23 = var165;
                            var130 = var165;
                        case Skin(var166):
                            var23 = var166;
                            var130 = var166;
                        case Head(var167):
                            var23 = var167;
                            var130 = var167;
                        case Aspect(var168):
                            var23 = var168;
                            var130 = var168;
                        case BossRushStatueUnlock(var169):
                            var23 = var169;
                            var130 = var169;
                    }
                    i._itemData = dataItem4.byId.get(var130);
                }
                if (i._itemData.tier1 != null) {
                    if (i._itemData == null) {
                        dataItem5 = Data.item;
                        iKind5 = i.kind;
                        switch (iKind5) {
                            case Weapon(var179):
                                var23 = var179;
                                var130 = var179;
                            case Active(var180):
                                var23 = var180;
                                var130 = var180;
                            case Talisman(var181):
                                var23 = var181;
                                var130 = var181;
                            case BagItem(var182):
                                var23 = var182;
                                var130 = var182;
                            case __D_Passive:
                                var130 = null;
                            case Consumable(var184):
                                var23 = var184;
                                var130 = var184;
                            case PreciousLoot(var185):
                                var23 = var185;
                                var130 = var185;
                            case Meta(var186):
                                var23 = var186;
                                var130 = var186;
                            case Perk(var187):
                                var23 = var187;
                                var130 = var187;
                            case Skin(var188):
                                var23 = var188;
                                var130 = var188;
                            case Head(var189):
                                var23 = var189;
                                var130 = var189;
                            case Aspect(var190):
                                var23 = var190;
                                var130 = var190;
                            case BossRushStatueUnlock(var191):
                                var23 = var191;
                                var130 = var191;
                        }
                        i._itemData = dataItem5.byId.get(var130);
                    }
                    var26 = i._itemData.tier2 != null;
                } else {
                    var26 = false;
                }
                var198 = !var26;
            } else {
                var198 = false;
            }
            if (var198) {
                var107 = ((Lang.getGroupName(cast(i.getGroup(), Int)) : LocaleString).add(Lang.t.untranslated(" ")) : LocaleString).add(StringTools.trim(Lang.t.get(" {Brutalité@BR}", null)));
            } else {
                if (i._itemData == null) {
                    dataItem6 = Data.item;
                    iKind6 = i.kind;
                    switch (iKind6) {
                        case Weapon(var219):
                            var29 = var219;
                            var23 = var219;
                        case Active(var220):
                            var29 = var220;
                            var23 = var220;
                        case Talisman(var221):
                            var29 = var221;
                            var23 = var221;
                        case BagItem(var222):
                            var29 = var222;
                            var23 = var222;
                        case __D_Passive:
                            var23 = null;
                        case Consumable(var224):
                            var29 = var224;
                            var23 = var224;
                        case PreciousLoot(var225):
                            var29 = var225;
                            var23 = var225;
                        case Meta(var226):
                            var29 = var226;
                            var23 = var226;
                        case Perk(var227):
                            var29 = var227;
                            var23 = var227;
                        case Skin(var228):
                            var29 = var228;
                            var23 = var228;
                        case Head(var229):
                            var29 = var229;
                            var23 = var229;
                        case Aspect(var230):
                            var29 = var230;
                            var23 = var230;
                        case BossRushStatueUnlock(var231):
                            var29 = var231;
                            var23 = var231;
                    }
                    i._itemData = dataItem6.byId.get(var23);
                }
                tier13 = i._itemData.tier1;
                var237 = "Tactic";
                if (tier13 != "Tactic") {
                    if (i._itemData == null) {
                        dataItem7 = Data.item;
                        iKind7 = i.kind;
                        switch (iKind7) {
                            case Weapon(var242):
                                var29 = var242;
                                var237 = var242;
                            case Active(var243):
                                var29 = var243;
                                var237 = var243;
                            case Talisman(var244):
                                var29 = var244;
                                var237 = var244;
                            case BagItem(var245):
                                var29 = var245;
                                var237 = var245;
                            case __D_Passive:
                                var237 = null;
                            case Consumable(var247):
                                var29 = var247;
                                var237 = var247;
                            case PreciousLoot(var248):
                                var29 = var248;
                                var237 = var248;
                            case Meta(var249):
                                var29 = var249;
                                var237 = var249;
                            case Perk(var250):
                                var29 = var250;
                                var237 = var250;
                            case Skin(var251):
                                var29 = var251;
                                var237 = var251;
                            case Head(var252):
                                var29 = var252;
                                var237 = var252;
                            case Aspect(var253):
                                var29 = var253;
                                var237 = var253;
                            case BossRushStatueUnlock(var254):
                                var29 = var254;
                                var237 = var254;
                        }
                        i._itemData = dataItem7.byId.get(var237);
                    }
                    tier23 = i._itemData.tier2;
                    var237 = "Tactic";
                    var260 = tier23 == "Tactic";
                } else {
                    var260 = true;
                }
                if (var260) {
                    if (i._itemData == null) {
                        dataItem8 = Data.item;
                        iKind8 = i.kind;
                        switch (iKind8) {
                            case Weapon(var265):
                                var29 = var265;
                                var237 = var265;
                            case Active(var266):
                                var29 = var266;
                                var237 = var266;
                            case Talisman(var267):
                                var29 = var267;
                                var237 = var267;
                            case BagItem(var268):
                                var29 = var268;
                                var237 = var268;
                            case __D_Passive:
                                var237 = null;
                            case Consumable(var270):
                                var29 = var270;
                                var237 = var270;
                            case PreciousLoot(var271):
                                var29 = var271;
                                var237 = var271;
                            case Meta(var272):
                                var29 = var272;
                                var237 = var272;
                            case Perk(var273):
                                var29 = var273;
                                var237 = var273;
                            case Skin(var274):
                                var29 = var274;
                                var237 = var274;
                            case Head(var275):
                                var29 = var275;
                                var237 = var275;
                            case Aspect(var276):
                                var29 = var276;
                                var237 = var276;
                            case BossRushStatueUnlock(var277):
                                var29 = var277;
                                var237 = var277;
                        }
                        i._itemData = dataItem8.byId.get(var237);
                    }
                    if (i._itemData.tier1 != null) {
                        if (i._itemData == null) {
                            dataItem9 = Data.item;
                            iKind9 = i.kind;
                            switch (iKind9) {
                                case Weapon(var287):
                                    var29 = var287;
                                    var237 = var287;
                                case Active(var288):
                                    var29 = var288;
                                    var237 = var288;
                                case Talisman(var289):
                                    var29 = var289;
                                    var237 = var289;
                                case BagItem(var290):
                                    var29 = var290;
                                    var237 = var290;
                                case __D_Passive:
                                    var237 = null;
                                case Consumable(var292):
                                    var29 = var292;
                                    var237 = var292;
                                case PreciousLoot(var293):
                                    var29 = var293;
                                    var237 = var293;
                                case Meta(var294):
                                    var29 = var294;
                                    var237 = var294;
                                case Perk(var295):
                                    var29 = var295;
                                    var237 = var295;
                                case Skin(var296):
                                    var29 = var296;
                                    var237 = var296;
                                case Head(var297):
                                    var29 = var297;
                                    var237 = var297;
                                case Aspect(var298):
                                    var29 = var298;
                                    var237 = var298;
                                case BossRushStatueUnlock(var299):
                                    var29 = var299;
                                    var237 = var299;
                            }
                            i._itemData = dataItem9.byId.get(var237);
                        }
                        var30 = i._itemData.tier2 != null;
                    } else {
                        var30 = false;
                    }
                    var306 = !var30;
                } else {
                    var306 = false;
                }
                if (var306) {
                    var107 = ((Lang.getGroupName(cast(i.getGroup(), Int)) : LocaleString).add(Lang.t.untranslated(" ")) : LocaleString).add(StringTools.trim(Lang.t.get(" {Tactique@TA}", null)));
                } else {
                    if (i._itemData == null) {
                        dataItem10 = Data.item;
                        iKind10 = i.kind;
                        switch (iKind10) {
                            case Weapon(var328):
                                var32 = var328;
                                var29 = var328;
                            case Active(var329):
                                var32 = var329;
                                var29 = var329;
                            case Talisman(var330):
                                var32 = var330;
                                var29 = var330;
                            case BagItem(var331):
                                var32 = var331;
                                var29 = var331;
                            case __D_Passive:
                                var29 = null;
                            case Consumable(var333):
                                var32 = var333;
                                var29 = var333;
                            case PreciousLoot(var334):
                                var32 = var334;
                                var29 = var334;
                            case Meta(var335):
                                var32 = var335;
                                var29 = var335;
                            case Perk(var336):
                                var32 = var336;
                                var29 = var336;
                            case Skin(var337):
                                var32 = var337;
                                var29 = var337;
                            case Head(var338):
                                var32 = var338;
                                var29 = var338;
                            case Aspect(var339):
                                var32 = var339;
                                var29 = var339;
                            case BossRushStatueUnlock(var340):
                                var32 = var340;
                                var29 = var340;
                        }
                        i._itemData = dataItem10.byId.get(var29);
                    }
                    tier14 = i._itemData.tier1;
                    var346 = "Survival";
                    if (tier14 != "Survival") {
                        if (i._itemData == null) {
                            dataItem11 = Data.item;
                            iKind11 = i.kind;
                            switch (iKind11) {
                                case Weapon(var351):
                                    var32 = var351;
                                    var346 = var351;
                                case Active(var352):
                                    var32 = var352;
                                    var346 = var352;
                                case Talisman(var353):
                                    var32 = var353;
                                    var346 = var353;
                                case BagItem(var354):
                                    var32 = var354;
                                    var346 = var354;
                                case __D_Passive:
                                    var346 = null;
                                case Consumable(var356):
                                    var32 = var356;
                                    var346 = var356;
                                case PreciousLoot(var357):
                                    var32 = var357;
                                    var346 = var357;
                                case Meta(var358):
                                    var32 = var358;
                                    var346 = var358;
                                case Perk(var359):
                                    var32 = var359;
                                    var346 = var359;
                                case Skin(var360):
                                    var32 = var360;
                                    var346 = var360;
                                case Head(var361):
                                    var32 = var361;
                                    var346 = var361;
                                case Aspect(var362):
                                    var32 = var362;
                                    var346 = var362;
                                case BossRushStatueUnlock(var363):
                                    var32 = var363;
                                    var346 = var363;
                            }
                            i._itemData = dataItem11.byId.get(var346);
                        }
                        tier24 = i._itemData.tier2;
                        var346 = "Survival";
                        var369 = tier24 == "Survival";
                    } else {
                        var369 = true;
                    }
                    if (var369) {
                        if (i._itemData == null) {
                            dataItem12 = Data.item;
                            iKind12 = i.kind;
                            switch (iKind12) {
                                case Weapon(var374):
                                    var32 = var374;
                                    var346 = var374;
                                case Active(var375):
                                    var32 = var375;
                                    var346 = var375;
                                case Talisman(var376):
                                    var32 = var376;
                                    var346 = var376;
                                case BagItem(var377):
                                    var32 = var377;
                                    var346 = var377;
                                case __D_Passive:
                                    var346 = null;
                                case Consumable(var379):
                                    var32 = var379;
                                    var346 = var379;
                                case PreciousLoot(var380):
                                    var32 = var380;
                                    var346 = var380;
                                case Meta(var381):
                                    var32 = var381;
                                    var346 = var381;
                                case Perk(var382):
                                    var32 = var382;
                                    var346 = var382;
                                case Skin(var383):
                                    var32 = var383;
                                    var346 = var383;
                                case Head(var384):
                                    var32 = var384;
                                    var346 = var384;
                                case Aspect(var385):
                                    var32 = var385;
                                    var346 = var385;
                                case BossRushStatueUnlock(var386):
                                    var32 = var386;
                                    var346 = var386;
                            }
                            i._itemData = dataItem12.byId.get(var346);
                        }
                        if (i._itemData.tier1 != null) {
                            if (i._itemData == null) {
                                dataItem13 = Data.item;
                                iKind13 = i.kind;
                                switch (iKind13) {
                                    case Weapon(var396):
                                        var32 = var396;
                                        var346 = var396;
                                    case Active(var397):
                                        var32 = var397;
                                        var346 = var397;
                                    case Talisman(var398):
                                        var32 = var398;
                                        var346 = var398;
                                    case BagItem(var399):
                                        var32 = var399;
                                        var346 = var399;
                                    case __D_Passive:
                                        var346 = null;
                                    case Consumable(var401):
                                        var32 = var401;
                                        var346 = var401;
                                    case PreciousLoot(var402):
                                        var32 = var402;
                                        var346 = var402;
                                    case Meta(var403):
                                        var32 = var403;
                                        var346 = var403;
                                    case Perk(var404):
                                        var32 = var404;
                                        var346 = var404;
                                    case Skin(var405):
                                        var32 = var405;
                                        var346 = var405;
                                    case Head(var406):
                                        var32 = var406;
                                        var346 = var406;
                                    case Aspect(var407):
                                        var32 = var407;
                                        var346 = var407;
                                    case BossRushStatueUnlock(var408):
                                        var32 = var408;
                                        var346 = var408;
                                }
                                i._itemData = dataItem13.byId.get(var346);
                            }
                            var33 = i._itemData.tier2 != null;
                        } else {
                            var33 = false;
                        }
                        var415 = !var33;
                    } else {
                        var415 = false;
                    }
                    if (var415) {
                        var107 = ((Lang.getGroupName(cast(i.getGroup(), Int)) : LocaleString).add(Lang.t.untranslated(" ")) : LocaleString).add(StringTools.trim(Lang.t.get(" {Survie@SU}", null)));
                    } else {
                        if (i._itemData == null) {
                            dataItem14 = Data.item;
                            iKind14 = i.kind;
                            switch (iKind14) {
                                case Weapon(var437):
                                    var35 = var437;
                                    var32 = var437;
                                case Active(var438):
                                    var35 = var438;
                                    var32 = var438;
                                case Talisman(var439):
                                    var35 = var439;
                                    var32 = var439;
                                case BagItem(var440):
                                    var35 = var440;
                                    var32 = var440;
                                case __D_Passive:
                                    var32 = null;
                                case Consumable(var442):
                                    var35 = var442;
                                    var32 = var442;
                                case PreciousLoot(var443):
                                    var35 = var443;
                                    var32 = var443;
                                case Meta(var444):
                                    var35 = var444;
                                    var32 = var444;
                                case Perk(var445):
                                    var35 = var445;
                                    var32 = var445;
                                case Skin(var446):
                                    var35 = var446;
                                    var32 = var446;
                                case Head(var447):
                                    var35 = var447;
                                    var32 = var447;
                                case Aspect(var448):
                                    var35 = var448;
                                    var32 = var448;
                                case BossRushStatueUnlock(var449):
                                    var35 = var449;
                                    var32 = var449;
                            }
                            i._itemData = dataItem14.byId.get(var32);
                        }
                        tier15 = i._itemData.tier1;
                        var455 = "Brutality";
                        if (tier15 != "Brutality") {
                            if (i._itemData == null) {
                                dataItem15 = Data.item;
                                iKind15 = i.kind;
                                switch (iKind15) {
                                    case Weapon(var460):
                                        var35 = var460;
                                        var455 = var460;
                                    case Active(var461):
                                        var35 = var461;
                                        var455 = var461;
                                    case Talisman(var462):
                                        var35 = var462;
                                        var455 = var462;
                                    case BagItem(var463):
                                        var35 = var463;
                                        var455 = var463;
                                    case __D_Passive:
                                        var455 = null;
                                    case Consumable(var465):
                                        var35 = var465;
                                        var455 = var465;
                                    case PreciousLoot(var466):
                                        var35 = var466;
                                        var455 = var466;
                                    case Meta(var467):
                                        var35 = var467;
                                        var455 = var467;
                                    case Perk(var468):
                                        var35 = var468;
                                        var455 = var468;
                                    case Skin(var469):
                                        var35 = var469;
                                        var455 = var469;
                                    case Head(var470):
                                        var35 = var470;
                                        var455 = var470;
                                    case Aspect(var471):
                                        var35 = var471;
                                        var455 = var471;
                                    case BossRushStatueUnlock(var472):
                                        var35 = var472;
                                        var455 = var472;
                                }
                                i._itemData = dataItem15.byId.get(var455);
                            }
                            var478 = i._itemData.tier2 == "Brutality";
                        } else {
                            var478 = true;
                        }
                        if (var478) {
                            if (i._itemData == null) {
                                dataItem16 = Data.item;
                                iKind16 = i.kind;
                                switch (iKind16) {
                                    case Weapon(var484):
                                        var36 = var484;
                                        var35 = var484;
                                    case Active(var485):
                                        var36 = var485;
                                        var35 = var485;
                                    case Talisman(var486):
                                        var36 = var486;
                                        var35 = var486;
                                    case BagItem(var487):
                                        var36 = var487;
                                        var35 = var487;
                                    case __D_Passive:
                                        var35 = null;
                                    case Consumable(var489):
                                        var36 = var489;
                                        var35 = var489;
                                    case PreciousLoot(var490):
                                        var36 = var490;
                                        var35 = var490;
                                    case Meta(var491):
                                        var36 = var491;
                                        var35 = var491;
                                    case Perk(var492):
                                        var36 = var492;
                                        var35 = var492;
                                    case Skin(var493):
                                        var36 = var493;
                                        var35 = var493;
                                    case Head(var494):
                                        var36 = var494;
                                        var35 = var494;
                                    case Aspect(var495):
                                        var36 = var495;
                                        var35 = var495;
                                    case BossRushStatueUnlock(var496):
                                        var36 = var496;
                                        var35 = var496;
                                }
                                i._itemData = dataItem16.byId.get(var35);
                            }
                            tier16 = i._itemData.tier1;
                            var35 = "Tactic";
                            if (tier16 != "Tactic") {
                                if (i._itemData == null) {
                                    dataItem17 = Data.item;
                                    iKind17 = i.kind;
                                    switch (iKind17) {
                                        case Weapon(var506):
                                            var36 = var506;
                                            var35 = var506;
                                        case Active(var507):
                                            var36 = var507;
                                            var35 = var507;
                                        case Talisman(var508):
                                            var36 = var508;
                                            var35 = var508;
                                        case BagItem(var509):
                                            var36 = var509;
                                            var35 = var509;
                                        case __D_Passive:
                                            var35 = null;
                                        case Consumable(var511):
                                            var36 = var511;
                                            var35 = var511;
                                        case PreciousLoot(var512):
                                            var36 = var512;
                                            var35 = var512;
                                        case Meta(var513):
                                            var36 = var513;
                                            var35 = var513;
                                        case Perk(var514):
                                            var36 = var514;
                                            var35 = var514;
                                        case Skin(var515):
                                            var36 = var515;
                                            var35 = var515;
                                        case Head(var516):
                                            var36 = var516;
                                            var35 = var516;
                                        case Aspect(var517):
                                            var36 = var517;
                                            var35 = var517;
                                        case BossRushStatueUnlock(var518):
                                            var36 = var518;
                                            var35 = var518;
                                    }
                                    i._itemData = dataItem17.byId.get(var35);
                                }
                                tier25 = i._itemData.tier2;
                                var35 = "Tactic";
                                var37 = tier25 == "Tactic";
                            } else {
                                var37 = true;
                            }
                        } else {
                            var37 = false;
                        }
                        if (var37) {
                            var107 = ((Lang.getGroupName(cast(i.getGroup(), Int)) : LocaleString).add(Lang.t.untranslated(" ")) : LocaleString).add(StringTools.trim(Lang.t.get(" {Brutalité@BR} / {Tactique@TA}", null)));
                        } else {
                            if (i._itemData == null) {
                                dataItem18 = Data.item;
                                iKind18 = i.kind;
                                switch (iKind18) {
                                    case Weapon(var544):
                                        var36 = var544;
                                        var35 = var544;
                                    case Active(var545):
                                        var36 = var545;
                                        var35 = var545;
                                    case Talisman(var546):
                                        var36 = var546;
                                        var35 = var546;
                                    case BagItem(var547):
                                        var36 = var547;
                                        var35 = var547;
                                    case __D_Passive:
                                        var35 = null;
                                    case Consumable(var549):
                                        var36 = var549;
                                        var35 = var549;
                                    case PreciousLoot(var550):
                                        var36 = var550;
                                        var35 = var550;
                                    case Meta(var551):
                                        var36 = var551;
                                        var35 = var551;
                                    case Perk(var552):
                                        var36 = var552;
                                        var35 = var552;
                                    case Skin(var553):
                                        var36 = var553;
                                        var35 = var553;
                                    case Head(var554):
                                        var36 = var554;
                                        var35 = var554;
                                    case Aspect(var555):
                                        var36 = var555;
                                        var35 = var555;
                                    case BossRushStatueUnlock(var556):
                                        var36 = var556;
                                        var35 = var556;
                                }
                                i._itemData = dataItem18.byId.get(var35);
                            }
                            tier17 = i._itemData.tier1;
                            var562 = "Brutality";
                            if (tier17 != "Brutality") {
                                if (i._itemData == null) {
                                    dataItem19 = Data.item;
                                    iKind19 = i.kind;
                                    switch (iKind19) {
                                        case Weapon(var567):
                                            var36 = var567;
                                            var562 = var567;
                                        case Active(var568):
                                            var36 = var568;
                                            var562 = var568;
                                        case Talisman(var569):
                                            var36 = var569;
                                            var562 = var569;
                                        case BagItem(var570):
                                            var36 = var570;
                                            var562 = var570;
                                        case __D_Passive:
                                            var562 = null;
                                        case Consumable(var572):
                                            var36 = var572;
                                            var562 = var572;
                                        case PreciousLoot(var573):
                                            var36 = var573;
                                            var562 = var573;
                                        case Meta(var574):
                                            var36 = var574;
                                            var562 = var574;
                                        case Perk(var575):
                                            var36 = var575;
                                            var562 = var575;
                                        case Skin(var576):
                                            var36 = var576;
                                            var562 = var576;
                                        case Head(var577):
                                            var36 = var577;
                                            var562 = var577;
                                        case Aspect(var578):
                                            var36 = var578;
                                            var562 = var578;
                                        case BossRushStatueUnlock(var579):
                                            var36 = var579;
                                            var562 = var579;
                                    }
                                    i._itemData = dataItem19.byId.get(var562);
                                }
                                var38 = i._itemData.tier2 == "Brutality";
                            } else {
                                var38 = true;
                            }
                            if (var38) {
                                if (i._itemData == null) {
                                    dataItem20 = Data.item;
                                    iKind20 = i.kind;
                                    switch (iKind20) {
                                        case Weapon(var590):
                                            var39 = var590;
                                            var36 = var590;
                                        case Active(var591):
                                            var39 = var591;
                                            var36 = var591;
                                        case Talisman(var592):
                                            var39 = var592;
                                            var36 = var592;
                                        case BagItem(var593):
                                            var39 = var593;
                                            var36 = var593;
                                        case __D_Passive:
                                            var36 = null;
                                        case Consumable(var595):
                                            var39 = var595;
                                            var36 = var595;
                                        case PreciousLoot(var596):
                                            var39 = var596;
                                            var36 = var596;
                                        case Meta(var597):
                                            var39 = var597;
                                            var36 = var597;
                                        case Perk(var598):
                                            var39 = var598;
                                            var36 = var598;
                                        case Skin(var599):
                                            var39 = var599;
                                            var36 = var599;
                                        case Head(var600):
                                            var39 = var600;
                                            var36 = var600;
                                        case Aspect(var601):
                                            var39 = var601;
                                            var36 = var601;
                                        case BossRushStatueUnlock(var602):
                                            var39 = var602;
                                            var36 = var602;
                                    }
                                    i._itemData = dataItem20.byId.get(var36);
                                }
                                tier18 = i._itemData.tier1;
                                var36 = "Survival";
                                if (tier18 != "Survival") {
                                    if (i._itemData == null) {
                                        dataItem21 = Data.item;
                                        iKind21 = i.kind;
                                        switch (iKind21) {
                                            case Weapon(var612):
                                                var39 = var612;
                                                var36 = var612;
                                            case Active(var613):
                                                var39 = var613;
                                                var36 = var613;
                                            case Talisman(var614):
                                                var39 = var614;
                                                var36 = var614;
                                            case BagItem(var615):
                                                var39 = var615;
                                                var36 = var615;
                                            case __D_Passive:
                                                var36 = null;
                                            case Consumable(var617):
                                                var39 = var617;
                                                var36 = var617;
                                            case PreciousLoot(var618):
                                                var39 = var618;
                                                var36 = var618;
                                            case Meta(var619):
                                                var39 = var619;
                                                var36 = var619;
                                            case Perk(var620):
                                                var39 = var620;
                                                var36 = var620;
                                            case Skin(var621):
                                                var39 = var621;
                                                var36 = var621;
                                            case Head(var622):
                                                var39 = var622;
                                                var36 = var622;
                                            case Aspect(var623):
                                                var39 = var623;
                                                var36 = var623;
                                            case BossRushStatueUnlock(var624):
                                                var39 = var624;
                                                var36 = var624;
                                        }
                                        i._itemData = dataItem21.byId.get(var36);
                                    }
                                    tier26 = i._itemData.tier2;
                                    var36 = "Survival";
                                    var40 = tier26 == "Survival";
                                } else {
                                    var40 = true;
                                }
                            } else {
                                var40 = false;
                            }
                            if (var40) {
                                var107 = ((Lang.getGroupName(cast(i.getGroup(), Int)) : LocaleString).add(Lang.t.untranslated(" ")) : LocaleString).add(StringTools.trim(Lang.t.get(" {Brutalité@BR} / {Survie@SU}", null)));
                            } else {
                                if (i._itemData == null) {
                                    dataItem22 = Data.item;
                                    iKind22 = i.kind;
                                    switch (iKind22) {
                                        case Weapon(var650):
                                            var39 = var650;
                                            var36 = var650;
                                        case Active(var651):
                                            var39 = var651;
                                            var36 = var651;
                                        case Talisman(var652):
                                            var39 = var652;
                                            var36 = var652;
                                        case BagItem(var653):
                                            var39 = var653;
                                            var36 = var653;
                                        case __D_Passive:
                                            var36 = null;
                                        case Consumable(var655):
                                            var39 = var655;
                                            var36 = var655;
                                        case PreciousLoot(var656):
                                            var39 = var656;
                                            var36 = var656;
                                        case Meta(var657):
                                            var39 = var657;
                                            var36 = var657;
                                        case Perk(var658):
                                            var39 = var658;
                                            var36 = var658;
                                        case Skin(var659):
                                            var39 = var659;
                                            var36 = var659;
                                        case Head(var660):
                                            var39 = var660;
                                            var36 = var660;
                                        case Aspect(var661):
                                            var39 = var661;
                                            var36 = var661;
                                        case BossRushStatueUnlock(var662):
                                            var39 = var662;
                                            var36 = var662;
                                    }
                                    i._itemData = dataItem22.byId.get(var36);
                                }
                                tier19 = i._itemData.tier1;
                                var668 = "Tactic";
                                if (tier19 != "Tactic") {
                                    if (i._itemData == null) {
                                        dataItem23 = Data.item;
                                        iKind23 = i.kind;
                                        switch (iKind23) {
                                            case Weapon(var673):
                                                var39 = var673;
                                                var668 = var673;
                                            case Active(var674):
                                                var39 = var674;
                                                var668 = var674;
                                            case Talisman(var675):
                                                var39 = var675;
                                                var668 = var675;
                                            case BagItem(var676):
                                                var39 = var676;
                                                var668 = var676;
                                            case __D_Passive:
                                                var668 = null;
                                            case Consumable(var678):
                                                var39 = var678;
                                                var668 = var678;
                                            case PreciousLoot(var679):
                                                var39 = var679;
                                                var668 = var679;
                                            case Meta(var680):
                                                var39 = var680;
                                                var668 = var680;
                                            case Perk(var681):
                                                var39 = var681;
                                                var668 = var681;
                                            case Skin(var682):
                                                var39 = var682;
                                                var668 = var682;
                                            case Head(var683):
                                                var39 = var683;
                                                var668 = var683;
                                            case Aspect(var684):
                                                var39 = var684;
                                                var668 = var684;
                                            case BossRushStatueUnlock(var685):
                                                var39 = var685;
                                                var668 = var685;
                                        }
                                        i._itemData = dataItem23.byId.get(var668);
                                    }
                                    var41 = i._itemData.tier2 == "Tactic";
                                } else {
                                    var41 = true;
                                }
                                if (var41) {
                                    if (i._itemData == null) {
                                        dataItem24 = Data.item;
                                        iKind24 = i.kind;
                                        switch (iKind24) {
                                            case Weapon(enumParam952):
                                                var39 = enumParam952;
                                            case Active(enumParam953):
                                                var39 = enumParam953;
                                            case Talisman(enumParam954):
                                                var39 = enumParam954;
                                            case BagItem(enumParam955):
                                                var39 = enumParam955;
                                            case __D_Passive:
                                                var39 = null;
                                            case Consumable(enumParam956):
                                                var39 = enumParam956;
                                            case PreciousLoot(enumParam957):
                                                var39 = enumParam957;
                                            case Meta(enumParam958):
                                                var39 = enumParam958;
                                            case Perk(enumParam959):
                                                var39 = enumParam959;
                                            case Skin(enumParam960):
                                                var39 = enumParam960;
                                            case Head(enumParam961):
                                                var39 = enumParam961;
                                            case Aspect(enumParam962):
                                                var39 = enumParam962;
                                            case BossRushStatueUnlock(enumParam963):
                                                var39 = enumParam963;
                                        }
                                        i._itemData = dataItem24.byId.get(var39);
                                    }
                                    tier110 = i._itemData.tier1;
                                    var714 = "Survival";
                                    if (tier110 != "Survival") {
                                        if (i._itemData == null) {
                                            dataItem25 = Data.item;
                                            iKind25 = i.kind;
                                            switch (iKind25) {
                                                case Weapon(enumParam964):
                                                    var714 = enumParam964;
                                                case Active(enumParam965):
                                                    var714 = enumParam965;
                                                case Talisman(enumParam966):
                                                    var714 = enumParam966;
                                                case BagItem(enumParam967):
                                                    var714 = enumParam967;
                                                case __D_Passive:
                                                    var714 = null;
                                                case Consumable(enumParam968):
                                                    var714 = enumParam968;
                                                case PreciousLoot(enumParam969):
                                                    var714 = enumParam969;
                                                case Meta(enumParam970):
                                                    var714 = enumParam970;
                                                case Perk(enumParam971):
                                                    var714 = enumParam971;
                                                case Skin(enumParam972):
                                                    var714 = enumParam972;
                                                case Head(enumParam973):
                                                    var714 = enumParam973;
                                                case Aspect(enumParam974):
                                                    var714 = enumParam974;
                                                case BossRushStatueUnlock(enumParam975):
                                                    var714 = enumParam975;
                                            }
                                            i._itemData = dataItem25.byId.get(var714);
                                        }
                                        var42 = i._itemData.tier2 == "Survival";
                                    } else {
                                        var42 = true;
                                    }
                                } else {
                                    var42 = false;
                                }
                                if (var42) {
                                    var107 = ((Lang.getGroupName(cast(i.getGroup(), Int)) : LocaleString).add(Lang.t.untranslated(" ")) : LocaleString).add(StringTools.trim(Lang.t.get(" {Tactique@TA} / {Survie@SU}", null)));
                                } else {
                                    var107 = Lang.getGroupName(cast(i.getGroup(), Int));
                                }
                            }
                        }
                    }
                }
            }
        }
        var title: Text = Assets.makeText(var107, null, true, fTitle);
        var hSprite: HSprite = new HSprite(Assets.ui, "walterWhite", 0, null);
        if (flow != null) {
            flow.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = 0.0;
        pivot2.centerFactorY = 0.0;
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        var line1: HSprite = hSprite;
        var v02: Null<Float> = (cast Data.gui.byId.get("co_alphaLine") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + "co_alphaLine";
        }
        line1.alpha = cast(v02, Float);
        var desc: Text = Assets.makeText(i.getGameplayDesc(null), null, true, flow);
        var fLore: h2d.Flow = new h2d.Flow(flow);
        if ((cast Data.item.byId.get(data.itemId) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }).ambiantDesc != null) {
            var790 = Lang.t.get((cast Data.item.byId.get(data.itemId) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }).ambiantDesc, null);
        } else {
            var790 = Lang.t.untranslated("");
        }
        var lore: Text = Assets.makeText(var790, Text.COLORS.get("ST"), true, fLore);
        var hSprite2: HSprite = new HSprite(Assets.ui, "walterWhite", 0, null);
        if (flow != null) {
            flow.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = 0.0;
        pivot3.centerFactorY = 0.0;
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (null != null) {
            hSprite2.smooth = null;
        }
        var line2: HSprite = hSprite2;
        var v03: Null<Float> = (cast Data.gui.byId.get("co_alphaLine") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v03 == null) {
            throw "Castle - GUI : there is no float value for " + "co_alphaLine";
        }
        line2.alpha = cast(v03, Float);
        var status: Text = Assets.makeText(null, null, true, flow);
        if (!pr.Game.ME.user.itemMeta.canInvestOnItem(data.itemId)) {
            var item: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = Data.item.byId.get(data.itemId);
            var user: User = pr.Game.ME.user;
            if (item.commonProps.reqItem != null && !user.itemMeta.hasUnlockedItem(item.commonProps.reqItem)) {
                status.set_text(GetText.inlineL113(Lang.t, "{Verrouillé@LO} : débloquer \"::name::\"", { _name: Lang.t.get((item.commonProps : Data.Item_commonProps).reqItem.name, null) }));
            } else {
                if ((item : Data.Item).dlc != null) {
                    itemDlc = item.dlc;
                    if (itemDlc != null) {
                        enumFromCdbId = tool.DLC.getEnumFromCdbId(itemDlc);
                        var848 = tool.DLC.installMaskCacheDirty;
                        if (var848) {
                            var75 = 0;
                            var76 = 1;
                            for (var83 in Type.allEnums(tool.DLCId)) {
                                steamId = tool.DLC.getSteamId(var83);
                                isDlcInstalled2 = Api.isDlcInstalled(steamId);
                                if (isDlcInstalled2) {
                                    var75 = var75 | var76;
                                }
                                var76 = var76 << 1;
                            }
                            tool.DLC.installMask = var75;
                            var848 = false;
                            tool.DLC.installMaskCacheDirty = false;
                        }
                        switch (enumFromCdbId) {
                            case RiseOfTheGiant:
                                var848 = tool.DLC.installMask & 1 != 0;
                            case BadSeed:
                                var848 = tool.DLC.installMask & 2 != 0;
                            case FatalFalls:
                                var848 = tool.DLC.installMask & 4 != 0;
                            case TheQueenAndTheSea:
                                var848 = tool.DLC.installMask & 8 != 0;
                            case Purple:
                                var848 = tool.DLC.installMask & 16 != 0;
                        }
                    } else {
                        var848 = true;
                    }
                    var890 = !var848;
                } else {
                    var890 = false;
                }
                if (var890) {
                    dlcEnum = tool.DLC.getEnumFromCdbId(item.dlc);
                    status.set_text(GetText.inlineL113(Lang.t, "{Locked@LO}: requires DLC ::dlcName:: || DLC possession warning", { _dlcName: tool.DLC.getDLCName(dlcEnum) }));
                } else {
                    if (user.itemMeta.countUnlockedItems() < cast(item.commonProps.reqUnlocks, Int)) {
                        n = (cast(item.commonProps.reqUnlocks, Int) : Int) - user.itemMeta.countUnlockedItems();
                        if (n > 1) {
                            status.set_text(GetText.inlineL113(Lang.t, "{Verrouillé@LO} : débloquer ::n:: objets supplémentaires", { _n: n }));
                        } else {
                            status.set_text(GetText.inlineL113(Lang.t, "{Verrouillé@LO} : débloquer 1 objet supplémentaire", null));
                        }
                    }
                }
            }
        } else {
            var group3: Int = (cast Data.item.byId.get(data.itemId) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }).group;
            if (group3 != 9) {
                status.set_text(GetText.inlineL113(Lang.t, "Vous pouvez re-verrouiller les objets indésirables avec le {Mode Personnalisé@LE}.", null));
            }
        }
        return () -> {
        var var6: Int = Std.int(this.get_pixelScale() * 5.0);
        fTitle.set_paddingLeft(var6);
        var var40: Int = Std.int(cast(flow.minHeight, Int) * 0.15);
        fTitle.set_minHeight(var40);
        fTitle.set_verticalAlign(h2d.FlowAlign.Middle);
        var maxWidth2: Int = cast(flow.maxWidth, Int);
        var var49: Int = fTitle.paddingLeft * 2;
        title.maxWidthWanted = maxWidth2 - var49;
        title.onResize();
        title.onResize();
        fTitle.reflow();
        var maxWidth5: Null<Int> = flow.maxWidth;
        var var60: Float = this.get_pixelScale() * 6.0;
        var var61: Int = cast(maxWidth5, Int);
        var var62: Int = Std.int(var60);
        line1.posChanged = true;
        line1.scaleX = var61 - var62;
        var pixelScale: Float = this.get_pixelScale();
        line1.posChanged = true;
        line1.scaleY = pixelScale;
        var var77: Int = Std.int(this.get_pixelScale() * 3.0);
        flow.getProperties(line1).paddingLeft = var77;
        var var84: Int = Std.int(this.get_pixelScale() * 5.0);
        flow.getProperties(desc).paddingLeft = var84;
        var var93: Int = Std.int(cast(flow.minHeight, Int) * 0.4);
        flow.getProperties(desc).minHeight = var93;
        var maxWidth3: Int = cast(flow.maxWidth, Int);
        var var103: Int = flow.getProperties(desc).paddingLeft * 2;
        desc.maxWidthWanted = maxWidth3 - var103;
        desc.onResize();
        desc.onResize();
        var var113: Int = Std.int(this.get_pixelScale() * 5.0);
        fLore.set_paddingLeft(var113);
        var var121: Int = Std.int(cast(flow.minHeight, Int) * 0.25);
        fLore.set_minHeight(var121);
        fLore.set_verticalAlign(h2d.FlowAlign.Bottom);
        var maxWidth6: Int = cast(flow.maxWidth, Int);
        var var132: Int = fLore.paddingLeft * 2;
        lore.maxWidthWanted = maxWidth6 - var132;
        lore.onResize();
        lore.onResize();
        fLore.reflow();
        var maxWidth7: Null<Int> = flow.maxWidth;
        var var144: Float = this.get_pixelScale() * 6.0;
        var var145: Int = cast(maxWidth7, Int);
        var var146: Int = Std.int(var144);
        line2.posChanged = true;
        line2.scaleX = var145 - var146;
        var pixelScale2: Float = this.get_pixelScale();
        line2.posChanged = true;
        line2.scaleY = pixelScale2;
        var var163: Int = Std.int(this.get_pixelScale() * 3.0);
        flow.getProperties(line2).paddingLeft = var163;
        var var171: Int = Std.int(this.get_pixelScale() * 5.0);
        flow.getProperties(status).paddingLeft = var171;
        var var180: Int = Std.int(cast(flow.minHeight, Int) * 0.2);
        flow.getProperties(status).minHeight = var180;
        var maxWidth4: Int = cast(flow.maxWidth, Int);
        var var190: Int = flow.getProperties(status).paddingLeft * 2;
        status.maxWidthWanted = maxWidth4 - var190;
        status.onResize();
        status.onResize();
        return;
    };
    }

    public function makeItem(k: String): tool.InventItem {
        var tries: Int;
        var r: Float;
        var var112: Float;
        var comp: Float;
        var var122: Int;
        var var139: Int;
        var itemGen: ItemGen = new ItemGen(pr.Game.ME.curLevel.map.seed + this.get_itemPops(), pr.Game.ME.isScoring());
        var i: tool.InventItem = tool.InventItem.fromItem(k, null);
        if (this.collectorNpc._level.map.id == "T_Bank" && pr.Game.ME.data.bankReplacedLevel != null) {
            i.setItemLevel((cast Data.level.byId.get(pr.Game.ME.data.bankReplacedLevel) : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).baseLootLevel + 1);
        } else {
            i.setItemLevel(this.collectorNpc._level.map.lootLevel + 1);
        }
        var canReceiveAffixes2: Bool = i.canReceiveAffixes();
        if (canReceiveAffixes2) {
            tries = 50;
            var upFinal: Int = 0;
            var rng: Rand = new Rand(pr.Game.ME.curLevel.map.seed + this.get_itemPops());
            var var77: Int = pr.Game.ME.user.itemMeta.f_getMaxUpgradeLevel() + 1;
            for (up in 1...var77) {
                if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                    if (pr.Game.ME.data.cgData.prctForge[up - 1] >= 0.0) {
                        r = pr.Game.ME.data.cgData.prctForge[up - 1];
                    } else {
                        if (pr.Game.ME.user != null) {
                            r = pr.Game.ME.user.itemMeta.f_getIngameLootRatio(up);
                        } else {
                            r = 0.0;
                        }
                    }
                } else {
                    if (pr.Game.ME.user != null) {
                        r = pr.Game.ME.user.itemMeta.f_getIngameLootRatio(up);
                    } else {
                        r = 0.0;
                    }
                }
                if (r <= 0.0) {
                    continue;
                }
                var112 = (rng.seed * 16807.0) % 2147483647.0;
                rng.seed = var112;
                comp = ((Std.int(var112) & 1073741823) : Int) % 10007 / 10007.0;
                if (r >= comp) {
                    upFinal = up;
                }
            }
            do {
                if (itemGen.generateStats(i, pr.Game.ME.user, upFinal, false, true, false, 0, null)) {
                    break;
                }
                var122 = tries;
                tries--;
            } while (var122 > 0);
            if (i.canReceiveAffix("Colorless")) {
                i.addAffix("Colorless");
            }
        }
        var var45: Bool = i.hasTag("DualWeaponBase");
        if (var45) {
            var otherItem: tool.InventItem = i.createPairedItem();
            otherItem.setItemLevel(i.getRawItemLevel());
            var45 = otherItem.canReceiveAffixes();
            if (var45) {
                tries = 50;
                do {
                    if (itemGen.generateStats(otherItem, pr.Game.ME.user, i.getUpgradeLevel(), false, true, false, 0, null)) {
                        break;
                    }
                    var139 = tries;
                    tries--;
                } while (var139 > 0);
                if (otherItem.canReceiveAffix("Colorless")) {
                    otherItem.addAffix("Colorless");
                }
            }
        }
        return i;
    }

    public function applyEffect(k: String): Void {
        var i1: tool.InventItem;
        var ei: en.inter.ItemDrop;
        var i: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = Data.item.byId.get(k);
        var hero: en.Hero = pr.Game.ME.hero;
        var iGroup: Int = i.group;
        switch (iGroup) {
            case 0, 1, 2, 3, 4, 5, 6, 7:
                if (pr.Game.ME.data.cgData == null || !pr.Game.ME.data.cgData.itemIsLocked(i.id)) {
                    i1 = this.makeItem(k);
                    ei = new en.inter.ItemDrop(pr.Game.ME.curLevel, this.collectorNpc.cx, this.collectorNpc.cy, i1, true, false);
                    ei.init();
                    ei.dx = (0.15 + 0.1 * this.get_itemPops()) * ((this.get_itemPops() : Int) % 2 == 0 ? 1 : -1);
                    ei.dy = -0.45;
                    this.set_itemPops(this.get_itemPops() + 1);
                }
            case 8, 9, 10, 11, 12, 13, 14, 15, 16:
        }
        pr.Game.ME.user.itemMeta.revealAllBaseItems();
        hero.onUnlockItem(k);
    }

    public function updateEntries(): Void {
        for (e in this.metaList.entries) {
            this.updateEntry(e.data, e, false);
        }
    }

    public function unlockedFx(e: ListEntry): Float {
        var fxTile: tool.FxTileCache.FxTile;
        var metaListListFlow: h2d.Flow;
        var x2: Float;
        var p: HParticle;
        var var80: Float;
        var pFps: Int;
        var pFps2: Float;
        var var83: Float;
        var var85: Float;
        var fxTile2: tool.FxTileCache.FxTile;
        var metaListListFlow2: h2d.Flow;
        var x3: Float;
        var var127: Float;
        var pFps3: Int;
        var pFps4: Float;
        var var130: Float;
        var var132: Float;
        var fxTile3: tool.FxTileCache.FxTile;
        var metaListListFlow3: h2d.Flow;
        var x4: Float;
        var pFps5: Int;
        var pFps6: Float;
        var var178: Float;
        var var180: Float;
        var var184: (Void -> Float);
        var var59: ((Float) -> Void);
        Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/upgrade_new_blueprint.wav", hxd.res.Sound) : hxd.res.Sound), null);
        var r: { var hei: Int; var wid: Int; var x: Float; var y: Float; } = this.getEntryRect(e);
        var d: Float = 0.25;
        var c0: Int = 5663480;
        var c1: Int = 7490464;
        var pad: Int = Std.int(this.get_pixelScale() * 10.0);
        var n: Int = 150;
        var finalizeBorder: ((HParticle) -> Void) = (__anon_36508).bind(__ClosureCtx_23726.Ctx(c0, c1, this), _);
        for (i in 0...n) {
            fxTile = new tool.FxTileCache.FxTile(null, Assets.fx.getTileRandom("fxLineWhite", 0.0, 0.0, null, null));
            metaListListFlow = this.metaList.listFlow;
            x2 = metaListListFlow.x;
            p = this.fxPool.alloc(this.fxSb, fxTile, metaListListFlow.x + r.x + pad + (r.wid - pad * 2) * i / (n - 1), r.y, false, null, null);
            finalizeBorder(p);
            var80 = d * i / n;
            pFps = p.fps;
            pFps2 = p.fps;
            var83 = var80 * pFps2;
            var85 = (var80 * pFps2 < 0.0 ? 0.0 : var83);
            p.visible = !p.killed && var85 <= 0.0;
            p.delayF = var85;
            fxTile2 = new tool.FxTileCache.FxTile(null, Assets.fx.getTileRandom("fxLineWhite", 0.0, 0.0, null, null));
            metaListListFlow2 = this.metaList.listFlow;
            x3 = metaListListFlow2.x;
            p = this.fxPool.alloc(this.fxSb, fxTile2, metaListListFlow2.x + r.x + pad + (r.wid - pad * 2) * i / (n - 1), r.y + r.hei, false, null, null);
            finalizeBorder(p);
            var127 = d * i / n;
            pFps3 = p.fps;
            pFps4 = p.fps;
            var130 = var127 * pFps4;
            var132 = (var127 * pFps4 < 0.0 ? 0.0 : var130);
            p.visible = !p.killed && var132 <= 0.0;
            p.delayF = var132;
        }
        n = 5;
        for (i in 0...n) {
            fxTile3 = new tool.FxTileCache.FxTile(null, Assets.fx.getTileRandom("fxLineWhite", 0.0, 0.0, null, null));
            metaListListFlow3 = this.metaList.listFlow;
            x4 = metaListListFlow3.x;
            p = this.fxPool.alloc(this.fxSb, fxTile3, metaListListFlow3.x + r.x + r.wid, r.y + pad + (r.hei - pad * 2) * i / (n - 1), false, null, null);
            p.rotation = 1.57;
            finalizeBorder(p);
            pFps5 = p.fps;
            pFps6 = p.fps;
            var178 = d * pFps6;
            var180 = (d * pFps6 < 0.0 ? 0.0 : var178);
            p.visible = !p.killed && var180 <= 0.0;
            p.delayF = var180;
        }
        var tw2: Tweenie = this.tw;
        var var57: (Void -> Dynamic) = () -> e.content.alpha;
        if (var57 == null) {
            var184 = null;
        } else {
            var184 = () -> cast(var57(), Float);
        }
        var var58: ((Dynamic) -> Void) = (_setV) -> e.content.alpha = cast(_setV, Float);
        var59 = var58;
        var _tween: Tween = Tweenie.inlineL357(tw2, var184, var59, cast 0, 1.0, d * 1000.0);
        return d + 0.75;
    }

    public function updateItemDesc(): Void {
        var var11: ListEntry;
        var var14: ListEntry;
        var var36: ListEntry;
        var var16: ListEntry;
        var var17: (Void -> Void);
        if (this.itemDesc == null) {
            return;
        }
        this.itemDesc.set_visible(true);
        this.itemDesc.content.removeChildren();
        var metaList2: MetaList = this.metaList;
        if (metaList2.entries.length == 0) {
            var11 = null;
        } else {
            if (metaList2.entries[metaList2.selIndex].visible == false) {
                var14 = null;
            } else {
                var14 = metaList2.entries[metaList2.selIndex];
            }
            var11 = var14;
        }
        if (var11 != null) {
            var metaList3: MetaList = this.metaList;
            if (metaList3.entries.length == 0) {
                var36 = null;
            } else {
                if (metaList3.entries[metaList3.selIndex].visible == false) {
                    var16 = null;
                } else {
                    var16 = metaList3.entries[metaList3.selIndex];
                }
                var36 = var16;
            }
            var17 = this.makeDesc(var36.data, this.itemDesc.content);
        } else {
            var17 = null;
        }
        this.itemDesc.resizeContent = var17;
        this.itemDesc.onResize();
    }

    public function getEntryRect(e: ListEntry): { var hei: Int; var wid: Int; var x: Float; var y: Float; } {
        return { x: this.metaList.borderWidth + e.x, y: this.metaList.listFlow.y + this.metaList.borderHeight + e.y, wid: e.get_wid(), hei: e.get_hei() };
    }

    public function tryInvest(): Int {
        var entry: ListEntry;
        var var10: ListEntry;
        var var28: Bool;
        var var94: CdInst;
        var var119: (Void -> Float);
        var var60: ((Float) -> Void);
        var var126: (Void -> Float);
        var var128: ((Float) -> Void);
        var var139: (Void -> Float);
        var var141: ((Float) -> Void);
        var var149: (Void -> Float);
        var var151: ((Float) -> Void);
        if (this.metaList.nVisibleEntries == 0) {
            return 0;
        }
        var metaList2: MetaList = this.metaList;
        if (metaList2.entries.length == 0) {
            entry = null;
        } else {
            if (metaList2.entries[metaList2.selIndex].visible == false) {
                var10 = null;
            } else {
                var10 = metaList2.entries[metaList2.selIndex];
            }
            entry = var10;
        }
        var itemData: tool.ItemMetaManager.ItemProgress = entry.data;
        var itemId: String = entry.data.itemId;
        if (!this.canInvest(entry.data)) {
            return 0;
        }
        var done: Bool = pr.Game.ME.user.itemMeta.investOnItemProgress(itemId);
        pr.Game.ME.hero.substractCells(1);
        var cd2: Cooldown = this.cd;
        var var82: Float = 0.05 * this.cd.baseFps;
        if (cd2.fastCheck.exists(50331648)) {
            var28 = true;
        } else {
            var var30: Float = Math.ffloor(var82 * 1000.0);
            var30 /= 1000.0;
            var var32: CdInst = cd2._getCdObject(50331648);
            if (var32 == null || var30 >= var32.frames || !false) {
                if (var30 <= 0.0) {
                    if (var32 != null) {
                        cd2.cdList.remove(var32);
                        var32.frames = 0.0;
                        var32.cb = null;
                        cd2.fastCheck.remove(var32.k);
                    }
                } else {
                    cd2.fastCheck.set(50331648, true);
                    if (var32 != null) {
                        var32.frames = var30;
                    } else {
                        cd2.cdList.push(new CdInst(50331648, var30));
                    }
                }
                if (null != null) {
                    if (var30 <= 0.0) {
                        (null : () -> Dynamic)();
                    } else {
                        var94 = cd2._getCdObject(50331648);
                        if (var94 == null) {
                            throw 'cannot bind onComplete(${50331648}): cooldown ${50331648} isn\'t running';
                        }
                        var94.cb = null;
                    }
                }
            }
            var28 = false;
        }
        if (!var28 || done) {
            var sb: Bar = entry.stateBar;
            var from: h2d.col.Point = this.root.globalToLocal(this.cellCount.icon.localToGlobal(null));
            var to: h2d.col.Point = this.root.globalToLocal(sb.localToGlobal(null));
            var tx: Float = to.x + sb.padX + sb.innerWid * sb.primaryPos.to;
            var icon: h2d.Bitmap = new h2d.Bitmap(Assets.gameElements.getTile("cell", 0, 0.0, 0.0, null), null);
            var pixelScale: Float = this.get_pixelScale();
            icon.posChanged = true;
            icon.scaleX = pixelScale;
            icon.posChanged = true;
            icon.scaleY = pixelScale;
            icon.blendMode = h2d.BlendMode.Add;
            this.root.addChildAt(icon, 10);
            icon.posChanged = true;
            icon.x = from.x;
            icon.posChanged = true;
            icon.y = from.y;
            var tw2: Tweenie = this.tw;
            var var58: (Void -> Dynamic) = () -> icon.scaleX;
            if (var58 == null) {
                var119 = null;
            } else {
                var119 = () -> cast(var58(), Float);
            }
            var var59: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        icon.posChanged = true;
        icon.scaleX = cast(_setV, Float);
    };
            var60 = var59;
            var _tween: Tween = Tweenie.inlineL357(tw2, var119, var60, null, icon.scaleX * 0.5, 100.0);
            var tw3: Tweenie = this.tw;
            var var125: (Void -> Dynamic) = () -> icon.scaleY;
            if (var125 == null) {
                var126 = null;
            } else {
                var126 = () -> cast(var125(), Float);
            }
            var var127: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        icon.posChanged = true;
        icon.scaleY = cast(_setV, Float);
    };
            var128 = var127;
            _tween = Tweenie.inlineL357(tw3, var126, var128, null, icon.scaleY * 0.5, 100.0);
            var tw4: Tweenie = this.tw;
            var var138: (Void -> Dynamic) = () -> icon.x;
            if (var138 == null) {
                var139 = null;
            } else {
                var139 = () -> cast(var138(), Float);
            }
            var var140: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        icon.posChanged = true;
        icon.x = cast(_setV, Float);
    };
            var141 = var140;
            _tween = Tweenie.inlineL357(tw4, var139, var141, null, tx, 100.0);
            var tw5: Tweenie = this.tw;
            var var148: (Void -> Dynamic) = () -> icon.y;
            if (var148 == null) {
                var149 = null;
            } else {
                var149 = () -> cast(var148(), Float);
            }
            var var150: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        icon.posChanged = true;
        icon.y = cast(_setV, Float);
    };
            var151 = var150;
            _tween = Tweenie.inlineL357(tw5, var149, var151, null, to.y, 100.0);
            var tween: Tween = _tween;
            if (done) {
                this.controller.manualLock = true;
            }
            _tween.onEnd = (__anon_36519).bind(__ClosureCtx_23733.Ctx(entry, itemData, done, sb, icon, this));
        }
        return (done ? 2 : 1);
    }

    public function completeFx(data: tool.ItemMetaManager.ItemProgress): Float {
        var var8: ListEntry;
        var var12: ListEntry;
        var fxTile: tool.FxTileCache.FxTile;
        var var78: Float;
        var rY: Float;
        var var82: Float;
        var var83: Float;
        var p: HParticle;
        var pixelScale: Float;
        var var104: Float;
        var var119: Float;
        var var124: Float;
        var pFps: Int;
        var pFps2: Float;
        var var127: Float;
        var var129: Float;
        var fxTile3: tool.FxTileCache.FxTile;
        var var174: Float;
        var pFps3: Int;
        var pFps4: Float;
        var var177: Float;
        var var179: Float;
        var fxTile2: tool.FxTileCache.FxTile;
        var var222: Float;
        var pFps5: Int;
        var pFps6: Float;
        var var225: Float;
        var var227: Float;
        var fxTile4: tool.FxTileCache.FxTile;
        var pFps7: Int;
        var pFps8: Float;
        var var268: Float;
        var var270: Float;
        var metaList2: MetaList = this.metaList;
        if (metaList2.entries.length == 0) {
            var8 = null;
        } else {
            if (metaList2.entries[metaList2.selIndex].visible == false) {
                var12 = null;
            } else {
                var12 = metaList2.entries[metaList2.selIndex];
            }
            var8 = var12;
        }
        var r: { var hei: Int; var wid: Int; var x: Float; var y: Float; } = this.getEntryRect(var8);
        var d: Float = 0.38;
        var c0: Int = 7395836;
        var c1: Int = 13391904;
        var pad: Float = 3.0 * this.get_pixelScale();
        var n: Int = 150;
        var j: Int = 0;
        while (j < 5) {
            j++;
            for (i in 0...n) {
                fxTile = new tool.FxTileCache.FxTile(null, Assets.fx.getTileRandom("fxDotLarge", 0.0, 0.0, null, null));
                var78 = r.x + pad + (r.wid - 40 - pad * 2.0) * i / (n - 1);
                rY = r.y;
                var82 = r.hei - pad;
                var83 = Math.random() * (var82 - pad);
                p = this.fxPool.alloc(this.fxSb, fxTile, var78, rY + (pad + var83), false, null, null);
                p.setFadeS(0.3 + Math.random() * 0.10000000000000003, 0.0, 0.2 + Math.random() * 0.09999999999999998);
                p.colorAnimS(c0, c1, 0.3 + Math.random() * 0.5);
                pixelScale = this.get_pixelScale();
                var104 = 1.0 + Math.random();
                p.scaleX = p.scaleY = pixelScale * var104;
                p.scaleMul = 0.97 + Math.random() * 0.020000000000000018;
                p.set_lifeS(0.4);
                p.dx = Math.random() * 3.0;
                var119 = Math.random() * 0.010000000000000009;
                p.frictX = p.frictY = 0.97 + var119;
                var124 = d * i / n;
                pFps = p.fps;
                pFps2 = p.fps;
                var127 = var124 * pFps2;
                var129 = (var124 * pFps2 < 0.0 ? 0.0 : var127);
                p.visible = !p.killed && var129 <= 0.0;
                p.delayF = var129;
            }
        }
        pad = 10.0 * this.get_pixelScale();
        n = 150;
        var finalizeBorder: ((HParticle) -> Void) = (__anon_36520).bind(__ClosureCtx_23726.Ctx(c0, c1, this), _);
        for (i1 in 0...n) {
            fxTile3 = new tool.FxTileCache.FxTile(null, Assets.fx.getTileRandom("fxLineWhite", 0.0, 0.0, null, null));
            p = this.fxPool.alloc(this.fxSb, fxTile3, r.x + r.wid - pad - (r.wid - pad * 2.0) * i1 / (n - 1), r.y, false, null, null);
            finalizeBorder(p);
            var174 = d * i1 / n;
            pFps3 = p.fps;
            pFps4 = p.fps;
            var177 = var174 * pFps4;
            var179 = (var174 * pFps4 < 0.0 ? 0.0 : var177);
            p.visible = !p.killed && var179 <= 0.0;
            p.delayF = var179;
            fxTile2 = new tool.FxTileCache.FxTile(null, Assets.fx.getTileRandom("fxLineWhite", 0.0, 0.0, null, null));
            p = this.fxPool.alloc(this.fxSb, fxTile2, r.x + r.wid - pad - (r.wid - pad * 2.0) * i1 / (n - 1), r.y + r.hei, false, null, null);
            finalizeBorder(p);
            var222 = d * i1 / n;
            pFps5 = p.fps;
            pFps6 = p.fps;
            var225 = var222 * pFps6;
            var227 = (var222 * pFps6 < 0.0 ? 0.0 : var225);
            p.visible = !p.killed && var227 <= 0.0;
            p.delayF = var227;
        }
        n = 5;
        for (i in 0...n) {
            fxTile4 = new tool.FxTileCache.FxTile(null, Assets.fx.getTileRandom("fxLineWhite", 0.0, 0.0, null, null));
            p = this.fxPool.alloc(this.fxSb, fxTile4, r.x, r.y + pad + (r.hei - pad * 2.0) * i / (n - 1), false, null, null);
            p.rotation = 1.57;
            finalizeBorder(p);
            pFps7 = p.fps;
            pFps8 = p.fps;
            var268 = d * pFps8;
            var270 = (d * pFps8 < 0.0 ? 0.0 : var268);
            p.visible = !p.killed && var270 <= 0.0;
            p.delayF = var270;
        }
        return 1.1;
    }

    public function onComplete(data: tool.ItemMetaManager.ItemProgress): Void {
        this.controller.manualLock = true;
        var t: Float = this.completeFx(data);
        this.delayer.addS(null, (__anon_36521).bind(__ClosureCtx_23736.Ctx(data, this)), t);
        this.applyEffect(data.itemId);
    }

    public function investAutoFire(): Bool {
        var var36: Float;
        var var63: CdInst;
        var var109: CdInst;
        if (this.cd.fastCheck.exists(62914560)) {
            return false;
        }
        var cd3: Cooldown = this.cd;
        var cd2: Cooldown = this.cd;
        if (this.cd.fastCheck.exists(67108864)) {
            var var31: Float = this.adds / 30.0;
            var36 = 0.06 * (1.0 - 0.95 * (var31 < 0.0 ? 0.0 : (var31 > 1.0 ? 1.0 : var31)));
        } else {
            var36 = 0.2;
        }
        var var44: Float = Math.ffloor(var36 * cd2.baseFps * 1000.0) / 1000.0;
        var var17: CdInst = cd3._getCdObject(62914560);
        if (var17 == null || var44 >= var17.frames || !false) {
            if (var44 <= 0.0) {
                if (var17 != null) {
                    cd3.cdList.remove(var17);
                    var17.frames = 0.0;
                    var17.cb = null;
                    cd3.fastCheck.remove(var17.k);
                }
            } else {
                cd3.fastCheck.set(62914560, true);
                if (var17 != null) {
                    var17.frames = var44;
                } else {
                    cd3.cdList.push(new CdInst(62914560, var44));
                }
            }
            if (null != null) {
                if (var44 <= 0.0) {
                    (null : () -> Dynamic)();
                } else {
                    var63 = cd3._getCdObject(62914560);
                    if (var63 == null) {
                        throw 'cannot bind onComplete(${62914560}): cooldown ${62914560} isn\'t running';
                    }
                    var63.cb = null;
                }
            }
        }
        var cd4: Cooldown = this.cd;
        var var85: Float = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
        var var88: CdInst = cd4._getCdObject(67108864);
        if (var88 == null || var85 >= var88.frames || !false) {
            if (var85 <= 0.0) {
                if (var88 != null) {
                    cd4.cdList.remove(var88);
                    var88.frames = 0.0;
                    var88.cb = null;
                    cd4.fastCheck.remove(var88.k);
                }
            } else {
                cd4.fastCheck.set(67108864, true);
                if (var88 != null) {
                    var88.frames = var85;
                } else {
                    cd4.cdList.push(new CdInst(67108864, var85));
                }
            }
            if (null != null) {
                if (var85 <= 0.0) {
                    (null : () -> Dynamic)();
                } else {
                    var109 = cd4._getCdObject(67108864);
                    if (var109 == null) {
                        throw 'cannot bind onComplete(${67108864}): cooldown ${67108864} isn\'t running';
                    }
                    var109.cb = null;
                }
            }
        }
        this.adds++;
        return true;
    }

    public function getAddsPerFrame(): Int {
        if (this.adds >= 50) {
            return 3;
        }
        return (this.adds >= 15 ? 2 : 1);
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
        this.fxPool.dispose();
        this.fxPool = null;
        CollectorPanel.ME = null;
    }

    public function close(): Void {
        var var7: (Void -> Float);
        var var9: ((Float) -> Void);
        var var40: (Void -> Float);
        var var42: ((Float) -> Void);
        var var46: Int;
        if (this.controller != null) {
            this.controller.dispose();
        }
        this.controller = null;
        var tw2: Tweenie = this.tw;
        var var6: (Void -> Dynamic) = () -> this.fControlLabel.alpha;
        if (var6 == null) {
            var7 = null;
        } else {
            var7 = () -> cast(var6(), Float);
        }
        var var8: ((Dynamic) -> Void) = (_setV) -> this.fControlLabel.alpha = cast(_setV, Float);
        var9 = var8;
        var _tween: Tween = Tweenie.inlineL357(tw2, var7, var9, null, 0.0, 100.0);
        var tw3: Tweenie = this.tw;
        var var39: (Void -> Dynamic) = () -> this.mainFlow.y;
        if (var39 == null) {
            var40 = null;
        } else {
            var40 = () -> cast(var39(), Float);
        }
        var var41: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0MainFlow: FlowBox = this.mainFlow;
        arg0MainFlow.posChanged = true;
        arg0MainFlow.y = cast(_setV, Float);
    };
        var42 = var41;
        var mainFlowY: Float = this.mainFlow.y;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var46 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var46 = hxd.Window.getInstance().get_height();
        }
        _tween = tw3.create_(var40, var42, null, mainFlowY - var46, TType.TBurnIn, 150.0);
        this.mainFlowTween = _tween;
        this.mainFlowTween.onEnd = function() {
        this.mainFlowTween = null;
        this.destroyed = true;
    };
        Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_back.wav", hxd.res.Sound) : hxd.res.Sound), null);
        if (pr.Game.ME != null && !pr.Game.ME.destroyed) {
            pr.Game.ME.resume();
        }
        if (this.collectorNpc != null) {
            this.collectorNpc.onPanelClose();
        }
    }

    public function onValidate(): Void {
        var r: Int;
        var cd2: Cooldown;
        var var44: Float;
        var var15: Bool;
        var var48: Float;
        var var19: CdInst;
        var var67: CdInst;
        var metaList2: MetaList;
        var var38: ListEntry;
        var var41: ListEntry;
        var cd3: Cooldown;
        var var105: Float;
        var var106: (Void -> Void);
        var var111: Float;
        var var112: Float;
        var var114: CdInst;
        var metaList3: MetaList;
        var var139: ListEntry;
        var var42: ListEntry;
        var var154: Bool;
        var metaList4: MetaList;
        var var160: ListEntry;
        var var168: ListEntry;
        var cpBaseX2: Float;
        var var177: CdInst;
        var cd4: Cooldown;
        var var197: Float;
        var var201: Bool;
        var var207: Float;
        var var210: CdInst;
        var var231: CdInst;
        if (this.investAutoFire()) {
            var n: Int = 0;
            var addsPerFrame: Int = this.getAddsPerFrame();
            while (n < addsPerFrame) {
                n++;
                r = this.tryInvest();
                if (r > 0) {
                    this.cellCount.update();
                    cd2 = this.cd;
                    var44 = 0.066 * this.cd.baseFps;
                    if (cd2.fastCheck.exists(71303168)) {
                        var15 = true;
                    } else {
                        var48 = Math.ffloor(var44 * 1000.0) / 1000.0;
                        var19 = cd2._getCdObject(71303168);
                        if (var19 == null || var48 >= var19.frames || !false) {
                            if (var48 <= 0.0) {
                                if (var19 != null) {
                                    cd2.cdList.remove(var19);
                                    var19.frames = 0.0;
                                    var19.cb = null;
                                    cd2.fastCheck.remove(var19.k);
                                }
                            } else {
                                cd2.fastCheck.set(71303168, true);
                                if (var19 != null) {
                                    var19.frames = var48;
                                } else {
                                    cd2.cdList.push(new CdInst(71303168, var48));
                                }
                            }
                            if (null != null) {
                                if (var48 <= 0.0) {
                                    (null : () -> Dynamic)();
                                } else {
                                    var67 = cd2._getCdObject(71303168);
                                    if (var67 == null) {
                                        throw 'cannot bind onComplete(${71303168}): cooldown ${71303168} isn\'t running';
                                    }
                                    var67.cb = null;
                                }
                            }
                        }
                        var15 = false;
                    }
                    if (!var15) {
                        Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/upgrade_invest.wav", hxd.res.Sound) : hxd.res.Sound), null);
                    }
                    if (r >= 2) {
                        break;
                    }
                } else {
                    if (!this.cd.fastCheck.exists(75497472)) {
                        metaList2 = this.metaList;
                        if (metaList2.entries.length == 0) {
                            var38 = null;
                        } else {
                            if (metaList2.entries[metaList2.selIndex].visible == false) {
                                var41 = null;
                            } else {
                                var41 = metaList2.entries[metaList2.selIndex];
                            }
                            var38 = var41;
                        }
                        this.cpBaseX = var38.x;
                        cd3 = this.cd;
                        var105 = 0.4 * this.cd.baseFps;
                        var106 = function() {
        var var6: ListEntry;
        var cd2: ListEntry;
        var var26: Bool;
        var var32: ListEntry;
        var var40: ListEntry;
        if (this.metaList != null) {
            var arg0MetaList: MetaList = this.metaList;
            if (arg0MetaList.entries.length == 0) {
                var6 = null;
            } else {
                if (arg0MetaList.entries[arg0MetaList.selIndex].visible == false) {
                    cd2 = null;
                } else {
                    cd2 = arg0MetaList.entries[arg0MetaList.selIndex];
                }
                var6 = cd2;
            }
            var26 = var6 != null;
        } else {
            var26 = false;
        }
        if (var26) {
            var arg0MetaList2: MetaList = this.metaList;
            if (arg0MetaList2.entries.length == 0) {
                var32 = null;
            } else {
                if (arg0MetaList2.entries[arg0MetaList2.selIndex].visible == false) {
                    var40 = null;
                } else {
                    var40 = arg0MetaList2.entries[arg0MetaList2.selIndex];
                }
                var32 = var40;
            }
            var arg0CpBaseX: Float = this.cpBaseX;
            var32.posChanged = true;
            var32.x = arg0CpBaseX;
        }
    };
                        var111 = Math.ffloor(var105 * 1000.0) / 1000.0;
                        var112 = var111;
                        var114 = cd3._getCdObject(75497472);
                        if (var114 == null || var111 >= var114.frames || !false) {
                            if (var111 <= 0.0) {
                                if (var114 != null) {
                                    cd3.cdList.remove(var114);
                                    var114.frames = 0.0;
                                    var114.cb = null;
                                    cd3.fastCheck.remove(var114.k);
                                }
                            } else {
                                cd3.fastCheck.set(75497472, true);
                                if (var114 != null) {
                                    var114.frames = var111;
                                } else {
                                    cd3.cdList.push(new CdInst(75497472, var111));
                                }
                            }
                            if (var106 != null) {
                                if (var112 <= 0.0) {
                                    if (this.metaList != null) {
                                        metaList3 = this.metaList;
                                        if (metaList3.entries.length == 0) {
                                            var139 = null;
                                        } else {
                                            if (metaList3.entries[metaList3.selIndex].visible == false) {
                                                var42 = null;
                                            } else {
                                                var42 = metaList3.entries[metaList3.selIndex];
                                            }
                                            var139 = var42;
                                        }
                                        var154 = var139 != null;
                                    } else {
                                        var154 = false;
                                    }
                                    if (var154) {
                                        metaList4 = this.metaList;
                                        if (metaList4.entries.length == 0) {
                                            var160 = null;
                                        } else {
                                            if (metaList4.entries[metaList4.selIndex].visible == false) {
                                                var168 = null;
                                            } else {
                                                var168 = metaList4.entries[metaList4.selIndex];
                                            }
                                            var160 = var168;
                                        }
                                        cpBaseX2 = this.cpBaseX;
                                        var160.posChanged = true;
                                        var160.x = cpBaseX2;
                                    }
                                } else {
                                    var177 = cd3._getCdObject(75497472);
                                    if (var177 == null) {
                                        throw 'cannot bind onComplete(${75497472}): cooldown ${75497472} isn\'t running';
                                    }
                                    var177.cb = var106;
                                }
                            }
                        }
                    }
                    cd4 = this.cd;
                    var197 = 0.1 * this.cd.baseFps;
                    if (cd4.fastCheck.exists(79691776)) {
                        var201 = true;
                    } else {
                        var207 = Math.ffloor(var197 * 1000.0) / 1000.0;
                        var210 = cd4._getCdObject(79691776);
                        if (var210 == null || var207 >= var210.frames || !false) {
                            if (var207 <= 0.0) {
                                if (var210 != null) {
                                    cd4.cdList.remove(var210);
                                    var210.frames = 0.0;
                                    var210.cb = null;
                                    cd4.fastCheck.remove(var210.k);
                                }
                            } else {
                                cd4.fastCheck.set(79691776, true);
                                if (var210 != null) {
                                    var210.frames = var207;
                                } else {
                                    cd4.cdList.push(new CdInst(79691776, var207));
                                }
                            }
                            if (null != null) {
                                if (var207 <= 0.0) {
                                    (null : () -> Dynamic)();
                                } else {
                                    var231 = cd4._getCdObject(79691776);
                                    if (var231 == null) {
                                        throw 'cannot bind onComplete(${79691776}): cooldown ${79691776} isn\'t running';
                                    }
                                    var231.cb = null;
                                }
                            }
                        }
                        var201 = false;
                    }
                    if (!var201) {
                        Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_error2.wav", hxd.res.Sound) : hxd.res.Sound), cast 1);
                    }
                    break;
                }
            }
        }
    }

    public override function onResize(): Void {
        var var46: Int;
        var var111: Int;
        var var134: Int;
        super.onResize();
        var leftRightRatio: Float = 0.6;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var46 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var46 = hxd.Window.getInstance().get_width();
        }
        var var47: Float = var46 * 0.85;
        var totalWidth: Int = Std.int(var47);
        var leftWidth: Int = Math.ceil(totalWidth * leftRightRatio);
        var rightWidth: Int = Math.ceil(totalWidth - leftWidth);
        var height: Int = Std.int(this.fControlLabel.y * 0.9);
        this.title.onResize();
        var separator2: HSprite = this.separator;
        separator2.posChanged = true;
        separator2.scaleX = totalWidth;
        var separator3: HSprite = this.separator;
        var pixelScale: Float = this.get_pixelScale();
        separator3.posChanged = true;
        separator3.scaleY = pixelScale;
        this.mainFlow.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        var var64: Int = Std.int(this.get_pixelScale() * 5.0);
        this.mainFlow.getProperties(this.title).paddingBottom = var64;
        var title2: Text = this.title;
        var subHeight: Int = Std.int(height - Std.int(title2.get_textHeight() * title2.scaleY) - Std.int(this.get_pixelScale() * 7.0));
        this.subFlow.set_horizontalSpacing(Std.int(this.get_pixelScale() * 4.0));
        this.leftFlow.set_minWidth(this.leftFlow.set_maxWidth(leftWidth - (this.subFlow.horizontalSpacing >> 1)));
        this.leftFlow.set_minHeight(this.leftFlow.set_maxHeight(subHeight));
        this.rightFlow.set_minWidth(this.rightFlow.set_maxWidth(rightWidth - (this.subFlow.horizontalSpacing >> 1)));
        this.rightFlow.set_minHeight(this.rightFlow.set_maxHeight(subHeight));
        this.metaList.onResize();
        this.cellCount.onResize();
        this.itemDesc.onResize();
        this.subFlow.reflow();
        this.mainFlow.reflow();
        if (this.mainFlowTween != null) {
            var mainFlow2: FlowBox = this.mainFlow;
            if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
                var111 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
            } else {
                var111 = hxd.Window.getInstance().get_width();
            }
            var var41: Float = Std.int(var111 - this.mainFlow.get_outerWidth()) >> 1;
            var var125: Int = Std.int(this.fControlLabel.y - this.mainFlow.get_outerHeight()) >> 1;
            mainFlow2.posChanged = true;
            mainFlow2.x = var41;
            mainFlow2.posChanged = true;
            mainFlow2.y = var125;
        } else {
            var mainFlow3: FlowBox = this.mainFlow;
            if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
                var134 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
            } else {
                var134 = hxd.Window.getInstance().get_width();
            }
            var var139: Float = var134 - this.mainFlow.get_outerWidth();
            var var142: Int = Std.int(var139) >> 1;
            mainFlow3.posChanged = true;
            mainFlow3.x = var142;
            mainFlow3.posChanged = true;
            mainFlow3.y = this.mainFlow.y;
        }
    }

    public override function update(): Void {
        var parent2: tool.Controller;
        var var96: Int;
        var var104: Bool;
        var var108: Int;
        var var22: Bool;
        var var120: Int;
        var var24: Bool;
        var var130: Bool;
        var metaList4: MetaList;
        var var140: Bool;
        var var141: Int;
        var var142: Int;
        var entriesLength: Int;
        var controller2: tool.Controller.ControllerAccess;
        var parent3: tool.Controller;
        var var187: Int;
        var var197: Bool;
        var var201: Int;
        var var33: Bool;
        var var213: Int;
        var var34: Bool;
        var var223: Bool;
        var var243: Bool;
        var var248: Bool;
        var controller5: tool.Controller.ControllerAccess;
        var parent4: tool.Controller;
        var var290: Int;
        var var300: Bool;
        var var304: Int;
        var var314: Bool;
        var var318: Int;
        var var37: Bool;
        var var328: Bool;
        var var350: Bool;
        var cd2: Cooldown;
        var cdList2: Array<CdInst>;
        var k2: Int;
        var metaList2: MetaList;
        var var368: ListEntry;
        var var45: ListEntry;
        var cd3: Cooldown;
        var var398: Float;
        var var401: CdInst;
        var var420: CdInst;
        var cd4: Cooldown;
        var var445: Float;
        var var448: CdInst;
        var var469: CdInst;
        var metaList5: MetaList;
        var var488: Bool;
        var var492: Int;
        var var493: Int;
        var entriesLength2: Int;
        var controller6: tool.Controller.ControllerAccess;
        var parent5: tool.Controller;
        var var544: Int;
        var var554: Bool;
        var var558: Int;
        var var568: Bool;
        var var572: Int;
        var var51: Bool;
        var var582: Bool;
        var var602: Bool;
        var var609: Bool;
        var controller7: tool.Controller.ControllerAccess;
        var parent6: tool.Controller;
        var var651: Int;
        var var661: Bool;
        var var665: Int;
        var var675: Bool;
        var var679: Int;
        var var52: Bool;
        var var689: Bool;
        var var711: Bool;
        var cd5: Cooldown;
        var cdList3: Array<CdInst>;
        var k3: Int;
        var metaList3: MetaList;
        var var733: ListEntry;
        var var742: ListEntry;
        var cd6: Cooldown;
        var var768: Float;
        var var771: CdInst;
        var var792: CdInst;
        var cd7: Cooldown;
        var var818: Float;
        var var821: CdInst;
        var var842: CdInst;
        var controller8: tool.Controller.ControllerAccess;
        var parent7: tool.Controller;
        var var899: Int;
        var var909: Bool;
        var var913: Int;
        var var923: Bool;
        var var927: Int;
        var var937: Bool;
        var var938: Bool;
        var var958: Bool;
        var controller3: tool.Controller.ControllerAccess;
        var parent8: tool.Controller;
        var var1000: Int;
        var var1010: Bool;
        var var1014: Int;
        var var1024: Bool;
        var var1028: Int;
        var var53: Bool;
        var var1038: Bool;
        var var1058: Bool;
        var var1061: Bool;
        var cd8: Cooldown;
        var cdList4: Array<CdInst>;
        var k4: Int;
        var controller9: tool.Controller.ControllerAccess;
        var parent9: tool.Controller;
        var var1121: Int;
        var var1131: Bool;
        var var1135: Int;
        var var1145: Bool;
        var var1149: Int;
        var var1159: Bool;
        var var1160: Bool;
        var controller10: tool.Controller.ControllerAccess;
        var parent10: tool.Controller;
        var var1205: Int;
        var var1215: Bool;
        var var1219: Int;
        var var1229: Bool;
        var var1233: Int;
        var var1243: Bool;
        var var1244: Bool;
        var var1253: Bool;
        var metaList6: MetaList;
        var var1260: ListEntry;
        var var1269: ListEntry;
        var cd9: Cooldown;
        var cdList5: Array<CdInst>;
        var k5: Int;
        var parent11: tool.Controller;
        var var1335: Int;
        var var1345: Bool;
        var var1349: Int;
        var var1359: Bool;
        var var1363: Int;
        var var1373: Bool;
        var var1374: Bool;
        var filterEntries2: Bool;
        var var54: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var var1400: String;
        var get2: String;
        var var1411: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
        super.update();
        if (!this.metaList.isBatchProcessingDone) {
            this.metaList.processEntriesBatch();
        }
        this.cm.update(this.tmod);
        this.fxPool.update(this.tmod * 0.5, null);
        if (this.controller != null) {
            var controller4: tool.Controller.ControllerAccess = this.controller;
            if (!controller4.manualLock && !controller4.parent.isLocked && (controller4.parent.exclusiveId == null || controller4.parent.exclusiveId == controller4.id) && !(Sys.time() < controller4.parent.suspendTimer)) {
                parent2 = controller4.parent;
                if (!parent2.padIsPressed(parent2.get_bindings().padA[16]) && !parent2.padIsPressed(parent2.get_bindings().padB[16]) && !parent2.padIsPressed(parent2.get_bindings().padC[16])) {
                    var96 = parent2.get_bindings().primary[16];
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var96 >= 0) {
                        var104 = hxd.Key.isPressed(var96);
                    } else {
                        var104 = false;
                    }
                    if (!var104) {
                        var108 = parent2.get_bindings().secondary[16];
                        if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var108 >= 0) {
                            var22 = hxd.Key.isPressed(var108);
                        } else {
                            var22 = false;
                        }
                    } else {
                        var22 = true;
                    }
                    if (!var22) {
                        var120 = parent2.get_bindings().third[16];
                        if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var120 >= 0) {
                            var24 = hxd.Key.isPressed(var120);
                        } else {
                            var24 = false;
                        }
                        var130 = var24;
                    } else {
                        var130 = true;
                    }
                } else {
                    var130 = true;
                }
            } else {
                var130 = false;
            }
            if (var130) {
                this.close();
                return;
            }
            if (this.metaList.nVisibleEntries != 0) {
                metaList4 = this.metaList;
                if (metaList4.nVisibleEntries == 0) {
                    var140 = false;
                } else {
                    var141 = 0;
                    var142 = 0;
                    entriesLength = metaList4.entries.length;
                    while (var142 < entriesLength) {
                        var142++;
                        if (metaList4.entries[var141].visible) {
                            break;
                        }
                        var141++;
                    }
                    var140 = metaList4.selIndex == var141;
                }
                if (!var140) {
                    controller2 = this.controller;
                    if (!controller2.manualLock && !controller2.parent.isLocked && (controller2.parent.exclusiveId == null || controller2.parent.exclusiveId == controller2.id) && !(Sys.time() < controller2.parent.suspendTimer)) {
                        parent3 = controller2.parent;
                        if (!parent3.padIsDown(parent3.get_bindings().padA[10]) && !parent3.padIsDown(parent3.get_bindings().padB[10]) && !parent3.padIsDown(parent3.get_bindings().padC[10])) {
                            var187 = parent3.get_bindings().primary[10];
                            if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var187 >= 0) {
                                var197 = hxd.Key.isDown(var187);
                            } else {
                                var197 = false;
                            }
                            if (!var197) {
                                var201 = parent3.get_bindings().secondary[10];
                                if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var201 >= 0) {
                                    var33 = hxd.Key.isDown(var201);
                                } else {
                                    var33 = false;
                                }
                            } else {
                                var33 = true;
                            }
                            if (!var33) {
                                var213 = parent3.get_bindings().third[10];
                                if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var213 >= 0) {
                                    var34 = hxd.Key.isDown(var213);
                                } else {
                                    var34 = false;
                                }
                                var223 = var34;
                            } else {
                                var223 = true;
                            }
                        } else {
                            var223 = true;
                        }
                        var243 = var223 || parent3.padIsDown(parent3.defaultInputsForDir(10)[0]) || parent3.padIsDown(parent3.defaultInputsForDir(10)[1]);
                    } else {
                        var243 = false;
                    }
                    var248 = var243 && !this.cd.fastCheck.exists(54525952);
                } else {
                    controller5 = this.controller;
                    if (!controller5.manualLock && !controller5.parent.isLocked && (controller5.parent.exclusiveId == null || controller5.parent.exclusiveId == controller5.id) && !(Sys.time() < controller5.parent.suspendTimer)) {
                        parent4 = controller5.parent;
                        if (!parent4.padIsPressed(parent4.get_bindings().padA[10]) && !parent4.padIsPressed(parent4.get_bindings().padB[10]) && !parent4.padIsPressed(parent4.get_bindings().padC[10])) {
                            var290 = parent4.get_bindings().primary[10];
                            if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var290 >= 0) {
                                var300 = hxd.Key.isPressed(var290);
                            } else {
                                var300 = false;
                            }
                            if (!var300) {
                                var304 = parent4.get_bindings().secondary[10];
                                if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var304 >= 0) {
                                    var314 = hxd.Key.isPressed(var304);
                                } else {
                                    var314 = false;
                                }
                            } else {
                                var314 = true;
                            }
                            if (!var314) {
                                var318 = parent4.get_bindings().third[10];
                                if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var318 >= 0) {
                                    var37 = hxd.Key.isPressed(var318);
                                } else {
                                    var37 = false;
                                }
                                var328 = var37;
                            } else {
                                var328 = true;
                            }
                        } else {
                            var328 = true;
                        }
                        var248 = var328 || parent4.padIsPressed(parent4.defaultInputsForDir(10)[0]) || parent4.padIsPressed(parent4.defaultInputsForDir(10)[1]);
                    } else {
                        var248 = false;
                    }
                }
                if (var248) {
                    var350 = Math.isNaN(this.cpBaseX);
                    if (!var350) {
                        cd2 = this.cd;
                        for (var40 in cd2.cdList) {
                            if (var40.k == 75497472) {
                                cdList2 = cast cd2.cdList;
                                cd2.cdList.remove(var40);
                                var40.frames = 0.0;
                                var40.cb = null;
                                k2 = var40.k;
                                cd2.fastCheck.remove(var40.k);
                                break;
                            }
                        }
                        metaList2 = this.metaList;
                        if (metaList2.entries.length == 0) {
                            var368 = null;
                        } else {
                            if (metaList2.entries[metaList2.selIndex].visible == false) {
                                var45 = null;
                            } else {
                                var45 = metaList2.entries[metaList2.selIndex];
                            }
                            var368 = var45;
                        }
                        var368.posChanged = true;
                        var368.x = this.cpBaseX;
                        this.cpBaseX = Math.NaN;
                    }
                    this.metaList.tryDecSel();
                    cd3 = this.cd;
                    var398 = Math.ffloor((this.cd.fastCheck.exists(58720256) ? 0.06 : 0.2) * this.cd.baseFps * 1000.0) / 1000.0;
                    var401 = cd3._getCdObject(54525952);
                    if (var401 == null || var398 >= var401.frames || !false) {
                        if (var398 <= 0.0) {
                            if (var401 != null) {
                                cd3.cdList.remove(var401);
                                var401.frames = 0.0;
                                var401.cb = null;
                                cd3.fastCheck.remove(var401.k);
                            }
                        } else {
                            cd3.fastCheck.set(54525952, true);
                            if (var401 != null) {
                                var401.frames = var398;
                            } else {
                                cd3.cdList.push(new CdInst(54525952, var398));
                            }
                        }
                        if (null != null) {
                            if (var398 <= 0.0) {
                                (null : () -> Dynamic)();
                            } else {
                                var420 = cd3._getCdObject(54525952);
                                if (var420 == null) {
                                    throw 'cannot bind onComplete(${54525952}): cooldown ${54525952} isn\'t running';
                                }
                                var420.cb = null;
                            }
                        }
                    }
                    cd4 = this.cd;
                    var445 = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
                    var448 = cd4._getCdObject(58720256);
                    if (var448 == null || var445 >= var448.frames || !false) {
                        if (var445 <= 0.0) {
                            if (var448 != null) {
                                cd4.cdList.remove(var448);
                                var448.frames = 0.0;
                                var448.cb = null;
                                cd4.fastCheck.remove(var448.k);
                            }
                        } else {
                            cd4.fastCheck.set(58720256, true);
                            if (var448 != null) {
                                var448.frames = var445;
                            } else {
                                cd4.cdList.push(new CdInst(58720256, var445));
                            }
                        }
                        if (null != null) {
                            if (var445 <= 0.0) {
                                (null : () -> Dynamic)();
                            } else {
                                var469 = cd4._getCdObject(58720256);
                                if (var469 == null) {
                                    throw 'cannot bind onComplete(${58720256}): cooldown ${58720256} isn\'t running';
                                }
                                var469.cb = null;
                            }
                        }
                    }
                }
                metaList5 = this.metaList;
                if (metaList5.nVisibleEntries == 0) {
                    var488 = false;
                } else {
                    var492 = metaList5.entries.length - 1;
                    var493 = 0;
                    entriesLength2 = metaList5.entries.length;
                    while (var493 < entriesLength2) {
                        var493++;
                        if (metaList5.entries[var492].visible) {
                            break;
                        }
                        var492--;
                    }
                    var488 = metaList5.selIndex == var492;
                }
                if (!var488) {
                    controller6 = this.controller;
                    if (!controller6.manualLock && !controller6.parent.isLocked && (controller6.parent.exclusiveId == null || controller6.parent.exclusiveId == controller6.id) && !(Sys.time() < controller6.parent.suspendTimer)) {
                        parent5 = controller6.parent;
                        if (!parent5.padIsDown(parent5.get_bindings().padA[12]) && !parent5.padIsDown(parent5.get_bindings().padB[12]) && !parent5.padIsDown(parent5.get_bindings().padC[12])) {
                            var544 = parent5.get_bindings().primary[12];
                            if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var544 >= 0) {
                                var554 = hxd.Key.isDown(var544);
                            } else {
                                var554 = false;
                            }
                            if (!var554) {
                                var558 = parent5.get_bindings().secondary[12];
                                if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var558 >= 0) {
                                    var568 = hxd.Key.isDown(var558);
                                } else {
                                    var568 = false;
                                }
                            } else {
                                var568 = true;
                            }
                            if (!var568) {
                                var572 = parent5.get_bindings().third[12];
                                if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var572 >= 0) {
                                    var51 = hxd.Key.isDown(var572);
                                } else {
                                    var51 = false;
                                }
                                var582 = var51;
                            } else {
                                var582 = true;
                            }
                        } else {
                            var582 = true;
                        }
                        var602 = var582 || parent5.padIsDown(parent5.defaultInputsForDir(12)[0]) || parent5.padIsDown(parent5.defaultInputsForDir(12)[1]);
                    } else {
                        var602 = false;
                    }
                    var609 = var602 && !this.cd.fastCheck.exists(54525952);
                } else {
                    controller7 = this.controller;
                    if (!controller7.manualLock && !controller7.parent.isLocked && (controller7.parent.exclusiveId == null || controller7.parent.exclusiveId == controller7.id) && !(Sys.time() < controller7.parent.suspendTimer)) {
                        parent6 = controller7.parent;
                        if (!parent6.padIsPressed(parent6.get_bindings().padA[12]) && !parent6.padIsPressed(parent6.get_bindings().padB[12]) && !parent6.padIsPressed(parent6.get_bindings().padC[12])) {
                            var651 = parent6.get_bindings().primary[12];
                            if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var651 >= 0) {
                                var661 = hxd.Key.isPressed(var651);
                            } else {
                                var661 = false;
                            }
                            if (!var661) {
                                var665 = parent6.get_bindings().secondary[12];
                                if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var665 >= 0) {
                                    var675 = hxd.Key.isPressed(var665);
                                } else {
                                    var675 = false;
                                }
                            } else {
                                var675 = true;
                            }
                            if (!var675) {
                                var679 = parent6.get_bindings().third[12];
                                if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var679 >= 0) {
                                    var52 = hxd.Key.isPressed(var679);
                                } else {
                                    var52 = false;
                                }
                                var689 = var52;
                            } else {
                                var689 = true;
                            }
                        } else {
                            var689 = true;
                        }
                        var609 = var689 || parent6.padIsPressed(parent6.defaultInputsForDir(12)[0]) || parent6.padIsPressed(parent6.defaultInputsForDir(12)[1]);
                    } else {
                        var609 = false;
                    }
                }
                if (var609) {
                    var711 = Math.isNaN(this.cpBaseX);
                    if (!var711) {
                        cd5 = this.cd;
                        for (var717 in cd5.cdList) {
                            if (var717.k == 75497472) {
                                cdList3 = cast cd5.cdList;
                                cd5.cdList.remove(var717);
                                var717.frames = 0.0;
                                var717.cb = null;
                                k3 = var717.k;
                                cd5.fastCheck.remove(var717.k);
                                break;
                            }
                        }
                        metaList3 = this.metaList;
                        if (metaList3.entries.length == 0) {
                            var733 = null;
                        } else {
                            if (metaList3.entries[metaList3.selIndex].visible == false) {
                                var742 = null;
                            } else {
                                var742 = metaList3.entries[metaList3.selIndex];
                            }
                            var733 = var742;
                        }
                        var733.posChanged = true;
                        var733.x = this.cpBaseX;
                        this.cpBaseX = Math.NaN;
                    }
                    this.metaList.tryIncSel();
                    cd6 = this.cd;
                    var768 = Math.ffloor((this.cd.fastCheck.exists(58720256) ? 0.06 : 0.2) * this.cd.baseFps * 1000.0) / 1000.0;
                    var771 = cd6._getCdObject(54525952);
                    if (var771 == null || var768 >= var771.frames || !false) {
                        if (var768 <= 0.0) {
                            if (var771 != null) {
                                cd6.cdList.remove(var771);
                                var771.frames = 0.0;
                                var771.cb = null;
                                cd6.fastCheck.remove(var771.k);
                            }
                        } else {
                            cd6.fastCheck.set(54525952, true);
                            if (var771 != null) {
                                var771.frames = var768;
                            } else {
                                cd6.cdList.push(new CdInst(54525952, var768));
                            }
                        }
                        if (null != null) {
                            if (var768 <= 0.0) {
                                (null : () -> Dynamic)();
                            } else {
                                var792 = cd6._getCdObject(54525952);
                                if (var792 == null) {
                                    throw 'cannot bind onComplete(${54525952}): cooldown ${54525952} isn\'t running';
                                }
                                var792.cb = null;
                            }
                        }
                    }
                    cd7 = this.cd;
                    var818 = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
                    var821 = cd7._getCdObject(58720256);
                    if (var821 == null || var818 >= var821.frames || !false) {
                        if (var818 <= 0.0) {
                            if (var821 != null) {
                                cd7.cdList.remove(var821);
                                var821.frames = 0.0;
                                var821.cb = null;
                                cd7.fastCheck.remove(var821.k);
                            }
                        } else {
                            cd7.fastCheck.set(58720256, true);
                            if (var821 != null) {
                                var821.frames = var818;
                            } else {
                                cd7.cdList.push(new CdInst(58720256, var818));
                            }
                        }
                        if (null != null) {
                            if (var818 <= 0.0) {
                                (null : () -> Dynamic)();
                            } else {
                                var842 = cd7._getCdObject(58720256);
                                if (var842 == null) {
                                    throw 'cannot bind onComplete(${58720256}): cooldown ${58720256} isn\'t running';
                                }
                                var842.cb = null;
                            }
                        }
                    }
                } else {
                    controller8 = this.controller;
                    if (!controller8.manualLock && !controller8.parent.isLocked && (controller8.parent.exclusiveId == null || controller8.parent.exclusiveId == controller8.id) && !(Sys.time() < controller8.parent.suspendTimer)) {
                        parent7 = controller8.parent;
                        if (!parent7.padIsDown(parent7.get_bindings().padA[10]) && !parent7.padIsDown(parent7.get_bindings().padB[10]) && !parent7.padIsDown(parent7.get_bindings().padC[10])) {
                            var899 = parent7.get_bindings().primary[10];
                            if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var899 >= 0) {
                                var909 = hxd.Key.isDown(var899);
                            } else {
                                var909 = false;
                            }
                            if (!var909) {
                                var913 = parent7.get_bindings().secondary[10];
                                if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var913 >= 0) {
                                    var923 = hxd.Key.isDown(var913);
                                } else {
                                    var923 = false;
                                }
                            } else {
                                var923 = true;
                            }
                            if (!var923) {
                                var927 = parent7.get_bindings().third[10];
                                if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var927 >= 0) {
                                    var937 = hxd.Key.isDown(var927);
                                } else {
                                    var937 = false;
                                }
                                var938 = var937;
                            } else {
                                var938 = true;
                            }
                        } else {
                            var938 = true;
                        }
                        var958 = var938 || parent7.padIsDown(parent7.defaultInputsForDir(10)[0]) || parent7.padIsDown(parent7.defaultInputsForDir(10)[1]);
                    } else {
                        var958 = false;
                    }
                    if (!var958) {
                        controller3 = this.controller;
                        if (!controller3.manualLock && !controller3.parent.isLocked && (controller3.parent.exclusiveId == null || controller3.parent.exclusiveId == controller3.id) && !(Sys.time() < controller3.parent.suspendTimer)) {
                            parent8 = controller3.parent;
                            if (!parent8.padIsDown(parent8.get_bindings().padA[12]) && !parent8.padIsDown(parent8.get_bindings().padB[12]) && !parent8.padIsDown(parent8.get_bindings().padC[12])) {
                                var1000 = parent8.get_bindings().primary[12];
                                if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var1000 >= 0) {
                                    var1010 = hxd.Key.isDown(var1000);
                                } else {
                                    var1010 = false;
                                }
                                if (!var1010) {
                                    var1014 = parent8.get_bindings().secondary[12];
                                    if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var1014 >= 0) {
                                        var1024 = hxd.Key.isDown(var1014);
                                    } else {
                                        var1024 = false;
                                    }
                                } else {
                                    var1024 = true;
                                }
                                if (!var1024) {
                                    var1028 = parent8.get_bindings().third[12];
                                    if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var1028 >= 0) {
                                        var53 = hxd.Key.isDown(var1028);
                                    } else {
                                        var53 = false;
                                    }
                                    var1038 = var53;
                                } else {
                                    var1038 = true;
                                }
                            } else {
                                var1038 = true;
                            }
                            var1058 = var1038 || parent8.padIsDown(parent8.defaultInputsForDir(12)[0]) || parent8.padIsDown(parent8.defaultInputsForDir(12)[1]);
                        } else {
                            var1058 = false;
                        }
                        var1061 = !var1058;
                    } else {
                        var1061 = false;
                    }
                    if (var1061) {
                        cd8 = this.cd;
                        for (var1068 in cd8.cdList) {
                            if (var1068.k == 58720256) {
                                cdList4 = cast cd8.cdList;
                                cd8.cdList.remove(var1068);
                                var1068.frames = 0.0;
                                var1068.cb = null;
                                k4 = var1068.k;
                                cd8.fastCheck.remove(var1068.k);
                                break;
                            }
                        }
                    }
                }
                controller9 = this.controller;
                if (!controller9.manualLock && !controller9.parent.isLocked && (controller9.parent.exclusiveId == null || controller9.parent.exclusiveId == controller9.id) && !(Sys.time() < controller9.parent.suspendTimer)) {
                    parent9 = controller9.parent;
                    if (!parent9.padIsPressed(parent9.get_bindings().padA[14]) && !parent9.padIsPressed(parent9.get_bindings().padB[14]) && !parent9.padIsPressed(parent9.get_bindings().padC[14])) {
                        var1121 = parent9.get_bindings().primary[14];
                        if (parent9.mode & tool.Controller.ENABLE_KEY != 0 && var1121 >= 0) {
                            var1131 = hxd.Key.isPressed(var1121);
                        } else {
                            var1131 = false;
                        }
                        if (!var1131) {
                            var1135 = parent9.get_bindings().secondary[14];
                            if (parent9.mode & tool.Controller.ENABLE_KEY != 0 && var1135 >= 0) {
                                var1145 = hxd.Key.isPressed(var1135);
                            } else {
                                var1145 = false;
                            }
                        } else {
                            var1145 = true;
                        }
                        if (!var1145) {
                            var1149 = parent9.get_bindings().third[14];
                            if (parent9.mode & tool.Controller.ENABLE_KEY != 0 && var1149 >= 0) {
                                var1159 = hxd.Key.isPressed(var1149);
                            } else {
                                var1159 = false;
                            }
                            var1160 = var1159;
                        } else {
                            var1160 = true;
                        }
                    } else {
                        var1160 = true;
                    }
                } else {
                    var1160 = false;
                }
                if (!var1160) {
                    controller10 = this.controller;
                    if (!controller10.manualLock && !controller10.parent.isLocked && (controller10.parent.exclusiveId == null || controller10.parent.exclusiveId == controller10.id) && !(Sys.time() < controller10.parent.suspendTimer)) {
                        parent10 = controller10.parent;
                        if (!parent10.padIsDown(parent10.get_bindings().padA[14]) && !parent10.padIsDown(parent10.get_bindings().padB[14]) && !parent10.padIsDown(parent10.get_bindings().padC[14])) {
                            var1205 = parent10.get_bindings().primary[14];
                            if (parent10.mode & tool.Controller.ENABLE_KEY != 0 && var1205 >= 0) {
                                var1215 = hxd.Key.isDown(var1205);
                            } else {
                                var1215 = false;
                            }
                            if (!var1215) {
                                var1219 = parent10.get_bindings().secondary[14];
                                if (parent10.mode & tool.Controller.ENABLE_KEY != 0 && var1219 >= 0) {
                                    var1229 = hxd.Key.isDown(var1219);
                                } else {
                                    var1229 = false;
                                }
                            } else {
                                var1229 = true;
                            }
                            if (!var1229) {
                                var1233 = parent10.get_bindings().third[14];
                                if (parent10.mode & tool.Controller.ENABLE_KEY != 0 && var1233 >= 0) {
                                    var1243 = hxd.Key.isDown(var1233);
                                } else {
                                    var1243 = false;
                                }
                                var1244 = var1243;
                            } else {
                                var1244 = true;
                            }
                        } else {
                            var1244 = true;
                        }
                    } else {
                        var1244 = false;
                    }
                    var1253 = var1244 && this.cd.fastCheck.exists(67108864);
                } else {
                    var1253 = true;
                }
                if (var1253) {
                    this.onValidate();
                } else {
                    metaList6 = this.metaList;
                    if (metaList6.entries.length == 0) {
                        var1260 = null;
                    } else {
                        if (metaList6.entries[metaList6.selIndex].visible == false) {
                            var1269 = null;
                        } else {
                            var1269 = metaList6.entries[metaList6.selIndex];
                        }
                        var1260 = var1269;
                    }
                    if (!var1260.isPush) {
                        cd9 = this.cd;
                        for (var1281 in cd9.cdList) {
                            if (var1281.k == 67108864) {
                                cdList5 = cast cd9.cdList;
                                cd9.cdList.remove(var1281);
                                var1281.frames = 0.0;
                                var1281.cb = null;
                                k5 = var1281.k;
                                cd9.fastCheck.remove(var1281.k);
                                break;
                            }
                        }
                        this.adds = 0;
                    }
                }
            }
            var controller11: tool.Controller.ControllerAccess = this.controller;
            if (!controller11.manualLock && !controller11.parent.isLocked && (controller11.parent.exclusiveId == null || controller11.parent.exclusiveId == controller11.id) && !(Sys.time() < controller11.parent.suspendTimer)) {
                parent11 = controller11.parent;
                if (!parent11.padIsPressed(parent11.get_bindings().padA[21]) && !parent11.padIsPressed(parent11.get_bindings().padB[21]) && !parent11.padIsPressed(parent11.get_bindings().padC[21])) {
                    var1335 = parent11.get_bindings().primary[21];
                    if (parent11.mode & tool.Controller.ENABLE_KEY != 0 && var1335 >= 0) {
                        var1345 = hxd.Key.isPressed(var1335);
                    } else {
                        var1345 = false;
                    }
                    if (!var1345) {
                        var1349 = parent11.get_bindings().secondary[21];
                        if (parent11.mode & tool.Controller.ENABLE_KEY != 0 && var1349 >= 0) {
                            var1359 = hxd.Key.isPressed(var1349);
                        } else {
                            var1359 = false;
                        }
                    } else {
                        var1359 = true;
                    }
                    if (!var1359) {
                        var1363 = parent11.get_bindings().third[21];
                        if (parent11.mode & tool.Controller.ENABLE_KEY != 0 && var1363 >= 0) {
                            var1373 = hxd.Key.isPressed(var1363);
                        } else {
                            var1373 = false;
                        }
                        var1374 = var1373;
                    } else {
                        var1374 = true;
                    }
                } else {
                    var1374 = true;
                }
            } else {
                var1374 = false;
            }
            if (var1374) {
                filterEntries2 = this.filterEntries;
                this.filterEntries = !filterEntries2;
                this.metaList.filterEntries(this.filterEntries, null);
                var54 = { acts: [14], label: Lang.t.get("Valider", null), cond: null };
                if (this.filterEntries) {
                    var1400 = Lang.t.get("Afficher objets débloqués", null);
                } else {
                    var1400 = Lang.t.get("Masquer objets débloqués", null);
                }
                get2 = Lang.t.get("Retour", null);
                var1411 = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(3);
                var1411[0] = cast var54;
                var1411[1] = cast { acts: [21], label: var1400, cond: null };
                var1411[2] = cast { acts: [16], label: get2, cond: null };
                super.createControlLabel(cast hl.types.ArrayObj.alloc(var1411));
                this.updateItemDesc();
            }
        }
    }

    public override function postUpdate(): Void {
        var var6: ListEntry;
        var var10: ListEntry;
        var var30: Bool;
        var var38: ListEntry;
        var var46: ListEntry;
        super.postUpdate();
        if (this.metaList != null) {
            var metaList2: MetaList = this.metaList;
            if (metaList2.entries.length == 0) {
                var6 = null;
            } else {
                if (metaList2.entries[metaList2.selIndex].visible == false) {
                    var10 = null;
                } else {
                    var10 = metaList2.entries[metaList2.selIndex];
                }
                var6 = var10;
            }
            var30 = var6 != null;
        } else {
            var30 = false;
        }
        if (var30 && this.cd.fastCheck.exists(75497472)) {
            var metaList3: MetaList = this.metaList;
            if (metaList3.entries.length == 0) {
                var38 = null;
            } else {
                if (metaList3.entries[metaList3.selIndex].visible == false) {
                    var46 = null;
                } else {
                    var46 = metaList3.entries[metaList3.selIndex];
                }
                var38 = var46;
            }
            var var56: Float = this.cpBaseX + Math.cos(this.ftime / 1.25) * 10.0;
            var38.posChanged = true;
            var38.x = var56;
        }
    }

    public static function __anon_36505(i: __ClosureCtx_23716): Void {
        var var16: String;
        var e: ListEntry = (switch (i) { case __ClosureCtx_23716.Ctx(_, __param): __param; }).metaList.entries[cast((switch (i) { case __ClosureCtx_23716.Ctx(__param, _): __param; }), Int)];
        e.content.set_visible(true);
        var t: Float = (switch (i) { case __ClosureCtx_23716.Ctx(_, __param): __param; }).unlockedFx(e);
        var delayer2: Delayer = (switch (i) { case __ClosureCtx_23716.Ctx(_, __param): __param; }).delayer;
        var var21: Null<Int> = (switch (i) { case __ClosureCtx_23716.Ctx(__param, _): __param; });
        if (var21 == null) {
            var16 = null;
        } else {
            var16 = Std.string(var21);
        }
        delayer2.addS("highlight" + var16, function() {
        var toHighlightLength: Int = (switch (i) { case __ClosureCtx_23716.Ctx(_, __param): __param; }).toHighlight.length;
        if (toHighlightLength > 0) {
            (switch (i) { case __ClosureCtx_23716.Ctx(_, __param): __param; }).highlightNextBluePrint();
        } else {
            (switch (i) { case __ClosureCtx_23716.Ctx(_, __param): __param; }).metaList.select(cast((switch (i) { case __ClosureCtx_23716.Ctx(__param, _): __param; }), Int), true, true, null);
            (switch (i) { case __ClosureCtx_23716.Ctx(_, __param): __param; }).controller.manualLock = false;
        }
    }, t);
    }

    public static function __anon_36508(c0: __ClosureCtx_23726, c1: HParticle): Void {
        c1.setFadeS(0.7 + Math.random() * 0.30000000000000004, 0.0, 0.2 + Math.random() * 0.09999999999999998);
        var var22: Float = 0.3 + Math.random() * 0.5;
        c1.colorAnimS((switch (c0) { case __ClosureCtx_23726.Ctx(__param, _, _): __param; }), (switch (c0) { case __ClosureCtx_23726.Ctx(_, __param, _): __param; }), var22);
        c1.alphaFlicker = 0.5;
        var var27: Float = Math.random() * 0.020000000000000018;
        c1.frictX = c1.frictY = 0.96 + var27;
        c1.scaleX = (switch (c0) { case __ClosureCtx_23726.Ctx(_, _, __param): __param; }).get_pixelScale() * ((1.5 + Math.random() * 0.5) * (Std.random(2) * 2 - 1));
        c1.scaleY = (switch (c0) { case __ClosureCtx_23726.Ctx(_, _, __param): __param; }).get_pixelScale() * ((1.0 + Math.random() * 0.5) * (Std.random(2) * 2 - 1));
        c1.scaleMul = 0.94 + Math.random() * 0.030000000000000027;
        c1.set_lifeS(0.3 + Math.random() * 0.2);
    }

    public static function __anon_36519(entry: __ClosureCtx_23733): Void {
        var assetsFxTile: tool.FxTileCache;
        var var19: Array<Dynamic>;
        var var21: tool.FxTileCache.FxTile;
        var tX: Float;
        var tY: Float;
        var var73: Bar;
        var innerHei2: Int;
        var var78: Float;
        var var81: Float;
        var p: HParticle;
        var get2: Int;
        var var90: Float;
        var var41: Float;
        var var31: Float;
        var var108: Float;
        var var43: Float;
        var var115: Float;
        var var127: Float;
        var var45: Float;
        var var132: Float;
        var var167: CollectorPanel;
        var pixelScale: (Void -> Float);
        var leftFlow2: h2d.Flow = (switch (entry) { case __ClosureCtx_23733.Ctx(_, _, _, _, _, __param): __param; }).leftFlow;
        var var4: Bar = (switch (entry) { case __ClosureCtx_23733.Ctx(_, _, _, __param, _, _): __param; });
        var var5: Float = (switch (entry) { case __ClosureCtx_23733.Ctx(_, _, _, __param, _, _): __param; }).padX;
        var5 += (switch (entry) { case __ClosureCtx_23733.Ctx(_, _, _, __param, _, _): __param; }).innerWid * (switch (entry) { case __ClosureCtx_23733.Ctx(_, _, _, __param, _, _): __param; }).primaryPos.to;
        var t: h2d.col.Point = leftFlow2.globalToLocal(var4.localToGlobal(new h2d.col.Point(var5, (switch (entry) { case __ClosureCtx_23733.Ctx(_, _, _, __param, _, _): __param; }).padY)));
        for (i in 0...20) {
            assetsFxTile = Assets.fxTile;
            var19 = assetsFxTile._fxDotWhite;
            var21 = assetsFxTile._fxDotWhite[Std.random(assetsFxTile._fxDotWhite.length)];
            tX = t.x;
            tY = t.y;
            var73 = (switch (entry) { case __ClosureCtx_23733.Ctx(_, _, _, __param, _, _): __param; });
            innerHei2 = var73.innerHei;
            var78 = tY + var73.innerHei / 20.0 * i;
            var81 = Math.random() * 3.0;
            p = (switch (entry) { case __ClosureCtx_23733.Ctx(_, _, _, _, _, __param): __param; }).fxPool.alloc((switch (entry) { case __ClosureCtx_23733.Ctx(_, _, _, _, _, __param): __param; }).fxSb, var21, tX, var78 + var81, false, null, null);
            get2 = cast(Text.COLORS.get("CE"), Int);
            var90 = 16777215 >>> 16;
            var41 = get2 >>> 16;
            var31 = var90 + (var41 - var90) * 1.0;
            p.r = Std.int((var90 + (var41 - var90) * 1.0 > 0.0 ? var31 + 0.5 : (var31 < 0.0 ? var31 - 0.5 : 0.0))) / 255.0;
            var108 = 16777215 >>> 8 & 255;
            var43 = get2 >>> 8 & 255;
            var115 = var108 + (var43 - var108) * 1.0;
            p.g = Std.int((var108 + (var43 - var108) * 1.0 > 0.0 ? var115 + 0.5 : (var115 < 0.0 ? var115 - 0.5 : 0.0))) / 255.0;
            var127 = 16777215 & 255;
            var45 = get2 & 255;
            var132 = var127 + (var45 - var127) * 1.0;
            p.b = Std.int((var127 + (var45 - var127) * 1.0 > 0.0 ? var132 + 0.5 : (var132 < 0.0 ? var132 - 0.5 : 0.0))) / 255.0;
            p.dx = (0.1 + Math.random() * 0.9) * (Std.random(2) * 2 - 1);
            p.dy = (0.1 + Math.random() * 0.9) * (Std.random(2) * 2 - 1);
            var167 = (switch (entry) { case __ClosureCtx_23733.Ctx(_, _, _, _, _, __param): __param; });
            pixelScale = var167.get_pixelScale;
            p.scaleX = p.scaleY = var167.get_pixelScale();
            p.set_lifeS(0.1 + Math.random() * 0.19999999999999998);
        }
        if ((switch (entry) { case __ClosureCtx_23733.Ctx(_, _, _, _, __param, _): __param; }) != null && (switch (entry) { case __ClosureCtx_23733.Ctx(_, _, _, _, __param, _): __param; }).parent != null) {
            (switch (entry) { case __ClosureCtx_23733.Ctx(_, _, _, _, __param, _): __param; }).parent.removeChild((switch (entry) { case __ClosureCtx_23733.Ctx(_, _, _, _, __param, _): __param; }));
        }
        if ((switch (entry) { case __ClosureCtx_23733.Ctx(_, _, __param, _, _, _): __param; })) {
            (switch (entry) { case __ClosureCtx_23733.Ctx(_, _, _, _, _, __param): __param; }).updateEntry((switch (entry) { case __ClosureCtx_23733.Ctx(_, __param, _, _, _, _): __param; }), (switch (entry) { case __ClosureCtx_23733.Ctx(__param, _, _, _, _, _): __param; }), true);
            (switch (entry) { case __ClosureCtx_23733.Ctx(_, _, _, _, _, __param): __param; }).onComplete((switch (entry) { case __ClosureCtx_23733.Ctx(_, __param, _, _, _, _): __param; }));
            Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/jingle_unlock_collector1.wav", hxd.res.Sound) : hxd.res.Sound), null);
        } else {
            (switch (entry) { case __ClosureCtx_23733.Ctx(_, _, _, _, _, __param): __param; }).updateEntry((switch (entry) { case __ClosureCtx_23733.Ctx(_, __param, _, _, _, _): __param; }), (switch (entry) { case __ClosureCtx_23733.Ctx(__param, _, _, _, _, _): __param; }), false);
        }
    }

    public static function __anon_36520(c0: __ClosureCtx_23726, c1: HParticle): Void {
        c1.setFadeS(0.7 + Math.random() * 0.30000000000000004, 0.0, 0.2 + Math.random() * 0.09999999999999998);
        var var22: Float = 0.3 + Math.random() * 0.5;
        c1.colorAnimS((switch (c0) { case __ClosureCtx_23726.Ctx(__param, _, _): __param; }), (switch (c0) { case __ClosureCtx_23726.Ctx(_, __param, _): __param; }), var22);
        c1.alphaFlicker = 0.5;
        var var27: Float = Math.random() * 0.020000000000000018;
        c1.frictX = c1.frictY = 0.96 + var27;
        c1.scaleX = (switch (c0) { case __ClosureCtx_23726.Ctx(_, _, __param): __param; }).get_pixelScale() * ((1.5 + Math.random() * 0.5) * (Std.random(2) * 2 - 1));
        c1.scaleY = (switch (c0) { case __ClosureCtx_23726.Ctx(_, _, __param): __param; }).get_pixelScale() * ((1.0 + Math.random() * 0.5) * (Std.random(2) * 2 - 1));
        c1.scaleMul = 0.94 + Math.random() * 0.030000000000000027;
        c1.set_lifeS(0.3 + Math.random() * 0.2);
    }

    public static function __anon_36521(data: __ClosureCtx_23736): Void {
        (switch (data) { case __ClosureCtx_23736.Ctx(_, __param): __param; }).fControlLabel.set_visible(false);
        (switch (data) { case __ClosureCtx_23736.Ctx(_, __param): __param; }).blur(cast 6, 1.15);
        new RewardPopup(Data.item.byId.get((switch (data) { case __ClosureCtx_23736.Ctx(__param, _): __param; }).itemId), function() {
        (switch (data) { case __ClosureCtx_23736.Ctx(_, __param): __param; }).controller.manualLock = false;
        (switch (data) { case __ClosureCtx_23736.Ctx(_, __param): __param; }).fControlLabel.set_visible(true);
        (switch (data) { case __ClosureCtx_23736.Ctx(_, __param): __param; }).metaList.filterEntries((switch (data) { case __ClosureCtx_23736.Ctx(_, __param): __param; }).filterEntries, null);
        (switch (data) { case __ClosureCtx_23736.Ctx(_, __param): __param; }).updateEntries();
        (switch (data) { case __ClosureCtx_23736.Ctx(_, __param): __param; }).updateItemDesc();
        (switch (data) { case __ClosureCtx_23736.Ctx(_, __param): __param; }).unblur();
    });
    }
}

@:native("ui._CollectorPanel.MetaList")
class MetaList extends h2d.Flow {
    public static var BATCH_SIZE: Int = 30;

    public var entries: Array<ListEntry>;
    public var onBatchDone: (Void -> Void);
    public var onAllBatchesDone: (Void -> Void);
    public var collectorNpc: en.inter.npc.CollectorPanelNpc;
    public var parentFlow: h2d.Flow;
    public var listMask: h2d.Mask;
    public var listFlow: h2d.Flow;
    public var selIndex: Int;
    public var selCursor: h2d.TileGroup.ScaleGrid;
    public var headers: Array<ListHeader>;
    public var inter: h2d.Interactive;
    public var boxScroller: UIBox;
    public var sliderScroller: HSprite;
    public var isBatchProcessingDone: Bool;
    public var metaItems: Array<tool.ItemMetaManager.ItemProgress>;
    public var batchIndex: Int;
    public var lastEntriesGroup: Null<Int>;
    public var nVisibleEntries: Int;
    public var emptyMessage: Text;
    public var ownerSprite: HSprite;
    public var time: Float;
    public var baseFilter: ((tool.ItemMetaManager.ItemProgress) -> Bool);
    public var userFilter: ((tool.ItemMetaManager.ItemProgress) -> Bool);

    public function new(p: h2d.Flow, baseFilter: ((tool.ItemMetaManager.ItemProgress) -> Bool), userFilter: ((tool.ItemMetaManager.ItemProgress) -> Bool), emptyStr: String, collectorNpc: en.inter.npc.CollectorPanelNpc) {
        var var50: ((Dynamic, Dynamic) -> Int);
        super(p);
        this.parentFlow = p;
        this.baseFilter = baseFilter;
        this.userFilter = userFilter;
        this.collectorNpc = collectorNpc;
        super.set_isVertical(true);
        super.set_overflow(true);
        this.listMask = new h2d.Mask(2, 2, this);
        this.listFlow = new h2d.Flow(this.listMask);
        this.listFlow.set_isVertical(true);
        this.listFlow.set_verticalAlign(this.listFlow.set_horizontalAlign(h2d.FlowAlign.Middle));
        this.listFlow.set_overflow(true);
        this.isBatchProcessingDone = false;
        this.metaItems = null;
        this.batchIndex = 0;
        this.lastEntriesGroup = null;
        this.time = 0.0;
        this.headers = new Array();
        this.entries = new Array();
        this.selIndex = 0;
        this.selCursor = new h2d.TileGroup.ScaleGrid(Assets.ui.getTile("boxSelect", 0, 0.0, 0.0, null), 8, 8, this.listMask);
        this.emptyMessage = Assets.makeText(Lang.t.untranslated("{" + emptyStr + "@CO}"), null, true, this.listMask);
        this.ownerSprite = collectorNpc.getIdleAnimForPanel(this.listMask);
        var v02: Null<Float> = (cast Data.gui.byId.get("cp_alphaCollector") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + "cp_alphaCollector";
        }
        this.ownerSprite.alpha = cast(v02, Float);
        var var93: Array<tool.ItemMetaManager.ItemProgress> = ([] : Array<tool.ItemMetaManager.ItemProgress>);
        for (var48 in pr.Game.ME.user.itemMeta.itemProgress) {
            if (baseFilter(var48)) {
                var93.push(var48);
            }
        }
        this.metaItems = var93;
        var metaItems2: Array<tool.ItemMetaManager.ItemProgress> = cast this.metaItems;
        if (__anon_36529 == null) {
            var50 = null;
        } else {
            var50 = __anon_36529;
        }
        metaItems2.sort(var50);
        this.listFlow.removeChildren();
        this.inter = new h2d.Interactive(super.get_innerWidth(), super.get_innerHeight(), this.listMask, null);
        this.inter.propagateEvents = true;
        this.inter.onWheel = function(e: hxd.Event) {
        var var45: Bool;
        var arg0ListFlow: h2d.Flow;
        var var74: Float;
        var arg0ListFlow2: h2d.Flow;
        var var87: Float;
        var arg0ListFlow3: h2d.Flow;
        var arg0ListFlow4: h2d.Flow;
        var outerHeight2: Int;
        var listMaskHeight: Int;
        var var123: (Void -> Float);
        var var32: ((Float) -> Void);
        if (CollectorPanel.ME.controller != null) {
            var controller2: tool.Controller.ControllerAccess = CollectorPanel.ME.controller;
            var45 = controller2.manualLock || controller2.parent.isLocked || controller2.parent.exclusiveId != null && controller2.parent.exclusiveId != controller2.id || Sys.time() < controller2.parent.suspendTimer;
        } else {
            var45 = true;
        }
        if (var45) {
            return;
        }
        var outerHeight: Int = this.listFlow.get_outerHeight();
        if (this.listMask.height < outerHeight) {
            var arg0SliderScroller2: HSprite = this.sliderScroller;
            var boxScrollerY: Float = this.boxScroller.y;
            var arg0BoxScroller: UIBox = this.boxScroller;
            var var20: Float = arg0BoxScroller.hei + Std.int(arg0BoxScroller.padV * arg0BoxScroller.get_pixelScale()) * 2;
            var var60: Float = this.listFlow.y / (this.listFlow.get_outerHeight() - this.listMask.height);
            arg0SliderScroller2.posChanged = true;
            arg0SliderScroller2.y = boxScrollerY + var20 * -var60;
            if (e.wheelDelta > 0.0) {
                arg0ListFlow = this.listFlow;
                var74 = arg0ListFlow.y - Std.int(Main.ME.pixelScale * 20.0);
                arg0ListFlow.posChanged = true;
                arg0ListFlow.y = var74;
            } else {
                if (e.wheelDelta < 1.0) {
                    arg0ListFlow2 = this.listFlow;
                    var87 = arg0ListFlow2.y + Std.int(Main.ME.pixelScale * 20.0);
                    arg0ListFlow2.posChanged = true;
                    arg0ListFlow2.y = var87;
                }
            }
            var listFlowY: Float = this.listFlow.y;
            if (listFlowY > 0.0) {
                arg0ListFlow3 = this.listFlow;
                arg0ListFlow3.posChanged = true;
                arg0ListFlow3.y = 0.0;
            }
            var listFlowY2: Float = this.listFlow.y;
            if (listFlowY2 < -this.listFlow.get_outerHeight() + this.listMask.height) {
                arg0ListFlow4 = this.listFlow;
                outerHeight2 = this.listFlow.get_outerHeight();
                listMaskHeight = this.listMask.height;
                arg0ListFlow4.posChanged = true;
                arg0ListFlow4.y = -outerHeight2 + listMaskHeight;
            }
            var tw2: Tweenie = CollectorPanel.ME.tw;
            var boxScrollerY2: Float = this.boxScroller.y;
            var arg0BoxScroller2: UIBox = this.boxScroller;
            var hei2: Int = arg0BoxScroller2.hei;
            var var122: Float = arg0BoxScroller2.padV * arg0BoxScroller2.get_pixelScale();
            var var30: (Void -> Dynamic) = () -> this.sliderScroller.y;
            if (var30 == null) {
                var123 = null;
            } else {
                var123 = () -> cast(var30(), Float);
            }
            var var31: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0SliderScroller: HSprite = this.sliderScroller;
        arg0SliderScroller.posChanged = true;
        arg0SliderScroller.y = cast(_setV, Float);
        };
            var32 = var31;
            var _tween: Tween = Tweenie.inlineL357(tw2, var123, var32, null, boxScrollerY2 + (hei2 + Std.int(var122) * 2) * -(this.listFlow.y / (this.listFlow.get_outerHeight() - this.listMask.height)), 200.0);
        }
    };
        this.boxScroller = UIBox.drawBoxMain(0.0, 0.0, 0, 0, 856613, null);
        this.listMask.addChild(this.boxScroller);
        var var39: Null<Float> = 0.5;
        var var58: Null<Float> = 0.5;
        var listMask2: h2d.Mask = this.listMask;
        if (var58 == null) {
            var58 = 0.0;
        }
        if (var39 == null) {
            var39 = 0.0;
        }
        var hSprite: HSprite = new HSprite(Assets.ui, "sliderButtonOff", 0, null);
        if (listMask2 != null) {
            listMask2.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var39, Float);
        pivot2.centerFactorY = cast(var58, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.sliderScroller = hSprite;
        this.nVisibleEntries = this.entries.length;
        this.onResize();
    }

    public function tryIncSel(): Bool {
        if (this.nVisibleEntries == 0) {
            return false;
        }
        var i: Int = this.selIndex;
        while (true) {
            i++;
            if (i >= this.entries.length) {
                i = 0;
            }
            if (this.entries[i].visible) {
                break;
            }
        }
        this.select(i, false, true, null);
        return true;
    }

    public function tryDecSel(): Bool {
        if (this.nVisibleEntries == 0) {
            return false;
        }
        var i: Int = this.selIndex;
        while (true) {
            i--;
            if (i < 0) {
                i = this.entries.length - 1;
            }
            if (this.entries[i].visible) {
                break;
            }
        }
        this.select(i, false, true, null);
        return true;
    }

    public function filterEntries(activated: Bool, keep: String): Void {
        var e2: ListHeader;
        if (!activated) {
            for (e1001 in this.headers) {
                e1001.set_visible(true);
            }
            for (e1 in this.entries) {
                e1.set_visible(true);
            }
            this.nVisibleEntries = this.entries.length;
        } else {
            var headerRefs: haxe.ds.ObjectMap<Dynamic,Int> = new haxe.ds.ObjectMap<Dynamic,Int>();
            this.nVisibleEntries = 0;
            for (e1001 in this.headers) {
                headerRefs.set(e1001, 0);
            }
            for (e1 in this.entries) {
                e1.set_visible(this.userFilter(e1.data) || keep != null && e1.data.itemId == keep);
                if (e1.visible) {
                    headerRefs.set(e1.header, cast(headerRefs.get(e1.header), Int) + 1);
                    this.nVisibleEntries++;
                }
            }
            var e: { function hasNext(): Bool; function next(): ListHeader; } = headerRefs.keys();
            while (e.hasNext()) {
                e2 = e.next();
                e2.set_visible(cast(headerRefs.get(e2), Int) > 0);
            }
        }
        if (this.nVisibleEntries == 0) {
            this.emptyMessage.set_visible(true);
            this.ownerSprite.set_visible(true);
            this.selCursor.set_visible(false);
            this.onResize();
            return;
        }
        this.emptyMessage.set_visible(false);
        this.ownerSprite.set_visible(false);
        this.selCursor.set_visible(true);
        var lastHeader: ListHeader = null;
        var alt: Bool = false;
        for (e1 in this.entries) {
            if (!e1.visible) {
                continue;
            }
            if (e1.header != lastHeader) {
                lastHeader = e1.header;
                alt = false;
            }
            e1.alt = alt;
            alt = !alt;
        }
        this.onResize();
    }

    public function getIndex(k: String): Int {
        var entriesLength: Int = this.entries.length;
        for (i in 0...entriesLength) {
            if (this.entries[i].data.itemId == k) {
                return i;
            }
        }
        return -1;
    }

    public function select(index: Int, instant: Bool = false, scroll: Bool = true, callback: (Void -> Void)): Void {
        var var12: ListEntry;
        var var16: ListEntry;
        var var95: ListEntry;
        var var31: ListEntry;
        var var114: ListEntry;
        var var33: ListEntry;
        var var134: ListEntry;
        var var36: ListEntry;
        var var155: ListEntry;
        var var39: ListEntry;
        var var40: h2d.Tile;
        var var188: ListEntry;
        var var48: ListEntry;
        var var215: ListEntry;
        var var55: ListEntry;
        var var246: ListEntry;
        var var57: ListEntry;
        var var278: ListEntry;
        var var60: ListEntry;
        var listFlow2: h2d.Flow;
        var tw2: Tweenie;
        var v02: Null<Float>;
        var var69: (Void -> Dynamic);
        var var70: (Void -> Float);
        var var71: ((Dynamic) -> Void);
        var var72: ((Float) -> Void);
        var _tween: Tween;
        var var347: ListEntry;
        var var356: ListEntry;
        var var380: ListEntry;
        var var389: ListEntry;
        var tw3: Tweenie;
        var v03: Null<Float>;
        var var415: (Void -> Dynamic);
        var var416: (Void -> Float);
        var var417: ((Dynamic) -> Void);
        var var418: ((Float) -> Void);
        var tw4: Tweenie;
        var v04: Null<Float>;
        var var441: (Void -> Dynamic);
        var var442: (Void -> Float);
        var var443: ((Dynamic) -> Void);
        var var444: ((Float) -> Void);
        var var463: (Void -> Float);
        var var465: ((Float) -> Void);
        var prevIndex: Int = this.selIndex;
        this.selIndex = index;
        if (this.entries.length == 0) {
            var12 = null;
        } else {
            if (this.entries[this.selIndex].visible == false) {
                var16 = null;
            } else {
                var16 = this.entries[this.selIndex];
            }
            var12 = var16;
        }
        if (var12 == null || CollectorPanel.ME == null) {
            return;
        }
        if (prevIndex != this.selIndex) {
            Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound) : hxd.res.Sound), 0.5);
        }
        if (this.entries.length == 0) {
            var95 = null;
        } else {
            if (this.entries[this.selIndex].visible == false) {
                var31 = null;
            } else {
                var31 = this.entries[this.selIndex];
            }
            var95 = var31;
        }
        var95.data.isNew = false;
        if (this.entries.length == 0) {
            var114 = null;
        } else {
            if (this.entries[this.selIndex].visible == false) {
                var33 = null;
            } else {
                var33 = this.entries[this.selIndex];
            }
            var114 = var33;
        }
        var114.newTag.set_visible(false);
        var newY: Float = this.listFlow.y;
        if (this.entries.length == 0) {
            var134 = null;
        } else {
            if (this.entries[this.selIndex].visible == false) {
                var36 = null;
            } else {
                var36 = this.entries[this.selIndex];
            }
            var134 = var36;
        }
        var ptY: Float = this.listFlow.globalToLocal(var134.localToGlobal(null)).y;
        if (this.entries.length == 0) {
            var155 = null;
        } else {
            if (this.entries[this.selIndex].visible == false) {
                var39 = null;
            } else {
                var39 = this.entries[this.selIndex];
            }
            var155 = var39;
        }
        if (CollectorPanel.ME.canInvest(var155.data)) {
            var40 = Assets.ui.getTile("boxSelect", 0, 0.0, 0.0, null);
        } else {
            var40 = Assets.ui.getTile("boxSelectRed", 0, 0.0, 0.0, null);
        }
        this.selCursor.tile = var40;
        CollectorPanel.ME.updateItemDesc();
        var selCursor3: h2d.TileGroup.ScaleGrid = this.selCursor;
        if (this.entries.length == 0) {
            var188 = null;
        } else {
            if (this.entries[this.selIndex].visible == false) {
                var48 = null;
            } else {
                var48 = this.entries[this.selIndex];
            }
            var188 = var48;
        }
        selCursor3.set_width(Std.int((var188.get_wid() + 6.0 * Main.ME.pixelScale) / Main.ME.pixelScale));
        var selCursor2: h2d.TileGroup.ScaleGrid = this.selCursor;
        if (this.entries.length == 0) {
            var215 = null;
        } else {
            if (this.entries[this.selIndex].visible == false) {
                var55 = null;
            } else {
                var55 = this.entries[this.selIndex];
            }
            var215 = var55;
        }
        selCursor2.set_height(Std.int((var215.get_hei() + 6.0 * Main.ME.pixelScale) / Main.ME.pixelScale));
        if (scroll) {
            if (this.entries.length == 0) {
                var246 = null;
            } else {
                if (this.entries[this.selIndex].visible == false) {
                    var57 = null;
                } else {
                    var57 = this.entries[this.selIndex];
                }
                var246 = var57;
            }
            var var263: Float = newY + ptY + var246.get_hei();
            if (this.listMask.height * 0.75 < var263 && -(this.listFlow.get_outerHeight() - this.listMask.height) < newY) {
                if (this.entries.length == 0) {
                    var278 = null;
                } else {
                    if (this.entries[this.selIndex].visible == false) {
                        var60 = null;
                    } else {
                        var60 = this.entries[this.selIndex];
                    }
                    var278 = var60;
                }
                newY = -(ptY + var278.get_hei() - this.listMask.height * 0.75);
            } else {
                if (newY + ptY < this.listMask.height * 0.15 && newY < 0.0) {
                    newY = -(ptY - this.listMask.height * 0.15);
                }
            }
            if (newY < -(this.listFlow.get_outerHeight() - this.listMask.height)) {
                newY = -(this.listFlow.get_outerHeight() - this.listMask.height);
            }
            if (newY > 0.0) {
                newY = 0.0;
            }
            if (instant) {
                listFlow2 = this.listFlow;
                listFlow2.posChanged = true;
                listFlow2.y = newY;
            } else {
                tw2 = CollectorPanel.ME.tw;
                v02 = (cast Data.gui.byId.get("ts_speedCursor") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                if (v02 == null) {
                    throw "Castle - GUI : there is no float value for " + "ts_speedCursor";
                }
                var69 = () -> this.listFlow.y;
                if (var69 == null) {
                    var70 = null;
                } else {
                    var70 = () -> cast(var69(), Float);
                }
                var71 = function(_setV: Dynamic) {
        var arg0ListFlow: h2d.Flow = this.listFlow;
        arg0ListFlow.posChanged = true;
        arg0ListFlow.y = cast(_setV, Float);
    };
                var72 = var71;
                _tween = tw2.create_(var70, var72, null, newY, TType.TEaseOut, cast(v02, Float) * 1000.0);
            }
        } else {
            if (this.entries.length == 0) {
                var347 = null;
            } else {
                if (this.entries[this.selIndex].visible == false) {
                    var356 = null;
                } else {
                    var356 = this.entries[this.selIndex];
                }
                var347 = var356;
            }
            var var365: Float = newY + ptY + var347.get_hei();
            if (this.listMask.height < var365 && -(this.listFlow.get_outerHeight() - this.listMask.height) < newY) {
                if (this.entries.length == 0) {
                    var380 = null;
                } else {
                    if (this.entries[this.selIndex].visible == false) {
                        var389 = null;
                    } else {
                        var389 = this.entries[this.selIndex];
                    }
                    var380 = var389;
                }
                newY = -(ptY + var380.get_hei() - this.listMask.height);
                tw3 = CollectorPanel.ME.tw;
                v03 = (cast Data.gui.byId.get("ts_speedCursor") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                if (v03 == null) {
                    throw "Castle - GUI : there is no float value for " + "ts_speedCursor";
                }
                var415 = () -> this.listFlow.y;
                if (var415 == null) {
                    var416 = null;
                } else {
                    var416 = () -> cast(var415(), Float);
                }
                var417 = function(_setV: Dynamic) {
        var arg0ListFlow: h2d.Flow = this.listFlow;
        arg0ListFlow.posChanged = true;
        arg0ListFlow.y = cast(_setV, Float);
    };
                var418 = var417;
                _tween = tw3.create_(var416, var418, null, newY, TType.TEaseOut, cast(v03, Float) * 1000.0);
            } else {
                if (newY + ptY < 0.0 && newY < 0.0) {
                    newY = -ptY;
                    tw4 = CollectorPanel.ME.tw;
                    v04 = (cast Data.gui.byId.get("ts_speedCursor") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                    if (v04 == null) {
                        throw "Castle - GUI : there is no float value for " + "ts_speedCursor";
                    }
                    var441 = () -> this.listFlow.y;
                    if (var441 == null) {
                        var442 = null;
                    } else {
                        var442 = () -> cast(var441(), Float);
                    }
                    var443 = function(_setV: Dynamic) {
        var arg0ListFlow: h2d.Flow = this.listFlow;
        arg0ListFlow.posChanged = true;
        arg0ListFlow.y = cast(_setV, Float);
    };
                    var444 = var443;
                    _tween = tw4.create_(var442, var444, null, -ptY, TType.TEaseOut, cast(v04, Float) * 1000.0);
                }
            }
        }
        var tw5: Tweenie = CollectorPanel.ME.tw;
        var boxScrollerY: Float = this.boxScroller.y;
        var boxScroller2: UIBox = this.boxScroller;
        var hei2: Int = boxScroller2.hei;
        var var461: Float = boxScroller2.padV * boxScroller2.get_pixelScale();
        var var462: (Void -> Dynamic) = () -> this.sliderScroller.y;
        if (var462 == null) {
            var463 = null;
        } else {
            var463 = () -> cast(var462(), Float);
        }
        var var464: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0SliderScroller: HSprite = this.sliderScroller;
        arg0SliderScroller.posChanged = true;
        arg0SliderScroller.y = cast(_setV, Float);
    };
        var465 = var464;
        _tween = Tweenie.inlineL357(tw5, var463, var465, null, boxScrollerY + (hei2 + Std.int(var461) * 2) * -(newY / (this.listFlow.get_outerHeight() - this.listMask.height)), 200.0);
        if (callback != null) {
            callback();
        }
    }

    public function onResize(): Void {
        var var193: Float;
        var var42: h2d.col.IPoint;
        var var347: h2d.col.IPoint;
        var var509: Bool;
        var var511: Float;
        var var35: ListEntry;
        var var66: ListEntry;
        var var546: ListEntry;
        var var68: ListEntry;
        var var67: Bool;
        super.set_minWidth(super.set_maxWidth(this.parentFlow.get_innerWidth()));
        super.set_minHeight(super.set_maxHeight(this.parentFlow.get_innerHeight()));
        this.listMask.width = super.get_innerWidth();
        this.listMask.height = super.get_innerHeight();
        this.listFlow.set_verticalSpacing(Std.int(3.0 * Main.ME.pixelScale));
        this.listFlow.reflow();
        this.boxScroller.onResize(Std.int(Main.ME.pixelScale * 10.0), this.listMask.height * 0.9);
        var boxScroller3: UIBox = this.boxScroller;
        var boxScroller2: UIBox = this.boxScroller;
        var var106: Float = (boxScroller2.wid + Std.int(boxScroller2.padH * boxScroller2.get_pixelScale()) * 2) * 0.5;
        boxScroller3.posChanged = true;
        boxScroller3.x = var106;
        boxScroller3.posChanged = true;
        boxScroller3.y = this.listMask.height * 0.05;
        var sliderScroller2: HSprite = this.sliderScroller;
        var pixelScale2: Float = Main.ME.pixelScale;
        sliderScroller2.posChanged = true;
        sliderScroller2.scaleX = pixelScale2;
        sliderScroller2.posChanged = true;
        sliderScroller2.scaleY = pixelScale2;
        var sliderScroller3: HSprite = this.sliderScroller;
        var boxScrollerX: Float = this.boxScroller.x;
        var boxScroller4: UIBox = this.boxScroller;
        var var134: Float = boxScrollerX + (boxScroller4.wid + Std.int(boxScroller4.padH * boxScroller4.get_pixelScale()) * 2 >> 1);
        var boxScrollerY: Float = this.boxScroller.y;
        var boxScroller5: UIBox = this.boxScroller;
        var var25: Float = boxScroller5.hei + Std.int(boxScroller5.padV * boxScroller5.get_pixelScale()) * 2;
        var var151: Float = this.listFlow.y / (this.listFlow.get_outerHeight() - this.listMask.height);
        sliderScroller3.posChanged = true;
        sliderScroller3.x = var134;
        sliderScroller3.posChanged = true;
        sliderScroller3.y = boxScrollerY + var25 * -var151;
        this.boxScroller.set_visible(this.sliderScroller.set_visible(this.listFlow.get_outerHeight() > this.listMask.height));
        var listFlow2: h2d.Flow = this.listFlow;
        var outerHeight: Int = this.listFlow.get_outerHeight();
        if (this.listMask.height < outerHeight) {
            var boxScroller6: UIBox = this.boxScroller;
            var193 = boxScroller6.wid + Std.int(boxScroller6.padH * boxScroller6.get_pixelScale()) * 2 + this.boxScroller.x + Std.int(Main.ME.pixelScale * 10.0);
        } else {
            var193 = 0.0;
        }
        listFlow2.posChanged = true;
        listFlow2.x = var193;
        this.listFlow.set_minWidth(this.listFlow.set_maxWidth(Std.int(super.get_innerWidth() - this.listFlow.x)));
        for (e in this.headers) {
            e.onResize();
        }
        for (e1 in this.entries) {
            e1.onResize();
        }
        this.listFlow.reflow();
        var ownerSprite2: HSprite = this.ownerSprite;
        var var221: Float = Main.ME.pixelScale * 2.0;
        ownerSprite2.posChanged = true;
        ownerSprite2.scaleX = var221;
        ownerSprite2.posChanged = true;
        ownerSprite2.scaleY = var221;
        var ownerSprite3: HSprite = this.ownerSprite;
        var panelPixelOffset: Float = this.collectorNpc.getPanelPixelOffset();
        var var231: Int = Std.int(Main.ME.pixelScale * panelPixelOffset);
        var ownerSpriteScaleX: Float = this.ownerSprite.scaleX;
        var ownerSprite4: HSprite = this.ownerSprite;
        if (!ownerSprite4.destroyed && ownerSprite4.lib != null && ownerSprite4.groupName != null && ownerSprite4.frameData != null) {
            var frameData2: FrameData = ownerSprite4.frameData;
            ownerSprite4.rawTile.setPosition(frameData2.x, frameData2.y);
            ownerSprite4.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            var42 = new h2d.col.IPoint();
            if (!ownerSprite4.pivot.isUndefined && !ownerSprite4.pivot.usingFactor) {
                var42.x = -Std.int(ownerSprite4.pivot.coordX + realX2);
                var42.y = -Std.int(ownerSprite4.pivot.coordY + realY2);
            } else {
                if (!ownerSprite4.pivot.isUndefined && ownerSprite4.pivot.usingFactor) {
                    var42.x = -Std.int(realWid2 * ownerSprite4.pivot.centerFactorX + realX2);
                    var42.y = -Std.int(realHei2 * ownerSprite4.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = ownerSprite4.rawTile.width;
            var rawTileHeight: Float = ownerSprite4.rawTile.height;
            var42 = new h2d.col.IPoint();
            if (!ownerSprite4.pivot.isUndefined && !ownerSprite4.pivot.usingFactor) {
                var42.x = -Std.int(ownerSprite4.pivot.coordX);
                var42.y = -Std.int(ownerSprite4.pivot.coordY);
            } else {
                if (!ownerSprite4.pivot.isUndefined && ownerSprite4.pivot.usingFactor) {
                    var42.x = -Std.int(rawTileWidth * ownerSprite4.pivot.centerFactorX);
                    var42.y = -Std.int(rawTileHeight * ownerSprite4.pivot.centerFactorY);
                }
            }
        }
        ownerSprite4.rawTile.dx = var42.x;
        ownerSprite4.rawTile.dy = var42.y;
        ownerSprite3.posChanged = true;
        ownerSprite3.x = -var231 - ownerSpriteScaleX * ownerSprite4.rawTile.width * 0.5;
        var ownerSprite5: HSprite = this.ownerSprite;
        ownerSprite5.posChanged = true;
        ownerSprite5.y = this.listMask.height >> 1;
        var emptyMessage2: Text = this.emptyMessage;
        var ownerSpriteX: Float = this.ownerSprite.x;
        var ownerSprite6: HSprite = this.ownerSprite;
        if (!ownerSprite6.destroyed && ownerSprite6.lib != null && ownerSprite6.groupName != null && ownerSprite6.frameData != null) {
            var frameData3: FrameData = ownerSprite6.frameData;
            ownerSprite6.rawTile.setPosition(frameData3.x, frameData3.y);
            ownerSprite6.rawTile.setSize(frameData3.wid, frameData3.hei);
            var realX3: Float = frameData3.realX;
            var realY3: Float = frameData3.realY;
            var realWid3: Float = frameData3.realWid;
            var realHei3: Float = frameData3.realHei;
            var347 = new h2d.col.IPoint();
            if (!ownerSprite6.pivot.isUndefined && !ownerSprite6.pivot.usingFactor) {
                var347.x = -Std.int(ownerSprite6.pivot.coordX + realX3);
                var347.y = -Std.int(ownerSprite6.pivot.coordY + realY3);
            } else {
                if (!ownerSprite6.pivot.isUndefined && ownerSprite6.pivot.usingFactor) {
                    var347.x = -Std.int(realWid3 * ownerSprite6.pivot.centerFactorX + realX3);
                    var347.y = -Std.int(realHei3 * ownerSprite6.pivot.centerFactorY + realY3);
                }
            }
        } else {
            var rawTileWidth2: Float = ownerSprite6.rawTile.width;
            var rawTileHeight2: Float = ownerSprite6.rawTile.height;
            var347 = new h2d.col.IPoint();
            if (!ownerSprite6.pivot.isUndefined && !ownerSprite6.pivot.usingFactor) {
                var347.x = -Std.int(ownerSprite6.pivot.coordX);
                var347.y = -Std.int(ownerSprite6.pivot.coordY);
            } else {
                if (!ownerSprite6.pivot.isUndefined && ownerSprite6.pivot.usingFactor) {
                    var347.x = -Std.int(rawTileWidth2 * ownerSprite6.pivot.centerFactorX);
                    var347.y = -Std.int(rawTileHeight2 * ownerSprite6.pivot.centerFactorY);
                }
            }
        }
        ownerSprite6.rawTile.dx = var347.x;
        ownerSprite6.rawTile.dy = var347.y;
        var var428: Float = ownerSpriteX + ownerSprite6.rawTile.width * this.ownerSprite.scaleX + Std.int(Main.ME.pixelScale * 10.0);
        emptyMessage2.posChanged = true;
        emptyMessage2.x = var428;
        var emptyMessage3: Text = this.emptyMessage;
        emptyMessage3.maxWidthWanted = this.listMask.width - this.emptyMessage.x;
        emptyMessage3.onResize();
        var emptyMessage4: Text = this.emptyMessage;
        var listMaskHeight: Int = this.listMask.height;
        var emptyMessage5: Text = this.emptyMessage;
        var var444: Int = Std.int(emptyMessage5.get_textHeight() * emptyMessage5.scaleY);
        emptyMessage4.posChanged = true;
        emptyMessage4.y = listMaskHeight - var444 >> 1;
        if (this.nVisibleEntries != 0) {
            var itemTpl: ListEntry = this.entries[0];
            var selCursor2: h2d.TileGroup.ScaleGrid = this.selCursor;
            var pixelScale3: Float = Main.ME.pixelScale;
            selCursor2.posChanged = true;
            selCursor2.scaleX = pixelScale3;
            selCursor2.posChanged = true;
            selCursor2.scaleY = pixelScale3;
            this.selCursor.set_width(Std.int((itemTpl.get_wid() + 6.0 * Main.ME.pixelScale) / Main.ME.pixelScale));
            this.selCursor.set_height(Std.int((itemTpl.get_hei() + 6.0 * Main.ME.pixelScale) / Main.ME.pixelScale));
        }
        this.inter.width = super.get_innerWidth();
        this.inter.height = super.get_innerHeight();
        if (CollectorPanel.ME != null && CollectorPanel.ME.controller != null) {
            var controller2: tool.Controller.ControllerAccess = CollectorPanel.ME.controller;
            var509 = controller2.manualLock || controller2.parent.isLocked || controller2.parent.exclusiveId != null && controller2.parent.exclusiveId != controller2.id || Sys.time() < controller2.parent.suspendTimer;
        } else {
            var509 = true;
        }
        if (var509) {
            var511 = 0.0;
        } else {
            var var514: Float = this.time * 6.0;
            var v02: Null<Float> = (cast Data.gui.byId.get("co_blinkCursorSpeed") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v02 == null) {
                throw "Castle - GUI : there is no float value for " + "co_blinkCursorSpeed";
            }
            var511 = 0.8 + 0.2 * Math.cos(var514 * cast(v02, Float));
        }
        this.selCursor.alpha = var511;
        super.reflow();
        if (this.entries.length == 0) {
            var35 = null;
        } else {
            if (this.entries[this.selIndex].visible == false) {
                var66 = null;
            } else {
                var66 = this.entries[this.selIndex];
            }
            var35 = var66;
        }
        if (var35 != null) {
            if (this.entries.length == 0) {
                var546 = null;
            } else {
                if (this.entries[this.selIndex].visible == false) {
                    var68 = null;
                } else {
                    var68 = this.entries[this.selIndex];
                }
                var546 = var68;
            }
            var67 = var546.visible;
        } else {
            var67 = false;
        }
        if (var67) {
            this.select(this.selIndex, true, true, null);
        } else {
            var entriesLength: Int = this.entries.length;
            for (i in 0...entriesLength) {
                if (this.entries[i].visible) {
                    this.select(i, true, true, null);
                    break;
                }
            }
        }
    }

    public function processEntriesBatch(): Void {
        var endBatch: Int;
        var lastHeader: ListHeader;
        var group: Int;
        var isLastBatch: Bool = this.metaItems.length - this.batchIndex < MetaList.BATCH_SIZE;
        if (isLastBatch) {
            endBatch = this.metaItems.length;
        } else {
            endBatch = this.batchIndex + MetaList.BATCH_SIZE;
        }
        if (this.headers.length > 0) {
            lastHeader = this.headers[this.headers.length - 1];
        } else {
            lastHeader = null;
        }
        for (i in this.batchIndex...endBatch) {
            group = (cast Data.item.byId.get(this.metaItems[i].itemId) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }).group;
            if (group != this.lastEntriesGroup) {
                lastHeader = new ListHeader((cast Data.item.byId.get(this.metaItems[i].itemId) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }).group, this.listFlow);
                this.headers.push(lastHeader);
                this.lastEntriesGroup = group;
            }
            this.entries.push(new ListEntry(this.metaItems[i], lastHeader, this.listFlow));
        }
        this.batchIndex += MetaList.BATCH_SIZE;
        this.nVisibleEntries = this.entries.length;
        if (this.onBatchDone != null) {
            this.onBatchDone();
        }
        if (isLastBatch) {
            this.isBatchProcessingDone = true;
            if (this.onAllBatchesDone != null) {
                this.onAllBatchesDone();
            }
        }
    }

    public override function sync(ctx: h2d.RenderContext): Void {
        var var73: Bool;
        var var75: Float;
        super.sync(ctx);
        if (this.nVisibleEntries == 0) {
            return;
        }
        var entry: ListEntry = this.entries[this.selIndex];
        var selCursor2: h2d.TileGroup.ScaleGrid = this.selCursor;
        var var41: Float = this.listFlow.x + entry.x - Std.int(3.0 * Main.ME.pixelScale);
        selCursor2.posChanged = true;
        selCursor2.x = var41;
        var selCursor3: h2d.TileGroup.ScaleGrid = this.selCursor;
        var var54: Float = this.listFlow.y + entry.y - Std.int(3.0 * Main.ME.pixelScale);
        selCursor3.posChanged = true;
        selCursor3.y = var54;
        this.time += ctx.elapsedTime;
        var selCursor4: h2d.TileGroup.ScaleGrid = this.selCursor;
        var alpha2: Float = selCursor4.alpha;
        if (CollectorPanel.ME != null && CollectorPanel.ME.controller != null) {
            var controller2: tool.Controller.ControllerAccess = CollectorPanel.ME.controller;
            var73 = controller2.manualLock || controller2.parent.isLocked || controller2.parent.exclusiveId != null && controller2.parent.exclusiveId != controller2.id || Sys.time() < controller2.parent.suspendTimer;
        } else {
            var73 = true;
        }
        if (var73) {
            var75 = 0.0;
        } else {
            var var77: Float = this.time * 6.0;
            var v02: Null<Float> = (cast Data.gui.byId.get("co_blinkCursorSpeed") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v02 == null) {
                throw "Castle - GUI : there is no float value for " + "co_blinkCursorSpeed";
            }
            var75 = 0.6 + 0.4 * Math.cos(var77 * cast(v02, Float));
        }
        var var89: Float = (var75 - this.selCursor.alpha) * 0.1;
        selCursor4.alpha = alpha2 + var89;
    }

    public static function __anon_36529(a: tool.ItemMetaManager.ItemProgress, b: tool.ItemMetaManager.ItemProgress): Int {
        var group2: Int = (cast Data.item.byId.get(a.itemId) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }).group;
        if (group2 == 9 && (cast Data.item.byId.get(b.itemId) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }).group != 9) {
            return -1;
        }
        var group3: Int = (cast Data.item.byId.get(a.itemId) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }).group;
        if (group3 != 9 && (cast Data.item.byId.get(b.itemId) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }).group == 9) {
            return 1;
        }
        return (cast Data.item.byId.get(a.itemId) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }).group - (cast Data.item.byId.get(b.itemId) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }).group;
    }
}

@:native("ui._CollectorPanel.ListItem")
class ListItem extends h2d.Object<h2d.TileGroup.ScaleGrid> {
    public var flow: h2d.Flow;

    public function new(flow: h2d.Flow) {
        super(flow);
        this.flow = flow;
    }

    public function get_hei(): Int {
        return Math.ceil(28 * Std.int(Main.ME.pixelScale));
    }

    public function get_wid(): Int {
        return Math.ceil(this.flow.get_innerWidth());
    }

    public function onResize(): Void {
    }
}

class ListEntry extends ListItem {
    public var data: tool.ItemMetaManager.ItemProgress;
    public var header: ListHeader;
    public var bg: UIBox;
    public var time: Float;
    public var alt: Bool;
    public var icon: Skill;
    public var title: Text;
    public var newTag: h2d.Bitmap;
    public var right: h2d.Object<Dynamic>;
    public var stateBar: Bar;
    public var content: h2d.Object<Dynamic>;
    public var inter: h2d.Interactive;
    public var isPush: Bool;

    public function new(data: tool.ItemMetaManager.ItemProgress, header: ListHeader, flow: h2d.Flow) {
        var var21: String = "";
        this.isPush = false;
        super(flow);
        this.flow = flow;
        this.data = data;
        this.header = header;
        var item: tool.InventItem = tool.InventItem.fromItem(data.itemId, null);
        this.bg = UIBox.drawBoxMain(0.0, 0.0, 0, 0, 0, null);
        this.bg.alpha = 0.2;
        super.addChild(this.bg);
        this.content = new h2d.Object<Dynamic>(this);
        if (item._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var itemKind: tool.InventItemKind = item.kind;
            switch (itemKind) {
                case Weapon(enumParam86):
                    var21 = enumParam86;
                case Active(enumParam87):
                    var21 = enumParam87;
                case Talisman(enumParam88):
                    var21 = enumParam88;
                case BagItem(enumParam89):
                    var21 = enumParam89;
                case __D_Passive:
                    var21 = null;
                case Consumable(enumParam90):
                    var21 = enumParam90;
                case PreciousLoot(enumParam91):
                    var21 = enumParam91;
                case Meta(enumParam92):
                    var21 = enumParam92;
                case Perk(enumParam93):
                    var21 = enumParam93;
                case Skin(enumParam94):
                    var21 = enumParam94;
                case Head(enumParam95):
                    var21 = enumParam95;
                case Aspect(enumParam96):
                    var21 = enumParam96;
                case BossRushStatueUnlock(enumParam97):
                    var21 = enumParam97;
            }
            item._itemData = dataItem.byId.get(var21);
        }
        this.title = Assets.makeText(ItemTools.getBlueprintLocalizedName(item._itemData), null, true, this.content);
        this.icon = new Skill(null, this.content, false);
        this.icon.disableAmmo = true;
        this.icon.useItem(item);
        this.newTag = new h2d.Bitmap(Assets.gameElements.getTile("new", 0, 0.0, 0.0, null), this.content);
        this.alt = false;
        this.time = 0.0;
        this.right = new h2d.Object<Dynamic>(this.content);
        this.stateBar = new Bar(null, this.right);
        this.inter = new h2d.Interactive(this.get_wid(), this.get_hei(), this, null);
        this.inter.onMove = function(e: hxd.Event) {
        var var38: Bool;
        var var17: ListEntry;
        var var21: ListEntry;
        var var22: Bool;
        if (CollectorPanel.ME != null && CollectorPanel.ME.controller != null) {
            var controller2: tool.Controller.ControllerAccess = CollectorPanel.ME.controller;
            var38 = controller2.manualLock || controller2.parent.isLocked || controller2.parent.exclusiveId != null && controller2.parent.exclusiveId != controller2.id || Sys.time() < controller2.parent.suspendTimer;
        } else {
            var38 = true;
        }
        if (!var38) {
            var metaList2: MetaList = CollectorPanel.ME.metaList;
            if (metaList2.entries.length == 0) {
                var17 = null;
            } else {
                if (metaList2.entries[metaList2.selIndex].visible == false) {
                    var21 = null;
                } else {
                    var21 = metaList2.entries[metaList2.selIndex];
                }
                var17 = var21;
            }
            var22 = this == var17;
        } else {
            var22 = true;
        }
        if (var22) {
            return;
        }
        CollectorPanel.ME.metaList.select(CollectorPanel.ME.metaList.entries.indexOf(this, null), false, false, null);
    };
        this.inter.onPush = function(e: hxd.Event) {
        var var28: Bool;
        if (CollectorPanel.ME.controller != null) {
            var controller2: tool.Controller.ControllerAccess = CollectorPanel.ME.controller;
            var28 = controller2.manualLock || controller2.parent.isLocked || controller2.parent.exclusiveId != null && controller2.parent.exclusiveId != controller2.id || Sys.time() < controller2.parent.suspendTimer;
        } else {
            var28 = true;
        }
        if (var28) {
            return;
        }
        CollectorPanel.ME.metaList.select(CollectorPanel.ME.metaList.entries.indexOf(this, null), false, true, null);
        this.isPush = true;
    };
        this.inter.onRelease = this.inter.onOut = (e) -> this.isPush = false;
    }

    public override function get_wid(): Int {
        return Math.ceil(this.flow.get_innerWidth() - Std.int(Std.int(Main.ME.pixelScale) * 10.0));
    }

    public override function get_hei(): Int {
        var icon2: Skill = this.icon;
        var var2: Int = Skill.ICONBG_SIZE;
        var var4: Int = (icon2.mainBg == null ? 0 : 12);
        return Std.int(icon2.get_pixelScale() * (var2 + var4)) + Std.int(Std.int(Main.ME.pixelScale) * 6.0);
    }

    public override function onResize(): Void {
        super.onResize();
        this.icon.onResize();
        var icon2: Skill = this.icon;
        var var36: Float = Std.int(Std.int(Main.ME.pixelScale) * 3.0);
        var var41: Int = Std.int(Std.int(Main.ME.pixelScale) * 3.0);
        icon2.posChanged = true;
        icon2.x = var36;
        icon2.posChanged = true;
        icon2.y = var41;
        var rightWid: Int = Math.ceil(this.get_wid() * 0.22);
        if (this.stateBar != null) {
            var nhei: Int = Math.ceil(this.get_hei() * 0.5);
            var stateBar2: Bar = this.stateBar;
            var var16: Int = rightWid;
            var var17: Int = nhei;
            stateBar2.padX = Std.int(stateBar2.get_pixelScale() * 3.0);
            stateBar2.padY = Std.int(stateBar2.get_pixelScale() * 3.0);
            stateBar2.setInnerSize(var16 - stateBar2.padX * 2, var17 - stateBar2.padY * 2);
            var stateBar3: Bar = this.stateBar;
            var var66: Int = this.get_wid() - rightWid;
            var var74: Int = Std.int(Std.int(Main.ME.pixelScale) * 10.0);
            var var80: Int = this.get_hei() - nhei >> 1;
            stateBar3.posChanged = true;
            stateBar3.x = var66 - var74;
            stateBar3.posChanged = true;
            stateBar3.y = var80;
        }
        var iconX: Float = this.icon.x;
        var icon3: Skill = this.icon;
        var var87: Int = Skill.ICONBG_SIZE;
        var var88: Int = (icon3.mainBg == null ? 0 : 2);
        var textPosX: Float = iconX + Std.int(icon3.get_pixelScale() * (var87 + var88)) + Std.int(Std.int(Main.ME.pixelScale) * 8.0);
        var title2: Text = this.title;
        title2.maxWidthWanted = this.get_wid() - rightWid - Std.int(Std.int(Main.ME.pixelScale) * 20.0) - textPosX;
        title2.onResize();
        this.title.onResize();
        var title3: Text = this.title;
        var var123: Int = this.get_hei() - Math.ceil(this.title.get_textHeight() * this.title.scaleY);
        title3.posChanged = true;
        title3.x = textPosX;
        title3.posChanged = true;
        title3.y = var123 >> 1;
        this.inter.width = this.get_wid();
        this.inter.height = this.get_hei();
        var newTag2: h2d.Bitmap = this.newTag;
        var pixelScale2: Float = Std.int(Main.ME.pixelScale);
        newTag2.posChanged = true;
        newTag2.scaleX = pixelScale2;
        newTag2.posChanged = true;
        newTag2.scaleY = pixelScale2;
        var newTag3: h2d.Bitmap = this.newTag;
        var pixelScale3: Float = Std.int(Main.ME.pixelScale);
        var pixelScale4: Int = Std.int(Main.ME.pixelScale);
        newTag3.posChanged = true;
        newTag3.x = pixelScale3;
        newTag3.posChanged = true;
        newTag3.y = pixelScale4;
        this.bg.onResize(this.get_wid(), this.get_hei());
    }

    public override function sync(ctx: h2d.RenderContext): Void {
        var var34: Bool;
        super.sync(ctx);
        this.time += ctx.elapsedTime;
        var var20: Float = 0.4 * Math.cos(this.time * 15.0);
        this.newTag.alpha = 0.6 + var20;
        if (this.isPush && CollectorPanel.ME.controller != null) {
            var controller2: tool.Controller.ControllerAccess = CollectorPanel.ME.controller;
            var34 = !(controller2.manualLock || controller2.parent.isLocked || controller2.parent.exclusiveId != null && controller2.parent.exclusiveId != controller2.id || Sys.time() < controller2.parent.suspendTimer);
        } else {
            var34 = false;
        }
        if (var34) {
            CollectorPanel.ME.onValidate();
        }
    }
}

@:native("ui._CollectorPanel.ListHeader")
class ListHeader extends ListItem {
    public var group: Int;
    public var text: Text;
    public var line: h2d.Graphics;

    public function new(group: Int, flow: h2d.Flow) {
        super(flow);
        this.flow = flow;
        this.group = group;
        this.line = new h2d.Graphics(this);
        this.text = Assets.makeText(Lang.getGroupName(group, true), 9147597, true, this);
    }

    public override function onResize(): Void {
        this.text.onResize();
        var text2: Text = this.text;
        var var19: Float = Math.ceil(2 * Std.int(Main.ME.pixelScale));
        var var6: Int = super.get_hei();
        var6 -= Math.ceil(this.text.get_textHeight() * this.text.scaleY);
        var6 = var6 >> 1;
        text2.posChanged = true;
        text2.x = var19;
        text2.posChanged = true;
        text2.y = var6;
        var lineHei: Float = Math.max(1.0, Std.int(Main.ME.pixelScale));
        this.line.clear();
        this.line.beginFill(16777215, 0.2);
        this.line.drawRect(0.0, super.get_hei() - lineHei, super.get_wid(), lineHei);
        this.line.endFill();
    }
}

@:native("ui._CollectorPanel.CellCount")
class CellCount extends h2d.Flow {
    public var parentFlow: h2d.Flow;
    public var icon: h2d.Bitmap;
    public var text: Text;

    public function new(p: h2d.Flow) {
        super(p);
        this.parentFlow = p;
        super.set_isVertical(false);
        super.set_overflow(true);
        super.set_horizontalAlign(h2d.FlowAlign.Middle);
        super.set_verticalAlign(h2d.FlowAlign.Middle);
        this.icon = new h2d.Bitmap(Assets.gameElements.getTile("cell", 0, 0.0, 0.0, null), this);
        this.text = Assets.makeText(null, null, true, this);
        this.text.set_textColor(cast(Text.COLORS.get("CE"), Int));
        super.set_borderWidth(12);
        super.set_borderHeight(12);
        this.update();
    }

    public function update(): Void {
        var var16: String;
        var text2: Text = this.text;
        if (pr.Game.ME.hero.cells > 1) {
            var16 = GetText.inlineL113(Lang.t, "::n:: cellules restantes", { _n: pr.Game.ME.hero.cells });
        } else {
            var16 = GetText.inlineL113(Lang.t, "::n:: cellule restante", { _n: pr.Game.ME.hero.cells });
        }
        text2.set_text(var16);
    }

    public function onResize(): Void {
        super.set_borderWidth(12 * Std.int(Main.ME.pixelScale));
        super.set_borderHeight(12 * Std.int(Main.ME.pixelScale));
        super.set_minWidth(super.set_maxWidth(this.parentFlow.maxWidth));
        super.set_horizontalSpacing(4 * Std.int(Main.ME.pixelScale));
        var icon2: h2d.Bitmap = this.icon;
        var pixelScale2: Float = Std.int(Main.ME.pixelScale);
        icon2.posChanged = true;
        icon2.scaleX = pixelScale2;
        icon2.posChanged = true;
        icon2.scaleY = pixelScale2;
        this.text.onResize();
        super.reflow();
    }
}

@:native("ui._CollectorPanel.ItemDesc")
class ItemDesc extends h2d.Object<h2d.TileGroup.ScaleGrid> {
    public var content: h2d.Flow;
    public var resizeContent: (Void -> Void);
    public var parentFlow: h2d.Flow;
    public var bg: UIBox;

    public function new(p: h2d.Flow) {
        super(p);
        this.parentFlow = p;
        this.bg = UIBox.drawBoxMain(0.0, 0.0, 0, 0, 0, null);
        this.bg.alpha = 0.2;
        super.addChild(this.bg);
        this.content = new h2d.Flow(this);
        this.content.set_isVertical(true);
        super.set_visible(false);
    }

    public function onResize(): Void {
        this.content.set_minWidth(this.content.set_maxWidth(this.parentFlow.maxWidth));
        this.content.set_minHeight(Std.int(cast(this.parentFlow.maxHeight, Int) * 0.7));
        this.content.set_verticalSpacing(Std.int(5 * Std.int(Main.ME.pixelScale)));
        if (this.resizeContent != null) {
            this.resizeContent();
        }
        this.content.reflow();
        this.bg.onResize(this.content.get_outerWidth(), this.content.get_outerHeight());
    }
}
