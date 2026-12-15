// This file has been completely decompiled.
package pow;

import libs.MLib;
import libs.data.GetText;
import libs.gx.MathEx;
import libs.heaps.HParticle;
import libs.misc.Color;
import libs.misc.Lib;
import Power;
import tool.Cooldown.Weapon;
import en.Active;
class BubbleShieldPower extends Power {
    public static function createCounterBullet(owner: en.Hero, item: tool.InventItem, sourceAtk: tool.atk.AttackData, cBullet: en.Bullet): en.Bullet {
        var var39: Float;
        var var42: Float;
        var var14: Float;
        var var52: Float;
        var var64: Float;
        var var77: Float;
        var var80: Float;
        var var96: Float;
        var var104: Float;
        var ang: Float;
        var dir: Int;
        var var4: Array<Float> = [80.0];
        if (var4.length == 1) {
            if (Cdb.NO_RANDOM) {
                var39 = var4[0];
            } else {
                var42 = var4[0];
                if (null == null) {
                    var14 = 0.9 + Math.random() * 0.20000000000000007;
                } else {
                    var52 = (null.seed * 16807.0) % 2147483647.0;
                    null.seed = var52;
                    var14 = 0.9 + ((Std.int(var52) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                }
                var64 = var42 * var14;
                if (Type.typeof(var4[0]) == Type.ValueType.TInt) {
                    var77 = Std.int((var64 > 0.0 ? var64 + 0.5 : (var64 < 0.0 ? var64 - 0.5 : 0.0)));
                } else {
                    var77 = var64;
                }
                var39 = var77;
            }
        } else {
            if (null == null) {
                var80 = var4[0];
                var39 = var80 + Math.random() * (var4[1] - var80);
            } else {
                var96 = var4[0];
                var104 = (null.seed * 16807.0) % 2147483647.0;
                null.seed = var104;
                var39 = var96 + ((Std.int(var104) & 1073741823) : Int) % 10007 / 10007.0 * (var4[1] - var96);
            }
        }
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(owner, item, var39);
        var source: Entity = sourceAtk.source;
        if (source != null) {
            ang = Math.atan2((source.cy + source.yr) * 24.0 - source.hei * 0.5 - ((cBullet.cy + cBullet.yr) * 24.0 - cBullet.hei * 0.5), (source.cx + source.xr) * 24.0 - (cBullet.cx + cBullet.xr) * 24.0);
        } else {
            ang = Math.atan2(cBullet.dy + cBullet.bdy, cBullet.dx + cBullet.bdx) + 3.14;
        }
        if (cBullet.isHeavy) {
            if (source != null) {
                dir = ((source.cx + source.xr) * 24.0 < (cBullet.cx + cBullet.xr) * 24.0 ? 1 : -1);
            } else {
                dir = (cBullet.dx > 0.0 ? 1 : -1);
            }
            ang += 0.3 * dir;
        }
        ang += Math.random() * 0.01 * (Std.random(2) * 2 - 1);
        var speed: Float = (cBullet.isHeavy ? 1.5 : 1.0);
        var color: Int = (cBullet.isHeavy ? 16754944 : (cBullet.ignoreWalls ? 685301 : 2219619));
        var b: en.bu.CounteredBullet = new en.bu.CounteredBullet(owner, cBullet, atk, ang, speed, color);
        b.init();
        b.ignoreWalls = cBullet.ignoreWalls;
        b.ignoreOneWays = cBullet.ignoreOneWays;
        b.ignoreGround = cBullet.ignoreGround;
        if (cBullet.isHeavy) {
            b.isHeavy = true;
            b.enableDefaultGravity(null);
        }
        b.pierceCount += 1;
        return b;
    }


    public static var __clid: Int = hxbit.Serializer.registerClass(pow.BubbleShieldPower);

    public var repelGrenadeArea: tool.Area;
    public var parriedSomething: Bool;

    public function new(o: Entity, i: tool.InventItem) {
        var var6: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var12: String;
        var var55: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var a: Float;
        var t: tool.FxTileCache.FxTile;
        var p: HParticle;
        var var203: Float;
        var var207: Float;
        var var208: Float;
        var var222: Float;
        var var229: Float;
        var var241: Float;
        var var245: Float;
        var var246: Float;
        var var275: Float;
        var pY: Float;
        var var277: Float;
        var pX: Float;
        var var280: Float;
        var var292: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        super(o, i);
        if (this.item == null) {
            var6 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                dataItem = Data.item;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam332):
                        var12 = enumParam332;
                    case Active(enumParam333):
                        var12 = enumParam333;
                    case Talisman(enumParam334):
                        var12 = enumParam334;
                    case BagItem(enumParam335):
                        var12 = enumParam335;
                    case __D_Passive:
                        var12 = null;
                    case Consumable(enumParam336):
                        var12 = enumParam336;
                    case PreciousLoot(enumParam337):
                        var12 = enumParam337;
                    case Meta(enumParam338):
                        var12 = enumParam338;
                    case Perk(enumParam339):
                        var12 = enumParam339;
                    case Skin(enumParam340):
                        var12 = enumParam340;
                    case Head(enumParam341):
                        var12 = enumParam341;
                    case Aspect(enumParam342):
                        var12 = enumParam342;
                    case BossRushStatueUnlock(enumParam343):
                        var12 = enumParam343;
                }
                item3._itemData = dataItem.byId.get(var12);
            }
            var6 = item3._itemData;
        }
        var duration: Null<Float> = var6.props.duration;
        (cast this.owner : en.Hero).cancelMainSkills(null);
        (cast this.owner : en.Hero).cancelVelocities();
        (cast this.owner : en.Hero).lockControlsS(cast(duration, Float));
        this.setDurationS(cast(duration, Float));
        var wrap: ((Float, Float, Float) -> Float) = MLib.fwrap;
        var sqrt: ((Float) -> Float) = Math.sqrt;
        var sin: ((Float) -> Float) = Math.sin;
        var signMod: ((Float, Float) -> Float) = MLib.hMod;
        var sign: ((Float) -> Int) = MLib.sign;
        var round: ((Float) -> Int) = MLib.round;
        var rnd: ((Float, Float, ?Null<Bool>) -> Float) = Lib.rnd;
        var randRange: ((Float, Float, (Void -> Float)) -> Float) = MLib.frandRange;
        var rand: ((Null<Int>, (Void -> Float)) -> Int) = MLib.rand;
        var rad: ((Float) -> Float) = MLib.toRad;
        var mod: ((Float, Float) -> Float) = MLib.sMod;
        var min: ((Float, Float) -> Float) = MLib.fmin;
        var max: ((Float, Float) -> Float) = MLib.fmax;
        var lerpColor: ((Int, Int, Float) -> Int) = Color.interpolateInt;
        var lerp: ((Float, Float, Float) -> Float) = MLib.lerp;
        var isNaN: ((Float) -> Bool) = Math.isNaN;
        var isEven: ((Int) -> Bool) = MLib.isEven;
        var irnd: ((Int, Int, ?Null<Bool>) -> Int) = Lib.irnd;
        var int: ((Int) -> Int) = (v) -> v;
        var imin: ((Int, Int) -> Int) = MLib.min;
        var floor: ((Float) -> Int) = MLib.floor;
        var distGx: ((Float, Float, Float, Float) -> Float) = MathEx.dist;
        var distBetween: ((Float, Float, Float, Float) -> Float) = Lib.distance;
        var dist: ((Float, Float) -> Float) = MLib.dist2Sq;
        var deg: ((Float) -> Float) = MLib.toDeg;
        var cos: ((Float) -> Float) = Math.cos;
        var fx2: Fx = this.owner._level.fx;
        var owner3: Entity = this.owner;
        var var134: Float = owner3.cx + owner3.xr;
        var owner2: Entity = this.owner;
        var var144: Float = (owner2.cy + owner2.yr) * 24.0 - owner2.hei * 0.5;
        var rx: Float = this.owner.radius;
        var ry: Float = this.owner.hei;
        if (this.item == null) {
            var55 = null;
        } else {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                dataItem2 = Data.item;
                kind3 = item4.kind;
                switch (kind3) {
                    case Weapon(enumParam344):
                        var12 = enumParam344;
                    case Active(enumParam345):
                        var12 = enumParam345;
                    case Talisman(enumParam346):
                        var12 = enumParam346;
                    case BagItem(enumParam347):
                        var12 = enumParam347;
                    case __D_Passive:
                        var12 = null;
                    case Consumable(enumParam348):
                        var12 = enumParam348;
                    case PreciousLoot(enumParam349):
                        var12 = enumParam349;
                    case Meta(enumParam350):
                        var12 = enumParam350;
                    case Perk(enumParam351):
                        var12 = enumParam351;
                    case Skin(enumParam352):
                        var12 = enumParam352;
                    case Head(enumParam353):
                        var12 = enumParam353;
                    case Aspect(enumParam354):
                        var12 = enumParam354;
                    case BossRushStatueUnlock(enumParam355):
                        var12 = enumParam355;
                }
                item4._itemData = dataItem2.byId.get(var12);
            }
            var55 = item4._itemData;
        }
        var color: Null<Int> = var55.props.color;
        var assetsFxTile: tool.FxTileCache = Assets.fxTile;
        var clamp: ((Float, Float, Float) -> Float) = MLib.fclamp;
        var ceil: ((Float) -> Int) = MLib.ceil;
        var brightnessInt: ((Int, Float) -> Int) = Color.brightnessInt;
        var atan2: ((Float, Float) -> Float) = Math.atan2;
        var abs: ((Float) -> Float) = MLib.fabs;
        var PIHALF: Float = 1.5707963267948966;
        var PI2: Float = 6.283185307179586;
        var PI: Float = 3.141592653589793;
        var GRID: Int = 24;
        var fx: Fx = fx2;
        var x: Float = var134 * 24.0;
        var y: Float = var144;
        var _assetsTiles: tool.FxTileCache = assetsFxTile;
        var _update: ((HParticle) -> Void) = this._killParticlesOnEndUpdate;
        rx *= 6.1;
        ry *= 2.0;
        var n: Int = 130;
        var c: Int = 54783;
        for (i1 in 0...n) {
            a = 6.28 * i1 / n + rnd(0.0, 0.2, true);
            if (irnd(0, 4) == 0) {
                t = _assetsTiles._fxHollowFace[Std.random(_assetsTiles._fxHollowFace.length)];
            } else {
                t = _assetsTiles._fxFace[Std.random(_assetsTiles._fxFace.length)];
            }
            p = fx.allocTop(t, x + cos(a) * rx, y + sin(a) * ry, (null : { var __alloc: Int; }));
            var203 = 16777215 >>> 16;
            var207 = ((c >>> 16) - var203) * 1.0;
            var208 = var203 + var207;
            p.r = Std.int((var203 + var207 > 0.0 ? var208 + 0.5 : (var208 < 0.0 ? var208 - 0.5 : 0.0))) / 255.0;
            var222 = 16777215 >>> 8 & 255;
            var229 = var222 + ((c >>> 8 & 255) - var222) * 1.0;
            p.g = Std.int((var229 > 0.0 ? var229 + 0.5 : (var229 < 0.0 ? var229 - 0.5 : 0.0))) / 255.0;
            var241 = 16777215 & 255;
            var245 = ((c & 255) - var241) * 1.0;
            var246 = var241 + var245;
            p.b = Std.int((var241 + var245 > 0.0 ? var246 + 0.5 : (var246 < 0.0 ? var246 - 0.5 : 0.0))) / 255.0;
            p.setFadeS(rnd(0.2, 0.4), 0.0, rnd(0.1, 0.15));
            p.scaleX = p.scaleY = rnd(0.7, 1.2);
            p.scaleMul = rnd(0.96, 0.97);
            var275 = rnd(23.0, 26.0);
            pY = p.y;
            var277 = y - p.y;
            pX = p.x;
            var280 = Math.atan2(var277, x - p.x);
            p.moveAng(var280, var275);
            p.frictX = p.frictY = rnd(0.62, 0.78);
            p.rotation = a - 1.57;
            p.onUpdate = _update;
        }
        if (this.item == null) {
            var292 = null;
        } else {
            var item5: tool.InventItem = this.item;
            if (item5._itemData == null) {
                dataItem3 = Data.item;
                kind4 = item5.kind;
                switch (kind4) {
                    case Weapon(enumParam356):
                        var12 = enumParam356;
                    case Active(enumParam357):
                        var12 = enumParam357;
                    case Talisman(enumParam358):
                        var12 = enumParam358;
                    case BagItem(enumParam359):
                        var12 = enumParam359;
                    case __D_Passive:
                        var12 = null;
                    case Consumable(enumParam360):
                        var12 = enumParam360;
                    case PreciousLoot(enumParam361):
                        var12 = enumParam361;
                    case Meta(enumParam362):
                        var12 = enumParam362;
                    case Perk(enumParam363):
                        var12 = enumParam363;
                    case Skin(enumParam364):
                        var12 = enumParam364;
                    case Head(enumParam365):
                        var12 = enumParam365;
                    case Aspect(enumParam366):
                        var12 = enumParam366;
                    case BossRushStatueUnlock(enumParam367):
                        var12 = enumParam367;
                }
                item5._itemData = dataItem3.byId.get(var12);
            }
            var292 = item5._itemData;
        }
        this.repelGrenadeArea = new tool.Area(cast(var292.props.width, Float) * 24.0, null);
        this.repelGrenadeArea.setRelativePos(this.owner, 0.0, 0.0);
        var audioTmp1 = this.owner._level.lAudio;
        var loaderTmp1 = hxd.Res.get_loader();
        audioTmp1.playEvent((cast loaderTmp1.loadCache("sfx/active/active_cocoon_use.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        this.parriedSomething = false;
    }

    public override function setDurationS(duration: Float): Void {
        var var10: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var15: String;
        super.setDurationS(duration);
        (cast this.owner : en.Hero).setAffectS(13, duration);
        (cast this.owner : en.Hero).setAffectS(80, duration);
        (cast this.owner : en.Hero).setAffectS(4, duration);
        var owner2: en.Hero = (cast this.owner : en.Hero);
        if (this.item == null) {
            var10 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                dataItem = Data.item;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam53):
                        var15 = enumParam53;
                    case Active(enumParam54):
                        var15 = enumParam54;
                    case Talisman(enumParam55):
                        var15 = enumParam55;
                    case BagItem(enumParam56):
                        var15 = enumParam56;
                    case __D_Passive:
                        var15 = null;
                    case Consumable(enumParam57):
                        var15 = enumParam57;
                    case PreciousLoot(enumParam58):
                        var15 = enumParam58;
                    case Meta(enumParam59):
                        var15 = enumParam59;
                    case Perk(enumParam60):
                        var15 = enumParam60;
                    case Skin(enumParam61):
                        var15 = enumParam61;
                    case Head(enumParam62):
                        var15 = enumParam62;
                    case Aspect(enumParam63):
                        var15 = enumParam63;
                    case BossRushStatueUnlock(enumParam64):
                        var15 = enumParam64;
                }
                item3._itemData = dataItem.byId.get(var15);
            }
            var10 = item3._itemData;
        }
        owner2.setAffectS(29, duration + cast(var10.commonProps.deployTimer, Float));
    }

    public override function onEnd(): Void {
        var var6: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var12: String;
        var var56: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var58: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var var267: Float;
        var var270: Float;
        var a1: Float;
        var var274: Float;
        var r1: Float;
        var var93: Array<tool.FxTileCache.FxTile>;
        var var94: Array<tool.FxTileCache.FxTile>;
        var random2: Int;
        var var96: tool.FxTileCache.FxTile;
        var var277: Float;
        var var98: Float;
        var var286: Int;
        var var288: Int;
        var var292: Float;
        var var99: Float;
        var var297: Float;
        var var311: Float;
        var var104: Float;
        var var318: Float;
        var var330: Float;
        var var106: Float;
        var var335: Float;
        var base: Float;
        var rFactor: Float;
        var var367: Float;
        var var371: Float;
        var var376: Float;
        var var380: Float;
        var var382: Int;
        var var385: Array<tool.FxTileCache.FxTile>;
        var var389: tool.FxTileCache.FxTile;
        var var393: Array<tool.FxTileCache.FxTile>;
        var var399: Float;
        var var402: Float;
        var var411: Int;
        var var413: Int;
        var var417: Float;
        var var420: Float;
        var var423: Float;
        var var438: Float;
        var var443: Float;
        var var446: Float;
        var var459: Float;
        var var117: Float;
        var var464: Float;
        var var476: Float;
        var var485: Float;
        var var489: Float;
        var var493: Float;
        var var497: Float;
        var var501: Float;
        var var507: Float;
        var var512: Float;
        var pY: Float;
        var var514: Float;
        var pX: Float;
        var var517: Float;
        var var518: Float;
        var var521: Float;
        var var531: Float;
        var var536: Float;
        var var122: ((HParticle) -> Void);
        var var546: Float;
        var pFps: Int;
        var pFps2: Float;
        var var549: Float;
        var var551: Float;
        var var123: Bool;
        var var557: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var var130: tool.Team.TeamMobIterator;
        var teamOpposingTeams: Array<tool.Team>;
        var var633: Float;
        var aRelativeTo2: Entity;
        var cx2: Int;
        var cx3: Float;
        var xr2: Float;
        var var640: Float;
        var aRelativeTo: Entity;
        var eCx: Int;
        var eCx2: Float;
        var eXr: Float;
        var var650: Float;
        var eRadius: Float;
        var var652: Float;
        var aWidPx: Float;
        var var663: Float;
        var aRelativeTo3: Entity;
        var cx4: Int;
        var cx5: Float;
        var xr3: Float;
        var var670: Float;
        var aRelativeTo4: Entity;
        var eCx3: Int;
        var eCx4: Float;
        var eXr2: Float;
        var var681: Float;
        var eRadius2: Float;
        var var683: Float;
        var aWidPx2: Float;
        var var135: Bool;
        var var694: Float;
        var aRelativeTo5: Entity;
        var aRelativeTo6: Entity;
        var cy2: Int;
        var cy3: Float;
        var yr2: Float;
        var var710: Float;
        var aRelativeTo7: Entity;
        var aRelativeTo8: Entity;
        var cy4: Int;
        var cy5: Float;
        var yr3: Float;
        var var723: Float;
        var hei2: Float;
        var eCy: Int;
        var eCy2: Float;
        var eYr: Float;
        var var734: Float;
        var eHei: Float;
        var var738: Float;
        var eHei2: Float;
        var var742: Float;
        var aWidPx3: Float;
        var var136: Bool;
        var var754: Float;
        var aRelativeTo9: Entity;
        var aRelativeTo10: Entity;
        var cy6: Int;
        var cy7: Float;
        var yr4: Float;
        var var770: Float;
        var aRelativeTo11: Entity;
        var aRelativeTo12: Entity;
        var cy8: Int;
        var cy9: Float;
        var yr5: Float;
        var var783: Float;
        var hei3: Float;
        var eCy3: Int;
        var eCy4: Float;
        var eYr2: Float;
        var var794: Float;
        var eHei3: Float;
        var var798: Float;
        var eHei4: Float;
        var var802: Float;
        var aWidPx4: Float;
        var var816: Float;
        var aRelativeTo13: Entity;
        var cx6: Int;
        var cx7: Float;
        var xr4: Float;
        var var823: Float;
        var aRelativeTo14: Entity;
        var eCx5: Int;
        var eCx6: Float;
        var eXr3: Float;
        var var834: Float;
        var eRadius3: Float;
        var var836: Float;
        var aWidPx5: Float;
        var var842: Float;
        var aRelativeTo15: Entity;
        var cx8: Int;
        var cx9: Float;
        var xr5: Float;
        var var849: Float;
        var aRelativeTo16: Entity;
        var eCx7: Int;
        var eCx8: Float;
        var eXr4: Float;
        var var860: Float;
        var eRadius4: Float;
        var var862: Float;
        var aWidPx6: Float;
        var var867: Bool;
        var var869: Float;
        var aRelativeTo17: Entity;
        var aRelativeTo18: Entity;
        var cy10: Int;
        var cy11: Float;
        var yr6: Float;
        var var885: Float;
        var aRelativeTo19: Entity;
        var aRelativeTo20: Entity;
        var cy12: Int;
        var cy13: Float;
        var yr7: Float;
        var var898: Float;
        var hei4: Float;
        var eCy5: Int;
        var eCy6: Float;
        var eYr3: Float;
        var var909: Float;
        var eHei5: Float;
        var var913: Float;
        var eHei6: Float;
        var var917: Float;
        var aHeiPx: Float;
        var var922: Bool;
        var var924: Float;
        var aRelativeTo21: Entity;
        var aRelativeTo22: Entity;
        var cy14: Int;
        var cy15: Float;
        var yr8: Float;
        var var940: Float;
        var aRelativeTo23: Entity;
        var aRelativeTo24: Entity;
        var cy16: Int;
        var cy17: Float;
        var yr9: Float;
        var var953: Float;
        var hei5: Float;
        var eCy7: Int;
        var eCy8: Float;
        var eYr4: Float;
        var var964: Float;
        var eHei7: Float;
        var var968: Float;
        var eHei8: Float;
        var var972: Float;
        var aHeiPx2: Float;
        var var981: Float;
        var aRelativeTo25: Entity;
        var cx10: Int;
        var cx11: Float;
        var xr6: Float;
        var var986: Float;
        var aRelativeTo26: Entity;
        var var997: Float;
        var aRelativeTo27: Entity;
        var aRelativeTo28: Entity;
        var cy18: Int;
        var cy19: Float;
        var yr10: Float;
        var var1011: Float;
        var aRelativeTo29: Entity;
        var aRelativeTo30: Entity;
        var cy20: Int;
        var cy21: Float;
        var yr11: Float;
        var var1025: Float;
        var hei6: Float;
        var eCx9: Int;
        var eCx10: Float;
        var eXr5: Float;
        var var1039: Float;
        var eCy9: Int;
        var eCy10: Float;
        var eYr5: Float;
        var var1045: Float;
        var eHei9: Float;
        var var1049: Float;
        var aWidPx7: Float;
        var var1062: Float;
        var eRadius5: Float;
        var var1064: Float;
        var aWidPx8: Float;
        var var1066: Float;
        var eRadius6: Float;
        var var1076: Float;
        var aRelativeTo31: Entity;
        var cx12: Int;
        var cx13: Float;
        var xr7: Float;
        var var1081: Float;
        var aRelativeTo32: Entity;
        var eCx11: Int;
        var eCx12: Float;
        var eXr6: Float;
        var var1095: Float;
        var aWidPx9: Float;
        var var1099: Float;
        var eRadius7: Float;
        var var1106: Float;
        var aRelativeTo33: Entity;
        var cx14: Int;
        var cx15: Float;
        var xr8: Float;
        var var1111: Float;
        var aRelativeTo34: Entity;
        var eCx13: Int;
        var eCx14: Float;
        var eXr7: Float;
        var var1123: Float;
        var aWidPx10: Float;
        var var1129: Float;
        var eRadius8: Float;
        var var1134: Bool;
        var var1137: Float;
        var aRelativeTo35: Entity;
        var aRelativeTo36: Entity;
        var cy22: Int;
        var cy23: Float;
        var yr12: Float;
        var var1151: Float;
        var aRelativeTo37: Entity;
        var aRelativeTo38: Entity;
        var cy24: Int;
        var cy25: Float;
        var yr13: Float;
        var var1165: Float;
        var hei7: Float;
        var eCy11: Int;
        var eCy12: Float;
        var eYr6: Float;
        var var1179: Float;
        var eHei10: Float;
        var var1183: Float;
        var aHeiPx3: Float;
        var var1187: Float;
        var eRadius9: Float;
        var var1192: Bool;
        var var1195: Float;
        var aRelativeTo39: Entity;
        var aRelativeTo40: Entity;
        var cy26: Int;
        var cy27: Float;
        var yr14: Float;
        var var1209: Float;
        var aRelativeTo41: Entity;
        var aRelativeTo42: Entity;
        var cy28: Int;
        var cy29: Float;
        var yr15: Float;
        var var1223: Float;
        var hei8: Float;
        var eCy13: Int;
        var eCy14: Float;
        var eYr7: Float;
        var var1237: Float;
        var eHei11: Float;
        var var1241: Float;
        var aHeiPx4: Float;
        var var1245: Float;
        var eRadius10: Float;
        var var1253: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item7: tool.InventItem;
        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind6: tool.InventItemKind;
        var byId2: haxe.ds.StringMap<Dynamic>;
        var var137: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item8: tool.InventItem;
        var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind7: tool.InventItemKind;
        var byId3: haxe.ds.StringMap<Dynamic>;
        var var1324: Float;
        var aRelativeTo43: Entity;
        var cx16: Int;
        var cx17: Float;
        var xr9: Float;
        var var1331: Float;
        var aRelativeTo44: Entity;
        var e1Cx: Int;
        var e1Cx2: Float;
        var e1Xr: Float;
        var var1342: Float;
        var e1Radius: Float;
        var var1344: Float;
        var aWidPx11: Float;
        var var1356: Float;
        var aRelativeTo45: Entity;
        var cx18: Int;
        var cx19: Float;
        var xr10: Float;
        var var1363: Float;
        var aRelativeTo46: Entity;
        var e1Cx3: Int;
        var e1Cx4: Float;
        var e1Xr2: Float;
        var var1374: Float;
        var e1Radius2: Float;
        var var1376: Float;
        var aWidPx12: Float;
        var var1387: Bool;
        var var1389: Float;
        var aRelativeTo47: Entity;
        var aRelativeTo48: Entity;
        var cy30: Int;
        var cy31: Float;
        var yr16: Float;
        var var1405: Float;
        var aRelativeTo49: Entity;
        var aRelativeTo50: Entity;
        var cy32: Int;
        var cy33: Float;
        var yr17: Float;
        var var1418: Float;
        var hei9: Float;
        var e1Cy: Int;
        var e1Cy2: Float;
        var e1Yr: Float;
        var var1429: Float;
        var e1Hei: Float;
        var var1433: Float;
        var e1Hei2: Float;
        var var1437: Float;
        var aWidPx13: Float;
        var var1448: Bool;
        var var1450: Float;
        var aRelativeTo51: Entity;
        var aRelativeTo52: Entity;
        var cy34: Int;
        var cy35: Float;
        var yr18: Float;
        var var1466: Float;
        var aRelativeTo53: Entity;
        var aRelativeTo54: Entity;
        var cy36: Int;
        var cy37: Float;
        var yr19: Float;
        var var1479: Float;
        var hei10: Float;
        var e1Cy3: Int;
        var e1Cy4: Float;
        var e1Yr2: Float;
        var var1490: Float;
        var e1Hei3: Float;
        var var1494: Float;
        var e1Hei4: Float;
        var var1498: Float;
        var aWidPx14: Float;
        var var1512: Float;
        var aRelativeTo55: Entity;
        var cx20: Int;
        var cx21: Float;
        var xr11: Float;
        var var1519: Float;
        var aRelativeTo56: Entity;
        var e1Cx5: Int;
        var e1Cx6: Float;
        var e1Xr3: Float;
        var var1530: Float;
        var e1Radius3: Float;
        var var1532: Float;
        var aWidPx15: Float;
        var var1538: Float;
        var aRelativeTo57: Entity;
        var cx22: Int;
        var cx23: Float;
        var xr12: Float;
        var var1545: Float;
        var aRelativeTo58: Entity;
        var e1Cx7: Int;
        var e1Cx8: Float;
        var e1Xr4: Float;
        var var1556: Float;
        var e1Radius4: Float;
        var var1558: Float;
        var aWidPx16: Float;
        var var1563: Bool;
        var var1565: Float;
        var aRelativeTo59: Entity;
        var aRelativeTo60: Entity;
        var cy38: Int;
        var cy39: Float;
        var yr20: Float;
        var var1581: Float;
        var aRelativeTo61: Entity;
        var aRelativeTo62: Entity;
        var cy40: Int;
        var cy41: Float;
        var yr21: Float;
        var var1594: Float;
        var hei11: Float;
        var e1Cy5: Int;
        var e1Cy6: Float;
        var e1Yr3: Float;
        var var1605: Float;
        var e1Hei5: Float;
        var var1609: Float;
        var e1Hei6: Float;
        var var1613: Float;
        var aHeiPx5: Float;
        var var1618: Bool;
        var var1620: Float;
        var aRelativeTo63: Entity;
        var aRelativeTo64: Entity;
        var cy42: Int;
        var cy43: Float;
        var yr22: Float;
        var var1636: Float;
        var aRelativeTo65: Entity;
        var aRelativeTo66: Entity;
        var cy44: Int;
        var cy45: Float;
        var yr23: Float;
        var var1649: Float;
        var hei12: Float;
        var e1Cy7: Int;
        var e1Cy8: Float;
        var e1Yr4: Float;
        var var1660: Float;
        var e1Hei7: Float;
        var var1664: Float;
        var e1Hei8: Float;
        var var1668: Float;
        var aHeiPx6: Float;
        var var1677: Float;
        var aRelativeTo67: Entity;
        var cx24: Int;
        var cx25: Float;
        var xr13: Float;
        var var1682: Float;
        var aRelativeTo68: Entity;
        var var1693: Float;
        var aRelativeTo69: Entity;
        var aRelativeTo70: Entity;
        var cy46: Int;
        var cy47: Float;
        var yr24: Float;
        var var1707: Float;
        var aRelativeTo71: Entity;
        var aRelativeTo72: Entity;
        var cy48: Int;
        var cy49: Float;
        var yr25: Float;
        var var1721: Float;
        var hei13: Float;
        var e1Cx9: Int;
        var e1Cx10: Float;
        var e1Xr5: Float;
        var var1735: Float;
        var e1Cy9: Int;
        var e1Cy10: Float;
        var e1Yr5: Float;
        var var1741: Float;
        var e1Hei9: Float;
        var var1745: Float;
        var aWidPx17: Float;
        var var1759: Float;
        var e1Radius5: Float;
        var var1761: Float;
        var aWidPx18: Float;
        var var1764: Float;
        var e1Radius6: Float;
        var var1774: Float;
        var aRelativeTo73: Entity;
        var cx26: Int;
        var cx27: Float;
        var xr14: Float;
        var var1779: Float;
        var aRelativeTo74: Entity;
        var e1Cx11: Int;
        var e1Cx12: Float;
        var e1Xr6: Float;
        var var1793: Float;
        var aWidPx19: Float;
        var var1797: Float;
        var e1Radius7: Float;
        var var1804: Float;
        var aRelativeTo75: Entity;
        var cx28: Int;
        var cx29: Float;
        var xr15: Float;
        var var1809: Float;
        var aRelativeTo76: Entity;
        var e1Cx13: Int;
        var e1Cx14: Float;
        var e1Xr7: Float;
        var var1821: Float;
        var aWidPx20: Float;
        var var1827: Float;
        var e1Radius8: Float;
        var var1832: Bool;
        var var1835: Float;
        var aRelativeTo77: Entity;
        var aRelativeTo78: Entity;
        var cy50: Int;
        var cy51: Float;
        var yr26: Float;
        var var1849: Float;
        var aRelativeTo79: Entity;
        var aRelativeTo80: Entity;
        var cy52: Int;
        var cy53: Float;
        var yr27: Float;
        var var1863: Float;
        var hei14: Float;
        var e1Cy11: Int;
        var e1Cy12: Float;
        var e1Yr6: Float;
        var var1877: Float;
        var e1Hei10: Float;
        var var1881: Float;
        var aHeiPx7: Float;
        var var1885: Float;
        var e1Radius9: Float;
        var var1890: Bool;
        var var1893: Float;
        var aRelativeTo81: Entity;
        var aRelativeTo82: Entity;
        var cy54: Int;
        var cy55: Float;
        var yr28: Float;
        var var1907: Float;
        var aRelativeTo83: Entity;
        var aRelativeTo84: Entity;
        var cy56: Int;
        var cy57: Float;
        var yr29: Float;
        var var1921: Float;
        var hei15: Float;
        var e1Cy13: Int;
        var e1Cy14: Float;
        var e1Yr7: Float;
        var var1935: Float;
        var e1Hei11: Float;
        var var1939: Float;
        var aHeiPx8: Float;
        var var1943: Float;
        var e1Radius10: Float;
        var item9: tool.InventItem;
        var tier3: Int;
        var owner10: Entity;
        var var1960: Int;
        var cx30: Int;
        var cx31: Float;
        var xr16: Float;
        var var1964: Float;
        var e1Cx15: Int;
        var e1Cx16: Float;
        var e1Xr8: Float;
        var owner11: Entity;
        var owner2: en.Hero;
        var item10: tool.InventItem;
        var var2002: Float;
        var aRelativeTo85: Entity;
        var cx32: Int;
        var cx33: Float;
        var xr17: Float;
        var var2009: Float;
        var aRelativeTo86: Entity;
        var e2Cx: Int;
        var e2Cx2: Float;
        var e2Xr: Float;
        var var2020: Float;
        var e2Radius: Float;
        var var2022: Float;
        var aWidPx21: Float;
        var var2034: Float;
        var aRelativeTo87: Entity;
        var cx34: Int;
        var cx35: Float;
        var xr18: Float;
        var var2041: Float;
        var aRelativeTo88: Entity;
        var e2Cx3: Int;
        var e2Cx4: Float;
        var e2Xr2: Float;
        var var2052: Float;
        var e2Radius2: Float;
        var var2054: Float;
        var aWidPx22: Float;
        var var2065: Bool;
        var var2067: Float;
        var aRelativeTo89: Entity;
        var aRelativeTo90: Entity;
        var cy58: Int;
        var cy59: Float;
        var yr30: Float;
        var var2083: Float;
        var aRelativeTo91: Entity;
        var aRelativeTo92: Entity;
        var cy60: Int;
        var cy61: Float;
        var yr31: Float;
        var var2096: Float;
        var hei16: Float;
        var e2Cy: Int;
        var e2Cy2: Float;
        var e2Yr: Float;
        var var2107: Float;
        var e2Hei: Float;
        var var2111: Float;
        var e2Hei2: Float;
        var var2115: Float;
        var aWidPx23: Float;
        var var141: Bool;
        var var2127: Float;
        var aRelativeTo93: Entity;
        var aRelativeTo94: Entity;
        var cy62: Int;
        var cy63: Float;
        var yr32: Float;
        var var2143: Float;
        var aRelativeTo95: Entity;
        var aRelativeTo96: Entity;
        var cy64: Int;
        var cy65: Float;
        var yr33: Float;
        var var2156: Float;
        var hei17: Float;
        var e2Cy3: Int;
        var e2Cy4: Float;
        var e2Yr2: Float;
        var var2167: Float;
        var e2Hei3: Float;
        var var2171: Float;
        var e2Hei4: Float;
        var var2175: Float;
        var aWidPx24: Float;
        var var2189: Float;
        var aRelativeTo97: Entity;
        var cx36: Int;
        var cx37: Float;
        var xr19: Float;
        var var2196: Float;
        var aRelativeTo98: Entity;
        var e2Cx5: Int;
        var e2Cx6: Float;
        var e2Xr3: Float;
        var var2207: Float;
        var e2Radius3: Float;
        var var2209: Float;
        var aWidPx25: Float;
        var var2215: Float;
        var aRelativeTo99: Entity;
        var cx38: Int;
        var cx39: Float;
        var xr20: Float;
        var var2222: Float;
        var aRelativeTo100: Entity;
        var e2Cx7: Int;
        var e2Cx8: Float;
        var e2Xr4: Float;
        var var2233: Float;
        var e2Radius4: Float;
        var var2235: Float;
        var aWidPx26: Float;
        var var2240: Bool;
        var var2242: Float;
        var aRelativeTo101: Entity;
        var aRelativeTo102: Entity;
        var cy66: Int;
        var cy67: Float;
        var yr34: Float;
        var var2258: Float;
        var aRelativeTo103: Entity;
        var aRelativeTo104: Entity;
        var cy68: Int;
        var cy69: Float;
        var yr35: Float;
        var var2271: Float;
        var hei18: Float;
        var e2Cy5: Int;
        var e2Cy6: Float;
        var e2Yr3: Float;
        var var2282: Float;
        var e2Hei5: Float;
        var var2286: Float;
        var e2Hei6: Float;
        var var2290: Float;
        var aHeiPx9: Float;
        var var2295: Bool;
        var var2297: Float;
        var aRelativeTo105: Entity;
        var aRelativeTo106: Entity;
        var cy70: Int;
        var cy71: Float;
        var yr36: Float;
        var var2313: Float;
        var aRelativeTo107: Entity;
        var aRelativeTo108: Entity;
        var cy72: Int;
        var cy73: Float;
        var yr37: Float;
        var var2326: Float;
        var hei19: Float;
        var e2Cy7: Int;
        var e2Cy8: Float;
        var e2Yr4: Float;
        var var2337: Float;
        var e2Hei7: Float;
        var var2341: Float;
        var e2Hei8: Float;
        var var2345: Float;
        var aHeiPx10: Float;
        var var2355: Float;
        var aRelativeTo109: Entity;
        var cx40: Int;
        var cx41: Float;
        var xr21: Float;
        var var2360: Float;
        var aRelativeTo110: Entity;
        var var2371: Float;
        var aRelativeTo111: Entity;
        var aRelativeTo112: Entity;
        var cy74: Int;
        var cy75: Float;
        var yr38: Float;
        var var2385: Float;
        var aRelativeTo113: Entity;
        var aRelativeTo114: Entity;
        var cy76: Int;
        var cy77: Float;
        var yr39: Float;
        var var2399: Float;
        var hei20: Float;
        var e2Cx9: Int;
        var e2Cx10: Float;
        var e2Xr5: Float;
        var var2413: Float;
        var e2Cy9: Int;
        var e2Cy10: Float;
        var e2Yr5: Float;
        var var2419: Float;
        var e2Hei9: Float;
        var var2423: Float;
        var aWidPx27: Float;
        var var2437: Float;
        var e2Radius5: Float;
        var var2439: Float;
        var aWidPx28: Float;
        var var2442: Float;
        var e2Radius6: Float;
        var var2453: Float;
        var aRelativeTo115: Entity;
        var cx42: Int;
        var cx43: Float;
        var xr22: Float;
        var var2458: Float;
        var aRelativeTo116: Entity;
        var e2Cx11: Int;
        var e2Cx12: Float;
        var e2Xr6: Float;
        var var2472: Float;
        var aWidPx29: Float;
        var var2476: Float;
        var e2Radius7: Float;
        var var2483: Float;
        var aRelativeTo117: Entity;
        var cx44: Int;
        var cx45: Float;
        var xr23: Float;
        var var2488: Float;
        var aRelativeTo118: Entity;
        var e2Cx13: Int;
        var e2Cx14: Float;
        var e2Xr7: Float;
        var var2500: Float;
        var aWidPx30: Float;
        var var2506: Float;
        var e2Radius8: Float;
        var var2511: Bool;
        var var2514: Float;
        var aRelativeTo119: Entity;
        var aRelativeTo120: Entity;
        var cy78: Int;
        var cy79: Float;
        var yr40: Float;
        var var2528: Float;
        var aRelativeTo121: Entity;
        var aRelativeTo122: Entity;
        var cy80: Int;
        var cy81: Float;
        var yr41: Float;
        var var2542: Float;
        var hei21: Float;
        var e2Cy11: Int;
        var e2Cy12: Float;
        var e2Yr6: Float;
        var var2556: Float;
        var e2Hei10: Float;
        var var2560: Float;
        var aHeiPx11: Float;
        var var2564: Float;
        var e2Radius9: Float;
        var var2569: Bool;
        var var2572: Float;
        var aRelativeTo123: Entity;
        var aRelativeTo124: Entity;
        var cy82: Int;
        var cy83: Float;
        var yr42: Float;
        var var2586: Float;
        var aRelativeTo125: Entity;
        var aRelativeTo126: Entity;
        var cy84: Int;
        var cy85: Float;
        var yr43: Float;
        var var2600: Float;
        var hei22: Float;
        var e2Cy13: Int;
        var e2Cy14: Float;
        var e2Yr7: Float;
        var var2614: Float;
        var e2Hei11: Float;
        var var2618: Float;
        var aHeiPx12: Float;
        var var2622: Float;
        var e2Radius10: Float;
        var owner12: Entity;
        var ang: Float;
        var e2Cy15: Int;
        var e2Cy16: Float;
        var e2Yr8: Float;
        var var2639: Float;
        var e2Hei12: Float;
        var var2643: Float;
        var cy86: Int;
        var cy87: Float;
        var yr44: Float;
        var var2647: Float;
        var hei23: Float;
        var var2654: Float;
        var e2Cx15: Int;
        var e2Cx16: Float;
        var e2Xr8: Float;
        var var2658: Float;
        var cx46: Int;
        var cx47: Float;
        var xr24: Float;
        var owner13: Entity;
        var var2670: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item11: tool.InventItem;
        var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind8: tool.InventItemKind;
        var byId4: haxe.ds.StringMap<Dynamic>;
        var props4: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var propsPower3: Dynamic;
        var tier4: Int;
        var atk: tool.atk.AttackData;
        var owner14: Entity;
        var b: en.bu.CounteredBullet;
        var bPierceCount: Int;
        var var2701: Int;
        var owner15: Entity;
        var owner16: en.Hero;
        var item12: tool.InventItem;
        var item13: tool.InventItem;
        var parryStreak: Int;
        var affixesLength: Int;
        var affixes2: Array<Dynamic>;
        var propsDuration: Null<Float>;
        var secPerStreak: Float;
        var typeof2: Type.ValueType;
        var var13: String;
        var var156: Array<Float>;
        var var2757: Float;
        var var2766: Float;
        var var2771: Float;
        var var2784: Float;
        var var2797: Float;
        var var2815: Float;
        var var2831: Float;
        var var2839: Float;
        super.onEnd();
        (cast this.owner : en.Hero).removeAllAffects(13);
        (cast this.owner : en.Hero).removeAllAffects(80);
        (cast this.owner : en.Hero).removeAllAffects(4);
        (cast this.owner : en.Hero).removeAllAffects(29);
        var owner4: en.Hero = (cast this.owner : en.Hero);
        if (this.item == null) {
            var6 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                dataItem = Data.item;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam2892):
                        var12 = enumParam2892;
                    case Active(enumParam2893):
                        var12 = enumParam2893;
                    case Talisman(enumParam2894):
                        var12 = enumParam2894;
                    case BagItem(enumParam2895):
                        var12 = enumParam2895;
                    case __D_Passive:
                        var12 = null;
                    case Consumable(enumParam2896):
                        var12 = enumParam2896;
                    case PreciousLoot(enumParam2897):
                        var12 = enumParam2897;
                    case Meta(enumParam2898):
                        var12 = enumParam2898;
                    case Perk(enumParam2899):
                        var12 = enumParam2899;
                    case Skin(enumParam2900):
                        var12 = enumParam2900;
                    case Head(enumParam2901):
                        var12 = enumParam2901;
                    case Aspect(enumParam2902):
                        var12 = enumParam2902;
                    case BossRushStatueUnlock(enumParam2903):
                        var12 = enumParam2903;
                }
                item3._itemData = dataItem.byId.get(var12);
            }
            var6 = item3._itemData;
        }
        owner4.setAffectS(28, cast(var6.commonProps.deployTimer, Float));
        var wrap: ((Float, Float, Float) -> Float) = MLib.fwrap;
        var sqrt: ((Float) -> Float) = Math.sqrt;
        var sin: ((Float) -> Float) = Math.sin;
        var signMod: ((Float, Float) -> Float) = MLib.hMod;
        var sign: ((Float) -> Int) = MLib.sign;
        var round: ((Float) -> Int) = MLib.round;
        var rnd: ((Float, Float, ?Null<Bool>) -> Float) = Lib.rnd;
        var randRange: ((Float, Float, (Void -> Float)) -> Float) = MLib.frandRange;
        var rand: ((Null<Int>, (Void -> Float)) -> Int) = MLib.rand;
        var rad: ((Float) -> Float) = MLib.toRad;
        var mod: ((Float, Float) -> Float) = MLib.sMod;
        var min: ((Float, Float) -> Float) = MLib.fmin;
        var max: ((Float, Float) -> Float) = MLib.fmax;
        var lerpColor: ((Int, Int, Float) -> Int) = Color.interpolateInt;
        var lerp: ((Float, Float, Float) -> Float) = MLib.lerp;
        var isNaN: ((Float) -> Bool) = Math.isNaN;
        var isEven: ((Int) -> Bool) = MLib.isEven;
        var irnd: ((Int, Int, ?Null<Bool>) -> Int) = Lib.irnd;
        var int: ((Int) -> Int) = (v) -> v;
        var imin: ((Int, Int) -> Int) = MLib.min;
        var floor: ((Float) -> Int) = MLib.floor;
        var distGx: ((Float, Float, Float, Float) -> Float) = MathEx.dist;
        var distBetween: ((Float, Float, Float, Float) -> Float) = Lib.distance;
        var dist: ((Float, Float) -> Float) = MLib.dist2Sq;
        var deg: ((Float) -> Float) = MLib.toDeg;
        var cos: ((Float) -> Float) = Math.cos;
        var fx2: Fx = this.owner._level.fx;
        var owner5: Entity = this.owner;
        var var192: Float = owner5.cx + owner5.xr;
        var owner3: Entity = this.owner;
        var var202: Float = (owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5;
        if (this.item == null) {
            var56 = null;
        } else {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                dataItem2 = Data.item;
                kind3 = item4.kind;
                switch (kind3) {
                    case Weapon(enumParam2904):
                        var12 = enumParam2904;
                    case Active(enumParam2905):
                        var12 = enumParam2905;
                    case Talisman(enumParam2906):
                        var12 = enumParam2906;
                    case BagItem(enumParam2907):
                        var12 = enumParam2907;
                    case __D_Passive:
                        var12 = null;
                    case Consumable(enumParam2908):
                        var12 = enumParam2908;
                    case PreciousLoot(enumParam2909):
                        var12 = enumParam2909;
                    case Meta(enumParam2910):
                        var12 = enumParam2910;
                    case Perk(enumParam2911):
                        var12 = enumParam2911;
                    case Skin(enumParam2912):
                        var12 = enumParam2912;
                    case Head(enumParam2913):
                        var12 = enumParam2913;
                    case Aspect(enumParam2914):
                        var12 = enumParam2914;
                    case BossRushStatueUnlock(enumParam2915):
                        var12 = enumParam2915;
                }
                item4._itemData = dataItem2.byId.get(var12);
            }
            var56 = item4._itemData;
        }
        var rx: Float = cast(var56.props.range, Float) * 24.0;
        var ry: Float = this.owner.hei;
        if (this.item == null) {
            var58 = null;
        } else {
            var item5: tool.InventItem = this.item;
            if (item5._itemData == null) {
                dataItem3 = Data.item;
                kind4 = item5.kind;
                switch (kind4) {
                    case Weapon(enumParam2916):
                        var12 = enumParam2916;
                    case Active(enumParam2917):
                        var12 = enumParam2917;
                    case Talisman(enumParam2918):
                        var12 = enumParam2918;
                    case BagItem(enumParam2919):
                        var12 = enumParam2919;
                    case __D_Passive:
                        var12 = null;
                    case Consumable(enumParam2920):
                        var12 = enumParam2920;
                    case PreciousLoot(enumParam2921):
                        var12 = enumParam2921;
                    case Meta(enumParam2922):
                        var12 = enumParam2922;
                    case Perk(enumParam2923):
                        var12 = enumParam2923;
                    case Skin(enumParam2924):
                        var12 = enumParam2924;
                    case Head(enumParam2925):
                        var12 = enumParam2925;
                    case Aspect(enumParam2926):
                        var12 = enumParam2926;
                    case BossRushStatueUnlock(enumParam2927):
                        var12 = enumParam2927;
                }
                item5._itemData = dataItem3.byId.get(var12);
            }
            var58 = item5._itemData;
        }
        var color: Null<Int> = var58.props.color;
        var assetsFxTile: tool.FxTileCache = Assets.fxTile;
        var clamp: ((Float, Float, Float) -> Float) = MLib.fclamp;
        var ceil: ((Float) -> Int) = MLib.ceil;
        var brightnessInt: ((Int, Float) -> Int) = Color.brightnessInt;
        var atan2: ((Float, Float) -> Float) = Math.atan2;
        var abs: ((Float) -> Float) = MLib.fabs;
        var PIHALF: Float = 1.5707963267948966;
        var PI2: Float = 6.283185307179586;
        var PI: Float = 3.141592653589793;
        var GRID: Int = 24;
        var fx: Fx = fx2;
        var x: Float = var192 * 24.0;
        var y: Float = var202;
        var _assetsTiles: tool.FxTileCache = assetsFxTile;
        var r: Float = rx * 0.75;
        var p: HParticle = fx.allocDisk(x, y, r, 16539907, null);
        p.a = 0.5;
        p.set_lifeS(0.15);
        p = fx.allocRadius(x, y, r * 0.5, 16452356, null);
        p.a = 0.5;
        p.ds = 0.7;
        p.dsFrict = 0.4;
        p.set_lifeS(0.1);
        var n: Int = 50;
        var c0: Int = 16641137;
        var c1: Int = 16593922;
        for (i in 0...n) {
            var267 = 6.28 * i / n;
            var270 = rnd(0.0, 0.3, true);
            a1 = var267 + var270;
            var274 = rnd(0.0, 5.0, true);
            r1 = r + var274;
            var93 = cast _assetsTiles._fxDotWhite;
            var94 = cast _assetsTiles._fxDotWhite;
            random2 = Std.random(_assetsTiles._fxDotWhite.length);
            var96 = var93[random2];
            var277 = cos(a1);
            var98 = sin(a1);
            p = fx.allocTop(var96, x + var277 * r1, y + var98 * r1, (null : { var __alloc: Int; }));
            var286 = irnd(0, 2);
            if (var286 == 0) {
                var288 = c0;
            } else {
                var288 = c1;
            }
            var292 = 16777215 >>> 16;
            var99 = var288 >>> 16;
            var297 = var292 + (var99 - var292) * 1.0;
            p.r = Std.int((var292 + (var99 - var292) * 1.0 > 0.0 ? var297 + 0.5 : (var297 < 0.0 ? var297 - 0.5 : 0.0))) / 255.0;
            var311 = 16777215 >>> 8 & 255;
            var104 = var288 >>> 8 & 255;
            var318 = var311 + (var104 - var311) * 1.0;
            p.g = Std.int((var311 + (var104 - var311) * 1.0 > 0.0 ? var318 + 0.5 : (var318 < 0.0 ? var318 - 0.5 : 0.0))) / 255.0;
            var330 = 16777215 & 255;
            var106 = var288 & 255;
            var335 = var330 + (var106 - var330) * 1.0;
            p.b = Std.int((var330 + (var106 - var330) * 1.0 > 0.0 ? var335 + 0.5 : (var335 < 0.0 ? var335 - 0.5 : 0.0))) / 255.0;
            p.alphaFlicker = 0.5;
            p.set_lifeS(rnd(1.5, 3.0));
        }
        var n1: Int = 10;
        var nr: Int = 8;
        var c01: Int = 14334064;
        c1 = 16642988;
        for (rIdx in 0...nr) {
            base = rnd(0.0, 6.28);
            rFactor = sin(1.57 * rIdx / (nr - 1));
            for (i in 0...n1) {
                var367 = base + 6.28 * i / n1;
                var371 = rnd(0.0, 0.1, true);
                a1 = var367 + var371;
                var376 = r - 45.0 + rFactor * 45.0;
                var380 = rnd(0.0, 5.0, true);
                r = var376 + var380;
                var382 = irnd(0, 4);
                if (var382 == 0) {
                    var385 = cast _assetsTiles._fxHollowFace;
                    var389 = _assetsTiles._fxHollowFace[Std.random(_assetsTiles._fxHollowFace.length)];
                } else {
                    var393 = cast _assetsTiles._fxFace;
                    var389 = _assetsTiles._fxFace[Std.random(_assetsTiles._fxFace.length)];
                }
                var399 = cos(a1);
                var402 = sin(a1);
                p = fx.allocTop(var389, x + var399 * r, y + var402 * r, (null : { var __alloc: Int; }));
                var411 = irnd(0, 2);
                if (var411 == 0) {
                    var413 = c01;
                } else {
                    var413 = c1;
                }
                var417 = 16777215 >>> 16;
                var420 = var413 >>> 16;
                var423 = var417 + (var420 - var417) * 1.0;
                p.r = Std.int((var417 + (var420 - var417) * 1.0 > 0.0 ? var423 + 0.5 : (var423 < 0.0 ? var423 - 0.5 : 0.0))) / 255.0;
                var438 = 16777215 >>> 8 & 255;
                var443 = var413 >>> 8 & 255;
                var446 = var438 + (var443 - var438) * 1.0;
                p.g = Std.int((var438 + (var443 - var438) * 1.0 > 0.0 ? var446 + 0.5 : (var446 < 0.0 ? var446 - 0.5 : 0.0))) / 255.0;
                var459 = 16777215 & 255;
                var117 = var413 & 255;
                var464 = var459 + (var117 - var459) * 1.0;
                p.b = Std.int((var459 + (var117 - var459) * 1.0 > 0.0 ? var464 + 0.5 : (var464 < 0.0 ? var464 - 0.5 : 0.0))) / 255.0;
                var476 = rnd(0.4, 1.0);
                var485 = rnd(0.0, 0.3);
                var489 = rnd(0.25, 0.5);
                p.setFadeS(var476 * (0.8 - 0.6 * rFactor), var485, var489);
                var493 = rnd(0.25, 0.7, true);
                p.scaleX = var493;
                var497 = rnd(0.25, 0.7, true);
                p.scaleY = var497;
                var501 = rnd(0.96, 0.99);
                p.scaleMul = var501;
                var507 = rnd(0.0, 0.3, true);
                p.rotation = a1 + 1.57 + var507;
                var512 = rnd(3.0, 6.0);
                pY = p.y;
                var514 = y - p.y;
                pX = p.x;
                var517 = Math.atan2(var514, x - p.x);
                var518 = Math.cos(var517);
                p.dx = -var518 * var512;
                var521 = Math.sin(var517);
                p.dy = -var521 * var512;
                p.frictX = p.frictY = rnd(0.8, 0.94);
                var531 = rnd(2.0, 4.0);
                p.set_lifeS(var531);
                var536 = rnd(0.5, 2.5);
                p.data0 = var536 / 30.0;
                var122 = fx._delayedFall;
                p.onUpdate = fx._delayedFall;
                if (n1 * 0.5 < i) {
                    var546 = rnd(0.0, 0.2);
                    pFps = p.fps;
                    pFps2 = p.fps;
                    var549 = var546 * pFps2;
                    var551 = (var546 * pFps2 < 0.0 ? 0.0 : var549);
                    var123 = p.killed;
                    var123 = !p.killed && var551 <= 0.0;
                    p.visible = var123;
                    p.delayF = var551;
                }
            }
        }
        Boot.ME.slowMo(0.1, 0.5, null, null);
        if (this.item == null) {
            var557 = null;
        } else {
            var item6: tool.InventItem = this.item;
            if (item6._itemData == null) {
                dataItem4 = Data.item;
                kind5 = item6.kind;
                switch (kind5) {
                    case Weapon(enumParam2928):
                        var12 = enumParam2928;
                    case Active(enumParam2929):
                        var12 = enumParam2929;
                    case Talisman(enumParam2930):
                        var12 = enumParam2930;
                    case BagItem(enumParam2931):
                        var12 = enumParam2931;
                    case __D_Passive:
                        var12 = null;
                    case Consumable(enumParam2932):
                        var12 = enumParam2932;
                    case PreciousLoot(enumParam2933):
                        var12 = enumParam2933;
                    case Meta(enumParam2934):
                        var12 = enumParam2934;
                    case Perk(enumParam2935):
                        var12 = enumParam2935;
                    case Skin(enumParam2936):
                        var12 = enumParam2936;
                    case Head(enumParam2937):
                        var12 = enumParam2937;
                    case Aspect(enumParam2938):
                        var12 = enumParam2938;
                    case BossRushStatueUnlock(enumParam2939):
                        var12 = enumParam2939;
                }
                item6._itemData = dataItem4.byId.get(var12);
            }
            var557 = item6._itemData;
        }
        var a: tool.Area = new tool.Area(cast(var557.props.range, Float) * 24.0, null);
        var owner6: Entity = this.owner;
        var owner7: Entity = this.owner;
        a.setAbsolutePos((owner6.cx + owner6.xr) * 24.0, (owner7.cy + owner7.yr) * 24.0 - owner7.hei * 0.5);
        var owner8: Entity = this.owner;
        if (owner8._team == null) {
            var130 = null;
        } else {
            var var605: tool.Team = owner8._team;
            var130 = var605.opponentMobsIterator.reset(var605);
        }
        while (true) {
            var team2: tool.Team = var130.team;
            if (var130.team.opposingTeams == null) {
                break;
            }
            var team3: tool.Team = var130.team;
            if (var130.teamIdx >= var130.team.opposingTeams.length) {
                break;
            }
            var team4: tool.Team = var130.team;
            teamOpposingTeams = cast var130.team.opposingTeams;
            var teamIdx2: Int = var130.teamIdx;
            if (teamOpposingTeams[var130.teamIdx] != null) {
                var team5: tool.Team = var130.team;
                var teamOpposingTeams2: Array<tool.Team> = cast var130.team.opposingTeams;
                var teamIdx3: Int = var130.teamIdx;
                if (var130.memberIdx >= teamOpposingTeams2[var130.teamIdx].asMobs.length) {
                    break;
                }
                var e: en.Mob = var130.next();
                if (e.life > 0 && !e.destroyed) {
                    if (e.useRectHitbox) {
                        if (a.isCircle) {
                            if (a.relativeTo == null) {
                                var633 = a.x;
                            } else {
                                aRelativeTo2 = a.relativeTo;
                                cx2 = aRelativeTo2.cx;
                                cx3 = aRelativeTo2.cx;
                                xr2 = aRelativeTo2.xr;
                                var640 = (cx3 + aRelativeTo2.xr) * 24.0;
                                aRelativeTo = a.relativeTo;
                                var633 = var640 + a.x * a.relativeTo.dir;
                            }
                            eCx = e.cx;
                            eCx2 = e.cx;
                            eXr = e.xr;
                            var650 = (eCx2 + e.xr) * 24.0;
                            eRadius = e.radius;
                            var652 = var650 - e.radius;
                            aWidPx = a.widPx;
                            if (var633 >= var652 - a.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                if (a.relativeTo == null) {
                                    var663 = a.x;
                                } else {
                                    aRelativeTo3 = a.relativeTo;
                                    cx4 = aRelativeTo3.cx;
                                    cx5 = aRelativeTo3.cx;
                                    xr3 = aRelativeTo3.xr;
                                    var670 = (cx5 + aRelativeTo3.xr) * 24.0;
                                    aRelativeTo4 = a.relativeTo;
                                    var663 = var670 + a.x * a.relativeTo.dir;
                                }
                                eCx3 = e.cx;
                                eCx4 = e.cx;
                                eXr2 = e.xr;
                                var681 = (eCx4 + e.xr) * 24.0;
                                eRadius2 = e.radius;
                                var683 = var681 + e.radius;
                                aWidPx2 = a.widPx;
                                var135 = var663 < var683 + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var135 = false;
                            }
                            if (var135) {
                                if (a.relativeTo == null) {
                                    var694 = a.y;
                                } else {
                                    aRelativeTo5 = a.relativeTo;
                                    if (a.relativeTo.affects[0].length > 0) {
                                        aRelativeTo6 = a.relativeTo;
                                        cy2 = aRelativeTo6.cy;
                                        cy3 = aRelativeTo6.cy;
                                        yr2 = aRelativeTo6.yr;
                                        var710 = (cy3 + aRelativeTo6.yr) * 24.0;
                                        aRelativeTo7 = a.relativeTo;
                                        var694 = var710 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        aRelativeTo8 = a.relativeTo;
                                        cy4 = aRelativeTo8.cy;
                                        cy5 = aRelativeTo8.cy;
                                        yr3 = aRelativeTo8.yr;
                                        var723 = (cy5 + aRelativeTo8.yr) * 24.0;
                                        hei2 = aRelativeTo8.hei;
                                        var694 = var723 - aRelativeTo8.hei * 0.5 + a.y;
                                    }
                                }
                                eCy = e.cy;
                                eCy2 = e.cy;
                                eYr = e.yr;
                                var734 = (eCy2 + e.yr) * 24.0;
                                eHei = e.hei;
                                var738 = var734 - e.hei * 0.5;
                                eHei2 = e.hei;
                                var742 = var738 - e.hei * 0.5;
                                aWidPx3 = a.widPx;
                                var136 = var694 >= var742 - a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var136 = false;
                            }
                            if (var136) {
                                if (a.relativeTo == null) {
                                    var754 = a.y;
                                } else {
                                    aRelativeTo9 = a.relativeTo;
                                    if (a.relativeTo.affects[0].length > 0) {
                                        aRelativeTo10 = a.relativeTo;
                                        cy6 = aRelativeTo10.cy;
                                        cy7 = aRelativeTo10.cy;
                                        yr4 = aRelativeTo10.yr;
                                        var770 = (cy7 + aRelativeTo10.yr) * 24.0;
                                        aRelativeTo11 = a.relativeTo;
                                        var754 = var770 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        aRelativeTo12 = a.relativeTo;
                                        cy8 = aRelativeTo12.cy;
                                        cy9 = aRelativeTo12.cy;
                                        yr5 = aRelativeTo12.yr;
                                        var783 = (cy9 + aRelativeTo12.yr) * 24.0;
                                        hei3 = aRelativeTo12.hei;
                                        var754 = var783 - aRelativeTo12.hei * 0.5 + a.y;
                                    }
                                }
                                eCy3 = e.cy;
                                eCy4 = e.cy;
                                eYr2 = e.yr;
                                var794 = (eCy4 + e.yr) * 24.0;
                                eHei3 = e.hei;
                                var798 = var794 - e.hei * 0.5;
                                eHei4 = e.hei;
                                var802 = var798 + e.hei * 0.5;
                                aWidPx4 = a.widPx;
                                var123 = var754 < var802 + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var123 = false;
                            }
                        } else {
                            if (a.relativeTo == null) {
                                var816 = a.x;
                            } else {
                                aRelativeTo13 = a.relativeTo;
                                cx6 = aRelativeTo13.cx;
                                cx7 = aRelativeTo13.cx;
                                xr4 = aRelativeTo13.xr;
                                var823 = (cx7 + aRelativeTo13.xr) * 24.0;
                                aRelativeTo14 = a.relativeTo;
                                var816 = var823 + a.x * a.relativeTo.dir;
                            }
                            eCx5 = e.cx;
                            eCx6 = e.cx;
                            eXr3 = e.xr;
                            var834 = (eCx6 + e.xr) * 24.0;
                            eRadius3 = e.radius;
                            var836 = var834 - e.radius;
                            aWidPx5 = a.widPx;
                            if (var816 >= var836 - a.widPx * 0.5) {
                                if (a.relativeTo == null) {
                                    var842 = a.x;
                                } else {
                                    aRelativeTo15 = a.relativeTo;
                                    cx8 = aRelativeTo15.cx;
                                    cx9 = aRelativeTo15.cx;
                                    xr5 = aRelativeTo15.xr;
                                    var849 = (cx9 + aRelativeTo15.xr) * 24.0;
                                    aRelativeTo16 = a.relativeTo;
                                    var842 = var849 + a.x * a.relativeTo.dir;
                                }
                                eCx7 = e.cx;
                                eCx8 = e.cx;
                                eXr4 = e.xr;
                                var860 = (eCx8 + e.xr) * 24.0;
                                eRadius4 = e.radius;
                                var862 = var860 + e.radius;
                                aWidPx6 = a.widPx;
                                var867 = var842 < var862 + a.widPx * 0.5;
                            } else {
                                var867 = false;
                            }
                            if (var867) {
                                if (a.relativeTo == null) {
                                    var869 = a.y;
                                } else {
                                    aRelativeTo17 = a.relativeTo;
                                    if (a.relativeTo.affects[0].length > 0) {
                                        aRelativeTo18 = a.relativeTo;
                                        cy10 = aRelativeTo18.cy;
                                        cy11 = aRelativeTo18.cy;
                                        yr6 = aRelativeTo18.yr;
                                        var885 = (cy11 + aRelativeTo18.yr) * 24.0;
                                        aRelativeTo19 = a.relativeTo;
                                        var869 = var885 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        aRelativeTo20 = a.relativeTo;
                                        cy12 = aRelativeTo20.cy;
                                        cy13 = aRelativeTo20.cy;
                                        yr7 = aRelativeTo20.yr;
                                        var898 = (cy13 + aRelativeTo20.yr) * 24.0;
                                        hei4 = aRelativeTo20.hei;
                                        var869 = var898 - aRelativeTo20.hei * 0.5 + a.y;
                                    }
                                }
                                eCy5 = e.cy;
                                eCy6 = e.cy;
                                eYr3 = e.yr;
                                var909 = (eCy6 + e.yr) * 24.0;
                                eHei5 = e.hei;
                                var913 = var909 - e.hei * 0.5;
                                eHei6 = e.hei;
                                var917 = var913 - e.hei * 0.5;
                                aHeiPx = a.heiPx;
                                var922 = var869 >= var917 - a.heiPx * 0.5;
                            } else {
                                var922 = false;
                            }
                            if (var922) {
                                if (a.relativeTo == null) {
                                    var924 = a.y;
                                } else {
                                    aRelativeTo21 = a.relativeTo;
                                    if (a.relativeTo.affects[0].length > 0) {
                                        aRelativeTo22 = a.relativeTo;
                                        cy14 = aRelativeTo22.cy;
                                        cy15 = aRelativeTo22.cy;
                                        yr8 = aRelativeTo22.yr;
                                        var940 = (cy15 + aRelativeTo22.yr) * 24.0;
                                        aRelativeTo23 = a.relativeTo;
                                        var924 = var940 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        aRelativeTo24 = a.relativeTo;
                                        cy16 = aRelativeTo24.cy;
                                        cy17 = aRelativeTo24.cy;
                                        yr9 = aRelativeTo24.yr;
                                        var953 = (cy17 + aRelativeTo24.yr) * 24.0;
                                        hei5 = aRelativeTo24.hei;
                                        var924 = var953 - aRelativeTo24.hei * 0.5 + a.y;
                                    }
                                }
                                eCy7 = e.cy;
                                eCy8 = e.cy;
                                eYr4 = e.yr;
                                var964 = (eCy8 + e.yr) * 24.0;
                                eHei7 = e.hei;
                                var968 = var964 - e.hei * 0.5;
                                eHei8 = e.hei;
                                var972 = var968 + e.hei * 0.5;
                                aHeiPx2 = a.heiPx;
                                var123 = var924 < var972 + a.heiPx * 0.5;
                            } else {
                                var123 = false;
                            }
                        }
                    } else {
                        if (a.isCircle) {
                            if (a.relativeTo == null) {
                                var981 = a.x;
                            } else {
                                aRelativeTo25 = a.relativeTo;
                                cx10 = aRelativeTo25.cx;
                                cx11 = aRelativeTo25.cx;
                                xr6 = aRelativeTo25.xr;
                                var986 = cx11 + aRelativeTo25.xr;
                                aRelativeTo26 = a.relativeTo;
                                var981 = var986 * 24.0 + a.x * a.relativeTo.dir;
                            }
                            if (a.relativeTo == null) {
                                var997 = a.y;
                            } else {
                                aRelativeTo27 = a.relativeTo;
                                if (a.relativeTo.affects[0].length > 0) {
                                    aRelativeTo28 = a.relativeTo;
                                    cy18 = aRelativeTo28.cy;
                                    cy19 = aRelativeTo28.cy;
                                    yr10 = aRelativeTo28.yr;
                                    var1011 = cy19 + aRelativeTo28.yr;
                                    aRelativeTo29 = a.relativeTo;
                                    var997 = var1011 * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                } else {
                                    aRelativeTo30 = a.relativeTo;
                                    cy20 = aRelativeTo30.cy;
                                    cy21 = aRelativeTo30.cy;
                                    yr11 = aRelativeTo30.yr;
                                    var1025 = cy21 + aRelativeTo30.yr;
                                    hei6 = aRelativeTo30.hei;
                                    var997 = var1025 * 24.0 - aRelativeTo30.hei * 0.5 + a.y;
                                }
                            }
                            eCx9 = e.cx;
                            eCx10 = e.cx;
                            eXr5 = e.xr;
                            var1039 = (eCx10 + e.xr) * 24.0;
                            eCy9 = e.cy;
                            eCy10 = e.cy;
                            eYr5 = e.yr;
                            var1045 = (eCy10 + e.yr) * 24.0;
                            eHei9 = e.hei;
                            var1049 = var1045 - e.hei * 0.5;
                            aWidPx7 = a.widPx;
                            var1062 = a.widPx / 24.0 * 24.0 * 0.5;
                            eRadius5 = e.radius;
                            var1064 = var1062 + e.radius;
                            aWidPx8 = a.widPx;
                            var1066 = a.widPx / 24.0;
                            eRadius6 = e.radius;
                            var123 = (var981 - var1039) * (var981 - var1039) + (var997 - var1049) * (var997 - var1049) <= var1064 * (var1066 * 24.0 * 0.5 + e.radius);
                        } else {
                            if (a.relativeTo == null) {
                                var1076 = a.x;
                            } else {
                                aRelativeTo31 = a.relativeTo;
                                cx12 = aRelativeTo31.cx;
                                cx13 = aRelativeTo31.cx;
                                xr7 = aRelativeTo31.xr;
                                var1081 = cx13 + aRelativeTo31.xr;
                                aRelativeTo32 = a.relativeTo;
                                var1076 = var1081 * 24.0 + a.x * a.relativeTo.dir;
                            }
                            eCx11 = e.cx;
                            eCx12 = e.cx;
                            eXr6 = e.xr;
                            var1095 = (eCx12 + e.xr) * 24.0;
                            aWidPx9 = a.widPx;
                            var1099 = var1076 - a.widPx * 0.5;
                            eRadius7 = e.radius;
                            if (var1095 >= var1099 - e.radius * 0.75) {
                                if (a.relativeTo == null) {
                                    var1106 = a.x;
                                } else {
                                    aRelativeTo33 = a.relativeTo;
                                    cx14 = aRelativeTo33.cx;
                                    cx15 = aRelativeTo33.cx;
                                    xr8 = aRelativeTo33.xr;
                                    var1111 = cx15 + aRelativeTo33.xr;
                                    aRelativeTo34 = a.relativeTo;
                                    var1106 = var1111 * 24.0 + a.x * a.relativeTo.dir;
                                }
                                eCx13 = e.cx;
                                eCx14 = e.cx;
                                eXr7 = e.xr;
                                var1123 = eCx14 + e.xr;
                                aWidPx10 = a.widPx;
                                var1129 = var1106 + a.widPx * 0.5;
                                eRadius8 = e.radius;
                                var1134 = var1123 * 24.0 < var1129 + e.radius * 0.75;
                            } else {
                                var1134 = false;
                            }
                            if (var1134) {
                                if (a.relativeTo == null) {
                                    var1137 = a.y;
                                } else {
                                    aRelativeTo35 = a.relativeTo;
                                    if (a.relativeTo.affects[0].length > 0) {
                                        aRelativeTo36 = a.relativeTo;
                                        cy22 = aRelativeTo36.cy;
                                        cy23 = aRelativeTo36.cy;
                                        yr12 = aRelativeTo36.yr;
                                        var1151 = cy23 + aRelativeTo36.yr;
                                        aRelativeTo37 = a.relativeTo;
                                        var1137 = var1151 * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        aRelativeTo38 = a.relativeTo;
                                        cy24 = aRelativeTo38.cy;
                                        cy25 = aRelativeTo38.cy;
                                        yr13 = aRelativeTo38.yr;
                                        var1165 = cy25 + aRelativeTo38.yr;
                                        hei7 = aRelativeTo38.hei;
                                        var1137 = var1165 * 24.0 - aRelativeTo38.hei * 0.5 + a.y;
                                    }
                                }
                                eCy11 = e.cy;
                                eCy12 = e.cy;
                                eYr6 = e.yr;
                                var1179 = (eCy12 + e.yr) * 24.0;
                                eHei10 = e.hei;
                                var1183 = var1179 - e.hei * 0.5;
                                aHeiPx3 = a.heiPx;
                                var1187 = var1137 - a.heiPx * 0.5;
                                eRadius9 = e.radius;
                                var1192 = var1183 >= var1187 - e.radius * 0.75;
                            } else {
                                var1192 = false;
                            }
                            if (var1192) {
                                if (a.relativeTo == null) {
                                    var1195 = a.y;
                                } else {
                                    aRelativeTo39 = a.relativeTo;
                                    if (a.relativeTo.affects[0].length > 0) {
                                        aRelativeTo40 = a.relativeTo;
                                        cy26 = aRelativeTo40.cy;
                                        cy27 = aRelativeTo40.cy;
                                        yr14 = aRelativeTo40.yr;
                                        var1209 = cy27 + aRelativeTo40.yr;
                                        aRelativeTo41 = a.relativeTo;
                                        var1195 = var1209 * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        aRelativeTo42 = a.relativeTo;
                                        cy28 = aRelativeTo42.cy;
                                        cy29 = aRelativeTo42.cy;
                                        yr15 = aRelativeTo42.yr;
                                        var1223 = cy29 + aRelativeTo42.yr;
                                        hei8 = aRelativeTo42.hei;
                                        var1195 = var1223 * 24.0 - aRelativeTo42.hei * 0.5 + a.y;
                                    }
                                }
                                eCy13 = e.cy;
                                eCy14 = e.cy;
                                eYr7 = e.yr;
                                var1237 = (eCy14 + e.yr) * 24.0;
                                eHei11 = e.hei;
                                var1241 = var1237 - e.hei * 0.5;
                                aHeiPx4 = a.heiPx;
                                var1245 = var1195 + a.heiPx * 0.5;
                                eRadius10 = e.radius;
                                var123 = var1241 < var1245 + e.radius * 0.75;
                            } else {
                                var123 = false;
                            }
                        }
                    }
                } else {
                    var123 = false;
                }
                if (!var123) {
                    continue;
                }
                if (this.item == null) {
                    var1253 = null;
                } else {
                    item7 = this.item;
                    if (item7._itemData == null) {
                        dataItem5 = Data.item;
                        kind6 = item7.kind;
                        switch (kind6) {
                            case Weapon(enumParam2940):
                                var12 = enumParam2940;
                            case Active(enumParam2941):
                                var12 = enumParam2941;
                            case Talisman(enumParam2942):
                                var12 = enumParam2942;
                            case BagItem(enumParam2943):
                                var12 = enumParam2943;
                            case __D_Passive:
                                var12 = null;
                            case Consumable(enumParam2944):
                                var12 = enumParam2944;
                            case PreciousLoot(enumParam2945):
                                var12 = enumParam2945;
                            case Meta(enumParam2946):
                                var12 = enumParam2946;
                            case Perk(enumParam2947):
                                var12 = enumParam2947;
                            case Skin(enumParam2948):
                                var12 = enumParam2948;
                            case Head(enumParam2949):
                                var12 = enumParam2949;
                            case Aspect(enumParam2950):
                                var12 = enumParam2950;
                            case BossRushStatueUnlock(enumParam2951):
                                var12 = enumParam2951;
                        }
                        byId2 = dataItem5.byId;
                        item7._itemData = dataItem5.byId.get(var12);
                    }
                    var1253 = item7._itemData;
                }
                var props2: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; } = var1253.props;
                e.setAffectS(8, cast(var1253.props.duration2, Float));
                var owner9: Entity = this.owner;
                if (this.item == null) {
                    var137 = null;
                } else {
                    item8 = this.item;
                    if (item8._itemData == null) {
                        dataItem6 = Data.item;
                        kind7 = item8.kind;
                        switch (kind7) {
                            case Weapon(enumParam2952):
                                var12 = enumParam2952;
                            case Active(enumParam2953):
                                var12 = enumParam2953;
                            case Talisman(enumParam2954):
                                var12 = enumParam2954;
                            case BagItem(enumParam2955):
                                var12 = enumParam2955;
                            case __D_Passive:
                                var12 = null;
                            case Consumable(enumParam2956):
                                var12 = enumParam2956;
                            case PreciousLoot(enumParam2957):
                                var12 = enumParam2957;
                            case Meta(enumParam2958):
                                var12 = enumParam2958;
                            case Perk(enumParam2959):
                                var12 = enumParam2959;
                            case Skin(enumParam2960):
                                var12 = enumParam2960;
                            case Head(enumParam2961):
                                var12 = enumParam2961;
                            case Aspect(enumParam2962):
                                var12 = enumParam2962;
                            case BossRushStatueUnlock(enumParam2963):
                                var12 = enumParam2963;
                        }
                        byId3 = dataItem6.byId;
                        item8._itemData = dataItem6.byId.get(var12);
                    }
                    var137 = item8._itemData;
                }
                var props3: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; } = var137.props;
                e.bumpAwayFrom(owner9, var137.props.bump, null);
            } else {
                break;
            }
        }
        for (e1 in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 27931) : Array<en.Grenade>)) {
            if (e1.life > 0 && !e1.destroyed) {
                if (e1.life > 0 && !e1.destroyed) {
                    if (e1.useRectHitbox) {
                        if (a.isCircle) {
                            if (a.relativeTo == null) {
                                var1324 = a.x;
                            } else {
                                aRelativeTo43 = a.relativeTo;
                                cx16 = aRelativeTo43.cx;
                                cx17 = aRelativeTo43.cx;
                                xr9 = aRelativeTo43.xr;
                                var1331 = (cx17 + aRelativeTo43.xr) * 24.0;
                                aRelativeTo44 = a.relativeTo;
                                var1324 = var1331 + a.x * a.relativeTo.dir;
                            }
                            e1Cx = e1.cx;
                            e1Cx2 = e1.cx;
                            e1Xr = e1.xr;
                            var1342 = (e1Cx2 + e1.xr) * 24.0;
                            e1Radius = e1.radius;
                            var1344 = var1342 - e1.radius;
                            aWidPx11 = a.widPx;
                            if (var1324 >= var1344 - a.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                if (a.relativeTo == null) {
                                    var1356 = a.x;
                                } else {
                                    aRelativeTo45 = a.relativeTo;
                                    cx18 = aRelativeTo45.cx;
                                    cx19 = aRelativeTo45.cx;
                                    xr10 = aRelativeTo45.xr;
                                    var1363 = (cx19 + aRelativeTo45.xr) * 24.0;
                                    aRelativeTo46 = a.relativeTo;
                                    var1356 = var1363 + a.x * a.relativeTo.dir;
                                }
                                e1Cx3 = e1.cx;
                                e1Cx4 = e1.cx;
                                e1Xr2 = e1.xr;
                                var1374 = (e1Cx4 + e1.xr) * 24.0;
                                e1Radius2 = e1.radius;
                                var1376 = var1374 + e1.radius;
                                aWidPx12 = a.widPx;
                                var1387 = var1356 < var1376 + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var1387 = false;
                            }
                            if (var1387) {
                                if (a.relativeTo == null) {
                                    var1389 = a.y;
                                } else {
                                    aRelativeTo47 = a.relativeTo;
                                    if (a.relativeTo.affects[0].length > 0) {
                                        aRelativeTo48 = a.relativeTo;
                                        cy30 = aRelativeTo48.cy;
                                        cy31 = aRelativeTo48.cy;
                                        yr16 = aRelativeTo48.yr;
                                        var1405 = (cy31 + aRelativeTo48.yr) * 24.0;
                                        aRelativeTo49 = a.relativeTo;
                                        var1389 = var1405 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        aRelativeTo50 = a.relativeTo;
                                        cy32 = aRelativeTo50.cy;
                                        cy33 = aRelativeTo50.cy;
                                        yr17 = aRelativeTo50.yr;
                                        var1418 = (cy33 + aRelativeTo50.yr) * 24.0;
                                        hei9 = aRelativeTo50.hei;
                                        var1389 = var1418 - aRelativeTo50.hei * 0.5 + a.y;
                                    }
                                }
                                e1Cy = e1.cy;
                                e1Cy2 = e1.cy;
                                e1Yr = e1.yr;
                                var1429 = (e1Cy2 + e1.yr) * 24.0;
                                e1Hei = e1.hei;
                                var1433 = var1429 - e1.hei * 0.5;
                                e1Hei2 = e1.hei;
                                var1437 = var1433 - e1.hei * 0.5;
                                aWidPx13 = a.widPx;
                                var1448 = var1389 >= var1437 - a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var1448 = false;
                            }
                            if (var1448) {
                                if (a.relativeTo == null) {
                                    var1450 = a.y;
                                } else {
                                    aRelativeTo51 = a.relativeTo;
                                    if (a.relativeTo.affects[0].length > 0) {
                                        aRelativeTo52 = a.relativeTo;
                                        cy34 = aRelativeTo52.cy;
                                        cy35 = aRelativeTo52.cy;
                                        yr18 = aRelativeTo52.yr;
                                        var1466 = (cy35 + aRelativeTo52.yr) * 24.0;
                                        aRelativeTo53 = a.relativeTo;
                                        var1450 = var1466 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        aRelativeTo54 = a.relativeTo;
                                        cy36 = aRelativeTo54.cy;
                                        cy37 = aRelativeTo54.cy;
                                        yr19 = aRelativeTo54.yr;
                                        var1479 = (cy37 + aRelativeTo54.yr) * 24.0;
                                        hei10 = aRelativeTo54.hei;
                                        var1450 = var1479 - aRelativeTo54.hei * 0.5 + a.y;
                                    }
                                }
                                e1Cy3 = e1.cy;
                                e1Cy4 = e1.cy;
                                e1Yr2 = e1.yr;
                                var1490 = (e1Cy4 + e1.yr) * 24.0;
                                e1Hei3 = e1.hei;
                                var1494 = var1490 - e1.hei * 0.5;
                                e1Hei4 = e1.hei;
                                var1498 = var1494 + e1.hei * 0.5;
                                aWidPx14 = a.widPx;
                                var123 = var1450 < var1498 + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var123 = false;
                            }
                        } else {
                            if (a.relativeTo == null) {
                                var1512 = a.x;
                            } else {
                                aRelativeTo55 = a.relativeTo;
                                cx20 = aRelativeTo55.cx;
                                cx21 = aRelativeTo55.cx;
                                xr11 = aRelativeTo55.xr;
                                var1519 = (cx21 + aRelativeTo55.xr) * 24.0;
                                aRelativeTo56 = a.relativeTo;
                                var1512 = var1519 + a.x * a.relativeTo.dir;
                            }
                            e1Cx5 = e1.cx;
                            e1Cx6 = e1.cx;
                            e1Xr3 = e1.xr;
                            var1530 = (e1Cx6 + e1.xr) * 24.0;
                            e1Radius3 = e1.radius;
                            var1532 = var1530 - e1.radius;
                            aWidPx15 = a.widPx;
                            if (var1512 >= var1532 - a.widPx * 0.5) {
                                if (a.relativeTo == null) {
                                    var1538 = a.x;
                                } else {
                                    aRelativeTo57 = a.relativeTo;
                                    cx22 = aRelativeTo57.cx;
                                    cx23 = aRelativeTo57.cx;
                                    xr12 = aRelativeTo57.xr;
                                    var1545 = (cx23 + aRelativeTo57.xr) * 24.0;
                                    aRelativeTo58 = a.relativeTo;
                                    var1538 = var1545 + a.x * a.relativeTo.dir;
                                }
                                e1Cx7 = e1.cx;
                                e1Cx8 = e1.cx;
                                e1Xr4 = e1.xr;
                                var1556 = (e1Cx8 + e1.xr) * 24.0;
                                e1Radius4 = e1.radius;
                                var1558 = var1556 + e1.radius;
                                aWidPx16 = a.widPx;
                                var1563 = var1538 < var1558 + a.widPx * 0.5;
                            } else {
                                var1563 = false;
                            }
                            if (var1563) {
                                if (a.relativeTo == null) {
                                    var1565 = a.y;
                                } else {
                                    aRelativeTo59 = a.relativeTo;
                                    if (a.relativeTo.affects[0].length > 0) {
                                        aRelativeTo60 = a.relativeTo;
                                        cy38 = aRelativeTo60.cy;
                                        cy39 = aRelativeTo60.cy;
                                        yr20 = aRelativeTo60.yr;
                                        var1581 = (cy39 + aRelativeTo60.yr) * 24.0;
                                        aRelativeTo61 = a.relativeTo;
                                        var1565 = var1581 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        aRelativeTo62 = a.relativeTo;
                                        cy40 = aRelativeTo62.cy;
                                        cy41 = aRelativeTo62.cy;
                                        yr21 = aRelativeTo62.yr;
                                        var1594 = (cy41 + aRelativeTo62.yr) * 24.0;
                                        hei11 = aRelativeTo62.hei;
                                        var1565 = var1594 - aRelativeTo62.hei * 0.5 + a.y;
                                    }
                                }
                                e1Cy5 = e1.cy;
                                e1Cy6 = e1.cy;
                                e1Yr3 = e1.yr;
                                var1605 = (e1Cy6 + e1.yr) * 24.0;
                                e1Hei5 = e1.hei;
                                var1609 = var1605 - e1.hei * 0.5;
                                e1Hei6 = e1.hei;
                                var1613 = var1609 - e1.hei * 0.5;
                                aHeiPx5 = a.heiPx;
                                var1618 = var1565 >= var1613 - a.heiPx * 0.5;
                            } else {
                                var1618 = false;
                            }
                            if (var1618) {
                                if (a.relativeTo == null) {
                                    var1620 = a.y;
                                } else {
                                    aRelativeTo63 = a.relativeTo;
                                    if (a.relativeTo.affects[0].length > 0) {
                                        aRelativeTo64 = a.relativeTo;
                                        cy42 = aRelativeTo64.cy;
                                        cy43 = aRelativeTo64.cy;
                                        yr22 = aRelativeTo64.yr;
                                        var1636 = (cy43 + aRelativeTo64.yr) * 24.0;
                                        aRelativeTo65 = a.relativeTo;
                                        var1620 = var1636 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        aRelativeTo66 = a.relativeTo;
                                        cy44 = aRelativeTo66.cy;
                                        cy45 = aRelativeTo66.cy;
                                        yr23 = aRelativeTo66.yr;
                                        var1649 = (cy45 + aRelativeTo66.yr) * 24.0;
                                        hei12 = aRelativeTo66.hei;
                                        var1620 = var1649 - aRelativeTo66.hei * 0.5 + a.y;
                                    }
                                }
                                e1Cy7 = e1.cy;
                                e1Cy8 = e1.cy;
                                e1Yr4 = e1.yr;
                                var1660 = (e1Cy8 + e1.yr) * 24.0;
                                e1Hei7 = e1.hei;
                                var1664 = var1660 - e1.hei * 0.5;
                                e1Hei8 = e1.hei;
                                var1668 = var1664 + e1.hei * 0.5;
                                aHeiPx6 = a.heiPx;
                                var123 = var1620 < var1668 + a.heiPx * 0.5;
                            } else {
                                var123 = false;
                            }
                        }
                    } else {
                        if (a.isCircle) {
                            if (a.relativeTo == null) {
                                var1677 = a.x;
                            } else {
                                aRelativeTo67 = a.relativeTo;
                                cx24 = aRelativeTo67.cx;
                                cx25 = aRelativeTo67.cx;
                                xr13 = aRelativeTo67.xr;
                                var1682 = cx25 + aRelativeTo67.xr;
                                aRelativeTo68 = a.relativeTo;
                                var1677 = var1682 * 24.0 + a.x * a.relativeTo.dir;
                            }
                            if (a.relativeTo == null) {
                                var1693 = a.y;
                            } else {
                                aRelativeTo69 = a.relativeTo;
                                if (a.relativeTo.affects[0].length > 0) {
                                    aRelativeTo70 = a.relativeTo;
                                    cy46 = aRelativeTo70.cy;
                                    cy47 = aRelativeTo70.cy;
                                    yr24 = aRelativeTo70.yr;
                                    var1707 = cy47 + aRelativeTo70.yr;
                                    aRelativeTo71 = a.relativeTo;
                                    var1693 = var1707 * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                } else {
                                    aRelativeTo72 = a.relativeTo;
                                    cy48 = aRelativeTo72.cy;
                                    cy49 = aRelativeTo72.cy;
                                    yr25 = aRelativeTo72.yr;
                                    var1721 = cy49 + aRelativeTo72.yr;
                                    hei13 = aRelativeTo72.hei;
                                    var1693 = var1721 * 24.0 - aRelativeTo72.hei * 0.5 + a.y;
                                }
                            }
                            e1Cx9 = e1.cx;
                            e1Cx10 = e1.cx;
                            e1Xr5 = e1.xr;
                            var1735 = (e1Cx10 + e1.xr) * 24.0;
                            e1Cy9 = e1.cy;
                            e1Cy10 = e1.cy;
                            e1Yr5 = e1.yr;
                            var1741 = (e1Cy10 + e1.yr) * 24.0;
                            e1Hei9 = e1.hei;
                            var1745 = var1741 - e1.hei * 0.5;
                            aWidPx17 = a.widPx;
                            var1759 = a.widPx / 24.0 * 24.0 * 0.5;
                            e1Radius5 = e1.radius;
                            var1761 = var1759 + e1.radius;
                            aWidPx18 = a.widPx;
                            var1764 = a.widPx / 24.0;
                            e1Radius6 = e1.radius;
                            var123 = (var1677 - var1735) * (var1677 - var1735) + (var1693 - var1745) * (var1693 - var1745) <= var1761 * (var1764 * 24.0 * 0.5 + e1.radius);
                        } else {
                            if (a.relativeTo == null) {
                                var1774 = a.x;
                            } else {
                                aRelativeTo73 = a.relativeTo;
                                cx26 = aRelativeTo73.cx;
                                cx27 = aRelativeTo73.cx;
                                xr14 = aRelativeTo73.xr;
                                var1779 = cx27 + aRelativeTo73.xr;
                                aRelativeTo74 = a.relativeTo;
                                var1774 = var1779 * 24.0 + a.x * a.relativeTo.dir;
                            }
                            e1Cx11 = e1.cx;
                            e1Cx12 = e1.cx;
                            e1Xr6 = e1.xr;
                            var1793 = (e1Cx12 + e1.xr) * 24.0;
                            aWidPx19 = a.widPx;
                            var1797 = var1774 - a.widPx * 0.5;
                            e1Radius7 = e1.radius;
                            if (var1793 >= var1797 - e1.radius * 0.75) {
                                if (a.relativeTo == null) {
                                    var1804 = a.x;
                                } else {
                                    aRelativeTo75 = a.relativeTo;
                                    cx28 = aRelativeTo75.cx;
                                    cx29 = aRelativeTo75.cx;
                                    xr15 = aRelativeTo75.xr;
                                    var1809 = cx29 + aRelativeTo75.xr;
                                    aRelativeTo76 = a.relativeTo;
                                    var1804 = var1809 * 24.0 + a.x * a.relativeTo.dir;
                                }
                                e1Cx13 = e1.cx;
                                e1Cx14 = e1.cx;
                                e1Xr7 = e1.xr;
                                var1821 = e1Cx14 + e1.xr;
                                aWidPx20 = a.widPx;
                                var1827 = var1804 + a.widPx * 0.5;
                                e1Radius8 = e1.radius;
                                var1832 = var1821 * 24.0 < var1827 + e1.radius * 0.75;
                            } else {
                                var1832 = false;
                            }
                            if (var1832) {
                                if (a.relativeTo == null) {
                                    var1835 = a.y;
                                } else {
                                    aRelativeTo77 = a.relativeTo;
                                    if (a.relativeTo.affects[0].length > 0) {
                                        aRelativeTo78 = a.relativeTo;
                                        cy50 = aRelativeTo78.cy;
                                        cy51 = aRelativeTo78.cy;
                                        yr26 = aRelativeTo78.yr;
                                        var1849 = cy51 + aRelativeTo78.yr;
                                        aRelativeTo79 = a.relativeTo;
                                        var1835 = var1849 * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        aRelativeTo80 = a.relativeTo;
                                        cy52 = aRelativeTo80.cy;
                                        cy53 = aRelativeTo80.cy;
                                        yr27 = aRelativeTo80.yr;
                                        var1863 = cy53 + aRelativeTo80.yr;
                                        hei14 = aRelativeTo80.hei;
                                        var1835 = var1863 * 24.0 - aRelativeTo80.hei * 0.5 + a.y;
                                    }
                                }
                                e1Cy11 = e1.cy;
                                e1Cy12 = e1.cy;
                                e1Yr6 = e1.yr;
                                var1877 = (e1Cy12 + e1.yr) * 24.0;
                                e1Hei10 = e1.hei;
                                var1881 = var1877 - e1.hei * 0.5;
                                aHeiPx7 = a.heiPx;
                                var1885 = var1835 - a.heiPx * 0.5;
                                e1Radius9 = e1.radius;
                                var1890 = var1881 >= var1885 - e1.radius * 0.75;
                            } else {
                                var1890 = false;
                            }
                            if (var1890) {
                                if (a.relativeTo == null) {
                                    var1893 = a.y;
                                } else {
                                    aRelativeTo81 = a.relativeTo;
                                    if (a.relativeTo.affects[0].length > 0) {
                                        aRelativeTo82 = a.relativeTo;
                                        cy54 = aRelativeTo82.cy;
                                        cy55 = aRelativeTo82.cy;
                                        yr28 = aRelativeTo82.yr;
                                        var1907 = cy55 + aRelativeTo82.yr;
                                        aRelativeTo83 = a.relativeTo;
                                        var1893 = var1907 * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        aRelativeTo84 = a.relativeTo;
                                        cy56 = aRelativeTo84.cy;
                                        cy57 = aRelativeTo84.cy;
                                        yr29 = aRelativeTo84.yr;
                                        var1921 = cy57 + aRelativeTo84.yr;
                                        hei15 = aRelativeTo84.hei;
                                        var1893 = var1921 * 24.0 - aRelativeTo84.hei * 0.5 + a.y;
                                    }
                                }
                                e1Cy13 = e1.cy;
                                e1Cy14 = e1.cy;
                                e1Yr7 = e1.yr;
                                var1935 = (e1Cy14 + e1.yr) * 24.0;
                                e1Hei11 = e1.hei;
                                var1939 = var1935 - e1.hei * 0.5;
                                aHeiPx8 = a.heiPx;
                                var1943 = var1893 + a.heiPx * 0.5;
                                e1Radius10 = e1.radius;
                                var123 = var1939 < var1943 + e1.radius * 0.75;
                            } else {
                                var123 = false;
                            }
                        }
                    }
                } else {
                    var123 = false;
                }
            } else {
                var123 = false;
            }
            if (var123 && this.owner.isOpponent(e1)) {
                item9 = this.item;
                tier3 = this.tier;
                for (g in e1.counter(item9, tier3, false)) {
                    owner10 = this.owner;
                    if (e1 == null) {
                        var1960 = owner10.dir;
                    } else {
                        cx30 = owner10.cx;
                        cx31 = owner10.cx;
                        xr16 = owner10.xr;
                        var1964 = cx31 + owner10.xr;
                        e1Cx15 = e1.cx;
                        e1Cx16 = e1.cx;
                        e1Xr8 = e1.xr;
                        var1960 = ((e1Cx16 + e1.xr) * 24.0 < var1964 * 24.0 ? -1 : 1);
                    }
                    g.dx = var1960 * (0.4 + Math.random() * 0.19999999999999996);
                }
                owner11 = this.owner;
                owner2 = (cast this.owner : en.Hero);
                item10 = this.item;
                owner2.resetCooldownForItem(this.item);
                this.parriedSomething = true;
            }
        }
        for (e2 in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 1428) : Array<en.Bullet>)) {
            if (e2.life > 0 && !e2.destroyed) {
                if (e2.life > 0 && !e2.destroyed) {
                    if (e2.useRectHitbox) {
                        if (a.isCircle) {
                            if (a.relativeTo == null) {
                                var2002 = a.x;
                            } else {
                                aRelativeTo85 = a.relativeTo;
                                cx32 = aRelativeTo85.cx;
                                cx33 = aRelativeTo85.cx;
                                xr17 = aRelativeTo85.xr;
                                var2009 = (cx33 + aRelativeTo85.xr) * 24.0;
                                aRelativeTo86 = a.relativeTo;
                                var2002 = var2009 + a.x * a.relativeTo.dir;
                            }
                            e2Cx = e2.cx;
                            e2Cx2 = e2.cx;
                            e2Xr = e2.xr;
                            var2020 = (e2Cx2 + e2.xr) * 24.0;
                            e2Radius = e2.radius;
                            var2022 = var2020 - e2.radius;
                            aWidPx21 = a.widPx;
                            if (var2002 >= var2022 - a.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                if (a.relativeTo == null) {
                                    var2034 = a.x;
                                } else {
                                    aRelativeTo87 = a.relativeTo;
                                    cx34 = aRelativeTo87.cx;
                                    cx35 = aRelativeTo87.cx;
                                    xr18 = aRelativeTo87.xr;
                                    var2041 = (cx35 + aRelativeTo87.xr) * 24.0;
                                    aRelativeTo88 = a.relativeTo;
                                    var2034 = var2041 + a.x * a.relativeTo.dir;
                                }
                                e2Cx3 = e2.cx;
                                e2Cx4 = e2.cx;
                                e2Xr2 = e2.xr;
                                var2052 = (e2Cx4 + e2.xr) * 24.0;
                                e2Radius2 = e2.radius;
                                var2054 = var2052 + e2.radius;
                                aWidPx22 = a.widPx;
                                var2065 = var2034 < var2054 + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var2065 = false;
                            }
                            if (var2065) {
                                if (a.relativeTo == null) {
                                    var2067 = a.y;
                                } else {
                                    aRelativeTo89 = a.relativeTo;
                                    if (a.relativeTo.affects[0].length > 0) {
                                        aRelativeTo90 = a.relativeTo;
                                        cy58 = aRelativeTo90.cy;
                                        cy59 = aRelativeTo90.cy;
                                        yr30 = aRelativeTo90.yr;
                                        var2083 = (cy59 + aRelativeTo90.yr) * 24.0;
                                        aRelativeTo91 = a.relativeTo;
                                        var2067 = var2083 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        aRelativeTo92 = a.relativeTo;
                                        cy60 = aRelativeTo92.cy;
                                        cy61 = aRelativeTo92.cy;
                                        yr31 = aRelativeTo92.yr;
                                        var2096 = (cy61 + aRelativeTo92.yr) * 24.0;
                                        hei16 = aRelativeTo92.hei;
                                        var2067 = var2096 - aRelativeTo92.hei * 0.5 + a.y;
                                    }
                                }
                                e2Cy = e2.cy;
                                e2Cy2 = e2.cy;
                                e2Yr = e2.yr;
                                var2107 = (e2Cy2 + e2.yr) * 24.0;
                                e2Hei = e2.hei;
                                var2111 = var2107 - e2.hei * 0.5;
                                e2Hei2 = e2.hei;
                                var2115 = var2111 - e2.hei * 0.5;
                                aWidPx23 = a.widPx;
                                var141 = var2067 >= var2115 - a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var141 = false;
                            }
                            if (var141) {
                                if (a.relativeTo == null) {
                                    var2127 = a.y;
                                } else {
                                    aRelativeTo93 = a.relativeTo;
                                    if (a.relativeTo.affects[0].length > 0) {
                                        aRelativeTo94 = a.relativeTo;
                                        cy62 = aRelativeTo94.cy;
                                        cy63 = aRelativeTo94.cy;
                                        yr32 = aRelativeTo94.yr;
                                        var2143 = (cy63 + aRelativeTo94.yr) * 24.0;
                                        aRelativeTo95 = a.relativeTo;
                                        var2127 = var2143 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        aRelativeTo96 = a.relativeTo;
                                        cy64 = aRelativeTo96.cy;
                                        cy65 = aRelativeTo96.cy;
                                        yr33 = aRelativeTo96.yr;
                                        var2156 = (cy65 + aRelativeTo96.yr) * 24.0;
                                        hei17 = aRelativeTo96.hei;
                                        var2127 = var2156 - aRelativeTo96.hei * 0.5 + a.y;
                                    }
                                }
                                e2Cy3 = e2.cy;
                                e2Cy4 = e2.cy;
                                e2Yr2 = e2.yr;
                                var2167 = (e2Cy4 + e2.yr) * 24.0;
                                e2Hei3 = e2.hei;
                                var2171 = var2167 - e2.hei * 0.5;
                                e2Hei4 = e2.hei;
                                var2175 = var2171 + e2.hei * 0.5;
                                aWidPx24 = a.widPx;
                                var123 = var2127 < var2175 + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var123 = false;
                            }
                        } else {
                            if (a.relativeTo == null) {
                                var2189 = a.x;
                            } else {
                                aRelativeTo97 = a.relativeTo;
                                cx36 = aRelativeTo97.cx;
                                cx37 = aRelativeTo97.cx;
                                xr19 = aRelativeTo97.xr;
                                var2196 = (cx37 + aRelativeTo97.xr) * 24.0;
                                aRelativeTo98 = a.relativeTo;
                                var2189 = var2196 + a.x * a.relativeTo.dir;
                            }
                            e2Cx5 = e2.cx;
                            e2Cx6 = e2.cx;
                            e2Xr3 = e2.xr;
                            var2207 = (e2Cx6 + e2.xr) * 24.0;
                            e2Radius3 = e2.radius;
                            var2209 = var2207 - e2.radius;
                            aWidPx25 = a.widPx;
                            if (var2189 >= var2209 - a.widPx * 0.5) {
                                if (a.relativeTo == null) {
                                    var2215 = a.x;
                                } else {
                                    aRelativeTo99 = a.relativeTo;
                                    cx38 = aRelativeTo99.cx;
                                    cx39 = aRelativeTo99.cx;
                                    xr20 = aRelativeTo99.xr;
                                    var2222 = (cx39 + aRelativeTo99.xr) * 24.0;
                                    aRelativeTo100 = a.relativeTo;
                                    var2215 = var2222 + a.x * a.relativeTo.dir;
                                }
                                e2Cx7 = e2.cx;
                                e2Cx8 = e2.cx;
                                e2Xr4 = e2.xr;
                                var2233 = (e2Cx8 + e2.xr) * 24.0;
                                e2Radius4 = e2.radius;
                                var2235 = var2233 + e2.radius;
                                aWidPx26 = a.widPx;
                                var2240 = var2215 < var2235 + a.widPx * 0.5;
                            } else {
                                var2240 = false;
                            }
                            if (var2240) {
                                if (a.relativeTo == null) {
                                    var2242 = a.y;
                                } else {
                                    aRelativeTo101 = a.relativeTo;
                                    if (a.relativeTo.affects[0].length > 0) {
                                        aRelativeTo102 = a.relativeTo;
                                        cy66 = aRelativeTo102.cy;
                                        cy67 = aRelativeTo102.cy;
                                        yr34 = aRelativeTo102.yr;
                                        var2258 = (cy67 + aRelativeTo102.yr) * 24.0;
                                        aRelativeTo103 = a.relativeTo;
                                        var2242 = var2258 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        aRelativeTo104 = a.relativeTo;
                                        cy68 = aRelativeTo104.cy;
                                        cy69 = aRelativeTo104.cy;
                                        yr35 = aRelativeTo104.yr;
                                        var2271 = (cy69 + aRelativeTo104.yr) * 24.0;
                                        hei18 = aRelativeTo104.hei;
                                        var2242 = var2271 - aRelativeTo104.hei * 0.5 + a.y;
                                    }
                                }
                                e2Cy5 = e2.cy;
                                e2Cy6 = e2.cy;
                                e2Yr3 = e2.yr;
                                var2282 = (e2Cy6 + e2.yr) * 24.0;
                                e2Hei5 = e2.hei;
                                var2286 = var2282 - e2.hei * 0.5;
                                e2Hei6 = e2.hei;
                                var2290 = var2286 - e2.hei * 0.5;
                                aHeiPx9 = a.heiPx;
                                var2295 = var2242 >= var2290 - a.heiPx * 0.5;
                            } else {
                                var2295 = false;
                            }
                            if (var2295) {
                                if (a.relativeTo == null) {
                                    var2297 = a.y;
                                } else {
                                    aRelativeTo105 = a.relativeTo;
                                    if (a.relativeTo.affects[0].length > 0) {
                                        aRelativeTo106 = a.relativeTo;
                                        cy70 = aRelativeTo106.cy;
                                        cy71 = aRelativeTo106.cy;
                                        yr36 = aRelativeTo106.yr;
                                        var2313 = (cy71 + aRelativeTo106.yr) * 24.0;
                                        aRelativeTo107 = a.relativeTo;
                                        var2297 = var2313 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        aRelativeTo108 = a.relativeTo;
                                        cy72 = aRelativeTo108.cy;
                                        cy73 = aRelativeTo108.cy;
                                        yr37 = aRelativeTo108.yr;
                                        var2326 = (cy73 + aRelativeTo108.yr) * 24.0;
                                        hei19 = aRelativeTo108.hei;
                                        var2297 = var2326 - aRelativeTo108.hei * 0.5 + a.y;
                                    }
                                }
                                e2Cy7 = e2.cy;
                                e2Cy8 = e2.cy;
                                e2Yr4 = e2.yr;
                                var2337 = (e2Cy8 + e2.yr) * 24.0;
                                e2Hei7 = e2.hei;
                                var2341 = var2337 - e2.hei * 0.5;
                                e2Hei8 = e2.hei;
                                var2345 = var2341 + e2.hei * 0.5;
                                aHeiPx10 = a.heiPx;
                                var123 = var2297 < var2345 + a.heiPx * 0.5;
                            } else {
                                var123 = false;
                            }
                        }
                    } else {
                        if (a.isCircle) {
                            if (a.relativeTo == null) {
                                var2355 = a.x;
                            } else {
                                aRelativeTo109 = a.relativeTo;
                                cx40 = aRelativeTo109.cx;
                                cx41 = aRelativeTo109.cx;
                                xr21 = aRelativeTo109.xr;
                                var2360 = cx41 + aRelativeTo109.xr;
                                aRelativeTo110 = a.relativeTo;
                                var2355 = var2360 * 24.0 + a.x * a.relativeTo.dir;
                            }
                            if (a.relativeTo == null) {
                                var2371 = a.y;
                            } else {
                                aRelativeTo111 = a.relativeTo;
                                if (a.relativeTo.affects[0].length > 0) {
                                    aRelativeTo112 = a.relativeTo;
                                    cy74 = aRelativeTo112.cy;
                                    cy75 = aRelativeTo112.cy;
                                    yr38 = aRelativeTo112.yr;
                                    var2385 = cy75 + aRelativeTo112.yr;
                                    aRelativeTo113 = a.relativeTo;
                                    var2371 = var2385 * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                } else {
                                    aRelativeTo114 = a.relativeTo;
                                    cy76 = aRelativeTo114.cy;
                                    cy77 = aRelativeTo114.cy;
                                    yr39 = aRelativeTo114.yr;
                                    var2399 = cy77 + aRelativeTo114.yr;
                                    hei20 = aRelativeTo114.hei;
                                    var2371 = var2399 * 24.0 - aRelativeTo114.hei * 0.5 + a.y;
                                }
                            }
                            e2Cx9 = e2.cx;
                            e2Cx10 = e2.cx;
                            e2Xr5 = e2.xr;
                            var2413 = (e2Cx10 + e2.xr) * 24.0;
                            e2Cy9 = e2.cy;
                            e2Cy10 = e2.cy;
                            e2Yr5 = e2.yr;
                            var2419 = (e2Cy10 + e2.yr) * 24.0;
                            e2Hei9 = e2.hei;
                            var2423 = var2419 - e2.hei * 0.5;
                            aWidPx27 = a.widPx;
                            var2437 = a.widPx / 24.0 * 24.0 * 0.5;
                            e2Radius5 = e2.radius;
                            var2439 = var2437 + e2.radius;
                            aWidPx28 = a.widPx;
                            var2442 = a.widPx / 24.0;
                            e2Radius6 = e2.radius;
                            var123 = (var2355 - var2413) * (var2355 - var2413) + (var2371 - var2423) * (var2371 - var2423) <= var2439 * (var2442 * 24.0 * 0.5 + e2.radius);
                        } else {
                            if (a.relativeTo == null) {
                                var2453 = a.x;
                            } else {
                                aRelativeTo115 = a.relativeTo;
                                cx42 = aRelativeTo115.cx;
                                cx43 = aRelativeTo115.cx;
                                xr22 = aRelativeTo115.xr;
                                var2458 = cx43 + aRelativeTo115.xr;
                                aRelativeTo116 = a.relativeTo;
                                var2453 = var2458 * 24.0 + a.x * a.relativeTo.dir;
                            }
                            e2Cx11 = e2.cx;
                            e2Cx12 = e2.cx;
                            e2Xr6 = e2.xr;
                            var2472 = (e2Cx12 + e2.xr) * 24.0;
                            aWidPx29 = a.widPx;
                            var2476 = var2453 - a.widPx * 0.5;
                            e2Radius7 = e2.radius;
                            if (var2472 >= var2476 - e2.radius * 0.75) {
                                if (a.relativeTo == null) {
                                    var2483 = a.x;
                                } else {
                                    aRelativeTo117 = a.relativeTo;
                                    cx44 = aRelativeTo117.cx;
                                    cx45 = aRelativeTo117.cx;
                                    xr23 = aRelativeTo117.xr;
                                    var2488 = cx45 + aRelativeTo117.xr;
                                    aRelativeTo118 = a.relativeTo;
                                    var2483 = var2488 * 24.0 + a.x * a.relativeTo.dir;
                                }
                                e2Cx13 = e2.cx;
                                e2Cx14 = e2.cx;
                                e2Xr7 = e2.xr;
                                var2500 = e2Cx14 + e2.xr;
                                aWidPx30 = a.widPx;
                                var2506 = var2483 + a.widPx * 0.5;
                                e2Radius8 = e2.radius;
                                var2511 = var2500 * 24.0 < var2506 + e2.radius * 0.75;
                            } else {
                                var2511 = false;
                            }
                            if (var2511) {
                                if (a.relativeTo == null) {
                                    var2514 = a.y;
                                } else {
                                    aRelativeTo119 = a.relativeTo;
                                    if (a.relativeTo.affects[0].length > 0) {
                                        aRelativeTo120 = a.relativeTo;
                                        cy78 = aRelativeTo120.cy;
                                        cy79 = aRelativeTo120.cy;
                                        yr40 = aRelativeTo120.yr;
                                        var2528 = cy79 + aRelativeTo120.yr;
                                        aRelativeTo121 = a.relativeTo;
                                        var2514 = var2528 * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        aRelativeTo122 = a.relativeTo;
                                        cy80 = aRelativeTo122.cy;
                                        cy81 = aRelativeTo122.cy;
                                        yr41 = aRelativeTo122.yr;
                                        var2542 = cy81 + aRelativeTo122.yr;
                                        hei21 = aRelativeTo122.hei;
                                        var2514 = var2542 * 24.0 - aRelativeTo122.hei * 0.5 + a.y;
                                    }
                                }
                                e2Cy11 = e2.cy;
                                e2Cy12 = e2.cy;
                                e2Yr6 = e2.yr;
                                var2556 = (e2Cy12 + e2.yr) * 24.0;
                                e2Hei10 = e2.hei;
                                var2560 = var2556 - e2.hei * 0.5;
                                aHeiPx11 = a.heiPx;
                                var2564 = var2514 - a.heiPx * 0.5;
                                e2Radius9 = e2.radius;
                                var2569 = var2560 >= var2564 - e2.radius * 0.75;
                            } else {
                                var2569 = false;
                            }
                            if (var2569) {
                                if (a.relativeTo == null) {
                                    var2572 = a.y;
                                } else {
                                    aRelativeTo123 = a.relativeTo;
                                    if (a.relativeTo.affects[0].length > 0) {
                                        aRelativeTo124 = a.relativeTo;
                                        cy82 = aRelativeTo124.cy;
                                        cy83 = aRelativeTo124.cy;
                                        yr42 = aRelativeTo124.yr;
                                        var2586 = cy83 + aRelativeTo124.yr;
                                        aRelativeTo125 = a.relativeTo;
                                        var2572 = var2586 * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        aRelativeTo126 = a.relativeTo;
                                        cy84 = aRelativeTo126.cy;
                                        cy85 = aRelativeTo126.cy;
                                        yr43 = aRelativeTo126.yr;
                                        var2600 = cy85 + aRelativeTo126.yr;
                                        hei22 = aRelativeTo126.hei;
                                        var2572 = var2600 * 24.0 - aRelativeTo126.hei * 0.5 + a.y;
                                    }
                                }
                                e2Cy13 = e2.cy;
                                e2Cy14 = e2.cy;
                                e2Yr7 = e2.yr;
                                var2614 = (e2Cy14 + e2.yr) * 24.0;
                                e2Hei11 = e2.hei;
                                var2618 = var2614 - e2.hei * 0.5;
                                aHeiPx12 = a.heiPx;
                                var2622 = var2572 + a.heiPx * 0.5;
                                e2Radius10 = e2.radius;
                                var123 = var2618 < var2622 + e2.radius * 0.75;
                            } else {
                                var123 = false;
                            }
                        }
                    }
                } else {
                    var123 = false;
                }
            } else {
                var123 = false;
            }
            if (var123 && this.owner.isOpponent(e2) && !e2.noParry) {
                owner12 = this.owner;
                if (e2 == null) {
                    ang = 0.0;
                } else {
                    e2Cy15 = e2.cy;
                    e2Cy16 = e2.cy;
                    e2Yr8 = e2.yr;
                    var2639 = (e2Cy16 + e2.yr) * 24.0;
                    e2Hei12 = e2.hei;
                    var2643 = var2639 - e2.hei * 0.5;
                    cy86 = owner12.cy;
                    cy87 = owner12.cy;
                    yr44 = owner12.yr;
                    var2647 = cy87 + owner12.yr;
                    hei23 = owner12.hei;
                    var2654 = var2643 - (var2647 * 24.0 - owner12.hei * 0.5);
                    e2Cx15 = e2.cx;
                    e2Cx16 = e2.cx;
                    e2Xr8 = e2.xr;
                    var2658 = e2Cx16 + e2.xr;
                    cx46 = owner12.cx;
                    cx47 = owner12.cx;
                    xr24 = owner12.xr;
                    ang = Math.atan2(var2654, var2658 * 24.0 - (cx47 + owner12.xr) * 24.0);
                }
                owner13 = this.owner;
                if (this.item == null) {
                    var2670 = null;
                } else {
                    item11 = this.item;
                    if (item11._itemData == null) {
                        dataItem7 = Data.item;
                        kind8 = item11.kind;
                        switch (kind8) {
                            case Weapon(enumParam2964):
                                var12 = enumParam2964;
                            case Active(enumParam2965):
                                var12 = enumParam2965;
                            case Talisman(enumParam2966):
                                var12 = enumParam2966;
                            case BagItem(enumParam2967):
                                var12 = enumParam2967;
                            case __D_Passive:
                                var12 = null;
                            case Consumable(enumParam2968):
                                var12 = enumParam2968;
                            case PreciousLoot(enumParam2969):
                                var12 = enumParam2969;
                            case Meta(enumParam2970):
                                var12 = enumParam2970;
                            case Perk(enumParam2971):
                                var12 = enumParam2971;
                            case Skin(enumParam2972):
                                var12 = enumParam2972;
                            case Head(enumParam2973):
                                var12 = enumParam2973;
                            case Aspect(enumParam2974):
                                var12 = enumParam2974;
                            case BossRushStatueUnlock(enumParam2975):
                                var12 = enumParam2975;
                        }
                        byId4 = dataItem7.byId;
                        item11._itemData = dataItem7.byId.get(var12);
                    }
                    var2670 = item11._itemData;
                }
                props4 = var2670.props;
                propsPower3 = var2670.props.power3;
                tier4 = this.tier;
                atk = tool.atk.AttackUtils.createFromHero(owner13, propsPower3, this.tier);
                owner14 = this.owner;
                b = new en.bu.CounteredBullet(this.owner, e2, atk, ang, 1.0, 4361932);
                b.init();
                bPierceCount = b.pierceCount;
                var2701 = b.pierceCount + 1;
                b.pierceCount = var2701;
                e2.destroy();
                owner15 = this.owner;
                owner16 = (cast this.owner : en.Hero);
                item12 = this.item;
                owner16.resetCooldownForItem(this.item);
                this.parriedSomething = true;
            }
        }
        if (this.parriedSomething) {
            (cast this.owner : en.Hero).popText(GetText.inlineL113(Lang.t, "Parade !", null), 65535);
            if (this.item.hasAffix("ParryStreak")) {
                this.item.addAffix("GenericCounter", true);
            }
        } else {
            if (this.item.hasAffix("ParryStreak")) {
                item13 = this.item;
                parryStreak = 0;
                affixesLength = item13.affixes.length;
                for (var2726 in 0...affixesLength) {
                    affixes2 = item13.affixes;
                    if (item13.affixes[var2726] == "GenericCounter") {
                        parryStreak++;
                    }
                }
                propsDuration = (cast Data.affix.byId.get("ParryStreak") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.duration;
                if (propsDuration == null) {
                    secPerStreak = 0.0;
                } else {
                    typeof2 = Type.typeof(propsDuration);
                    switch (typeof2) {
                        case TInt, TFloat:
                            secPerStreak = cast(propsDuration, Float);
                        case TBool:
                            secPerStreak = (cast(propsDuration, Bool) == true ? 1.0 : 0.0);
                        case TClass(var153):
                            if (var153 != hl.types.ArrayBase) {
                                if (var153 != String) {
                                    secPerStreak = 0.0;
                                } else {
                                    if (propsDuration == null) {
                                        var13 = null;
                                    } else {
                                        var13 = Std.string(propsDuration);
                                    }
                                    secPerStreak = cast(Std.parseInt("0x" + var13.substr(1, 999)), Int);
                                }
                            } else {
                                var156 = cast cast propsDuration;
                                if (var156.length == 1) {
                                    if (!false && !Cdb.NO_RANDOM) {
                                        var2757 = var156[0];
                                        if (null == null) {
                                            var2766 = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            var2771 = (null.seed * 16807.0) % 2147483647.0;
                                            null.seed = var2771;
                                            var2766 = 0.9 + ((Std.int(var2771) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var2784 = var2757 * var2766;
                                        if (Type.typeof(var156[0]) == Type.ValueType.TInt) {
                                            var2797 = Std.int((var2784 > 0.0 ? var2784 + 0.5 : (var2784 < 0.0 ? var2784 - 0.5 : 0.0)));
                                        } else {
                                            var2797 = var2784;
                                        }
                                        secPerStreak = var2797;
                                    } else {
                                        secPerStreak = var156[0];
                                    }
                                } else {
                                    if (false) {
                                        secPerStreak = (var156[0] + var156[1]) * 0.5;
                                    } else {
                                        if (null == null) {
                                            var2815 = var156[0];
                                            secPerStreak = var2815 + Math.random() * (var156[1] - var2815);
                                        } else {
                                            var2831 = var156[0];
                                            var2839 = (null.seed * 16807.0) % 2147483647.0;
                                            null.seed = var2839;
                                            secPerStreak = var2831 + ((Std.int(var2839) & 1073741823) : Int) % 10007 / 10007.0 * (var156[1] - var2831);
                                        }
                                    }
                                }
                            }
                        default:
                            secPerStreak = 0.0;
                    }
                }
                (cast this.owner : en.Hero).reduceCooldownForItem(this.item, parryStreak * secPerStreak);
                this.item.removeAllAffixes("GenericCounter");
            }
        }
    }

    public override function fixedUpdate(): Void {
        var var9: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var var21: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item4: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var26: String;
        super.fixedUpdate();
        var cd2: tool.Cooldown = this.cd;
        var var32: Float = 0.06 * this.cd.baseFps;
        if (cd2.fastCheck.exists(1564475392)) {
            var9 = true;
        } else {
            var var35: Float = Math.ffloor(var32 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1564475392);
            if (get2 != null && var35 < get2.frames && false) {
            } else {
                if (var35 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var35;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1564475392, var35);
                        cd2.fastCheck.set(1564475392, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var9 = false;
        }
        if (!var9) {
            var owner2: en.Hero = (cast this.owner : en.Hero);
            var repelGrenadeArea2: tool.Area = this.repelGrenadeArea;
            var item3: tool.InventItem = this.item;
            if (this.item == null) {
                var21 = null;
            } else {
                item4 = this.item;
                if (item4._itemData == null) {
                    dataItem = Data.item;
                    kind2 = item4.kind;
                    switch (kind2) {
                        case Weapon(enumParam71):
                            var26 = enumParam71;
                        case Active(enumParam72):
                            var26 = enumParam72;
                        case Talisman(enumParam73):
                            var26 = enumParam73;
                        case BagItem(enumParam74):
                            var26 = enumParam74;
                        case __D_Passive:
                            var26 = null;
                        case Consumable(enumParam75):
                            var26 = enumParam75;
                        case PreciousLoot(enumParam76):
                            var26 = enumParam76;
                        case Meta(enumParam77):
                            var26 = enumParam77;
                        case Perk(enumParam78):
                            var26 = enumParam78;
                        case Skin(enumParam79):
                            var26 = enumParam79;
                        case Head(enumParam80):
                            var26 = enumParam80;
                        case Aspect(enumParam81):
                            var26 = enumParam81;
                        case BossRushStatueUnlock(enumParam82):
                            var26 = enumParam82;
                    }
                    item4._itemData = dataItem.byId.get(var26);
                }
                var21 = item4._itemData;
            }
            owner2.tryToKickGrenades(repelGrenadeArea2, item3, cast(var21.commonProps.grenadeKickPow, Float), this.tier, null, () -> (cast this.owner : en.Hero).resetCooldownForItem(this.item));
        }
    }

    public function _killParticlesOnEndUpdate(p: HParticle): Void {
        if (this.destroyed) {
            p.kill();
        }
    }

    public override function postUpdate(): Void {
        var var9: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var var50: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item3: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var55: String;
        var a: Float;
        var t: tool.FxTileCache.FxTile;
        var var299: Int;
        var var303: Float;
        var var306: Float;
        var var309: Float;
        var var324: Float;
        var var329: Float;
        var var332: Float;
        var var345: Float;
        var var105: Float;
        var var350: Float;
        var pMaxAlpha: Float;
        var var390: Float;
        var var399: Float;
        var var404: Float;
        super.postUpdate();
        var cd2: tool.Cooldown = this.cd;
        var var107: Float = 0.03 * this.cd.baseFps;
        if (cd2.fastCheck.exists(1566572544)) {
            var9 = true;
        } else {
            var var110: Float = Math.ffloor(var107 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1566572544);
            if (get2 != null && var110 < get2.frames && false) {
            } else {
                if (var110 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var110;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1566572544, var110);
                        cd2.fastCheck.set(1566572544, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var9 = false;
        }
        if (!var9) {
            var wrap: ((Float, Float, Float) -> Float) = MLib.fwrap;
            var sqrt: ((Float) -> Float) = Math.sqrt;
            var sin: ((Float) -> Float) = Math.sin;
            var signMod: ((Float, Float) -> Float) = MLib.hMod;
            var sign: ((Float) -> Int) = MLib.sign;
            var round: ((Float) -> Int) = MLib.round;
            var rnd: ((Float, Float, ?Null<Bool>) -> Float) = Lib.rnd;
            var randRange: ((Float, Float, (Void -> Float)) -> Float) = MLib.frandRange;
            var rand: ((Null<Int>, (Void -> Float)) -> Int) = MLib.rand;
            var rad: ((Float) -> Float) = MLib.toRad;
            var mod: ((Float, Float) -> Float) = MLib.sMod;
            var min: ((Float, Float) -> Float) = MLib.fmin;
            var max: ((Float, Float) -> Float) = MLib.fmax;
            var lerpColor: ((Int, Int, Float) -> Int) = Color.interpolateInt;
            var lerp: ((Float, Float, Float) -> Float) = MLib.lerp;
            var isNaN: ((Float) -> Bool) = Math.isNaN;
            var isEven: ((Int) -> Bool) = MLib.isEven;
            var irnd: ((Int, Int, ?Null<Bool>) -> Int) = Lib.irnd;
            var int: ((Int) -> Int) = (v) -> v;
            var imin: ((Int, Int) -> Int) = MLib.min;
            var floor: ((Float) -> Int) = MLib.floor;
            var distGx: ((Float, Float, Float, Float) -> Float) = MathEx.dist;
            var distBetween: ((Float, Float, Float, Float) -> Float) = Lib.distance;
            var dist: ((Float, Float) -> Float) = MLib.dist2Sq;
            var deg: ((Float) -> Float) = MLib.toDeg;
            var cos: ((Float) -> Float) = Math.cos;
            var fx2: Fx = this.owner._level.fx;
            var owner3: Entity = this.owner;
            var var127: Float = owner3.cx + owner3.xr;
            var owner2: Entity = this.owner;
            var var138: Float = (owner2.cy + owner2.yr) * 24.0 - owner2.hei * 0.5;
            var rx: Float = this.owner.radius;
            var ownerHei: Float = this.owner.hei;
            if (this.item == null) {
                var50 = null;
            } else {
                item3 = this.item;
                if (item3._itemData == null) {
                    dataItem = Data.item;
                    kind2 = item3.kind;
                    switch (kind2) {
                        case Weapon(enumParam416):
                            var55 = enumParam416;
                        case Active(enumParam417):
                            var55 = enumParam417;
                        case Talisman(enumParam418):
                            var55 = enumParam418;
                        case BagItem(enumParam419):
                            var55 = enumParam419;
                        case __D_Passive:
                            var55 = null;
                        case Consumable(enumParam420):
                            var55 = enumParam420;
                        case PreciousLoot(enumParam421):
                            var55 = enumParam421;
                        case Meta(enumParam422):
                            var55 = enumParam422;
                        case Perk(enumParam423):
                            var55 = enumParam423;
                        case Skin(enumParam424):
                            var55 = enumParam424;
                        case Head(enumParam425):
                            var55 = enumParam425;
                        case Aspect(enumParam426):
                            var55 = enumParam426;
                        case BossRushStatueUnlock(enumParam427):
                            var55 = enumParam427;
                    }
                    item3._itemData = dataItem.byId.get(var55);
                }
                var50 = item3._itemData;
            }
            var propsColor: Null<Int> = var50.props.color;
            var assetsFxTile: tool.FxTileCache = Assets.fxTile;
            var clamp: ((Float, Float, Float) -> Float) = MLib.fclamp;
            var ceil: ((Float) -> Int) = MLib.ceil;
            var brightnessInt: ((Int, Float) -> Int) = Color.brightnessInt;
            var atan2: ((Float, Float) -> Float) = Math.atan2;
            var abs: ((Float) -> Float) = MLib.fabs;
            var PIHALF: Float = 1.5707963267948966;
            var PI2: Float = 6.283185307179586;
            var PI: Float = 3.141592653589793;
            var GRID: Int = 24;
            var fx: Fx = fx2;
            var x: Float = var127 * 24.0;
            var y: Float = var138;
            var ry: Float = ownerHei;
            var color: Null<Int> = propsColor;
            var _assetsTiles: tool.FxTileCache = assetsFxTile;
            var _update: ((HParticle) -> Void) = this._killParticlesOnEndUpdate;
            rx *= 3.0;
            var p: HParticle = fx.allocMid(_assetsTiles._fxShieldBubble[Std.random(_assetsTiles._fxShieldBubble.length)], x, y, (null : { var __alloc: Int; }));
            var var161: Int = cast(color, Int);
            var var165: Float = 16777215 >>> 16;
            var var90: Float = var165 + ((var161 >>> 16) - var165) * 1.0;
            p.r = Std.int((var90 > 0.0 ? var90 + 0.5 : (var90 < 0.0 ? var90 - 0.5 : 0.0))) / 255.0;
            var var183: Float = 16777215 >>> 8 & 255;
            var var190: Float = var183 + ((var161 >>> 8 & 255) - var183) * 1.0;
            p.g = Std.int((var190 > 0.0 ? var190 + 0.5 : (var190 < 0.0 ? var190 - 0.5 : 0.0))) / 255.0;
            var var202: Float = 16777215 & 255;
            var var207: Float = var202 + ((var161 & 255) - var202) * 1.0;
            p.b = Std.int((var207 > 0.0 ? var207 + 0.5 : (var207 < 0.0 ? var207 - 0.5 : 0.0))) / 255.0;
            p.setFadeS(rnd(0.3, 0.4), 0.1, 0.1);
            p.scaleX = rx * 2.0 / p.t.width + rnd(0.0, 0.02, true);
            p.scaleY = ry * 2.0 / p.t.height + rnd(0.0, 0.02, true);
            p.set_lifeS(0.1);
            p.onUpdate = _update;
            var n: Int = irnd(15, 20);
            var time: Float = fx.ftime * 0.06;
            for (i in 0...n) {
                a = -1.57 - 3.14 * i / (n - 1) + rnd(0.0, 0.07, true);
                if (irnd(0, 4) == 0) {
                    t = _assetsTiles._fxHollowFace[Std.random(_assetsTiles._fxHollowFace.length)];
                } else {
                    t = _assetsTiles._fxFace[Std.random(_assetsTiles._fxFace.length)];
                }
                p = fx.allocMid(t, x + cos(a) * rx * 0.9 * sin(1.57 + time), y + sin(a) * ry * 0.9, (null : { var __alloc: Int; }));
                var299 = cast(color, Int);
                var303 = 16777215 >>> 16;
                var306 = var299 >>> 16;
                var309 = var303 + (var306 - var303) * 1.0;
                p.r = Std.int((var303 + (var306 - var303) * 1.0 > 0.0 ? var309 + 0.5 : (var309 < 0.0 ? var309 - 0.5 : 0.0))) / 255.0;
                var324 = 16777215 >>> 8 & 255;
                var329 = var299 >>> 8 & 255;
                var332 = var324 + (var329 - var324) * 1.0;
                p.g = Std.int((var324 + (var329 - var324) * 1.0 > 0.0 ? var332 + 0.5 : (var332 < 0.0 ? var332 - 0.5 : 0.0))) / 255.0;
                var345 = 16777215 & 255;
                var105 = var299 & 255;
                var350 = var345 + (var105 - var345) * 1.0;
                p.b = Std.int((var345 + (var105 - var345) * 1.0 > 0.0 ? var350 + 0.5 : (var350 < 0.0 ? var350 - 0.5 : 0.0))) / 255.0;
                p.setFadeS(rnd(0.3, 0.4) * (0.1 + 0.9 * sin(3.14 * i / (n - 1))), rnd(0.1, 0.3), rnd(0.2, 0.5));
                pMaxAlpha = p.maxAlpha;
                var390 = p.maxAlpha * (0.7 + 0.3 * sin(time));
                if (var390 < p.a) {
                    p.a = var390;
                }
                p.maxAlpha = var390;
                p.rotation = rnd(0.0, 6.28);
                var399 = rnd(0.6, 0.8);
                var404 = 0.7 + 0.3 * sin(time);
                p.scaleX = p.scaleY = var399 * var404;
                p.set_lifeS(rnd(0.1, 0.2));
                p.onUpdate = _update;
            }
        }
    }

    public function applyOwnerAttackResult(a: tool.atk.AttackData): Void {
        var var10: Float;
        var var13: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var19: String;
        var aSource4: Entity;
        var var28: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item4: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var156: Int;
        var var177: Entity;
        var owner3: en.Hero;
        var item5: tool.InventItem;
        var var182: Entity;
        var var195: Bool;
        var var205: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var var47: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item8: tool.InventItem;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        if (a.hitResult != HitResult.Block) {
            return;
        }
        var get2: tool.Cooldown.CdInst = this.cd.fastCheck.get(241172480);
        if (get2 == null) {
            var10 = 0.0;
        } else {
            var10 = get2.frames;
        }
        var var49: Float = var10 / this.cd.baseFps;
        if (this.item == null) {
            var13 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                dataItem = Data.item;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam263):
                        var19 = enumParam263;
                    case Active(enumParam264):
                        var19 = enumParam264;
                    case Talisman(enumParam265):
                        var19 = enumParam265;
                    case BagItem(enumParam266):
                        var19 = enumParam266;
                    case __D_Passive:
                        var19 = null;
                    case Consumable(enumParam267):
                        var19 = enumParam267;
                    case PreciousLoot(enumParam268):
                        var19 = enumParam268;
                    case Meta(enumParam269):
                        var19 = enumParam269;
                    case Perk(enumParam270):
                        var19 = enumParam270;
                    case Skin(enumParam271):
                        var19 = enumParam271;
                    case Head(enumParam272):
                        var19 = enumParam272;
                    case Aspect(enumParam273):
                        var19 = enumParam273;
                    case BossRushStatueUnlock(enumParam274):
                        var19 = enumParam274;
                }
                item3._itemData = dataItem.byId.get(var19);
            }
            var13 = item3._itemData;
        }
        this.setDurationS(var49 + cast(var13.props.bonus, Float));
        if (a.hasTag(18) || a.source != null && a.carrier == null && !a.hasTag(14) && !a.hasTag(29)) {
            var aSource2: Entity = a.source;
            aSource2.dx *= 0.5;
            var aSource3: Entity = a.source;
            aSource3.dy *= 0.5;
            a.source.bump(this.owner.dir * 0.05, 0.0, null);
            if (!a.hasTag(22)) {
                aSource4 = a.source;
                if (this.item == null) {
                    var28 = null;
                } else {
                    item4 = this.item;
                    if (item4._itemData == null) {
                        dataItem2 = Data.item;
                        kind3 = item4.kind;
                        switch (kind3) {
                            case Weapon(enumParam275):
                                var19 = enumParam275;
                            case Active(enumParam276):
                                var19 = enumParam276;
                            case Talisman(enumParam277):
                                var19 = enumParam277;
                            case BagItem(enumParam278):
                                var19 = enumParam278;
                            case __D_Passive:
                                var19 = null;
                            case Consumable(enumParam279):
                                var19 = enumParam279;
                            case PreciousLoot(enumParam280):
                                var19 = enumParam280;
                            case Meta(enumParam281):
                                var19 = enumParam281;
                            case Perk(enumParam282):
                                var19 = enumParam282;
                            case Skin(enumParam283):
                                var19 = enumParam283;
                            case Head(enumParam284):
                                var19 = enumParam284;
                            case Aspect(enumParam285):
                                var19 = enumParam285;
                            case BossRushStatueUnlock(enumParam286):
                                var19 = enumParam286;
                        }
                        item4._itemData = dataItem2.byId.get(var19);
                    }
                    var28 = item4._itemData;
                }
                aSource4.setAffectS(8, cast(var28.props.duration2, Float));
            }
        }
        var var120: Null<Float> = 0.2;
        var var30: Null<Float> = 0.1;
        if (var30 == null) {
            var30 = 0.1;
        }
        if (var120 == null) {
            var120 = 0.35;
        }
        this.owner._level.fx.customMask(9353156, cast(var120, Float), 0.04, cast(var30, Float), cast(var30, Float) * 1.5, null);
        this.owner._level.fx.frontShieldHit(this.owner, 6921449);
        var owner4: Entity = this.owner;
        var owner5: Entity = this.owner;
        var owner2: Entity = this.owner;
        var aSource: Entity = a.source;
        var fx2: Fx = this.owner._level.fx;
        var var143: Float = owner4.cx + owner4.xr;
        var var155: Float = (owner5.cy + owner5.yr) * 24.0 - owner5.hei * 0.5;
        if (aSource == null) {
            var156 = owner2.dir;
        } else {
            var156 = ((aSource.cx + aSource.xr) * 24.0 < (owner2.cx + owner2.xr) * 24.0 ? -1 : 1);
        }
        fx2.hitLines(var143 * 24.0, var155, var156, 16777215, null);
        this.owner.recoil(a.dirSourceToTarget() * 7);
        if (a.carrier != null) {
            if (a.carrier != null) {
                var177 = a.carrier;
            } else {
                var177 = a.source;
            }
            var is2: Bool = Std.is(var177, en.Bullet);
            if (is2) {
                owner3 = (cast this.owner : en.Hero);
                item5 = this.item;
                if (a.carrier != null) {
                    var182 = a.carrier;
                } else {
                    var182 = a.source;
                }
                pow.BubbleShieldPower.createCounterBullet(owner3, item5, a, (cast var182 : en.Bullet));
            }
        }
        if (!a.hasTag(18) && (a.source == null || a.carrier != null || a.hasTag(14) || a.hasTag(29))) {
            var195 = false;
        } else {
            var aSource5: Entity = a.source;
            var195 = aSource5.life > 0 && !aSource5.destroyed;
        }
        if (var195) {
            this.shieldCounterAttack(a, true);
        }
        this.parriedSomething = true;
        if (!this.destroyed) {
            this.destroyed = true;
            if (!this.owner.destroyed && this.owner._level != null) {
                this.onEnd();
            }
        }
        if (this.item == null) {
            var205 = null;
        } else {
            var item6: tool.InventItem = this.item;
            if (item6._itemData == null) {
                dataItem3 = Data.item;
                kind4 = item6.kind;
                switch (kind4) {
                    case Weapon(enumParam287):
                        var19 = enumParam287;
                    case Active(enumParam288):
                        var19 = enumParam288;
                    case Talisman(enumParam289):
                        var19 = enumParam289;
                    case BagItem(enumParam290):
                        var19 = enumParam290;
                    case __D_Passive:
                        var19 = null;
                    case Consumable(enumParam291):
                        var19 = enumParam291;
                    case PreciousLoot(enumParam292):
                        var19 = enumParam292;
                    case Meta(enumParam293):
                        var19 = enumParam293;
                    case Perk(enumParam294):
                        var19 = enumParam294;
                    case Skin(enumParam295):
                        var19 = enumParam295;
                    case Head(enumParam296):
                        var19 = enumParam296;
                    case Aspect(enumParam297):
                        var19 = enumParam297;
                    case BossRushStatueUnlock(enumParam298):
                        var19 = enumParam298;
                }
                item6._itemData = dataItem3.byId.get(var19);
            }
            var205 = item6._itemData;
        }
        if (cast(var205.props.lock, Float) <= 0.0) {
            (cast this.owner : en.Hero).resetCooldownForItem(this.item);
        } else {
            var owner6: en.Hero = (cast this.owner : en.Hero);
            var item7: tool.InventItem = this.item;
            if (this.item == null) {
                var47 = null;
            } else {
                item8 = this.item;
                if (item8._itemData == null) {
                    dataItem4 = Data.item;
                    kind5 = item8.kind;
                    switch (kind5) {
                        case Weapon(enumParam299):
                            var19 = enumParam299;
                        case Active(enumParam300):
                            var19 = enumParam300;
                        case Talisman(enumParam301):
                            var19 = enumParam301;
                        case BagItem(enumParam302):
                            var19 = enumParam302;
                        case __D_Passive:
                            var19 = null;
                        case Consumable(enumParam303):
                            var19 = enumParam303;
                        case PreciousLoot(enumParam304):
                            var19 = enumParam304;
                        case Meta(enumParam305):
                            var19 = enumParam305;
                        case Perk(enumParam306):
                            var19 = enumParam306;
                        case Skin(enumParam307):
                            var19 = enumParam307;
                        case Head(enumParam308):
                            var19 = enumParam308;
                        case Aspect(enumParam309):
                            var19 = enumParam309;
                        case BossRushStatueUnlock(enumParam310):
                            var19 = enumParam310;
                    }
                    item8._itemData = dataItem4.byId.get(var19);
                }
                var47 = item8._itemData;
            }
            owner6.startCooldownForItem(item7, var47.props.lock);
        }
    }

    public function shieldCounterAttack(sourceAtk: tool.atk.AttackData, fullParry: Bool): Void {
        var owner2: en.Hero = (cast this.owner : en.Hero);
        var item3: tool.InventItem = this.item;
        var var8: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var14: String;
        if (this.item == null) {
            var8 = null;
        } else {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                dataItem = Data.item;
                kind2 = item4.kind;
                switch (kind2) {
                    case Weapon(enumParam40):
                        var14 = enumParam40;
                    case Active(enumParam41):
                        var14 = enumParam41;
                    case Talisman(enumParam42):
                        var14 = enumParam42;
                    case BagItem(enumParam43):
                        var14 = enumParam43;
                    case __D_Passive:
                        var14 = null;
                    case Consumable(enumParam44):
                        var14 = enumParam44;
                    case PreciousLoot(enumParam45):
                        var14 = enumParam45;
                    case Meta(enumParam46):
                        var14 = enumParam46;
                    case Perk(enumParam47):
                        var14 = enumParam47;
                    case Skin(enumParam48):
                        var14 = enumParam48;
                    case Head(enumParam49):
                        var14 = enumParam49;
                    case Aspect(enumParam50):
                        var14 = enumParam50;
                    case BossRushStatueUnlock(enumParam51):
                        var14 = enumParam51;
                }
                item4._itemData = dataItem.byId.get(var14);
            }
            var8 = item4._itemData;
        }
        var ar: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(owner2, item3, var8.props.power);
        ar.addTag(13);
        ar.setTag(25, fullParry);
        ar.setTag(2, fullParry);
        tool.atk.AttackUtils.hit(ar, sourceAtk.source);
    }

    public override function getCLID(): Int {
        return pow.BubbleShieldPower.__clid;
    }
}
