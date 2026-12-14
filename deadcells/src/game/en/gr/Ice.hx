// This file has been completely decompiled.
package en.gr;

import level.LevelMap;
import libs.misc.Bresenham;
import tool.Cooldown.Weapon;
import en.Active;
class Ice extends en.gr.GrenadeSkill {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.gr.Ice);
    public static var __eclids: Array<Int> = [31958, 27854, 27931, 38538];

    public var prevDir: Int;

    public function new(h: en.Hero, i: tool.InventItem) {
        this.prevDir = 0;
        super(h, i);
        this.triggerOnTouchOpponent = true;
        this.color = null;
    }

    public override function init(): Void {
        super.init();
        this.explodeSound = (cast hxd.Res.get_loader().loadCache("sfx/active/active_grenade_ice.wav", hxd.res.Sound) : hxd.res.Sound);
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "IceBomb", 0.5, cast 1, Const.DP_FOREGROUND, null, null, null);
    }

    public override function postUpdate(): Void {
        var var4: Float;
        var var32: Float;
        var cdInst: tool.Cooldown.CdInst;
        super.postUpdate();
        var fx2: Fx = this._level.fx;
        if (this.spr != null) {
            var4 = this.spr.x;
        } else {
            var4 = (this.cx + this.xr) * 24.0;
        }
        var var29: Float = var4 + this.radius * this.dir;
        if (this.spr != null) {
            var32 = this.spr.y;
        } else {
            var32 = (this.cy + this.yr) * 24.0;
        }
        fx2.sparkBomb(var29, var32 - this.hei, 16745984);
        if (this.prevDir != this.dir) {
            this.prevDir = this.dir;
            var cd2: tool.Cooldown = this.cd;
            var var45: Float = Math.ffloor(0.05 * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(364904448);
            if (get2 == null || var45 >= get2.frames || !false) {
                if (var45 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var45;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(364904448, var45);
                        cd2.fastCheck.set(364904448, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
        }
        if (!this.cd.fastCheck.exists(364904448)) {
            this._level.fx.tailLine(this, 10810879, 0.75, 2.0, 0.75, this.radius * this.dir, -this.radius);
        }
    }

    public override function getCLID(): Int {
        return en.gr.Ice.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.prevDir = 0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.gr.Ice.__eclids;
    }

    public override dynamic function onTrigger(): Void {
        var var15: String = "";
        var var106: Null<Float>;
        var var146: Null<Float>;
        var item7: tool.InventItem;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var byId2: haxe.ds.StringMap<Dynamic>;
        var var186: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var commonProps2: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; };
        var explosionRange2: Null<Float>;
        var explosionRange3: Float;
        var item4: tool.InventItem;
        var dataAffix: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId3: haxe.ds.StringMap<Dynamic>;
        var var199: Null<Float>;
        var ratio: Float;
        var item8: tool.InventItem;
        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind6: tool.InventItemKind;
        var byId4: haxe.ds.StringMap<Dynamic>;
        var var225: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var propsPower: Dynamic;
        var var228: Float;
        var typeof2: Type.ValueType;
        var var340: String;
        var var52: Array<Float>;
        var var244: Float;
        var var55: Float;
        var seed2: Float;
        var var254: Float;
        var var266: Float;
        var var279: Float;
        var var297: Float;
        var var313: Float;
        var seed3: Float;
        var var321: Float;
        var atk: tool.atk.AttackData;
        var item5: tool.InventItem;
        var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind7: tool.InventItemKind;
        var byId5: haxe.ds.StringMap<Dynamic>;
        var var373: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var props2: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var duration4: Null<Float>;
        var var383: Int;
        var cx3: Int;
        var cx4: Float;
        var xr2: Float;
        var var387: Float;
        var eCx: Int;
        var eCx2: Float;
        var eXr: Float;
        var var438: Null<Float>;
        var var471: Float;
        var var600: String;
        var var483: Array<Float>;
        var var496: Float;
        var var505: Float;
        var var510: Float;
        var var523: Float;
        var var539: Float;
        var var557: Float;
        var var573: Float;
        var var581: Float;
        var var618: Bool;
        var var651: Float;
        var var653: Float;
        var cx5: Int;
        var cx6: Float;
        var xr3: Float;
        var var658: Float;
        var cx7: Int;
        var cx8: Float;
        var xr4: Float;
        var var663: Float;
        var cy3: Int;
        var cy4: Float;
        var yr2: Float;
        var var667: Float;
        var hei2: Float;
        var var669: Float;
        var cy5: Int;
        var cy6: Float;
        var yr3: Float;
        var var673: Float;
        var hei3: Float;
        var var676: Float;
        var var682: Float;
        var var684: Bool;
        var var747: Null<Float>;
        var var811: Null<Float>;
        var var871: Null<Float>;
        var th: tool.TargetHelper = this._team.get_targetHelper().init(this);
        th.filterUntargetables();
        th.filterBySight(null, false, null);
        var item3: tool.InventItem = this.item;
        if (item3._itemData == null) {
            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind3: tool.InventItemKind = item3.kind;
            switch (kind3) {
                case Weapon(enumParam892):
                    var15 = enumParam892;
                case Active(enumParam893):
                    var15 = enumParam893;
                case Talisman(enumParam894):
                    var15 = enumParam894;
                case BagItem(enumParam895):
                    var15 = enumParam895;
                case __D_Passive:
                    var15 = null;
                case Consumable(enumParam896):
                    var15 = enumParam896;
                case PreciousLoot(enumParam897):
                    var15 = enumParam897;
                case Meta(enumParam898):
                    var15 = enumParam898;
                case Perk(enumParam899):
                    var15 = enumParam899;
                case Skin(enumParam900):
                    var15 = enumParam900;
                case Head(enumParam901):
                    var15 = enumParam901;
                case Aspect(enumParam902):
                    var15 = enumParam902;
                case BossRushStatueUnlock(enumParam903):
                    var15 = enumParam903;
            }
            item3._itemData = dataItem2.byId.get(var15);
        }
        var commonPropsExplosionRange: Float = cast(item3._itemData.commonProps.explosionRange, Float);
        if (this.item.hasAffix("BiggerExplosion")) {
            var106 = (cast Data.affix.byId.get("BiggerExplosion") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.prct;
        } else {
            var106 = cast 1;
        }
        th.filterByGrenadeDistance(commonPropsExplosionRange * cast(var106, Float), null);
        var cx2: Int = this.cx;
        var cy2: Int = this.cy;
        var item6: tool.InventItem = this.item;
        if (item6._itemData == null) {
            var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind4: tool.InventItemKind = item6.kind;
            switch (kind4) {
                case Weapon(enumParam904):
                    var15 = enumParam904;
                case Active(enumParam905):
                    var15 = enumParam905;
                case Talisman(enumParam906):
                    var15 = enumParam906;
                case BagItem(enumParam907):
                    var15 = enumParam907;
                case __D_Passive:
                    var15 = null;
                case Consumable(enumParam908):
                    var15 = enumParam908;
                case PreciousLoot(enumParam909):
                    var15 = enumParam909;
                case Meta(enumParam910):
                    var15 = enumParam910;
                case Perk(enumParam911):
                    var15 = enumParam911;
                case Skin(enumParam912):
                    var15 = enumParam912;
                case Head(enumParam913):
                    var15 = enumParam913;
                case Aspect(enumParam914):
                    var15 = enumParam914;
                case BossRushStatueUnlock(enumParam915):
                    var15 = enumParam915;
            }
            item6._itemData = dataItem3.byId.get(var15);
        }
        var commonPropsExplosionRange2: Float = cast(item6._itemData.commonProps.explosionRange, Float);
        if (this.item.hasAffix("BiggerExplosion")) {
            var146 = (cast Data.affix.byId.get("BiggerExplosion") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.prct;
        } else {
            var146 = cast 1;
        }
        Bresenham.iterateDisc(cx2, cy2, Std.int(commonPropsExplosionRange2 * cast(var146, Float)), function(x: Int, y: Int) {
        var var4: LevelMap;
        var dataItem2: LevelMap;
        var var61: Bool;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var23: String = "";
        if (this._level == null) {
            var4 = null;
        } else {
            var4 = this._level.map;
        }
        if (x < 0 || x >= var4.wid || y + 1 < 0 || y + 1 >= var4.hei || var4.collisions[x + (y + 1) * var4.wid] & 1 != 0) {
            if (this._level == null) {
                dataItem2 = null;
            } else {
                dataItem2 = this._level.map;
            }
            var61 = !(x < 0 || x >= dataItem2.wid || y < 0 || y >= dataItem2.hei || dataItem2.collisions[x + y * dataItem2.wid] & 1 != 0);
        } else {
            var61 = false;
        }
        if (var61 && this.sightCheckCase(x, y, false, null)) {
            var var63: pr.Level = this._level;
            var arg0Item: tool.InventItem = this.item;
            if (arg0Item._itemData == null) {
                dataItem = Data.item;
                kind2 = arg0Item.kind;
                switch (kind2) {
                    case Weapon(enumParam81):
                        var23 = enumParam81;
                    case Active(enumParam82):
                        var23 = enumParam82;
                    case Talisman(enumParam83):
                        var23 = enumParam83;
                    case BagItem(enumParam84):
                        var23 = enumParam84;
                    case __D_Passive:
                        var23 = null;
                    case Consumable(enumParam85):
                        var23 = enumParam85;
                    case PreciousLoot(enumParam86):
                        var23 = enumParam86;
                    case Meta(enumParam87):
                        var23 = enumParam87;
                    case Perk(enumParam88):
                        var23 = enumParam88;
                    case Skin(enumParam89):
                        var23 = enumParam89;
                    case Head(enumParam90):
                        var23 = enumParam90;
                    case Aspect(enumParam91):
                        var23 = enumParam91;
                    case BossRushStatueUnlock(enumParam92):
                        var23 = enumParam92;
                }
                arg0Item._itemData = dataItem.byId.get(var23);
            }
            var63.addTickAreaAffectS(x, y, 92, cast(arg0Item._itemData.props.duration, Float), 0.0);
        }
    });
        var var31: Array<Entity> = ([] : Array<Entity>);
        for (var36 in th.currents) {
            if (!var36.out) {
                var31.push(var36.e);
            }
        }
        var targets: Array<Entity> = var31;
        for (e in targets) {
            item7 = this.item;
            if (item7._itemData == null) {
                dataItem4 = Data.item;
                kind5 = item7.kind;
                switch (kind5) {
                    case Weapon(enumParam916):
                        var15 = enumParam916;
                    case Active(enumParam917):
                        var15 = enumParam917;
                    case Talisman(enumParam918):
                        var15 = enumParam918;
                    case BagItem(enumParam919):
                        var15 = enumParam919;
                    case __D_Passive:
                        var15 = null;
                    case Consumable(enumParam920):
                        var15 = enumParam920;
                    case PreciousLoot(enumParam921):
                        var15 = enumParam921;
                    case Meta(enumParam922):
                        var15 = enumParam922;
                    case Perk(enumParam923):
                        var15 = enumParam923;
                    case Skin(enumParam924):
                        var15 = enumParam924;
                    case Head(enumParam925):
                        var15 = enumParam925;
                    case Aspect(enumParam926):
                        var15 = enumParam926;
                    case BossRushStatueUnlock(enumParam927):
                        var15 = enumParam927;
                }
                byId2 = dataItem4.byId;
                item7._itemData = dataItem4.byId.get(var15);
            }
            var186 = item7._itemData;
            commonProps2 = item7._itemData.commonProps;
            explosionRange2 = commonProps2.explosionRange;
            explosionRange3 = cast(commonProps2.explosionRange, Float);
            item4 = this.item;
            if (this.item.hasAffix("BiggerExplosion")) {
                dataAffix = Data.affix;
                byId3 = dataAffix.byId;
                var199 = (cast dataAffix.byId.get("BiggerExplosion") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.prct;
            } else {
                var199 = cast 1;
            }
            ratio = super.getIntensityFromDist(e, explosionRange3 * cast(var199, Float));
            item8 = this.item;
            if (item8._itemData == null) {
                dataItem5 = Data.item;
                kind6 = item8.kind;
                switch (kind6) {
                    case Weapon(enumParam928):
                        var15 = enumParam928;
                    case Active(enumParam929):
                        var15 = enumParam929;
                    case Talisman(enumParam930):
                        var15 = enumParam930;
                    case BagItem(enumParam931):
                        var15 = enumParam931;
                    case __D_Passive:
                        var15 = null;
                    case Consumable(enumParam932):
                        var15 = enumParam932;
                    case PreciousLoot(enumParam933):
                        var15 = enumParam933;
                    case Meta(enumParam934):
                        var15 = enumParam934;
                    case Perk(enumParam935):
                        var15 = enumParam935;
                    case Skin(enumParam936):
                        var15 = enumParam936;
                    case Head(enumParam937):
                        var15 = enumParam937;
                    case Aspect(enumParam938):
                        var15 = enumParam938;
                    case BossRushStatueUnlock(enumParam939):
                        var15 = enumParam939;
                }
                byId4 = dataItem5.byId;
                item8._itemData = dataItem5.byId.get(var15);
            }
            var225 = item8._itemData;
            propsPower = item8._itemData.props.power;
            if (propsPower == null) {
                var228 = 0.0;
            } else {
                typeof2 = Type.typeof(propsPower);
                switch (typeof2) {
                    case TInt, TFloat:
                        var228 = cast(propsPower, Float);
                    case TBool:
                        var228 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                    case TClass(var49):
                        if (var49 != hl.types.ArrayBase) {
                            if (var49 != String) {
                                var228 = 0.0;
                            } else {
                                if (propsPower == null) {
                                    var340 = null;
                                } else {
                                    var340 = Std.string(propsPower);
                                }
                                var15 = var340.substr(1, 999);
                                var228 = cast(Std.parseInt("0x" + var15), Int);
                            }
                        } else {
                            var52 = propsPower;
                            if (var52.length == 1) {
                                if (!false && !Cdb.NO_RANDOM) {
                                    var244 = var52[0];
                                    if (null == null) {
                                        var55 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        seed2 = null.seed;
                                        var254 = (null.seed * 16807.0) % 2147483647.0;
                                        null.seed = var254;
                                        var55 = 0.9 + ((Std.int(var254) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var266 = var244 * var55;
                                    if (Type.typeof(var52[0]) == Type.ValueType.TInt) {
                                        var279 = Std.int((var266 > 0.0 ? var266 + 0.5 : (var266 < 0.0 ? var266 - 0.5 : 0.0)));
                                    } else {
                                        var279 = var266;
                                    }
                                    var228 = var279;
                                } else {
                                    var228 = var52[0];
                                }
                            } else {
                                if (false) {
                                    var228 = (var52[0] + var52[1]) * 0.5;
                                } else {
                                    if (null == null) {
                                        var297 = var52[0];
                                        var228 = var297 + Math.random() * (var52[1] - var297);
                                    } else {
                                        var313 = var52[0];
                                        seed3 = null.seed;
                                        var321 = (null.seed * 16807.0) % 2147483647.0;
                                        null.seed = var321;
                                        var228 = var313 + ((Std.int(var321) & 1073741823) : Int) % 10007 / 10007.0 * (var52[1] - var313);
                                    }
                                }
                            }
                        }
                    default:
                        var228 = 0.0;
                }
            }
            atk = tool.atk.AttackUtils.createFromHeroGrenade(this, var228 * ratio);
            tool.atk.AttackUtils.hit(atk, e);
            if (atk.isSuccess()) {
                item5 = this.item;
                if (item5._itemData == null) {
                    dataItem6 = Data.item;
                    kind7 = item5.kind;
                    switch (kind7) {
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
                    byId5 = dataItem6.byId;
                    item5._itemData = dataItem6.byId.get(var15);
                }
                var373 = item5._itemData;
                props2 = item5._itemData.props;
                duration4 = props2.duration;
                e.setAffectS(23, cast(props2.duration, Float) * e.getDiminishingFactor(16, 3, 30, null), 0.0, null);
                if (e.hasGravity) {
                    if (e == null) {
                        var383 = this.dir;
                    } else {
                        cx3 = this.cx;
                        cx4 = this.cx;
                        xr2 = this.xr;
                        var387 = cx4 + this.xr;
                        eCx = e.cx;
                        eCx2 = e.cx;
                        eXr = e.xr;
                        var383 = ((eCx2 + e.xr) * 24.0 < var387 * 24.0 ? -1 : 1);
                    }
                    e.bump(0.5 * var383 * ratio, ratio * -0.5, null);
                }
            }
        }
        var item9: tool.InventItem = this.item;
        if (item9._itemData == null) {
            var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind8: tool.InventItemKind = item9.kind;
            switch (kind8) {
                case Weapon(enumParam952):
                    var15 = enumParam952;
                case Active(enumParam953):
                    var15 = enumParam953;
                case Talisman(enumParam954):
                    var15 = enumParam954;
                case BagItem(enumParam955):
                    var15 = enumParam955;
                case __D_Passive:
                    var15 = null;
                case Consumable(enumParam956):
                    var15 = enumParam956;
                case PreciousLoot(enumParam957):
                    var15 = enumParam957;
                case Meta(enumParam958):
                    var15 = enumParam958;
                case Perk(enumParam959):
                    var15 = enumParam959;
                case Skin(enumParam960):
                    var15 = enumParam960;
                case Head(enumParam961):
                    var15 = enumParam961;
                case Aspect(enumParam962):
                    var15 = enumParam962;
                case BossRushStatueUnlock(enumParam963):
                    var15 = enumParam963;
            }
            item9._itemData = dataItem7.byId.get(var15);
        }
        var commonPropsExplosionRange3: Float = cast(item9._itemData.commonProps.explosionRange, Float);
        if (this.item.hasAffix("BiggerExplosion")) {
            var438 = (cast Data.affix.byId.get("BiggerExplosion") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.prct;
        } else {
            var438 = cast 1;
        }
        var var442: Float = commonPropsExplosionRange3 * cast(var438, Float);
        var item10: tool.InventItem = this.item;
        if (item10._itemData == null) {
            var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind9: tool.InventItemKind = item10.kind;
            switch (kind9) {
                case Weapon(enumParam964):
                    var15 = enumParam964;
                case Active(enumParam965):
                    var15 = enumParam965;
                case Talisman(enumParam966):
                    var15 = enumParam966;
                case BagItem(enumParam967):
                    var15 = enumParam967;
                case __D_Passive:
                    var15 = null;
                case Consumable(enumParam968):
                    var15 = enumParam968;
                case PreciousLoot(enumParam969):
                    var15 = enumParam969;
                case Meta(enumParam970):
                    var15 = enumParam970;
                case Perk(enumParam971):
                    var15 = enumParam971;
                case Skin(enumParam972):
                    var15 = enumParam972;
                case Head(enumParam973):
                    var15 = enumParam973;
                case Aspect(enumParam974):
                    var15 = enumParam974;
                case BossRushStatueUnlock(enumParam975):
                    var15 = enumParam975;
            }
            item10._itemData = dataItem8.byId.get(var15);
        }
        var propsPower2: Dynamic = item10._itemData.props.power;
        if (propsPower2 == null) {
            var471 = 0.0;
        } else {
            var typeof3: Type.ValueType = Type.typeof(propsPower2);
            switch (typeof3) {
                case TInt, TFloat:
                    var471 = cast(propsPower2, Float);
                case TBool:
                    var471 = (cast(propsPower2, Bool) == true ? 1.0 : 0.0);
                case TClass(var479):
                    if (var479 != hl.types.ArrayBase) {
                        if (var479 != String) {
                            var471 = 0.0;
                        } else {
                            if (propsPower2 == null) {
                                var600 = null;
                            } else {
                                var600 = Std.string(propsPower2);
                            }
                            var15 = var600.substr(1, 999);
                            var471 = cast(Std.parseInt("0x" + var15), Int);
                        }
                    } else {
                        var483 = propsPower2;
                        if (var483.length == 1) {
                            if (!false && !Cdb.NO_RANDOM) {
                                var496 = var483[0];
                                if (null == null) {
                                    var505 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var510 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var510;
                                    var505 = 0.9 + ((Std.int(var510) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var523 = var496 * var505;
                                if (Type.typeof(var483[0]) == Type.ValueType.TInt) {
                                    var539 = Std.int((var523 > 0.0 ? var523 + 0.5 : (var523 < 0.0 ? var523 - 0.5 : 0.0)));
                                } else {
                                    var539 = var523;
                                }
                                var471 = var539;
                            } else {
                                var471 = var483[0];
                            }
                        } else {
                            if (false) {
                                var471 = (var483[0] + var483[1]) * 0.5;
                            } else {
                                if (null == null) {
                                    var557 = var483[0];
                                    var471 = var557 + Math.random() * (var483[1] - var557);
                                } else {
                                    var573 = var483[0];
                                    var581 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var581;
                                    var471 = var573 + ((Std.int(var581) & 1073741823) : Int) % 10007 / 10007.0 * (var483[1] - var573);
                                }
                            }
                        }
                    }
                default:
                    var471 = 0.0;
            }
        }
        if (!(0.0 >= var471) && this._level != null) {
            var var69: Null<Int> = 5;
            var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this._level.map.infos.flagsProps;
            if (null != null) {
                var618 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
            } else {
                if (null != null) {
                    var618 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (var69 != null) {
                        var618 = infosFlagsProps.gameplayFlags & 1 << cast(var69, Int) != 0;
                    } else {
                        if (null != null) {
                            var618 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                        } else {
                            var618 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                        }
                    }
                }
            }
            if (var618) {
                for (var647 in this._level.listCurrentQuadElements) {
                    if (var647 == null) {
                        var651 = 99999.0;
                    } else {
                        if (var647 == null) {
                            var653 = 99999.0;
                        } else {
                            cx5 = this.cx;
                            cx6 = this.cx;
                            xr3 = this.xr;
                            var658 = cx6 + this.xr;
                            cx7 = var647.cx;
                            cx8 = var647.cx;
                            xr4 = var647.xr;
                            var663 = var658 - (cx8 + var647.xr);
                            cy3 = this.cy;
                            cy4 = this.cy;
                            yr2 = this.yr;
                            var667 = cy4 + this.yr;
                            hei2 = this.hei;
                            var669 = var667 - 0.020833333333333332 * this.hei;
                            cy5 = var647.cy;
                            cy6 = var647.cy;
                            yr3 = var647.yr;
                            var673 = cy6 + var647.yr;
                            hei3 = var647.hei;
                            var676 = var669 - (var673 - 0.020833333333333332 * var647.hei);
                            var653 = var663 * var663 + var676 * var676;
                        }
                        var651 = Math.sqrt(var653);
                    }
                    if (var651 < var442) {
                        var682 = var471 * super.getIntensityFromDist(var647, var442);
                        if (var682 <= 0.0) {
                            continue;
                        }
                        var684 = true;
                        if (this.parent != null) {
                            var684 = Std.is(this.parent, en.Hero);
                        }
                        if (var684) {
                            tool.atk.AttackUtils.createFromHeroAndHit(this.parent, var682, null, var647);
                        } else {
                            tool.atk.AttackUtils.createFromMobAndHit(this.parent, var682, null, var647);
                        }
                    }
                }
            }
        }
        var var693: pr.Level = this._level;
        var var697: Float = this.cx + this.xr;
        var var709: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        var item11: tool.InventItem = this.item;
        if (item11._itemData == null) {
            var dataItem9: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind10: tool.InventItemKind = item11.kind;
            switch (kind10) {
                case Weapon(enumParam976):
                    var15 = enumParam976;
                case Active(enumParam977):
                    var15 = enumParam977;
                case Talisman(enumParam978):
                    var15 = enumParam978;
                case BagItem(enumParam979):
                    var15 = enumParam979;
                case __D_Passive:
                    var15 = null;
                case Consumable(enumParam980):
                    var15 = enumParam980;
                case PreciousLoot(enumParam981):
                    var15 = enumParam981;
                case Meta(enumParam982):
                    var15 = enumParam982;
                case Perk(enumParam983):
                    var15 = enumParam983;
                case Skin(enumParam984):
                    var15 = enumParam984;
                case Head(enumParam985):
                    var15 = enumParam985;
                case Aspect(enumParam986):
                    var15 = enumParam986;
                case BossRushStatueUnlock(enumParam987):
                    var15 = enumParam987;
            }
            item11._itemData = dataItem9.byId.get(var15);
        }
        var commonPropsExplosionRange4: Float = cast(item11._itemData.commonProps.explosionRange, Float);
        if (this.item.hasAffix("BiggerExplosion")) {
            var747 = (cast Data.affix.byId.get("BiggerExplosion") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.prct;
        } else {
            var747 = cast 1;
        }
        FlashLight.create(var693, var697 * 24.0, var709, 7625956, commonPropsExplosionRange4 * cast(var747, Float) * 24.0 * 1.3, 2.5, 1.5, null);
        var fx2: Fx = this._level.fx;
        var var762: Float = this.cx + this.xr;
        var var774: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        var item12: tool.InventItem = this.item;
        if (item12._itemData == null) {
            var dataItem10: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind11: tool.InventItemKind = item12.kind;
            switch (kind11) {
                case Weapon(enumParam988):
                    var15 = enumParam988;
                case Active(enumParam989):
                    var15 = enumParam989;
                case Talisman(enumParam990):
                    var15 = enumParam990;
                case BagItem(enumParam991):
                    var15 = enumParam991;
                case __D_Passive:
                    var15 = null;
                case Consumable(enumParam992):
                    var15 = enumParam992;
                case PreciousLoot(enumParam993):
                    var15 = enumParam993;
                case Meta(enumParam994):
                    var15 = enumParam994;
                case Perk(enumParam995):
                    var15 = enumParam995;
                case Skin(enumParam996):
                    var15 = enumParam996;
                case Head(enumParam997):
                    var15 = enumParam997;
                case Aspect(enumParam998):
                    var15 = enumParam998;
                case BossRushStatueUnlock(enumParam999):
                    var15 = enumParam999;
            }
            item12._itemData = dataItem10.byId.get(var15);
        }
        var commonPropsExplosionRange5: Float = cast(item12._itemData.commonProps.explosionRange, Float);
        if (this.item.hasAffix("BiggerExplosion")) {
            var811 = (cast Data.affix.byId.get("BiggerExplosion") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.prct;
        } else {
            var811 = cast 1;
        }
        fx2.frostNova(var762 * 24.0, var774, commonPropsExplosionRange5 * cast(var811, Float) * 24.0, null);
        var fx3: Fx = this._level.fx;
        var var823: Float = this.cx + this.xr;
        var var835: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        var item13: tool.InventItem = this.item;
        if (item13._itemData == null) {
            var dataItem11: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind12: tool.InventItemKind = item13.kind;
            switch (kind12) {
                case Weapon(enumParam1000):
                    var15 = enumParam1000;
                case Active(enumParam1001):
                    var15 = enumParam1001;
                case Talisman(enumParam1002):
                    var15 = enumParam1002;
                case BagItem(enumParam1003):
                    var15 = enumParam1003;
                case __D_Passive:
                    var15 = null;
                case Consumable(enumParam1004):
                    var15 = enumParam1004;
                case PreciousLoot(enumParam1005):
                    var15 = enumParam1005;
                case Meta(enumParam1006):
                    var15 = enumParam1006;
                case Perk(enumParam1007):
                    var15 = enumParam1007;
                case Skin(enumParam1008):
                    var15 = enumParam1008;
                case Head(enumParam1009):
                    var15 = enumParam1009;
                case Aspect(enumParam1010):
                    var15 = enumParam1010;
                case BossRushStatueUnlock(enumParam1011):
                    var15 = enumParam1011;
            }
            item13._itemData = dataItem11.byId.get(var15);
        }
        var commonPropsExplosionRange6: Float = cast(item13._itemData.commonProps.explosionRange, Float);
        if (this.item.hasAffix("BiggerExplosion")) {
            var871 = (cast Data.affix.byId.get("BiggerExplosion") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.prct;
        } else {
            var871 = cast 1;
        }
        fx3.deflagration(var823 * 24.0, var835, commonPropsExplosionRange6 * cast(var871, Float) * 24.0, 300543, 4871097);
        this._level.viewport.shakeS(0.5, 0.5, 1.0);
    }
}
