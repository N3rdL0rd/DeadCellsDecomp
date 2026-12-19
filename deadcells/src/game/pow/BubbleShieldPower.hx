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
        var var4: Array<Float> = [80.0];
        var var39: Float;
        if (var4.length == 1) {
            if (Cdb.NO_RANDOM) {
                var39 = var4[0];
            } else {
                var var42: Float;
                var42 = var4[0];
                var var14: Float;
                if (null == null) {
                    var14 = 0.9 + Math.random() * 0.20000000000000007;
                } else {
                    var var52: Float;
                    var52 = (null.seed * 16807.0) % 2147483647.0;
                    null.seed = var52;
                    var14 = 0.9 + ((Std.int(var52) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                }
                var var64: Float;
                var64 = var42 * var14;
                var var77: Float;
                if (Type.typeof(var4[0]) == Type.ValueType.TInt) {
                    var77 = Std.int((var64 > 0.0 ? var64 + 0.5 : (var64 < 0.0 ? var64 - 0.5 : 0.0)));
                } else {
                    var77 = var64;
                }
                var39 = var77;
            }
        } else {
            if (null == null) {
                var var80: Float;
                var80 = var4[0];
                var39 = var80 + Math.random() * (var4[1] - var80);
            } else {
                var var96: Float;
                var96 = var4[0];
                var var104: Float;
                var104 = (null.seed * 16807.0) % 2147483647.0;
                null.seed = var104;
                var39 = var96 + ((Std.int(var104) & 1073741823) : Int) % 10007 / 10007.0 * (var4[1] - var96);
            }
        }
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(owner, item, var39);
        var source: Entity = sourceAtk.source;
        var ang: Float;
        if (source != null) {
            ang = Math.atan2((source.cy + source.yr) * 24.0 - source.hei * 0.5 - ((cBullet.cy + cBullet.yr) * 24.0 - cBullet.hei * 0.5), (source.cx + source.xr) * 24.0 - (cBullet.cx + cBullet.xr) * 24.0);
        } else {
            ang = Math.atan2(cBullet.dy + cBullet.bdy, cBullet.dx + cBullet.bdx) + 3.14;
        }
        if (cBullet.isHeavy) {
            var dir: Int;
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
        super(o, i);
        var var6: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var var12: String;
        if (this.item == null) {
            var6 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind2: tool.InventItemKind;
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
        var var55: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        if (this.item == null) {
            var55 = null;
        } else {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem2 = Data.item;
                var kind3: tool.InventItemKind;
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
            var a: Float;
            a = 6.28 * i1 / n + rnd(0.0, 0.2, true);
            var t: tool.FxTileCache.FxTile;
            if (irnd(0, 4) == 0) {
                t = _assetsTiles._fxHollowFace[Std.random(_assetsTiles._fxHollowFace.length)];
            } else {
                t = _assetsTiles._fxFace[Std.random(_assetsTiles._fxFace.length)];
            }
            var p: HParticle;
            p = fx.allocTop(t, x + cos(a) * rx, y + sin(a) * ry, (null : { var __alloc: Int; }));
            var var203: Float;
            var203 = 16777215 >>> 16;
            var var207: Float;
            var207 = ((c >>> 16) - var203) * 1.0;
            var var208: Float;
            var208 = var203 + var207;
            p.r = Std.int((var203 + var207 > 0.0 ? var208 + 0.5 : (var208 < 0.0 ? var208 - 0.5 : 0.0))) / 255.0;
            var var222: Float;
            var222 = 16777215 >>> 8 & 255;
            var var229: Float;
            var229 = var222 + ((c >>> 8 & 255) - var222) * 1.0;
            p.g = Std.int((var229 > 0.0 ? var229 + 0.5 : (var229 < 0.0 ? var229 - 0.5 : 0.0))) / 255.0;
            var var241: Float;
            var241 = 16777215 & 255;
            var var245: Float;
            var245 = ((c & 255) - var241) * 1.0;
            var var246: Float;
            var246 = var241 + var245;
            p.b = Std.int((var241 + var245 > 0.0 ? var246 + 0.5 : (var246 < 0.0 ? var246 - 0.5 : 0.0))) / 255.0;
            p.setFadeS(rnd(0.2, 0.4), 0.0, rnd(0.1, 0.15));
            p.scaleX = p.scaleY = rnd(0.7, 1.2);
            p.scaleMul = rnd(0.96, 0.97);
            var var275: Float;
            var275 = rnd(23.0, 26.0);
            var pY: Float;
            pY = p.y;
            var var277: Float;
            var277 = y - p.y;
            var pX: Float;
            pX = p.x;
            var var280: Float;
            var280 = Math.atan2(var277, x - p.x);
            p.moveAng(var280, var275);
            p.frictX = p.frictY = rnd(0.62, 0.78);
            p.rotation = a - 1.57;
            p.onUpdate = _update;
        }
        var var292: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        if (this.item == null) {
            var292 = null;
        } else {
            var item5: tool.InventItem = this.item;
            if (item5._itemData == null) {
                var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem3 = Data.item;
                var kind4: tool.InventItemKind;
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
        var var10;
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
        super.onEnd();
        (cast this.owner : en.Hero).removeAllAffects(13);
        (cast this.owner : en.Hero).removeAllAffects(80);
        (cast this.owner : en.Hero).removeAllAffects(4);
        (cast this.owner : en.Hero).removeAllAffects(29);
        var owner4: en.Hero = (cast this.owner : en.Hero);
        var var6: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var var12: String;
        if (this.item == null) {
            var6 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind2: tool.InventItemKind;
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
        var var56: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        if (this.item == null) {
            var56 = null;
        } else {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem2 = Data.item;
                var kind3: tool.InventItemKind;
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
        var var58: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        if (this.item == null) {
            var58 = null;
        } else {
            var item5: tool.InventItem = this.item;
            if (item5._itemData == null) {
                var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem3 = Data.item;
                var kind4: tool.InventItemKind;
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
        var a1: Float;
        var b: en.bu.CounteredBullet;
        for (i in 0...n) {
            var var267: Float;
            var267 = 6.28 * i / n;
            var var270: Float;
            var270 = rnd(0.0, 0.3, true);
            a1 = var267 + var270;
            var var274: Float;
            var274 = rnd(0.0, 5.0, true);
            var r1: Float;
            r1 = r + var274;
            var var93: Array<tool.FxTileCache.FxTile>;
            var93 = cast _assetsTiles._fxDotWhite;
            var var94: Array<tool.FxTileCache.FxTile>;
            var94 = cast _assetsTiles._fxDotWhite;
            var random2: Int;
            random2 = Std.random(_assetsTiles._fxDotWhite.length);
            var var96: tool.FxTileCache.FxTile;
            var96 = var93[random2];
            var var277: Float;
            var277 = cos(a1);
            var var98: Float;
            var98 = sin(a1);
            p = fx.allocTop(var96, x + var277 * r1, y + var98 * r1, (null : { var __alloc: Int; }));
            var var286: Int;
            var286 = irnd(0, 2);
            var var288: Int;
            if (var286 == 0) {
                var288 = c0;
            } else {
                var288 = c1;
            }
            var var292: Float;
            var292 = 16777215 >>> 16;
            var var99: Float;
            var99 = var288 >>> 16;
            var var297: Float;
            var297 = var292 + (var99 - var292) * 1.0;
            p.r = Std.int((var292 + (var99 - var292) * 1.0 > 0.0 ? var297 + 0.5 : (var297 < 0.0 ? var297 - 0.5 : 0.0))) / 255.0;
            var var311: Float;
            var311 = 16777215 >>> 8 & 255;
            var var104: Float;
            var104 = var288 >>> 8 & 255;
            var var318: Float;
            var318 = var311 + (var104 - var311) * 1.0;
            p.g = Std.int((var311 + (var104 - var311) * 1.0 > 0.0 ? var318 + 0.5 : (var318 < 0.0 ? var318 - 0.5 : 0.0))) / 255.0;
            var var330: Float;
            var330 = 16777215 & 255;
            var var106: Float;
            var106 = var288 & 255;
            var var335: Float;
            var335 = var330 + (var106 - var330) * 1.0;
            p.b = Std.int((var330 + (var106 - var330) * 1.0 > 0.0 ? var335 + 0.5 : (var335 < 0.0 ? var335 - 0.5 : 0.0))) / 255.0;
            p.alphaFlicker = 0.5;
            p.set_lifeS(rnd(1.5, 3.0));
        }
        var n1: Int = 10;
        var nr: Int = 8;
        var c01: Int = 14334064;
        c1 = 16642988;
        var var123: Bool;
        for (rIdx in 0...nr) {
            var base: Float;
            base = rnd(0.0, 6.28);
            var rFactor: Float;
            rFactor = sin(1.57 * rIdx / (nr - 1));
            for (i in 0...n1) {
                var var367: Float;
                var367 = base + 6.28 * i / n1;
                var var371: Float;
                var371 = rnd(0.0, 0.1, true);
                a1 = var367 + var371;
                var var376: Float;
                var376 = r - 45.0 + rFactor * 45.0;
                var var380: Float;
                var380 = rnd(0.0, 5.0, true);
                r = var376 + var380;
                var var382: Int;
                var382 = irnd(0, 4);
                var var389: tool.FxTileCache.FxTile;
                if (var382 == 0) {
                    var var385: Array<tool.FxTileCache.FxTile>;
                    var385 = cast _assetsTiles._fxHollowFace;
                    var389 = _assetsTiles._fxHollowFace[Std.random(_assetsTiles._fxHollowFace.length)];
                } else {
                    var var393: Array<tool.FxTileCache.FxTile>;
                    var393 = cast _assetsTiles._fxFace;
                    var389 = _assetsTiles._fxFace[Std.random(_assetsTiles._fxFace.length)];
                }
                var var399: Float;
                var399 = cos(a1);
                var var402: Float;
                var402 = sin(a1);
                p = fx.allocTop(var389, x + var399 * r, y + var402 * r, (null : { var __alloc: Int; }));
                var var411: Int;
                var411 = irnd(0, 2);
                var var413: Int;
                if (var411 == 0) {
                    var413 = c01;
                } else {
                    var413 = c1;
                }
                var var417: Float;
                var417 = 16777215 >>> 16;
                var var420: Float;
                var420 = var413 >>> 16;
                var var423: Float;
                var423 = var417 + (var420 - var417) * 1.0;
                p.r = Std.int((var417 + (var420 - var417) * 1.0 > 0.0 ? var423 + 0.5 : (var423 < 0.0 ? var423 - 0.5 : 0.0))) / 255.0;
                var var438: Float;
                var438 = 16777215 >>> 8 & 255;
                var var443: Float;
                var443 = var413 >>> 8 & 255;
                var var446: Float;
                var446 = var438 + (var443 - var438) * 1.0;
                p.g = Std.int((var438 + (var443 - var438) * 1.0 > 0.0 ? var446 + 0.5 : (var446 < 0.0 ? var446 - 0.5 : 0.0))) / 255.0;
                var var459: Float;
                var459 = 16777215 & 255;
                var var117: Float;
                var117 = var413 & 255;
                var var464: Float;
                var464 = var459 + (var117 - var459) * 1.0;
                p.b = Std.int((var459 + (var117 - var459) * 1.0 > 0.0 ? var464 + 0.5 : (var464 < 0.0 ? var464 - 0.5 : 0.0))) / 255.0;
                var var476: Float;
                var476 = rnd(0.4, 1.0);
                var var485: Float;
                var485 = rnd(0.0, 0.3);
                var var489: Float;
                var489 = rnd(0.25, 0.5);
                p.setFadeS(var476 * (0.8 - 0.6 * rFactor), var485, var489);
                var var493: Float;
                var493 = rnd(0.25, 0.7, true);
                p.scaleX = var493;
                var var497: Float;
                var497 = rnd(0.25, 0.7, true);
                p.scaleY = var497;
                var var501: Float;
                var501 = rnd(0.96, 0.99);
                p.scaleMul = var501;
                var var507: Float;
                var507 = rnd(0.0, 0.3, true);
                p.rotation = a1 + 1.57 + var507;
                var var512: Float;
                var512 = rnd(3.0, 6.0);
                var pY: Float;
                pY = p.y;
                var var514: Float;
                var514 = y - p.y;
                var pX: Float;
                pX = p.x;
                var var517: Float;
                var517 = Math.atan2(var514, x - p.x);
                var var518: Float;
                var518 = Math.cos(var517);
                p.dx = -var518 * var512;
                var var521: Float;
                var521 = Math.sin(var517);
                p.dy = -var521 * var512;
                p.frictX = p.frictY = rnd(0.8, 0.94);
                var var531: Float;
                var531 = rnd(2.0, 4.0);
                p.set_lifeS(var531);
                var var536: Float;
                var536 = rnd(0.5, 2.5);
                p.data0 = var536 / 30.0;
                var var122: ((HParticle) -> Void);
                var122 = fx._delayedFall;
                p.onUpdate = fx._delayedFall;
                if (n1 * 0.5 < i) {
                    var var546: Float;
                    var546 = rnd(0.0, 0.2);
                    var pFps: Int;
                    pFps = p.fps;
                    var pFps2: Float;
                    pFps2 = p.fps;
                    var var549: Float;
                    var549 = var546 * pFps2;
                    var var551: Float;
                    var551 = (var546 * pFps2 < 0.0 ? 0.0 : var549);
                    var123 = p.killed;
                    var123 = !p.killed && var551 <= 0.0;
                    p.visible = var123;
                    p.delayF = var551;
                }
            }
        }
        Boot.ME.slowMo(0.1, 0.5, null, null);
        var var557: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        if (this.item == null) {
            var557 = null;
        } else {
            var item6: tool.InventItem = this.item;
            if (item6._itemData == null) {
                var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem4 = Data.item;
                var kind5: tool.InventItemKind;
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
        var var130: tool.Team.TeamMobIterator;
        if (owner8._team == null) {
            var130 = null;
        } else {
            var var605: tool.Team = owner8._team;
            var130 = var605.opponentMobsIterator.reset(var605);
        }
        var ang: Float;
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
            var teamOpposingTeams: Array<tool.Team>;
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
                            var var633: Float;
                            if (a.relativeTo == null) {
                                var633 = a.x;
                            } else {
                                var aRelativeTo2: Entity;
                                aRelativeTo2 = a.relativeTo;
                                var cx2: Int;
                                cx2 = aRelativeTo2.cx;
                                var cx3: Float;
                                cx3 = aRelativeTo2.cx;
                                var xr2: Float;
                                xr2 = aRelativeTo2.xr;
                                var var640: Float;
                                var640 = (cx3 + aRelativeTo2.xr) * 24.0;
                                var aRelativeTo: Entity;
                                aRelativeTo = a.relativeTo;
                                var633 = var640 + a.x * a.relativeTo.dir;
                            }
                            var eCx: Int;
                            eCx = e.cx;
                            var eCx2: Float;
                            eCx2 = e.cx;
                            var eXr: Float;
                            eXr = e.xr;
                            var var650: Float;
                            var650 = (eCx2 + e.xr) * 24.0;
                            var eRadius: Float;
                            eRadius = e.radius;
                            var var652: Float;
                            var652 = var650 - e.radius;
                            var aWidPx: Float;
                            aWidPx = a.widPx;
                            var var135: Bool;
                            if (var633 >= var652 - a.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var var663: Float;
                                if (a.relativeTo == null) {
                                    var663 = a.x;
                                } else {
                                    var aRelativeTo3: Entity;
                                    aRelativeTo3 = a.relativeTo;
                                    var cx4: Int;
                                    cx4 = aRelativeTo3.cx;
                                    var cx5: Float;
                                    cx5 = aRelativeTo3.cx;
                                    var xr3: Float;
                                    xr3 = aRelativeTo3.xr;
                                    var var670: Float;
                                    var670 = (cx5 + aRelativeTo3.xr) * 24.0;
                                    var aRelativeTo4: Entity;
                                    aRelativeTo4 = a.relativeTo;
                                    var663 = var670 + a.x * a.relativeTo.dir;
                                }
                                var eCx3: Int;
                                eCx3 = e.cx;
                                var eCx4: Float;
                                eCx4 = e.cx;
                                var eXr2: Float;
                                eXr2 = e.xr;
                                var var681: Float;
                                var681 = (eCx4 + e.xr) * 24.0;
                                var eRadius2: Float;
                                eRadius2 = e.radius;
                                var var683: Float;
                                var683 = var681 + e.radius;
                                var aWidPx2: Float;
                                aWidPx2 = a.widPx;
                                var135 = var663 < var683 + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var135 = false;
                            }
                            var var136: Bool;
                            if (var135) {
                                var var694: Float;
                                if (a.relativeTo == null) {
                                    var694 = a.y;
                                } else {
                                    var aRelativeTo5: Entity;
                                    aRelativeTo5 = a.relativeTo;
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var aRelativeTo6: Entity;
                                        aRelativeTo6 = a.relativeTo;
                                        var cy2: Int;
                                        cy2 = aRelativeTo6.cy;
                                        var cy3: Float;
                                        cy3 = aRelativeTo6.cy;
                                        var yr2: Float;
                                        yr2 = aRelativeTo6.yr;
                                        var var710: Float;
                                        var710 = (cy3 + aRelativeTo6.yr) * 24.0;
                                        var aRelativeTo7: Entity;
                                        aRelativeTo7 = a.relativeTo;
                                        var694 = var710 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var aRelativeTo8: Entity;
                                        aRelativeTo8 = a.relativeTo;
                                        var cy4: Int;
                                        cy4 = aRelativeTo8.cy;
                                        var cy5: Float;
                                        cy5 = aRelativeTo8.cy;
                                        var yr3: Float;
                                        yr3 = aRelativeTo8.yr;
                                        var var723: Float;
                                        var723 = (cy5 + aRelativeTo8.yr) * 24.0;
                                        var hei2: Float;
                                        hei2 = aRelativeTo8.hei;
                                        var694 = var723 - aRelativeTo8.hei * 0.5 + a.y;
                                    }
                                }
                                var eCy: Int;
                                eCy = e.cy;
                                var eCy2: Float;
                                eCy2 = e.cy;
                                var eYr: Float;
                                eYr = e.yr;
                                var var734: Float;
                                var734 = (eCy2 + e.yr) * 24.0;
                                var eHei: Float;
                                eHei = e.hei;
                                var var738: Float;
                                var738 = var734 - e.hei * 0.5;
                                var eHei2: Float;
                                eHei2 = e.hei;
                                var var742: Float;
                                var742 = var738 - e.hei * 0.5;
                                var aWidPx3: Float;
                                aWidPx3 = a.widPx;
                                var136 = var694 >= var742 - a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var136 = false;
                            }
                            if (var136) {
                                var var754: Float;
                                if (a.relativeTo == null) {
                                    var754 = a.y;
                                } else {
                                    var aRelativeTo9: Entity;
                                    aRelativeTo9 = a.relativeTo;
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var aRelativeTo10: Entity;
                                        aRelativeTo10 = a.relativeTo;
                                        var cy6: Int;
                                        cy6 = aRelativeTo10.cy;
                                        var cy7: Float;
                                        cy7 = aRelativeTo10.cy;
                                        var yr4: Float;
                                        yr4 = aRelativeTo10.yr;
                                        var var770: Float;
                                        var770 = (cy7 + aRelativeTo10.yr) * 24.0;
                                        var aRelativeTo11: Entity;
                                        aRelativeTo11 = a.relativeTo;
                                        var754 = var770 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var aRelativeTo12: Entity;
                                        aRelativeTo12 = a.relativeTo;
                                        var cy8: Int;
                                        cy8 = aRelativeTo12.cy;
                                        var cy9: Float;
                                        cy9 = aRelativeTo12.cy;
                                        var yr5: Float;
                                        yr5 = aRelativeTo12.yr;
                                        var var783: Float;
                                        var783 = (cy9 + aRelativeTo12.yr) * 24.0;
                                        var hei3: Float;
                                        hei3 = aRelativeTo12.hei;
                                        var754 = var783 - aRelativeTo12.hei * 0.5 + a.y;
                                    }
                                }
                                var eCy3: Int;
                                eCy3 = e.cy;
                                var eCy4: Float;
                                eCy4 = e.cy;
                                var eYr2: Float;
                                eYr2 = e.yr;
                                var var794: Float;
                                var794 = (eCy4 + e.yr) * 24.0;
                                var eHei3: Float;
                                eHei3 = e.hei;
                                var var798: Float;
                                var798 = var794 - e.hei * 0.5;
                                var eHei4: Float;
                                eHei4 = e.hei;
                                var var802: Float;
                                var802 = var798 + e.hei * 0.5;
                                var aWidPx4: Float;
                                aWidPx4 = a.widPx;
                                var123 = var754 < var802 + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var123 = false;
                            }
                        } else {
                            var var816: Float;
                            if (a.relativeTo == null) {
                                var816 = a.x;
                            } else {
                                var aRelativeTo13: Entity;
                                aRelativeTo13 = a.relativeTo;
                                var cx6: Int;
                                cx6 = aRelativeTo13.cx;
                                var cx7: Float;
                                cx7 = aRelativeTo13.cx;
                                var xr4: Float;
                                xr4 = aRelativeTo13.xr;
                                var var823: Float;
                                var823 = (cx7 + aRelativeTo13.xr) * 24.0;
                                var aRelativeTo14: Entity;
                                aRelativeTo14 = a.relativeTo;
                                var816 = var823 + a.x * a.relativeTo.dir;
                            }
                            var eCx5: Int;
                            eCx5 = e.cx;
                            var eCx6: Float;
                            eCx6 = e.cx;
                            var eXr3: Float;
                            eXr3 = e.xr;
                            var var834: Float;
                            var834 = (eCx6 + e.xr) * 24.0;
                            var eRadius3: Float;
                            eRadius3 = e.radius;
                            var var836: Float;
                            var836 = var834 - e.radius;
                            var aWidPx5: Float;
                            aWidPx5 = a.widPx;
                            var var867: Bool;
                            if (var816 >= var836 - a.widPx * 0.5) {
                                var var842: Float;
                                if (a.relativeTo == null) {
                                    var842 = a.x;
                                } else {
                                    var aRelativeTo15: Entity;
                                    aRelativeTo15 = a.relativeTo;
                                    var cx8: Int;
                                    cx8 = aRelativeTo15.cx;
                                    var cx9: Float;
                                    cx9 = aRelativeTo15.cx;
                                    var xr5: Float;
                                    xr5 = aRelativeTo15.xr;
                                    var var849: Float;
                                    var849 = (cx9 + aRelativeTo15.xr) * 24.0;
                                    var aRelativeTo16: Entity;
                                    aRelativeTo16 = a.relativeTo;
                                    var842 = var849 + a.x * a.relativeTo.dir;
                                }
                                var eCx7: Int;
                                eCx7 = e.cx;
                                var eCx8: Float;
                                eCx8 = e.cx;
                                var eXr4: Float;
                                eXr4 = e.xr;
                                var var860: Float;
                                var860 = (eCx8 + e.xr) * 24.0;
                                var eRadius4: Float;
                                eRadius4 = e.radius;
                                var var862: Float;
                                var862 = var860 + e.radius;
                                var aWidPx6: Float;
                                aWidPx6 = a.widPx;
                                var867 = var842 < var862 + a.widPx * 0.5;
                            } else {
                                var867 = false;
                            }
                            var var922: Bool;
                            if (var867) {
                                var var869: Float;
                                if (a.relativeTo == null) {
                                    var869 = a.y;
                                } else {
                                    var aRelativeTo17: Entity;
                                    aRelativeTo17 = a.relativeTo;
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var aRelativeTo18: Entity;
                                        aRelativeTo18 = a.relativeTo;
                                        var cy10: Int;
                                        cy10 = aRelativeTo18.cy;
                                        var cy11: Float;
                                        cy11 = aRelativeTo18.cy;
                                        var yr6: Float;
                                        yr6 = aRelativeTo18.yr;
                                        var var885: Float;
                                        var885 = (cy11 + aRelativeTo18.yr) * 24.0;
                                        var aRelativeTo19: Entity;
                                        aRelativeTo19 = a.relativeTo;
                                        var869 = var885 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var aRelativeTo20: Entity;
                                        aRelativeTo20 = a.relativeTo;
                                        var cy12: Int;
                                        cy12 = aRelativeTo20.cy;
                                        var cy13: Float;
                                        cy13 = aRelativeTo20.cy;
                                        var yr7: Float;
                                        yr7 = aRelativeTo20.yr;
                                        var var898: Float;
                                        var898 = (cy13 + aRelativeTo20.yr) * 24.0;
                                        var hei4: Float;
                                        hei4 = aRelativeTo20.hei;
                                        var869 = var898 - aRelativeTo20.hei * 0.5 + a.y;
                                    }
                                }
                                var eCy5: Int;
                                eCy5 = e.cy;
                                var eCy6: Float;
                                eCy6 = e.cy;
                                var eYr3: Float;
                                eYr3 = e.yr;
                                var var909: Float;
                                var909 = (eCy6 + e.yr) * 24.0;
                                var eHei5: Float;
                                eHei5 = e.hei;
                                var var913: Float;
                                var913 = var909 - e.hei * 0.5;
                                var eHei6: Float;
                                eHei6 = e.hei;
                                var var917: Float;
                                var917 = var913 - e.hei * 0.5;
                                var aHeiPx: Float;
                                aHeiPx = a.heiPx;
                                var922 = var869 >= var917 - a.heiPx * 0.5;
                            } else {
                                var922 = false;
                            }
                            if (var922) {
                                var var924: Float;
                                if (a.relativeTo == null) {
                                    var924 = a.y;
                                } else {
                                    var aRelativeTo21: Entity;
                                    aRelativeTo21 = a.relativeTo;
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var aRelativeTo22: Entity;
                                        aRelativeTo22 = a.relativeTo;
                                        var cy14: Int;
                                        cy14 = aRelativeTo22.cy;
                                        var cy15: Float;
                                        cy15 = aRelativeTo22.cy;
                                        var yr8: Float;
                                        yr8 = aRelativeTo22.yr;
                                        var var940: Float;
                                        var940 = (cy15 + aRelativeTo22.yr) * 24.0;
                                        var aRelativeTo23: Entity;
                                        aRelativeTo23 = a.relativeTo;
                                        var924 = var940 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var aRelativeTo24: Entity;
                                        aRelativeTo24 = a.relativeTo;
                                        var cy16: Int;
                                        cy16 = aRelativeTo24.cy;
                                        var cy17: Float;
                                        cy17 = aRelativeTo24.cy;
                                        var yr9: Float;
                                        yr9 = aRelativeTo24.yr;
                                        var var953: Float;
                                        var953 = (cy17 + aRelativeTo24.yr) * 24.0;
                                        var hei5: Float;
                                        hei5 = aRelativeTo24.hei;
                                        var924 = var953 - aRelativeTo24.hei * 0.5 + a.y;
                                    }
                                }
                                var eCy7: Int;
                                eCy7 = e.cy;
                                var eCy8: Float;
                                eCy8 = e.cy;
                                var eYr4: Float;
                                eYr4 = e.yr;
                                var var964: Float;
                                var964 = (eCy8 + e.yr) * 24.0;
                                var eHei7: Float;
                                eHei7 = e.hei;
                                var var968: Float;
                                var968 = var964 - e.hei * 0.5;
                                var eHei8: Float;
                                eHei8 = e.hei;
                                var var972: Float;
                                var972 = var968 + e.hei * 0.5;
                                var aHeiPx2: Float;
                                aHeiPx2 = a.heiPx;
                                var123 = var924 < var972 + a.heiPx * 0.5;
                            } else {
                                var123 = false;
                            }
                        }
                    } else {
                        if (a.isCircle) {
                            var var981: Float;
                            if (a.relativeTo == null) {
                                var981 = a.x;
                            } else {
                                var aRelativeTo25: Entity;
                                aRelativeTo25 = a.relativeTo;
                                var cx10: Int;
                                cx10 = aRelativeTo25.cx;
                                var cx11: Float;
                                cx11 = aRelativeTo25.cx;
                                var xr6: Float;
                                xr6 = aRelativeTo25.xr;
                                var var986: Float;
                                var986 = cx11 + aRelativeTo25.xr;
                                var aRelativeTo26: Entity;
                                aRelativeTo26 = a.relativeTo;
                                var981 = var986 * 24.0 + a.x * a.relativeTo.dir;
                            }
                            var var997: Float;
                            if (a.relativeTo == null) {
                                var997 = a.y;
                            } else {
                                var aRelativeTo27: Entity;
                                aRelativeTo27 = a.relativeTo;
                                if (a.relativeTo.affects[0].length > 0) {
                                    var aRelativeTo28: Entity;
                                    aRelativeTo28 = a.relativeTo;
                                    var cy18: Int;
                                    cy18 = aRelativeTo28.cy;
                                    var cy19: Float;
                                    cy19 = aRelativeTo28.cy;
                                    var yr10: Float;
                                    yr10 = aRelativeTo28.yr;
                                    var var1011: Float;
                                    var1011 = cy19 + aRelativeTo28.yr;
                                    var aRelativeTo29: Entity;
                                    aRelativeTo29 = a.relativeTo;
                                    var997 = var1011 * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                } else {
                                    var aRelativeTo30: Entity;
                                    aRelativeTo30 = a.relativeTo;
                                    var cy20: Int;
                                    cy20 = aRelativeTo30.cy;
                                    var cy21: Float;
                                    cy21 = aRelativeTo30.cy;
                                    var yr11: Float;
                                    yr11 = aRelativeTo30.yr;
                                    var var1025: Float;
                                    var1025 = cy21 + aRelativeTo30.yr;
                                    var hei6: Float;
                                    hei6 = aRelativeTo30.hei;
                                    var997 = var1025 * 24.0 - aRelativeTo30.hei * 0.5 + a.y;
                                }
                            }
                            var eCx9: Int;
                            eCx9 = e.cx;
                            var eCx10: Float;
                            eCx10 = e.cx;
                            var eXr5: Float;
                            eXr5 = e.xr;
                            var var1039: Float;
                            var1039 = (eCx10 + e.xr) * 24.0;
                            var eCy9: Int;
                            eCy9 = e.cy;
                            var eCy10: Float;
                            eCy10 = e.cy;
                            var eYr5: Float;
                            eYr5 = e.yr;
                            var var1045: Float;
                            var1045 = (eCy10 + e.yr) * 24.0;
                            var eHei9: Float;
                            eHei9 = e.hei;
                            var var1049: Float;
                            var1049 = var1045 - e.hei * 0.5;
                            var aWidPx7: Float;
                            aWidPx7 = a.widPx;
                            var var1062: Float;
                            var1062 = a.widPx / 24.0 * 24.0 * 0.5;
                            var eRadius5: Float;
                            eRadius5 = e.radius;
                            var var1064: Float;
                            var1064 = var1062 + e.radius;
                            var aWidPx8: Float;
                            aWidPx8 = a.widPx;
                            var var1066: Float;
                            var1066 = a.widPx / 24.0;
                            var eRadius6: Float;
                            eRadius6 = e.radius;
                            var123 = (var981 - var1039) * (var981 - var1039) + (var997 - var1049) * (var997 - var1049) <= var1064 * (var1066 * 24.0 * 0.5 + e.radius);
                        } else {
                            var var1076: Float;
                            if (a.relativeTo == null) {
                                var1076 = a.x;
                            } else {
                                var aRelativeTo31: Entity;
                                aRelativeTo31 = a.relativeTo;
                                var cx12: Int;
                                cx12 = aRelativeTo31.cx;
                                var cx13: Float;
                                cx13 = aRelativeTo31.cx;
                                var xr7: Float;
                                xr7 = aRelativeTo31.xr;
                                var var1081: Float;
                                var1081 = cx13 + aRelativeTo31.xr;
                                var aRelativeTo32: Entity;
                                aRelativeTo32 = a.relativeTo;
                                var1076 = var1081 * 24.0 + a.x * a.relativeTo.dir;
                            }
                            var eCx11: Int;
                            eCx11 = e.cx;
                            var eCx12: Float;
                            eCx12 = e.cx;
                            var eXr6: Float;
                            eXr6 = e.xr;
                            var var1095: Float;
                            var1095 = (eCx12 + e.xr) * 24.0;
                            var aWidPx9: Float;
                            aWidPx9 = a.widPx;
                            var var1099: Float;
                            var1099 = var1076 - a.widPx * 0.5;
                            var eRadius7: Float;
                            eRadius7 = e.radius;
                            var var1134: Bool;
                            if (var1095 >= var1099 - e.radius * 0.75) {
                                var var1106: Float;
                                if (a.relativeTo == null) {
                                    var1106 = a.x;
                                } else {
                                    var aRelativeTo33: Entity;
                                    aRelativeTo33 = a.relativeTo;
                                    var cx14: Int;
                                    cx14 = aRelativeTo33.cx;
                                    var cx15: Float;
                                    cx15 = aRelativeTo33.cx;
                                    var xr8: Float;
                                    xr8 = aRelativeTo33.xr;
                                    var var1111: Float;
                                    var1111 = cx15 + aRelativeTo33.xr;
                                    var aRelativeTo34: Entity;
                                    aRelativeTo34 = a.relativeTo;
                                    var1106 = var1111 * 24.0 + a.x * a.relativeTo.dir;
                                }
                                var eCx13: Int;
                                eCx13 = e.cx;
                                var eCx14: Float;
                                eCx14 = e.cx;
                                var eXr7: Float;
                                eXr7 = e.xr;
                                var var1123: Float;
                                var1123 = eCx14 + e.xr;
                                var aWidPx10: Float;
                                aWidPx10 = a.widPx;
                                var var1129: Float;
                                var1129 = var1106 + a.widPx * 0.5;
                                var eRadius8: Float;
                                eRadius8 = e.radius;
                                var1134 = var1123 * 24.0 < var1129 + e.radius * 0.75;
                            } else {
                                var1134 = false;
                            }
                            var var1192: Bool;
                            if (var1134) {
                                var var1137: Float;
                                if (a.relativeTo == null) {
                                    var1137 = a.y;
                                } else {
                                    var aRelativeTo35: Entity;
                                    aRelativeTo35 = a.relativeTo;
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var aRelativeTo36: Entity;
                                        aRelativeTo36 = a.relativeTo;
                                        var cy22: Int;
                                        cy22 = aRelativeTo36.cy;
                                        var cy23: Float;
                                        cy23 = aRelativeTo36.cy;
                                        var yr12: Float;
                                        yr12 = aRelativeTo36.yr;
                                        var var1151: Float;
                                        var1151 = cy23 + aRelativeTo36.yr;
                                        var aRelativeTo37: Entity;
                                        aRelativeTo37 = a.relativeTo;
                                        var1137 = var1151 * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var aRelativeTo38: Entity;
                                        aRelativeTo38 = a.relativeTo;
                                        var cy24: Int;
                                        cy24 = aRelativeTo38.cy;
                                        var cy25: Float;
                                        cy25 = aRelativeTo38.cy;
                                        var yr13: Float;
                                        yr13 = aRelativeTo38.yr;
                                        var var1165: Float;
                                        var1165 = cy25 + aRelativeTo38.yr;
                                        var hei7: Float;
                                        hei7 = aRelativeTo38.hei;
                                        var1137 = var1165 * 24.0 - aRelativeTo38.hei * 0.5 + a.y;
                                    }
                                }
                                var eCy11: Int;
                                eCy11 = e.cy;
                                var eCy12: Float;
                                eCy12 = e.cy;
                                var eYr6: Float;
                                eYr6 = e.yr;
                                var var1179: Float;
                                var1179 = (eCy12 + e.yr) * 24.0;
                                var eHei10: Float;
                                eHei10 = e.hei;
                                var var1183: Float;
                                var1183 = var1179 - e.hei * 0.5;
                                var aHeiPx3: Float;
                                aHeiPx3 = a.heiPx;
                                var var1187: Float;
                                var1187 = var1137 - a.heiPx * 0.5;
                                var eRadius9: Float;
                                eRadius9 = e.radius;
                                var1192 = var1183 >= var1187 - e.radius * 0.75;
                            } else {
                                var1192 = false;
                            }
                            if (var1192) {
                                var var1195: Float;
                                if (a.relativeTo == null) {
                                    var1195 = a.y;
                                } else {
                                    var aRelativeTo39: Entity;
                                    aRelativeTo39 = a.relativeTo;
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var aRelativeTo40: Entity;
                                        aRelativeTo40 = a.relativeTo;
                                        var cy26: Int;
                                        cy26 = aRelativeTo40.cy;
                                        var cy27: Float;
                                        cy27 = aRelativeTo40.cy;
                                        var yr14: Float;
                                        yr14 = aRelativeTo40.yr;
                                        var var1209: Float;
                                        var1209 = cy27 + aRelativeTo40.yr;
                                        var aRelativeTo41: Entity;
                                        aRelativeTo41 = a.relativeTo;
                                        var1195 = var1209 * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var aRelativeTo42: Entity;
                                        aRelativeTo42 = a.relativeTo;
                                        var cy28: Int;
                                        cy28 = aRelativeTo42.cy;
                                        var cy29: Float;
                                        cy29 = aRelativeTo42.cy;
                                        var yr15: Float;
                                        yr15 = aRelativeTo42.yr;
                                        var var1223: Float;
                                        var1223 = cy29 + aRelativeTo42.yr;
                                        var hei8: Float;
                                        hei8 = aRelativeTo42.hei;
                                        var1195 = var1223 * 24.0 - aRelativeTo42.hei * 0.5 + a.y;
                                    }
                                }
                                var eCy13: Int;
                                eCy13 = e.cy;
                                var eCy14: Float;
                                eCy14 = e.cy;
                                var eYr7: Float;
                                eYr7 = e.yr;
                                var var1237: Float;
                                var1237 = (eCy14 + e.yr) * 24.0;
                                var eHei11: Float;
                                eHei11 = e.hei;
                                var var1241: Float;
                                var1241 = var1237 - e.hei * 0.5;
                                var aHeiPx4: Float;
                                aHeiPx4 = a.heiPx;
                                var var1245: Float;
                                var1245 = var1195 + a.heiPx * 0.5;
                                var eRadius10: Float;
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
                var var1253: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
                if (this.item == null) {
                    var1253 = null;
                } else {
                    var item7: tool.InventItem;
                    item7 = this.item;
                    if (item7._itemData == null) {
                        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataItem5 = Data.item;
                        var kind6: tool.InventItemKind;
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
                        var byId2: haxe.ds.StringMap<Dynamic>;
                        byId2 = dataItem5.byId;
                        item7._itemData = dataItem5.byId.get(var12);
                    }
                    var1253 = item7._itemData;
                }
                var props2: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; } = var1253.props;
                e.setAffectS(8, cast(var1253.props.duration2, Float));
                var owner9: Entity = this.owner;
                var var137: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
                if (this.item == null) {
                    var137 = null;
                } else {
                    var item8: tool.InventItem;
                    item8 = this.item;
                    if (item8._itemData == null) {
                        var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataItem6 = Data.item;
                        var kind7: tool.InventItemKind;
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
                        var byId3: haxe.ds.StringMap<Dynamic>;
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
                            var var1324: Float;
                            if (a.relativeTo == null) {
                                var1324 = a.x;
                            } else {
                                var aRelativeTo43: Entity;
                                aRelativeTo43 = a.relativeTo;
                                var cx16: Int;
                                cx16 = aRelativeTo43.cx;
                                var cx17: Float;
                                cx17 = aRelativeTo43.cx;
                                var xr9: Float;
                                xr9 = aRelativeTo43.xr;
                                var var1331: Float;
                                var1331 = (cx17 + aRelativeTo43.xr) * 24.0;
                                var aRelativeTo44: Entity;
                                aRelativeTo44 = a.relativeTo;
                                var1324 = var1331 + a.x * a.relativeTo.dir;
                            }
                            var e1Cx: Int;
                            e1Cx = e1.cx;
                            var e1Cx2: Float;
                            e1Cx2 = e1.cx;
                            var e1Xr: Float;
                            e1Xr = e1.xr;
                            var var1342: Float;
                            var1342 = (e1Cx2 + e1.xr) * 24.0;
                            var e1Radius: Float;
                            e1Radius = e1.radius;
                            var var1344: Float;
                            var1344 = var1342 - e1.radius;
                            var aWidPx11: Float;
                            aWidPx11 = a.widPx;
                            var var1387: Bool;
                            if (var1324 >= var1344 - a.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var var1356: Float;
                                if (a.relativeTo == null) {
                                    var1356 = a.x;
                                } else {
                                    var aRelativeTo45: Entity;
                                    aRelativeTo45 = a.relativeTo;
                                    var cx18: Int;
                                    cx18 = aRelativeTo45.cx;
                                    var cx19: Float;
                                    cx19 = aRelativeTo45.cx;
                                    var xr10: Float;
                                    xr10 = aRelativeTo45.xr;
                                    var var1363: Float;
                                    var1363 = (cx19 + aRelativeTo45.xr) * 24.0;
                                    var aRelativeTo46: Entity;
                                    aRelativeTo46 = a.relativeTo;
                                    var1356 = var1363 + a.x * a.relativeTo.dir;
                                }
                                var e1Cx3: Int;
                                e1Cx3 = e1.cx;
                                var e1Cx4: Float;
                                e1Cx4 = e1.cx;
                                var e1Xr2: Float;
                                e1Xr2 = e1.xr;
                                var var1374: Float;
                                var1374 = (e1Cx4 + e1.xr) * 24.0;
                                var e1Radius2: Float;
                                e1Radius2 = e1.radius;
                                var var1376: Float;
                                var1376 = var1374 + e1.radius;
                                var aWidPx12: Float;
                                aWidPx12 = a.widPx;
                                var1387 = var1356 < var1376 + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var1387 = false;
                            }
                            var var1448: Bool;
                            if (var1387) {
                                var var1389: Float;
                                if (a.relativeTo == null) {
                                    var1389 = a.y;
                                } else {
                                    var aRelativeTo47: Entity;
                                    aRelativeTo47 = a.relativeTo;
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var aRelativeTo48: Entity;
                                        aRelativeTo48 = a.relativeTo;
                                        var cy30: Int;
                                        cy30 = aRelativeTo48.cy;
                                        var cy31: Float;
                                        cy31 = aRelativeTo48.cy;
                                        var yr16: Float;
                                        yr16 = aRelativeTo48.yr;
                                        var var1405: Float;
                                        var1405 = (cy31 + aRelativeTo48.yr) * 24.0;
                                        var aRelativeTo49: Entity;
                                        aRelativeTo49 = a.relativeTo;
                                        var1389 = var1405 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var aRelativeTo50: Entity;
                                        aRelativeTo50 = a.relativeTo;
                                        var cy32: Int;
                                        cy32 = aRelativeTo50.cy;
                                        var cy33: Float;
                                        cy33 = aRelativeTo50.cy;
                                        var yr17: Float;
                                        yr17 = aRelativeTo50.yr;
                                        var var1418: Float;
                                        var1418 = (cy33 + aRelativeTo50.yr) * 24.0;
                                        var hei9: Float;
                                        hei9 = aRelativeTo50.hei;
                                        var1389 = var1418 - aRelativeTo50.hei * 0.5 + a.y;
                                    }
                                }
                                var e1Cy: Int;
                                e1Cy = e1.cy;
                                var e1Cy2: Float;
                                e1Cy2 = e1.cy;
                                var e1Yr: Float;
                                e1Yr = e1.yr;
                                var var1429: Float;
                                var1429 = (e1Cy2 + e1.yr) * 24.0;
                                var e1Hei: Float;
                                e1Hei = e1.hei;
                                var var1433: Float;
                                var1433 = var1429 - e1.hei * 0.5;
                                var e1Hei2: Float;
                                e1Hei2 = e1.hei;
                                var var1437: Float;
                                var1437 = var1433 - e1.hei * 0.5;
                                var aWidPx13: Float;
                                aWidPx13 = a.widPx;
                                var1448 = var1389 >= var1437 - a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var1448 = false;
                            }
                            if (var1448) {
                                var var1450: Float;
                                if (a.relativeTo == null) {
                                    var1450 = a.y;
                                } else {
                                    var aRelativeTo51: Entity;
                                    aRelativeTo51 = a.relativeTo;
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var aRelativeTo52: Entity;
                                        aRelativeTo52 = a.relativeTo;
                                        var cy34: Int;
                                        cy34 = aRelativeTo52.cy;
                                        var cy35: Float;
                                        cy35 = aRelativeTo52.cy;
                                        var yr18: Float;
                                        yr18 = aRelativeTo52.yr;
                                        var var1466: Float;
                                        var1466 = (cy35 + aRelativeTo52.yr) * 24.0;
                                        var aRelativeTo53: Entity;
                                        aRelativeTo53 = a.relativeTo;
                                        var1450 = var1466 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var aRelativeTo54: Entity;
                                        aRelativeTo54 = a.relativeTo;
                                        var cy36: Int;
                                        cy36 = aRelativeTo54.cy;
                                        var cy37: Float;
                                        cy37 = aRelativeTo54.cy;
                                        var yr19: Float;
                                        yr19 = aRelativeTo54.yr;
                                        var var1479: Float;
                                        var1479 = (cy37 + aRelativeTo54.yr) * 24.0;
                                        var hei10: Float;
                                        hei10 = aRelativeTo54.hei;
                                        var1450 = var1479 - aRelativeTo54.hei * 0.5 + a.y;
                                    }
                                }
                                var e1Cy3: Int;
                                e1Cy3 = e1.cy;
                                var e1Cy4: Float;
                                e1Cy4 = e1.cy;
                                var e1Yr2: Float;
                                e1Yr2 = e1.yr;
                                var var1490: Float;
                                var1490 = (e1Cy4 + e1.yr) * 24.0;
                                var e1Hei3: Float;
                                e1Hei3 = e1.hei;
                                var var1494: Float;
                                var1494 = var1490 - e1.hei * 0.5;
                                var e1Hei4: Float;
                                e1Hei4 = e1.hei;
                                var var1498: Float;
                                var1498 = var1494 + e1.hei * 0.5;
                                var aWidPx14: Float;
                                aWidPx14 = a.widPx;
                                var123 = var1450 < var1498 + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var123 = false;
                            }
                        } else {
                            var var1512: Float;
                            if (a.relativeTo == null) {
                                var1512 = a.x;
                            } else {
                                var aRelativeTo55: Entity;
                                aRelativeTo55 = a.relativeTo;
                                var cx20: Int;
                                cx20 = aRelativeTo55.cx;
                                var cx21: Float;
                                cx21 = aRelativeTo55.cx;
                                var xr11: Float;
                                xr11 = aRelativeTo55.xr;
                                var var1519: Float;
                                var1519 = (cx21 + aRelativeTo55.xr) * 24.0;
                                var aRelativeTo56: Entity;
                                aRelativeTo56 = a.relativeTo;
                                var1512 = var1519 + a.x * a.relativeTo.dir;
                            }
                            var e1Cx5: Int;
                            e1Cx5 = e1.cx;
                            var e1Cx6: Float;
                            e1Cx6 = e1.cx;
                            var e1Xr3: Float;
                            e1Xr3 = e1.xr;
                            var var1530: Float;
                            var1530 = (e1Cx6 + e1.xr) * 24.0;
                            var e1Radius3: Float;
                            e1Radius3 = e1.radius;
                            var var1532: Float;
                            var1532 = var1530 - e1.radius;
                            var aWidPx15: Float;
                            aWidPx15 = a.widPx;
                            var var1563: Bool;
                            if (var1512 >= var1532 - a.widPx * 0.5) {
                                var var1538: Float;
                                if (a.relativeTo == null) {
                                    var1538 = a.x;
                                } else {
                                    var aRelativeTo57: Entity;
                                    aRelativeTo57 = a.relativeTo;
                                    var cx22: Int;
                                    cx22 = aRelativeTo57.cx;
                                    var cx23: Float;
                                    cx23 = aRelativeTo57.cx;
                                    var xr12: Float;
                                    xr12 = aRelativeTo57.xr;
                                    var var1545: Float;
                                    var1545 = (cx23 + aRelativeTo57.xr) * 24.0;
                                    var aRelativeTo58: Entity;
                                    aRelativeTo58 = a.relativeTo;
                                    var1538 = var1545 + a.x * a.relativeTo.dir;
                                }
                                var e1Cx7: Int;
                                e1Cx7 = e1.cx;
                                var e1Cx8: Float;
                                e1Cx8 = e1.cx;
                                var e1Xr4: Float;
                                e1Xr4 = e1.xr;
                                var var1556: Float;
                                var1556 = (e1Cx8 + e1.xr) * 24.0;
                                var e1Radius4: Float;
                                e1Radius4 = e1.radius;
                                var var1558: Float;
                                var1558 = var1556 + e1.radius;
                                var aWidPx16: Float;
                                aWidPx16 = a.widPx;
                                var1563 = var1538 < var1558 + a.widPx * 0.5;
                            } else {
                                var1563 = false;
                            }
                            var var1618: Bool;
                            if (var1563) {
                                var var1565: Float;
                                if (a.relativeTo == null) {
                                    var1565 = a.y;
                                } else {
                                    var aRelativeTo59: Entity;
                                    aRelativeTo59 = a.relativeTo;
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var aRelativeTo60: Entity;
                                        aRelativeTo60 = a.relativeTo;
                                        var cy38: Int;
                                        cy38 = aRelativeTo60.cy;
                                        var cy39: Float;
                                        cy39 = aRelativeTo60.cy;
                                        var yr20: Float;
                                        yr20 = aRelativeTo60.yr;
                                        var var1581: Float;
                                        var1581 = (cy39 + aRelativeTo60.yr) * 24.0;
                                        var aRelativeTo61: Entity;
                                        aRelativeTo61 = a.relativeTo;
                                        var1565 = var1581 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var aRelativeTo62: Entity;
                                        aRelativeTo62 = a.relativeTo;
                                        var cy40: Int;
                                        cy40 = aRelativeTo62.cy;
                                        var cy41: Float;
                                        cy41 = aRelativeTo62.cy;
                                        var yr21: Float;
                                        yr21 = aRelativeTo62.yr;
                                        var var1594: Float;
                                        var1594 = (cy41 + aRelativeTo62.yr) * 24.0;
                                        var hei11: Float;
                                        hei11 = aRelativeTo62.hei;
                                        var1565 = var1594 - aRelativeTo62.hei * 0.5 + a.y;
                                    }
                                }
                                var e1Cy5: Int;
                                e1Cy5 = e1.cy;
                                var e1Cy6: Float;
                                e1Cy6 = e1.cy;
                                var e1Yr3: Float;
                                e1Yr3 = e1.yr;
                                var var1605: Float;
                                var1605 = (e1Cy6 + e1.yr) * 24.0;
                                var e1Hei5: Float;
                                e1Hei5 = e1.hei;
                                var var1609: Float;
                                var1609 = var1605 - e1.hei * 0.5;
                                var e1Hei6: Float;
                                e1Hei6 = e1.hei;
                                var var1613: Float;
                                var1613 = var1609 - e1.hei * 0.5;
                                var aHeiPx5: Float;
                                aHeiPx5 = a.heiPx;
                                var1618 = var1565 >= var1613 - a.heiPx * 0.5;
                            } else {
                                var1618 = false;
                            }
                            if (var1618) {
                                var var1620: Float;
                                if (a.relativeTo == null) {
                                    var1620 = a.y;
                                } else {
                                    var aRelativeTo63: Entity;
                                    aRelativeTo63 = a.relativeTo;
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var aRelativeTo64: Entity;
                                        aRelativeTo64 = a.relativeTo;
                                        var cy42: Int;
                                        cy42 = aRelativeTo64.cy;
                                        var cy43: Float;
                                        cy43 = aRelativeTo64.cy;
                                        var yr22: Float;
                                        yr22 = aRelativeTo64.yr;
                                        var var1636: Float;
                                        var1636 = (cy43 + aRelativeTo64.yr) * 24.0;
                                        var aRelativeTo65: Entity;
                                        aRelativeTo65 = a.relativeTo;
                                        var1620 = var1636 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var aRelativeTo66: Entity;
                                        aRelativeTo66 = a.relativeTo;
                                        var cy44: Int;
                                        cy44 = aRelativeTo66.cy;
                                        var cy45: Float;
                                        cy45 = aRelativeTo66.cy;
                                        var yr23: Float;
                                        yr23 = aRelativeTo66.yr;
                                        var var1649: Float;
                                        var1649 = (cy45 + aRelativeTo66.yr) * 24.0;
                                        var hei12: Float;
                                        hei12 = aRelativeTo66.hei;
                                        var1620 = var1649 - aRelativeTo66.hei * 0.5 + a.y;
                                    }
                                }
                                var e1Cy7: Int;
                                e1Cy7 = e1.cy;
                                var e1Cy8: Float;
                                e1Cy8 = e1.cy;
                                var e1Yr4: Float;
                                e1Yr4 = e1.yr;
                                var var1660: Float;
                                var1660 = (e1Cy8 + e1.yr) * 24.0;
                                var e1Hei7: Float;
                                e1Hei7 = e1.hei;
                                var var1664: Float;
                                var1664 = var1660 - e1.hei * 0.5;
                                var e1Hei8: Float;
                                e1Hei8 = e1.hei;
                                var var1668: Float;
                                var1668 = var1664 + e1.hei * 0.5;
                                var aHeiPx6: Float;
                                aHeiPx6 = a.heiPx;
                                var123 = var1620 < var1668 + a.heiPx * 0.5;
                            } else {
                                var123 = false;
                            }
                        }
                    } else {
                        if (a.isCircle) {
                            var var1677: Float;
                            if (a.relativeTo == null) {
                                var1677 = a.x;
                            } else {
                                var aRelativeTo67: Entity;
                                aRelativeTo67 = a.relativeTo;
                                var cx24: Int;
                                cx24 = aRelativeTo67.cx;
                                var cx25: Float;
                                cx25 = aRelativeTo67.cx;
                                var xr13: Float;
                                xr13 = aRelativeTo67.xr;
                                var var1682: Float;
                                var1682 = cx25 + aRelativeTo67.xr;
                                var aRelativeTo68: Entity;
                                aRelativeTo68 = a.relativeTo;
                                var1677 = var1682 * 24.0 + a.x * a.relativeTo.dir;
                            }
                            var var1693: Float;
                            if (a.relativeTo == null) {
                                var1693 = a.y;
                            } else {
                                var aRelativeTo69: Entity;
                                aRelativeTo69 = a.relativeTo;
                                if (a.relativeTo.affects[0].length > 0) {
                                    var aRelativeTo70: Entity;
                                    aRelativeTo70 = a.relativeTo;
                                    var cy46: Int;
                                    cy46 = aRelativeTo70.cy;
                                    var cy47: Float;
                                    cy47 = aRelativeTo70.cy;
                                    var yr24: Float;
                                    yr24 = aRelativeTo70.yr;
                                    var var1707: Float;
                                    var1707 = cy47 + aRelativeTo70.yr;
                                    var aRelativeTo71: Entity;
                                    aRelativeTo71 = a.relativeTo;
                                    var1693 = var1707 * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                } else {
                                    var aRelativeTo72: Entity;
                                    aRelativeTo72 = a.relativeTo;
                                    var cy48: Int;
                                    cy48 = aRelativeTo72.cy;
                                    var cy49: Float;
                                    cy49 = aRelativeTo72.cy;
                                    var yr25: Float;
                                    yr25 = aRelativeTo72.yr;
                                    var var1721: Float;
                                    var1721 = cy49 + aRelativeTo72.yr;
                                    var hei13: Float;
                                    hei13 = aRelativeTo72.hei;
                                    var1693 = var1721 * 24.0 - aRelativeTo72.hei * 0.5 + a.y;
                                }
                            }
                            var e1Cx9: Int;
                            e1Cx9 = e1.cx;
                            var e1Cx10: Float;
                            e1Cx10 = e1.cx;
                            var e1Xr5: Float;
                            e1Xr5 = e1.xr;
                            var var1735: Float;
                            var1735 = (e1Cx10 + e1.xr) * 24.0;
                            var e1Cy9: Int;
                            e1Cy9 = e1.cy;
                            var e1Cy10: Float;
                            e1Cy10 = e1.cy;
                            var e1Yr5: Float;
                            e1Yr5 = e1.yr;
                            var var1741: Float;
                            var1741 = (e1Cy10 + e1.yr) * 24.0;
                            var e1Hei9: Float;
                            e1Hei9 = e1.hei;
                            var var1745: Float;
                            var1745 = var1741 - e1.hei * 0.5;
                            var aWidPx17: Float;
                            aWidPx17 = a.widPx;
                            var var1759: Float;
                            var1759 = a.widPx / 24.0 * 24.0 * 0.5;
                            var e1Radius5: Float;
                            e1Radius5 = e1.radius;
                            var var1761: Float;
                            var1761 = var1759 + e1.radius;
                            var aWidPx18: Float;
                            aWidPx18 = a.widPx;
                            var var1764: Float;
                            var1764 = a.widPx / 24.0;
                            var e1Radius6: Float;
                            e1Radius6 = e1.radius;
                            var123 = (var1677 - var1735) * (var1677 - var1735) + (var1693 - var1745) * (var1693 - var1745) <= var1761 * (var1764 * 24.0 * 0.5 + e1.radius);
                        } else {
                            var var1774: Float;
                            if (a.relativeTo == null) {
                                var1774 = a.x;
                            } else {
                                var aRelativeTo73: Entity;
                                aRelativeTo73 = a.relativeTo;
                                var cx26: Int;
                                cx26 = aRelativeTo73.cx;
                                var cx27: Float;
                                cx27 = aRelativeTo73.cx;
                                var xr14: Float;
                                xr14 = aRelativeTo73.xr;
                                var var1779: Float;
                                var1779 = cx27 + aRelativeTo73.xr;
                                var aRelativeTo74: Entity;
                                aRelativeTo74 = a.relativeTo;
                                var1774 = var1779 * 24.0 + a.x * a.relativeTo.dir;
                            }
                            var e1Cx11: Int;
                            e1Cx11 = e1.cx;
                            var e1Cx12: Float;
                            e1Cx12 = e1.cx;
                            var e1Xr6: Float;
                            e1Xr6 = e1.xr;
                            var var1793: Float;
                            var1793 = (e1Cx12 + e1.xr) * 24.0;
                            var aWidPx19: Float;
                            aWidPx19 = a.widPx;
                            var var1797: Float;
                            var1797 = var1774 - a.widPx * 0.5;
                            var e1Radius7: Float;
                            e1Radius7 = e1.radius;
                            var var1832: Bool;
                            if (var1793 >= var1797 - e1.radius * 0.75) {
                                var var1804: Float;
                                if (a.relativeTo == null) {
                                    var1804 = a.x;
                                } else {
                                    var aRelativeTo75: Entity;
                                    aRelativeTo75 = a.relativeTo;
                                    var cx28: Int;
                                    cx28 = aRelativeTo75.cx;
                                    var cx29: Float;
                                    cx29 = aRelativeTo75.cx;
                                    var xr15: Float;
                                    xr15 = aRelativeTo75.xr;
                                    var var1809: Float;
                                    var1809 = cx29 + aRelativeTo75.xr;
                                    var aRelativeTo76: Entity;
                                    aRelativeTo76 = a.relativeTo;
                                    var1804 = var1809 * 24.0 + a.x * a.relativeTo.dir;
                                }
                                var e1Cx13: Int;
                                e1Cx13 = e1.cx;
                                var e1Cx14: Float;
                                e1Cx14 = e1.cx;
                                var e1Xr7: Float;
                                e1Xr7 = e1.xr;
                                var var1821: Float;
                                var1821 = e1Cx14 + e1.xr;
                                var aWidPx20: Float;
                                aWidPx20 = a.widPx;
                                var var1827: Float;
                                var1827 = var1804 + a.widPx * 0.5;
                                var e1Radius8: Float;
                                e1Radius8 = e1.radius;
                                var1832 = var1821 * 24.0 < var1827 + e1.radius * 0.75;
                            } else {
                                var1832 = false;
                            }
                            var var1890: Bool;
                            if (var1832) {
                                var var1835: Float;
                                if (a.relativeTo == null) {
                                    var1835 = a.y;
                                } else {
                                    var aRelativeTo77: Entity;
                                    aRelativeTo77 = a.relativeTo;
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var aRelativeTo78: Entity;
                                        aRelativeTo78 = a.relativeTo;
                                        var cy50: Int;
                                        cy50 = aRelativeTo78.cy;
                                        var cy51: Float;
                                        cy51 = aRelativeTo78.cy;
                                        var yr26: Float;
                                        yr26 = aRelativeTo78.yr;
                                        var var1849: Float;
                                        var1849 = cy51 + aRelativeTo78.yr;
                                        var aRelativeTo79: Entity;
                                        aRelativeTo79 = a.relativeTo;
                                        var1835 = var1849 * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var aRelativeTo80: Entity;
                                        aRelativeTo80 = a.relativeTo;
                                        var cy52: Int;
                                        cy52 = aRelativeTo80.cy;
                                        var cy53: Float;
                                        cy53 = aRelativeTo80.cy;
                                        var yr27: Float;
                                        yr27 = aRelativeTo80.yr;
                                        var var1863: Float;
                                        var1863 = cy53 + aRelativeTo80.yr;
                                        var hei14: Float;
                                        hei14 = aRelativeTo80.hei;
                                        var1835 = var1863 * 24.0 - aRelativeTo80.hei * 0.5 + a.y;
                                    }
                                }
                                var e1Cy11: Int;
                                e1Cy11 = e1.cy;
                                var e1Cy12: Float;
                                e1Cy12 = e1.cy;
                                var e1Yr6: Float;
                                e1Yr6 = e1.yr;
                                var var1877: Float;
                                var1877 = (e1Cy12 + e1.yr) * 24.0;
                                var e1Hei10: Float;
                                e1Hei10 = e1.hei;
                                var var1881: Float;
                                var1881 = var1877 - e1.hei * 0.5;
                                var aHeiPx7: Float;
                                aHeiPx7 = a.heiPx;
                                var var1885: Float;
                                var1885 = var1835 - a.heiPx * 0.5;
                                var e1Radius9: Float;
                                e1Radius9 = e1.radius;
                                var1890 = var1881 >= var1885 - e1.radius * 0.75;
                            } else {
                                var1890 = false;
                            }
                            if (var1890) {
                                var var1893: Float;
                                if (a.relativeTo == null) {
                                    var1893 = a.y;
                                } else {
                                    var aRelativeTo81: Entity;
                                    aRelativeTo81 = a.relativeTo;
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var aRelativeTo82: Entity;
                                        aRelativeTo82 = a.relativeTo;
                                        var cy54: Int;
                                        cy54 = aRelativeTo82.cy;
                                        var cy55: Float;
                                        cy55 = aRelativeTo82.cy;
                                        var yr28: Float;
                                        yr28 = aRelativeTo82.yr;
                                        var var1907: Float;
                                        var1907 = cy55 + aRelativeTo82.yr;
                                        var aRelativeTo83: Entity;
                                        aRelativeTo83 = a.relativeTo;
                                        var1893 = var1907 * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var aRelativeTo84: Entity;
                                        aRelativeTo84 = a.relativeTo;
                                        var cy56: Int;
                                        cy56 = aRelativeTo84.cy;
                                        var cy57: Float;
                                        cy57 = aRelativeTo84.cy;
                                        var yr29: Float;
                                        yr29 = aRelativeTo84.yr;
                                        var var1921: Float;
                                        var1921 = cy57 + aRelativeTo84.yr;
                                        var hei15: Float;
                                        hei15 = aRelativeTo84.hei;
                                        var1893 = var1921 * 24.0 - aRelativeTo84.hei * 0.5 + a.y;
                                    }
                                }
                                var e1Cy13: Int;
                                e1Cy13 = e1.cy;
                                var e1Cy14: Float;
                                e1Cy14 = e1.cy;
                                var e1Yr7: Float;
                                e1Yr7 = e1.yr;
                                var var1935: Float;
                                var1935 = (e1Cy14 + e1.yr) * 24.0;
                                var e1Hei11: Float;
                                e1Hei11 = e1.hei;
                                var var1939: Float;
                                var1939 = var1935 - e1.hei * 0.5;
                                var aHeiPx8: Float;
                                aHeiPx8 = a.heiPx;
                                var var1943: Float;
                                var1943 = var1893 + a.heiPx * 0.5;
                                var e1Radius10: Float;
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
                var item9: tool.InventItem;
                item9 = this.item;
                var tier3: Int;
                tier3 = this.tier;
                for (g in e1.counter(item9, tier3, false)) {
                    var owner10: Entity;
                    owner10 = this.owner;
                    var var1960: Int;
                    if (e1 == null) {
                        var1960 = owner10.dir;
                    } else {
                        var cx30: Int;
                        cx30 = owner10.cx;
                        var cx31: Float;
                        cx31 = owner10.cx;
                        var xr16: Float;
                        xr16 = owner10.xr;
                        var var1964: Float;
                        var1964 = cx31 + owner10.xr;
                        var e1Cx15: Int;
                        e1Cx15 = e1.cx;
                        var e1Cx16: Float;
                        e1Cx16 = e1.cx;
                        var e1Xr8: Float;
                        e1Xr8 = e1.xr;
                        var1960 = ((e1Cx16 + e1.xr) * 24.0 < var1964 * 24.0 ? -1 : 1);
                    }
                    g.dx = var1960 * (0.4 + Math.random() * 0.19999999999999996);
                }
                var owner11: Entity;
                owner11 = this.owner;
                var owner2: en.Hero;
                owner2 = (cast this.owner : en.Hero);
                var item10: tool.InventItem;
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
                            var var2002: Float;
                            if (a.relativeTo == null) {
                                var2002 = a.x;
                            } else {
                                var aRelativeTo85: Entity;
                                aRelativeTo85 = a.relativeTo;
                                var cx32: Int;
                                cx32 = aRelativeTo85.cx;
                                var cx33: Float;
                                cx33 = aRelativeTo85.cx;
                                var xr17: Float;
                                xr17 = aRelativeTo85.xr;
                                var var2009: Float;
                                var2009 = (cx33 + aRelativeTo85.xr) * 24.0;
                                var aRelativeTo86: Entity;
                                aRelativeTo86 = a.relativeTo;
                                var2002 = var2009 + a.x * a.relativeTo.dir;
                            }
                            var e2Cx: Int;
                            e2Cx = e2.cx;
                            var e2Cx2: Float;
                            e2Cx2 = e2.cx;
                            var e2Xr: Float;
                            e2Xr = e2.xr;
                            var var2020: Float;
                            var2020 = (e2Cx2 + e2.xr) * 24.0;
                            var e2Radius: Float;
                            e2Radius = e2.radius;
                            var var2022: Float;
                            var2022 = var2020 - e2.radius;
                            var aWidPx21: Float;
                            aWidPx21 = a.widPx;
                            var var2065: Bool;
                            if (var2002 >= var2022 - a.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var var2034: Float;
                                if (a.relativeTo == null) {
                                    var2034 = a.x;
                                } else {
                                    var aRelativeTo87: Entity;
                                    aRelativeTo87 = a.relativeTo;
                                    var cx34: Int;
                                    cx34 = aRelativeTo87.cx;
                                    var cx35: Float;
                                    cx35 = aRelativeTo87.cx;
                                    var xr18: Float;
                                    xr18 = aRelativeTo87.xr;
                                    var var2041: Float;
                                    var2041 = (cx35 + aRelativeTo87.xr) * 24.0;
                                    var aRelativeTo88: Entity;
                                    aRelativeTo88 = a.relativeTo;
                                    var2034 = var2041 + a.x * a.relativeTo.dir;
                                }
                                var e2Cx3: Int;
                                e2Cx3 = e2.cx;
                                var e2Cx4: Float;
                                e2Cx4 = e2.cx;
                                var e2Xr2: Float;
                                e2Xr2 = e2.xr;
                                var var2052: Float;
                                var2052 = (e2Cx4 + e2.xr) * 24.0;
                                var e2Radius2: Float;
                                e2Radius2 = e2.radius;
                                var var2054: Float;
                                var2054 = var2052 + e2.radius;
                                var aWidPx22: Float;
                                aWidPx22 = a.widPx;
                                var2065 = var2034 < var2054 + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var2065 = false;
                            }
                            var var141: Bool;
                            if (var2065) {
                                var var2067: Float;
                                if (a.relativeTo == null) {
                                    var2067 = a.y;
                                } else {
                                    var aRelativeTo89: Entity;
                                    aRelativeTo89 = a.relativeTo;
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var aRelativeTo90: Entity;
                                        aRelativeTo90 = a.relativeTo;
                                        var cy58: Int;
                                        cy58 = aRelativeTo90.cy;
                                        var cy59: Float;
                                        cy59 = aRelativeTo90.cy;
                                        var yr30: Float;
                                        yr30 = aRelativeTo90.yr;
                                        var var2083: Float;
                                        var2083 = (cy59 + aRelativeTo90.yr) * 24.0;
                                        var aRelativeTo91: Entity;
                                        aRelativeTo91 = a.relativeTo;
                                        var2067 = var2083 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var aRelativeTo92: Entity;
                                        aRelativeTo92 = a.relativeTo;
                                        var cy60: Int;
                                        cy60 = aRelativeTo92.cy;
                                        var cy61: Float;
                                        cy61 = aRelativeTo92.cy;
                                        var yr31: Float;
                                        yr31 = aRelativeTo92.yr;
                                        var var2096: Float;
                                        var2096 = (cy61 + aRelativeTo92.yr) * 24.0;
                                        var hei16: Float;
                                        hei16 = aRelativeTo92.hei;
                                        var2067 = var2096 - aRelativeTo92.hei * 0.5 + a.y;
                                    }
                                }
                                var e2Cy: Int;
                                e2Cy = e2.cy;
                                var e2Cy2: Float;
                                e2Cy2 = e2.cy;
                                var e2Yr: Float;
                                e2Yr = e2.yr;
                                var var2107: Float;
                                var2107 = (e2Cy2 + e2.yr) * 24.0;
                                var e2Hei: Float;
                                e2Hei = e2.hei;
                                var var2111: Float;
                                var2111 = var2107 - e2.hei * 0.5;
                                var e2Hei2: Float;
                                e2Hei2 = e2.hei;
                                var var2115: Float;
                                var2115 = var2111 - e2.hei * 0.5;
                                var aWidPx23: Float;
                                aWidPx23 = a.widPx;
                                var141 = var2067 >= var2115 - a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var141 = false;
                            }
                            if (var141) {
                                var var2127: Float;
                                if (a.relativeTo == null) {
                                    var2127 = a.y;
                                } else {
                                    var aRelativeTo93: Entity;
                                    aRelativeTo93 = a.relativeTo;
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var aRelativeTo94: Entity;
                                        aRelativeTo94 = a.relativeTo;
                                        var cy62: Int;
                                        cy62 = aRelativeTo94.cy;
                                        var cy63: Float;
                                        cy63 = aRelativeTo94.cy;
                                        var yr32: Float;
                                        yr32 = aRelativeTo94.yr;
                                        var var2143: Float;
                                        var2143 = (cy63 + aRelativeTo94.yr) * 24.0;
                                        var aRelativeTo95: Entity;
                                        aRelativeTo95 = a.relativeTo;
                                        var2127 = var2143 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var aRelativeTo96: Entity;
                                        aRelativeTo96 = a.relativeTo;
                                        var cy64: Int;
                                        cy64 = aRelativeTo96.cy;
                                        var cy65: Float;
                                        cy65 = aRelativeTo96.cy;
                                        var yr33: Float;
                                        yr33 = aRelativeTo96.yr;
                                        var var2156: Float;
                                        var2156 = (cy65 + aRelativeTo96.yr) * 24.0;
                                        var hei17: Float;
                                        hei17 = aRelativeTo96.hei;
                                        var2127 = var2156 - aRelativeTo96.hei * 0.5 + a.y;
                                    }
                                }
                                var e2Cy3: Int;
                                e2Cy3 = e2.cy;
                                var e2Cy4: Float;
                                e2Cy4 = e2.cy;
                                var e2Yr2: Float;
                                e2Yr2 = e2.yr;
                                var var2167: Float;
                                var2167 = (e2Cy4 + e2.yr) * 24.0;
                                var e2Hei3: Float;
                                e2Hei3 = e2.hei;
                                var var2171: Float;
                                var2171 = var2167 - e2.hei * 0.5;
                                var e2Hei4: Float;
                                e2Hei4 = e2.hei;
                                var var2175: Float;
                                var2175 = var2171 + e2.hei * 0.5;
                                var aWidPx24: Float;
                                aWidPx24 = a.widPx;
                                var123 = var2127 < var2175 + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var123 = false;
                            }
                        } else {
                            var var2189: Float;
                            if (a.relativeTo == null) {
                                var2189 = a.x;
                            } else {
                                var aRelativeTo97: Entity;
                                aRelativeTo97 = a.relativeTo;
                                var cx36: Int;
                                cx36 = aRelativeTo97.cx;
                                var cx37: Float;
                                cx37 = aRelativeTo97.cx;
                                var xr19: Float;
                                xr19 = aRelativeTo97.xr;
                                var var2196: Float;
                                var2196 = (cx37 + aRelativeTo97.xr) * 24.0;
                                var aRelativeTo98: Entity;
                                aRelativeTo98 = a.relativeTo;
                                var2189 = var2196 + a.x * a.relativeTo.dir;
                            }
                            var e2Cx5: Int;
                            e2Cx5 = e2.cx;
                            var e2Cx6: Float;
                            e2Cx6 = e2.cx;
                            var e2Xr3: Float;
                            e2Xr3 = e2.xr;
                            var var2207: Float;
                            var2207 = (e2Cx6 + e2.xr) * 24.0;
                            var e2Radius3: Float;
                            e2Radius3 = e2.radius;
                            var var2209: Float;
                            var2209 = var2207 - e2.radius;
                            var aWidPx25: Float;
                            aWidPx25 = a.widPx;
                            var var2240: Bool;
                            if (var2189 >= var2209 - a.widPx * 0.5) {
                                var var2215: Float;
                                if (a.relativeTo == null) {
                                    var2215 = a.x;
                                } else {
                                    var aRelativeTo99: Entity;
                                    aRelativeTo99 = a.relativeTo;
                                    var cx38: Int;
                                    cx38 = aRelativeTo99.cx;
                                    var cx39: Float;
                                    cx39 = aRelativeTo99.cx;
                                    var xr20: Float;
                                    xr20 = aRelativeTo99.xr;
                                    var var2222: Float;
                                    var2222 = (cx39 + aRelativeTo99.xr) * 24.0;
                                    var aRelativeTo100: Entity;
                                    aRelativeTo100 = a.relativeTo;
                                    var2215 = var2222 + a.x * a.relativeTo.dir;
                                }
                                var e2Cx7: Int;
                                e2Cx7 = e2.cx;
                                var e2Cx8: Float;
                                e2Cx8 = e2.cx;
                                var e2Xr4: Float;
                                e2Xr4 = e2.xr;
                                var var2233: Float;
                                var2233 = (e2Cx8 + e2.xr) * 24.0;
                                var e2Radius4: Float;
                                e2Radius4 = e2.radius;
                                var var2235: Float;
                                var2235 = var2233 + e2.radius;
                                var aWidPx26: Float;
                                aWidPx26 = a.widPx;
                                var2240 = var2215 < var2235 + a.widPx * 0.5;
                            } else {
                                var2240 = false;
                            }
                            var var2295: Bool;
                            if (var2240) {
                                var var2242: Float;
                                if (a.relativeTo == null) {
                                    var2242 = a.y;
                                } else {
                                    var aRelativeTo101: Entity;
                                    aRelativeTo101 = a.relativeTo;
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var aRelativeTo102: Entity;
                                        aRelativeTo102 = a.relativeTo;
                                        var cy66: Int;
                                        cy66 = aRelativeTo102.cy;
                                        var cy67: Float;
                                        cy67 = aRelativeTo102.cy;
                                        var yr34: Float;
                                        yr34 = aRelativeTo102.yr;
                                        var var2258: Float;
                                        var2258 = (cy67 + aRelativeTo102.yr) * 24.0;
                                        var aRelativeTo103: Entity;
                                        aRelativeTo103 = a.relativeTo;
                                        var2242 = var2258 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var aRelativeTo104: Entity;
                                        aRelativeTo104 = a.relativeTo;
                                        var cy68: Int;
                                        cy68 = aRelativeTo104.cy;
                                        var cy69: Float;
                                        cy69 = aRelativeTo104.cy;
                                        var yr35: Float;
                                        yr35 = aRelativeTo104.yr;
                                        var var2271: Float;
                                        var2271 = (cy69 + aRelativeTo104.yr) * 24.0;
                                        var hei18: Float;
                                        hei18 = aRelativeTo104.hei;
                                        var2242 = var2271 - aRelativeTo104.hei * 0.5 + a.y;
                                    }
                                }
                                var e2Cy5: Int;
                                e2Cy5 = e2.cy;
                                var e2Cy6: Float;
                                e2Cy6 = e2.cy;
                                var e2Yr3: Float;
                                e2Yr3 = e2.yr;
                                var var2282: Float;
                                var2282 = (e2Cy6 + e2.yr) * 24.0;
                                var e2Hei5: Float;
                                e2Hei5 = e2.hei;
                                var var2286: Float;
                                var2286 = var2282 - e2.hei * 0.5;
                                var e2Hei6: Float;
                                e2Hei6 = e2.hei;
                                var var2290: Float;
                                var2290 = var2286 - e2.hei * 0.5;
                                var aHeiPx9: Float;
                                aHeiPx9 = a.heiPx;
                                var2295 = var2242 >= var2290 - a.heiPx * 0.5;
                            } else {
                                var2295 = false;
                            }
                            if (var2295) {
                                var var2297: Float;
                                if (a.relativeTo == null) {
                                    var2297 = a.y;
                                } else {
                                    var aRelativeTo105: Entity;
                                    aRelativeTo105 = a.relativeTo;
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var aRelativeTo106: Entity;
                                        aRelativeTo106 = a.relativeTo;
                                        var cy70: Int;
                                        cy70 = aRelativeTo106.cy;
                                        var cy71: Float;
                                        cy71 = aRelativeTo106.cy;
                                        var yr36: Float;
                                        yr36 = aRelativeTo106.yr;
                                        var var2313: Float;
                                        var2313 = (cy71 + aRelativeTo106.yr) * 24.0;
                                        var aRelativeTo107: Entity;
                                        aRelativeTo107 = a.relativeTo;
                                        var2297 = var2313 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var aRelativeTo108: Entity;
                                        aRelativeTo108 = a.relativeTo;
                                        var cy72: Int;
                                        cy72 = aRelativeTo108.cy;
                                        var cy73: Float;
                                        cy73 = aRelativeTo108.cy;
                                        var yr37: Float;
                                        yr37 = aRelativeTo108.yr;
                                        var var2326: Float;
                                        var2326 = (cy73 + aRelativeTo108.yr) * 24.0;
                                        var hei19: Float;
                                        hei19 = aRelativeTo108.hei;
                                        var2297 = var2326 - aRelativeTo108.hei * 0.5 + a.y;
                                    }
                                }
                                var e2Cy7: Int;
                                e2Cy7 = e2.cy;
                                var e2Cy8: Float;
                                e2Cy8 = e2.cy;
                                var e2Yr4: Float;
                                e2Yr4 = e2.yr;
                                var var2337: Float;
                                var2337 = (e2Cy8 + e2.yr) * 24.0;
                                var e2Hei7: Float;
                                e2Hei7 = e2.hei;
                                var var2341: Float;
                                var2341 = var2337 - e2.hei * 0.5;
                                var e2Hei8: Float;
                                e2Hei8 = e2.hei;
                                var var2345: Float;
                                var2345 = var2341 + e2.hei * 0.5;
                                var aHeiPx10: Float;
                                aHeiPx10 = a.heiPx;
                                var123 = var2297 < var2345 + a.heiPx * 0.5;
                            } else {
                                var123 = false;
                            }
                        }
                    } else {
                        if (a.isCircle) {
                            var var2355: Float;
                            if (a.relativeTo == null) {
                                var2355 = a.x;
                            } else {
                                var aRelativeTo109: Entity;
                                aRelativeTo109 = a.relativeTo;
                                var cx40: Int;
                                cx40 = aRelativeTo109.cx;
                                var cx41: Float;
                                cx41 = aRelativeTo109.cx;
                                var xr21: Float;
                                xr21 = aRelativeTo109.xr;
                                var var2360: Float;
                                var2360 = cx41 + aRelativeTo109.xr;
                                var aRelativeTo110: Entity;
                                aRelativeTo110 = a.relativeTo;
                                var2355 = var2360 * 24.0 + a.x * a.relativeTo.dir;
                            }
                            var var2371: Float;
                            if (a.relativeTo == null) {
                                var2371 = a.y;
                            } else {
                                var aRelativeTo111: Entity;
                                aRelativeTo111 = a.relativeTo;
                                if (a.relativeTo.affects[0].length > 0) {
                                    var aRelativeTo112: Entity;
                                    aRelativeTo112 = a.relativeTo;
                                    var cy74: Int;
                                    cy74 = aRelativeTo112.cy;
                                    var cy75: Float;
                                    cy75 = aRelativeTo112.cy;
                                    var yr38: Float;
                                    yr38 = aRelativeTo112.yr;
                                    var var2385: Float;
                                    var2385 = cy75 + aRelativeTo112.yr;
                                    var aRelativeTo113: Entity;
                                    aRelativeTo113 = a.relativeTo;
                                    var2371 = var2385 * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                } else {
                                    var aRelativeTo114: Entity;
                                    aRelativeTo114 = a.relativeTo;
                                    var cy76: Int;
                                    cy76 = aRelativeTo114.cy;
                                    var cy77: Float;
                                    cy77 = aRelativeTo114.cy;
                                    var yr39: Float;
                                    yr39 = aRelativeTo114.yr;
                                    var var2399: Float;
                                    var2399 = cy77 + aRelativeTo114.yr;
                                    var hei20: Float;
                                    hei20 = aRelativeTo114.hei;
                                    var2371 = var2399 * 24.0 - aRelativeTo114.hei * 0.5 + a.y;
                                }
                            }
                            var e2Cx9: Int;
                            e2Cx9 = e2.cx;
                            var e2Cx10: Float;
                            e2Cx10 = e2.cx;
                            var e2Xr5: Float;
                            e2Xr5 = e2.xr;
                            var var2413: Float;
                            var2413 = (e2Cx10 + e2.xr) * 24.0;
                            var e2Cy9: Int;
                            e2Cy9 = e2.cy;
                            var e2Cy10: Float;
                            e2Cy10 = e2.cy;
                            var e2Yr5: Float;
                            e2Yr5 = e2.yr;
                            var var2419: Float;
                            var2419 = (e2Cy10 + e2.yr) * 24.0;
                            var e2Hei9: Float;
                            e2Hei9 = e2.hei;
                            var var2423: Float;
                            var2423 = var2419 - e2.hei * 0.5;
                            var aWidPx27: Float;
                            aWidPx27 = a.widPx;
                            var var2437: Float;
                            var2437 = a.widPx / 24.0 * 24.0 * 0.5;
                            var e2Radius5: Float;
                            e2Radius5 = e2.radius;
                            var var2439: Float;
                            var2439 = var2437 + e2.radius;
                            var aWidPx28: Float;
                            aWidPx28 = a.widPx;
                            var var2442: Float;
                            var2442 = a.widPx / 24.0;
                            var e2Radius6: Float;
                            e2Radius6 = e2.radius;
                            var123 = (var2355 - var2413) * (var2355 - var2413) + (var2371 - var2423) * (var2371 - var2423) <= var2439 * (var2442 * 24.0 * 0.5 + e2.radius);
                        } else {
                            var var2453: Float;
                            if (a.relativeTo == null) {
                                var2453 = a.x;
                            } else {
                                var aRelativeTo115: Entity;
                                aRelativeTo115 = a.relativeTo;
                                var cx42: Int;
                                cx42 = aRelativeTo115.cx;
                                var cx43: Float;
                                cx43 = aRelativeTo115.cx;
                                var xr22: Float;
                                xr22 = aRelativeTo115.xr;
                                var var2458: Float;
                                var2458 = cx43 + aRelativeTo115.xr;
                                var aRelativeTo116: Entity;
                                aRelativeTo116 = a.relativeTo;
                                var2453 = var2458 * 24.0 + a.x * a.relativeTo.dir;
                            }
                            var e2Cx11: Int;
                            e2Cx11 = e2.cx;
                            var e2Cx12: Float;
                            e2Cx12 = e2.cx;
                            var e2Xr6: Float;
                            e2Xr6 = e2.xr;
                            var var2472: Float;
                            var2472 = (e2Cx12 + e2.xr) * 24.0;
                            var aWidPx29: Float;
                            aWidPx29 = a.widPx;
                            var var2476: Float;
                            var2476 = var2453 - a.widPx * 0.5;
                            var e2Radius7: Float;
                            e2Radius7 = e2.radius;
                            var var2511: Bool;
                            if (var2472 >= var2476 - e2.radius * 0.75) {
                                var var2483: Float;
                                if (a.relativeTo == null) {
                                    var2483 = a.x;
                                } else {
                                    var aRelativeTo117: Entity;
                                    aRelativeTo117 = a.relativeTo;
                                    var cx44: Int;
                                    cx44 = aRelativeTo117.cx;
                                    var cx45: Float;
                                    cx45 = aRelativeTo117.cx;
                                    var xr23: Float;
                                    xr23 = aRelativeTo117.xr;
                                    var var2488: Float;
                                    var2488 = cx45 + aRelativeTo117.xr;
                                    var aRelativeTo118: Entity;
                                    aRelativeTo118 = a.relativeTo;
                                    var2483 = var2488 * 24.0 + a.x * a.relativeTo.dir;
                                }
                                var e2Cx13: Int;
                                e2Cx13 = e2.cx;
                                var e2Cx14: Float;
                                e2Cx14 = e2.cx;
                                var e2Xr7: Float;
                                e2Xr7 = e2.xr;
                                var var2500: Float;
                                var2500 = e2Cx14 + e2.xr;
                                var aWidPx30: Float;
                                aWidPx30 = a.widPx;
                                var var2506: Float;
                                var2506 = var2483 + a.widPx * 0.5;
                                var e2Radius8: Float;
                                e2Radius8 = e2.radius;
                                var2511 = var2500 * 24.0 < var2506 + e2.radius * 0.75;
                            } else {
                                var2511 = false;
                            }
                            var var2569: Bool;
                            if (var2511) {
                                var var2514: Float;
                                if (a.relativeTo == null) {
                                    var2514 = a.y;
                                } else {
                                    var aRelativeTo119: Entity;
                                    aRelativeTo119 = a.relativeTo;
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var aRelativeTo120: Entity;
                                        aRelativeTo120 = a.relativeTo;
                                        var cy78: Int;
                                        cy78 = aRelativeTo120.cy;
                                        var cy79: Float;
                                        cy79 = aRelativeTo120.cy;
                                        var yr40: Float;
                                        yr40 = aRelativeTo120.yr;
                                        var var2528: Float;
                                        var2528 = cy79 + aRelativeTo120.yr;
                                        var aRelativeTo121: Entity;
                                        aRelativeTo121 = a.relativeTo;
                                        var2514 = var2528 * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var aRelativeTo122: Entity;
                                        aRelativeTo122 = a.relativeTo;
                                        var cy80: Int;
                                        cy80 = aRelativeTo122.cy;
                                        var cy81: Float;
                                        cy81 = aRelativeTo122.cy;
                                        var yr41: Float;
                                        yr41 = aRelativeTo122.yr;
                                        var var2542: Float;
                                        var2542 = cy81 + aRelativeTo122.yr;
                                        var hei21: Float;
                                        hei21 = aRelativeTo122.hei;
                                        var2514 = var2542 * 24.0 - aRelativeTo122.hei * 0.5 + a.y;
                                    }
                                }
                                var e2Cy11: Int;
                                e2Cy11 = e2.cy;
                                var e2Cy12: Float;
                                e2Cy12 = e2.cy;
                                var e2Yr6: Float;
                                e2Yr6 = e2.yr;
                                var var2556: Float;
                                var2556 = (e2Cy12 + e2.yr) * 24.0;
                                var e2Hei10: Float;
                                e2Hei10 = e2.hei;
                                var var2560: Float;
                                var2560 = var2556 - e2.hei * 0.5;
                                var aHeiPx11: Float;
                                aHeiPx11 = a.heiPx;
                                var var2564: Float;
                                var2564 = var2514 - a.heiPx * 0.5;
                                var e2Radius9: Float;
                                e2Radius9 = e2.radius;
                                var2569 = var2560 >= var2564 - e2.radius * 0.75;
                            } else {
                                var2569 = false;
                            }
                            if (var2569) {
                                var var2572: Float;
                                if (a.relativeTo == null) {
                                    var2572 = a.y;
                                } else {
                                    var aRelativeTo123: Entity;
                                    aRelativeTo123 = a.relativeTo;
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var aRelativeTo124: Entity;
                                        aRelativeTo124 = a.relativeTo;
                                        var cy82: Int;
                                        cy82 = aRelativeTo124.cy;
                                        var cy83: Float;
                                        cy83 = aRelativeTo124.cy;
                                        var yr42: Float;
                                        yr42 = aRelativeTo124.yr;
                                        var var2586: Float;
                                        var2586 = cy83 + aRelativeTo124.yr;
                                        var aRelativeTo125: Entity;
                                        aRelativeTo125 = a.relativeTo;
                                        var2572 = var2586 * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var aRelativeTo126: Entity;
                                        aRelativeTo126 = a.relativeTo;
                                        var cy84: Int;
                                        cy84 = aRelativeTo126.cy;
                                        var cy85: Float;
                                        cy85 = aRelativeTo126.cy;
                                        var yr43: Float;
                                        yr43 = aRelativeTo126.yr;
                                        var var2600: Float;
                                        var2600 = cy85 + aRelativeTo126.yr;
                                        var hei22: Float;
                                        hei22 = aRelativeTo126.hei;
                                        var2572 = var2600 * 24.0 - aRelativeTo126.hei * 0.5 + a.y;
                                    }
                                }
                                var e2Cy13: Int;
                                e2Cy13 = e2.cy;
                                var e2Cy14: Float;
                                e2Cy14 = e2.cy;
                                var e2Yr7: Float;
                                e2Yr7 = e2.yr;
                                var var2614: Float;
                                var2614 = (e2Cy14 + e2.yr) * 24.0;
                                var e2Hei11: Float;
                                e2Hei11 = e2.hei;
                                var var2618: Float;
                                var2618 = var2614 - e2.hei * 0.5;
                                var aHeiPx12: Float;
                                aHeiPx12 = a.heiPx;
                                var var2622: Float;
                                var2622 = var2572 + a.heiPx * 0.5;
                                var e2Radius10: Float;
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
                var owner12: Entity;
                owner12 = this.owner;
                if (e2 == null) {
                    ang = 0.0;
                } else {
                    var e2Cy15: Int;
                    e2Cy15 = e2.cy;
                    var e2Cy16: Float;
                    e2Cy16 = e2.cy;
                    var e2Yr8: Float;
                    e2Yr8 = e2.yr;
                    var var2639: Float;
                    var2639 = (e2Cy16 + e2.yr) * 24.0;
                    var e2Hei12: Float;
                    e2Hei12 = e2.hei;
                    var var2643: Float;
                    var2643 = var2639 - e2.hei * 0.5;
                    var cy86: Int;
                    cy86 = owner12.cy;
                    var cy87: Float;
                    cy87 = owner12.cy;
                    var yr44: Float;
                    yr44 = owner12.yr;
                    var var2647: Float;
                    var2647 = cy87 + owner12.yr;
                    var hei23: Float;
                    hei23 = owner12.hei;
                    var var2654: Float;
                    var2654 = var2643 - (var2647 * 24.0 - owner12.hei * 0.5);
                    var e2Cx15: Int;
                    e2Cx15 = e2.cx;
                    var e2Cx16: Float;
                    e2Cx16 = e2.cx;
                    var e2Xr8: Float;
                    e2Xr8 = e2.xr;
                    var var2658: Float;
                    var2658 = e2Cx16 + e2.xr;
                    var cx46: Int;
                    cx46 = owner12.cx;
                    var cx47: Float;
                    cx47 = owner12.cx;
                    var xr24: Float;
                    xr24 = owner12.xr;
                    ang = Math.atan2(var2654, var2658 * 24.0 - (cx47 + owner12.xr) * 24.0);
                }
                var owner13: Entity;
                owner13 = this.owner;
                var var2670: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
                if (this.item == null) {
                    var2670 = null;
                } else {
                    var item11: tool.InventItem;
                    item11 = this.item;
                    if (item11._itemData == null) {
                        var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataItem7 = Data.item;
                        var kind8: tool.InventItemKind;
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
                        var byId4: haxe.ds.StringMap<Dynamic>;
                        byId4 = dataItem7.byId;
                        item11._itemData = dataItem7.byId.get(var12);
                    }
                    var2670 = item11._itemData;
                }
                var props4: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
                props4 = var2670.props;
                var propsPower3: Dynamic;
                propsPower3 = var2670.props.power3;
                var tier4: Int;
                tier4 = this.tier;
                var atk: tool.atk.AttackData;
                atk = tool.atk.AttackUtils.createFromHero(owner13, propsPower3, this.tier);
                var owner14: Entity;
                owner14 = this.owner;
                b = new en.bu.CounteredBullet(this.owner, e2, atk, ang, 1.0, 4361932);
                b.init();
                var bPierceCount: Int;
                bPierceCount = b.pierceCount;
                var var2701: Int;
                var2701 = b.pierceCount + 1;
                b.pierceCount = var2701;
                e2.destroy();
                var owner15: Entity;
                owner15 = this.owner;
                var owner16: en.Hero;
                owner16 = (cast this.owner : en.Hero);
                var item12: tool.InventItem;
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
                var item13: tool.InventItem;
                item13 = this.item;
                var parryStreak: Int;
                parryStreak = 0;
                var affixesLength: Int;
                affixesLength = item13.affixes.length;
                for (var2726 in 0...affixesLength) {
                    var affixes2: Array<Dynamic>;
                    affixes2 = item13.affixes;
                    if (item13.affixes[var2726] == "GenericCounter") {
                        parryStreak++;
                    }
                }
                var propsDuration: Null<Float>;
                propsDuration = (cast Data.affix.byId.get("ParryStreak") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.duration;
                var secPerStreak: Float;
                if (propsDuration == null) {
                    secPerStreak = 0.0;
                } else {
                    var typeof2: Type.ValueType;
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
                                    var var13: String;
                                    if (propsDuration == null) {
                                        var13 = null;
                                    } else {
                                        var13 = Std.string(propsDuration);
                                    }
                                    secPerStreak = cast(Std.parseInt("0x" + var13.substr(1, 999)), Int);
                                }
                            } else {
                                var var156: Array<Float>;
                                var156 = cast cast propsDuration;
                                if (var156.length == 1) {
                                    if (!false && !Cdb.NO_RANDOM) {
                                        var var2757: Float;
                                        var2757 = var156[0];
                                        var var2766: Float;
                                        if (null == null) {
                                            var2766 = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            var var2771: Float;
                                            var2771 = (null.seed * 16807.0) % 2147483647.0;
                                            null.seed = var2771;
                                            var2766 = 0.9 + ((Std.int(var2771) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var var2784: Float;
                                        var2784 = var2757 * var2766;
                                        var var2797: Float;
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
                                            var var2815: Float;
                                            var2815 = var156[0];
                                            secPerStreak = var2815 + Math.random() * (var156[1] - var2815);
                                        } else {
                                            var var2831: Float;
                                            var2831 = var156[0];
                                            var var2839: Float;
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
        var var21;
        var item4: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var26: String;
        super.fixedUpdate();
        var cd2: tool.Cooldown = this.cd;
        var var32: Float = 0.06 * this.cd.baseFps;
        var var9: Bool;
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
                        var cdInst: tool.Cooldown.CdInst;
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
        super.postUpdate();
        var cd2: tool.Cooldown = this.cd;
        var var107: Float = 0.03 * this.cd.baseFps;
        var var9: Bool;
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
                        var cdInst: tool.Cooldown.CdInst;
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
            var var50: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
            if (this.item == null) {
                var50 = null;
            } else {
                var item3: tool.InventItem;
                item3 = this.item;
                if (item3._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem = Data.item;
                    var kind2: tool.InventItemKind;
                    kind2 = item3.kind;
                    var var55: String;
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
            var t: tool.FxTileCache.FxTile;
            p.scaleX = rx * 2.0 / p.t.width + rnd(0.0, 0.02, true);
            p.scaleY = ry * 2.0 / p.t.height + rnd(0.0, 0.02, true);
            p.set_lifeS(0.1);
            p.onUpdate = _update;
            var n: Int = irnd(15, 20);
            var time: Float = fx.ftime * 0.06;
            for (i in 0...n) {
                var a: Float;
                a = -1.57 - 3.14 * i / (n - 1) + rnd(0.0, 0.07, true);
                if (irnd(0, 4) == 0) {
                    t = _assetsTiles._fxHollowFace[Std.random(_assetsTiles._fxHollowFace.length)];
                } else {
                    t = _assetsTiles._fxFace[Std.random(_assetsTiles._fxFace.length)];
                }
                p = fx.allocMid(t, x + cos(a) * rx * 0.9 * sin(1.57 + time), y + sin(a) * ry * 0.9, (null : { var __alloc: Int; }));
                var var299: Int;
                var299 = cast(color, Int);
                var var303: Float;
                var303 = 16777215 >>> 16;
                var var306: Float;
                var306 = var299 >>> 16;
                var var309: Float;
                var309 = var303 + (var306 - var303) * 1.0;
                p.r = Std.int((var303 + (var306 - var303) * 1.0 > 0.0 ? var309 + 0.5 : (var309 < 0.0 ? var309 - 0.5 : 0.0))) / 255.0;
                var var324: Float;
                var324 = 16777215 >>> 8 & 255;
                var var329: Float;
                var329 = var299 >>> 8 & 255;
                var var332: Float;
                var332 = var324 + (var329 - var324) * 1.0;
                p.g = Std.int((var324 + (var329 - var324) * 1.0 > 0.0 ? var332 + 0.5 : (var332 < 0.0 ? var332 - 0.5 : 0.0))) / 255.0;
                var var345: Float;
                var345 = 16777215 & 255;
                var var105: Float;
                var105 = var299 & 255;
                var var350: Float;
                var350 = var345 + (var105 - var345) * 1.0;
                p.b = Std.int((var345 + (var105 - var345) * 1.0 > 0.0 ? var350 + 0.5 : (var350 < 0.0 ? var350 - 0.5 : 0.0))) / 255.0;
                p.setFadeS(rnd(0.3, 0.4) * (0.1 + 0.9 * sin(3.14 * i / (n - 1))), rnd(0.1, 0.3), rnd(0.2, 0.5));
                var pMaxAlpha: Float;
                pMaxAlpha = p.maxAlpha;
                var var390: Float;
                var390 = p.maxAlpha * (0.7 + 0.3 * sin(time));
                if (var390 < p.a) {
                    p.a = var390;
                }
                p.maxAlpha = var390;
                p.rotation = rnd(0.0, 6.28);
                var var399: Float;
                var399 = rnd(0.6, 0.8);
                var var404: Float;
                var404 = 0.7 + 0.3 * sin(time);
                p.scaleX = p.scaleY = var399 * var404;
                p.set_lifeS(rnd(0.1, 0.2));
                p.onUpdate = _update;
            }
        }
    }

    public function applyOwnerAttackResult(a: tool.atk.AttackData): Void {
        if (a.hitResult != HitResult.Block) {
            return;
        }
        var get2: tool.Cooldown.CdInst = this.cd.fastCheck.get(241172480);
        var var10: Float;
        if (get2 == null) {
            var10 = 0.0;
        } else {
            var10 = get2.frames;
        }
        var var49: Float = var10 / this.cd.baseFps;
        var var13: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var var19: String;
        if (this.item == null) {
            var13 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind2: tool.InventItemKind;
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
                var aSource4: Entity;
                aSource4 = a.source;
                var var28: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
                if (this.item == null) {
                    var28 = null;
                } else {
                    var item4: tool.InventItem;
                    item4 = this.item;
                    if (item4._itemData == null) {
                        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataItem2 = Data.item;
                        var kind3: tool.InventItemKind;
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
        var var156: Int;
        if (aSource == null) {
            var156 = owner2.dir;
        } else {
            var156 = ((aSource.cx + aSource.xr) * 24.0 < (owner2.cx + owner2.xr) * 24.0 ? -1 : 1);
        }
        fx2.hitLines(var143 * 24.0, var155, var156, 16777215, null);
        this.owner.recoil(a.dirSourceToTarget() * 7);
        if (a.carrier != null) {
            var var177: Entity;
            if (a.carrier != null) {
                var177 = a.carrier;
            } else {
                var177 = a.source;
            }
            var is2: Bool = Std.is(var177, en.Bullet);
            if (is2) {
                var owner3: en.Hero;
                owner3 = (cast this.owner : en.Hero);
                var item5: tool.InventItem;
                item5 = this.item;
                var var182: Entity;
                if (a.carrier != null) {
                    var182 = a.carrier;
                } else {
                    var182 = a.source;
                }
                pow.BubbleShieldPower.createCounterBullet(owner3, item5, a, (cast var182 : en.Bullet));
            }
        }
        var var195: Bool;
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
        var var205: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        if (this.item == null) {
            var205 = null;
        } else {
            var item6: tool.InventItem = this.item;
            if (item6._itemData == null) {
                var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem3 = Data.item;
                var kind4: tool.InventItemKind;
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
            var var47: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
            if (this.item == null) {
                var47 = null;
            } else {
                var item8: tool.InventItem;
                item8 = this.item;
                if (item8._itemData == null) {
                    var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem4 = Data.item;
                    var kind5: tool.InventItemKind;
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
        var var8;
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
