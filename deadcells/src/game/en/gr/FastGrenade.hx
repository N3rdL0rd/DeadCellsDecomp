// This file has been completely decompiled.
package en.gr;

import tool.Cooldown.Weapon;
import en.Active;
class FastGrenade extends en.gr.GrenadeSkill {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.gr.FastGrenade);
    public static var __eclids: Array<Int> = [17740, 27854, 27931, 38538];

    public var prevDir: Int;

    public function new(h: en.Hero, i: tool.InventItem) {
        this.prevDir = 0;
        super(h, i);
        this.triggerOnTouchOpponent = true;
        this.color = null;
        this.hei = 18.0;
        this.radius = this.hei * 0.5;
    }

    public override function init(): Void {
        super.init();
        this.explodeSound = (cast hxd.Res.get_loader().loadCache("sfx/active/active_grenade_explo.wav", hxd.res.Sound) : hxd.res.Sound);
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "infantryGrenade", 0.5, cast 1, Const.DP_FOREGROUND, null, null, null);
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
            if (get2 == null || !(var45 < get2.frames) || !false) {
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
            this._level.fx.tailLine(this, 16745984, 0.75, 2.0, 0.75, this.radius * this.dir, -this.radius);
        }
    }

    public override function getCLID(): Int {
        return en.gr.FastGrenade.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.prevDir = 0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.gr.FastGrenade.__eclids;
    }

    public override dynamic function onTrigger(): Void {
        var var15: String = "";
        var var97: Null<Float>;
        var item4: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var136: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var commonProps2: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; };
        var explosionRange2: Null<Float>;
        var explosionRange3: Float;
        var var149: Null<Float>;
        var ratio: Float;
        var item5: tool.InventItem;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var var176: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var propsPower: Dynamic;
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
        var var303: Int;
        var var357: Null<Float>;
        var var390: Float;
        var var519: String;
        var var402: Array<Float>;
        var var415: Float;
        var var424: Float;
        var var429: Float;
        var var442: Float;
        var var458: Float;
        var var476: Float;
        var var492: Float;
        var var500: Float;
        var var537: Bool;
        var var570: Float;
        var var572: Float;
        var var582: Float;
        var var595: Float;
        var var601: Float;
        var var603: Bool;
        var var666: Null<Float>;
        var var729: Null<Float>;
        var th: tool.TargetHelper = this._team.get_targetHelper().init(this);
        th.filterUntargetables();
        th.filterBySight(null, false, null);
        var item3: tool.InventItem = this.item;
        if (item3._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item3.kind;
            switch (kind2) {
                case Weapon(enumParam749):
                    var15 = enumParam749;
                case Active(enumParam750):
                    var15 = enumParam750;
                case Talisman(enumParam751):
                    var15 = enumParam751;
                case BagItem(enumParam752):
                    var15 = enumParam752;
                case __D_Passive:
                    var15 = null;
                case Consumable(enumParam753):
                    var15 = enumParam753;
                case PreciousLoot(enumParam754):
                    var15 = enumParam754;
                case Meta(enumParam755):
                    var15 = enumParam755;
                case Perk(enumParam756):
                    var15 = enumParam756;
                case Skin(enumParam757):
                    var15 = enumParam757;
                case Head(enumParam758):
                    var15 = enumParam758;
                case Aspect(enumParam759):
                    var15 = enumParam759;
                case BossRushStatueUnlock(enumParam760):
                    var15 = enumParam760;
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
            item4 = this.item;
            if (item4._itemData == null) {
                dataItem2 = Data.item;
                kind3 = item4.kind;
                switch (kind3) {
                    case Weapon(enumParam761):
                        var15 = enumParam761;
                    case Active(enumParam762):
                        var15 = enumParam762;
                    case Talisman(enumParam763):
                        var15 = enumParam763;
                    case BagItem(enumParam764):
                        var15 = enumParam764;
                    case __D_Passive:
                        var15 = null;
                    case Consumable(enumParam765):
                        var15 = enumParam765;
                    case PreciousLoot(enumParam766):
                        var15 = enumParam766;
                    case Meta(enumParam767):
                        var15 = enumParam767;
                    case Perk(enumParam768):
                        var15 = enumParam768;
                    case Skin(enumParam769):
                        var15 = enumParam769;
                    case Head(enumParam770):
                        var15 = enumParam770;
                    case Aspect(enumParam771):
                        var15 = enumParam771;
                    case BossRushStatueUnlock(enumParam772):
                        var15 = enumParam772;
                }
                item4._itemData = dataItem2.byId.get(var15);
            }
            var136 = item4._itemData;
            commonProps2 = item4._itemData.commonProps;
            explosionRange2 = commonProps2.explosionRange;
            explosionRange3 = cast(commonProps2.explosionRange, Float);
            if (this.item.hasAffix("BiggerExplosion")) {
                var149 = (cast Data.affix.byId.get("BiggerExplosion") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.prct;
            } else {
                var149 = cast 1;
            }
            ratio = super.getIntensityFromDist(e, explosionRange3 * cast(var149, Float));
            item5 = this.item;
            if (item5._itemData == null) {
                dataItem3 = Data.item;
                kind4 = item5.kind;
                switch (kind4) {
                    case Weapon(enumParam773):
                        var15 = enumParam773;
                    case Active(enumParam774):
                        var15 = enumParam774;
                    case Talisman(enumParam775):
                        var15 = enumParam775;
                    case BagItem(enumParam776):
                        var15 = enumParam776;
                    case __D_Passive:
                        var15 = null;
                    case Consumable(enumParam777):
                        var15 = enumParam777;
                    case PreciousLoot(enumParam778):
                        var15 = enumParam778;
                    case Meta(enumParam779):
                        var15 = enumParam779;
                    case Perk(enumParam780):
                        var15 = enumParam780;
                    case Skin(enumParam781):
                        var15 = enumParam781;
                    case Head(enumParam782):
                        var15 = enumParam782;
                    case Aspect(enumParam783):
                        var15 = enumParam783;
                    case BossRushStatueUnlock(enumParam784):
                        var15 = enumParam784;
                }
                item5._itemData = dataItem3.byId.get(var15);
            }
            var176 = item5._itemData;
            propsPower = item5._itemData.props.power;
            if (propsPower == null) {
                var179 = 0.0;
            } else {
                typeof2 = Type.typeof(propsPower);
                switch (typeof2) {
                    case TInt, TFloat:
                        var179 = cast(propsPower, Float);
                    case TBool:
                        var179 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                    case TClass(var44):
                        if (var44 != hl.types.ArrayBase) {
                            if (var44 != String) {
                                var179 = 0.0;
                            } else {
                                if (propsPower == null) {
                                    var291 = null;
                                } else {
                                    var291 = Std.string(propsPower);
                                }
                                var15 = var291.substr(1, 999);
                                var179 = cast(Std.parseInt("0x" + var15), Int);
                            }
                        } else {
                            var47 = propsPower;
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
            if (atk.isSuccess()) {
                if (e == null) {
                    var303 = this.dir;
                } else {
                    var303 = ((e.cx + e.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                }
                e.bump(0.4 * var303 * ratio, ratio * -0.2, null);
            }
        }
        var item6: tool.InventItem = this.item;
        if (item6._itemData == null) {
            var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind5: tool.InventItemKind = item6.kind;
            switch (kind5) {
                case Weapon(enumParam785):
                    var15 = enumParam785;
                case Active(enumParam786):
                    var15 = enumParam786;
                case Talisman(enumParam787):
                    var15 = enumParam787;
                case BagItem(enumParam788):
                    var15 = enumParam788;
                case __D_Passive:
                    var15 = null;
                case Consumable(enumParam789):
                    var15 = enumParam789;
                case PreciousLoot(enumParam790):
                    var15 = enumParam790;
                case Meta(enumParam791):
                    var15 = enumParam791;
                case Perk(enumParam792):
                    var15 = enumParam792;
                case Skin(enumParam793):
                    var15 = enumParam793;
                case Head(enumParam794):
                    var15 = enumParam794;
                case Aspect(enumParam795):
                    var15 = enumParam795;
                case BossRushStatueUnlock(enumParam796):
                    var15 = enumParam796;
            }
            item6._itemData = dataItem4.byId.get(var15);
        }
        var commonPropsExplosionRange2: Float = cast(item6._itemData.commonProps.explosionRange, Float);
        if (this.item.hasAffix("BiggerExplosion")) {
            var357 = (cast Data.affix.byId.get("BiggerExplosion") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.prct;
        } else {
            var357 = cast 1;
        }
        var var361: Float = commonPropsExplosionRange2 * cast(var357, Float);
        var item7: tool.InventItem = this.item;
        if (item7._itemData == null) {
            var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind6: tool.InventItemKind = item7.kind;
            switch (kind6) {
                case Weapon(enumParam797):
                    var15 = enumParam797;
                case Active(enumParam798):
                    var15 = enumParam798;
                case Talisman(enumParam799):
                    var15 = enumParam799;
                case BagItem(enumParam800):
                    var15 = enumParam800;
                case __D_Passive:
                    var15 = null;
                case Consumable(enumParam801):
                    var15 = enumParam801;
                case PreciousLoot(enumParam802):
                    var15 = enumParam802;
                case Meta(enumParam803):
                    var15 = enumParam803;
                case Perk(enumParam804):
                    var15 = enumParam804;
                case Skin(enumParam805):
                    var15 = enumParam805;
                case Head(enumParam806):
                    var15 = enumParam806;
                case Aspect(enumParam807):
                    var15 = enumParam807;
                case BossRushStatueUnlock(enumParam808):
                    var15 = enumParam808;
            }
            item7._itemData = dataItem5.byId.get(var15);
        }
        var propsPower2: Dynamic = item7._itemData.props.power;
        if (propsPower2 == null) {
            var390 = 0.0;
        } else {
            var typeof3: Type.ValueType = Type.typeof(propsPower2);
            switch (typeof3) {
                case TInt, TFloat:
                    var390 = cast(propsPower2, Float);
                case TBool:
                    var390 = (cast(propsPower2, Bool) == true ? 1.0 : 0.0);
                case TClass(var398):
                    if (var398 != hl.types.ArrayBase) {
                        if (var398 != String) {
                            var390 = 0.0;
                        } else {
                            if (propsPower2 == null) {
                                var519 = null;
                            } else {
                                var519 = Std.string(propsPower2);
                            }
                            var15 = var519.substr(1, 999);
                            var390 = cast(Std.parseInt("0x" + var15), Int);
                        }
                    } else {
                        var402 = propsPower2;
                        if (var402.length == 1) {
                            if (!false && !Cdb.NO_RANDOM) {
                                var415 = var402[0];
                                if (null == null) {
                                    var424 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var429 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var429;
                                    var424 = 0.9 + ((Std.int(var429) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var442 = var415 * var424;
                                if (Type.typeof(var402[0]) == Type.ValueType.TInt) {
                                    var458 = Std.int((var442 > 0.0 ? var442 + 0.5 : (var442 < 0.0 ? var442 - 0.5 : 0.0)));
                                } else {
                                    var458 = var442;
                                }
                                var390 = var458;
                            } else {
                                var390 = var402[0];
                            }
                        } else {
                            if (false) {
                                var390 = (var402[0] + var402[1]) * 0.5;
                            } else {
                                if (null == null) {
                                    var476 = var402[0];
                                    var390 = var476 + Math.random() * (var402[1] - var476);
                                } else {
                                    var492 = var402[0];
                                    var500 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var500;
                                    var390 = var492 + ((Std.int(var500) & 1073741823) : Int) % 10007 / 10007.0 * (var402[1] - var492);
                                }
                            }
                        }
                    }
                default:
                    var390 = 0.0;
            }
        }
        if (!(0.0 >= var390) && this._level != null) {
            var var60: Null<Int> = 5;
            var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this._level.map.infos.flagsProps;
            if (null != null) {
                var537 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
            } else {
                if (null != null) {
                    var537 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (var60 != null) {
                        var537 = infosFlagsProps.gameplayFlags & 1 << cast(var60, Int) != 0;
                    } else {
                        if (null != null) {
                            var537 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                        } else {
                            var537 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                        }
                    }
                }
            }
            if (var537) {
                for (var566 in this._level.listCurrentQuadElements) {
                    if (var566 == null) {
                        var570 = 99999.0;
                    } else {
                        if (var566 == null) {
                            var572 = 99999.0;
                        } else {
                            var582 = this.cx + this.xr - (var566.cx + var566.xr);
                            var595 = this.cy + this.yr - 0.020833333333333332 * this.hei - (var566.cy + var566.yr - 0.020833333333333332 * var566.hei);
                            var572 = var582 * var582 + var595 * var595;
                        }
                        var570 = Math.sqrt(var572);
                    }
                    if (var570 < var361) {
                        var601 = var390 * super.getIntensityFromDist(var566, var361);
                        if (var601 <= 0.0) {
                            continue;
                        }
                        var603 = true;
                        if (this.parent != null) {
                            var603 = Std.is(this.parent, en.Hero);
                        }
                        if (var603) {
                            tool.atk.AttackUtils.createFromHeroAndHit(this.parent, var601, null, var566);
                        } else {
                            tool.atk.AttackUtils.createFromMobAndHit(this.parent, var601, null, var566);
                        }
                    }
                }
            }
        }
        var var612: pr.Level = this._level;
        var var616: Float = this.cx + this.xr;
        var var628: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        var item8: tool.InventItem = this.item;
        if (item8._itemData == null) {
            var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind7: tool.InventItemKind = item8.kind;
            switch (kind7) {
                case Weapon(enumParam809):
                    var15 = enumParam809;
                case Active(enumParam810):
                    var15 = enumParam810;
                case Talisman(enumParam811):
                    var15 = enumParam811;
                case BagItem(enumParam812):
                    var15 = enumParam812;
                case __D_Passive:
                    var15 = null;
                case Consumable(enumParam813):
                    var15 = enumParam813;
                case PreciousLoot(enumParam814):
                    var15 = enumParam814;
                case Meta(enumParam815):
                    var15 = enumParam815;
                case Perk(enumParam816):
                    var15 = enumParam816;
                case Skin(enumParam817):
                    var15 = enumParam817;
                case Head(enumParam818):
                    var15 = enumParam818;
                case Aspect(enumParam819):
                    var15 = enumParam819;
                case BossRushStatueUnlock(enumParam820):
                    var15 = enumParam820;
            }
            item8._itemData = dataItem6.byId.get(var15);
        }
        var commonPropsExplosionRange3: Float = cast(item8._itemData.commonProps.explosionRange, Float);
        if (this.item.hasAffix("BiggerExplosion")) {
            var666 = (cast Data.affix.byId.get("BiggerExplosion") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.prct;
        } else {
            var666 = cast 1;
        }
        FlashLight.create(var612, var616 * 24.0, var628, 7625956, commonPropsExplosionRange3 * cast(var666, Float) * 24.0 * 1.3, 2.5, 1.5, null);
        var fx2: Fx = this._level.fx;
        var var681: Float = this.cx + this.xr;
        var var693: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        var item9: tool.InventItem = this.item;
        if (item9._itemData == null) {
            var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind8: tool.InventItemKind = item9.kind;
            switch (kind8) {
                case Weapon(enumParam821):
                    var15 = enumParam821;
                case Active(enumParam822):
                    var15 = enumParam822;
                case Talisman(enumParam823):
                    var15 = enumParam823;
                case BagItem(enumParam824):
                    var15 = enumParam824;
                case __D_Passive:
                    var15 = null;
                case Consumable(enumParam825):
                    var15 = enumParam825;
                case PreciousLoot(enumParam826):
                    var15 = enumParam826;
                case Meta(enumParam827):
                    var15 = enumParam827;
                case Perk(enumParam828):
                    var15 = enumParam828;
                case Skin(enumParam829):
                    var15 = enumParam829;
                case Head(enumParam830):
                    var15 = enumParam830;
                case Aspect(enumParam831):
                    var15 = enumParam831;
                case BossRushStatueUnlock(enumParam832):
                    var15 = enumParam832;
            }
            item9._itemData = dataItem7.byId.get(var15);
        }
        var commonPropsExplosionRange4: Float = cast(item9._itemData.commonProps.explosionRange, Float);
        if (this.item.hasAffix("BiggerExplosion")) {
            var729 = (cast Data.affix.byId.get("BiggerExplosion") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.prct;
        } else {
            var729 = cast 1;
        }
        fx2.deflagration(var681 * 24.0, var693, commonPropsExplosionRange4 * cast(var729, Float) * 24.0, 300543, 4871097);
        this._level.viewport.shakeS(0.5, 0.5, 1.0);
    }
}
