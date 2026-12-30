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

enum __ClosureCtx_23726 {
    Ctx(arg0: Int, arg1: Int, arg2: CollectorPanel);
}

enum __ClosureCtx_23733 {
    Ctx(arg0: ListEntry, arg1: tool.ItemMetaManager.ItemProgress, arg2: Bool, arg3: Bar, arg4: h2d.Bitmap, arg5: CollectorPanel);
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
        var titleText: String;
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
        var zzSmooth0: Null<Bool> = null;
        var hSprite: HSprite = new HSprite(Assets.ui, "walterWhite", 0);
        if (mainFlow2 != null) {
            mainFlow2.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = 0.0;
        pivot2.centerFactorY = 0.0;
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (zzSmooth0 != null) {
            hSprite.smooth = zzSmooth0;
        }
        this.separator = hSprite;
        var layoutKey: String = "co_alphaLine";
        var v02: Null<Float> = (cast Data.gui.byId.get(layoutKey) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + layoutKey;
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
        var var218: String = (this.filterEntries ? Lang.t.get("Afficher objets débloqués", null) : Lang.t.get("Masquer objets débloqués", null));
        var get2: String = Lang.t.get("Retour", null);
        super.createControlLabel(cast ([cast var77, { acts: [21], label: var218, cond: (null : (Void -> Bool)) }, { acts: [16], label: get2, cond: (null : (Void -> Bool)) }] : Array<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; @:optional var onAdd: ((ControlLabel) -> Void); }>));
        var mainFlow3: FlowBox = this.mainFlow;
        var var260: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        mainFlow3.posChanged = true;
        mainFlow3.y -= var260;
        this.fControlLabel.alpha = 0.0;
        var tw2: Tweenie = this.tw;
        
        
        
        

        var _tween: Tween = tw2.create_(function(): Dynamic { return this.mainFlow.y; }, function(_setV: Dynamic) {
        var arg0MainFlow: FlowBox = this.mainFlow;
        arg0MainFlow.posChanged = true;
        arg0MainFlow.y = cast(_setV, Float);
    }, null, this.mainFlow.y + (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height()), TType.TBurnIn, 150.0);
        _tween.onEnd = function() {
        
        var arg0Tw: Tweenie = this.tw;
        
        
        

        var _tween: Tween = Tweenie.inlineL357(arg0Tw, function(): Dynamic { return this.fControlLabel.alpha; }, function(_setV: Dynamic): Void { this.fControlLabel.alpha = cast(_setV, Float); }, null, 1.0, 100.0);
    };
        this.toHighlight = [];
        for (b in pr.Game.ME.hero.blueprints) {
            var i: Int;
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
        this.metaList.select(cast(i, Int), true, true, function() {
        var e: ListEntry = this.metaList.entries[cast(i, Int)];
        e.content.set_visible(true);
        var t: Float = this.unlockedFx(e);
        this.delayer.addS("highlight" + (i == null ? null : Std.string(i)), function() {
        if (this.toHighlight.length > 0) {
            this.highlightNextBluePrint();
        } else {
            this.metaList.select(cast(i, Int), true, true, null);
            this.controller.manualLock = false;
        }
    }, t);
    });
    }

    public function baseFilter(data: tool.ItemMetaManager.ItemProgress): Bool {
        if (!data.hasTag("Deprecated") && !data.hasTag("NoCollectorPanel")) {
            var group2: Int = (cast Data.item.byId.get(data.itemId) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).group;
            if (group2 == 9 && (cast Data.item.byId.get(data.itemId) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).cellCost > 0 || (cast Data.item.byId.get(data.itemId) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).group == 6 || (cast Data.item.byId.get(data.itemId) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).group == 5 || (cast Data.item.byId.get(data.itemId) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).group == 4 || (cast Data.item.byId.get(data.itemId) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).group == 3 || (cast Data.item.byId.get(data.itemId) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).group == 1 || (cast Data.item.byId.get(data.itemId) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).group == 0 || (cast Data.item.byId.get(data.itemId) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).group == 12) {
                return true;
            }
            return (cast Data.item.byId.get(data.itemId) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).group == 13 && (cast Data.item.byId.get(data.itemId) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).cellCost > 0;
        }
        return false;
    }

    public function userFilter(data: tool.ItemMetaManager.ItemProgress): Bool {
        if (data.unlocked) {
            return false;
        }
        var reqItemId: String = (cast Data.item.byId.get(data.itemId) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).commonProps.reqItem;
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
        if (data.unlocked || showAsDone) {
            e.stateBar.showUnlock();
        } else {
            if (pr.Game.ME.user.itemMeta.canInvestOnItem(data.itemId)) {
                e.stateBar.updatePrimary(0.0, data.investedCells / (data.unlocked ? -1 : (cast Data.item.byId.get(data.itemId) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).cellCost));
                e.stateBar.setText(Lang.t.untranslated((data.unlocked ? -1 : (cast Data.item.byId.get(data.itemId) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).cellCost) - data.investedCells));
            } else {
                e.stateBar.showLock();
            }
        }
        e.newTag.set_visible(data.isNew);
    }

    public function makeDesc(data: tool.ItemMetaManager.ItemProgress, flow: h2d.Flow): (Void -> Void) {
        var var40: Bool;
        var i: tool.InventItem = tool.InventItem.fromItem(data.itemId, null);
        var fTitle: h2d.Flow = new h2d.Flow(flow);
        if (i._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var iKind: tool.InventItemKind = i.kind;
            var var15: String;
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
        var var107: String;
        if (group2 == 9) {
            var107 = Lang.t.get("Amélioration {permanente@PE}", null);
        } else {
            var rpTier0 = "Brutality";
            if (i._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var iKind: tool.InventItemKind = i.kind;
                var var15: String;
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
            var var25: Bool;
            if (i._itemData.tier1 != rpTier0) {
                if (i._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var iKind: tool.InventItemKind = i.kind;
                    var var15: String;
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
                var25 = i._itemData.tier2 == rpTier0;
            } else {
                var25 = true;
            }
            var var198: Bool;
            if (var25) {
                if (i._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var iKind: tool.InventItemKind = i.kind;
                    var var15: String;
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
                var var26: Bool;
                if (i._itemData.tier1 != null) {
                    if (i._itemData == null) {
                        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var iKind: tool.InventItemKind = i.kind;
                        var var15: String;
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
                var rpTier1 = "Tactic";
                if (i._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var iKind: tool.InventItemKind = i.kind;
                    var var15: String;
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
                var var260: Bool;
                if (i._itemData.tier1 != rpTier1) {
                    if (i._itemData == null) {
                        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var iKind: tool.InventItemKind = i.kind;
                        var var15: String;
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
                    var260 = i._itemData.tier2 == rpTier1;
                } else {
                    var260 = true;
                }
                var var306: Bool;
                if (var260) {
                    if (i._itemData == null) {
                        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var iKind: tool.InventItemKind = i.kind;
                        var var15: String;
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
                    var var30: Bool;
                    if (i._itemData.tier1 != null) {
                        if (i._itemData == null) {
                            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                            var iKind: tool.InventItemKind = i.kind;
                            var var15: String;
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
                    var rpTier2 = "Survival";
                    if (i._itemData == null) {
                        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var iKind: tool.InventItemKind = i.kind;
                        var var15: String;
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
                    var var369: Bool;
                    if (i._itemData.tier1 != rpTier2) {
                        if (i._itemData == null) {
                            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                            var iKind: tool.InventItemKind = i.kind;
                            var var15: String;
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
                        var369 = i._itemData.tier2 == rpTier2;
                    } else {
                        var369 = true;
                    }
                    var var415: Bool;
                    if (var369) {
                        if (i._itemData == null) {
                            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                            var iKind: tool.InventItemKind = i.kind;
                            var var15: String;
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
                        var var33: Bool;
                        if (i._itemData.tier1 != null) {
                            if (i._itemData == null) {
                                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                var iKind: tool.InventItemKind = i.kind;
                                var var15: String;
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
                        var rpTier3 = "Brutality";
                        if (i._itemData == null) {
                            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                            var iKind: tool.InventItemKind = i.kind;
                            var var15: String;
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
                        var var478: Bool;
                        if (i._itemData.tier1 != rpTier3) {
                            if (i._itemData == null) {
                                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                var iKind: tool.InventItemKind = i.kind;
                                var var15: String;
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
                            var478 = i._itemData.tier2 == rpTier3;
                        } else {
                            var478 = true;
                        }
                        var var37: Bool;
                        if (var478) {
                            var rpTier4 = "Tactic";
                            if (i._itemData == null) {
                                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                var iKind: tool.InventItemKind = i.kind;
                                var var15: String;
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
                            if (i._itemData.tier1 != rpTier4) {
                                if (i._itemData == null) {
                                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                    var iKind: tool.InventItemKind = i.kind;
                                    var var15: String;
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
                                var37 = i._itemData.tier2 == rpTier4;
                            } else {
                                var37 = true;
                            }
                        } else {
                            var37 = false;
                        }
                        if (var37) {
                            var107 = ((Lang.getGroupName(cast(i.getGroup(), Int)) : LocaleString).add(Lang.t.untranslated(" ")) : LocaleString).add(StringTools.trim(Lang.t.get(" {Brutalité@BR} / {Tactique@TA}", null)));
                        } else {
                            var rpTier5 = "Brutality";
                            if (i._itemData == null) {
                                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                var iKind: tool.InventItemKind = i.kind;
                                var var15: String;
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
                            var var38: Bool;
                            if (i._itemData.tier1 != rpTier5) {
                                if (i._itemData == null) {
                                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                    var iKind: tool.InventItemKind = i.kind;
                                    var var15: String;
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
                                var38 = i._itemData.tier2 == rpTier5;
                            } else {
                                var38 = true;
                            }
                            if (var38) {
                                var rpTier6 = "Survival";
                                if (i._itemData == null) {
                                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                    var iKind: tool.InventItemKind = i.kind;
                                    var var15: String;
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
                                if (i._itemData.tier1 != rpTier6) {
                                    if (i._itemData == null) {
                                        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                        var iKind: tool.InventItemKind = i.kind;
                                        var var15: String;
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
                                    var40 = i._itemData.tier2 == rpTier6;
                                } else {
                                    var40 = true;
                                }
                            } else {
                                var40 = false;
                            }
                            if (var40) {
                                var107 = ((Lang.getGroupName(cast(i.getGroup(), Int)) : LocaleString).add(Lang.t.untranslated(" ")) : LocaleString).add(StringTools.trim(Lang.t.get(" {Brutalité@BR} / {Survie@SU}", null)));
                            } else {
                                var rpTier7 = "Tactic";
                                if (i._itemData == null) {
                                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                    var iKind: tool.InventItemKind = i.kind;
                                    var var15: String;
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
                                var var41: Bool;
                                if (i._itemData.tier1 != rpTier7) {
                                    if (i._itemData == null) {
                                        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                        var iKind: tool.InventItemKind = i.kind;
                                        var var15: String;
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
                                    var41 = i._itemData.tier2 == rpTier7;
                                } else {
                                    var41 = true;
                                }
                                var var42: Bool;
                                if (var41) {
                                    var rpTier8 = "Survival";
                                    if (i._itemData == null) {
                                        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                        var iKind: tool.InventItemKind = i.kind;
                                        var var15: String;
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
                                    if (i._itemData.tier1 != rpTier8) {
                                        if (i._itemData == null) {
                                            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                            var iKind: tool.InventItemKind = i.kind;
                                            var var15: String;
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
                                        var42 = i._itemData.tier2 == rpTier8;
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
        var zzSmooth1: Null<Bool> = null;
        var hSprite: HSprite = new HSprite(Assets.ui, "walterWhite", 0);
        if (flow != null) {
            flow.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = 0.0;
        pivot2.centerFactorY = 0.0;
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (zzSmooth1 != null) {
            hSprite.smooth = zzSmooth1;
        }
        var line1: HSprite = hSprite;
        var rpGuiKey = "co_alphaLine";
        var v02: Null<Float> = (cast Data.gui.byId.get(rpGuiKey) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + rpGuiKey;
        }
        line1.alpha = cast(v02, Float);
        var desc: Text = Assets.makeText(i.getGameplayDesc(null), null, true, flow);
        var fLore: h2d.Flow = new h2d.Flow(flow);
        var var790: String;
        if ((cast Data.item.byId.get(data.itemId) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).ambiantDesc != null) {
            var790 = Lang.t.get((cast Data.item.byId.get(data.itemId) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).ambiantDesc, null);
        } else {
            var790 = Lang.t.untranslated("");
        }
        var lore: Text = Assets.makeText(var790, Text.COLORS.get("ST"), true, fLore);
        var zzSmooth2: Null<Bool> = null;
        var hSprite2: HSprite = new HSprite(Assets.ui, "walterWhite", 0);
        if (flow != null) {
            flow.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = 0.0;
        pivot3.centerFactorY = 0.0;
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (zzSmooth2 != null) {
            hSprite2.smooth = zzSmooth2;
        }
        var line2: HSprite = hSprite2;
        var rpGuiKey2 = "co_alphaLine";
        var v03: Null<Float> = (cast Data.gui.byId.get(rpGuiKey2) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v03 == null) {
            throw "Castle - GUI : there is no float value for " + rpGuiKey2;
        }
        line2.alpha = cast(v03, Float);
        var status: Text = Assets.makeText(null, null, true, flow);
        if (!pr.Game.ME.user.itemMeta.canInvestOnItem(data.itemId)) {
            var item: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = Data.item.byId.get(data.itemId);
            var user: User = pr.Game.ME.user;
            if (item.commonProps.reqItem != null && !user.itemMeta.hasUnlockedItem(item.commonProps.reqItem)) {
                status.set_text(GetText.inlineL113(Lang.t, "{Verrouillé@LO} : débloquer \"::name::\"", { _name: Lang.t.get((item.commonProps : Data.Item_commonProps).reqItem.name, null) }));
            } else {
                var var890: Bool;
                if ((cast item : Data.Item).dlc != null) {
                    var itemDlc: String = item.dlc;
                    var var848: Bool;
                    if (itemDlc != null) {
                        var enumFromCdbId: tool.DLCId = tool.DLC.getEnumFromCdbId(itemDlc);
                        if (tool.DLC.installMaskCacheDirty) {
                            var var75: Int = 0;
                            var var76: Int = 1;
                            for (var83 in Type.allEnums(tool.DLCId)) {
                                var steamId: Int = tool.DLC.getSteamId(var83);
                                var isDlcInstalled2: Bool = Api.isDlcInstalled(steamId);
                                if (isDlcInstalled2) {
                                    var75 = var75 | var76;
                                }
                                var76 = var76 << 1;
                            }
                            tool.DLC.installMask = var75;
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
                    var dlcEnum: tool.DLCId = tool.DLC.getEnumFromCdbId(item.dlc);
                    status.set_text(GetText.inlineL113(Lang.t, "{Locked@LO}: requires DLC ::dlcName:: || DLC possession warning", { _dlcName: tool.DLC.getDLCName(dlcEnum) }));
                } else {
                    if (user.itemMeta.countUnlockedItems() < cast(item.commonProps.reqUnlocks, Int)) {
                        var n: Int = (cast(item.commonProps.reqUnlocks, Int) : Int) - user.itemMeta.countUnlockedItems();
                        if (n > 1) {
                            status.set_text(GetText.inlineL113(Lang.t, "{Verrouillé@LO} : débloquer ::n:: objets supplémentaires", { _n: n }));
                        } else {
                            status.set_text(GetText.inlineL113(Lang.t, "{Verrouillé@LO} : débloquer 1 objet supplémentaire", null));
                        }
                    }
                }
            }
        } else {
            var group3: Int = (cast Data.item.byId.get(data.itemId) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).group;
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
            var width:Float = maxWidth2 - var49;
        title.maxWidthWanted = width;
        title.onResize();
        title.onResize();
        fTitle.reflow();
        var maxWidth5: Null<Int> = flow.maxWidth;
        var var60: Float = this.get_pixelScale() * 6.0;
        var var61: Int = cast(maxWidth5, Int);
        var var62: Int = Std.int(var60);
        var rpPos: Float = var61 - var62;
        line1.posChanged = true;
        line1.scaleX = rpPos;
        var pixelScale: Float = this.get_pixelScale();
        var rpPos2: Float = pixelScale;
        line1.posChanged = true;
        line1.scaleY = rpPos2;
        var var77: Int = Std.int(this.get_pixelScale() * 3.0);
        flow.getProperties(line1).paddingLeft = var77;
        var var84: Int = Std.int(this.get_pixelScale() * 5.0);
        flow.getProperties(desc).paddingLeft = var84;
        var var93: Int = Std.int(cast(flow.minHeight, Int) * 0.4);
        flow.getProperties(desc).minHeight = var93;
        var maxWidth3: Int = cast(flow.maxWidth, Int);
        var var103: Int = flow.getProperties(desc).paddingLeft * 2;
            var width:Float = maxWidth3 - var103;
        desc.maxWidthWanted = width;
        desc.onResize();
        desc.onResize();
        var var113: Int = Std.int(this.get_pixelScale() * 5.0);
        fLore.set_paddingLeft(var113);
        var var121: Int = Std.int(cast(flow.minHeight, Int) * 0.25);
        fLore.set_minHeight(var121);
        fLore.set_verticalAlign(h2d.FlowAlign.Bottom);
        var maxWidth6: Int = cast(flow.maxWidth, Int);
        var var132: Int = fLore.paddingLeft * 2;
            var width:Float = maxWidth6 - var132;
        lore.maxWidthWanted = width;
        lore.onResize();
        lore.onResize();
        fLore.reflow();
        var maxWidth7: Null<Int> = flow.maxWidth;
        var var144: Float = this.get_pixelScale() * 6.0;
        var var145: Int = cast(maxWidth7, Int);
        var var146: Int = Std.int(var144);
        var rpPos3: Float = var145 - var146;
        line2.posChanged = true;
        line2.scaleX = rpPos3;
        var pixelScale2: Float = this.get_pixelScale();
        var rpPos4: Float = pixelScale2;
        line2.posChanged = true;
        line2.scaleY = rpPos4;
        var var163: Int = Std.int(this.get_pixelScale() * 3.0);
        flow.getProperties(line2).paddingLeft = var163;
        var var171: Int = Std.int(this.get_pixelScale() * 5.0);
        flow.getProperties(status).paddingLeft = var171;
        var var180: Int = Std.int(cast(flow.minHeight, Int) * 0.2);
        flow.getProperties(status).minHeight = var180;
        var maxWidth4: Int = cast(flow.maxWidth, Int);
        var var190: Int = flow.getProperties(status).paddingLeft * 2;
            var width:Float = maxWidth4 - var190;
        status.maxWidthWanted = width;
        status.onResize();
        status.onResize();
        return;
    };
    }

    public function makeItem(k: String): tool.InventItem {
        var itemGen: ItemGen = new ItemGen(pr.Game.ME.curLevel.map.seed + this.get_itemPops(), pr.Game.ME.isScoring());
        var i: tool.InventItem = tool.InventItem.fromItem(k, null);
        if (this.collectorNpc._level.map.id == "T_Bank" && pr.Game.ME.data.bankReplacedLevel != null) {
            i.setItemLevel((cast Data.level.byId.get(pr.Game.ME.data.bankReplacedLevel) : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).baseLootLevel + 1);
        } else {
            i.setItemLevel(this.collectorNpc._level.map.lootLevel + 1);
        }
        var canReceiveAffixes2: Bool = i.canReceiveAffixes();
        var tries: Int;
        if (canReceiveAffixes2) {
            tries = 50;
            var upFinal: Int = 0;
            var rng: Rand = new Rand(pr.Game.ME.curLevel.map.seed + this.get_itemPops());
            var var77: Int = pr.Game.ME.user.itemMeta.f_getMaxUpgradeLevel() + 1;
            for (up in 1...var77) {
                var r: Float;
                r = (pr.Game.ME != null && pr.Game.ME.data.cgData != null ? (pr.Game.ME.data.cgData.prctForge[up - 1] >= 0.0 ? pr.Game.ME.data.cgData.prctForge[up - 1] : (pr.Game.ME.user != null ? pr.Game.ME.user.itemMeta.f_getIngameLootRatio(up) : 0.0)) : (pr.Game.ME.user != null ? pr.Game.ME.user.itemMeta.f_getIngameLootRatio(up) : 0.0));
                if (r <= 0.0) {
                    continue;
                }
                var comp: Float;
                comp = rng.rand();
                if (r >= comp) {
                    upFinal = up;
                }
            }
            var var122: Int;
            do {
                if (itemGen.generateStats(i, pr.Game.ME.user, upFinal, false, true, (null : Array<String>))) {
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
                var var139: Int;
                do {
                    if (itemGen.generateStats(otherItem, pr.Game.ME.user, i.getUpgradeLevel(), false, true, (null : Array<String>))) {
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
        var i: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = Data.item.byId.get(k);
        var hero: en.Hero = pr.Game.ME.hero;
        var iGroup: Int = i.group;
        switch (iGroup) {
            case 0, 1, 2, 3, 4, 5, 6, 7:
                if (pr.Game.ME.data.cgData == null || !pr.Game.ME.data.cgData.itemIsLocked(i.id)) {
                    var i1: tool.InventItem;
                    i1 = this.makeItem(k);
                    var ei: en.inter.ItemDrop;
                    ei = new en.inter.ItemDrop(pr.Game.ME.curLevel, this.collectorNpc.cx, this.collectorNpc.cy, i1, true, false);
                    ei.init();
                    ei.dx = (0.15 + 0.1 * this.get_itemPops()) * ((this.get_itemPops() : Int) % 2 == 0 ? 1 : -1);
                    ei.dy = -0.45;
                    (this : ui.CollectorPanel).set_itemPops((this : ui.CollectorPanel).get_itemPops() + 1);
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
        Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/upgrade_new_blueprint.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
        var r: { var hei: Int; var wid: Int; var x: Float; var y: Float; } = this.getEntryRect(e);
        var d: Float = 0.25;
        var c0: Int = 5663480;
        var c1: Int = 7490464;
        var pad: Int = Std.int(this.get_pixelScale() * 10.0);
        var n: Int = 150;
        var finalizeBorder: ((HParticle) -> Void) = function(__lam0: HParticle): Void {
            __lam0.setFadeS(0.7 + Math.random() * 0.30000000000000004, 0.0, 0.2 + Math.random() * 0.09999999999999998);
            __lam0.colorAnimS(c0, c1, (0.3 + Math.random() * 0.5 : Float));
            __lam0.alphaFlicker = 0.5;
            __lam0.frictX = __lam0.frictY = 0.96 + (Math.random() * 0.020000000000000018 : Float);
            __lam0.scaleX = this.get_pixelScale() * ((1.5 + Math.random() * 0.5) * (Std.random(2) * 2 - 1));
            __lam0.scaleY = this.get_pixelScale() * ((1.0 + Math.random() * 0.5) * (Std.random(2) * 2 - 1));
            __lam0.scaleMul = 0.94 + Math.random() * 0.030000000000000027;
            __lam0.set_lifeS(0.3 + Math.random() * 0.2);
        };
        var p: HParticle;
        for (i in 0...n) {
            var fxTile: tool.FxTileCache.FxTile;
            fxTile = new tool.FxTileCache.FxTile(null, Assets.fx.getTileRandom("fxLineWhite", (null : ((Int) -> Int)), null));
            p = this.fxPool.alloc(this.fxSb, fxTile, this.metaList.listFlow.x + r.x + pad + (r.wid - pad * 2) * i / (n - 1), r.y, (null : { var __alloc: Int; }), null);
            finalizeBorder(p);
            var var80: Float;
            var80 = d * i / n;
            p.set_delayS(var80);
            var fxTile2: tool.FxTileCache.FxTile;
            fxTile2 = new tool.FxTileCache.FxTile(null, Assets.fx.getTileRandom("fxLineWhite", (null : ((Int) -> Int)), null));
            p = this.fxPool.alloc(this.fxSb, fxTile2, this.metaList.listFlow.x + r.x + pad + (r.wid - pad * 2) * i / (n - 1), r.y + r.hei, (null : { var __alloc: Int; }), null);
            finalizeBorder(p);
            var var127: Float;
            var127 = d * i / n;
            p.set_delayS(var127);
        }
        n = 5;
        for (i in 0...n) {
            var fxTile3: tool.FxTileCache.FxTile;
            fxTile3 = new tool.FxTileCache.FxTile(null, Assets.fx.getTileRandom("fxLineWhite", (null : ((Int) -> Int)), null));
            p = this.fxPool.alloc(this.fxSb, fxTile3, this.metaList.listFlow.x + r.x + r.wid, r.y + pad + (r.hei - pad * 2) * i / (n - 1), (null : { var __alloc: Int; }), null);
            p.rotation = 1.57;
            finalizeBorder(p);
            p.set_delayS(d);
        }
        var _tween: Tween = Tweenie.inlineL357(this.tw, function(): Dynamic { return e.content.alpha; }, function(_setV: Dynamic): Void { e.content.alpha = cast(_setV, Float); }, cast 0, 1.0, d * 1000.0);
        return d + 0.75;
    }

    public function updateItemDesc(): Void {
        if (this.itemDesc == null) {
            return;
        }
        this.itemDesc.set_visible(true);
        this.itemDesc.content.removeChildren();
        var metaList2: MetaList = this.metaList;
        var var11: ListEntry;
        if (metaList2.entries.length == 0) {
            var11 = null;
        } else {
            var var14: ListEntry;
            if (metaList2.entries[metaList2.selIndex].visible == false) {
                var14 = null;
            } else {
                var14 = metaList2.entries[metaList2.selIndex];
            }
            var11 = var14;
        }
        var var17: (Void -> Void);
        if (var11 != null) {
            var metaList3: MetaList = this.metaList;
            var var36: ListEntry;
            if (metaList3.entries.length == 0) {
                var36 = null;
            } else {
                var var16: ListEntry;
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
        if (this.metaList.nVisibleEntries == 0) {
            return 0;
        }
        var metaList2: MetaList = this.metaList;
        var entry: ListEntry;
        if (metaList2.entries.length == 0) {
            entry = null;
        } else {
            var var10: ListEntry;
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
        var var28: Bool;
        if (cd2.fastCheck.exists(50331648)) {
            var28 = true;
        } else {
            var rtCallback: Void->Void = null;
            cd2._setCd(50331648, var82, false, rtCallback);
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






            var _tween: Tween = Tweenie.inlineL357(tw2, function(): Dynamic { return icon.scaleX; }, function(_setV: Dynamic) {
        icon.posChanged = true;
        icon.scaleX = cast(_setV, Float);
    }, null, icon.scaleX * 0.5, 100.0);
            var tw3: Tweenie = this.tw;






            _tween = Tweenie.inlineL357(tw3, function(): Dynamic { return icon.scaleY; }, function(_setV: Dynamic) {
        icon.posChanged = true;
        icon.scaleY = cast(_setV, Float);
    }, null, icon.scaleY * 0.5, 100.0);
            var tw4: Tweenie = this.tw;






            _tween = Tweenie.inlineL357(tw4, function(): Dynamic { return icon.x; }, function(_setV: Dynamic) {
        icon.posChanged = true;
        icon.x = cast(_setV, Float);
    }, null, tx, 100.0);
            var tw5: Tweenie = this.tw;






            _tween = Tweenie.inlineL357(tw5, function(): Dynamic { return icon.y; }, function(_setV: Dynamic) {
        icon.posChanged = true;
        icon.y = cast(_setV, Float);
    }, null, to.y, 100.0);
            var tween: Tween = _tween;
            if (done) {
                this.controller.manualLock = true;
            }
            _tween.onEnd = function():Void {
            var leftFlow2: h2d.Flow = this.leftFlow;
            var t = leftFlow2.globalToLocal(sb.localToGlobal(new h2d.col.Point(sb.padX + sb.innerWid * sb.primaryPos.to, sb.padY)));
            for (i in 0...20) {
                var assetsFxTile: tool.FxTileCache;
                assetsFxTile = Assets.fxTile;
                var var21: tool.FxTileCache.FxTile;
                var21 = assetsFxTile._fxDotWhite[Std.random(assetsFxTile._fxDotWhite.length)];
                var tX: Float;
                tX = t.x;
                var tY: Float;
                tY = t.y;
                var var73: Bar;
                var73 = sb;
                var innerHei2: Int;
                innerHei2 = var73.innerHei;
                var var78: Float;
                var78 = tY + innerHei2 / 20.0 * i;
                var var81: Float;
                var81 = Math.random() * 3.0;
                var p: HParticle;
                p = this.fxPool.alloc(this.fxSb, var21, tX, var78 + var81, (null:{var __alloc:Int;}), null);
                var get2: Int;
                get2 = cast(Text.COLORS.get("CE"), Int);
                var rtFactor = 1.0;
                var var90: Float;
                var rtWhitevar90 = 16777215;
                var90 = (rtWhitevar90 >>> 16 : UInt);
                var var41: Float;
                var41 = (get2 >>> 16 : UInt);
                var var31: Float;
                var31 = var90 + (var41 - var90) * rtFactor;
                p.r = Std.int((var31 > 0.0 ? var31 + 0.5 : (var31 < 0.0 ? var31 - 0.5 : 0.0))) / 255.0;
                var var108: Float;
                var rtWhitevar108 = 16777215;
                var108 = (rtWhitevar108 >>> 8 & 255 : UInt);
                var var43: Float;
                var43 = (get2 >>> 8 & 255 : UInt);
                var var115: Float;
                var115 = var108 + (var43 - var108) * rtFactor;
                p.g = Std.int((var115 > 0.0 ? var115 + 0.5 : (var115 < 0.0 ? var115 - 0.5 : 0.0))) / 255.0;
                var var127: Float;
                var rtWhitevar127 = 16777215;
                var127 = (rtWhitevar127 & 255 : UInt);
                var var45: Float;
                var45 = (get2 & 255 : UInt);
                var var132: Float;
                var132 = var127 + (var45 - var127) * rtFactor;
                p.b = Std.int((var132 > 0.0 ? var132 + 0.5 : (var132 < 0.0 ? var132 - 0.5 : 0.0))) / 255.0;
                p.dx = (0.1 + Math.random() * 0.9) * (Std.random(2) * 2 - 1);
                p.dy = (0.1 + Math.random() * 0.9) * (Std.random(2) * 2 - 1);
                var var167: CollectorPanel;
                var167 = this;
                var pixelScale: (Void -> Float);
                p.scaleX = p.scaleY = var167.get_pixelScale();
                p.set_lifeS(0.1 + Math.random() * 0.19999999999999998);
            }
            if (icon != null && icon.parent != null) {
                icon.parent.removeChild(icon);
            }
            if (done) {
                this.updateEntry(itemData, entry, true);
                this.onComplete(itemData);
                Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/jingle_unlock_collector1.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
            } else {
                this.updateEntry(itemData, entry, false);
            }
            };
        }
        return (done ? 2 : 1);
    }

    public function completeFx(data: tool.ItemMetaManager.ItemProgress): Float {
        var metaList2: MetaList = this.metaList;
        var var8: ListEntry;
        if (metaList2.entries.length == 0) {
            var8 = null;
        } else {
            var var12: ListEntry;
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
        var p: HParticle;
        while (j < 5) {
            j++;
            for (i in 0...n) {
                var fxTile: tool.FxTileCache.FxTile;
                fxTile = new tool.FxTileCache.FxTile(null, Assets.fx.getTileRandom("fxDotLarge", (null : ((Int) -> Int)), null));
                var var78: Float;
                var78 = r.x + pad + (r.wid - 40 - pad * 2.0) * i / (n - 1);
                var rY: Float;
                rY = r.y;
                var var82: Float;
                var82 = r.hei - pad;
                var var83: Float;
                var83 = Math.random() * (var82 - pad);
                p = this.fxPool.alloc(this.fxSb, fxTile, var78, rY + (pad + var83), (null : { var __alloc: Int; }), null);
                p.setFadeS(0.3 + Math.random() * 0.10000000000000003, 0.0, 0.2 + Math.random() * 0.09999999999999998);
                p.colorAnimS(c0, c1, 0.3 + Math.random() * 0.5);
                var pixelScale: Float;
                pixelScale = this.get_pixelScale();
                var var104: Float;
                var104 = 1.0 + Math.random();
                p.scaleX = p.scaleY = pixelScale * var104;
                p.scaleMul = 0.97 + Math.random() * 0.020000000000000018;
                p.set_lifeS(0.4);
                p.dx = Math.random() * 3.0;
                p.frictX = p.frictY = 0.97 + Math.random() * 0.010000000000000009;
                var var124: Float;
                var124 = d * i / n;
                p.set_delayS(var124);
            }
        }
        pad = 10.0 * this.get_pixelScale();
        n = 150;
        var finalizeBorder: ((HParticle) -> Void) = function(__lam0: HParticle): Void {
            __lam0.setFadeS(0.7 + Math.random() * 0.30000000000000004, 0.0, 0.2 + Math.random() * 0.09999999999999998);
            var var22: Float = 0.3 + Math.random() * 0.5;
            __lam0.colorAnimS(c0, c1, var22);
            __lam0.alphaFlicker = 0.5;
            __lam0.frictX = __lam0.frictY = 0.96 + Math.random() * 0.020000000000000018;
            __lam0.scaleX = this.get_pixelScale() * ((1.5 + Math.random() * 0.5) * (Std.random(2) * 2 - 1));
            __lam0.scaleY = this.get_pixelScale() * ((1.0 + Math.random() * 0.5) * (Std.random(2) * 2 - 1));
            __lam0.scaleMul = 0.94 + Math.random() * 0.030000000000000027;
            __lam0.set_lifeS(0.3 + Math.random() * 0.2);
        };
        for (i1 in 0...n) {
            var fxTile3: tool.FxTileCache.FxTile;
            fxTile3 = new tool.FxTileCache.FxTile(null, Assets.fx.getTileRandom("fxLineWhite", (null : ((Int) -> Int)), null));
            p = this.fxPool.alloc(this.fxSb, fxTile3, r.x + r.wid - pad - (r.wid - pad * 2.0) * i1 / (n - 1), r.y, (null : { var __alloc: Int; }), null);
            finalizeBorder(p);
            var var174: Float;
            var174 = d * i1 / n;
            p.set_delayS(var174);
            var fxTile2: tool.FxTileCache.FxTile;
            fxTile2 = new tool.FxTileCache.FxTile(null, Assets.fx.getTileRandom("fxLineWhite", (null : ((Int) -> Int)), null));
            p = this.fxPool.alloc(this.fxSb, fxTile2, r.x + r.wid - pad - (r.wid - pad * 2.0) * i1 / (n - 1), r.y + r.hei, (null : { var __alloc: Int; }), null);
            finalizeBorder(p);
            var var222: Float;
            var222 = d * i1 / n;
            p.set_delayS(var222);
        }
        n = 5;
        for (i in 0...n) {
            var fxTile4: tool.FxTileCache.FxTile;
            fxTile4 = new tool.FxTileCache.FxTile(null, Assets.fx.getTileRandom("fxLineWhite", (null : ((Int) -> Int)), null));
            p = this.fxPool.alloc(this.fxSb, fxTile4, r.x, r.y + pad + (r.hei - pad * 2.0) * i / (n - 1), (null : { var __alloc: Int; }), null);
            p.rotation = 1.57;
            finalizeBorder(p);
            p.set_delayS(d);
        }
        return 1.1;
    }

    public function onComplete(data: tool.ItemMetaManager.ItemProgress): Void {
        this.controller.manualLock = true;
        var t: Float = this.completeFx(data);
        this.delayer.addS(null, function() {
        this.fControlLabel.set_visible(false);
        this.blur(cast 6, 1.15);
        new RewardPopup(Data.item.byId.get(data.itemId), function() {
        this.controller.manualLock = false;
        this.fControlLabel.set_visible(true);
        this.metaList.filterEntries(this.filterEntries, null);
        this.updateEntries();
        this.updateItemDesc();
        this.unblur();
    });
    }, t);
        this.applyEffect(data.itemId);
    }

    public function investAutoFire(): Bool {
        if (this.cd.fastCheck.exists(62914560)) {
            return false;
        }
        var cd3: Cooldown = this.cd;
        var cd2: Cooldown = this.cd;
        var var36: Float;
        if (this.cd.fastCheck.exists(67108864)) {
            var var31: Float = this.adds / 30.0;
            var36 = 0.06 * (1.0 - 0.95 * (var31 < 0.0 ? 0.0 : (var31 > 1.0 ? 1.0 : var31)));
        } else {
            var36 = 0.2;
        }
        cd3._setCd(62914560, var36 * cd2.baseFps, false, null);
        var cd4: Cooldown = this.cd;
        cd4._setCd(67108864, 0.3 * this.cd.baseFps, false, null);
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
    if (this.controller != null) {
        this.controller.dispose();
    }
    this.controller = null;
    Tweenie.inlineL357(this.tw, function(): Dynamic { return this.fControlLabel.alpha; }, function(_setV: Dynamic): Void { this.fControlLabel.alpha = cast(_setV, Float); }, null, 0.0, 100.0);
    this.mainFlowTween = this.tw.create_(function(): Dynamic { return this.mainFlow.y; }, function(_setV: Dynamic): Void {
        var arg0MainFlow: FlowBox = this.mainFlow;
        arg0MainFlow.posChanged = true;
        arg0MainFlow.y = cast(_setV, Float);
    }, null, this.mainFlow.y - (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height()), TType.TBurnIn, 150.0);
    this.mainFlowTween.onEnd = function() {
        this.mainFlowTween = null;
        this.destroyed = true;
    };
    Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_back.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
    if (pr.Game.ME != null && !pr.Game.ME.destroyed) {
        pr.Game.ME.resume();
    }
    if (this.collectorNpc != null) {
        this.collectorNpc.onPanelClose();
    }
}

    public function onValidate(): Void {
        if (this.investAutoFire()) {
            var n: Int = 0;
            var addsPerFrame: Int = this.getAddsPerFrame();
            while (n < addsPerFrame) {
                n++;
                var r: Int = this.tryInvest();
                if (r > 0) {
                    this.cellCount.update();
                    var cd2: Cooldown = this.cd;
                    var var44: Float = 0.066 * this.cd.baseFps;
                    var var15: Bool;
                    if (cd2.fastCheck.exists(71303168)) {
                        var15 = true;
                    } else {
                        cd2._setCd(71303168, var44, false, null);
                        var15 = false;
                    }
                    if (!var15) {
                        Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/upgrade_invest.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
                    }
                    if (r >= 2) {
                        break;
                    }
                } else {
                    if (!this.cd.fastCheck.exists(75497472)) {
                        var metaList2: MetaList = this.metaList;
                        var var38: ListEntry;
                        if (metaList2.entries.length == 0) {
                            var38 = null;
                        } else {
                            var var41: ListEntry;
                            if (metaList2.entries[metaList2.selIndex].visible == false) {
                                var41 = null;
                            } else {
                                var41 = metaList2.entries[metaList2.selIndex];
                            }
                            var38 = var41;
                        }
                        this.cpBaseX = var38.x;
                        var cd3: Cooldown = this.cd;
                        cd3._setCd(75497472, 0.4 * this.cd.baseFps, false, function() {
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
                        });
                    }
                    var cd4: Cooldown = this.cd;
                    var var197: Float = 0.1 * this.cd.baseFps;
                    var var201: Bool;
                    if (cd4.fastCheck.exists(79691776)) {
                        var201 = true;
                    } else {
                        cd4._setCd(79691776, var197, false, null);
                        var201 = false;
                    }
                    if (!var201) {
                        Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_error2.wav", hxd.res.Sound); }) : hxd.res.Sound), cast 1);
                    }
                    break;
                }
            }
        }
    }

    public override function onResize(): Void {
        super.onResize();
        var leftRightRatio: Float = 0.6;
        var var46: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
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
            var var111: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
            var var41: Float = Std.int(var111 - this.mainFlow.get_outerWidth()) >> 1;
            var var125: Int = Std.int(this.fControlLabel.y - this.mainFlow.get_outerHeight()) >> 1;
            mainFlow2.posChanged = true;
            mainFlow2.x = var41;
            mainFlow2.posChanged = true;
            mainFlow2.y = var125;
        } else {
            var mainFlow3: FlowBox = this.mainFlow;
            var var134: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
            var var139: Float = var134 - this.mainFlow.get_outerWidth();
            var var142: Int = Std.int(var139) >> 1;
            mainFlow3.posChanged = true;
            mainFlow3.x = var142;
            mainFlow3.posChanged = true;
            mainFlow3.y = this.mainFlow.y;
        }
    }

    public override function update(): Void {
        super.update();
        if (!this.metaList.isBatchProcessingDone) {
            this.metaList.processEntriesBatch();
        }
        this.cm.update(this.tmod);
        this.fxPool.update(this.tmod * 0.5, null);
        if (this.controller != null) {
            var controller4: tool.Controller.ControllerAccess = this.controller;
            var var130: Bool = controller4.isPressed(16);
            if (var130) {
                this.close();
                return;
            }
            if (this.metaList.nVisibleEntries != 0) {
                var metaList4: MetaList;
                metaList4 = this.metaList;
                var var140: Bool;
                if (metaList4.nVisibleEntries == 0) {
                    var140 = false;
                } else {
                    var var141: Int;
                    var141 = 0;
                    var var142: Int;
                    var142 = 0;
                    var entriesLength: Int;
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
                var var248: Bool;
                if (!var140) {
                    var var243: Bool = this.controller.isDownDir(10);
                    var248 = var243 && !this.cd.fastCheck.exists(54525952);
                } else {
                    var248 = this.controller.isPressedDir(10);
                }
                if (var248) {
                    var var350: Bool;
                    var350 = Math.isNaN(this.cpBaseX);
                    if (!var350) {
                        var cd2: Cooldown;
                        cd2 = this.cd;
                        for (var40 in cd2.cdList) {
                            if (var40.k == 75497472) {
                                var cdList2: Array<CdInst>;
                                cdList2 = cast cd2.cdList;
                                cd2.cdList.remove(var40);
                                var40.frames = 0.0;
                                var40.cb = null;
                                cd2.fastCheck.remove(var40.k);
                                break;
                            }
                        }
                        var metaList2: MetaList;
                        metaList2 = this.metaList;
                        var var368: ListEntry;
                        if (metaList2.entries.length == 0) {
                            var368 = null;
                        } else {
                            var var45: ListEntry;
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
                    var cooldownOwner2 = this.cd;
                    var cooldownRate2 = this.cd;
                    cooldownOwner2._setCd(54525952, (this.cd.fastCheck.exists(58720256) ? 0.06 : 0.2) * cooldownRate2.baseFps, false, null);
                    this.cd._setCd(58720256, 0.3 * this.cd.baseFps, false, null);
                }
                var metaList5: MetaList;
                metaList5 = this.metaList;
                var var488: Bool;
                if (metaList5.nVisibleEntries == 0) {
                    var488 = false;
                } else {
                    var var492: Int;
                    var492 = metaList5.entries.length - 1;
                    var var493: Int;
                    var493 = 0;
                    var entriesLength2: Int;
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
                var var609: Bool;
                if (!var488) {
                    var var602: Bool = this.controller.isDownDir(12);
                    var609 = var602 && !this.cd.fastCheck.exists(54525952);
                } else {
                    var609 = this.controller.isPressedDir(12);
                }
                if (var609) {
                    var var711: Bool;
                    var711 = Math.isNaN(this.cpBaseX);
                    if (!var711) {
                        var cd5: Cooldown;
                        cd5 = this.cd;
                        for (var717 in cd5.cdList) {
                            if (var717.k == 75497472) {
                                var cdList3: Array<CdInst>;
                                cdList3 = cast cd5.cdList;
                                cd5.cdList.remove(var717);
                                var717.frames = 0.0;
                                var717.cb = null;
                                cd5.fastCheck.remove(var717.k);
                                break;
                            }
                        }
                        var metaList3: MetaList;
                        metaList3 = this.metaList;
                        var var733: ListEntry;
                        if (metaList3.entries.length == 0) {
                            var733 = null;
                        } else {
                            var var742: ListEntry;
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
                    var cooldownOwner = this.cd;
                    var cooldownRate = this.cd;
                    cooldownOwner._setCd(54525952, (this.cd.fastCheck.exists(58720256) ? 0.06 : 0.2) * cooldownRate.baseFps, false, null);
                    this.cd._setCd(58720256, 0.3 * this.cd.baseFps, false, null);
                } else {
                    var var958: Bool = this.controller.isDownDir(10);
                    var var1061: Bool;
                    if (!var958) {
                        var var1058: Bool = this.controller.isDownDir(12);
                        var1061 = !var1058;
                    } else {
                        var1061 = false;
                    }
                    if (var1061) {
                        var cd8: Cooldown;
                        cd8 = this.cd;
                        for (var1068 in cd8.cdList) {
                            if (var1068.k == 58720256) {
                                var cdList4: Array<CdInst>;
                                cdList4 = cast cd8.cdList;
                                cd8.cdList.remove(var1068);
                                var1068.frames = 0.0;
                                var1068.cb = null;
                                cd8.fastCheck.remove(var1068.k);
                                break;
                            }
                        }
                    }
                }
                var var1160: Bool = this.controller.isPressed(14);
                var var1253: Bool;
                if (!var1160) {
                    var var1244: Bool = this.controller.isDown(14);
                    var1253 = var1244 && this.cd.fastCheck.exists(67108864);
                } else {
                    var1253 = true;
                }
                if (var1253) {
                    this.onValidate();
                } else {
                    var metaList6: MetaList;
                    metaList6 = this.metaList;
                    var var1260: ListEntry;
                    if (metaList6.entries.length == 0) {
                        var1260 = null;
                    } else {
                        var var1269: ListEntry;
                        if (metaList6.entries[metaList6.selIndex].visible == false) {
                            var1269 = null;
                        } else {
                            var1269 = metaList6.entries[metaList6.selIndex];
                        }
                        var1260 = var1269;
                    }
                    if (!var1260.isPush) {
                        var cd9: Cooldown;
                        cd9 = this.cd;
                        for (var1281 in cd9.cdList) {
                            if (var1281.k == 67108864) {
                                var cdList5: Array<CdInst>;
                                cdList5 = cast cd9.cdList;
                                cd9.cdList.remove(var1281);
                                var1281.frames = 0.0;
                                var1281.cb = null;
                                cd9.fastCheck.remove(var1281.k);
                                break;
                            }
                        }
                        this.adds = 0;
                    }
                }
            }
            var controller11: tool.Controller.ControllerAccess = this.controller;
            var var1374: Bool = controller11.isPressed(21);
            if (var1374) {
                this.filterEntries = !this.filterEntries;
                this.metaList.filterEntries(this.filterEntries, null);
                var var54: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
                var54 = { acts: [14], label: Lang.t.get("Valider", null), cond: null };
                var var1400: String;
                if (this.filterEntries) {
                    var1400 = Lang.t.get("Afficher objets débloqués", null);
                } else {
                    var1400 = Lang.t.get("Masquer objets débloqués", null);
                }
                var get2: String;
                get2 = Lang.t.get("Retour", null);
                var var1411: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
                var1411 = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(3);
                var1411[0] = cast var54;
                var1411[1] = cast { acts: [21], label: var1400, cond: (null : (Void -> Bool)) };
                var1411[2] = cast { acts: [16], label: get2, cond: (null : (Void -> Bool)) };
                super.createControlLabel(cast hl.types.ArrayObj.alloc(var1411));
                this.updateItemDesc();
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var var30: Bool;
        if (this.metaList != null) {
            var metaList2: MetaList = this.metaList;
            var var6: ListEntry;
            if (metaList2.entries.length == 0) {
                var6 = null;
            } else {
                var var10: ListEntry;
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
            var var38: ListEntry;
            if (metaList3.entries.length == 0) {
                var38 = null;
            } else {
                var var46: ListEntry;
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
        var leftFlow2: h2d.Flow = (switch (entry) { case __ClosureCtx_23733.Ctx(_, _, _, _, _, __param): __param; }).leftFlow;
        var var4: Bar = (switch (entry) { case __ClosureCtx_23733.Ctx(_, _, _, __param, _, _): __param; });
        var var5: Float = (switch (entry) { case __ClosureCtx_23733.Ctx(_, _, _, __param, _, _): __param; }).padX;
        var5 += (switch (entry) { case __ClosureCtx_23733.Ctx(_, _, _, __param, _, _): __param; }).innerWid * (switch (entry) { case __ClosureCtx_23733.Ctx(_, _, _, __param, _, _): __param; }).primaryPos.to;
        var t: h2d.col.Point = leftFlow2.globalToLocal(var4.localToGlobal(new h2d.col.Point(var5, (switch (entry) { case __ClosureCtx_23733.Ctx(_, _, _, __param, _, _): __param; }).padY)));
        for (i in 0...20) {
            var assetsFxTile: tool.FxTileCache;
            assetsFxTile = Assets.fxTile;
            var var19: Array<Dynamic>;
            var19 = assetsFxTile._fxDotWhite;
            var var21: tool.FxTileCache.FxTile;
            var21 = assetsFxTile._fxDotWhite[Std.random(assetsFxTile._fxDotWhite.length)];
            var tX: Float;
            tX = t.x;
            var tY: Float;
            tY = t.y;
            var var73: Bar;
            var73 = (switch (entry) { case __ClosureCtx_23733.Ctx(_, _, _, __param, _, _): __param; });
            var innerHei2: Int;
            innerHei2 = var73.innerHei;
            var var78: Float;
            var78 = tY + var73.innerHei / 20.0 * i;
            var var81: Float;
            var81 = Math.random() * 3.0;
            var p: HParticle;
            p = (switch (entry) { case __ClosureCtx_23733.Ctx(_, _, _, _, _, __param): __param; }).fxPool.alloc((switch (entry) { case __ClosureCtx_23733.Ctx(_, _, _, _, _, __param): __param; }).fxSb, var21, tX, var78 + var81, false, null, null);
            var get2: Int;
            get2 = cast(Text.COLORS.get("CE"), Int);
            var var90: Float;
            var90 = 16777215 >>> 16;
            var var41: Float;
            var41 = (get2 >>> 16);
            var var31: Float;
            var31 = var90 + (var41 - var90) * 1.0;
            p.r = Std.int((var90 + (var41 - var90) * 1.0 > 0.0 ? var31 + 0.5 : (var31 < 0.0 ? var31 - 0.5 : 0.0))) / 255.0;
            var var108: Float;
            var108 = 16777215 >>> 8 & 255;
            var var43: Float;
            var43 = (get2 >>> 8 & 255);
            var var115: Float;
            var115 = var108 + (var43 - var108) * 1.0;
            p.g = Std.int((var108 + (var43 - var108) * 1.0 > 0.0 ? var115 + 0.5 : (var115 < 0.0 ? var115 - 0.5 : 0.0))) / 255.0;
            var var127: Float;
            var127 = 16777215 & 255;
            var var45: Float;
            var45 = (get2 & 255 : UInt);
            var var132: Float;
            var132 = var127 + (var45 - var127) * 1.0;
            p.b = Std.int((var127 + (var45 - var127) * 1.0 > 0.0 ? var132 + 0.5 : (var132 < 0.0 ? var132 - 0.5 : 0.0))) / 255.0;
            p.dx = (0.1 + Math.random() * 0.9) * (Std.random(2) * 2 - 1);
            p.dy = (0.1 + Math.random() * 0.9) * (Std.random(2) * 2 - 1);
            var var167: CollectorPanel;
            var167 = (switch (entry) { case __ClosureCtx_23733.Ctx(_, _, _, _, _, __param): __param; });
            var pixelScale: (Void -> Float);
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
            Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/jingle_unlock_collector1.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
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
        this.selCursor = new h2d.TileGroup.ScaleGrid(Assets.ui.getTile("boxSelect"), 8, 8, this.listMask);
        this.emptyMessage = Assets.makeText(Lang.t.untranslated("{" + emptyStr + "@CO}"), null, true, this.listMask);
        this.ownerSprite = collectorNpc.getIdleAnimForPanel(this.listMask);
        var layoutKey: String = "cp_alphaCollector";
        var v02: Null<Float> = (cast Data.gui.byId.get(layoutKey) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + layoutKey;
        }
        this.ownerSprite.alpha = cast(v02, Float);
        var var93: Array<tool.ItemMetaManager.ItemProgress> = ([] : Array<tool.ItemMetaManager.ItemProgress>);
        for (var48 in pr.Game.ME.user.itemMeta.itemProgress) {
            if (baseFilter(var48)) {
                var93.push(var48);
            }
        }
        this.metaItems = var93;
        this.metaItems.sort(function(a: tool.ItemMetaManager.ItemProgress, b: tool.ItemMetaManager.ItemProgress): Int {
        var group2: Int = (cast Data.item.byId.get(a.itemId) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).group;
        if (group2 == 9 && (cast Data.item.byId.get(b.itemId) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).group != 9) {
            return -1;
        }
        var group3: Int = (cast Data.item.byId.get(a.itemId) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).group;
        if (group3 != 9 && (cast Data.item.byId.get(b.itemId) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).group == 9) {
            return 1;
        }
        return (cast Data.item.byId.get(a.itemId) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).group - (cast Data.item.byId.get(b.itemId) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).group;
    });
        this.listFlow.removeChildren();
        this.inter = new h2d.Interactive(super.get_innerWidth(), super.get_innerHeight(), this.listMask, null);
        this.inter.propagateEvents = true;
        this.inter.onWheel = function(e: hxd.Event) {
        var var45: Bool;
        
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
        if (this.listFlow.get_outerHeight() > this.listMask.height) {
            var arg0SliderScroller2: HSprite = this.sliderScroller;
            var scrollY: Float = this.boxScroller.y + ({ var bs: UIBox = this.boxScroller; bs.hei + Std.int(bs.padV * bs.get_pixelScale()) * 2; }) * -(this.listFlow.y / (this.listFlow.get_outerHeight() - this.listMask.height));
            arg0SliderScroller2.posChanged = true;
            arg0SliderScroller2.y = scrollY;
            if (e.wheelDelta > 0.0) {
                var arg0ListFlow: h2d.Flow = this.listFlow;
                var var74: Float = arg0ListFlow.y - Std.int(Main.ME.pixelScale * 20.0);
                arg0ListFlow.posChanged = true;
                arg0ListFlow.y = var74;
            } else {
                if (e.wheelDelta < 1.0) {
                    var arg0ListFlow2: h2d.Flow = this.listFlow;
                    var var87: Float = arg0ListFlow2.y + Std.int(Main.ME.pixelScale * 20.0);
                    arg0ListFlow2.posChanged = true;
                    arg0ListFlow2.y = var87;
                }
            }
            if (this.listFlow.y > 0.0) {
                var arg0ListFlow3: h2d.Flow = this.listFlow;
                arg0ListFlow3.posChanged = true;
                arg0ListFlow3.y = 0.0;
            }
            if (this.listFlow.y < -this.listFlow.get_outerHeight() + this.listMask.height) {
                var arg0ListFlow4: h2d.Flow = this.listFlow;
                var minY: Float = -this.listFlow.get_outerHeight() + this.listMask.height;
                arg0ListFlow4.posChanged = true;
                arg0ListFlow4.y = minY;
            }
                        
            
            

            var _tween: Tween = Tweenie.inlineL357(CollectorPanel.ME.tw, function(): Dynamic { return this.sliderScroller.y; }, function(_setV: Dynamic) {
        var arg0SliderScroller: HSprite = this.sliderScroller;
        arg0SliderScroller.posChanged = true;
        arg0SliderScroller.y = cast(_setV, Float);
        }, null, this.boxScroller.y + ({ var bs: UIBox = this.boxScroller; bs.hei + Std.int(bs.padV * bs.get_pixelScale()) * 2; }) * -(this.listFlow.y / (this.listFlow.get_outerHeight() - this.listMask.height)), 200.0);
        }
    };
        this.boxScroller = UIBox.drawBoxMain(0.0, 0.0, 0, 0, 856613, null);
        this.listMask.addChild(this.boxScroller);
        var var39: Null<Float> = 0.5;
        var var58: Null<Float> = 0.5;
        var zzSmooth3: Null<Bool> = null;
        var listMask2: h2d.Object<Dynamic> = this.listMask;
        if (var58 == null) {
            var58 = 0.0;
        }
        if (var39 == null) {
            var39 = 0.0;
        }
        var hSprite: HSprite = new HSprite(Assets.ui, "sliderButtonOff", 0);
        if (listMask2 != null) {
            listMask2.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var39, Float);
        pivot2.centerFactorY = cast(var58, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (zzSmooth3 != null) {
            hSprite.smooth = zzSmooth3;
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
        this.select(i);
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
        this.select(i);
        return true;
    }

    public function filterEntries(activated: Bool, keep: String): Void {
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
                var e2: ListHeader;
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

    public function select(index: Int, instant: Bool = false, scroll: Bool = true, callback: (Void -> Void) = null): Void {
        var var16: ListEntry;
        var var31: ListEntry;
        var var33: ListEntry;
        var var36: ListEntry;
        var var39: ListEntry;
        var var48: ListEntry;
        var var55: ListEntry;
        var var57: ListEntry;
        var var60: ListEntry;
        var var356: ListEntry;
        var var389: ListEntry;
        var prevIndex: Int = this.selIndex;
        this.selIndex = index;
        var var12: ListEntry;
        if (this.entries.length == 0) {
            var12 = null;
        } else {
            var16 = (this.entries[this.selIndex].visible == false ? null : this.entries[this.selIndex]);
            var12 = var16;
        }
        if (var12 == null || CollectorPanel.ME == null) {
            return;
        }
        if (prevIndex != this.selIndex) {
            Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5);
        }
        var var95: ListEntry;
        if (this.entries.length == 0) {
            var95 = null;
        } else {
            var31 = (this.entries[this.selIndex].visible == false ? null : this.entries[this.selIndex]);
            var95 = var31;
        }
        var95.data.isNew = false;
        var var114: ListEntry;
        if (this.entries.length == 0) {
            var114 = null;
        } else {
            var33 = (this.entries[this.selIndex].visible == false ? null : this.entries[this.selIndex]);
            var114 = var33;
        }
        var114.newTag.set_visible(false);
        var newY: Float = this.listFlow.y;
        var var134: ListEntry;
        if (this.entries.length == 0) {
            var134 = null;
        } else {
            var36 = (this.entries[this.selIndex].visible == false ? null : this.entries[this.selIndex]);
            var134 = var36;
        }
        var ptY: Float = this.listFlow.globalToLocal(var134.localToGlobal(null)).y;
        var var155: ListEntry;
        if (this.entries.length == 0) {
            var155 = null;
        } else {
            var39 = (this.entries[this.selIndex].visible == false ? null : this.entries[this.selIndex]);
            var155 = var39;
        }
        var var40: h2d.Tile = (CollectorPanel.ME.canInvest(var155.data) ? Assets.ui.getTile("boxSelect") : Assets.ui.getTile("boxSelectRed"));
        this.selCursor.tile = var40;
        CollectorPanel.ME.updateItemDesc();
        var selCursor3: h2d.TileGroup.ScaleGrid = this.selCursor;
        var var188: ListEntry;
        if (this.entries.length == 0) {
            var188 = null;
        } else {
            var48 = (this.entries[this.selIndex].visible == false ? null : this.entries[this.selIndex]);
            var188 = var48;
        }
        selCursor3.set_width(Std.int((var188.get_wid() + 6.0 * Main.ME.pixelScale) / Main.ME.pixelScale));
        var selCursor2: h2d.TileGroup.ScaleGrid = this.selCursor;
        var var215: ListEntry;
        if (this.entries.length == 0) {
            var215 = null;
        } else {
            var55 = (this.entries[this.selIndex].visible == false ? null : this.entries[this.selIndex]);
            var215 = var55;
        }
        selCursor2.set_height(Std.int((var215.get_hei() + 6.0 * Main.ME.pixelScale) / Main.ME.pixelScale));
        var _tween: Tween;
        if (scroll) {
            var var246: ListEntry;
            if (this.entries.length == 0) {
                var246 = null;
            } else {
                var57 = (this.entries[this.selIndex].visible == false ? null : this.entries[this.selIndex]);
                var246 = var57;
            }
            var var263: Float = newY + ptY + var246.get_hei();
            if (this.listMask.height * 0.75 < var263 && -(this.listFlow.get_outerHeight() - this.listMask.height) < newY) {
                var var278: ListEntry;
                if (this.entries.length == 0) {
                    var278 = null;
                } else {
                    var60 = (this.entries[this.selIndex].visible == false ? null : this.entries[this.selIndex]);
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
                var listFlow2: h2d.Flow;
                listFlow2 = this.listFlow;
                listFlow2.posChanged = true;
                listFlow2.y = newY;
            } else {
                var tw2: Tweenie;
                tw2 = CollectorPanel.ME.tw;
                var v02: Null<Float>;
                var rtGui4510 = "ts_speedCursor";
                v02 = (cast Data.gui.byId.get(rtGui4510) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                if (v02 == null) {
                    throw "Castle - GUI : there is no float value for " + rtGui4510;
                }







                _tween = tw2.create_(function(): Dynamic { return this.listFlow.y; }, function(_setV: Dynamic) {
        var arg0ListFlow: h2d.Flow = this.listFlow;
        arg0ListFlow.posChanged = true;
        arg0ListFlow.y = cast(_setV, Float);
    }, null, newY, TType.TEaseOut, cast(v02, Float) * 1000.0);
            }
        } else {
            var var347: ListEntry;
            if (this.entries.length == 0) {
                var347 = null;
            } else {
                var356 = (this.entries[this.selIndex].visible == false ? null : this.entries[this.selIndex]);
                var347 = var356;
            }
            var var365: Float = newY + ptY + var347.get_hei();
            if (this.listMask.height < var365 && -(this.listFlow.get_outerHeight() - this.listMask.height) < newY) {
                var var380: ListEntry;
                if (this.entries.length == 0) {
                    var380 = null;
                } else {
                    var389 = (this.entries[this.selIndex].visible == false ? null : this.entries[this.selIndex]);
                    var380 = var389;
                }
                newY = -(ptY + var380.get_hei() - this.listMask.height);
                var tw3: Tweenie;
                tw3 = CollectorPanel.ME.tw;
                var v03: Null<Float>;
                var rtGui6114 = "ts_speedCursor";
                v03 = (cast Data.gui.byId.get(rtGui6114) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                if (v03 == null) {
                    throw "Castle - GUI : there is no float value for " + rtGui6114;
                }







                _tween = tw3.create_(function(): Dynamic { return this.listFlow.y; }, function(_setV: Dynamic) {
        var arg0ListFlow: h2d.Flow = this.listFlow;
        arg0ListFlow.posChanged = true;
        arg0ListFlow.y = cast(_setV, Float);
    }, null, newY, TType.TEaseOut, cast(v03, Float) * 1000.0);
            } else {
                if (newY + ptY < 0.0 && newY < 0.0) {
                    newY = -ptY;
                    var tw4: Tweenie;
                    tw4 = CollectorPanel.ME.tw;
                    var v04: Null<Float>;
                    var rtGui6984 = "ts_speedCursor";
                    v04 = (cast Data.gui.byId.get(rtGui6984) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                    if (v04 == null) {
                        throw "Castle - GUI : there is no float value for " + rtGui6984;
                    }







                    _tween = tw4.create_(function(): Dynamic { return this.listFlow.y; }, function(_setV: Dynamic) {
        var arg0ListFlow: h2d.Flow = this.listFlow;
        arg0ListFlow.posChanged = true;
        arg0ListFlow.y = cast(_setV, Float);
    }, null, newY, TType.TEaseOut, cast(v04, Float) * 1000.0);
                }
            }
        }
        var tw5: Tweenie = CollectorPanel.ME.tw;
        var boxScrollerY: Float = this.boxScroller.y;
        var boxScroller2: UIBox = this.boxScroller;
        var hei2: Int = boxScroller2.hei;
        var var461: Float = boxScroller2.padV * boxScroller2.get_pixelScale();





        _tween = Tweenie.inlineL357(tw5, function(): Dynamic { return this.sliderScroller.y; }, function(_setV: Dynamic) {
        var arg0SliderScroller: HSprite = this.sliderScroller;
        arg0SliderScroller.posChanged = true;
        arg0SliderScroller.y = cast(_setV, Float);
    }, null, boxScrollerY + (hei2 + Std.int(var461) * 2) * -(newY / (this.listFlow.get_outerHeight() - this.listMask.height)), 200.0);
        if (callback != null) {
            callback();
        }
    }

    public function onResize(): Void {
        inline function setPos(o: UIBox, x: Float, y: Float): Void {
            o.posChanged = true;
            o.x = x;
            o.posChanged = true;
            o.y = y;
        }
        inline function setSliderPos(o: HSprite, x: Float, y: Float): Void {
            o.posChanged = true;
            o.x = x;
            o.posChanged = true;
            o.y = y;
        }
        inline function setY(o: Text, v: Float): Void {
            o.posChanged = true;
            o.y = v;
        }
        super.set_minWidth(super.set_maxWidth(this.parentFlow.get_innerWidth()));
        super.set_minHeight(super.set_maxHeight(this.parentFlow.get_innerHeight()));
        this.listMask.width = super.get_innerWidth();
        this.listMask.height = super.get_innerHeight();
        this.listFlow.set_verticalSpacing(Std.int(3.0 * Main.ME.pixelScale));
        this.listFlow.reflow();
        this.boxScroller.onResize(Std.int(Main.ME.pixelScale * 10.0), this.listMask.height * 0.9);
        var boxScroller3: UIBox = this.boxScroller;
        var boxScroller2: UIBox = this.boxScroller;
        setPos(boxScroller3, (boxScroller2.wid + Std.int(boxScroller2.padH * boxScroller2.get_pixelScale()) * 2) * 0.5, this.listMask.height * 0.05);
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
                setSliderPos(sliderScroller3, var134, boxScrollerY + var25 * -(this.listFlow.y / (this.listFlow.get_outerHeight() - this.listMask.height)));
        this.boxScroller.set_visible(this.sliderScroller.set_visible(this.listFlow.get_outerHeight() > this.listMask.height));
        var listFlow2: h2d.Flow = this.listFlow;
        var outerHeight: Int = this.listFlow.get_outerHeight();
        var var193: Float;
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
        var var231: Int = -Std.int(Main.ME.pixelScale * panelPixelOffset);
        var ownerSpriteScaleX: Float = this.ownerSprite.scaleX;
        var ownerSprite4: HSprite = this.ownerSprite;
        var var42: h2d.col.IPoint;
        if (!ownerSprite4.destroyed && ownerSprite4.lib != null && ownerSprite4.groupName != null && ownerSprite4.frameData != null) {
            var frameData2: FrameData = ownerSprite4.frameData;
            ownerSprite4.rawTile.setPosition(frameData2.x, frameData2.y);
            ownerSprite4.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            var42 = new h2d.col.IPoint();
            var checkedPivot = ownerSprite4.pivot;
            if (!checkedPivot.isUndefined && !checkedPivot.usingFactor) {
                var42.x = -Std.int(ownerSprite4.pivot.coordX + realX2);
                var42.y = -Std.int(ownerSprite4.pivot.coordY + realY2);
            } else {
                var checkedPivot2 = ownerSprite4.pivot;
                if (!checkedPivot2.isUndefined && checkedPivot2.usingFactor) {
                    var42.x = -Std.int(realWid2 * ownerSprite4.pivot.centerFactorX + realX2);
                    var42.y = -Std.int(realHei2 * ownerSprite4.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = ownerSprite4.rawTile.width;
            var rawTileHeight: Float = ownerSprite4.rawTile.height;
            var42 = new h2d.col.IPoint();
            var checkedPivot3 = ownerSprite4.pivot;
            if (!checkedPivot3.isUndefined && !checkedPivot3.usingFactor) {
                var42.x = -Std.int(ownerSprite4.pivot.coordX);
                var42.y = -Std.int(ownerSprite4.pivot.coordY);
            } else {
                var checkedPivot4 = ownerSprite4.pivot;
                if (!checkedPivot4.isUndefined && checkedPivot4.usingFactor) {
                    var42.x = -Std.int(rawTileWidth * ownerSprite4.pivot.centerFactorX);
                    var42.y = -Std.int(rawTileHeight * ownerSprite4.pivot.centerFactorY);
                }
            }
        }
        ownerSprite4.rawTile.dx = var42.x;
        ownerSprite4.rawTile.dy = var42.y;
        ownerSprite3.posChanged = true;
        ownerSprite3.x = var231 - ownerSpriteScaleX * ownerSprite4.rawTile.width * 0.5;
        var ownerSprite5: HSprite = this.ownerSprite;
        ownerSprite5.posChanged = true;
        ownerSprite5.y = this.listMask.height >> 1;
        var emptyMessage2: Text = this.emptyMessage;
        var ownerSpriteX: Float = this.ownerSprite.x;
        var ownerSprite6: HSprite = this.ownerSprite;
        var var347: h2d.col.IPoint;
        if (!ownerSprite6.destroyed && ownerSprite6.lib != null && ownerSprite6.groupName != null && ownerSprite6.frameData != null) {
            var frameData3: FrameData = ownerSprite6.frameData;
            ownerSprite6.rawTile.setPosition(frameData3.x, frameData3.y);
            ownerSprite6.rawTile.setSize(frameData3.wid, frameData3.hei);
            var realX3: Float = frameData3.realX;
            var realY3: Float = frameData3.realY;
            var realWid3: Float = frameData3.realWid;
            var realHei3: Float = frameData3.realHei;
            var347 = new h2d.col.IPoint();
            var checkedPivot5 = ownerSprite6.pivot;
            if (!checkedPivot5.isUndefined && !checkedPivot5.usingFactor) {
                var347.x = -Std.int(ownerSprite6.pivot.coordX + realX3);
                var347.y = -Std.int(ownerSprite6.pivot.coordY + realY3);
            } else {
                var checkedPivot6 = ownerSprite6.pivot;
                if (!checkedPivot6.isUndefined && checkedPivot6.usingFactor) {
                    var347.x = -Std.int(realWid3 * ownerSprite6.pivot.centerFactorX + realX3);
                    var347.y = -Std.int(realHei3 * ownerSprite6.pivot.centerFactorY + realY3);
                }
            }
        } else {
            var rawTileWidth2: Float = ownerSprite6.rawTile.width;
            var rawTileHeight2: Float = ownerSprite6.rawTile.height;
            var347 = new h2d.col.IPoint();
            var checkedPivot7 = ownerSprite6.pivot;
            if (!checkedPivot7.isUndefined && !checkedPivot7.usingFactor) {
                var347.x = -Std.int(ownerSprite6.pivot.coordX);
                var347.y = -Std.int(ownerSprite6.pivot.coordY);
            } else {
                var checkedPivot8 = ownerSprite6.pivot;
                if (!checkedPivot8.isUndefined && checkedPivot8.usingFactor) {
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
        var emptyWidth: Float;
        emptyWidth = this.listMask.width - this.emptyMessage.x;
        emptyMessage3.maxWidthWanted = emptyWidth;
        emptyMessage3.onResize();
        setY(this.emptyMessage, this.listMask.height - ({ var text: Text = this.emptyMessage; Std.int(text.get_textHeight() * text.scaleY); }) >> 1);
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
        var var509: Bool;
        if (CollectorPanel.ME != null && CollectorPanel.ME.controller != null) {
            var controller2: tool.Controller.ControllerAccess = CollectorPanel.ME.controller;
            var509 = controller2.manualLock || controller2.parent.isLocked || controller2.parent.exclusiveId != null && controller2.parent.exclusiveId != controller2.id || Sys.time() < controller2.parent.suspendTimer;
        } else {
            var509 = true;
        }
        var var511: Float;
        if (var509) {
            var511 = 0.0;
        } else {
            var var514: Float = this.time * 6.0;
            var layoutKey: String = "co_blinkCursorSpeed";
            var v02: Null<Float> = (cast Data.gui.byId.get(layoutKey) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v02 == null) {
                throw "Castle - GUI : there is no float value for " + layoutKey;
            }
            var511 = 0.8 + 0.2 * Math.cos(var514 * cast(v02, Float));
        }
        this.selCursor.alpha = var511;
        super.reflow();
        var var35: ListEntry;
        if (this.entries.length == 0) {
            var35 = null;
        } else {
            var var66: ListEntry;
            if (this.entries[this.selIndex].visible == false) {
                var66 = null;
            } else {
                var66 = this.entries[this.selIndex];
            }
            var35 = var66;
        }
        var var67: Bool;
        if (var35 != null) {
            var var546: ListEntry;
            if (this.entries.length == 0) {
                var546 = null;
            } else {
                var var68: ListEntry;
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
            this.select(this.selIndex, true);
        } else {
            for (i in 0...this.entries.length) {
                if (this.entries[i].visible) {
                    this.select(i, true);
                    break;
                }
            }
        }
    }

    public function processEntriesBatch(): Void {
        var isLastBatch: Bool = this.metaItems.length - this.batchIndex < MetaList.BATCH_SIZE;
        var endBatch: Int = (isLastBatch ? this.metaItems.length : this.batchIndex + MetaList.BATCH_SIZE);
        var lastHeader: ListHeader = (this.headers.length > 0 ? this.headers[this.headers.length - 1] : null);
        for (i in this.batchIndex...endBatch) {
            var group: Int;
            group = (cast Data.item.byId.get(this.metaItems[i].itemId) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).group;
            if (group != this.lastEntriesGroup) {
                lastHeader = new ListHeader((cast Data.item.byId.get(this.metaItems[i].itemId) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).group, this.listFlow);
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
        var var73: Bool;
        if (CollectorPanel.ME != null && CollectorPanel.ME.controller != null) {
            var controller2: tool.Controller.ControllerAccess = CollectorPanel.ME.controller;
            var73 = controller2.manualLock || controller2.parent.isLocked || controller2.parent.exclusiveId != null && controller2.parent.exclusiveId != controller2.id || Sys.time() < controller2.parent.suspendTimer;
        } else {
            var73 = true;
        }
        var var75: Float;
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
        var group2: Int = (cast Data.item.byId.get(a.itemId) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).group;
        if (group2 == 9 && (cast Data.item.byId.get(b.itemId) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).group != 9) {
            return -1;
        }
        var group3: Int = (cast Data.item.byId.get(a.itemId) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).group;
        if (group3 != 9 && (cast Data.item.byId.get(b.itemId) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).group == 9) {
            return 1;
        }
        return (cast Data.item.byId.get(a.itemId) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).group - (cast Data.item.byId.get(b.itemId) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).group;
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
        var var21: String;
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
        this.title = Assets.makeText(ItemTools.getBlueprintLocalizedName((cast item._itemData)), null, true, this.content);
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
        CollectorPanel.ME.metaList.select(CollectorPanel.ME.metaList.entries.indexOf(this, null), (null : (Void -> Void)));
        this.isPush = true;
    };
        this.inter.onRelease = this.inter.onOut = function(e: hxd.Event) {
            this.isPush = false;
        };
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
            var var16: Int = untyped $int(rightWid);
            var var17: Int = untyped $int(nhei);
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
        super.sync(ctx);
        this.time += ctx.elapsedTime;
        var var20: Float = 0.4 * Math.cos(this.time * 15.0);
        this.newTag.alpha = 0.6 + var20;
        var var34: Bool;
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
        this.text.set_text(pr.Game.ME.hero.cells > 1
            ? GetText.inlineL113(Lang.t, "::n:: cellules restantes", { _n: pr.Game.ME.hero.cells })
            : GetText.inlineL113(Lang.t, "::n:: cellule restante", { _n: pr.Game.ME.hero.cells }));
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
