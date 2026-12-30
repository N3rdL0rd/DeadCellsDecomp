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
        var rtRand:libs.Rand = null;
        var var39: Float;
        if (var4.length == 1) {
            if (Cdb.NO_RANDOM) {
                var39 = var4[0];
            } else {
                var var42: Float;
                var42 = var4[0];
                var var14: Float;
                if (rtRand == null) {
                    var14 = 0.9 + Math.random() * 0.20000000000000007;
                } else {
                    var var52: Float;
                    var52 = (rtRand.seed * 16807.0) % 2147483647.0;
                    rtRand.seed = var52;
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
            if (rtRand == null) {
                var var80: Float;
                var80 = var4[0];
                var rtUpper = var4[1];
                var39 = var80 + Math.random() * (rtUpper - var80);
            } else {
                var var96: Float;
                var96 = var4[0];
                var var104: Float;
                var104 = (rtRand.seed * 16807.0) % 2147483647.0;
                rtRand.seed = var104;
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
                dir = ((cBullet.cx + cBullet.xr) * 24.0 > (source.cx + source.xr) * 24.0 ? 1 : -1);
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
        var var6: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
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
            var6 = (cast item3._itemData);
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
        var rnd: ((Float, Float, ?Bool) -> Float) = Lib.rnd;
        var randRange: ((Float, Float, (Void -> Float)) -> Float) = MLib.frandRange;
        var rand: ((Null<Int>, (Void -> Float)) -> Int) = MLib.rand;
        var rad: ((Float) -> Float) = MLib.toRad;
        var pow: ((Float, Float) -> Float) = Math.pow;
        var mod: ((Float, Float) -> Float) = MLib.sMod;
        var min: ((Float, Float) -> Float) = MLib.fmin;
        var max: ((Float, Float) -> Float) = MLib.fmax;
        var lerpColor: ((Int, Int, Float) -> Int) = Color.interpolateInt;
        var lerp: ((Float, Float, Float) -> Float) = MLib.lerp;
        var isNaN: ((Float) -> Bool) = Math.isNaN;
        var isEven: ((Int) -> Bool) = MLib.isEven;
        var irnd: ((Int, Int, ?Bool) -> Int) = Lib.irnd;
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
        var var134: Float = (owner3.cx + owner3.xr) * 24.0;
        var owner2: Entity = this.owner;
        var var144: Float = (owner2.cy + owner2.yr) * 24.0 - owner2.hei * 0.5;
        var rx: Float = this.owner.radius;
        var ry: Float = this.owner.hei;
        var var55: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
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
            var55 = (cast item4._itemData);
        }
        var color: Null<Int> = var55.props.color;
        var assetsFxTile: tool.FxTileCache = Assets.fxTile;
        var _updateSrc: ((HParticle) -> Void) = this._killParticlesOnEndUpdate;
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
        var x: Float = var134;
        var y: Float = var144;
        var _assetsTiles: tool.FxTileCache = assetsFxTile;
        var _update: ((HParticle) -> Void) = _updateSrc;
        rx *= 6.1;
        ry *= 2.0;
        var n: Int = 130;
        var c: Int = 54783;
        for (i1 in 0...n) {
            var a: Float;
            a = 6.28 * i1 / n + rnd(0.0, 0.2, true);
            var t: tool.FxTileCache.FxTile = (irnd(0, 4) == 0 ? _assetsTiles._fxHollowFace[Std.random(_assetsTiles._fxHollowFace.length)] : _assetsTiles._fxFace[Std.random(_assetsTiles._fxFace.length)]);
            var p: HParticle;
            p = fx.allocTop(t, x + cos(a) * rx, y + sin(a) * ry, (null : { var __alloc: Int; }));
            var one: Float = 1.0;
            var var203: Float;
            var203 = ((16777215 : UInt) >>> 16);
            var var207: Float;
            var207 = (((c >>> 16 : UInt)) - var203) * one;
            var var208: Float;
            var208 = var203 + var207;
            p.r = Std.int((var208 > 0.0 ? var208 + 0.5 : (var208 < 0.0 ? var208 - 0.5 : 0.0))) / 255.0;
            var var222: Float;
            var222 = (((16777215 : UInt) >>> 8) & 255);
            var var229: Float;
            var229 = var222 + (((c >>> 8 & 255 : UInt)) - var222) * one;
            p.g = Std.int((var229 > 0.0 ? var229 + 0.5 : (var229 < 0.0 ? var229 - 0.5 : 0.0))) / 255.0;
            var var241: Float;
            var241 = ((16777215 : UInt) & 255);
            var var245: Float;
            var245 = (((c & 255 : UInt)) - var241) * one;
            var var246: Float;
            var246 = var241 + var245;
            p.b = Std.int((var246 > 0.0 ? var246 + 0.5 : (var246 < 0.0 ? var246 - 0.5 : 0.0))) / 255.0;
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
        var var292: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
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
            var292 = (cast item5._itemData);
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
        var var6: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        if (this.item == null) {
            var6 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind2: tool.InventItemKind = item3.kind;
                var var12: String;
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
            var6 = (cast item3._itemData);
        }
        owner4.setAffectS(28, cast(var6.commonProps.deployTimer, Float));
        var wrap: ((Float, Float, Float) -> Float) = MLib.fwrap;
        var sqrt: ((Float) -> Float) = Math.sqrt;
        var sin: ((Float) -> Float) = Math.sin;
        var signMod: ((Float, Float) -> Float) = MLib.hMod;
        var sign: ((Float) -> Int) = MLib.sign;
        var round: ((Float) -> Int) = MLib.round;
        var rnd: ((Float, Float, ?Bool) -> Float) = Lib.rnd;
        var randRange: ((Float, Float, (Void -> Float)) -> Float) = MLib.frandRange;
        var rand: ((Null<Int>, (Void -> Float)) -> Int) = MLib.rand;
        var rad: ((Float) -> Float) = MLib.toRad;
        var rpPower = Math.pow;
        var mod: ((Float, Float) -> Float) = MLib.sMod;
        var min: ((Float, Float) -> Float) = MLib.fmin;
        var max: ((Float, Float) -> Float) = MLib.fmax;
        var lerpColor: ((Int, Int, Float) -> Int) = Color.interpolateInt;
        var lerp: ((Float, Float, Float) -> Float) = MLib.lerp;
        var isNaN: ((Float) -> Bool) = Math.isNaN;
        var isEven: ((Int) -> Bool) = MLib.isEven;
        var irnd: ((Int, Int, ?Bool) -> Int) = Lib.irnd;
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
        var var192: Float = (owner5.cx + owner5.xr) * 24.0;
        var owner3: Entity = this.owner;
        var var202: Float = (owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5;
        var var56: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        if (this.item == null) {
            var56 = null;
        } else {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind3: tool.InventItemKind = item4.kind;
                var var12: String;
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
            var56 = (cast item4._itemData);
        }
        var rx: Float = cast(var56.props.range, Float) * 24.0;
        var ry: Float = this.owner.hei;
        var var58: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        if (this.item == null) {
            var58 = null;
        } else {
            var item5: tool.InventItem = this.item;
            if (item5._itemData == null) {
                var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind4: tool.InventItemKind = item5.kind;
                var var12: String;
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
            var58 = (cast item5._itemData);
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
        var x: Float = var192;
        var y: Float = var202;
        var _assetsTiles: tool.FxTileCache = assetsFxTile;
        var grid = 24;
        var r: Float = rx * 0.75;
        var p: HParticle = fx2.allocDisk(var192, var202, r, 16539907, null);
        p.a = 0.5;
        p.set_lifeS(0.15);
        p = fx2.allocRadius(var192, var202, r * 0.5, 16452356, null);
        p.a = 0.5;
        p.ds = 0.7;
        p.dsFrict = 0.4;
        p.set_lifeS(0.1);
        var n: Int = 50;
        var c0: Int = 16641137;
        var c1: Int = 16593922;
        for (i in 0...n) {
            var a1 = 6.28 * i / n + rnd(0.0, 0.3, true);
            var r1 = r + rnd(0.0, 5.0, true);
            p = fx.allocTop(_assetsTiles._fxDotWhite[Std.random(_assetsTiles._fxDotWhite.length)], x + cos(a1) * r1, y + sin(a1) * r1, (null : { var __alloc: Int; }));
            var var286: Int = irnd(0, 2);
            var var288: Int = (var286 == 0 ? c0 : c1);
            var weight: Float = 1.0;
            var var292: Float = (((16777215 : UInt) >>> 16) : UInt);
            var var99: Float = ((var288 >>> 16) : UInt);
            var var297: Float = var292 + (var99 - var292) * weight;
            p.r = Std.int((var297 > 0.0 ? var297 + 0.5 : (var297 < 0.0 ? var297 - 0.5 : 0.0))) / 255.0;
            var var311: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
            var var104: Float = ((var288 >>> 8 & 255) : UInt);
            var var318: Float = var311 + (var104 - var311) * weight;
            p.g = Std.int((var318 > 0.0 ? var318 + 0.5 : (var318 < 0.0 ? var318 - 0.5 : 0.0))) / 255.0;
            var var330: Float = (((16777215 : UInt) & 255) : UInt);
            var var106: Float = ((var288 & 255) : UInt);
            var var335: Float = var330 + (var106 - var330) * weight;
            p.b = Std.int((var335 > 0.0 ? var335 + 0.5 : (var335 < 0.0 ? var335 - 0.5 : 0.0))) / 255.0;
            p.alphaFlicker = 0.5;
            p.set_lifeS(rnd(1.5, 3.0));
        }
        var n1: Int = 10;
        var nr: Int = 8;
        var c01: Int = 14334064;
        var c11 = 16642988;
        for (rIdx in 0...nr) {
            var base: Float = rnd(0.0, 6.28);
            var rFactor: Float = sin(1.57 * rIdx / (nr - 1));
            for (i in 0...n1) {
                var a1 = base + 6.28 * i / n1 + rnd(0.0, 0.1, true);
                var r1 = r - 45.0 + rFactor * 45.0 + rnd(0.0, 5.0, true);
                p = fx.allocTop(irnd(0, 4) == 0 ? _assetsTiles._fxHollowFace[Std.random(_assetsTiles._fxHollowFace.length)] : _assetsTiles._fxFace[Std.random(_assetsTiles._fxFace.length)], x + cos(a1) * r1, y + sin(a1) * r1, (null : { var __alloc: Int; }));
                var var411: Int = irnd(0, 2);
                var var413: Int = (var411 == 0 ? c01 : c11);
                var weight: Float = 1.0;
                var var417: Float = (((16777215 : UInt) >>> 16) : UInt);
                var var420: Float = ((var413 >>> 16) : UInt);
                var var423: Float = var417 + (var420 - var417) * weight;
                p.r = Std.int((var423 > 0.0 ? var423 + 0.5 : (var423 < 0.0 ? var423 - 0.5 : 0.0))) / 255.0;
                var var438: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
                var var443: Float = ((var413 >>> 8 & 255) : UInt);
                var var446: Float = var438 + (var443 - var438) * weight;
                p.g = Std.int((var446 > 0.0 ? var446 + 0.5 : (var446 < 0.0 ? var446 - 0.5 : 0.0))) / 255.0;
                var var459: Float = (((16777215 : UInt) & 255) : UInt);
                var var117: Float = ((var413 & 255) : UInt);
                var var464: Float = var459 + (var117 - var459) * weight;
                p.b = Std.int((var464 > 0.0 ? var464 + 0.5 : (var464 < 0.0 ? var464 - 0.5 : 0.0))) / 255.0;
                p.setFadeS(rnd(0.4, 1.0) * (0.8 - 0.6 * rFactor), rnd(0.0, 0.3), rnd(0.25, 0.5));
                var var493: Float = rnd(0.25, 0.7, true);
                p.scaleX = var493;
                var var497: Float = rnd(0.25, 0.7, true);
                p.scaleY = var497;
                var var501: Float = rnd(0.96, 0.99);
                p.scaleMul = var501;
                p.rotation = a1 + 1.57 + rnd(0.0, 0.3, true);
                var var512: Float = rnd(3.0, 6.0);
                var pY: Float = p.y;
                var var514: Float = y - pY;
                var pX: Float = p.x;
                var var517: Float = Math.atan2(var514, x - pX);
                var var518: Float = Math.cos(var517);
                p.dx = -var518 * var512;
                var var521: Float = Math.sin(var517);
                p.dy = -var521 * var512;
                p.frictX = p.frictY = rnd(0.8, 0.94);
                var var531: Float = rnd(2.0, 4.0);
                p.set_lifeS(var531);
                var var536: Float = rnd(0.5, 2.5);
                p.data0 = var536 / 30.0;
                var var122: ((HParticle) -> Void);
                var122 = fx._delayedFall;
                p.onUpdate = var122;
                if (i > n1 * 0.5) {
                    var var546: Float = rnd(0.0, 0.2);
                    var pFps2: Float = p.fps;
                    var var549: Float = var546 * pFps2;
                    var var551: Float = (var549 < 0.0 ? 0.0 : var549);
                    var var123 = !p.killed && var551 <= 0.0;
                    p.visible = var123;
                    p.delayF = var551;
                }
            }
        }
        Boot.ME.slowMo(0.1, 0.5, null, null);
        var var557: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        if (this.item == null) {
            var557 = null;
        } else {
            var item6: tool.InventItem = this.item;
            if (item6._itemData == null) {
                var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind5: tool.InventItemKind = item6.kind;
                var var12: String;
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
            var557 = (cast item6._itemData);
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
        while (var130.team.opposingTeams != null && var130.teamIdx < var130.team.opposingTeams.length && var130.team.opposingTeams[var130.teamIdx] != null && var130.memberIdx < var130.team.opposingTeams[var130.teamIdx].asMobs.length) {
            var e: en.Mob = var130.next();
            var var123: Bool;
            if (e.life <= 0 || e.destroyed) {
                var123 = false;
            } else {
                if (e.useRectHitbox) {
                    if (a.isCircle) {
                        var rpHit0Var17: Float;
                        if (a.relativeTo == null) {
                            rpHit0Var17 = a.x;
                        } else {
                            var rpHit0Relativeto2: Entity;
                            rpHit0Relativeto2 = a.relativeTo;
                            rpHit0Var17 = (rpHit0Relativeto2.cx + rpHit0Relativeto2.xr) * 24.0 + a.x * a.relativeTo.dir;
                        }
                        var rpHit0Var22: Bool;
                        if (rpHit0Var17 >= (e.cx + e.xr) * 24.0 - e.radius - a.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            var rpHit0Var64: Float;
                            if (a.relativeTo == null) {
                                rpHit0Var64 = a.x;
                            } else {
                                var rpHit0Relativeto3: Entity;
                                rpHit0Relativeto3 = a.relativeTo;
                                rpHit0Var64 = (rpHit0Relativeto3.cx + rpHit0Relativeto3.xr) * 24.0 + a.x * a.relativeTo.dir;
                            }
                            rpHit0Var22 = rpHit0Var64 < (e.cx + e.xr) * 24.0 + e.radius + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            rpHit0Var22 = false;
                        }
                        var rpHit0Var26: Bool;
                        if (rpHit0Var22) {
                            var rpHit0Var95: Float;
                            if (a.relativeTo == null) {
                                rpHit0Var95 = a.y;
                            } else {
                                if (a.relativeTo.affects[0].length > 0) {
                                    var rpHit0Relativeto4: Entity;
                                    rpHit0Relativeto4 = a.relativeTo;
                                    rpHit0Var95 = (rpHit0Relativeto4.cy + rpHit0Relativeto4.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                } else {
                                    var rpHit0Relativeto5: Entity;
                                    rpHit0Relativeto5 = a.relativeTo;
                                    rpHit0Var95 = (rpHit0Relativeto5.cy + rpHit0Relativeto5.yr) * 24.0 - rpHit0Relativeto5.hei * 0.5 + a.y;
                                }
                            }
                            rpHit0Var26 = rpHit0Var95 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            rpHit0Var26 = false;
                        }
                        if (rpHit0Var26) {
                            var rpHit0Var153: Float;
                            if (a.relativeTo == null) {
                                rpHit0Var153 = a.y;
                            } else {
                                if (a.relativeTo.affects[0].length > 0) {
                                    var rpHit0Relativeto6: Entity;
                                    rpHit0Relativeto6 = a.relativeTo;
                                    rpHit0Var153 = (rpHit0Relativeto6.cy + rpHit0Relativeto6.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                } else {
                                    var rpHit0Relativeto7: Entity;
                                    rpHit0Relativeto7 = a.relativeTo;
                                    rpHit0Var153 = (rpHit0Relativeto7.cy + rpHit0Relativeto7.yr) * 24.0 - rpHit0Relativeto7.hei * 0.5 + a.y;
                                }
                            }
                            var123 = rpHit0Var153 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var123 = false;
                        }
                    } else {
                        var rpHit0Var215: Float;
                        if (a.relativeTo == null) {
                            rpHit0Var215 = a.x;
                        } else {
                            var rpHit0Relativeto8: Entity;
                            rpHit0Relativeto8 = a.relativeTo;
                            rpHit0Var215 = (rpHit0Relativeto8.cx + rpHit0Relativeto8.xr) * 24.0 + a.x * a.relativeTo.dir;
                        }
                        var rpHit0Var266: Bool;
                        if (rpHit0Var215 >= (e.cx + e.xr) * 24.0 - e.radius - a.widPx * 0.5) {
                            var rpHit0Var241: Float;
                            if (a.relativeTo == null) {
                                rpHit0Var241 = a.x;
                            } else {
                                var rpHit0Relativeto9: Entity;
                                rpHit0Relativeto9 = a.relativeTo;
                                rpHit0Var241 = (rpHit0Relativeto9.cx + rpHit0Relativeto9.xr) * 24.0 + a.x * a.relativeTo.dir;
                            }
                            rpHit0Var266 = rpHit0Var241 < (e.cx + e.xr) * 24.0 + e.radius + a.widPx * 0.5;
                        } else {
                            rpHit0Var266 = false;
                        }
                        var rpHit0Var321: Bool;
                        if (rpHit0Var266) {
                            var rpHit0Var268: Float;
                            if (a.relativeTo == null) {
                                rpHit0Var268 = a.y;
                            } else {
                                if (a.relativeTo.affects[0].length > 0) {
                                    var rpHit0Relativeto10: Entity;
                                    rpHit0Relativeto10 = a.relativeTo;
                                    rpHit0Var268 = (rpHit0Relativeto10.cy + rpHit0Relativeto10.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                } else {
                                    var rpHit0Relativeto11: Entity;
                                    rpHit0Relativeto11 = a.relativeTo;
                                    rpHit0Var268 = (rpHit0Relativeto11.cy + rpHit0Relativeto11.yr) * 24.0 - rpHit0Relativeto11.hei * 0.5 + a.y;
                                }
                            }
                            rpHit0Var321 = rpHit0Var268 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - a.heiPx * 0.5;
                        } else {
                            rpHit0Var321 = false;
                        }
                        if (rpHit0Var321) {
                            var rpHit0Var323: Float;
                            if (a.relativeTo == null) {
                                rpHit0Var323 = a.y;
                            } else {
                                if (a.relativeTo.affects[0].length > 0) {
                                    var rpHit0Relativeto12: Entity;
                                    rpHit0Relativeto12 = a.relativeTo;
                                    rpHit0Var323 = (rpHit0Relativeto12.cy + rpHit0Relativeto12.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                } else {
                                    var rpHit0Relativeto13: Entity;
                                    rpHit0Relativeto13 = a.relativeTo;
                                    rpHit0Var323 = (rpHit0Relativeto13.cy + rpHit0Relativeto13.yr) * 24.0 - rpHit0Relativeto13.hei * 0.5 + a.y;
                                }
                            }
                            var123 = rpHit0Var323 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + a.heiPx * 0.5;
                        } else {
                            var123 = false;
                        }
                    }
                } else {
                    if (a.isCircle) {
                        var rpHit0Var16: Float;
                        if (a.relativeTo == null) {
                            rpHit0Var16 = a.x;
                        } else {
                            var rpHit0Relativeto14: Entity;
                            rpHit0Relativeto14 = a.relativeTo;
                            rpHit0Var16 = (rpHit0Relativeto14.cx + rpHit0Relativeto14.xr) * 24.0 + a.x * a.relativeTo.dir;
                        }
                        var rpHit0Var396: Float;
                        if (a.relativeTo == null) {
                            rpHit0Var396 = a.y;
                        } else {
                            if (a.relativeTo.affects[0].length > 0) {
                                var rpHit0Relativeto15: Entity;
                                rpHit0Relativeto15 = a.relativeTo;
                                rpHit0Var396 = (rpHit0Relativeto15.cy + rpHit0Relativeto15.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                            } else {
                                var rpHit0Relativeto16: Entity;
                                rpHit0Relativeto16 = a.relativeTo;
                                rpHit0Var396 = (rpHit0Relativeto16.cy + rpHit0Relativeto16.yr) * 24.0 - rpHit0Relativeto16.hei * 0.5 + a.y;
                            }
                        }
                        var rpHit0Var438: Float;
                        rpHit0Var438 = (e.cx + e.xr) * 24.0;
                        var rpHit0Var448: Float;
                        rpHit0Var448 = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                        var123 = (rpHit0Var16 - rpHit0Var438) * (rpHit0Var16 - rpHit0Var438) + (rpHit0Var396 - rpHit0Var448) * (rpHit0Var396 - rpHit0Var448) <= (a.widPx / 24.0 * 24.0 * 0.5 + e.radius) * (a.widPx / 24.0 * 24.0 * 0.5 + e.radius);
                    } else {
                        var rpHit0Var476: Float;
                        if (a.relativeTo == null) {
                            rpHit0Var476 = a.x;
                        } else {
                            var rpHit0Relativeto17: Entity;
                            rpHit0Relativeto17 = a.relativeTo;
                            rpHit0Var476 = (rpHit0Relativeto17.cx + rpHit0Relativeto17.xr) * 24.0 + a.x * a.relativeTo.dir;
                        }
                        var rpHit0Var534: Bool;
                        if ((e.cx + e.xr) * 24.0 >= rpHit0Var476 - a.widPx * 0.5 - e.radius * 0.75) {
                            var rpHit0Var506: Float;
                            if (a.relativeTo == null) {
                                rpHit0Var506 = a.x;
                            } else {
                                var rpHit0Relativeto18: Entity;
                                rpHit0Relativeto18 = a.relativeTo;
                                rpHit0Var506 = (rpHit0Relativeto18.cx + rpHit0Relativeto18.xr) * 24.0 + a.x * a.relativeTo.dir;
                            }
                            rpHit0Var534 = (e.cx + e.xr) * 24.0 < rpHit0Var506 + a.widPx * 0.5 + e.radius * 0.75;
                        } else {
                            rpHit0Var534 = false;
                        }
                        var rpHit0Var592: Bool;
                        if (rpHit0Var534) {
                            var rpHit0Var537: Float;
                            if (a.relativeTo == null) {
                                rpHit0Var537 = a.y;
                            } else {
                                if (a.relativeTo.affects[0].length > 0) {
                                    var rpHit0Relativeto19: Entity;
                                    rpHit0Relativeto19 = a.relativeTo;
                                    rpHit0Var537 = (rpHit0Relativeto19.cy + rpHit0Relativeto19.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                } else {
                                    var rpHit0Relativeto20: Entity;
                                    rpHit0Relativeto20 = a.relativeTo;
                                    rpHit0Var537 = (rpHit0Relativeto20.cy + rpHit0Relativeto20.yr) * 24.0 - rpHit0Relativeto20.hei * 0.5 + a.y;
                                }
                            }
                            rpHit0Var592 = (e.cy + e.yr) * 24.0 - e.hei * 0.5 >= rpHit0Var537 - a.heiPx * 0.5 - e.radius * 0.75;
                        } else {
                            rpHit0Var592 = false;
                        }
                        if (rpHit0Var592) {
                            var rpHit0Var595: Float;
                            if (a.relativeTo == null) {
                                rpHit0Var595 = a.y;
                            } else {
                                if (a.relativeTo.affects[0].length > 0) {
                                    var rpHit0Relativeto21: Entity;
                                    rpHit0Relativeto21 = a.relativeTo;
                                    rpHit0Var595 = (rpHit0Relativeto21.cy + rpHit0Relativeto21.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                } else {
                                    var rpHit0Relativeto22: Entity;
                                    rpHit0Relativeto22 = a.relativeTo;
                                    rpHit0Var595 = (rpHit0Relativeto22.cy + rpHit0Relativeto22.yr) * 24.0 - rpHit0Relativeto22.hei * 0.5 + a.y;
                                }
                            }
                            var123 = (e.cy + e.yr) * 24.0 - e.hei * 0.5 < rpHit0Var595 + a.heiPx * 0.5 + e.radius * 0.75;
                        } else {
                            var123 = false;
                        }
                    }
                }
            }
            if (!var123) {
                continue;
            }
            var var1253: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
            if (this.item == null) {
                var1253 = null;
            } else {
                var item7: tool.InventItem = this.item;
                if (item7._itemData == null) {
                    var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var kind6: tool.InventItemKind = item7.kind;
                    var var12: String;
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
                    var byId2: haxe.ds.StringMap<Dynamic> = dataItem5.byId;
                    item7._itemData = byId2.get(var12);
                }
                var1253 = (cast item7._itemData);
            }
            e.setAffectS(8, cast(var1253.props.duration2, Float));
            var owner9: Entity = this.owner;
            var var137: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
            if (this.item == null) {
                var137 = null;
            } else {
                var item8: tool.InventItem = this.item;
                if (item8._itemData == null) {
                    var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var kind7: tool.InventItemKind = item8.kind;
                    var var12: String;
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
                    var byId3: haxe.ds.StringMap<Dynamic> = dataItem6.byId;
                    item8._itemData = byId3.get(var12);
                }
                var137 = (cast item8._itemData);
            }
            e.bumpAwayFrom(owner9, var137.props.bump, null);
        }
        for (e1 in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 27931) : Array<en.Grenade>)) {
            var var123: Bool;
            if (e1.life > 0 && !e1.destroyed) {
                if (e1.life <= 0 || e1.destroyed) {
                    var123 = false;
                } else {
                    if (e1.useRectHitbox) {
                        if (a.isCircle) {
                            var rpHit1Var17: Float;
                            if (a.relativeTo == null) {
                                rpHit1Var17 = a.x;
                            } else {
                                var rpHit1Relativeto2: Entity;
                                rpHit1Relativeto2 = a.relativeTo;
                                rpHit1Var17 = (rpHit1Relativeto2.cx + rpHit1Relativeto2.xr) * 24.0 + a.x * a.relativeTo.dir;
                            }
                            var rpHit1Var22: Bool;
                            if (rpHit1Var17 >= (e1.cx + e1.xr) * 24.0 - e1.radius - a.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var rpHit1Var64: Float;
                                if (a.relativeTo == null) {
                                    rpHit1Var64 = a.x;
                                } else {
                                    var rpHit1Relativeto3: Entity;
                                    rpHit1Relativeto3 = a.relativeTo;
                                    rpHit1Var64 = (rpHit1Relativeto3.cx + rpHit1Relativeto3.xr) * 24.0 + a.x * a.relativeTo.dir;
                                }
                                rpHit1Var22 = rpHit1Var64 < (e1.cx + e1.xr) * 24.0 + e1.radius + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                rpHit1Var22 = false;
                            }
                            var rpHit1Var26: Bool;
                            if (rpHit1Var22) {
                                var rpHit1Var95: Float;
                                if (a.relativeTo == null) {
                                    rpHit1Var95 = a.y;
                                } else {
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var rpHit1Relativeto4: Entity;
                                        rpHit1Relativeto4 = a.relativeTo;
                                        rpHit1Var95 = (rpHit1Relativeto4.cy + rpHit1Relativeto4.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var rpHit1Relativeto5: Entity;
                                        rpHit1Relativeto5 = a.relativeTo;
                                        rpHit1Var95 = (rpHit1Relativeto5.cy + rpHit1Relativeto5.yr) * 24.0 - rpHit1Relativeto5.hei * 0.5 + a.y;
                                    }
                                }
                                rpHit1Var26 = rpHit1Var95 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                rpHit1Var26 = false;
                            }
                            if (rpHit1Var26) {
                                var rpHit1Var153: Float;
                                if (a.relativeTo == null) {
                                    rpHit1Var153 = a.y;
                                } else {
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var rpHit1Relativeto6: Entity;
                                        rpHit1Relativeto6 = a.relativeTo;
                                        rpHit1Var153 = (rpHit1Relativeto6.cy + rpHit1Relativeto6.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var rpHit1Relativeto7: Entity;
                                        rpHit1Relativeto7 = a.relativeTo;
                                        rpHit1Var153 = (rpHit1Relativeto7.cy + rpHit1Relativeto7.yr) * 24.0 - rpHit1Relativeto7.hei * 0.5 + a.y;
                                    }
                                }
                                var123 = rpHit1Var153 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var123 = false;
                            }
                        } else {
                            var rpHit1Var215: Float;
                            if (a.relativeTo == null) {
                                rpHit1Var215 = a.x;
                            } else {
                                var rpHit1Relativeto8: Entity;
                                rpHit1Relativeto8 = a.relativeTo;
                                rpHit1Var215 = (rpHit1Relativeto8.cx + rpHit1Relativeto8.xr) * 24.0 + a.x * a.relativeTo.dir;
                            }
                            var rpHit1Var266: Bool;
                            if (rpHit1Var215 >= (e1.cx + e1.xr) * 24.0 - e1.radius - a.widPx * 0.5) {
                                var rpHit1Var241: Float;
                                if (a.relativeTo == null) {
                                    rpHit1Var241 = a.x;
                                } else {
                                    var rpHit1Relativeto9: Entity;
                                    rpHit1Relativeto9 = a.relativeTo;
                                    rpHit1Var241 = (rpHit1Relativeto9.cx + rpHit1Relativeto9.xr) * 24.0 + a.x * a.relativeTo.dir;
                                }
                                rpHit1Var266 = rpHit1Var241 < (e1.cx + e1.xr) * 24.0 + e1.radius + a.widPx * 0.5;
                            } else {
                                rpHit1Var266 = false;
                            }
                            var rpHit1Var321: Bool;
                            if (rpHit1Var266) {
                                var rpHit1Var268: Float;
                                if (a.relativeTo == null) {
                                    rpHit1Var268 = a.y;
                                } else {
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var rpHit1Relativeto10: Entity;
                                        rpHit1Relativeto10 = a.relativeTo;
                                        rpHit1Var268 = (rpHit1Relativeto10.cy + rpHit1Relativeto10.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var rpHit1Relativeto11: Entity;
                                        rpHit1Relativeto11 = a.relativeTo;
                                        rpHit1Var268 = (rpHit1Relativeto11.cy + rpHit1Relativeto11.yr) * 24.0 - rpHit1Relativeto11.hei * 0.5 + a.y;
                                    }
                                }
                                rpHit1Var321 = rpHit1Var268 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - a.heiPx * 0.5;
                            } else {
                                rpHit1Var321 = false;
                            }
                            if (rpHit1Var321) {
                                var rpHit1Var323: Float;
                                if (a.relativeTo == null) {
                                    rpHit1Var323 = a.y;
                                } else {
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var rpHit1Relativeto12: Entity;
                                        rpHit1Relativeto12 = a.relativeTo;
                                        rpHit1Var323 = (rpHit1Relativeto12.cy + rpHit1Relativeto12.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var rpHit1Relativeto13: Entity;
                                        rpHit1Relativeto13 = a.relativeTo;
                                        rpHit1Var323 = (rpHit1Relativeto13.cy + rpHit1Relativeto13.yr) * 24.0 - rpHit1Relativeto13.hei * 0.5 + a.y;
                                    }
                                }
                                var123 = rpHit1Var323 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + a.heiPx * 0.5;
                            } else {
                                var123 = false;
                            }
                        }
                    } else {
                        if (a.isCircle) {
                            var rpHit1Var16: Float;
                            if (a.relativeTo == null) {
                                rpHit1Var16 = a.x;
                            } else {
                                var rpHit1Relativeto14: Entity;
                                rpHit1Relativeto14 = a.relativeTo;
                                rpHit1Var16 = (rpHit1Relativeto14.cx + rpHit1Relativeto14.xr) * 24.0 + a.x * a.relativeTo.dir;
                            }
                            var rpHit1Var396: Float;
                            if (a.relativeTo == null) {
                                rpHit1Var396 = a.y;
                            } else {
                                if (a.relativeTo.affects[0].length > 0) {
                                    var rpHit1Relativeto15: Entity;
                                    rpHit1Relativeto15 = a.relativeTo;
                                    rpHit1Var396 = (rpHit1Relativeto15.cy + rpHit1Relativeto15.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                } else {
                                    var rpHit1Relativeto16: Entity;
                                    rpHit1Relativeto16 = a.relativeTo;
                                    rpHit1Var396 = (rpHit1Relativeto16.cy + rpHit1Relativeto16.yr) * 24.0 - rpHit1Relativeto16.hei * 0.5 + a.y;
                                }
                            }
                            var rpHit1Var438: Float;
                            rpHit1Var438 = (e1.cx + e1.xr) * 24.0;
                            var rpHit1Var448: Float;
                            rpHit1Var448 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                            var123 = (rpHit1Var16 - rpHit1Var438) * (rpHit1Var16 - rpHit1Var438) + (rpHit1Var396 - rpHit1Var448) * (rpHit1Var396 - rpHit1Var448) <= (a.widPx / 24.0 * 24.0 * 0.5 + e1.radius) * (a.widPx / 24.0 * 24.0 * 0.5 + e1.radius);
                        } else {
                            var rpHit1Var476: Float;
                            if (a.relativeTo == null) {
                                rpHit1Var476 = a.x;
                            } else {
                                var rpHit1Relativeto17: Entity;
                                rpHit1Relativeto17 = a.relativeTo;
                                rpHit1Var476 = (rpHit1Relativeto17.cx + rpHit1Relativeto17.xr) * 24.0 + a.x * a.relativeTo.dir;
                            }
                            var rpHit1Var534: Bool;
                            if ((e1.cx + e1.xr) * 24.0 >= rpHit1Var476 - a.widPx * 0.5 - e1.radius * 0.75) {
                                var rpHit1Var506: Float;
                                if (a.relativeTo == null) {
                                    rpHit1Var506 = a.x;
                                } else {
                                    var rpHit1Relativeto18: Entity;
                                    rpHit1Relativeto18 = a.relativeTo;
                                    rpHit1Var506 = (rpHit1Relativeto18.cx + rpHit1Relativeto18.xr) * 24.0 + a.x * a.relativeTo.dir;
                                }
                                rpHit1Var534 = (e1.cx + e1.xr) * 24.0 < rpHit1Var506 + a.widPx * 0.5 + e1.radius * 0.75;
                            } else {
                                rpHit1Var534 = false;
                            }
                            var rpHit1Var592: Bool;
                            if (rpHit1Var534) {
                                var rpHit1Var537: Float;
                                if (a.relativeTo == null) {
                                    rpHit1Var537 = a.y;
                                } else {
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var rpHit1Relativeto19: Entity;
                                        rpHit1Relativeto19 = a.relativeTo;
                                        rpHit1Var537 = (rpHit1Relativeto19.cy + rpHit1Relativeto19.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var rpHit1Relativeto20: Entity;
                                        rpHit1Relativeto20 = a.relativeTo;
                                        rpHit1Var537 = (rpHit1Relativeto20.cy + rpHit1Relativeto20.yr) * 24.0 - rpHit1Relativeto20.hei * 0.5 + a.y;
                                    }
                                }
                                rpHit1Var592 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 >= rpHit1Var537 - a.heiPx * 0.5 - e1.radius * 0.75;
                            } else {
                                rpHit1Var592 = false;
                            }
                            if (rpHit1Var592) {
                                var rpHit1Var595: Float;
                                if (a.relativeTo == null) {
                                    rpHit1Var595 = a.y;
                                } else {
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var rpHit1Relativeto21: Entity;
                                        rpHit1Relativeto21 = a.relativeTo;
                                        rpHit1Var595 = (rpHit1Relativeto21.cy + rpHit1Relativeto21.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var rpHit1Relativeto22: Entity;
                                        rpHit1Relativeto22 = a.relativeTo;
                                        rpHit1Var595 = (rpHit1Relativeto22.cy + rpHit1Relativeto22.yr) * 24.0 - rpHit1Relativeto22.hei * 0.5 + a.y;
                                    }
                                }
                                var123 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 < rpHit1Var595 + a.heiPx * 0.5 + e1.radius * 0.75;
                            } else {
                                var123 = false;
                            }
                        }
                    }
                }
            } else {
                var123 = false;
            }
            if (var123 && this.owner.isOpponent(e1)) {
                for (g in e1.counter(this.item, this.tier, false)) {
                    var owner10: Entity = this.owner;
                    g.dx = (e1 == null ? owner10.dir : ((owner10.cx + owner10.xr) * 24.0 > (e1.cx + e1.xr) * 24.0 ? -1 : 1)) * (0.4 + Math.random() * 0.19999999999999996);
                }
                (cast this.owner : en.Hero).resetCooldownForItem(this.item);
                this.parriedSomething = true;
            }
        }
        for (e2 in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 1428) : Array<en.Bullet>)) {
            var var123: Bool;
            if (e2.life > 0 && !e2.destroyed) {
                if (e2.life <= 0 || e2.destroyed) {
                    var123 = false;
                } else {
                    if (e2.useRectHitbox) {
                        if (a.isCircle) {
                            var rpHit2Var17: Float;
                            if (a.relativeTo == null) {
                                rpHit2Var17 = a.x;
                            } else {
                                var rpHit2Relativeto2: Entity;
                                rpHit2Relativeto2 = a.relativeTo;
                                rpHit2Var17 = (rpHit2Relativeto2.cx + rpHit2Relativeto2.xr) * 24.0 + a.x * a.relativeTo.dir;
                            }
                            var rpHit2Var22: Bool;
                            if (rpHit2Var17 >= (e2.cx + e2.xr) * 24.0 - e2.radius - a.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var rpHit2Var64: Float;
                                if (a.relativeTo == null) {
                                    rpHit2Var64 = a.x;
                                } else {
                                    var rpHit2Relativeto3: Entity;
                                    rpHit2Relativeto3 = a.relativeTo;
                                    rpHit2Var64 = (rpHit2Relativeto3.cx + rpHit2Relativeto3.xr) * 24.0 + a.x * a.relativeTo.dir;
                                }
                                rpHit2Var22 = rpHit2Var64 < (e2.cx + e2.xr) * 24.0 + e2.radius + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                rpHit2Var22 = false;
                            }
                            var rpHit2Var26: Bool;
                            if (rpHit2Var22) {
                                var rpHit2Var95: Float;
                                if (a.relativeTo == null) {
                                    rpHit2Var95 = a.y;
                                } else {
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var rpHit2Relativeto4: Entity;
                                        rpHit2Relativeto4 = a.relativeTo;
                                        rpHit2Var95 = (rpHit2Relativeto4.cy + rpHit2Relativeto4.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var rpHit2Relativeto5: Entity;
                                        rpHit2Relativeto5 = a.relativeTo;
                                        rpHit2Var95 = (rpHit2Relativeto5.cy + rpHit2Relativeto5.yr) * 24.0 - rpHit2Relativeto5.hei * 0.5 + a.y;
                                    }
                                }
                                rpHit2Var26 = rpHit2Var95 >= (e2.cy + e2.yr) * 24.0 - e2.hei * 0.5 - e2.hei * 0.5 - a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                rpHit2Var26 = false;
                            }
                            if (rpHit2Var26) {
                                var rpHit2Var153: Float;
                                if (a.relativeTo == null) {
                                    rpHit2Var153 = a.y;
                                } else {
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var rpHit2Relativeto6: Entity;
                                        rpHit2Relativeto6 = a.relativeTo;
                                        rpHit2Var153 = (rpHit2Relativeto6.cy + rpHit2Relativeto6.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var rpHit2Relativeto7: Entity;
                                        rpHit2Relativeto7 = a.relativeTo;
                                        rpHit2Var153 = (rpHit2Relativeto7.cy + rpHit2Relativeto7.yr) * 24.0 - rpHit2Relativeto7.hei * 0.5 + a.y;
                                    }
                                }
                                var123 = rpHit2Var153 < (e2.cy + e2.yr) * 24.0 - e2.hei * 0.5 + e2.hei * 0.5 + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var123 = false;
                            }
                        } else {
                            var rpHit2Var215: Float;
                            if (a.relativeTo == null) {
                                rpHit2Var215 = a.x;
                            } else {
                                var rpHit2Relativeto8: Entity;
                                rpHit2Relativeto8 = a.relativeTo;
                                rpHit2Var215 = (rpHit2Relativeto8.cx + rpHit2Relativeto8.xr) * 24.0 + a.x * a.relativeTo.dir;
                            }
                            var rpHit2Var266: Bool;
                            if (rpHit2Var215 >= (e2.cx + e2.xr) * 24.0 - e2.radius - a.widPx * 0.5) {
                                var rpHit2Var241: Float;
                                if (a.relativeTo == null) {
                                    rpHit2Var241 = a.x;
                                } else {
                                    var rpHit2Relativeto9: Entity;
                                    rpHit2Relativeto9 = a.relativeTo;
                                    rpHit2Var241 = (rpHit2Relativeto9.cx + rpHit2Relativeto9.xr) * 24.0 + a.x * a.relativeTo.dir;
                                }
                                rpHit2Var266 = rpHit2Var241 < (e2.cx + e2.xr) * 24.0 + e2.radius + a.widPx * 0.5;
                            } else {
                                rpHit2Var266 = false;
                            }
                            var rpHit2Var321: Bool;
                            if (rpHit2Var266) {
                                var rpHit2Var268: Float;
                                if (a.relativeTo == null) {
                                    rpHit2Var268 = a.y;
                                } else {
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var rpHit2Relativeto10: Entity;
                                        rpHit2Relativeto10 = a.relativeTo;
                                        rpHit2Var268 = (rpHit2Relativeto10.cy + rpHit2Relativeto10.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var rpHit2Relativeto11: Entity;
                                        rpHit2Relativeto11 = a.relativeTo;
                                        rpHit2Var268 = (rpHit2Relativeto11.cy + rpHit2Relativeto11.yr) * 24.0 - rpHit2Relativeto11.hei * 0.5 + a.y;
                                    }
                                }
                                rpHit2Var321 = rpHit2Var268 >= (e2.cy + e2.yr) * 24.0 - e2.hei * 0.5 - e2.hei * 0.5 - a.heiPx * 0.5;
                            } else {
                                rpHit2Var321 = false;
                            }
                            if (rpHit2Var321) {
                                var rpHit2Var323: Float;
                                if (a.relativeTo == null) {
                                    rpHit2Var323 = a.y;
                                } else {
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var rpHit2Relativeto12: Entity;
                                        rpHit2Relativeto12 = a.relativeTo;
                                        rpHit2Var323 = (rpHit2Relativeto12.cy + rpHit2Relativeto12.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var rpHit2Relativeto13: Entity;
                                        rpHit2Relativeto13 = a.relativeTo;
                                        rpHit2Var323 = (rpHit2Relativeto13.cy + rpHit2Relativeto13.yr) * 24.0 - rpHit2Relativeto13.hei * 0.5 + a.y;
                                    }
                                }
                                var123 = rpHit2Var323 < (e2.cy + e2.yr) * 24.0 - e2.hei * 0.5 + e2.hei * 0.5 + a.heiPx * 0.5;
                            } else {
                                var123 = false;
                            }
                        }
                    } else {
                        if (a.isCircle) {
                            var rpHit2Var16: Float;
                            if (a.relativeTo == null) {
                                rpHit2Var16 = a.x;
                            } else {
                                var rpHit2Relativeto14: Entity;
                                rpHit2Relativeto14 = a.relativeTo;
                                rpHit2Var16 = (rpHit2Relativeto14.cx + rpHit2Relativeto14.xr) * 24.0 + a.x * a.relativeTo.dir;
                            }
                            var rpHit2Var396: Float;
                            if (a.relativeTo == null) {
                                rpHit2Var396 = a.y;
                            } else {
                                if (a.relativeTo.affects[0].length > 0) {
                                    var rpHit2Relativeto15: Entity;
                                    rpHit2Relativeto15 = a.relativeTo;
                                    rpHit2Var396 = (rpHit2Relativeto15.cy + rpHit2Relativeto15.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                } else {
                                    var rpHit2Relativeto16: Entity;
                                    rpHit2Relativeto16 = a.relativeTo;
                                    rpHit2Var396 = (rpHit2Relativeto16.cy + rpHit2Relativeto16.yr) * 24.0 - rpHit2Relativeto16.hei * 0.5 + a.y;
                                }
                            }
                            var rpHit2Var438: Float;
                            rpHit2Var438 = (e2.cx + e2.xr) * 24.0;
                            var rpHit2Var448: Float;
                            rpHit2Var448 = (e2.cy + e2.yr) * 24.0 - e2.hei * 0.5;
                            var123 = (rpHit2Var16 - rpHit2Var438) * (rpHit2Var16 - rpHit2Var438) + (rpHit2Var396 - rpHit2Var448) * (rpHit2Var396 - rpHit2Var448) <= (a.widPx / 24.0 * 24.0 * 0.5 + e2.radius) * (a.widPx / 24.0 * 24.0 * 0.5 + e2.radius);
                        } else {
                            var rpHit2Var476: Float;
                            if (a.relativeTo == null) {
                                rpHit2Var476 = a.x;
                            } else {
                                var rpHit2Relativeto17: Entity;
                                rpHit2Relativeto17 = a.relativeTo;
                                rpHit2Var476 = (rpHit2Relativeto17.cx + rpHit2Relativeto17.xr) * 24.0 + a.x * a.relativeTo.dir;
                            }
                            var rpHit2Var534: Bool;
                            if ((e2.cx + e2.xr) * 24.0 >= rpHit2Var476 - a.widPx * 0.5 - e2.radius * 0.75) {
                                var rpHit2Var506: Float;
                                if (a.relativeTo == null) {
                                    rpHit2Var506 = a.x;
                                } else {
                                    var rpHit2Relativeto18: Entity;
                                    rpHit2Relativeto18 = a.relativeTo;
                                    rpHit2Var506 = (rpHit2Relativeto18.cx + rpHit2Relativeto18.xr) * 24.0 + a.x * a.relativeTo.dir;
                                }
                                rpHit2Var534 = (e2.cx + e2.xr) * 24.0 < rpHit2Var506 + a.widPx * 0.5 + e2.radius * 0.75;
                            } else {
                                rpHit2Var534 = false;
                            }
                            var rpHit2Var592: Bool;
                            if (rpHit2Var534) {
                                var rpHit2Var537: Float;
                                if (a.relativeTo == null) {
                                    rpHit2Var537 = a.y;
                                } else {
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var rpHit2Relativeto19: Entity;
                                        rpHit2Relativeto19 = a.relativeTo;
                                        rpHit2Var537 = (rpHit2Relativeto19.cy + rpHit2Relativeto19.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var rpHit2Relativeto20: Entity;
                                        rpHit2Relativeto20 = a.relativeTo;
                                        rpHit2Var537 = (rpHit2Relativeto20.cy + rpHit2Relativeto20.yr) * 24.0 - rpHit2Relativeto20.hei * 0.5 + a.y;
                                    }
                                }
                                rpHit2Var592 = (e2.cy + e2.yr) * 24.0 - e2.hei * 0.5 >= rpHit2Var537 - a.heiPx * 0.5 - e2.radius * 0.75;
                            } else {
                                rpHit2Var592 = false;
                            }
                            if (rpHit2Var592) {
                                var rpHit2Var595: Float;
                                if (a.relativeTo == null) {
                                    rpHit2Var595 = a.y;
                                } else {
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var rpHit2Relativeto21: Entity;
                                        rpHit2Relativeto21 = a.relativeTo;
                                        rpHit2Var595 = (rpHit2Relativeto21.cy + rpHit2Relativeto21.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var rpHit2Relativeto22: Entity;
                                        rpHit2Relativeto22 = a.relativeTo;
                                        rpHit2Var595 = (rpHit2Relativeto22.cy + rpHit2Relativeto22.yr) * 24.0 - rpHit2Relativeto22.hei * 0.5 + a.y;
                                    }
                                }
                                var123 = (e2.cy + e2.yr) * 24.0 - e2.hei * 0.5 < rpHit2Var595 + a.heiPx * 0.5 + e2.radius * 0.75;
                            } else {
                                var123 = false;
                            }
                        }
                    }
                }
            } else {
                var123 = false;
            }
            if (var123 && this.owner.isOpponent(e2) && !e2.noParry) {
                var owner12: Entity = this.owner;
                var ang = e2 == null ? 0.0 : Math.atan2((e2.cy + e2.yr) * 24.0 - e2.hei * 0.5 - ((owner12.cy + owner12.yr) * 24.0 - owner12.hei * 0.5), (e2.cx + e2.xr) * 24.0 - (owner12.cx + owner12.xr) * 24.0);
                var owner13: Entity = this.owner;
                var var2670: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
                if (this.item == null) {
                    var2670 = null;
                } else {
                    var item11: tool.InventItem = this.item;
                    if (item11._itemData == null) {
                        var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var kind8: tool.InventItemKind = item11.kind;
                        var var12: String;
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
                        var byId4: haxe.ds.StringMap<Dynamic> = dataItem7.byId;
                        item11._itemData = byId4.get(var12);
                    }
                    var2670 = (cast item11._itemData);
                }
                var props4: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
                props4 = var2670.props;
                var propsPower3: Dynamic = props4.power3;
                var tier4: Int = this.tier;
                var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHero(owner13, propsPower3, tier4);
                var b = new en.bu.CounteredBullet(this.owner, e2, atk, ang, 1.0, 4361932);
                b.init();
                var bPierceCount: Int = b.pierceCount;
                var var2701: Int = bPierceCount + 1;
                b.pierceCount = var2701;
                e2.destroy();
                (cast this.owner : en.Hero).resetCooldownForItem(this.item);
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
                var item13: tool.InventItem = this.item;
                var affixName = "GenericCounter";
                var parryStreak: Int = 0;
                for (var2726 in 0...item13.affixes.length) {
                    if (item13.affixes[var2726] == affixName) {
                        parryStreak++;
                    }
                }
                var propsDuration: Dynamic = (cast Data.affix.byId.get("ParryStreak") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.duration;
                var secPerStreak: Float;
                var var2D: libs.Rand = null;
                var var3D: Bool = false;
                if (propsDuration == null) {
                    secPerStreak = 0.0;
                } else {
                    var typeof2D: Type.ValueType = Type.typeof(propsDuration);
                    switch (typeof2D) {
                        case TInt, TFloat:
                            secPerStreak = cast(propsDuration, Float);
                        case TBool:
                            secPerStreak = (cast(propsDuration, Bool) == true ? 1.0 : 0.0);
                        case TClass(Array):
                            var var15D: Array<Float>;
                            var15D = propsDuration;
                            if (var15D.length == 1) {
                                if (var3D || Cdb.NO_RANDOM) {
                                    secPerStreak = var15D[0];
                                } else {
                                    var var41D: Float = var15D[0];
                                    var var19D: Float;
                                    if (var2D == null) {
                                        var19D = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var var51D: Float = (var2D.seed * 16807.0) % 2147483647.0;
                                        var2D.seed = var51D;
                                        var19D = 0.9 + ((Std.int(var51D) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var var63D: Float = var41D * var19D;
                                    secPerStreak = (Type.typeof(var15D[0]) == Type.ValueType.TInt ? Std.int((var63D > 0.0 ? var63D + 0.5 : (var63D < 0.0 ? var63D - 0.5 : 0.0))) : var63D);
                                }
                            } else {
                                if (var3D) {
                                    secPerStreak = (var15D[0] + var15D[1]) * 0.5;
                                } else {
                                    if (var2D == null) {
                                        var var94D: Float = var15D[0];
                                        var var100D: Float = var15D[1];
                                        secPerStreak = var94D + Math.random() * (var100D - var94D);
                                    } else {
                                        var var110D: Float = var15D[0];
                                        var var118D: Float = (var2D.seed * 16807.0) % 2147483647.0;
                                        var2D.seed = var118D;
                                        secPerStreak = var110D + ((Std.int(var118D) & 1073741823) : Int) % 10007 / 10007.0 * (var15D[1] - var110D);
                                    }
                                }
                            }
                        case TClass(String):
                            secPerStreak = cast(Std.parseInt("0x" + (propsDuration == null ? null : Std.string(propsDuration)).substr(1, 999)), Int);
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
            cd2._setF(1564475392, var32, false);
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
            cd2._setF(1566572544, var107, false);
            var9 = false;
        }
        if (!var9) {
            var wrap: ((Float, Float, Float) -> Float) = MLib.fwrap;
            var sqrt: ((Float) -> Float) = Math.sqrt;
            var sin: ((Float) -> Float) = Math.sin;
            var signMod: ((Float, Float) -> Float) = MLib.hMod;
            var sign: ((Float) -> Int) = MLib.sign;
            var round: ((Float) -> Int) = MLib.round;
            var rnd: ((Float, Float, ?Bool) -> Float) = Lib.rnd;
            var randRange: ((Float, Float, (Void -> Float)) -> Float) = MLib.frandRange;
            var rand: ((Null<Int>, (Void -> Float)) -> Int) = MLib.rand;
            var rad: ((Float) -> Float) = MLib.toRad;
            var rtParticlePow = Math.pow;
            var mod: ((Float, Float) -> Float) = MLib.sMod;
            var min: ((Float, Float) -> Float) = MLib.fmin;
            var max: ((Float, Float) -> Float) = MLib.fmax;
            var lerpColor: ((Int, Int, Float) -> Int) = Color.interpolateInt;
            var lerp: ((Float, Float, Float) -> Float) = MLib.lerp;
            var isNaN: ((Float) -> Bool) = Math.isNaN;
            var isEven: ((Int) -> Bool) = MLib.isEven;
            var irnd: ((Int, Int, ?Bool) -> Int) = Lib.irnd;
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
            var var50: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
            if (this.item == null) {
                var50 = null;
            } else {
                var item3: tool.InventItem = this.item;
                if (item3._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var kind2: tool.InventItemKind = item3.kind;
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
                var50 = (cast item3._itemData);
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
            p.colorize(var161);
            p.setFadeS(rnd(0.3, 0.4), 0.1, 0.1);
            var t: tool.FxTileCache.FxTile;
            p.scaleX = rx * 2.0 / p.t.width + rnd(0.0, 0.02, true);
            p.scaleY = ry * 2.0 / p.t.height + rnd(0.0, 0.02, true);
            p.set_lifeS(0.1);
            p.onUpdate = _update;
            var n: Int = irnd(15, 20);
            var time: Float = fx.ftime * 0.06;
            for (i in 0...n) {
                var a: Float = -1.57 - 3.14 * i / (n - 1) + rnd(0.0, 0.07, true);
                if (irnd(0, 4) == 0) {
                    t = _assetsTiles._fxHollowFace[Std.random(_assetsTiles._fxHollowFace.length)];
                } else {
                    t = _assetsTiles._fxFace[Std.random(_assetsTiles._fxFace.length)];
                }
                p = fx.allocMid(t, x + cos(a) * rx * 0.9 * sin(1.57 + time), y + sin(a) * ry * 0.9, (null : { var __alloc: Int; }));
                var var299: Int = cast(color, Int);
                p.colorize(var299);
                p.setFadeS(rnd(0.3, 0.4) * (0.1 + 0.9 * sin(3.14 * i / (n - 1))), rnd(0.1, 0.3), rnd(0.2, 0.5));
                var var390: Float = p.maxAlpha * (0.7 + 0.3 * sin(time));
                if (var390 < p.a) {
                    p.a = var390;
                }
                p.maxAlpha = var390;
                p.rotation = rnd(0.0, 6.28);
                var var399: Float = rnd(0.6, 0.8);
                var var404: Float = 0.7 + 0.3 * sin(time);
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
        var var13: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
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
            var13 = (cast item3._itemData);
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
                var var28: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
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
                    var28 = (cast item4._itemData);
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
        fx2.hitLines((owner4.cx + owner4.xr) * 24.0, ((owner5.cy + owner5.yr) * 24.0 - owner5.hei * 0.5), (aSource == null ? owner2.dir : ((aSource.cx + aSource.xr) * 24.0 < (owner2.cx + owner2.xr) * 24.0 ? -1 : 1)), 16777215, null);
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
        var var205: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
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
            var205 = (cast item6._itemData);
        }
        if (cast(var205.props.lock, Float) <= 0.0) {
            (cast this.owner : en.Hero).resetCooldownForItem(this.item);
        } else {
            var owner6: en.Hero = (cast this.owner : en.Hero);
            var item7: tool.InventItem = this.item;
            var var47: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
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
                var47 = (cast item8._itemData);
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
