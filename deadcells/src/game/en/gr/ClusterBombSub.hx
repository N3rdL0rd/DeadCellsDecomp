// This file has been completely decompiled.
package en.gr;

import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import tool.Cooldown.Weapon;
import en.Active;
class ClusterBombSub extends en.gr.GrenadeSkill {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.gr.ClusterBombSub);
    public static var __eclids: Array<Int> = [52826, 27854, 27931, 38538];

    public function new(h: en.Hero, i: tool.InventItem, t: Float) {
        var cdInst: tool.Cooldown.CdInst;
        super(h, i);
        this.triggerOnTouchOpponent = false;
        this.triggerOnGround = false;
        this.isMinorGrenade = true;
        var cd2: tool.Cooldown = this.cd;
        var var26: Float = Math.ffloor(t * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(369098752);
        if (get2 == null || !(var26 < get2.frames) || !false) {
            if (var26 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var26;
                } else {
                    cdInst = new tool.Cooldown.CdInst(369098752, var26);
                    cd2.fastCheck.set(369098752, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
    }

    public override function init(): Void {
        super.init();
        this.explodeSound = (cast hxd.Res.get_loader().loadCache("sfx/active/active_grenade_explo.wav", hxd.res.Sound) : hxd.res.Sound);
    }

    public override function initGfx(): Void {
        var pivot2: SpritePivot;
        var var16: LibGroup;
        var var50: LibGroup;
        var var21: FrameData;
        super.initGfx();
        var spr2: HSprite = this.spr;
        if (null != null) {
            if (null.pages == null || null.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (spr2.allocated && spr2.lib != null) {
                spr2.lib.removeChild(spr2);
            }
            spr2.lib = null;
            if (spr2.allocated) {
                spr2.lib.addChild(spr2);
            }
            if (spr2.pivot.isUndefined) {
                pivot2 = spr2.pivot;
                pivot2.centerFactorX = spr2.lib.defaultCenterX;
                pivot2.centerFactorY = spr2.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        if (spr2.groupName != "alchemyGrenade") {
            spr2.groupName = "alchemyGrenade";
        }
        if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
            var lib3: SpriteLib = spr2.lib;
            var groupName2: String = spr2.groupName;
            if (groupName2 == null) {
                var16 = lib3.currentGroup;
            } else {
                var16 = lib3.groups.get(groupName2);
            }
            spr2.group = var16;
            var lib2: SpriteLib = spr2.lib;
            var groupName3: String = spr2.groupName;
            if (groupName3 == null) {
                var50 = lib2.currentGroup;
            } else {
                var50 = lib2.groups.get(groupName3);
            }
            if (var50 == null) {
                var21 = null;
            } else {
                var21 = var50.frames[0];
            }
            spr2.frameData = var21;
            if (spr2.frameData == null) {
                throw 'Unknown frame: ${spr2.groupName}(${0})';
            }
            if (spr2.rawTile == null) {
                spr2.rawTile = spr2.lib.pages[spr2.frameData.page].clone();
            } else {
                spr2.rawTile.setTexture(spr2.lib.pages[spr2.frameData.page].innerTex);
            }
            if (spr2.lastPage != spr2.frameData.page && spr2.onPageChange != null) {
                spr2.onPageChange();
            }
            spr2.lastPage = spr2.frameData.page;
            spr2.setFrame(0);
        } else {
            spr2.setEmptyTexture();
        }
    }

    public override function getCLID(): Int {
        return en.gr.ClusterBombSub.__clid;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.gr.ClusterBombSub.__eclids;
    }

    public dynamic function onExplode(): Void {
    }

    public override dynamic function onTrigger(): Void {
        var var15: String = "";
        var var97: Null<Float>;
        var item5: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var136: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var commonProps2: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; };
        var explosionRange2: Null<Float>;
        var explosionRange3: Float;
        var var149: Null<Float>;
        var ratio: Float;
        var item6: tool.InventItem;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var var176: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var propsPower2: Dynamic;
        var var179: Float;
        var typeof2: Type.ValueType;
        var var291: String;
        var var47: Array<Float>;
        var var195: Float;
        var var50: Float;
        var var205: Float;
        var var217: Float;
        var var230: Float;
        var var248: Float;
        var var264: Float;
        var var272: Float;
        var atk: tool.atk.AttackData;
        var item4: tool.InventItem;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var var322: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var props2: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var bonus2: Null<Float>;
        var var328: Int;
        var var382: Null<Float>;
        var var415: Float;
        var var544: String;
        var var427: Array<Float>;
        var var440: Float;
        var var449: Float;
        var var454: Float;
        var var467: Float;
        var var483: Float;
        var var501: Float;
        var var517: Float;
        var var525: Float;
        var var562: Bool;
        var var595: Float;
        var var597: Float;
        var var607: Float;
        var var620: Float;
        var var626: Float;
        var var628: Bool;
        var var691: Null<Float>;
        var var755: Null<Float>;
        var th: tool.TargetHelper = this._team.get_targetHelper().init(this);
        th.filterUntargetables();
        th.filterBySight(null, false, null);
        var item3: tool.InventItem = this.item;
        if (item3._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item3.kind;
            switch (kind2) {
                case Weapon(enumParam776):
                    var15 = enumParam776;
                case Active(enumParam777):
                    var15 = enumParam777;
                case Talisman(enumParam778):
                    var15 = enumParam778;
                case BagItem(enumParam779):
                    var15 = enumParam779;
                case __D_Passive:
                    var15 = null;
                case Consumable(enumParam780):
                    var15 = enumParam780;
                case PreciousLoot(enumParam781):
                    var15 = enumParam781;
                case Meta(enumParam782):
                    var15 = enumParam782;
                case Perk(enumParam783):
                    var15 = enumParam783;
                case Skin(enumParam784):
                    var15 = enumParam784;
                case Head(enumParam785):
                    var15 = enumParam785;
                case Aspect(enumParam786):
                    var15 = enumParam786;
                case BossRushStatueUnlock(enumParam787):
                    var15 = enumParam787;
            }
            item3._itemData = dataItem.byId.get(var15);
        }
        var commonPropsExplosionRange: Float = cast(item3._itemData.commonProps.explosionRange, Float);
        if (this.item.hasAffix("BiggerExplosion")) {
            var97 = (cast Data.affix.byId.get("BiggerExplosion") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.prct;
        } else {
            var97 = cast 1;
        }
        th.filterByGrenadeDistance(commonPropsExplosionRange * cast(var97, Float), null);
        var var25: Array<Entity> = ([] : Array<Entity>);
        for (var32 in th.currents) {
            if (!var32.out) {
                var25.push(var32.e);
            }
        }
        var targets: Array<Entity> = var25;
        for (e in targets) {
            item5 = this.item;
            if (item5._itemData == null) {
                dataItem2 = Data.item;
                kind3 = item5.kind;
                switch (kind3) {
                    case Weapon(enumParam788):
                        var15 = enumParam788;
                    case Active(enumParam789):
                        var15 = enumParam789;
                    case Talisman(enumParam790):
                        var15 = enumParam790;
                    case BagItem(enumParam791):
                        var15 = enumParam791;
                    case __D_Passive:
                        var15 = null;
                    case Consumable(enumParam792):
                        var15 = enumParam792;
                    case PreciousLoot(enumParam793):
                        var15 = enumParam793;
                    case Meta(enumParam794):
                        var15 = enumParam794;
                    case Perk(enumParam795):
                        var15 = enumParam795;
                    case Skin(enumParam796):
                        var15 = enumParam796;
                    case Head(enumParam797):
                        var15 = enumParam797;
                    case Aspect(enumParam798):
                        var15 = enumParam798;
                    case BossRushStatueUnlock(enumParam799):
                        var15 = enumParam799;
                }
                item5._itemData = dataItem2.byId.get(var15);
            }
            var136 = item5._itemData;
            commonProps2 = item5._itemData.commonProps;
            explosionRange2 = commonProps2.explosionRange;
            explosionRange3 = cast(commonProps2.explosionRange, Float);
            if (this.item.hasAffix("BiggerExplosion")) {
                var149 = (cast Data.affix.byId.get("BiggerExplosion") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.prct;
            } else {
                var149 = cast 1;
            }
            ratio = super.getIntensityFromDist(e, explosionRange3 * cast(var149, Float));
            item6 = this.item;
            if (item6._itemData == null) {
                dataItem3 = Data.item;
                kind4 = item6.kind;
                switch (kind4) {
                    case Weapon(enumParam800):
                        var15 = enumParam800;
                    case Active(enumParam801):
                        var15 = enumParam801;
                    case Talisman(enumParam802):
                        var15 = enumParam802;
                    case BagItem(enumParam803):
                        var15 = enumParam803;
                    case __D_Passive:
                        var15 = null;
                    case Consumable(enumParam804):
                        var15 = enumParam804;
                    case PreciousLoot(enumParam805):
                        var15 = enumParam805;
                    case Meta(enumParam806):
                        var15 = enumParam806;
                    case Perk(enumParam807):
                        var15 = enumParam807;
                    case Skin(enumParam808):
                        var15 = enumParam808;
                    case Head(enumParam809):
                        var15 = enumParam809;
                    case Aspect(enumParam810):
                        var15 = enumParam810;
                    case BossRushStatueUnlock(enumParam811):
                        var15 = enumParam811;
                }
                item6._itemData = dataItem3.byId.get(var15);
            }
            var176 = item6._itemData;
            propsPower2 = item6._itemData.props.power2;
            if (propsPower2 == null) {
                var179 = 0.0;
            } else {
                typeof2 = Type.typeof(propsPower2);
                switch (typeof2) {
                    case TInt, TFloat:
                        var179 = cast(propsPower2, Float);
                    case TBool:
                        var179 = (cast(propsPower2, Bool) == true ? 1.0 : 0.0);
                    case TClass(var44):
                        if (var44 != hl.types.ArrayBase) {
                            if (var44 != String) {
                                var179 = 0.0;
                            } else {
                                if (propsPower2 == null) {
                                    var291 = null;
                                } else {
                                    var291 = Std.string(propsPower2);
                                }
                                var15 = var291.substr(1, 999);
                                var179 = cast(Std.parseInt("0x" + var15), Int);
                            }
                        } else {
                            var47 = propsPower2;
                            if (var47.length == 1) {
                                if (!false && !Cdb.NO_RANDOM) {
                                    var195 = var47[0];
                                    if (null == null) {
                                        var50 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var205 = (null.seed * 16807.0) % 2147483647.0;
                                        null.seed = var205;
                                        var50 = 0.9 + ((Std.int(var205) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var217 = var195 * var50;
                                    if (Type.typeof(var47[0]) == Type.ValueType.TInt) {
                                        var230 = Std.int((var217 > 0.0 ? var217 + 0.5 : (var217 < 0.0 ? var217 - 0.5 : 0.0)));
                                    } else {
                                        var230 = var217;
                                    }
                                    var179 = var230;
                                } else {
                                    var179 = var47[0];
                                }
                            } else {
                                if (false) {
                                    var179 = (var47[0] + var47[1]) * 0.5;
                                } else {
                                    if (null == null) {
                                        var248 = var47[0];
                                        var179 = var248 + Math.random() * (var47[1] - var248);
                                    } else {
                                        var264 = var47[0];
                                        var272 = (null.seed * 16807.0) % 2147483647.0;
                                        null.seed = var272;
                                        var179 = var264 + ((Std.int(var272) & 1073741823) : Int) % 10007 / 10007.0 * (var47[1] - var264);
                                    }
                                }
                            }
                        }
                    default:
                        var179 = 0.0;
                }
            }
            atk = tool.atk.AttackUtils.createFromHeroGrenade(this, var179 * ratio);
            tool.atk.AttackUtils.hit(atk, e);
            item4 = this.item;
            if (item4._itemData == null) {
                dataItem4 = Data.item;
                kind5 = item4.kind;
                switch (kind5) {
                    case Weapon(enumParam812):
                        var15 = enumParam812;
                    case Active(enumParam813):
                        var15 = enumParam813;
                    case Talisman(enumParam814):
                        var15 = enumParam814;
                    case BagItem(enumParam815):
                        var15 = enumParam815;
                    case __D_Passive:
                        var15 = null;
                    case Consumable(enumParam816):
                        var15 = enumParam816;
                    case PreciousLoot(enumParam817):
                        var15 = enumParam817;
                    case Meta(enumParam818):
                        var15 = enumParam818;
                    case Perk(enumParam819):
                        var15 = enumParam819;
                    case Skin(enumParam820):
                        var15 = enumParam820;
                    case Head(enumParam821):
                        var15 = enumParam821;
                    case Aspect(enumParam822):
                        var15 = enumParam822;
                    case BossRushStatueUnlock(enumParam823):
                        var15 = enumParam823;
                }
                item4._itemData = dataItem4.byId.get(var15);
            }
            var322 = item4._itemData;
            props2 = item4._itemData.props;
            bonus2 = props2.bonus;
            atk.breachBonus = cast(props2.bonus, Float);
            if (atk.isSuccess()) {
                if (e == null) {
                    var328 = this.dir;
                } else {
                    var328 = ((e.cx + e.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                }
                e.bump(0.1 * var328 * ratio, ratio * -0.05, null);
            }
        }
        var item7: tool.InventItem = this.item;
        if (item7._itemData == null) {
            var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind6: tool.InventItemKind = item7.kind;
            switch (kind6) {
                case Weapon(enumParam824):
                    var15 = enumParam824;
                case Active(enumParam825):
                    var15 = enumParam825;
                case Talisman(enumParam826):
                    var15 = enumParam826;
                case BagItem(enumParam827):
                    var15 = enumParam827;
                case __D_Passive:
                    var15 = null;
                case Consumable(enumParam828):
                    var15 = enumParam828;
                case PreciousLoot(enumParam829):
                    var15 = enumParam829;
                case Meta(enumParam830):
                    var15 = enumParam830;
                case Perk(enumParam831):
                    var15 = enumParam831;
                case Skin(enumParam832):
                    var15 = enumParam832;
                case Head(enumParam833):
                    var15 = enumParam833;
                case Aspect(enumParam834):
                    var15 = enumParam834;
                case BossRushStatueUnlock(enumParam835):
                    var15 = enumParam835;
            }
            item7._itemData = dataItem5.byId.get(var15);
        }
        var commonPropsExplosionRange2: Float = cast(item7._itemData.commonProps.explosionRange, Float);
        if (this.item.hasAffix("BiggerExplosion")) {
            var382 = (cast Data.affix.byId.get("BiggerExplosion") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.prct;
        } else {
            var382 = cast 1;
        }
        var var386: Float = commonPropsExplosionRange2 * cast(var382, Float);
        var item8: tool.InventItem = this.item;
        if (item8._itemData == null) {
            var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind7: tool.InventItemKind = item8.kind;
            switch (kind7) {
                case Weapon(enumParam836):
                    var15 = enumParam836;
                case Active(enumParam837):
                    var15 = enumParam837;
                case Talisman(enumParam838):
                    var15 = enumParam838;
                case BagItem(enumParam839):
                    var15 = enumParam839;
                case __D_Passive:
                    var15 = null;
                case Consumable(enumParam840):
                    var15 = enumParam840;
                case PreciousLoot(enumParam841):
                    var15 = enumParam841;
                case Meta(enumParam842):
                    var15 = enumParam842;
                case Perk(enumParam843):
                    var15 = enumParam843;
                case Skin(enumParam844):
                    var15 = enumParam844;
                case Head(enumParam845):
                    var15 = enumParam845;
                case Aspect(enumParam846):
                    var15 = enumParam846;
                case BossRushStatueUnlock(enumParam847):
                    var15 = enumParam847;
            }
            item8._itemData = dataItem6.byId.get(var15);
        }
        var propsPower22: Dynamic = item8._itemData.props.power2;
        if (propsPower22 == null) {
            var415 = 0.0;
        } else {
            var typeof3: Type.ValueType = Type.typeof(propsPower22);
            switch (typeof3) {
                case TInt, TFloat:
                    var415 = cast(propsPower22, Float);
                case TBool:
                    var415 = (cast(propsPower22, Bool) == true ? 1.0 : 0.0);
                case TClass(var423):
                    if (var423 != hl.types.ArrayBase) {
                        if (var423 != String) {
                            var415 = 0.0;
                        } else {
                            if (propsPower22 == null) {
                                var544 = null;
                            } else {
                                var544 = Std.string(propsPower22);
                            }
                            var15 = var544.substr(1, 999);
                            var415 = cast(Std.parseInt("0x" + var15), Int);
                        }
                    } else {
                        var427 = propsPower22;
                        if (var427.length == 1) {
                            if (!false && !Cdb.NO_RANDOM) {
                                var440 = var427[0];
                                if (null == null) {
                                    var449 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var454 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var454;
                                    var449 = 0.9 + ((Std.int(var454) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var467 = var440 * var449;
                                if (Type.typeof(var427[0]) == Type.ValueType.TInt) {
                                    var483 = Std.int((var467 > 0.0 ? var467 + 0.5 : (var467 < 0.0 ? var467 - 0.5 : 0.0)));
                                } else {
                                    var483 = var467;
                                }
                                var415 = var483;
                            } else {
                                var415 = var427[0];
                            }
                        } else {
                            if (false) {
                                var415 = (var427[0] + var427[1]) * 0.5;
                            } else {
                                if (null == null) {
                                    var501 = var427[0];
                                    var415 = var501 + Math.random() * (var427[1] - var501);
                                } else {
                                    var517 = var427[0];
                                    var525 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var525;
                                    var415 = var517 + ((Std.int(var525) & 1073741823) : Int) % 10007 / 10007.0 * (var427[1] - var517);
                                }
                            }
                        }
                    }
                default:
                    var415 = 0.0;
            }
        }
        if (!(0.0 >= var415) && this._level != null) {
            var var60: Null<Int> = 5;
            var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this._level.map.infos.flagsProps;
            if (null != null) {
                var562 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
            } else {
                if (null != null) {
                    var562 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (var60 != null) {
                        var562 = infosFlagsProps.gameplayFlags & 1 << cast(var60, Int) != 0;
                    } else {
                        if (null != null) {
                            var562 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                        } else {
                            var562 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                        }
                    }
                }
            }
            if (var562) {
                for (var591 in this._level.listCurrentQuadElements) {
                    if (var591 == null) {
                        var595 = 99999.0;
                    } else {
                        if (var591 == null) {
                            var597 = 99999.0;
                        } else {
                            var607 = this.cx + this.xr - (var591.cx + var591.xr);
                            var620 = this.cy + this.yr - 0.020833333333333332 * this.hei - (var591.cy + var591.yr - 0.020833333333333332 * var591.hei);
                            var597 = var607 * var607 + var620 * var620;
                        }
                        var595 = Math.sqrt(var597);
                    }
                    if (var595 < var386) {
                        var626 = var415 * super.getIntensityFromDist(var591, var386);
                        if (var626 <= 0.0) {
                            continue;
                        }
                        var628 = true;
                        if (this.parent != null) {
                            var628 = Std.is(this.parent, en.Hero);
                        }
                        if (var628) {
                            tool.atk.AttackUtils.createFromHeroAndHit(this.parent, var626, null, var591);
                        } else {
                            tool.atk.AttackUtils.createFromMobAndHit(this.parent, var626, null, var591);
                        }
                    }
                }
            }
        }
        var var637: pr.Level = this._level;
        var var641: Float = this.cx + this.xr;
        var var653: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        var item9: tool.InventItem = this.item;
        if (item9._itemData == null) {
            var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind8: tool.InventItemKind = item9.kind;
            switch (kind8) {
                case Weapon(enumParam848):
                    var15 = enumParam848;
                case Active(enumParam849):
                    var15 = enumParam849;
                case Talisman(enumParam850):
                    var15 = enumParam850;
                case BagItem(enumParam851):
                    var15 = enumParam851;
                case __D_Passive:
                    var15 = null;
                case Consumable(enumParam852):
                    var15 = enumParam852;
                case PreciousLoot(enumParam853):
                    var15 = enumParam853;
                case Meta(enumParam854):
                    var15 = enumParam854;
                case Perk(enumParam855):
                    var15 = enumParam855;
                case Skin(enumParam856):
                    var15 = enumParam856;
                case Head(enumParam857):
                    var15 = enumParam857;
                case Aspect(enumParam858):
                    var15 = enumParam858;
                case BossRushStatueUnlock(enumParam859):
                    var15 = enumParam859;
            }
            item9._itemData = dataItem7.byId.get(var15);
        }
        var commonPropsExplosionRange3: Float = cast(item9._itemData.commonProps.explosionRange, Float);
        if (this.item.hasAffix("BiggerExplosion")) {
            var691 = (cast Data.affix.byId.get("BiggerExplosion") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.prct;
        } else {
            var691 = cast 1;
        }
        FlashLight.create(var637, var641 * 24.0, var653, 7625956, commonPropsExplosionRange3 * cast(var691, Float) * 24.0 * 1.3, 1.5, 1.5, null);
        var fx2: Fx = this._level.fx;
        var var706: Float = this.cx + this.xr;
        var var718: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        var item10: tool.InventItem = this.item;
        if (item10._itemData == null) {
            var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind9: tool.InventItemKind = item10.kind;
            switch (kind9) {
                case Weapon(enumParam860):
                    var15 = enumParam860;
                case Active(enumParam861):
                    var15 = enumParam861;
                case Talisman(enumParam862):
                    var15 = enumParam862;
                case BagItem(enumParam863):
                    var15 = enumParam863;
                case __D_Passive:
                    var15 = null;
                case Consumable(enumParam864):
                    var15 = enumParam864;
                case PreciousLoot(enumParam865):
                    var15 = enumParam865;
                case Meta(enumParam866):
                    var15 = enumParam866;
                case Perk(enumParam867):
                    var15 = enumParam867;
                case Skin(enumParam868):
                    var15 = enumParam868;
                case Head(enumParam869):
                    var15 = enumParam869;
                case Aspect(enumParam870):
                    var15 = enumParam870;
                case BossRushStatueUnlock(enumParam871):
                    var15 = enumParam871;
            }
            item10._itemData = dataItem8.byId.get(var15);
        }
        var commonPropsExplosionRange4: Float = cast(item10._itemData.commonProps.explosionRange, Float);
        if (this.item.hasAffix("BiggerExplosion")) {
            var755 = (cast Data.affix.byId.get("BiggerExplosion") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.prct;
        } else {
            var755 = cast 1;
        }
        fx2.minorDeflagration(var706 * 24.0, var718, commonPropsExplosionRange4 * cast(var755, Float) * 24.0, 300543, cast 1);
        this._level.viewport.shakeS(0.5, 0.5, 1.0);
        this.onExplode();
    }
}
