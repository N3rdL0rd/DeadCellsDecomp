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
        this.mainFlow.set_horizontalAlign(h2d.Flow.FlowAlign.Middle);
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
        var zzSmooth: Null<Bool> = null;
        var hSprite: HSprite = new HSprite(Assets.ui, "walterWhite", 0);
        if (mainFlow2 != null) {
            mainFlow2.addChild(hSprite);
        }
        var pivot: SpritePivot = hSprite.pivot;
        pivot.centerFactorX = 0.0;
        pivot.centerFactorY = 0.0;
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        if (zzSmooth != null) {
            hSprite.smooth = zzSmooth;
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
        this.subFlow.set_verticalAlign(h2d.Flow.FlowAlign.Top);
        this.leftFlow = new h2d.Flow(this.subFlow);
        this.leftFlow.set_isVertical(true);
        this.leftFlow.set_verticalAlign(h2d.Flow.FlowAlign.Top);
        this.rightFlow = new h2d.Flow(this.subFlow);
        this.rightFlow.set_isVertical(true);
        this.rightFlow.set_verticalAlign(h2d.Flow.FlowAlign.Top);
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
        var info: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; } = { acts: [14], label: Lang.t.get("Valider", null), cond: null };
        var str: String = (this.filterEntries ? Lang.t.get("Afficher objets débloqués", null) : Lang.t.get("Masquer objets débloqués", null));
        var get2: String = Lang.t.get("Retour", null);
        super.createControlLabel(cast ([cast info, { acts: [21], label: str, cond: (null : (Void -> Bool)) }, { acts: [16], label: get2, cond: (null : (Void -> Bool)) }] : Array<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; @:optional var onAdd: ((ControlLabel) -> Void); }>));
        var mainFlow3: FlowBox = this.mainFlow;
        var customStageHeight: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        mainFlow3.y -= customStageHeight;
        this.fControlLabel.alpha = 0.0;
        var tw2: Tweenie = this.tw;

        var _tween: Tween = tw2.create_(function(): Dynamic { return this.mainFlow.y; }, function(_setV: Dynamic) {
        var arg0MainFlow: FlowBox = this.mainFlow;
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
            var group: Int = (cast Data.item.byId.get(data.itemId) : Rows.ItemRow2).group;
            if (group == 9 && (cast Data.item.byId.get(data.itemId) : Rows.ItemRow2).cellCost > 0 || (cast Data.item.byId.get(data.itemId) : Rows.ItemRow2).group == 6 || (cast Data.item.byId.get(data.itemId) : Rows.ItemRow2).group == 5 || (cast Data.item.byId.get(data.itemId) : Rows.ItemRow2).group == 4 || (cast Data.item.byId.get(data.itemId) : Rows.ItemRow2).group == 3 || (cast Data.item.byId.get(data.itemId) : Rows.ItemRow2).group == 1 || (cast Data.item.byId.get(data.itemId) : Rows.ItemRow2).group == 0 || (cast Data.item.byId.get(data.itemId) : Rows.ItemRow2).group == 12) {
                return true;
            }
            return (cast Data.item.byId.get(data.itemId) : Rows.ItemRow2).group == 13 && (cast Data.item.byId.get(data.itemId) : Rows.ItemRow2).cellCost > 0;
        }
        return false;
    }

    public function userFilter(data: tool.ItemMetaManager.ItemProgress): Bool {
        if (data.unlocked) {
            return false;
        }
        var reqItemId: String = (cast Data.item.byId.get(data.itemId) : Rows.ItemRow2).commonProps.reqItem;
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
                e.stateBar.updatePrimary(0.0, data.investedCells / (data.unlocked ? -1 : (cast Data.item.byId.get(data.itemId) : Rows.ItemRow2).cellCost));
                e.stateBar.setText(Lang.t.untranslated((data.unlocked ? -1 : (cast Data.item.byId.get(data.itemId) : Rows.ItemRow2).cellCost) - data.investedCells));
            } else {
                e.stateBar.showLock();
            }
        }
        e.newTag.set_visible(data.isNew);
    }

    public function makeDesc(data: tool.ItemMetaManager.ItemProgress, flow: h2d.Flow): (Void -> Void) {
        var n2: Bool;
        var i: tool.InventItem = tool.InventItem.fromItem(data.itemId, null);
        var fTitle: h2d.Flow = new h2d.Flow(flow);
        if (i._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var iKind: tool.InventItemKind = i.kind;
            var enumParam: String;
            switch (iKind) {
                case Weapon(enumParam940):
                    enumParam = enumParam940;
                case Active(enumParam941):
                    enumParam = enumParam941;
                case Talisman(enumParam942):
                    enumParam = enumParam942;
                case BagItem(enumParam943):
                    enumParam = enumParam943;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam944):
                    enumParam = enumParam944;
                case PreciousLoot(enumParam945):
                    enumParam = enumParam945;
                case Meta(enumParam946):
                    enumParam = enumParam946;
                case Perk(enumParam947):
                    enumParam = enumParam947;
                case Skin(enumParam948):
                    enumParam = enumParam948;
                case Head(enumParam949):
                    enumParam = enumParam949;
                case Aspect(enumParam950):
                    enumParam = enumParam950;
                case BossRushStatueUnlock(enumParam951):
                    enumParam = enumParam951;
            }
            i._itemData = dataItem.byId.get(enumParam);
        }
        var group2: Int = i._itemData.group;
        var str: String;
        if (group2 == 9) {
            str = Lang.t.get("Amélioration {permanente@PE}", null);
        } else {
            var rpTier0 = "Brutality";
            if (i._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var iKind: tool.InventItemKind = i.kind;
                var enumParam: String;
                switch (iKind) {
                    case Weapon(enumParam940):
                        enumParam = enumParam940;
                    case Active(enumParam941):
                        enumParam = enumParam941;
                    case Talisman(enumParam942):
                        enumParam = enumParam942;
                    case BagItem(enumParam943):
                        enumParam = enumParam943;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam944):
                        enumParam = enumParam944;
                    case PreciousLoot(enumParam945):
                        enumParam = enumParam945;
                    case Meta(enumParam946):
                        enumParam = enumParam946;
                    case Perk(enumParam947):
                        enumParam = enumParam947;
                    case Skin(enumParam948):
                        enumParam = enumParam948;
                    case Head(enumParam949):
                        enumParam = enumParam949;
                    case Aspect(enumParam950):
                        enumParam = enumParam950;
                    case BossRushStatueUnlock(enumParam951):
                        enumParam = enumParam951;
                }
                i._itemData = dataItem.byId.get(enumParam);
            }
            var flag: Bool;
            if (i._itemData.tier1 != rpTier0) {
                if (i._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var iKind: tool.InventItemKind = i.kind;
                    var enumParam: String;
                    switch (iKind) {
                        case Weapon(enumParam940):
                            enumParam = enumParam940;
                        case Active(enumParam941):
                            enumParam = enumParam941;
                        case Talisman(enumParam942):
                            enumParam = enumParam942;
                        case BagItem(enumParam943):
                            enumParam = enumParam943;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam944):
                            enumParam = enumParam944;
                        case PreciousLoot(enumParam945):
                            enumParam = enumParam945;
                        case Meta(enumParam946):
                            enumParam = enumParam946;
                        case Perk(enumParam947):
                            enumParam = enumParam947;
                        case Skin(enumParam948):
                            enumParam = enumParam948;
                        case Head(enumParam949):
                            enumParam = enumParam949;
                        case Aspect(enumParam950):
                            enumParam = enumParam950;
                        case BossRushStatueUnlock(enumParam951):
                            enumParam = enumParam951;
                    }
                    i._itemData = dataItem.byId.get(enumParam);
                }
                flag = i._itemData.tier2 == rpTier0;
            } else {
                flag = true;
            }
            var flag2: Bool;
            if (flag) {
                if (i._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var iKind: tool.InventItemKind = i.kind;
                    var enumParam: String;
                    switch (iKind) {
                        case Weapon(enumParam940):
                            enumParam = enumParam940;
                        case Active(enumParam941):
                            enumParam = enumParam941;
                        case Talisman(enumParam942):
                            enumParam = enumParam942;
                        case BagItem(enumParam943):
                            enumParam = enumParam943;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam944):
                            enumParam = enumParam944;
                        case PreciousLoot(enumParam945):
                            enumParam = enumParam945;
                        case Meta(enumParam946):
                            enumParam = enumParam946;
                        case Perk(enumParam947):
                            enumParam = enumParam947;
                        case Skin(enumParam948):
                            enumParam = enumParam948;
                        case Head(enumParam949):
                            enumParam = enumParam949;
                        case Aspect(enumParam950):
                            enumParam = enumParam950;
                        case BossRushStatueUnlock(enumParam951):
                            enumParam = enumParam951;
                    }
                    i._itemData = dataItem.byId.get(enumParam);
                }
                var flag3: Bool;
                if (i._itemData.tier1 != null) {
                    if (i._itemData == null) {
                        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var iKind: tool.InventItemKind = i.kind;
                        var enumParam: String;
                        switch (iKind) {
                            case Weapon(enumParam940):
                                enumParam = enumParam940;
                            case Active(enumParam941):
                                enumParam = enumParam941;
                            case Talisman(enumParam942):
                                enumParam = enumParam942;
                            case BagItem(enumParam943):
                                enumParam = enumParam943;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam944):
                                enumParam = enumParam944;
                            case PreciousLoot(enumParam945):
                                enumParam = enumParam945;
                            case Meta(enumParam946):
                                enumParam = enumParam946;
                            case Perk(enumParam947):
                                enumParam = enumParam947;
                            case Skin(enumParam948):
                                enumParam = enumParam948;
                            case Head(enumParam949):
                                enumParam = enumParam949;
                            case Aspect(enumParam950):
                                enumParam = enumParam950;
                            case BossRushStatueUnlock(enumParam951):
                                enumParam = enumParam951;
                        }
                        i._itemData = dataItem.byId.get(enumParam);
                    }
                    flag3 = i._itemData.tier2 != null;
                } else {
                    flag3 = false;
                }
                flag2 = !flag3;
            } else {
                flag2 = false;
            }
            if (flag2) {
                str = ((Lang.getGroupName(cast(i.getGroup(), Int)) : LocaleString).add(Lang.t.untranslated(" ")) : LocaleString).add(StringTools.trim(Lang.t.get(" {Brutalité@BR}", null)));
            } else {
                var rpTier1 = "Tactic";
                if (i._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var iKind: tool.InventItemKind = i.kind;
                    var enumParam: String;
                    switch (iKind) {
                        case Weapon(enumParam940):
                            enumParam = enumParam940;
                        case Active(enumParam941):
                            enumParam = enumParam941;
                        case Talisman(enumParam942):
                            enumParam = enumParam942;
                        case BagItem(enumParam943):
                            enumParam = enumParam943;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam944):
                            enumParam = enumParam944;
                        case PreciousLoot(enumParam945):
                            enumParam = enumParam945;
                        case Meta(enumParam946):
                            enumParam = enumParam946;
                        case Perk(enumParam947):
                            enumParam = enumParam947;
                        case Skin(enumParam948):
                            enumParam = enumParam948;
                        case Head(enumParam949):
                            enumParam = enumParam949;
                        case Aspect(enumParam950):
                            enumParam = enumParam950;
                        case BossRushStatueUnlock(enumParam951):
                            enumParam = enumParam951;
                    }
                    i._itemData = dataItem.byId.get(enumParam);
                }
                var flag4: Bool;
                if (i._itemData.tier1 != rpTier1) {
                    if (i._itemData == null) {
                        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var iKind: tool.InventItemKind = i.kind;
                        var enumParam: String;
                        switch (iKind) {
                            case Weapon(enumParam940):
                                enumParam = enumParam940;
                            case Active(enumParam941):
                                enumParam = enumParam941;
                            case Talisman(enumParam942):
                                enumParam = enumParam942;
                            case BagItem(enumParam943):
                                enumParam = enumParam943;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam944):
                                enumParam = enumParam944;
                            case PreciousLoot(enumParam945):
                                enumParam = enumParam945;
                            case Meta(enumParam946):
                                enumParam = enumParam946;
                            case Perk(enumParam947):
                                enumParam = enumParam947;
                            case Skin(enumParam948):
                                enumParam = enumParam948;
                            case Head(enumParam949):
                                enumParam = enumParam949;
                            case Aspect(enumParam950):
                                enumParam = enumParam950;
                            case BossRushStatueUnlock(enumParam951):
                                enumParam = enumParam951;
                        }
                        i._itemData = dataItem.byId.get(enumParam);
                    }
                    flag4 = i._itemData.tier2 == rpTier1;
                } else {
                    flag4 = true;
                }
                var flag5: Bool;
                if (flag4) {
                    if (i._itemData == null) {
                        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var iKind: tool.InventItemKind = i.kind;
                        var enumParam: String;
                        switch (iKind) {
                            case Weapon(enumParam940):
                                enumParam = enumParam940;
                            case Active(enumParam941):
                                enumParam = enumParam941;
                            case Talisman(enumParam942):
                                enumParam = enumParam942;
                            case BagItem(enumParam943):
                                enumParam = enumParam943;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam944):
                                enumParam = enumParam944;
                            case PreciousLoot(enumParam945):
                                enumParam = enumParam945;
                            case Meta(enumParam946):
                                enumParam = enumParam946;
                            case Perk(enumParam947):
                                enumParam = enumParam947;
                            case Skin(enumParam948):
                                enumParam = enumParam948;
                            case Head(enumParam949):
                                enumParam = enumParam949;
                            case Aspect(enumParam950):
                                enumParam = enumParam950;
                            case BossRushStatueUnlock(enumParam951):
                                enumParam = enumParam951;
                        }
                        i._itemData = dataItem.byId.get(enumParam);
                    }
                    var flag6: Bool;
                    if (i._itemData.tier1 != null) {
                        if (i._itemData == null) {
                            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                            var iKind: tool.InventItemKind = i.kind;
                            var enumParam: String;
                            switch (iKind) {
                                case Weapon(enumParam940):
                                    enumParam = enumParam940;
                                case Active(enumParam941):
                                    enumParam = enumParam941;
                                case Talisman(enumParam942):
                                    enumParam = enumParam942;
                                case BagItem(enumParam943):
                                    enumParam = enumParam943;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(enumParam944):
                                    enumParam = enumParam944;
                                case PreciousLoot(enumParam945):
                                    enumParam = enumParam945;
                                case Meta(enumParam946):
                                    enumParam = enumParam946;
                                case Perk(enumParam947):
                                    enumParam = enumParam947;
                                case Skin(enumParam948):
                                    enumParam = enumParam948;
                                case Head(enumParam949):
                                    enumParam = enumParam949;
                                case Aspect(enumParam950):
                                    enumParam = enumParam950;
                                case BossRushStatueUnlock(enumParam951):
                                    enumParam = enumParam951;
                            }
                            i._itemData = dataItem.byId.get(enumParam);
                        }
                        flag6 = i._itemData.tier2 != null;
                    } else {
                        flag6 = false;
                    }
                    flag5 = !flag6;
                } else {
                    flag5 = false;
                }
                if (flag5) {
                    str = ((Lang.getGroupName(cast(i.getGroup(), Int)) : LocaleString).add(Lang.t.untranslated(" ")) : LocaleString).add(StringTools.trim(Lang.t.get(" {Tactique@TA}", null)));
                } else {
                    var rpTier2 = "Survival";
                    if (i._itemData == null) {
                        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var iKind: tool.InventItemKind = i.kind;
                        var enumParam: String;
                        switch (iKind) {
                            case Weapon(enumParam940):
                                enumParam = enumParam940;
                            case Active(enumParam941):
                                enumParam = enumParam941;
                            case Talisman(enumParam942):
                                enumParam = enumParam942;
                            case BagItem(enumParam943):
                                enumParam = enumParam943;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam944):
                                enumParam = enumParam944;
                            case PreciousLoot(enumParam945):
                                enumParam = enumParam945;
                            case Meta(enumParam946):
                                enumParam = enumParam946;
                            case Perk(enumParam947):
                                enumParam = enumParam947;
                            case Skin(enumParam948):
                                enumParam = enumParam948;
                            case Head(enumParam949):
                                enumParam = enumParam949;
                            case Aspect(enumParam950):
                                enumParam = enumParam950;
                            case BossRushStatueUnlock(enumParam951):
                                enumParam = enumParam951;
                        }
                        i._itemData = dataItem.byId.get(enumParam);
                    }
                    var flag7: Bool;
                    if (i._itemData.tier1 != rpTier2) {
                        if (i._itemData == null) {
                            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                            var iKind: tool.InventItemKind = i.kind;
                            var enumParam: String;
                            switch (iKind) {
                                case Weapon(enumParam940):
                                    enumParam = enumParam940;
                                case Active(enumParam941):
                                    enumParam = enumParam941;
                                case Talisman(enumParam942):
                                    enumParam = enumParam942;
                                case BagItem(enumParam943):
                                    enumParam = enumParam943;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(enumParam944):
                                    enumParam = enumParam944;
                                case PreciousLoot(enumParam945):
                                    enumParam = enumParam945;
                                case Meta(enumParam946):
                                    enumParam = enumParam946;
                                case Perk(enumParam947):
                                    enumParam = enumParam947;
                                case Skin(enumParam948):
                                    enumParam = enumParam948;
                                case Head(enumParam949):
                                    enumParam = enumParam949;
                                case Aspect(enumParam950):
                                    enumParam = enumParam950;
                                case BossRushStatueUnlock(enumParam951):
                                    enumParam = enumParam951;
                            }
                            i._itemData = dataItem.byId.get(enumParam);
                        }
                        flag7 = i._itemData.tier2 == rpTier2;
                    } else {
                        flag7 = true;
                    }
                    var flag8: Bool;
                    if (flag7) {
                        if (i._itemData == null) {
                            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                            var iKind: tool.InventItemKind = i.kind;
                            var enumParam: String;
                            switch (iKind) {
                                case Weapon(enumParam940):
                                    enumParam = enumParam940;
                                case Active(enumParam941):
                                    enumParam = enumParam941;
                                case Talisman(enumParam942):
                                    enumParam = enumParam942;
                                case BagItem(enumParam943):
                                    enumParam = enumParam943;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(enumParam944):
                                    enumParam = enumParam944;
                                case PreciousLoot(enumParam945):
                                    enumParam = enumParam945;
                                case Meta(enumParam946):
                                    enumParam = enumParam946;
                                case Perk(enumParam947):
                                    enumParam = enumParam947;
                                case Skin(enumParam948):
                                    enumParam = enumParam948;
                                case Head(enumParam949):
                                    enumParam = enumParam949;
                                case Aspect(enumParam950):
                                    enumParam = enumParam950;
                                case BossRushStatueUnlock(enumParam951):
                                    enumParam = enumParam951;
                            }
                            i._itemData = dataItem.byId.get(enumParam);
                        }
                        var flag10: Bool;
                        if (i._itemData.tier1 != null) {
                            if (i._itemData == null) {
                                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                var iKind: tool.InventItemKind = i.kind;
                                var enumParam: String;
                                switch (iKind) {
                                    case Weapon(enumParam940):
                                        enumParam = enumParam940;
                                    case Active(enumParam941):
                                        enumParam = enumParam941;
                                    case Talisman(enumParam942):
                                        enumParam = enumParam942;
                                    case BagItem(enumParam943):
                                        enumParam = enumParam943;
                                    case __D_Passive:
                                        enumParam = null;
                                    case Consumable(enumParam944):
                                        enumParam = enumParam944;
                                    case PreciousLoot(enumParam945):
                                        enumParam = enumParam945;
                                    case Meta(enumParam946):
                                        enumParam = enumParam946;
                                    case Perk(enumParam947):
                                        enumParam = enumParam947;
                                    case Skin(enumParam948):
                                        enumParam = enumParam948;
                                    case Head(enumParam949):
                                        enumParam = enumParam949;
                                    case Aspect(enumParam950):
                                        enumParam = enumParam950;
                                    case BossRushStatueUnlock(enumParam951):
                                        enumParam = enumParam951;
                                }
                                i._itemData = dataItem.byId.get(enumParam);
                            }
                            flag10 = i._itemData.tier2 != null;
                        } else {
                            flag10 = false;
                        }
                        flag8 = !flag10;
                    } else {
                        flag8 = false;
                    }
                    if (flag8) {
                        str = ((Lang.getGroupName(cast(i.getGroup(), Int)) : LocaleString).add(Lang.t.untranslated(" ")) : LocaleString).add(StringTools.trim(Lang.t.get(" {Survie@SU}", null)));
                    } else {
                        var rpTier3 = "Brutality";
                        if (i._itemData == null) {
                            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                            var iKind: tool.InventItemKind = i.kind;
                            var enumParam: String;
                            switch (iKind) {
                                case Weapon(enumParam940):
                                    enumParam = enumParam940;
                                case Active(enumParam941):
                                    enumParam = enumParam941;
                                case Talisman(enumParam942):
                                    enumParam = enumParam942;
                                case BagItem(enumParam943):
                                    enumParam = enumParam943;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(enumParam944):
                                    enumParam = enumParam944;
                                case PreciousLoot(enumParam945):
                                    enumParam = enumParam945;
                                case Meta(enumParam946):
                                    enumParam = enumParam946;
                                case Perk(enumParam947):
                                    enumParam = enumParam947;
                                case Skin(enumParam948):
                                    enumParam = enumParam948;
                                case Head(enumParam949):
                                    enumParam = enumParam949;
                                case Aspect(enumParam950):
                                    enumParam = enumParam950;
                                case BossRushStatueUnlock(enumParam951):
                                    enumParam = enumParam951;
                            }
                            i._itemData = dataItem.byId.get(enumParam);
                        }
                        var flag11: Bool;
                        if (i._itemData.tier1 != rpTier3) {
                            if (i._itemData == null) {
                                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                var iKind: tool.InventItemKind = i.kind;
                                var enumParam: String;
                                switch (iKind) {
                                    case Weapon(enumParam940):
                                        enumParam = enumParam940;
                                    case Active(enumParam941):
                                        enumParam = enumParam941;
                                    case Talisman(enumParam942):
                                        enumParam = enumParam942;
                                    case BagItem(enumParam943):
                                        enumParam = enumParam943;
                                    case __D_Passive:
                                        enumParam = null;
                                    case Consumable(enumParam944):
                                        enumParam = enumParam944;
                                    case PreciousLoot(enumParam945):
                                        enumParam = enumParam945;
                                    case Meta(enumParam946):
                                        enumParam = enumParam946;
                                    case Perk(enumParam947):
                                        enumParam = enumParam947;
                                    case Skin(enumParam948):
                                        enumParam = enumParam948;
                                    case Head(enumParam949):
                                        enumParam = enumParam949;
                                    case Aspect(enumParam950):
                                        enumParam = enumParam950;
                                    case BossRushStatueUnlock(enumParam951):
                                        enumParam = enumParam951;
                                }
                                i._itemData = dataItem.byId.get(enumParam);
                            }
                            flag11 = i._itemData.tier2 == rpTier3;
                        } else {
                            flag11 = true;
                        }
                        var flag12: Bool;
                        if (flag11) {
                            var rpTier4 = "Tactic";
                            if (i._itemData == null) {
                                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                var iKind: tool.InventItemKind = i.kind;
                                var enumParam: String;
                                switch (iKind) {
                                    case Weapon(enumParam940):
                                        enumParam = enumParam940;
                                    case Active(enumParam941):
                                        enumParam = enumParam941;
                                    case Talisman(enumParam942):
                                        enumParam = enumParam942;
                                    case BagItem(enumParam943):
                                        enumParam = enumParam943;
                                    case __D_Passive:
                                        enumParam = null;
                                    case Consumable(enumParam944):
                                        enumParam = enumParam944;
                                    case PreciousLoot(enumParam945):
                                        enumParam = enumParam945;
                                    case Meta(enumParam946):
                                        enumParam = enumParam946;
                                    case Perk(enumParam947):
                                        enumParam = enumParam947;
                                    case Skin(enumParam948):
                                        enumParam = enumParam948;
                                    case Head(enumParam949):
                                        enumParam = enumParam949;
                                    case Aspect(enumParam950):
                                        enumParam = enumParam950;
                                    case BossRushStatueUnlock(enumParam951):
                                        enumParam = enumParam951;
                                }
                                i._itemData = dataItem.byId.get(enumParam);
                            }
                            if (i._itemData.tier1 != rpTier4) {
                                if (i._itemData == null) {
                                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                    var iKind: tool.InventItemKind = i.kind;
                                    var enumParam: String;
                                    switch (iKind) {
                                        case Weapon(enumParam940):
                                            enumParam = enumParam940;
                                        case Active(enumParam941):
                                            enumParam = enumParam941;
                                        case Talisman(enumParam942):
                                            enumParam = enumParam942;
                                        case BagItem(enumParam943):
                                            enumParam = enumParam943;
                                        case __D_Passive:
                                            enumParam = null;
                                        case Consumable(enumParam944):
                                            enumParam = enumParam944;
                                        case PreciousLoot(enumParam945):
                                            enumParam = enumParam945;
                                        case Meta(enumParam946):
                                            enumParam = enumParam946;
                                        case Perk(enumParam947):
                                            enumParam = enumParam947;
                                        case Skin(enumParam948):
                                            enumParam = enumParam948;
                                        case Head(enumParam949):
                                            enumParam = enumParam949;
                                        case Aspect(enumParam950):
                                            enumParam = enumParam950;
                                        case BossRushStatueUnlock(enumParam951):
                                            enumParam = enumParam951;
                                    }
                                    i._itemData = dataItem.byId.get(enumParam);
                                }
                                flag12 = i._itemData.tier2 == rpTier4;
                            } else {
                                flag12 = true;
                            }
                        } else {
                            flag12 = false;
                        }
                        if (flag12) {
                            str = ((Lang.getGroupName(cast(i.getGroup(), Int)) : LocaleString).add(Lang.t.untranslated(" ")) : LocaleString).add(StringTools.trim(Lang.t.get(" {Brutalité@BR} / {Tactique@TA}", null)));
                        } else {
                            var rpTier5 = "Brutality";
                            if (i._itemData == null) {
                                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                var iKind: tool.InventItemKind = i.kind;
                                var enumParam: String;
                                switch (iKind) {
                                    case Weapon(enumParam940):
                                        enumParam = enumParam940;
                                    case Active(enumParam941):
                                        enumParam = enumParam941;
                                    case Talisman(enumParam942):
                                        enumParam = enumParam942;
                                    case BagItem(enumParam943):
                                        enumParam = enumParam943;
                                    case __D_Passive:
                                        enumParam = null;
                                    case Consumable(enumParam944):
                                        enumParam = enumParam944;
                                    case PreciousLoot(enumParam945):
                                        enumParam = enumParam945;
                                    case Meta(enumParam946):
                                        enumParam = enumParam946;
                                    case Perk(enumParam947):
                                        enumParam = enumParam947;
                                    case Skin(enumParam948):
                                        enumParam = enumParam948;
                                    case Head(enumParam949):
                                        enumParam = enumParam949;
                                    case Aspect(enumParam950):
                                        enumParam = enumParam950;
                                    case BossRushStatueUnlock(enumParam951):
                                        enumParam = enumParam951;
                                }
                                i._itemData = dataItem.byId.get(enumParam);
                            }
                            var flag13: Bool;
                            if (i._itemData.tier1 != rpTier5) {
                                if (i._itemData == null) {
                                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                    var iKind: tool.InventItemKind = i.kind;
                                    var enumParam: String;
                                    switch (iKind) {
                                        case Weapon(enumParam940):
                                            enumParam = enumParam940;
                                        case Active(enumParam941):
                                            enumParam = enumParam941;
                                        case Talisman(enumParam942):
                                            enumParam = enumParam942;
                                        case BagItem(enumParam943):
                                            enumParam = enumParam943;
                                        case __D_Passive:
                                            enumParam = null;
                                        case Consumable(enumParam944):
                                            enumParam = enumParam944;
                                        case PreciousLoot(enumParam945):
                                            enumParam = enumParam945;
                                        case Meta(enumParam946):
                                            enumParam = enumParam946;
                                        case Perk(enumParam947):
                                            enumParam = enumParam947;
                                        case Skin(enumParam948):
                                            enumParam = enumParam948;
                                        case Head(enumParam949):
                                            enumParam = enumParam949;
                                        case Aspect(enumParam950):
                                            enumParam = enumParam950;
                                        case BossRushStatueUnlock(enumParam951):
                                            enumParam = enumParam951;
                                    }
                                    i._itemData = dataItem.byId.get(enumParam);
                                }
                                flag13 = i._itemData.tier2 == rpTier5;
                            } else {
                                flag13 = true;
                            }
                            if (flag13) {
                                var rpTier6 = "Survival";
                                if (i._itemData == null) {
                                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                    var iKind: tool.InventItemKind = i.kind;
                                    var enumParam: String;
                                    switch (iKind) {
                                        case Weapon(enumParam940):
                                            enumParam = enumParam940;
                                        case Active(enumParam941):
                                            enumParam = enumParam941;
                                        case Talisman(enumParam942):
                                            enumParam = enumParam942;
                                        case BagItem(enumParam943):
                                            enumParam = enumParam943;
                                        case __D_Passive:
                                            enumParam = null;
                                        case Consumable(enumParam944):
                                            enumParam = enumParam944;
                                        case PreciousLoot(enumParam945):
                                            enumParam = enumParam945;
                                        case Meta(enumParam946):
                                            enumParam = enumParam946;
                                        case Perk(enumParam947):
                                            enumParam = enumParam947;
                                        case Skin(enumParam948):
                                            enumParam = enumParam948;
                                        case Head(enumParam949):
                                            enumParam = enumParam949;
                                        case Aspect(enumParam950):
                                            enumParam = enumParam950;
                                        case BossRushStatueUnlock(enumParam951):
                                            enumParam = enumParam951;
                                    }
                                    i._itemData = dataItem.byId.get(enumParam);
                                }
                                if (i._itemData.tier1 != rpTier6) {
                                    if (i._itemData == null) {
                                        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                        var iKind: tool.InventItemKind = i.kind;
                                        var enumParam: String;
                                        switch (iKind) {
                                            case Weapon(enumParam940):
                                                enumParam = enumParam940;
                                            case Active(enumParam941):
                                                enumParam = enumParam941;
                                            case Talisman(enumParam942):
                                                enumParam = enumParam942;
                                            case BagItem(enumParam943):
                                                enumParam = enumParam943;
                                            case __D_Passive:
                                                enumParam = null;
                                            case Consumable(enumParam944):
                                                enumParam = enumParam944;
                                            case PreciousLoot(enumParam945):
                                                enumParam = enumParam945;
                                            case Meta(enumParam946):
                                                enumParam = enumParam946;
                                            case Perk(enumParam947):
                                                enumParam = enumParam947;
                                            case Skin(enumParam948):
                                                enumParam = enumParam948;
                                            case Head(enumParam949):
                                                enumParam = enumParam949;
                                            case Aspect(enumParam950):
                                                enumParam = enumParam950;
                                            case BossRushStatueUnlock(enumParam951):
                                                enumParam = enumParam951;
                                        }
                                        i._itemData = dataItem.byId.get(enumParam);
                                    }
                                    n2 = i._itemData.tier2 == rpTier6;
                                } else {
                                    n2 = true;
                                }
                            } else {
                                n2 = false;
                            }
                            if (n2) {
                                str = ((Lang.getGroupName(cast(i.getGroup(), Int)) : LocaleString).add(Lang.t.untranslated(" ")) : LocaleString).add(StringTools.trim(Lang.t.get(" {Brutalité@BR} / {Survie@SU}", null)));
                            } else {
                                var rpTier7 = "Tactic";
                                if (i._itemData == null) {
                                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                    var iKind: tool.InventItemKind = i.kind;
                                    var enumParam: String;
                                    switch (iKind) {
                                        case Weapon(enumParam940):
                                            enumParam = enumParam940;
                                        case Active(enumParam941):
                                            enumParam = enumParam941;
                                        case Talisman(enumParam942):
                                            enumParam = enumParam942;
                                        case BagItem(enumParam943):
                                            enumParam = enumParam943;
                                        case __D_Passive:
                                            enumParam = null;
                                        case Consumable(enumParam944):
                                            enumParam = enumParam944;
                                        case PreciousLoot(enumParam945):
                                            enumParam = enumParam945;
                                        case Meta(enumParam946):
                                            enumParam = enumParam946;
                                        case Perk(enumParam947):
                                            enumParam = enumParam947;
                                        case Skin(enumParam948):
                                            enumParam = enumParam948;
                                        case Head(enumParam949):
                                            enumParam = enumParam949;
                                        case Aspect(enumParam950):
                                            enumParam = enumParam950;
                                        case BossRushStatueUnlock(enumParam951):
                                            enumParam = enumParam951;
                                    }
                                    i._itemData = dataItem.byId.get(enumParam);
                                }
                                var flag9: Bool;
                                if (i._itemData.tier1 != rpTier7) {
                                    if (i._itemData == null) {
                                        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                        var iKind: tool.InventItemKind = i.kind;
                                        var enumParam: String;
                                        switch (iKind) {
                                            case Weapon(enumParam940):
                                                enumParam = enumParam940;
                                            case Active(enumParam941):
                                                enumParam = enumParam941;
                                            case Talisman(enumParam942):
                                                enumParam = enumParam942;
                                            case BagItem(enumParam943):
                                                enumParam = enumParam943;
                                            case __D_Passive:
                                                enumParam = null;
                                            case Consumable(enumParam944):
                                                enumParam = enumParam944;
                                            case PreciousLoot(enumParam945):
                                                enumParam = enumParam945;
                                            case Meta(enumParam946):
                                                enumParam = enumParam946;
                                            case Perk(enumParam947):
                                                enumParam = enumParam947;
                                            case Skin(enumParam948):
                                                enumParam = enumParam948;
                                            case Head(enumParam949):
                                                enumParam = enumParam949;
                                            case Aspect(enumParam950):
                                                enumParam = enumParam950;
                                            case BossRushStatueUnlock(enumParam951):
                                                enumParam = enumParam951;
                                        }
                                        i._itemData = dataItem.byId.get(enumParam);
                                    }
                                    flag9 = i._itemData.tier2 == rpTier7;
                                } else {
                                    flag9 = true;
                                }
                                var flag14: Bool;
                                if (flag9) {
                                    var rpTier8 = "Survival";
                                    if (i._itemData == null) {
                                        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                        var iKind: tool.InventItemKind = i.kind;
                                        var enumParam: String;
                                        switch (iKind) {
                                            case Weapon(enumParam940):
                                                enumParam = enumParam940;
                                            case Active(enumParam941):
                                                enumParam = enumParam941;
                                            case Talisman(enumParam942):
                                                enumParam = enumParam942;
                                            case BagItem(enumParam943):
                                                enumParam = enumParam943;
                                            case __D_Passive:
                                                enumParam = null;
                                            case Consumable(enumParam944):
                                                enumParam = enumParam944;
                                            case PreciousLoot(enumParam945):
                                                enumParam = enumParam945;
                                            case Meta(enumParam946):
                                                enumParam = enumParam946;
                                            case Perk(enumParam947):
                                                enumParam = enumParam947;
                                            case Skin(enumParam948):
                                                enumParam = enumParam948;
                                            case Head(enumParam949):
                                                enumParam = enumParam949;
                                            case Aspect(enumParam950):
                                                enumParam = enumParam950;
                                            case BossRushStatueUnlock(enumParam951):
                                                enumParam = enumParam951;
                                        }
                                        i._itemData = dataItem.byId.get(enumParam);
                                    }
                                    if (i._itemData.tier1 != rpTier8) {
                                        if (i._itemData == null) {
                                            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                            var iKind: tool.InventItemKind = i.kind;
                                            var enumParam: String;
                                            switch (iKind) {
                                                case Weapon(enumParam940):
                                                    enumParam = enumParam940;
                                                case Active(enumParam941):
                                                    enumParam = enumParam941;
                                                case Talisman(enumParam942):
                                                    enumParam = enumParam942;
                                                case BagItem(enumParam943):
                                                    enumParam = enumParam943;
                                                case __D_Passive:
                                                    enumParam = null;
                                                case Consumable(enumParam944):
                                                    enumParam = enumParam944;
                                                case PreciousLoot(enumParam945):
                                                    enumParam = enumParam945;
                                                case Meta(enumParam946):
                                                    enumParam = enumParam946;
                                                case Perk(enumParam947):
                                                    enumParam = enumParam947;
                                                case Skin(enumParam948):
                                                    enumParam = enumParam948;
                                                case Head(enumParam949):
                                                    enumParam = enumParam949;
                                                case Aspect(enumParam950):
                                                    enumParam = enumParam950;
                                                case BossRushStatueUnlock(enumParam951):
                                                    enumParam = enumParam951;
                                            }
                                            i._itemData = dataItem.byId.get(enumParam);
                                        }
                                        flag14 = i._itemData.tier2 == rpTier8;
                                    } else {
                                        flag14 = true;
                                    }
                                } else {
                                    flag14 = false;
                                }
                                if (flag14) {
                                    str = ((Lang.getGroupName(cast(i.getGroup(), Int)) : LocaleString).add(Lang.t.untranslated(" ")) : LocaleString).add(StringTools.trim(Lang.t.get(" {Tactique@TA} / {Survie@SU}", null)));
                                } else {
                                    str = Lang.getGroupName(cast(i.getGroup(), Int));
                                }
                            }
                        }
                    }
                }
            }
        }
        var title: Text = Assets.makeText(str, null, true, fTitle);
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
        var str2: String;
        if ((cast Data.item.byId.get(data.itemId) : Rows.ItemRow2).ambiantDesc != null) {
            str2 = Lang.t.get((cast Data.item.byId.get(data.itemId) : Rows.ItemRow2).ambiantDesc, null);
        } else {
            str2 = Lang.t.untranslated("");
        }
        var lore: Text = Assets.makeText(str2, Text.COLORS.get("ST"), true, fLore);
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
            var item: Rows.ItemRow2 = Data.item.byId.get(data.itemId);
            var user: User = pr.Game.ME.user;
            if (item.commonProps.reqItem != null && !user.itemMeta.hasUnlockedItem(item.commonProps.reqItem)) {
                status.set_text(GetText.inlineL113(Lang.t, "{Verrouillé@LO} : débloquer \"::name::\"", { _name: Lang.t.get((item.commonProps : Data.Item_commonProps).reqItem.name, null) }));
            } else {
                var flag15: Bool;
                if ((cast item : Data.Item).dlc != null) {
                    var itemDlc: String = item.dlc;
                    var flag16: Bool;
                    if (itemDlc != null) {
                        var enumFromCdbId: tool.DLCId = tool.DLC.getEnumFromCdbId(itemDlc);
                        if (tool.DLC.installMaskCacheDirty) {
                            var installMask: Int = 0;
                            var n3: Int = 1;
                            for (allEnum in Type.allEnums(tool.DLCId)) {
                                var steamId: Int = tool.DLC.getSteamId(allEnum);
                                var isDlcInstalled: Bool = Api.isDlcInstalled(steamId);
                                if (isDlcInstalled) {
                                    installMask = installMask | n3;
                                }
                                n3 = n3 << 1;
                            }
                            tool.DLC.installMask = installMask;
                            tool.DLC.installMaskCacheDirty = false;
                        }
                        switch (enumFromCdbId) {
                            case RiseOfTheGiant:
                                flag16 = tool.DLC.installMask & 1 != 0;
                            case BadSeed:
                                flag16 = tool.DLC.installMask & 2 != 0;
                            case FatalFalls:
                                flag16 = tool.DLC.installMask & 4 != 0;
                            case TheQueenAndTheSea:
                                flag16 = tool.DLC.installMask & 8 != 0;
                            case Purple:
                                flag16 = tool.DLC.installMask & 16 != 0;
                        }
                    } else {
                        flag16 = true;
                    }
                    flag15 = !flag16;
                } else {
                    flag15 = false;
                }
                if (flag15) {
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
            var group3: Int = (cast Data.item.byId.get(data.itemId) : Rows.ItemRow2).group;
            if (group3 != 9) {
                status.set_text(GetText.inlineL113(Lang.t, "Vous pouvez re-verrouiller les objets indésirables avec le {Mode Personnalisé@LE}.", null));
            }
        }
        return () -> {
        var n4: Int = Std.int(this.get_pixelScale() * 5.0);
        fTitle.set_paddingLeft(n4);
        var n2: Int = Std.int(cast(flow.minHeight, Int) * 0.15);
        fTitle.set_minHeight(n2);
        fTitle.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var maxWidth2: Int = cast(flow.maxWidth, Int);
        var n5: Int = fTitle.paddingLeft * 2;
            var width:Float = maxWidth2 - n5;
        title.maxWidthWanted = width;
        title.onResize();
        title.onResize();
        fTitle.reflow();
        var maxWidth5: Null<Int> = flow.maxWidth;
        var value: Float = this.get_pixelScale() * 6.0;
        var maxWidth: Int = cast(maxWidth5, Int);
        var value2: Int = Std.int(value);
        var rpPos: Float = maxWidth - value2;
        line1.scaleX = rpPos;
        var pixelScale: Float = this.get_pixelScale();
        var rpPos2: Float = pixelScale;
        line1.scaleY = rpPos2;
        var paddingLeft2: Int = Std.int(this.get_pixelScale() * 3.0);
        flow.getProperties(line1).paddingLeft = paddingLeft2;
        var paddingLeft: Int = Std.int(this.get_pixelScale() * 5.0);
        flow.getProperties(desc).paddingLeft = paddingLeft;
        var minHeight: Int = Std.int(cast(flow.minHeight, Int) * 0.4);
        flow.getProperties(desc).minHeight = minHeight;
        var maxWidth3: Int = cast(flow.maxWidth, Int);
        var n6: Int = flow.getProperties(desc).paddingLeft * 2;
            var width:Float = maxWidth3 - n6;
        desc.maxWidthWanted = width;
        desc.onResize();
        desc.onResize();
        var n7: Int = Std.int(this.get_pixelScale() * 5.0);
        fLore.set_paddingLeft(n7);
        var n8: Int = Std.int(cast(flow.minHeight, Int) * 0.25);
        fLore.set_minHeight(n8);
        fLore.set_verticalAlign(h2d.Flow.FlowAlign.Bottom);
        var maxWidth6: Int = cast(flow.maxWidth, Int);
        var n9: Int = fLore.paddingLeft * 2;
            var width:Float = maxWidth6 - n9;
        lore.maxWidthWanted = width;
        lore.onResize();
        lore.onResize();
        fLore.reflow();
        var maxWidth7: Null<Int> = flow.maxWidth;
        var value3: Float = this.get_pixelScale() * 6.0;
        var maxWidth8: Int = cast(maxWidth7, Int);
        var value4: Int = Std.int(value3);
        var rpPos3: Float = maxWidth8 - value4;
        line2.scaleX = rpPos3;
        var pixelScale2: Float = this.get_pixelScale();
        var rpPos4: Float = pixelScale2;
        line2.scaleY = rpPos4;
        var paddingLeft3: Int = Std.int(this.get_pixelScale() * 3.0);
        flow.getProperties(line2).paddingLeft = paddingLeft3;
        var paddingLeft4: Int = Std.int(this.get_pixelScale() * 5.0);
        flow.getProperties(status).paddingLeft = paddingLeft4;
        var minHeight2: Int = Std.int(cast(flow.minHeight, Int) * 0.2);
        flow.getProperties(status).minHeight = minHeight2;
        var maxWidth4: Int = cast(flow.maxWidth, Int);
        var n10: Int = flow.getProperties(status).paddingLeft * 2;
            var width:Float = maxWidth4 - n10;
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
            i.setItemLevel((cast Data.level.byId.get(pr.Game.ME.data.bankReplacedLevel) : Rows.LevelRow2).baseLootLevel + 1);
        } else {
            i.setItemLevel(this.collectorNpc._level.map.lootLevel + 1);
        }
        var canReceiveAffixes: Bool = i.canReceiveAffixes();
        var tries: Int;
        if (canReceiveAffixes) {
            tries = 50;
            var upFinal: Int = 0;
            var rng: Rand = new Rand(pr.Game.ME.curLevel.map.seed + this.get_itemPops());
            var n: Int = pr.Game.ME.user.itemMeta.f_getMaxUpgradeLevel() + 1;
            for (up in 1...n) {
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
            var tries2: Int;
            do {
                if (itemGen.generateStats(i, pr.Game.ME.user, upFinal, false, true, (null : Array<String>))) {
                    break;
                }
                tries2 = tries;
                tries--;
            } while (tries2 > 0);
            if (i.canReceiveAffix("Colorless")) {
                i.addAffix("Colorless");
            }
        }
        var hasTag: Bool = i.hasTag("DualWeaponBase");
        if (hasTag) {
            var otherItem: tool.InventItem = i.createPairedItem();
            otherItem.setItemLevel(i.getRawItemLevel());
            hasTag = otherItem.canReceiveAffixes();
            if (hasTag) {
                tries = 50;
                var tries3: Int;
                do {
                    if (itemGen.generateStats(otherItem, pr.Game.ME.user, i.getUpgradeLevel(), false, true, (null : Array<String>))) {
                        break;
                    }
                    tries3 = tries;
                    tries--;
                } while (tries3 > 0);
                if (otherItem.canReceiveAffix("Colorless")) {
                    otherItem.addAffix("Colorless");
                }
            }
        }
        return i;
    }

    public function applyEffect(k: String): Void {
        var i: Rows.ItemRow2 = Data.item.byId.get(k);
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
        var finalizeBorder: ((HParticle) -> Void) = function(particle: HParticle): Void {
            particle.setFadeS(0.7 + Math.random() * 0.30000000000000004, 0.0, 0.2 + Math.random() * 0.09999999999999998);
            particle.colorAnimS(c0, c1, (0.3 + Math.random() * 0.5 : Float));
            particle.alphaFlicker = 0.5;
            particle.frictX = particle.frictY = 0.96 + (Math.random() * 0.020000000000000018 : Float);
            particle.scaleX = this.get_pixelScale() * ((1.5 + Math.random() * 0.5) * (Std.random(2) * 2 - 1));
            particle.scaleY = this.get_pixelScale() * ((1.0 + Math.random() * 0.5) * (Std.random(2) * 2 - 1));
            particle.scaleMul = 0.94 + Math.random() * 0.030000000000000027;
            particle.set_lifeS(0.3 + Math.random() * 0.2);
        };
        var p: HParticle;
        for (i in 0...n) {
            var fxTile: tool.FxTileCache.FxTile;
            fxTile = new tool.FxTileCache.FxTile(null, Assets.fx.getTileRandom("fxLineWhite", (null : ((Int) -> Int)), null));
            p = this.fxPool.alloc(this.fxSb, fxTile, this.metaList.listFlow.x + r.x + pad + (r.wid - pad * 2) * i / (n - 1), r.y, (null : { var __alloc: Int; }), null);
            finalizeBorder(p);
            var value: Float;
            value = d * i / n;
            p.set_delayS(value);
            var fxTile2: tool.FxTileCache.FxTile;
            fxTile2 = new tool.FxTileCache.FxTile(null, Assets.fx.getTileRandom("fxLineWhite", (null : ((Int) -> Int)), null));
            p = this.fxPool.alloc(this.fxSb, fxTile2, this.metaList.listFlow.x + r.x + pad + (r.wid - pad * 2) * i / (n - 1), r.y + r.hei, (null : { var __alloc: Int; }), null);
            finalizeBorder(p);
            var value2: Float;
            value2 = d * i / n;
            p.set_delayS(value2);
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
        var listEntry: ListEntry;
        if (metaList2.entries.length == 0) {
            listEntry = null;
        } else {
            var entry: ListEntry;
            if (metaList2.entries[metaList2.selIndex].visible == false) {
                entry = null;
            } else {
                entry = metaList2.entries[metaList2.selIndex];
            }
            listEntry = entry;
        }
        var desc: (Void -> Void);
        if (listEntry != null) {
            var metaList3: MetaList = this.metaList;
            var listEntry2: ListEntry;
            if (metaList3.entries.length == 0) {
                listEntry2 = null;
            } else {
                var entry2: ListEntry;
                if (metaList3.entries[metaList3.selIndex].visible == false) {
                    entry2 = null;
                } else {
                    entry2 = metaList3.entries[metaList3.selIndex];
                }
                listEntry2 = entry2;
            }
            desc = this.makeDesc(listEntry2.data, this.itemDesc.content);
        } else {
            desc = null;
        }
        this.itemDesc.resizeContent = desc;
        this.itemDesc.onResize();
    }

    public function getEntryRect(e: ListEntry): { var hei: Int; var wid: Int; var x: Float; var y: Float; } {
        return { x: this.metaList.borderWidth + e.x, y: this.metaList.listFlow.y + this.metaList.borderHeight + e.y, wid: e.get_wid(), hei: e.get_hei() };
    }

    public function tryInvest(): Int {
        if (this.metaList.nVisibleEntries == 0) {
            return 0;
        }
        var metaList: MetaList = this.metaList;
        var entry: ListEntry;
        if (metaList.entries.length == 0) {
            entry = null;
        } else {
            var entry2: ListEntry;
            if (metaList.entries[metaList.selIndex].visible == false) {
                entry2 = null;
            } else {
                entry2 = metaList.entries[metaList.selIndex];
            }
            entry = entry2;
        }
        var itemData: tool.ItemMetaManager.ItemProgress = entry.data;
        var itemId: String = entry.data.itemId;
        if (!this.canInvest(entry.data)) {
            return 0;
        }
        var done: Bool = pr.Game.ME.user.itemMeta.investOnItemProgress(itemId);
        pr.Game.ME.hero.substractCells(1);
        var cd2: Cooldown = this.cd;
        var value: Float = 0.05 * this.cd.baseFps;
        var flag: Bool;
        if (cd2.fastCheck.exists(50331648)) {
            flag = true;
        } else {
            var rtCallback: Void->Void = null;
            cd2._setCd(50331648, value, false, rtCallback);
            flag = false;
        }
        if (!flag || done) {
            var sb: Bar = entry.stateBar;
            var from: h2d.col.Point = this.root.globalToLocal(this.cellCount.icon.localToGlobal(null));
            var to: h2d.col.Point = this.root.globalToLocal(sb.localToGlobal(null));
            var tx: Float = to.x + sb.padX + sb.innerWid * sb.primaryPos.to;
            var icon: h2d.Bitmap = new h2d.Bitmap(Assets.gameElements.getTile("cell", 0, 0.0, 0.0, null), null);
            var pixelScale: Float = this.get_pixelScale();
            icon.scaleX = pixelScale;
            icon.scaleY = pixelScale;
            icon.blendMode = h2d.BlendMode.Add;
            this.root.addChildAt(icon, 10);
            icon.x = from.x;
            icon.y = from.y;
            var tw2: Tweenie = this.tw;

            var _tween: Tween = Tweenie.inlineL357(tw2, function(): Dynamic { return icon.scaleX; }, function(_setV: Dynamic) {
        icon.scaleX = cast(_setV, Float);
    }, null, icon.scaleX * 0.5, 100.0);
            var tw3: Tweenie = this.tw;

            _tween = Tweenie.inlineL357(tw3, function(): Dynamic { return icon.scaleY; }, function(_setV: Dynamic) {
        icon.scaleY = cast(_setV, Float);
    }, null, icon.scaleY * 0.5, 100.0);
            var tw4: Tweenie = this.tw;

            _tween = Tweenie.inlineL357(tw4, function(): Dynamic { return icon.x; }, function(_setV: Dynamic) {
        icon.x = cast(_setV, Float);
    }, null, tx, 100.0);
            var tw5: Tweenie = this.tw;

            _tween = Tweenie.inlineL357(tw5, function(): Dynamic { return icon.y; }, function(_setV: Dynamic) {
        icon.y = cast(_setV, Float);
    }, null, to.y, 100.0);
            var tween: Tween = _tween;
            if (done) {
                this.controller.manualLock = true;
            }
            _tween.onEnd = function():Void {
            var leftFlow: h2d.Flow = this.leftFlow;
            var t = leftFlow.globalToLocal(sb.localToGlobal(new h2d.col.Point(sb.padX + sb.innerWid * sb.primaryPos.to, sb.padY)));
            for (i in 0...20) {
                var assetsFxTile: tool.FxTileCache;
                assetsFxTile = Assets.fxTile;
                var fxDotWhite: tool.FxTileCache.FxTile;
                fxDotWhite = assetsFxTile._fxDotWhite[Std.random(assetsFxTile._fxDotWhite.length)];
                var tX: Float;
                tX = t.x;
                var tY: Float;
                tY = t.y;
                var sb2: Bar;
                sb2 = sb;
                var innerHei: Int;
                innerHei = sb2.innerHei;
                var value2: Float;
                value2 = tY + innerHei / 20.0 * i;
                var value3: Float;
                value3 = Math.random() * 3.0;
                var p: HParticle;
                p = this.fxPool.alloc(this.fxSb, fxDotWhite, tX, value2 + value3, (null:{var __alloc:Int;}), null);
                var get2: Int;
                get2 = cast(Text.COLORS.get("CE"), Int);
                var rtFactor = 1.0;
                var value4: Float;
                var rtWhitevar90 = 16777215;
                value4 = (rtWhitevar90 >>> 16 : UInt);
                var value5: Float;
                value5 = (get2 >>> 16 : UInt);
                var value6: Float;
                value6 = value4 + (value5 - value4) * rtFactor;
                p.r = Std.int((value6 > 0.0 ? value6 + 0.5 : (value6 < 0.0 ? value6 - 0.5 : 0.0))) / 255.0;
                var value7: Float;
                var rtWhitevar108 = 16777215;
                value7 = (rtWhitevar108 >>> 8 & 255 : UInt);
                var value8: Float;
                value8 = (get2 >>> 8 & 255 : UInt);
                var value9: Float;
                value9 = value7 + (value8 - value7) * rtFactor;
                p.g = Std.int((value9 > 0.0 ? value9 + 0.5 : (value9 < 0.0 ? value9 - 0.5 : 0.0))) / 255.0;
                var value10: Float;
                var rtWhitevar127 = 16777215;
                value10 = (rtWhitevar127 & 255 : UInt);
                var value11: Float;
                value11 = (get2 & 255 : UInt);
                var value12: Float;
                value12 = value10 + (value11 - value10) * rtFactor;
                p.b = Std.int((value12 > 0.0 ? value12 + 0.5 : (value12 < 0.0 ? value12 - 0.5 : 0.0))) / 255.0;
                p.dx = (0.1 + Math.random() * 0.9) * (Std.random(2) * 2 - 1);
                p.dy = (0.1 + Math.random() * 0.9) * (Std.random(2) * 2 - 1);
                var this2: CollectorPanel;
                this2 = this;
                var pixelScale: (Void -> Float);
                p.scaleX = p.scaleY = this2.get_pixelScale();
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
        var metaList: MetaList = this.metaList;
        var listEntry: ListEntry;
        if (metaList.entries.length == 0) {
            listEntry = null;
        } else {
            var entry: ListEntry;
            if (metaList.entries[metaList.selIndex].visible == false) {
                entry = null;
            } else {
                entry = metaList.entries[metaList.selIndex];
            }
            listEntry = entry;
        }
        var r: { var hei: Int; var wid: Int; var x: Float; var y: Float; } = this.getEntryRect(listEntry);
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
                var value: Float;
                value = r.x + pad + (r.wid - 40 - pad * 2.0) * i / (n - 1);
                var rY: Float;
                rY = r.y;
                var value2: Float;
                value2 = r.hei - pad;
                var value3: Float;
                value3 = Math.random() * (value2 - pad);
                p = this.fxPool.alloc(this.fxSb, fxTile, value, rY + (pad + value3), (null : { var __alloc: Int; }), null);
                p.setFadeS(0.3 + Math.random() * 0.10000000000000003, 0.0, 0.2 + Math.random() * 0.09999999999999998);
                p.colorAnimS(c0, c1, 0.3 + Math.random() * 0.5);
                var pixelScale: Float;
                pixelScale = this.get_pixelScale();
                var value4: Float;
                value4 = 1.0 + Math.random();
                p.scaleX = p.scaleY = pixelScale * value4;
                p.scaleMul = 0.97 + Math.random() * 0.020000000000000018;
                p.set_lifeS(0.4);
                p.dx = Math.random() * 3.0;
                p.frictX = p.frictY = 0.97 + Math.random() * 0.010000000000000009;
                var value5: Float;
                value5 = d * i / n;
                p.set_delayS(value5);
            }
        }
        pad = 10.0 * this.get_pixelScale();
        n = 150;
        var finalizeBorder: ((HParticle) -> Void) = function(particle: HParticle): Void {
            particle.setFadeS(0.7 + Math.random() * 0.30000000000000004, 0.0, 0.2 + Math.random() * 0.09999999999999998);
            var value6: Float = 0.3 + Math.random() * 0.5;
            particle.colorAnimS(c0, c1, value6);
            particle.alphaFlicker = 0.5;
            particle.frictX = particle.frictY = 0.96 + Math.random() * 0.020000000000000018;
            particle.scaleX = this.get_pixelScale() * ((1.5 + Math.random() * 0.5) * (Std.random(2) * 2 - 1));
            particle.scaleY = this.get_pixelScale() * ((1.0 + Math.random() * 0.5) * (Std.random(2) * 2 - 1));
            particle.scaleMul = 0.94 + Math.random() * 0.030000000000000027;
            particle.set_lifeS(0.3 + Math.random() * 0.2);
        };
        for (i1 in 0...n) {
            var fxTile3: tool.FxTileCache.FxTile;
            fxTile3 = new tool.FxTileCache.FxTile(null, Assets.fx.getTileRandom("fxLineWhite", (null : ((Int) -> Int)), null));
            p = this.fxPool.alloc(this.fxSb, fxTile3, r.x + r.wid - pad - (r.wid - pad * 2.0) * i1 / (n - 1), r.y, (null : { var __alloc: Int; }), null);
            finalizeBorder(p);
            var value7: Float;
            value7 = d * i1 / n;
            p.set_delayS(value7);
            var fxTile2: tool.FxTileCache.FxTile;
            fxTile2 = new tool.FxTileCache.FxTile(null, Assets.fx.getTileRandom("fxLineWhite", (null : ((Int) -> Int)), null));
            p = this.fxPool.alloc(this.fxSb, fxTile2, r.x + r.wid - pad - (r.wid - pad * 2.0) * i1 / (n - 1), r.y + r.hei, (null : { var __alloc: Int; }), null);
            finalizeBorder(p);
            var value8: Float;
            value8 = d * i1 / n;
            p.set_delayS(value8);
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
        var value: Float;
        if (this.cd.fastCheck.exists(67108864)) {
            var value2: Float = this.adds / 30.0;
            value = 0.06 * (1.0 - 0.95 * (value2 < 0.0 ? 0.0 : (value2 > 1.0 ? 1.0 : value2)));
        } else {
            value = 0.2;
        }
        cd3._setCd(62914560, value * cd2.baseFps, false, null);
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
                    var value: Float = 0.066 * this.cd.baseFps;
                    var flag: Bool;
                    if (cd2.fastCheck.exists(71303168)) {
                        flag = true;
                    } else {
                        cd2._setCd(71303168, value, false, null);
                        flag = false;
                    }
                    if (!flag) {
                        Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/upgrade_invest.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
                    }
                    if (r >= 2) {
                        break;
                    }
                } else {
                    if (!this.cd.fastCheck.exists(75497472)) {
                        var metaList: MetaList = this.metaList;
                        var listEntry: ListEntry;
                        if (metaList.entries.length == 0) {
                            listEntry = null;
                        } else {
                            var entry: ListEntry;
                            if (metaList.entries[metaList.selIndex].visible == false) {
                                entry = null;
                            } else {
                                entry = metaList.entries[metaList.selIndex];
                            }
                            listEntry = entry;
                        }
                        this.cpBaseX = listEntry.x;
                        var cd3: Cooldown = this.cd;
                        cd3._setCd(75497472, 0.4 * this.cd.baseFps, false, function() {
                            var cd2_2: ListEntry;
                            var cd2: ListEntry;
                            var flag2: Bool;
                            var listEntry2: ListEntry;
                            var entry2: ListEntry;
                            if (this.metaList != null) {
                                var arg0MetaList: MetaList = this.metaList;
                                if (arg0MetaList.entries.length == 0) {
                                    cd2_2 = null;
                                } else {
                                    if (arg0MetaList.entries[arg0MetaList.selIndex].visible == false) {
                                        cd2 = null;
                                    } else {
                                        cd2 = arg0MetaList.entries[arg0MetaList.selIndex];
                                    }
                                    cd2_2 = cd2;
                                }
                                flag2 = cd2_2 != null;
                            } else {
                                flag2 = false;
                            }
                            if (flag2) {
                                var arg0MetaList2: MetaList = this.metaList;
                                if (arg0MetaList2.entries.length == 0) {
                                    listEntry2 = null;
                                } else {
                                    if (arg0MetaList2.entries[arg0MetaList2.selIndex].visible == false) {
                                        entry2 = null;
                                    } else {
                                        entry2 = arg0MetaList2.entries[arg0MetaList2.selIndex];
                                    }
                                    listEntry2 = entry2;
                                }
                                var arg0CpBaseX: Float = this.cpBaseX;
                                listEntry2.x = arg0CpBaseX;
                            }
                        });
                    }
                    var cd4: Cooldown = this.cd;
                    var value2: Float = 0.1 * this.cd.baseFps;
                    var flag3: Bool;
                    if (cd4.fastCheck.exists(79691776)) {
                        flag3 = true;
                    } else {
                        cd4._setCd(79691776, value2, false, null);
                        flag3 = false;
                    }
                    if (!flag3) {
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
        var customStageWidth: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var value: Float = customStageWidth * 0.85;
        var totalWidth: Int = Std.int(value);
        var leftWidth: Int = Math.ceil(totalWidth * leftRightRatio);
        var rightWidth: Int = Math.ceil(totalWidth - leftWidth);
        var height: Int = Std.int(this.fControlLabel.y * 0.9);
        this.title.onResize();
        var separator2: HSprite = this.separator;
        separator2.scaleX = totalWidth;
        var separator3: HSprite = this.separator;
        var pixelScale: Float = this.get_pixelScale();
        separator3.scaleY = pixelScale;
        this.mainFlow.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        var paddingBottom: Int = Std.int(this.get_pixelScale() * 5.0);
        this.mainFlow.getProperties(this.title).paddingBottom = paddingBottom;
        var title: Text = this.title;
        var subHeight: Int = Std.int(height - Std.int(title.get_textHeight() * title.scaleY) - Std.int(this.get_pixelScale() * 7.0));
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
            var customStageWidth2: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
            var x: Float = Std.int(customStageWidth2 - this.mainFlow.get_outerWidth()) >> 1;
            var y: Int = Std.int(this.fControlLabel.y - this.mainFlow.get_outerHeight()) >> 1;
            mainFlow2.x = x;
            mainFlow2.y = y;
        } else {
            var mainFlow3: FlowBox = this.mainFlow;
            var customStageWidth3: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
            var value2: Float = customStageWidth3 - this.mainFlow.get_outerWidth();
            var x2: Int = Std.int(value2) >> 1;
            mainFlow3.x = x2;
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
            var isPressed: Bool = controller4.isPressed(16);
            if (isPressed) {
                this.close();
                return;
            }
            if (this.metaList.nVisibleEntries != 0) {
                var metaList4: MetaList;
                metaList4 = this.metaList;
                var flag: Bool;
                if (metaList4.nVisibleEntries == 0) {
                    flag = false;
                } else {
                    var n: Int;
                    n = 0;
                    var n2: Int;
                    n2 = 0;
                    var entriesLength: Int;
                    entriesLength = metaList4.entries.length;
                    while (n2 < entriesLength) {
                        n2++;
                        if (metaList4.entries[n].visible) {
                            break;
                        }
                        n++;
                    }
                    flag = metaList4.selIndex == n;
                }
                var isPressedDir: Bool;
                if (!flag) {
                    var isDownDir: Bool = this.controller.isDownDir(10);
                    isPressedDir = isDownDir && !this.cd.fastCheck.exists(54525952);
                } else {
                    isPressedDir = this.controller.isPressedDir(10);
                }
                if (isPressedDir) {
                    var isNaN: Bool;
                    isNaN = Math.isNaN(this.cpBaseX);
                    if (!isNaN) {
                        var cd2: Cooldown;
                        cd2 = this.cd;
                        for (item in cd2.cdList) {
                            if (item.k == 75497472) {
                                var cdList2: Array<CdInst>;
                                cdList2 = cast cd2.cdList;
                                cd2.cdList.remove(item);
                                item.frames = 0.0;
                                item.cb = null;
                                cd2.fastCheck.remove(item.k);
                                break;
                            }
                        }
                        var metaList2: MetaList;
                        metaList2 = this.metaList;
                        var listEntry: ListEntry;
                        if (metaList2.entries.length == 0) {
                            listEntry = null;
                        } else {
                            var entry: ListEntry;
                            if (metaList2.entries[metaList2.selIndex].visible == false) {
                                entry = null;
                            } else {
                                entry = metaList2.entries[metaList2.selIndex];
                            }
                            listEntry = entry;
                        }
                        listEntry.x = this.cpBaseX;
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
                var flag2: Bool;
                if (metaList5.nVisibleEntries == 0) {
                    flag2 = false;
                } else {
                    var n3: Int;
                    n3 = metaList5.entries.length - 1;
                    var n4: Int;
                    n4 = 0;
                    var entriesLength2: Int;
                    entriesLength2 = metaList5.entries.length;
                    while (n4 < entriesLength2) {
                        n4++;
                        if (metaList5.entries[n3].visible) {
                            break;
                        }
                        n3--;
                    }
                    flag2 = metaList5.selIndex == n3;
                }
                var isPressedDir2: Bool;
                if (!flag2) {
                    var isDownDir2: Bool = this.controller.isDownDir(12);
                    isPressedDir2 = isDownDir2 && !this.cd.fastCheck.exists(54525952);
                } else {
                    isPressedDir2 = this.controller.isPressedDir(12);
                }
                if (isPressedDir2) {
                    var isNaN2: Bool;
                    isNaN2 = Math.isNaN(this.cpBaseX);
                    if (!isNaN2) {
                        var cd5: Cooldown;
                        cd5 = this.cd;
                        for (item2 in cd5.cdList) {
                            if (item2.k == 75497472) {
                                var cdList3: Array<CdInst>;
                                cdList3 = cast cd5.cdList;
                                cd5.cdList.remove(item2);
                                item2.frames = 0.0;
                                item2.cb = null;
                                cd5.fastCheck.remove(item2.k);
                                break;
                            }
                        }
                        var metaList3: MetaList;
                        metaList3 = this.metaList;
                        var listEntry2: ListEntry;
                        if (metaList3.entries.length == 0) {
                            listEntry2 = null;
                        } else {
                            var entry2: ListEntry;
                            if (metaList3.entries[metaList3.selIndex].visible == false) {
                                entry2 = null;
                            } else {
                                entry2 = metaList3.entries[metaList3.selIndex];
                            }
                            listEntry2 = entry2;
                        }
                        listEntry2.x = this.cpBaseX;
                        this.cpBaseX = Math.NaN;
                    }
                    this.metaList.tryIncSel();
                    var cooldownOwner = this.cd;
                    var cooldownRate = this.cd;
                    cooldownOwner._setCd(54525952, (this.cd.fastCheck.exists(58720256) ? 0.06 : 0.2) * cooldownRate.baseFps, false, null);
                    this.cd._setCd(58720256, 0.3 * this.cd.baseFps, false, null);
                } else {
                    var isDownDir3: Bool = this.controller.isDownDir(10);
                    var flag3: Bool;
                    if (!isDownDir3) {
                        var isDownDir4: Bool = this.controller.isDownDir(12);
                        flag3 = !isDownDir4;
                    } else {
                        flag3 = false;
                    }
                    if (flag3) {
                        var cd8: Cooldown;
                        cd8 = this.cd;
                        for (item3 in cd8.cdList) {
                            if (item3.k == 58720256) {
                                var cdList4: Array<CdInst>;
                                cdList4 = cast cd8.cdList;
                                cd8.cdList.remove(item3);
                                item3.frames = 0.0;
                                item3.cb = null;
                                cd8.fastCheck.remove(item3.k);
                                break;
                            }
                        }
                    }
                }
                var isPressed2: Bool = this.controller.isPressed(14);
                var flag4: Bool;
                if (!isPressed2) {
                    var isDown: Bool = this.controller.isDown(14);
                    flag4 = isDown && this.cd.fastCheck.exists(67108864);
                } else {
                    flag4 = true;
                }
                if (flag4) {
                    this.onValidate();
                } else {
                    var metaList6: MetaList;
                    metaList6 = this.metaList;
                    var listEntry3: ListEntry;
                    if (metaList6.entries.length == 0) {
                        listEntry3 = null;
                    } else {
                        var entry3: ListEntry;
                        if (metaList6.entries[metaList6.selIndex].visible == false) {
                            entry3 = null;
                        } else {
                            entry3 = metaList6.entries[metaList6.selIndex];
                        }
                        listEntry3 = entry3;
                    }
                    if (!listEntry3.isPush) {
                        var cd9: Cooldown;
                        cd9 = this.cd;
                        for (item4 in cd9.cdList) {
                            if (item4.k == 67108864) {
                                var cdList5: Array<CdInst>;
                                cdList5 = cast cd9.cdList;
                                cd9.cdList.remove(item4);
                                item4.frames = 0.0;
                                item4.cb = null;
                                cd9.fastCheck.remove(item4.k);
                                break;
                            }
                        }
                        this.adds = 0;
                    }
                }
            }
            var controller11: tool.Controller.ControllerAccess = this.controller;
            var isPressed3: Bool = controller11.isPressed(21);
            if (isPressed3) {
                this.filterEntries = !this.filterEntries;
                this.metaList.filterEntries(this.filterEntries, null);
                var info: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
                info = { acts: [14], label: Lang.t.get("Valider", null), cond: null };
                var str: String;
                if (this.filterEntries) {
                    str = Lang.t.get("Afficher objets débloqués", null);
                } else {
                    str = Lang.t.get("Masquer objets débloqués", null);
                }
                var get2: String;
                get2 = Lang.t.get("Retour", null);
                var nativeArray: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
                nativeArray = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(3);
                nativeArray[0] = cast info;
                nativeArray[1] = cast { acts: [21], label: str, cond: (null : (Void -> Bool)) };
                nativeArray[2] = cast { acts: [16], label: get2, cond: (null : (Void -> Bool)) };
                super.createControlLabel(cast hl.types.ArrayObj.alloc(nativeArray));
                this.updateItemDesc();
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var flag: Bool;
        if (this.metaList != null) {
            var metaList2: MetaList = this.metaList;
            var listEntry: ListEntry;
            if (metaList2.entries.length == 0) {
                listEntry = null;
            } else {
                var entry: ListEntry;
                if (metaList2.entries[metaList2.selIndex].visible == false) {
                    entry = null;
                } else {
                    entry = metaList2.entries[metaList2.selIndex];
                }
                listEntry = entry;
            }
            flag = listEntry != null;
        } else {
            flag = false;
        }
        if (flag && this.cd.fastCheck.exists(75497472)) {
            var metaList3: MetaList = this.metaList;
            var listEntry2: ListEntry;
            if (metaList3.entries.length == 0) {
                listEntry2 = null;
            } else {
                var entry2: ListEntry;
                if (metaList3.entries[metaList3.selIndex].visible == false) {
                    entry2 = null;
                } else {
                    entry2 = metaList3.entries[metaList3.selIndex];
                }
                listEntry2 = entry2;
            }
            var x: Float = this.cpBaseX + Math.cos(this.ftime / 1.25) * 10.0;
            listEntry2.x = x;
        }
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
    public var selCursor: h2d.ScaleGrid;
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
        this.listFlow.set_verticalAlign(this.listFlow.set_horizontalAlign(h2d.Flow.FlowAlign.Middle));
        this.listFlow.set_overflow(true);
        this.isBatchProcessingDone = false;
        this.metaItems = null;
        this.batchIndex = 0;
        this.lastEntriesGroup = null;
        this.time = 0.0;
        this.headers = new Array();
        this.entries = new Array();
        this.selIndex = 0;
        this.selCursor = new h2d.ScaleGrid(Assets.ui.getTile("boxSelect"), 8, 8, this.listMask);
        this.emptyMessage = Assets.makeText(Lang.t.untranslated("{" + emptyStr + "@CO}"), null, true, this.listMask);
        this.ownerSprite = collectorNpc.getIdleAnimForPanel(this.listMask);
        var layoutKey: String = "cp_alphaCollector";
        var v02: Null<Float> = (cast Data.gui.byId.get(layoutKey) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + layoutKey;
        }
        this.ownerSprite.alpha = cast(v02, Float);
        var metaItems: Array<tool.ItemMetaManager.ItemProgress> = ([] : Array<tool.ItemMetaManager.ItemProgress>);
        for (itemProgres in pr.Game.ME.user.itemMeta.itemProgress) {
            if (baseFilter(itemProgres)) {
                metaItems.push(itemProgres);
            }
        }
        this.metaItems = metaItems;
        this.metaItems.sort(function(a: tool.ItemMetaManager.ItemProgress, b: tool.ItemMetaManager.ItemProgress): Int {
        var group2: Int = (cast Data.item.byId.get(a.itemId) : Rows.ItemRow2).group;
        if (group2 == 9 && (cast Data.item.byId.get(b.itemId) : Rows.ItemRow2).group != 9) {
            return -1;
        }
        var group3: Int = (cast Data.item.byId.get(a.itemId) : Rows.ItemRow2).group;
        if (group3 != 9 && (cast Data.item.byId.get(b.itemId) : Rows.ItemRow2).group == 9) {
            return 1;
        }
        return (cast Data.item.byId.get(a.itemId) : Rows.ItemRow2).group - (cast Data.item.byId.get(b.itemId) : Rows.ItemRow2).group;
    });
        this.listFlow.removeChildren();
        this.inter = new h2d.Interactive(super.get_innerWidth(), super.get_innerHeight(), this.listMask, null);
        this.inter.propagateEvents = true;
        this.inter.onWheel = function(e: hxd.Event) {
        var flag: Bool;

        var fn: ((Float) -> Void);
        if (CollectorPanel.ME.controller != null) {
            var controller: tool.Controller.ControllerAccess = CollectorPanel.ME.controller;
            flag = controller.manualLock || controller.parent.isLocked || controller.parent.exclusiveId != null && controller.parent.exclusiveId != controller.id || Sys.time() < controller.parent.suspendTimer;
        } else {
            flag = true;
        }
        if (flag) {
            return;
        }
        if (this.listFlow.get_outerHeight() > this.listMask.height) {
            var arg0SliderScroller2: HSprite = this.sliderScroller;
            var scrollY: Float = this.boxScroller.y + ({ var bs: UIBox = this.boxScroller; bs.hei + Std.int(bs.padV * bs.get_pixelScale()) * 2; }) * -(this.listFlow.y / (this.listFlow.get_outerHeight() - this.listMask.height));
            arg0SliderScroller2.y = scrollY;
            if (e.wheelDelta > 0.0) {
                var arg0ListFlow: h2d.Flow = this.listFlow;
                var y: Float = arg0ListFlow.y - Std.int(Main.ME.pixelScale * 20.0);
                arg0ListFlow.y = y;
            } else {
                if (e.wheelDelta < 1.0) {
                    var arg0ListFlow2: h2d.Flow = this.listFlow;
                    var y2: Float = arg0ListFlow2.y + Std.int(Main.ME.pixelScale * 20.0);
                    arg0ListFlow2.y = y2;
                }
            }
            if (this.listFlow.y > 0.0) {
                var arg0ListFlow3: h2d.Flow = this.listFlow;
                arg0ListFlow3.y = 0.0;
            }
            if (this.listFlow.y < -this.listFlow.get_outerHeight() + this.listMask.height) {
                var arg0ListFlow4: h2d.Flow = this.listFlow;
                var minY: Float = -this.listFlow.get_outerHeight() + this.listMask.height;
                arg0ListFlow4.y = minY;
            }

            var _tween: Tween = Tweenie.inlineL357(CollectorPanel.ME.tw, function(): Dynamic { return this.sliderScroller.y; }, function(_setV: Dynamic) {
        var arg0SliderScroller: HSprite = this.sliderScroller;
        arg0SliderScroller.y = cast(_setV, Float);
        }, null, this.boxScroller.y + ({ var bs: UIBox = this.boxScroller; bs.hei + Std.int(bs.padV * bs.get_pixelScale()) * 2; }) * -(this.listFlow.y / (this.listFlow.get_outerHeight() - this.listMask.height)), 200.0);
        }
    };
        this.boxScroller = UIBox.drawBoxMain(0.0, 0.0, 0, 0, 856613, null);
        this.listMask.addChild(this.boxScroller);
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 0.5;
        var zzSmooth: Null<Bool> = null;
        var listMask: h2d.Object = this.listMask;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        var hSprite: HSprite = new HSprite(Assets.ui, "sliderButtonOff", 0);
        if (listMask != null) {
            listMask.addChild(hSprite);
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
        var entry: ListEntry;
        var entry2: ListEntry;
        var entry3: ListEntry;
        var entry4: ListEntry;
        var entry5: ListEntry;
        var entry6: ListEntry;
        var entry7: ListEntry;
        var entry8: ListEntry;
        var entry9: ListEntry;
        var entry10: ListEntry;
        var entry11: ListEntry;
        var prevIndex: Int = this.selIndex;
        this.selIndex = index;
        var entry12: ListEntry;
        if (this.entries.length == 0) {
            entry12 = null;
        } else {
            entry = (this.entries[this.selIndex].visible == false ? null : this.entries[this.selIndex]);
            entry12 = entry;
        }
        if (entry12 == null || CollectorPanel.ME == null) {
            return;
        }
        if (prevIndex != this.selIndex) {
            Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5);
        }
        var entry13: ListEntry;
        if (this.entries.length == 0) {
            entry13 = null;
        } else {
            entry2 = (this.entries[this.selIndex].visible == false ? null : this.entries[this.selIndex]);
            entry13 = entry2;
        }
        entry13.data.isNew = false;
        var entry14: ListEntry;
        if (this.entries.length == 0) {
            entry14 = null;
        } else {
            entry3 = (this.entries[this.selIndex].visible == false ? null : this.entries[this.selIndex]);
            entry14 = entry3;
        }
        entry14.newTag.set_visible(false);
        var newY: Float = this.listFlow.y;
        var entry15: ListEntry;
        if (this.entries.length == 0) {
            entry15 = null;
        } else {
            entry4 = (this.entries[this.selIndex].visible == false ? null : this.entries[this.selIndex]);
            entry15 = entry4;
        }
        var ptY: Float = this.listFlow.globalToLocal(entry15.localToGlobal(null)).y;
        var entry16: ListEntry;
        if (this.entries.length == 0) {
            entry16 = null;
        } else {
            entry5 = (this.entries[this.selIndex].visible == false ? null : this.entries[this.selIndex]);
            entry16 = entry5;
        }
        var tile: h2d.Tile = (CollectorPanel.ME.canInvest(entry16.data) ? Assets.ui.getTile("boxSelect") : Assets.ui.getTile("boxSelectRed"));
        this.selCursor.tile = tile;
        CollectorPanel.ME.updateItemDesc();
        var selCursor3: h2d.ScaleGrid = this.selCursor;
        var entry17: ListEntry;
        if (this.entries.length == 0) {
            entry17 = null;
        } else {
            entry6 = (this.entries[this.selIndex].visible == false ? null : this.entries[this.selIndex]);
            entry17 = entry6;
        }
        selCursor3.set_width(Std.int((entry17.get_wid() + 6.0 * Main.ME.pixelScale) / Main.ME.pixelScale));
        var selCursor2: h2d.ScaleGrid = this.selCursor;
        var entry18: ListEntry;
        if (this.entries.length == 0) {
            entry18 = null;
        } else {
            entry7 = (this.entries[this.selIndex].visible == false ? null : this.entries[this.selIndex]);
            entry18 = entry7;
        }
        selCursor2.set_height(Std.int((entry18.get_hei() + 6.0 * Main.ME.pixelScale) / Main.ME.pixelScale));
        var _tween: Tween;
        if (scroll) {
            var entry19: ListEntry;
            if (this.entries.length == 0) {
                entry19 = null;
            } else {
                entry8 = (this.entries[this.selIndex].visible == false ? null : this.entries[this.selIndex]);
                entry19 = entry8;
            }
            var value: Float = newY + ptY + entry19.get_hei();
            if (this.listMask.height * 0.75 < value && -(this.listFlow.get_outerHeight() - this.listMask.height) < newY) {
                var entry20: ListEntry;
                if (this.entries.length == 0) {
                    entry20 = null;
                } else {
                    entry9 = (this.entries[this.selIndex].visible == false ? null : this.entries[this.selIndex]);
                    entry20 = entry9;
                }
                newY = -(ptY + entry20.get_hei() - this.listMask.height * 0.75);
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
                var listFlow: h2d.Flow;
                listFlow = this.listFlow;
                listFlow.y = newY;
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
        arg0ListFlow.y = cast(_setV, Float);
    }, null, newY, TType.TEaseOut, cast(v02, Float) * 1000.0);
            }
        } else {
            var entry21: ListEntry;
            if (this.entries.length == 0) {
                entry21 = null;
            } else {
                entry10 = (this.entries[this.selIndex].visible == false ? null : this.entries[this.selIndex]);
                entry21 = entry10;
            }
            var value2: Float = newY + ptY + entry21.get_hei();
            if (this.listMask.height < value2 && -(this.listFlow.get_outerHeight() - this.listMask.height) < newY) {
                var entry22: ListEntry;
                if (this.entries.length == 0) {
                    entry22 = null;
                } else {
                    entry11 = (this.entries[this.selIndex].visible == false ? null : this.entries[this.selIndex]);
                    entry22 = entry11;
                }
                newY = -(ptY + entry22.get_hei() - this.listMask.height);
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
        arg0ListFlow.y = cast(_setV, Float);
    }, null, newY, TType.TEaseOut, cast(v04, Float) * 1000.0);
                }
            }
        }
        var tw5: Tweenie = CollectorPanel.ME.tw;
        var boxScrollerY: Float = this.boxScroller.y;
        var boxScroller: UIBox = this.boxScroller;
        var hei: Int = boxScroller.hei;
        var value3: Float = boxScroller.padV * boxScroller.get_pixelScale();

        _tween = Tweenie.inlineL357(tw5, function(): Dynamic { return this.sliderScroller.y; }, function(_setV: Dynamic) {
        var arg0SliderScroller: HSprite = this.sliderScroller;
        arg0SliderScroller.y = cast(_setV, Float);
    }, null, boxScrollerY + (hei + Std.int(value3) * 2) * -(newY / (this.listFlow.get_outerHeight() - this.listMask.height)), 200.0);
        if (callback != null) {
            callback();
        }
    }

    public function onResize(): Void {
        inline function setPos(o: UIBox, x: Float, y: Float): Void {
            o.x = x;
            o.y = y;
        }
        inline function setSliderPos(o: HSprite, x: Float, y: Float): Void {
            o.x = x;
            o.y = y;
        }
        inline function setY(o: Text, v: Float): Void {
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
        sliderScroller2.scaleX = pixelScale2;
        sliderScroller2.scaleY = pixelScale2;
        var sliderScroller3: HSprite = this.sliderScroller;
        var boxScrollerX: Float = this.boxScroller.x;
        var boxScroller4: UIBox = this.boxScroller;
        var value: Float = boxScrollerX + (boxScroller4.wid + Std.int(boxScroller4.padH * boxScroller4.get_pixelScale()) * 2 >> 1);
        var boxScrollerY: Float = this.boxScroller.y;
        var boxScroller5: UIBox = this.boxScroller;
        var value2: Float = boxScroller5.hei + Std.int(boxScroller5.padV * boxScroller5.get_pixelScale()) * 2;
                setSliderPos(sliderScroller3, value, boxScrollerY + value2 * -(this.listFlow.y / (this.listFlow.get_outerHeight() - this.listMask.height)));
        this.boxScroller.set_visible(this.sliderScroller.set_visible(this.listFlow.get_outerHeight() > this.listMask.height));
        var listFlow: h2d.Flow = this.listFlow;
        var outerHeight: Int = this.listFlow.get_outerHeight();
        var x2: Float;
        if (this.listMask.height < outerHeight) {
            var boxScroller6: UIBox = this.boxScroller;
            x2 = boxScroller6.wid + Std.int(boxScroller6.padH * boxScroller6.get_pixelScale()) * 2 + this.boxScroller.x + Std.int(Main.ME.pixelScale * 10.0);
        } else {
            x2 = 0.0;
        }
        listFlow.x = x2;
        this.listFlow.set_minWidth(this.listFlow.set_maxWidth(Std.int(super.get_innerWidth() - this.listFlow.x)));
        for (e in this.headers) {
            e.onResize();
        }
        for (e1 in this.entries) {
            e1.onResize();
        }
        this.listFlow.reflow();
        var ownerSprite2: HSprite = this.ownerSprite;
        var scaleX: Float = Main.ME.pixelScale * 2.0;
        ownerSprite2.scaleX = scaleX;
        ownerSprite2.scaleY = scaleX;
        var ownerSprite3: HSprite = this.ownerSprite;
        var panelPixelOffset: Float = this.collectorNpc.getPanelPixelOffset();
        var n: Int = -Std.int(Main.ME.pixelScale * panelPixelOffset);
        var ownerSpriteScaleX: Float = this.ownerSprite.scaleX;
        var ownerSprite4: HSprite = this.ownerSprite;
        var iPoint: h2d.col.IPoint;
        if (!ownerSprite4.destroyed && ownerSprite4.lib != null && ownerSprite4.groupName != null && ownerSprite4.frameData != null) {
            var frameData2: FrameData = ownerSprite4.frameData;
            ownerSprite4.rawTile.setPosition(frameData2.x, frameData2.y);
            ownerSprite4.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            iPoint = new h2d.col.IPoint();
            var checkedPivot = ownerSprite4.pivot;
            if (!checkedPivot.isUndefined && !checkedPivot.usingFactor) {
                iPoint.x = -Std.int(ownerSprite4.pivot.coordX + realX2);
                iPoint.y = -Std.int(ownerSprite4.pivot.coordY + realY2);
            } else {
                var checkedPivot2 = ownerSprite4.pivot;
                if (!checkedPivot2.isUndefined && checkedPivot2.usingFactor) {
                    iPoint.x = -Std.int(realWid2 * ownerSprite4.pivot.centerFactorX + realX2);
                    iPoint.y = -Std.int(realHei2 * ownerSprite4.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = ownerSprite4.rawTile.width;
            var rawTileHeight: Float = ownerSprite4.rawTile.height;
            iPoint = new h2d.col.IPoint();
            var checkedPivot3 = ownerSprite4.pivot;
            if (!checkedPivot3.isUndefined && !checkedPivot3.usingFactor) {
                iPoint.x = -Std.int(ownerSprite4.pivot.coordX);
                iPoint.y = -Std.int(ownerSprite4.pivot.coordY);
            } else {
                var checkedPivot4 = ownerSprite4.pivot;
                if (!checkedPivot4.isUndefined && checkedPivot4.usingFactor) {
                    iPoint.x = -Std.int(rawTileWidth * ownerSprite4.pivot.centerFactorX);
                    iPoint.y = -Std.int(rawTileHeight * ownerSprite4.pivot.centerFactorY);
                }
            }
        }
        ownerSprite4.rawTile.dx = iPoint.x;
        ownerSprite4.rawTile.dy = iPoint.y;
        ownerSprite3.x = n - ownerSpriteScaleX * ownerSprite4.rawTile.width * 0.5;
        var ownerSprite5: HSprite = this.ownerSprite;
        ownerSprite5.y = this.listMask.height >> 1;
        var emptyMessage2: Text = this.emptyMessage;
        var ownerSpriteX: Float = this.ownerSprite.x;
        var ownerSprite6: HSprite = this.ownerSprite;
        var iPoint2: h2d.col.IPoint;
        if (!ownerSprite6.destroyed && ownerSprite6.lib != null && ownerSprite6.groupName != null && ownerSprite6.frameData != null) {
            var frameData3: FrameData = ownerSprite6.frameData;
            ownerSprite6.rawTile.setPosition(frameData3.x, frameData3.y);
            ownerSprite6.rawTile.setSize(frameData3.wid, frameData3.hei);
            var realX3: Float = frameData3.realX;
            var realY3: Float = frameData3.realY;
            var realWid3: Float = frameData3.realWid;
            var realHei3: Float = frameData3.realHei;
            iPoint2 = new h2d.col.IPoint();
            var checkedPivot5 = ownerSprite6.pivot;
            if (!checkedPivot5.isUndefined && !checkedPivot5.usingFactor) {
                iPoint2.x = -Std.int(ownerSprite6.pivot.coordX + realX3);
                iPoint2.y = -Std.int(ownerSprite6.pivot.coordY + realY3);
            } else {
                var checkedPivot6 = ownerSprite6.pivot;
                if (!checkedPivot6.isUndefined && checkedPivot6.usingFactor) {
                    iPoint2.x = -Std.int(realWid3 * ownerSprite6.pivot.centerFactorX + realX3);
                    iPoint2.y = -Std.int(realHei3 * ownerSprite6.pivot.centerFactorY + realY3);
                }
            }
        } else {
            var rawTileWidth2: Float = ownerSprite6.rawTile.width;
            var rawTileHeight2: Float = ownerSprite6.rawTile.height;
            iPoint2 = new h2d.col.IPoint();
            var checkedPivot7 = ownerSprite6.pivot;
            if (!checkedPivot7.isUndefined && !checkedPivot7.usingFactor) {
                iPoint2.x = -Std.int(ownerSprite6.pivot.coordX);
                iPoint2.y = -Std.int(ownerSprite6.pivot.coordY);
            } else {
                var checkedPivot8 = ownerSprite6.pivot;
                if (!checkedPivot8.isUndefined && checkedPivot8.usingFactor) {
                    iPoint2.x = -Std.int(rawTileWidth2 * ownerSprite6.pivot.centerFactorX);
                    iPoint2.y = -Std.int(rawTileHeight2 * ownerSprite6.pivot.centerFactorY);
                }
            }
        }
        ownerSprite6.rawTile.dx = iPoint2.x;
        ownerSprite6.rawTile.dy = iPoint2.y;
        var x3: Float = ownerSpriteX + ownerSprite6.rawTile.width * this.ownerSprite.scaleX + Std.int(Main.ME.pixelScale * 10.0);
        emptyMessage2.x = x3;
        var emptyMessage3: Text = this.emptyMessage;
        var emptyWidth: Float;
        emptyWidth = this.listMask.width - this.emptyMessage.x;
        emptyMessage3.maxWidthWanted = emptyWidth;
        emptyMessage3.onResize();
        setY(this.emptyMessage, this.listMask.height - ({ var text: Text = this.emptyMessage; Std.int(text.get_textHeight() * text.scaleY); }) >> 1);
        if (this.nVisibleEntries != 0) {
            var itemTpl: ListEntry = this.entries[0];
            var selCursor: h2d.ScaleGrid = this.selCursor;
            var pixelScale3: Float = Main.ME.pixelScale;
            selCursor.scaleX = pixelScale3;
            selCursor.scaleY = pixelScale3;
            this.selCursor.set_width(Std.int((itemTpl.get_wid() + 6.0 * Main.ME.pixelScale) / Main.ME.pixelScale));
            this.selCursor.set_height(Std.int((itemTpl.get_hei() + 6.0 * Main.ME.pixelScale) / Main.ME.pixelScale));
        }
        this.inter.width = super.get_innerWidth();
        this.inter.height = super.get_innerHeight();
        var flag: Bool;
        if (CollectorPanel.ME != null && CollectorPanel.ME.controller != null) {
            var controller: tool.Controller.ControllerAccess = CollectorPanel.ME.controller;
            flag = controller.manualLock || controller.parent.isLocked || controller.parent.exclusiveId != null && controller.parent.exclusiveId != controller.id || Sys.time() < controller.parent.suspendTimer;
        } else {
            flag = true;
        }
        var alpha: Float;
        if (flag) {
            alpha = 0.0;
        } else {
            var value3: Float = this.time * 6.0;
            var layoutKey: String = "co_blinkCursorSpeed";
            var v02: Null<Float> = (cast Data.gui.byId.get(layoutKey) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v02 == null) {
                throw "Castle - GUI : there is no float value for " + layoutKey;
            }
            alpha = 0.8 + 0.2 * Math.cos(value3 * cast(v02, Float));
        }
        this.selCursor.alpha = alpha;
        super.reflow();
        var listEntry: ListEntry;
        if (this.entries.length == 0) {
            listEntry = null;
        } else {
            var entry: ListEntry;
            if (this.entries[this.selIndex].visible == false) {
                entry = null;
            } else {
                entry = this.entries[this.selIndex];
            }
            listEntry = entry;
        }
        var visible: Bool;
        if (listEntry != null) {
            var listEntry2: ListEntry;
            if (this.entries.length == 0) {
                listEntry2 = null;
            } else {
                var entry2: ListEntry;
                if (this.entries[this.selIndex].visible == false) {
                    entry2 = null;
                } else {
                    entry2 = this.entries[this.selIndex];
                }
                listEntry2 = entry2;
            }
            visible = listEntry2.visible;
        } else {
            visible = false;
        }
        if (visible) {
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
            group = (cast Data.item.byId.get(this.metaItems[i].itemId) : Rows.ItemRow2).group;
            if (group != this.lastEntriesGroup) {
                lastHeader = new ListHeader((cast Data.item.byId.get(this.metaItems[i].itemId) : Rows.ItemRow2).group, this.listFlow);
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
        var selCursor2: h2d.ScaleGrid = this.selCursor;
        var x: Float = this.listFlow.x + entry.x - Std.int(3.0 * Main.ME.pixelScale);
        selCursor2.x = x;
        var selCursor3: h2d.ScaleGrid = this.selCursor;
        var y: Float = this.listFlow.y + entry.y - Std.int(3.0 * Main.ME.pixelScale);
        selCursor3.y = y;
        this.time += ctx.elapsedTime;
        var selCursor4: h2d.ScaleGrid = this.selCursor;
        var alpha: Float = selCursor4.alpha;
        var flag: Bool;
        if (CollectorPanel.ME != null && CollectorPanel.ME.controller != null) {
            var controller: tool.Controller.ControllerAccess = CollectorPanel.ME.controller;
            flag = controller.manualLock || controller.parent.isLocked || controller.parent.exclusiveId != null && controller.parent.exclusiveId != controller.id || Sys.time() < controller.parent.suspendTimer;
        } else {
            flag = true;
        }
        var value: Float;
        if (flag) {
            value = 0.0;
        } else {
            var value2: Float = this.time * 6.0;
            var v02: Null<Float> = (cast Data.gui.byId.get("co_blinkCursorSpeed") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v02 == null) {
                throw "Castle - GUI : there is no float value for " + "co_blinkCursorSpeed";
            }
            value = 0.6 + 0.4 * Math.cos(value2 * cast(v02, Float));
        }
        var value3: Float = (value - this.selCursor.alpha) * 0.1;
        selCursor4.alpha = alpha + value3;
    }
}

@:native("ui._CollectorPanel.ListItem")
class ListItem extends h2d.Object {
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
    public var right: h2d.Object;
    public var stateBar: Bar;
    public var content: h2d.Object;
    public var inter: h2d.Interactive;
    public var isPush: Bool;

    public function new(data: tool.ItemMetaManager.ItemProgress, header: ListHeader, flow: h2d.Flow) {
        var enumParam: String;
        this.isPush = false;
        super(flow);
        this.flow = flow;
        this.data = data;
        this.header = header;
        var item: tool.InventItem = tool.InventItem.fromItem(data.itemId, null);
        this.bg = UIBox.drawBoxMain(0.0, 0.0, 0, 0, 0, null);
        this.bg.alpha = 0.2;
        super.addChild(this.bg);
        this.content = new h2d.Object(this);
        if (item._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var itemKind: tool.InventItemKind = item.kind;
            switch (itemKind) {
                case Weapon(enumParam86):
                    enumParam = enumParam86;
                case Active(enumParam87):
                    enumParam = enumParam87;
                case Talisman(enumParam88):
                    enumParam = enumParam88;
                case BagItem(enumParam89):
                    enumParam = enumParam89;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam90):
                    enumParam = enumParam90;
                case PreciousLoot(enumParam91):
                    enumParam = enumParam91;
                case Meta(enumParam92):
                    enumParam = enumParam92;
                case Perk(enumParam93):
                    enumParam = enumParam93;
                case Skin(enumParam94):
                    enumParam = enumParam94;
                case Head(enumParam95):
                    enumParam = enumParam95;
                case Aspect(enumParam96):
                    enumParam = enumParam96;
                case BossRushStatueUnlock(enumParam97):
                    enumParam = enumParam97;
            }
            item._itemData = dataItem.byId.get(enumParam);
        }
        this.title = Assets.makeText(ItemTools.getBlueprintLocalizedName((cast item._itemData)), null, true, this.content);
        this.icon = new Skill(null, this.content, false);
        this.icon.disableAmmo = true;
        this.icon.useItem(item);
        this.newTag = new h2d.Bitmap(Assets.gameElements.getTile("new", 0, 0.0, 0.0, null), this.content);
        this.alt = false;
        this.time = 0.0;
        this.right = new h2d.Object(this.content);
        this.stateBar = new Bar(null, this.right);
        this.inter = new h2d.Interactive(this.get_wid(), this.get_hei(), this, null);
        this.inter.onMove = function(e: hxd.Event) {
        var flag: Bool;
        var enumParam2: ListEntry;
        var enumParam: ListEntry;
        var flag2: Bool;
        if (CollectorPanel.ME != null && CollectorPanel.ME.controller != null) {
            var controller: tool.Controller.ControllerAccess = CollectorPanel.ME.controller;
            flag = controller.manualLock || controller.parent.isLocked || controller.parent.exclusiveId != null && controller.parent.exclusiveId != controller.id || Sys.time() < controller.parent.suspendTimer;
        } else {
            flag = true;
        }
        if (!flag) {
            var metaList: MetaList = CollectorPanel.ME.metaList;
            if (metaList.entries.length == 0) {
                enumParam2 = null;
            } else {
                if (metaList.entries[metaList.selIndex].visible == false) {
                    enumParam = null;
                } else {
                    enumParam = metaList.entries[metaList.selIndex];
                }
                enumParam2 = enumParam;
            }
            flag2 = this == enumParam2;
        } else {
            flag2 = true;
        }
        if (flag2) {
            return;
        }
        CollectorPanel.ME.metaList.select(CollectorPanel.ME.metaList.entries.indexOf(this, null), false, false, null);
    };
        this.inter.onPush = function(e: hxd.Event) {
        var flag3: Bool;
        if (CollectorPanel.ME.controller != null) {
            var controller: tool.Controller.ControllerAccess = CollectorPanel.ME.controller;
            flag3 = controller.manualLock || controller.parent.isLocked || controller.parent.exclusiveId != null && controller.parent.exclusiveId != controller.id || Sys.time() < controller.parent.suspendTimer;
        } else {
            flag3 = true;
        }
        if (flag3) {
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
        var icon: Skill = this.icon;
        var iconbgSize: Int = Skill.ICONBG_SIZE;
        var n: Int = (icon.mainBg == null ? 0 : 12);
        return Std.int(icon.get_pixelScale() * (iconbgSize + n)) + Std.int(Std.int(Main.ME.pixelScale) * 6.0);
    }

    public override function onResize(): Void {
        super.onResize();
        this.icon.onResize();
        var icon2: Skill = this.icon;
        var x: Float = Std.int(Std.int(Main.ME.pixelScale) * 3.0);
        var y: Int = Std.int(Std.int(Main.ME.pixelScale) * 3.0);
        icon2.x = x;
        icon2.y = y;
        var rightWid: Int = Math.ceil(this.get_wid() * 0.22);
        if (this.stateBar != null) {
            var nhei: Int = Math.ceil(this.get_hei() * 0.5);
            var stateBar2: Bar = this.stateBar;
            var rightWid2: Int = untyped $int(rightWid);
            var nhei2: Int = untyped $int(nhei);
            stateBar2.padX = Std.int(stateBar2.get_pixelScale() * 3.0);
            stateBar2.padY = Std.int(stateBar2.get_pixelScale() * 3.0);
            stateBar2.setInnerSize(rightWid2 - stateBar2.padX * 2, nhei2 - stateBar2.padY * 2);
            var stateBar3: Bar = this.stateBar;
            var n: Int = this.get_wid() - rightWid;
            var n2: Int = Std.int(Std.int(Main.ME.pixelScale) * 10.0);
            var y2: Int = this.get_hei() - nhei >> 1;
            stateBar3.x = n - n2;
            stateBar3.y = y2;
        }
        var iconX: Float = this.icon.x;
        var icon3: Skill = this.icon;
        var iconbgSize: Int = Skill.ICONBG_SIZE;
        var n3: Int = (icon3.mainBg == null ? 0 : 2);
        var textPosX: Float = iconX + Std.int(icon3.get_pixelScale() * (iconbgSize + n3)) + Std.int(Std.int(Main.ME.pixelScale) * 8.0);
        var title2: Text = this.title;
        title2.maxWidthWanted = this.get_wid() - rightWid - Std.int(Std.int(Main.ME.pixelScale) * 20.0) - textPosX;
        title2.onResize();
        this.title.onResize();
        var title3: Text = this.title;
        var n4: Int = this.get_hei() - Math.ceil(this.title.get_textHeight() * this.title.scaleY);
        title3.x = textPosX;
        title3.y = n4 >> 1;
        this.inter.width = this.get_wid();
        this.inter.height = this.get_hei();
        var newTag2: h2d.Bitmap = this.newTag;
        var pixelScale2: Float = Std.int(Main.ME.pixelScale);
        newTag2.scaleX = pixelScale2;
        newTag2.scaleY = pixelScale2;
        var newTag3: h2d.Bitmap = this.newTag;
        var pixelScale3: Float = Std.int(Main.ME.pixelScale);
        var pixelScale4: Int = Std.int(Main.ME.pixelScale);
        newTag3.x = pixelScale3;
        newTag3.y = pixelScale4;
        this.bg.onResize(this.get_wid(), this.get_hei());
    }

    public override function sync(ctx: h2d.RenderContext): Void {
        super.sync(ctx);
        this.time += ctx.elapsedTime;
        var value: Float = 0.4 * Math.cos(this.time * 15.0);
        this.newTag.alpha = 0.6 + value;
        var flag: Bool;
        if (this.isPush && CollectorPanel.ME.controller != null) {
            var controller: tool.Controller.ControllerAccess = CollectorPanel.ME.controller;
            flag = !(controller.manualLock || controller.parent.isLocked || controller.parent.exclusiveId != null && controller.parent.exclusiveId != controller.id || Sys.time() < controller.parent.suspendTimer);
        } else {
            flag = false;
        }
        if (flag) {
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
        var text: Text = this.text;
        var x: Float = Math.ceil(2 * Std.int(Main.ME.pixelScale));
        var hei: Int = super.get_hei();
        hei -= Math.ceil(this.text.get_textHeight() * this.text.scaleY);
        hei = hei >> 1;
        text.x = x;
        text.y = hei;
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
        super.set_horizontalAlign(h2d.Flow.FlowAlign.Middle);
        super.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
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
        var icon: h2d.Bitmap = this.icon;
        var pixelScale: Float = Std.int(Main.ME.pixelScale);
        icon.scaleX = pixelScale;
        icon.scaleY = pixelScale;
        this.text.onResize();
        super.reflow();
    }
}

@:native("ui._CollectorPanel.ItemDesc")
class ItemDesc extends h2d.Object {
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
