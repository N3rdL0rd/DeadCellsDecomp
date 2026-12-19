// This file has been completely decompiled.
package en.gr;

import level.LevelAudio.Event;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSpriteBatch;
import libs.misc.Bresenham;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

import level.LevelMap;
import level.Platform;
import libs.heaps.slib.AnimManager;
import tool.Cooldown.Weapon;
import en.Active;
class HolyRain extends Entity {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.gr.HolyWater.HolyRain);
    public static var __eclids: Array<Int> = [47622, 38538];

    public var item: tool.InventItem;
    public var tickRate: Float;
    public var sbRain: HSpriteBatch;

    public function new(parent: Entity, item: tool.InventItem, lvl: pr.Level) {
        var var13: String;
        super(lvl, parent.cx, parent.cy);
        this.item = item;
        this.parent = parent;
        if (item._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var itemKind: tool.InventItemKind = item.kind;
            switch (itemKind) {
                case Weapon(enumParam107):
                    var13 = enumParam107;
                case Active(enumParam108):
                    var13 = enumParam108;
                case Talisman(enumParam109):
                    var13 = enumParam109;
                case BagItem(enumParam110):
                    var13 = enumParam110;
                case __D_Passive:
                    var13 = null;
                case Consumable(enumParam111):
                    var13 = enumParam111;
                case PreciousLoot(enumParam112):
                    var13 = enumParam112;
                case Meta(enumParam113):
                    var13 = enumParam113;
                case Perk(enumParam114):
                    var13 = enumParam114;
                case Skin(enumParam115):
                    var13 = enumParam115;
                case Head(enumParam116):
                    var13 = enumParam116;
                case Aspect(enumParam117):
                    var13 = enumParam117;
                case BossRushStatueUnlock(enumParam118):
                    var13 = enumParam118;
            }
            item._itemData = dataItem.byId.get(var13);
        }
        var itemInf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = (cast item._itemData);
        super.set_team(parent._team);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(52428800, cast(itemInf.props.duration, Float) * this.cd.baseFps, false);
        super.disableAllPhysics();
        var var80: Null<Float> = 0.5;
        var var30: Null<Float> = cast 3;
        if (var30 == null) {
            var30 = 0.1;
        }
        if (var80 == null) {
            var80 = 0.35;
        }
        this._level.fx.customMask(472931, cast(var80, Float), 0.04, cast(var30, Float), cast(var30, Float) * 1.5, null);
        var assetsFx: SpriteLib = Assets.fx;
        if (assetsFx.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.sbRain = new HSpriteBatch(assetsFx.pages[0], null);
        this.sbRain.blendMode = h2d.BlendMode.Add;
        this.sbRain.hasRotationScale = true;
        this._level.scroller.addChildAt(this.sbRain, Const.DP_ROOM_WALLS_BG);
    }

    public override function init(): Void {
        var var9: String;
        
        var var38: ((Float) -> Void);
        super.init();
        var item3: tool.InventItem = this.item;
        if (item3._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item3.kind;
            switch (kind2) {
                case Weapon(enumParam156):
                    var9 = enumParam156;
                case Active(enumParam157):
                    var9 = enumParam157;
                case Talisman(enumParam158):
                    var9 = enumParam158;
                case BagItem(enumParam159):
                    var9 = enumParam159;
                case __D_Passive:
                    var9 = null;
                case Consumable(enumParam160):
                    var9 = enumParam160;
                case PreciousLoot(enumParam161):
                    var9 = enumParam161;
                case Meta(enumParam162):
                    var9 = enumParam162;
                case Perk(enumParam163):
                    var9 = enumParam163;
                case Skin(enumParam164):
                    var9 = enumParam164;
                case Head(enumParam165):
                    var9 = enumParam165;
                case Aspect(enumParam166):
                    var9 = enumParam166;
                case BossRushStatueUnlock(enumParam167):
                    var9 = enumParam167;
            }
            item3._itemData = dataItem.byId.get(var9);
        }
        var itemInf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = (cast item3._itemData);
        this.tickRate = cast(itemInf.props.tick, Float) * cast((cast Data.affix.byId.get("ItemCrash") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.multiplier, Float);
        super.createLight(1129841, 2.0, cast(itemInf.props.height, Float) * 1.5, 0.75);
        if (this._level.map.infos.props.biomeType == 1) {
            var parent2: Entity = this.parent;
            var parent3: Entity = this.parent;
            this._level.scroller.lightningPos = this._level.viewport.getNormalizeScreenPos((parent2.cx + parent2.xr) * 24.0, (parent3.cy + parent3.yr) * 24.0 - parent3.hei * 0.5 - 192.0);
            var tw2: Tweenie = this._level.tw;
            
            
            

            var _tween: Tween = tw2.create_(function(): Dynamic { return this._level.scroller.lightningAmount; }, function(_setV: Dynamic): Void { this._level.scroller.lightningAmount = cast(_setV, Float); }, cast 1, 0.0, TType.TEaseIn, 1000.0);
        }
        var thunderSoundsDeck: Array<hxd.res.Sound> = [(cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/cliff_thunder1.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/cliff_thunder2.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/cliff_thunder3.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/cliff_thunder4.wav", hxd.res.Sound); }) : hxd.res.Sound)];
        var sound: hxd.res.Sound = thunderSoundsDeck[Std.random(thunderSoundsDeck.length - 1 + 1)];
        var event: Event = this._level.lAudio.playEvent(sound, cast 1, null, null);
        var lowPassGain: Float = 0.4;
        event.lowPass = lowPassGain;
        Bresenham.iterateDisc(this.cx, this.cy, Std.int(cast(itemInf.props.distance, Float) * 7.2), (this_, x) -> {
        if (this.sightCheckCase(this_, x, false, null)) {
            this._level.addAreaAffectS(this_, x, cast(itemInf.props.duration, Float), 88, cast(itemInf.props.duration, Float), 0.0, null);
        }
        return;
    });
    }

    public override function initGfx(): Void {
        var var9: String;
        super.initGfx();
        var item3: tool.InventItem = this.item;
        if (item3._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item3.kind;
            switch (kind2) {
                case Weapon(enumParam27):
                    var9 = enumParam27;
                case Active(enumParam28):
                    var9 = enumParam28;
                case Talisman(enumParam29):
                    var9 = enumParam29;
                case BagItem(enumParam30):
                    var9 = enumParam30;
                case __D_Passive:
                    var9 = null;
                case Consumable(enumParam31):
                    var9 = enumParam31;
                case PreciousLoot(enumParam32):
                    var9 = enumParam32;
                case Meta(enumParam33):
                    var9 = enumParam33;
                case Perk(enumParam34):
                    var9 = enumParam34;
                case Skin(enumParam35):
                    var9 = enumParam35;
                case Head(enumParam36):
                    var9 = enumParam36;
                case Aspect(enumParam37):
                    var9 = enumParam37;
                case BossRushStatueUnlock(enumParam38):
                    var9 = enumParam38;
            }
            item3._itemData = dataItem.byId.get(var9);
        }
        var itemInf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = (cast item3._itemData);
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (k == "destroy") {
            this.destroy();
        }
    }

    public override function destroy(): Void {
        super.destroy();
        var sbRain2: HSpriteBatch = this.sbRain;
        if (sbRain2 != null && sbRain2.parent != null) {
            sbRain2.parent.removeChild(sbRain2);
        }
    }

    public override function fixedUpdate(): Void {
        var var12: String;
        var eCd: tool.Cooldown;
        var var88: Float;
        var fastCheck2: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var var41: Bool;
        var dotDmg: Float;
        super.fixedUpdate();
        if (this.sbRain == null) {
            return;
        }
        var item3: tool.InventItem = this.item;
        if (item3._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item3.kind;
            switch (kind2) {
                case Weapon(enumParam119):
                    var12 = enumParam119;
                case Active(enumParam120):
                    var12 = enumParam120;
                case Talisman(enumParam121):
                    var12 = enumParam121;
                case BagItem(enumParam122):
                    var12 = enumParam122;
                case __D_Passive:
                    var12 = null;
                case Consumable(enumParam123):
                    var12 = enumParam123;
                case PreciousLoot(enumParam124):
                    var12 = enumParam124;
                case Meta(enumParam125):
                    var12 = enumParam125;
                case Perk(enumParam126):
                    var12 = enumParam126;
                case Skin(enumParam127):
                    var12 = enumParam127;
                case Head(enumParam128):
                    var12 = enumParam128;
                case Aspect(enumParam129):
                    var12 = enumParam129;
                case BossRushStatueUnlock(enumParam130):
                    var12 = enumParam130;
            }
            item3._itemData = dataItem.byId.get(var12);
        }
        var itemInf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = (cast item3._itemData);
        this._level.fx.holyRain(this.sbRain, 742292);
        var area: tool.Area = new tool.Area(720.0, cast 480);
        area.setRelativePos(this, 0.0, 0.0);
        if (area != null && ui.Console.ME.flags.exists("area")) {
            this._level.fx.debugArea(area, null);
        }
        var th: tool.TargetHelper = this._team.get_targetHelper().init(this);
        th.filterUntargetables();
        th.filterByArea(area);
        th.filterBySight(null, null, null);
        var var28: Array<Entity> = ([] : Array<Entity>);
        for (var35 in th.currents) {
            if (!var35.out) {
                var28.push(var35.e);
            }
        }
        var targets: Array<Entity> = var28;
        for (e in targets) {
            eCd = e.cd;
            var88 = cast(itemInf.props.duration2, Float) * e.cd.baseFps;
            fastCheck2 = eCd.fastCheck;
            if (eCd.fastCheck.exists(-1870659584)) {
                var41 = true;
            } else {
                eCd._setF(-1870659584, var88, false);
                var41 = false;
            }
            if (!var41) {
                dotDmg = (cast this.parent : en.Hero).getDoTValue(this.item, itemInf.props.dps, e, null);
                e.setAffectS(88, cast(itemInf.props.duration, Float), dotDmg, null);
            }
        }
    }

    public override function getCLID(): Int {
        return en.gr.HolyWater.HolyRain.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        __ctx.addKnownRef(this.item);
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("item");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.InventItem"));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.gr.HolyWater.HolyRain.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.item = (cast __ctx.getRef(tool.InventItem, tool.InventItem.__clid) : tool.InventItem);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.gr.HolyWater.HolyRain.__eclids;
    }
}

class HolyWater extends en.gr.GrenadeSkill {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.gr.HolyWater);
    public static var __eclids: Array<Int> = [32917, 27854, 27931, 38538];

    public var prevDir: Int;

    public function new(h: en.Hero, i: tool.InventItem) {
        this.prevDir = 0;
        super(h, i);
        this.color = null;
    }

    public override function init(): Void {
        super.init();
        if (this.item.hasAffix("ItemCrash")) {
            this.explodeSound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/weapon/purpleDLC_HolyWater_legendary.wav", hxd.res.Sound); }) : hxd.res.Sound);
            this.throwOnCreate = false;
            this.visible = false;
            (cast this.parent : en.Hero).lockControlsS(0.8);
            this.parent.setAffectS(28, 1.0);
            var play2: AnimManager = this.parent.spr.get_anim().play("carryItem", null, null);
            if (!play2.destroyed && play2.stack.length > 0) {
                play2.stack[play2.stack.length - 1].speed = 1.0;
            }
            var cd2: tool.Cooldown = this.cd;
            var var54: Float = Math.ffloor(0.4 * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(-2017460224);
            if (get2 == null || !(var54 < get2.frames)) {
                if (var54 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var54;
                    } else {
                        var cdInst: tool.Cooldown.CdInst;
                        cdInst = new tool.Cooldown.CdInst(-2017460224, var54);
                        cd2.fastCheck.set(-2017460224, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
        } else {
            this.explodeSound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/weapon/purpleDLC_HolyWater.wav", hxd.res.Sound); }) : hxd.res.Sound);
            (cast this.parent : en.Hero).tryToPlayAtkSound();
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "holyWater", 0.5, cast 1, Const.DP_FOREGROUND, null, null, null);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var fx2: Fx = this._level.fx;
        var var4: Float = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
        var var29: Float = var4 + this.radius * this.dir;
        var var32: Float = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0);
        fx2.sparkBomb(var29, var32 - this.hei, 16745984);
        if (this.prevDir != this.dir) {
            this.prevDir = this.dir;
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(364904448, 0.05 * this.cd.baseFps, false);
        }
        if (!this.cd.fastCheck.exists(364904448)) {
            this._level.fx.tailLine(this, 16593201, 0.75, 2.0, 0.75, this.radius * this.dir, -this.radius);
        }
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (k == "prepare" && this.canTrigger() && !this.destroyed && !this.cd.fastCheck.exists(973078528)) {
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(973078528, 99999.0 * this.cd.baseFps, false);
            this.onTrigger();
            if (super.hasReceivedAffix("OilDeploy")) {
                var get3: { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; };
                get3 = Data.affix.byId.get("OilDeploy");
                Bresenham.iterateDisc(this.cx, this.cy, Std.int(cast(get3.props.radius, Float)), (inf, var2) -> {
        if (this.sightCheckCase(inf, var2, false, null)) {
            this._level.addAreaAffectS(inf, var2, cast(get3.props.aoeDuration, Float), 94, cast(get3.props.aoeDuration, Float), 0.0, null);
        }
        return;
    });
            }
            if (super.hasReceivedAffix("PoisonDeploy")) {
                var get5: { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; };
                get5 = Data.affix.byId.get("PoisonDeploy");
                Bresenham.iterateDisc(this.cx, this.cy, Std.int(cast(get5.props.radius, Float)), (inf, var2) -> {
        if (this.sightCheckCase(inf, var2, false, null)) {
            var var10: pr.Level = this._level;
            var var25: Float = 0.7 + Math.random() * 0.5;
            var var34: Float = (this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0;
            var10.addAreaAffectS(inf, var2, var25 * cast(get5.props.aoeDuration, Float), 90, cast(get5.props.duration, Float), Const.scaleHeroValueToTier(get5.props.dps, Std.int(var34)) * this.dmgMul, null);
        }
        return;
    });
            }
            if (super.hasReceivedAffix("MiracleOfLife") && Math.random() < cast((cast Data.affix.byId.get("MiracleOfLife") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.prct, Float)) {
                var get4: { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; };
                get4 = Data.mob.byId.get("S_HeroChicken");
                var get6: { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; };
                get6 = Data.affix.byId.get("MiracleOfLife");
                var propsPower: Dynamic;
                propsPower = get6.props.power;
                var var136: Float;
                if (propsPower == null) {
                    var136 = 0.0;
                } else {
                    var typeof2: Type.ValueType;
                    typeof2 = Type.typeof(propsPower);
                    switch (typeof2) {
                        case TInt, TFloat:
                            var136 = cast(propsPower, Float);
                        case TBool:
                            var136 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                        case TClass(var37):
                            if (var37 != hl.types.ArrayBase) {
                                if (var37 != String) {
                                    var136 = 0.0;
                                } else {
                                    var var249: String;
                                    if (propsPower == null) {
                                        var249 = null;
                                    } else {
                                        var249 = Std.string(propsPower);
                                    }
                                    var136 = cast(Std.parseInt("0x" + var249.substr(1, 999)), Int);
                                }
                            } else {
                                var var40: Array<Float>;
                                var40 = propsPower;
                                if (var40.length == 1) {
                                    if (!false && !Cdb.NO_RANDOM) {
                                        var var152: Float;
                                        var152 = var40[0];
                                        var var158: Float;
                                        if (null == null) {
                                            var158 = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            var var163: Float;
                                            var163 = (null.seed * 16807.0) % 2147483647.0;
                                            null.seed = var163;
                                            var158 = 0.9 + ((Std.int(var163) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var var175: Float;
                                        var175 = var152 * var158;
                                        var var188: Float;
                                        if (Type.typeof(var40[0]) == Type.ValueType.TInt) {
                                            var188 = Std.int((var175 > 0.0 ? var175 + 0.5 : (var175 < 0.0 ? var175 - 0.5 : 0.0)));
                                        } else {
                                            var188 = var175;
                                        }
                                        var136 = var188;
                                    } else {
                                        var136 = var40[0];
                                    }
                                } else {
                                    if (false) {
                                        var136 = (var40[0] + var40[1]) * 0.5;
                                    } else {
                                        if (null == null) {
                                            var var206: Float;
                                            var206 = var40[0];
                                            var136 = var206 + Math.random() * (var40[1] - var206);
                                        } else {
                                            var var222: Float;
                                            var222 = var40[0];
                                            var var230: Float;
                                            var230 = (null.seed * 16807.0) % 2147483647.0;
                                            null.seed = var230;
                                            var136 = var222 + ((Std.int(var230) & 1073741823) : Int) % 10007 / 10007.0 * (var40[1] - var222);
                                        }
                                    }
                                }
                            }
                        default:
                            var136 = 0.0;
                    }
                }
                var var262: Int;
                var262 = Std.int((var136 > 0.0 ? var136 + 0.5 : (var136 < 0.0 ? var136 - 0.5 : 0.0)));
                var hero2: en.Hero;
                hero2 = pr.Game.ME.hero;
                var var263: Int;
                var263 = 0;
                while (var263 < var262) {
                    var263++;
                    var create2: en.mob.S_HeroChicken;
                    create2 = (cast en.Mob.create(get4.id, this._level, this.cx, this.cy, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0)) : en.mob.S_HeroChicken);
                    hero2.addSideKick(create2);
                    create2.set_team(hero2._team);
                    create2.parent = hero2;
                    create2.dx = 0.2 * hero2.dir;
                    create2.bump((0.4 + Math.random() * 0.4) * (Std.random(2) * 2 - 1), -(0.5 + Math.random() * 0.30000000000000004), null);
                    create2.setDurationS(cast(get6.props.duration, Float) * (0.9 + Math.random() * 0.09999999999999998));
                }
            }
            if (this.explodeSound != null) {
                this._level.lAudio.playEventAt(this.explodeSound, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
            }
            super.destroy();
        }
    }

    public override function getCLID(): Int {
        return en.gr.HolyWater.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.prevDir = 0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.gr.HolyWater.__eclids;
    }

    public override dynamic function onTrigger(): Void {
        var var16: String;
        var item3: tool.InventItem;
        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind6: tool.InventItemKind;
        var var126: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var props2: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var power4: Dynamic;
        var a: tool.atk.AttackData;
        var var39: Float;
        var var266: String;
        var var48: Array<Float>;
        var var170: Float;
        var var51: Float;
        var var180: Float;
        var var192: Float;
        var var205: Float;
        var var223: Float;
        var var239: Float;
        var var247: Float;
        var var285: Bool;
        var var318: Float;
        var var320: Float;
        var var330: Float;
        var var343: Float;
        var var349: Bool;
        if (this.item.hasAffix("ItemCrash")) {
            (new en.gr.HolyWater.HolyRain(this.parent, this.item, this._level)).init();
            return;
        }
        var item4: tool.InventItem = this.item;
        if (item4._itemData == null) {
            var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind5: tool.InventItemKind = item4.kind;
            switch (kind5) {
                case Weapon(enumParam432):
                    var16 = enumParam432;
                case Active(enumParam433):
                    var16 = enumParam433;
                case Talisman(enumParam434):
                    var16 = enumParam434;
                case BagItem(enumParam435):
                    var16 = enumParam435;
                case __D_Passive:
                    var16 = null;
                case Consumable(enumParam436):
                    var16 = enumParam436;
                case PreciousLoot(enumParam437):
                    var16 = enumParam437;
                case Meta(enumParam438):
                    var16 = enumParam438;
                case Perk(enumParam439):
                    var16 = enumParam439;
                case Skin(enumParam440):
                    var16 = enumParam440;
                case Head(enumParam441):
                    var16 = enumParam441;
                case Aspect(enumParam442):
                    var16 = enumParam442;
                case BossRushStatueUnlock(enumParam443):
                    var16 = enumParam443;
            }
            item4._itemData = dataItem4.byId.get(var16);
        }
        var range: Null<Float> = item4._itemData.commonProps.explosionRange;
        var th: tool.TargetHelper = this._team.get_targetHelper().init(this);
        th.filterUntargetables();
        th.filterBySight(null, null, null);
        th.filterByGrenadeDistance(cast(range, Float), null);
        var var26: Array<Entity> = ([] : Array<Entity>);
        for (var33 in th.currents) {
            if (!var33.out) {
                var26.push(var33.e);
            }
        }
        var targets: Array<Entity> = var26;
        for (e in targets) {
            item3 = this.item;
            if (item3._itemData == null) {
                dataItem5 = Data.item;
                kind6 = item3.kind;
                switch (kind6) {
                    case Weapon(enumParam444):
                        var16 = enumParam444;
                    case Active(enumParam445):
                        var16 = enumParam445;
                    case Talisman(enumParam446):
                        var16 = enumParam446;
                    case BagItem(enumParam447):
                        var16 = enumParam447;
                    case __D_Passive:
                        var16 = null;
                    case Consumable(enumParam448):
                        var16 = enumParam448;
                    case PreciousLoot(enumParam449):
                        var16 = enumParam449;
                    case Meta(enumParam450):
                        var16 = enumParam450;
                    case Perk(enumParam451):
                        var16 = enumParam451;
                    case Skin(enumParam452):
                        var16 = enumParam452;
                    case Head(enumParam453):
                        var16 = enumParam453;
                    case Aspect(enumParam454):
                        var16 = enumParam454;
                    case BossRushStatueUnlock(enumParam455):
                        var16 = enumParam455;
                }
                item3._itemData = dataItem5.byId.get(var16);
            }
            var126 = (cast item3._itemData);
            props2 = item3._itemData.props;
            power4 = props2.power;
            a = tool.atk.AttackUtils.createFromHeroGrenade(this, props2.power);
            tool.atk.AttackUtils.hit(a, e);
        }
        var var128: Float = cast(range, Float);
        var item5: tool.InventItem = this.item;
        if (item5._itemData == null) {
            var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind7: tool.InventItemKind = item5.kind;
            switch (kind7) {
                case Weapon(enumParam456):
                    var16 = enumParam456;
                case Active(enumParam457):
                    var16 = enumParam457;
                case Talisman(enumParam458):
                    var16 = enumParam458;
                case BagItem(enumParam459):
                    var16 = enumParam459;
                case __D_Passive:
                    var16 = null;
                case Consumable(enumParam460):
                    var16 = enumParam460;
                case PreciousLoot(enumParam461):
                    var16 = enumParam461;
                case Meta(enumParam462):
                    var16 = enumParam462;
                case Perk(enumParam463):
                    var16 = enumParam463;
                case Skin(enumParam464):
                    var16 = enumParam464;
                case Head(enumParam465):
                    var16 = enumParam465;
                case Aspect(enumParam466):
                    var16 = enumParam466;
                case BossRushStatueUnlock(enumParam467):
                    var16 = enumParam467;
            }
            item5._itemData = dataItem6.byId.get(var16);
        }
        var propsPower: Dynamic = item5._itemData.props.power;
        if (propsPower == null) {
            var39 = 0.0;
        } else {
            var typeof2: Type.ValueType = Type.typeof(propsPower);
            switch (typeof2) {
                case TInt, TFloat:
                    var39 = cast(propsPower, Float);
                case TBool:
                    var39 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                case TClass(var45):
                    if (var45 != hl.types.ArrayBase) {
                        if (var45 != String) {
                            var39 = 0.0;
                        } else {
                            if (propsPower == null) {
                                var266 = null;
                            } else {
                                var266 = Std.string(propsPower);
                            }
                            var16 = var266.substr(1, 999);
                            var39 = cast(Std.parseInt("0x" + var16), Int);
                        }
                    } else {
                        var48 = propsPower;
                        if (var48.length == 1) {
                            if (!false && !Cdb.NO_RANDOM) {
                                var170 = var48[0];
                                if (null == null) {
                                    var51 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var180 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var180;
                                    var51 = 0.9 + ((Std.int(var180) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var192 = var170 * var51;
                                if (Type.typeof(var48[0]) == Type.ValueType.TInt) {
                                    var205 = Std.int((var192 > 0.0 ? var192 + 0.5 : (var192 < 0.0 ? var192 - 0.5 : 0.0)));
                                } else {
                                    var205 = var192;
                                }
                                var39 = var205;
                            } else {
                                var39 = var48[0];
                            }
                        } else {
                            if (false) {
                                var39 = (var48[0] + var48[1]) * 0.5;
                            } else {
                                if (null == null) {
                                    var223 = var48[0];
                                    var39 = var223 + Math.random() * (var48[1] - var223);
                                } else {
                                    var239 = var48[0];
                                    var247 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var247;
                                    var39 = var239 + ((Std.int(var247) & 1073741823) : Int) % 10007 / 10007.0 * (var48[1] - var239);
                                }
                            }
                        }
                    }
                default:
                    var39 = 0.0;
            }
        }
        if (!(0.0 >= var39) && this._level != null) {
            var var58: Null<Int> = 5;
            var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this._level.map.infos.flagsProps;
            if (null != null) {
                var285 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
            } else {
                if (null != null) {
                    var285 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (var58 != null) {
                        var285 = infosFlagsProps.gameplayFlags & 1 << cast(var58, Int) != 0;
                    } else {
                        if (null != null) {
                            var285 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                        } else {
                            var285 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                        }
                    }
                }
            }
            if (var285) {
                for (var314 in this._level.listCurrentQuadElements) {
                    if (var314 == null) {
                        var318 = 99999.0;
                    } else {
                        if (var314 == null) {
                            var320 = 99999.0;
                        } else {
                            var330 = this.cx + this.xr - (var314.cx + var314.xr);
                            var343 = this.cy + this.yr - 0.020833333333333332 * this.hei - (var314.cy + var314.yr - 0.020833333333333332 * var314.hei);
                            var320 = var330 * var330 + var343 * var343;
                        }
                        var318 = Math.sqrt(var320);
                    }
                    if (var318 < var128 && !(0.0 >= var39)) {
                        var349 = true;
                        if (this.parent != null) {
                            var349 = Std.is(this.parent, en.Hero);
                        }
                        if (var349) {
                            tool.atk.AttackUtils.createFromHeroAndHit(this.parent, var39, null, var314);
                        } else {
                            tool.atk.AttackUtils.createFromMobAndHit(this.parent, var39, null, var314);
                        }
                    }
                }
            }
        }
        this._level.viewport.shakeS(0.2, 0.2, 0.5);
        var holyWaterY: Float = (this.cy + this.yr) * 24.0;
        var map2: LevelMap = this._level.map;
        var cx2: Int = this.cx;
        var groundY: Int = map2.getGroundY(cx2, this.cy);
        var pf: Platform = map2.platformGrid[cx2 + groundY * map2.wid];
        if (pf != null && Math.abs(pf.collY - this.cy) <= 6.0) {
            holyWaterY = pf.collY * 24 - 2;
        }
        (new en.gr.HolyFire(this.parent, this.item, this._level, (this.cx + this.xr) * 24.0, holyWaterY)).init();
        var cx3: Int = this.cx;
        var cy2: Int = this.cy;
        var item6: tool.InventItem = this.item;
        if (item6._itemData == null) {
            var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind8: tool.InventItemKind = item6.kind;
            switch (kind8) {
                case Weapon(enumParam468):
                    var16 = enumParam468;
                case Active(enumParam469):
                    var16 = enumParam469;
                case Talisman(enumParam470):
                    var16 = enumParam470;
                case BagItem(enumParam471):
                    var16 = enumParam471;
                case __D_Passive:
                    var16 = null;
                case Consumable(enumParam472):
                    var16 = enumParam472;
                case PreciousLoot(enumParam473):
                    var16 = enumParam473;
                case Meta(enumParam474):
                    var16 = enumParam474;
                case Perk(enumParam475):
                    var16 = enumParam475;
                case Skin(enumParam476):
                    var16 = enumParam476;
                case Head(enumParam477):
                    var16 = enumParam477;
                case Aspect(enumParam478):
                    var16 = enumParam478;
                case BossRushStatueUnlock(enumParam479):
                    var16 = enumParam479;
            }
            item6._itemData = dataItem7.byId.get(var16);
        }
        Bresenham.iterateDisc(cx3, cy2, Std.int(cast(item6._itemData.props.distance, Float)), function(x: Int, y: Int) {
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var16: String = "";
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        if (this.sightCheckCase(x, y, false, null)) {
            var var8: pr.Level = this._level;
            var arg0Item: tool.InventItem = this.item;
            if (arg0Item._itemData == null) {
                dataItem = Data.item;
                kind2 = arg0Item.kind;
                switch (kind2) {
                    case Weapon(enumParam98):
                        var16 = enumParam98;
                    case Active(enumParam99):
                        var16 = enumParam99;
                    case Talisman(enumParam100):
                        var16 = enumParam100;
                    case BagItem(enumParam101):
                        var16 = enumParam101;
                    case __D_Passive:
                        var16 = null;
                    case Consumable(enumParam102):
                        var16 = enumParam102;
                    case PreciousLoot(enumParam103):
                        var16 = enumParam103;
                    case Meta(enumParam104):
                        var16 = enumParam104;
                    case Perk(enumParam105):
                        var16 = enumParam105;
                    case Skin(enumParam106):
                        var16 = enumParam106;
                    case Head(enumParam107):
                        var16 = enumParam107;
                    case Aspect(enumParam108):
                        var16 = enumParam108;
                    case BossRushStatueUnlock(enumParam109):
                        var16 = enumParam109;
                }
                arg0Item._itemData = dataItem.byId.get(var16);
            }
            var propsDuration: Null<Float> = arg0Item._itemData.props.duration;
            var arg0Item2: tool.InventItem = this.item;
            if (arg0Item2._itemData == null) {
                dataItem2 = Data.item;
                kind3 = arg0Item2.kind;
                switch (kind3) {
                    case Weapon(enumParam110):
                        var16 = enumParam110;
                    case Active(enumParam111):
                        var16 = enumParam111;
                    case Talisman(enumParam112):
                        var16 = enumParam112;
                    case BagItem(enumParam113):
                        var16 = enumParam113;
                    case __D_Passive:
                        var16 = null;
                    case Consumable(enumParam114):
                        var16 = enumParam114;
                    case PreciousLoot(enumParam115):
                        var16 = enumParam115;
                    case Meta(enumParam116):
                        var16 = enumParam116;
                    case Perk(enumParam117):
                        var16 = enumParam117;
                    case Skin(enumParam118):
                        var16 = enumParam118;
                    case Head(enumParam119):
                        var16 = enumParam119;
                    case Aspect(enumParam120):
                        var16 = enumParam120;
                    case BossRushStatueUnlock(enumParam121):
                        var16 = enumParam121;
                }
                arg0Item2._itemData = dataItem2.byId.get(var16);
            }
            var propsDuration2: Null<Float> = arg0Item2._itemData.props.duration;
            var arg0Item3: tool.InventItem = this.item;
            if (arg0Item3._itemData == null) {
                dataItem3 = Data.item;
                kind4 = arg0Item3.kind;
                switch (kind4) {
                    case Weapon(enumParam122):
                        var16 = enumParam122;
                    case Active(enumParam123):
                        var16 = enumParam123;
                    case Talisman(enumParam124):
                        var16 = enumParam124;
                    case BagItem(enumParam125):
                        var16 = enumParam125;
                    case __D_Passive:
                        var16 = null;
                    case Consumable(enumParam126):
                        var16 = enumParam126;
                    case PreciousLoot(enumParam127):
                        var16 = enumParam127;
                    case Meta(enumParam128):
                        var16 = enumParam128;
                    case Perk(enumParam129):
                        var16 = enumParam129;
                    case Skin(enumParam130):
                        var16 = enumParam130;
                    case Head(enumParam131):
                        var16 = enumParam131;
                    case Aspect(enumParam132):
                        var16 = enumParam132;
                    case BossRushStatueUnlock(enumParam133):
                        var16 = enumParam133;
                }
                arg0Item3._itemData = dataItem3.byId.get(var16);
            }
            var8.addAreaAffectS(x, y, cast(propsDuration, Float), 88, cast(propsDuration2, Float), Const.scaleHeroValueToTier(arg0Item3._itemData.props.dps, this.getRelevantTierFor(this.item)) * (1.0 + this.item.getDamageBonus()), cast this.item.affixes);
        }
    });
    }

    public static inline function inlineL101(v0: hxbit.Serializer, v1: en.gr.HolyFire): Void {
        return v0.addKnownRef(v1.item);
    }

    public static inline function inlineL195(v0: hxbit.Serializer, v1: en.gr.HolyWater.HolyRain): Void {
        return v0.addKnownRef(v1.item);
    }
}
