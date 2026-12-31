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
        var values: Array<Float> = [80.0];
        var rtRand:libs.Rand = null;
        var value: Float;
        if (values.length == 1) {
            if (Cdb.NO_RANDOM) {
                value = values[0];
            } else {
                var value2: Float;
                value2 = values[0];
                var value3: Float;
                if (rtRand == null) {
                    value3 = 0.9 + Math.random() * 0.20000000000000007;
                } else {
                    var seed: Float;
                    seed = (rtRand.seed * 16807.0) % 2147483647.0;
                    rtRand.seed = seed;
                    value3 = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                }
                var value4: Float;
                value4 = value2 * value3;
                var value5: Float;
                if (Type.typeof(values[0]) == Type.ValueType.TInt) {
                    value5 = Std.int((value4 > 0.0 ? value4 + 0.5 : (value4 < 0.0 ? value4 - 0.5 : 0.0)));
                } else {
                    value5 = value4;
                }
                value = value5;
            }
        } else {
            if (rtRand == null) {
                var value6: Float;
                value6 = values[0];
                var rtUpper = values[1];
                value = value6 + Math.random() * (rtUpper - value6);
            } else {
                var value7: Float;
                value7 = values[0];
                var seed2: Float;
                seed2 = (rtRand.seed * 16807.0) % 2147483647.0;
                rtRand.seed = seed2;
                value = value7 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (values[1] - value7);
            }
        }
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(owner, item, value);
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

    public var repelGrenadeArea: tool.Area;
    public var parriedSomething: Bool;

    public function new(o: Entity, i: tool.InventItem) {
        super(o, i);
        var itemData: Rows.ItemRow2;
        var enumParam: String;
        if (this.item == null) {
            itemData = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind2: tool.InventItemKind;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam332):
                        enumParam = enumParam332;
                    case Active(enumParam333):
                        enumParam = enumParam333;
                    case Talisman(enumParam334):
                        enumParam = enumParam334;
                    case BagItem(enumParam335):
                        enumParam = enumParam335;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam336):
                        enumParam = enumParam336;
                    case PreciousLoot(enumParam337):
                        enumParam = enumParam337;
                    case Meta(enumParam338):
                        enumParam = enumParam338;
                    case Perk(enumParam339):
                        enumParam = enumParam339;
                    case Skin(enumParam340):
                        enumParam = enumParam340;
                    case Head(enumParam341):
                        enumParam = enumParam341;
                    case Aspect(enumParam342):
                        enumParam = enumParam342;
                    case BossRushStatueUnlock(enumParam343):
                        enumParam = enumParam343;
                }
                item3._itemData = dataItem.byId.get(enumParam);
            }
            itemData = (cast item3._itemData);
        }
        var duration: Null<Float> = itemData.props.duration;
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
        var value: Float = (owner3.cx + owner3.xr) * 24.0;
        var owner2: Entity = this.owner;
        var value2: Float = (owner2.cy + owner2.yr) * 24.0 - owner2.hei * 0.5;
        var rx: Float = this.owner.radius;
        var ry: Float = this.owner.hei;
        var itemData2: Rows.ItemRow2;
        if (this.item == null) {
            itemData2 = null;
        } else {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem2 = Data.item;
                var kind3: tool.InventItemKind;
                kind3 = item4.kind;
                switch (kind3) {
                    case Weapon(enumParam344):
                        enumParam = enumParam344;
                    case Active(enumParam345):
                        enumParam = enumParam345;
                    case Talisman(enumParam346):
                        enumParam = enumParam346;
                    case BagItem(enumParam347):
                        enumParam = enumParam347;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam348):
                        enumParam = enumParam348;
                    case PreciousLoot(enumParam349):
                        enumParam = enumParam349;
                    case Meta(enumParam350):
                        enumParam = enumParam350;
                    case Perk(enumParam351):
                        enumParam = enumParam351;
                    case Skin(enumParam352):
                        enumParam = enumParam352;
                    case Head(enumParam353):
                        enumParam = enumParam353;
                    case Aspect(enumParam354):
                        enumParam = enumParam354;
                    case BossRushStatueUnlock(enumParam355):
                        enumParam = enumParam355;
                }
                item4._itemData = dataItem2.byId.get(enumParam);
            }
            itemData2 = (cast item4._itemData);
        }
        var color: Null<Int> = itemData2.props.color;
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
        var x: Float = value;
        var y: Float = value2;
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
            var value3: Float;
            value3 = ((16777215 : UInt) >>> 16);
            var value4: Float;
            value4 = (((c >>> 16 : UInt)) - value3) * one;
            var value5: Float;
            value5 = value3 + value4;
            p.r = Std.int((value5 > 0.0 ? value5 + 0.5 : (value5 < 0.0 ? value5 - 0.5 : 0.0))) / 255.0;
            var value6: Float;
            value6 = (((16777215 : UInt) >>> 8) & 255);
            var value7: Float;
            value7 = value6 + (((c >>> 8 & 255 : UInt)) - value6) * one;
            p.g = Std.int((value7 > 0.0 ? value7 + 0.5 : (value7 < 0.0 ? value7 - 0.5 : 0.0))) / 255.0;
            var value8: Float;
            value8 = ((16777215 : UInt) & 255);
            var value9: Float;
            value9 = (((c & 255 : UInt)) - value8) * one;
            var value10: Float;
            value10 = value8 + value9;
            p.b = Std.int((value10 > 0.0 ? value10 + 0.5 : (value10 < 0.0 ? value10 - 0.5 : 0.0))) / 255.0;
            p.setFadeS(rnd(0.2, 0.4), 0.0, rnd(0.1, 0.15));
            p.scaleX = p.scaleY = rnd(0.7, 1.2);
            p.scaleMul = rnd(0.96, 0.97);
            var rnd2: Float;
            rnd2 = rnd(23.0, 26.0);
            var pY: Float;
            pY = p.y;
            var value11: Float;
            value11 = y - p.y;
            var pX: Float;
            pX = p.x;
            var value12: Float;
            value12 = Math.atan2(value11, x - p.x);
            p.moveAng(value12, rnd2);
            p.frictX = p.frictY = rnd(0.62, 0.78);
            p.rotation = a - 1.57;
            p.onUpdate = _update;
        }
        var itemData3: Rows.ItemRow2;
        if (this.item == null) {
            itemData3 = null;
        } else {
            var item5: tool.InventItem = this.item;
            if (item5._itemData == null) {
                var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem3 = Data.item;
                var kind4: tool.InventItemKind;
                kind4 = item5.kind;
                switch (kind4) {
                    case Weapon(enumParam356):
                        enumParam = enumParam356;
                    case Active(enumParam357):
                        enumParam = enumParam357;
                    case Talisman(enumParam358):
                        enumParam = enumParam358;
                    case BagItem(enumParam359):
                        enumParam = enumParam359;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam360):
                        enumParam = enumParam360;
                    case PreciousLoot(enumParam361):
                        enumParam = enumParam361;
                    case Meta(enumParam362):
                        enumParam = enumParam362;
                    case Perk(enumParam363):
                        enumParam = enumParam363;
                    case Skin(enumParam364):
                        enumParam = enumParam364;
                    case Head(enumParam365):
                        enumParam = enumParam365;
                    case Aspect(enumParam366):
                        enumParam = enumParam366;
                    case BossRushStatueUnlock(enumParam367):
                        enumParam = enumParam367;
                }
                item5._itemData = dataItem3.byId.get(enumParam);
            }
            itemData3 = (cast item5._itemData);
        }
        this.repelGrenadeArea = new tool.Area(cast(itemData3.props.width, Float) * 24.0, null);
        this.repelGrenadeArea.setRelativePos(this.owner, 0.0, 0.0);
        var audioTmp = this.owner._level.lAudio;
        var loaderTmp = hxd.Res.get_loader();
        audioTmp.playEvent((cast loaderTmp.loadCache("sfx/active/active_cocoon_use.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        this.parriedSomething = false;
    }

    public override function setDurationS(duration: Float): Void {
        var itemData;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind: tool.InventItemKind;
        var enumParam: String;
        super.setDurationS(duration);
        (cast this.owner : en.Hero).setAffectS(13, duration);
        (cast this.owner : en.Hero).setAffectS(80, duration);
        (cast this.owner : en.Hero).setAffectS(4, duration);
        var owner: en.Hero = (cast this.owner : en.Hero);
        if (this.item == null) {
            itemData = null;
        } else {
            var item: tool.InventItem = this.item;
            if (item._itemData == null) {
                dataItem = Data.item;
                kind = item.kind;
                switch (kind) {
                    case Weapon(enumParam53):
                        enumParam = enumParam53;
                    case Active(enumParam54):
                        enumParam = enumParam54;
                    case Talisman(enumParam55):
                        enumParam = enumParam55;
                    case BagItem(enumParam56):
                        enumParam = enumParam56;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam57):
                        enumParam = enumParam57;
                    case PreciousLoot(enumParam58):
                        enumParam = enumParam58;
                    case Meta(enumParam59):
                        enumParam = enumParam59;
                    case Perk(enumParam60):
                        enumParam = enumParam60;
                    case Skin(enumParam61):
                        enumParam = enumParam61;
                    case Head(enumParam62):
                        enumParam = enumParam62;
                    case Aspect(enumParam63):
                        enumParam = enumParam63;
                    case BossRushStatueUnlock(enumParam64):
                        enumParam = enumParam64;
                }
                item._itemData = dataItem.byId.get(enumParam);
            }
            itemData = item._itemData;
        }
        owner.setAffectS(29, duration + cast(itemData.commonProps.deployTimer, Float));
    }

    public override function onEnd(): Void {
        super.onEnd();
        (cast this.owner : en.Hero).removeAllAffects(13);
        (cast this.owner : en.Hero).removeAllAffects(80);
        (cast this.owner : en.Hero).removeAllAffects(4);
        (cast this.owner : en.Hero).removeAllAffects(29);
        var owner4: en.Hero = (cast this.owner : en.Hero);
        var itemData: Rows.ItemRow2;
        if (this.item == null) {
            itemData = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind2: tool.InventItemKind = item3.kind;
                var enumParam: String;
                switch (kind2) {
                    case Weapon(enumParam2892):
                        enumParam = enumParam2892;
                    case Active(enumParam2893):
                        enumParam = enumParam2893;
                    case Talisman(enumParam2894):
                        enumParam = enumParam2894;
                    case BagItem(enumParam2895):
                        enumParam = enumParam2895;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam2896):
                        enumParam = enumParam2896;
                    case PreciousLoot(enumParam2897):
                        enumParam = enumParam2897;
                    case Meta(enumParam2898):
                        enumParam = enumParam2898;
                    case Perk(enumParam2899):
                        enumParam = enumParam2899;
                    case Skin(enumParam2900):
                        enumParam = enumParam2900;
                    case Head(enumParam2901):
                        enumParam = enumParam2901;
                    case Aspect(enumParam2902):
                        enumParam = enumParam2902;
                    case BossRushStatueUnlock(enumParam2903):
                        enumParam = enumParam2903;
                }
                item3._itemData = dataItem.byId.get(enumParam);
            }
            itemData = (cast item3._itemData);
        }
        owner4.setAffectS(28, cast(itemData.commonProps.deployTimer, Float));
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
        var value: Float = (owner5.cx + owner5.xr) * 24.0;
        var owner3: Entity = this.owner;
        var value2: Float = (owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5;
        var itemData2: Rows.ItemRow2;
        if (this.item == null) {
            itemData2 = null;
        } else {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind3: tool.InventItemKind = item4.kind;
                var enumParam: String;
                switch (kind3) {
                    case Weapon(enumParam2904):
                        enumParam = enumParam2904;
                    case Active(enumParam2905):
                        enumParam = enumParam2905;
                    case Talisman(enumParam2906):
                        enumParam = enumParam2906;
                    case BagItem(enumParam2907):
                        enumParam = enumParam2907;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam2908):
                        enumParam = enumParam2908;
                    case PreciousLoot(enumParam2909):
                        enumParam = enumParam2909;
                    case Meta(enumParam2910):
                        enumParam = enumParam2910;
                    case Perk(enumParam2911):
                        enumParam = enumParam2911;
                    case Skin(enumParam2912):
                        enumParam = enumParam2912;
                    case Head(enumParam2913):
                        enumParam = enumParam2913;
                    case Aspect(enumParam2914):
                        enumParam = enumParam2914;
                    case BossRushStatueUnlock(enumParam2915):
                        enumParam = enumParam2915;
                }
                item4._itemData = dataItem2.byId.get(enumParam);
            }
            itemData2 = (cast item4._itemData);
        }
        var rx: Float = cast(itemData2.props.range, Float) * 24.0;
        var ry: Float = this.owner.hei;
        var itemData3: Rows.ItemRow2;
        if (this.item == null) {
            itemData3 = null;
        } else {
            var item5: tool.InventItem = this.item;
            if (item5._itemData == null) {
                var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind4: tool.InventItemKind = item5.kind;
                var enumParam: String;
                switch (kind4) {
                    case Weapon(enumParam2916):
                        enumParam = enumParam2916;
                    case Active(enumParam2917):
                        enumParam = enumParam2917;
                    case Talisman(enumParam2918):
                        enumParam = enumParam2918;
                    case BagItem(enumParam2919):
                        enumParam = enumParam2919;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam2920):
                        enumParam = enumParam2920;
                    case PreciousLoot(enumParam2921):
                        enumParam = enumParam2921;
                    case Meta(enumParam2922):
                        enumParam = enumParam2922;
                    case Perk(enumParam2923):
                        enumParam = enumParam2923;
                    case Skin(enumParam2924):
                        enumParam = enumParam2924;
                    case Head(enumParam2925):
                        enumParam = enumParam2925;
                    case Aspect(enumParam2926):
                        enumParam = enumParam2926;
                    case BossRushStatueUnlock(enumParam2927):
                        enumParam = enumParam2927;
                }
                item5._itemData = dataItem3.byId.get(enumParam);
            }
            itemData3 = (cast item5._itemData);
        }
        var color: Null<Int> = itemData3.props.color;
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
        var x: Float = value;
        var y: Float = value2;
        var _assetsTiles: tool.FxTileCache = assetsFxTile;
        var grid = 24;
        var r: Float = rx * 0.75;
        var p: HParticle = fx2.allocDisk(value, value2, r, 16539907, null);
        p.a = 0.5;
        p.set_lifeS(0.15);
        p = fx2.allocRadius(value, value2, r * 0.5, 16452356, null);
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
            var irnd2: Int = irnd(0, 2);
            var c0_2: Int = (irnd2 == 0 ? c0 : c1);
            var weight: Float = 1.0;
            var value3: Float = (((16777215 : UInt) >>> 16) : UInt);
            var value4: Float = ((c0_2 >>> 16) : UInt);
            var value5: Float = value3 + (value4 - value3) * weight;
            p.r = Std.int((value5 > 0.0 ? value5 + 0.5 : (value5 < 0.0 ? value5 - 0.5 : 0.0))) / 255.0;
            var value6: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
            var value7: Float = ((c0_2 >>> 8 & 255) : UInt);
            var value8: Float = value6 + (value7 - value6) * weight;
            p.g = Std.int((value8 > 0.0 ? value8 + 0.5 : (value8 < 0.0 ? value8 - 0.5 : 0.0))) / 255.0;
            var value9: Float = (((16777215 : UInt) & 255) : UInt);
            var value10: Float = ((c0_2 & 255) : UInt);
            var value11: Float = value9 + (value10 - value9) * weight;
            p.b = Std.int((value11 > 0.0 ? value11 + 0.5 : (value11 < 0.0 ? value11 - 0.5 : 0.0))) / 255.0;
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
                var irnd3: Int = irnd(0, 2);
                var c01_2: Int = (irnd3 == 0 ? c01 : c11);
                var weight: Float = 1.0;
                var value12: Float = (((16777215 : UInt) >>> 16) : UInt);
                var value13: Float = ((c01_2 >>> 16) : UInt);
                var value14: Float = value12 + (value13 - value12) * weight;
                p.r = Std.int((value14 > 0.0 ? value14 + 0.5 : (value14 < 0.0 ? value14 - 0.5 : 0.0))) / 255.0;
                var value15: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
                var value16: Float = ((c01_2 >>> 8 & 255) : UInt);
                var value17: Float = value15 + (value16 - value15) * weight;
                p.g = Std.int((value17 > 0.0 ? value17 + 0.5 : (value17 < 0.0 ? value17 - 0.5 : 0.0))) / 255.0;
                var value18: Float = (((16777215 : UInt) & 255) : UInt);
                var value19: Float = ((c01_2 & 255) : UInt);
                var value20: Float = value18 + (value19 - value18) * weight;
                p.b = Std.int((value20 > 0.0 ? value20 + 0.5 : (value20 < 0.0 ? value20 - 0.5 : 0.0))) / 255.0;
                p.setFadeS(rnd(0.4, 1.0) * (0.8 - 0.6 * rFactor), rnd(0.0, 0.3), rnd(0.25, 0.5));
                var rnd2: Float = rnd(0.25, 0.7, true);
                p.scaleX = rnd2;
                var rnd3: Float = rnd(0.25, 0.7, true);
                p.scaleY = rnd3;
                var rnd4: Float = rnd(0.96, 0.99);
                p.scaleMul = rnd4;
                p.rotation = a1 + 1.57 + rnd(0.0, 0.3, true);
                var rnd5: Float = rnd(3.0, 6.0);
                var pY: Float = p.y;
                var value21: Float = y - pY;
                var pX: Float = p.x;
                var value22: Float = Math.atan2(value21, x - pX);
                var value23: Float = Math.cos(value22);
                p.dx = -value23 * rnd5;
                var value24: Float = Math.sin(value22);
                p.dy = -value24 * rnd5;
                p.frictX = p.frictY = rnd(0.8, 0.94);
                var rnd6: Float = rnd(2.0, 4.0);
                p.set_lifeS(rnd6);
                var rnd7: Float = rnd(0.5, 2.5);
                p.data0 = rnd7 / 30.0;
                var delayedFall: ((HParticle) -> Void);
                delayedFall = fx._delayedFall;
                p.onUpdate = delayedFall;
                if (i > n1 * 0.5) {
                    var rnd8: Float = rnd(0.0, 0.2);
                    var pFps: Float = p.fps;
                    var value25: Float = rnd8 * pFps;
                    var value26: Float = (value25 < 0.0 ? 0.0 : value25);
                    var visible = !p.killed && value26 <= 0.0;
                    p.visible = visible;
                    p.delayF = value26;
                }
            }
        }
        Boot.ME.slowMo(0.1, 0.5, null, null);
        var itemData4: Rows.ItemRow2;
        if (this.item == null) {
            itemData4 = null;
        } else {
            var item6: tool.InventItem = this.item;
            if (item6._itemData == null) {
                var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind5: tool.InventItemKind = item6.kind;
                var enumParam: String;
                switch (kind5) {
                    case Weapon(enumParam2928):
                        enumParam = enumParam2928;
                    case Active(enumParam2929):
                        enumParam = enumParam2929;
                    case Talisman(enumParam2930):
                        enumParam = enumParam2930;
                    case BagItem(enumParam2931):
                        enumParam = enumParam2931;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam2932):
                        enumParam = enumParam2932;
                    case PreciousLoot(enumParam2933):
                        enumParam = enumParam2933;
                    case Meta(enumParam2934):
                        enumParam = enumParam2934;
                    case Perk(enumParam2935):
                        enumParam = enumParam2935;
                    case Skin(enumParam2936):
                        enumParam = enumParam2936;
                    case Head(enumParam2937):
                        enumParam = enumParam2937;
                    case Aspect(enumParam2938):
                        enumParam = enumParam2938;
                    case BossRushStatueUnlock(enumParam2939):
                        enumParam = enumParam2939;
                }
                item6._itemData = dataItem4.byId.get(enumParam);
            }
            itemData4 = (cast item6._itemData);
        }
        var a: tool.Area = new tool.Area(cast(itemData4.props.range, Float) * 24.0, null);
        var owner6: Entity = this.owner;
        var owner7: Entity = this.owner;
        a.setAbsolutePos((owner6.cx + owner6.xr) * 24.0, (owner7.cy + owner7.yr) * 24.0 - owner7.hei * 0.5);
        var owner8: Entity = this.owner;
        var reset: tool.Team.TeamMobIterator;
        if (owner8._team == null) {
            reset = null;
        } else {
            var team: tool.Team = owner8._team;
            reset = team.opponentMobsIterator.reset(team);
        }
        while (reset.team.opposingTeams != null && reset.teamIdx < reset.team.opposingTeams.length && reset.team.opposingTeams[reset.teamIdx] != null && reset.memberIdx < reset.team.opposingTeams[reset.teamIdx].asMobs.length) {
            var e: en.Mob = reset.next();
            var visible: Bool;
            if (e.life <= 0 || e.destroyed) {
                visible = false;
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
                            visible = rpHit0Var153 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            visible = false;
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
                            visible = rpHit0Var323 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + a.heiPx * 0.5;
                        } else {
                            visible = false;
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
                        visible = (rpHit0Var16 - rpHit0Var438) * (rpHit0Var16 - rpHit0Var438) + (rpHit0Var396 - rpHit0Var448) * (rpHit0Var396 - rpHit0Var448) <= (a.widPx / 24.0 * 24.0 * 0.5 + e.radius) * (a.widPx / 24.0 * 24.0 * 0.5 + e.radius);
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
                            visible = (e.cy + e.yr) * 24.0 - e.hei * 0.5 < rpHit0Var595 + a.heiPx * 0.5 + e.radius * 0.75;
                        } else {
                            visible = false;
                        }
                    }
                }
            }
            if (!visible) {
                continue;
            }
            var itemData5: Rows.ItemRow2;
            if (this.item == null) {
                itemData5 = null;
            } else {
                var item7: tool.InventItem = this.item;
                if (item7._itemData == null) {
                    var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var kind6: tool.InventItemKind = item7.kind;
                    var enumParam: String;
                    switch (kind6) {
                        case Weapon(enumParam2940):
                            enumParam = enumParam2940;
                        case Active(enumParam2941):
                            enumParam = enumParam2941;
                        case Talisman(enumParam2942):
                            enumParam = enumParam2942;
                        case BagItem(enumParam2943):
                            enumParam = enumParam2943;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam2944):
                            enumParam = enumParam2944;
                        case PreciousLoot(enumParam2945):
                            enumParam = enumParam2945;
                        case Meta(enumParam2946):
                            enumParam = enumParam2946;
                        case Perk(enumParam2947):
                            enumParam = enumParam2947;
                        case Skin(enumParam2948):
                            enumParam = enumParam2948;
                        case Head(enumParam2949):
                            enumParam = enumParam2949;
                        case Aspect(enumParam2950):
                            enumParam = enumParam2950;
                        case BossRushStatueUnlock(enumParam2951):
                            enumParam = enumParam2951;
                    }
                    var byId2: haxe.ds.StringMap<Dynamic> = dataItem5.byId;
                    item7._itemData = byId2.get(enumParam);
                }
                itemData5 = (cast item7._itemData);
            }
            e.setAffectS(8, cast(itemData5.props.duration2, Float));
            var owner9: Entity = this.owner;
            var itemData6: Rows.ItemRow2;
            if (this.item == null) {
                itemData6 = null;
            } else {
                var item8: tool.InventItem = this.item;
                if (item8._itemData == null) {
                    var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var kind7: tool.InventItemKind = item8.kind;
                    var enumParam: String;
                    switch (kind7) {
                        case Weapon(enumParam2952):
                            enumParam = enumParam2952;
                        case Active(enumParam2953):
                            enumParam = enumParam2953;
                        case Talisman(enumParam2954):
                            enumParam = enumParam2954;
                        case BagItem(enumParam2955):
                            enumParam = enumParam2955;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam2956):
                            enumParam = enumParam2956;
                        case PreciousLoot(enumParam2957):
                            enumParam = enumParam2957;
                        case Meta(enumParam2958):
                            enumParam = enumParam2958;
                        case Perk(enumParam2959):
                            enumParam = enumParam2959;
                        case Skin(enumParam2960):
                            enumParam = enumParam2960;
                        case Head(enumParam2961):
                            enumParam = enumParam2961;
                        case Aspect(enumParam2962):
                            enumParam = enumParam2962;
                        case BossRushStatueUnlock(enumParam2963):
                            enumParam = enumParam2963;
                    }
                    var byId3: haxe.ds.StringMap<Dynamic> = dataItem6.byId;
                    item8._itemData = byId3.get(enumParam);
                }
                itemData6 = (cast item8._itemData);
            }
            e.bumpAwayFrom(owner9, itemData6.props.bump, null);
        }
        for (e1 in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 27931) : Array<en.Grenade>)) {
            var visible: Bool;
            if (e1.life > 0 && !e1.destroyed) {
                if (e1.life <= 0 || e1.destroyed) {
                    visible = false;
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
                                visible = rpHit1Var153 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                visible = false;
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
                                visible = rpHit1Var323 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + a.heiPx * 0.5;
                            } else {
                                visible = false;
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
                            visible = (rpHit1Var16 - rpHit1Var438) * (rpHit1Var16 - rpHit1Var438) + (rpHit1Var396 - rpHit1Var448) * (rpHit1Var396 - rpHit1Var448) <= (a.widPx / 24.0 * 24.0 * 0.5 + e1.radius) * (a.widPx / 24.0 * 24.0 * 0.5 + e1.radius);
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
                                visible = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 < rpHit1Var595 + a.heiPx * 0.5 + e1.radius * 0.75;
                            } else {
                                visible = false;
                            }
                        }
                    }
                }
            } else {
                visible = false;
            }
            if (visible && this.owner.isOpponent(e1)) {
                for (g in e1.counter(this.item, this.tier, false)) {
                    var owner10: Entity = this.owner;
                    g.dx = (e1 == null ? owner10.dir : ((owner10.cx + owner10.xr) * 24.0 > (e1.cx + e1.xr) * 24.0 ? -1 : 1)) * (0.4 + Math.random() * 0.19999999999999996);
                }
                (cast this.owner : en.Hero).resetCooldownForItem(this.item);
                this.parriedSomething = true;
            }
        }
        for (e2 in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 1428) : Array<en.Bullet>)) {
            var visible: Bool;
            if (e2.life > 0 && !e2.destroyed) {
                if (e2.life <= 0 || e2.destroyed) {
                    visible = false;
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
                                visible = rpHit2Var153 < (e2.cy + e2.yr) * 24.0 - e2.hei * 0.5 + e2.hei * 0.5 + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                visible = false;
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
                                visible = rpHit2Var323 < (e2.cy + e2.yr) * 24.0 - e2.hei * 0.5 + e2.hei * 0.5 + a.heiPx * 0.5;
                            } else {
                                visible = false;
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
                            visible = (rpHit2Var16 - rpHit2Var438) * (rpHit2Var16 - rpHit2Var438) + (rpHit2Var396 - rpHit2Var448) * (rpHit2Var396 - rpHit2Var448) <= (a.widPx / 24.0 * 24.0 * 0.5 + e2.radius) * (a.widPx / 24.0 * 24.0 * 0.5 + e2.radius);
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
                                visible = (e2.cy + e2.yr) * 24.0 - e2.hei * 0.5 < rpHit2Var595 + a.heiPx * 0.5 + e2.radius * 0.75;
                            } else {
                                visible = false;
                            }
                        }
                    }
                }
            } else {
                visible = false;
            }
            if (visible && this.owner.isOpponent(e2) && !e2.noParry) {
                var owner12: Entity = this.owner;
                var ang = e2 == null ? 0.0 : Math.atan2((e2.cy + e2.yr) * 24.0 - e2.hei * 0.5 - ((owner12.cy + owner12.yr) * 24.0 - owner12.hei * 0.5), (e2.cx + e2.xr) * 24.0 - (owner12.cx + owner12.xr) * 24.0);
                var owner13: Entity = this.owner;
                var itemData7: Rows.ItemRow2;
                if (this.item == null) {
                    itemData7 = null;
                } else {
                    var item11: tool.InventItem = this.item;
                    if (item11._itemData == null) {
                        var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var kind8: tool.InventItemKind = item11.kind;
                        var enumParam: String;
                        switch (kind8) {
                            case Weapon(enumParam2964):
                                enumParam = enumParam2964;
                            case Active(enumParam2965):
                                enumParam = enumParam2965;
                            case Talisman(enumParam2966):
                                enumParam = enumParam2966;
                            case BagItem(enumParam2967):
                                enumParam = enumParam2967;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam2968):
                                enumParam = enumParam2968;
                            case PreciousLoot(enumParam2969):
                                enumParam = enumParam2969;
                            case Meta(enumParam2970):
                                enumParam = enumParam2970;
                            case Perk(enumParam2971):
                                enumParam = enumParam2971;
                            case Skin(enumParam2972):
                                enumParam = enumParam2972;
                            case Head(enumParam2973):
                                enumParam = enumParam2973;
                            case Aspect(enumParam2974):
                                enumParam = enumParam2974;
                            case BossRushStatueUnlock(enumParam2975):
                                enumParam = enumParam2975;
                        }
                        var byId4: haxe.ds.StringMap<Dynamic> = dataItem7.byId;
                        item11._itemData = byId4.get(enumParam);
                    }
                    itemData7 = (cast item11._itemData);
                }
                var props: Rows.ItemRowProps;
                props = itemData7.props;
                var propsPower: Dynamic = props.power3;
                var tier: Int = this.tier;
                var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHero(owner13, propsPower, tier);
                var b = new en.bu.CounteredBullet(this.owner, e2, atk, ang, 1.0, 4361932);
                b.init();
                var bPierceCount: Int = b.pierceCount;
                var pierceCount: Int = bPierceCount + 1;
                b.pierceCount = pierceCount;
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
                for (i2 in 0...item13.affixes.length) {
                    if (item13.affixes[i2] == affixName) {
                        parryStreak++;
                    }
                }
                var propsDuration: Dynamic = (cast Data.affix.byId.get("ParryStreak") : Rows.AffixRow).props.duration;
                var secPerStreak: Float;
                var rand2: libs.Rand = null;
                var flag: Bool = false;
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
                            var propsDuration2: Array<Float>;
                            propsDuration2 = propsDuration;
                            if (propsDuration2.length == 1) {
                                if (flag || Cdb.NO_RANDOM) {
                                    secPerStreak = propsDuration2[0];
                                } else {
                                    var propsDuration3: Float = propsDuration2[0];
                                    var value27: Float;
                                    if (rand2 == null) {
                                        value27 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var seed: Float = (rand2.seed * 16807.0) % 2147483647.0;
                                        rand2.seed = seed;
                                        value27 = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var value28: Float = propsDuration3 * value27;
                                    secPerStreak = (Type.typeof(propsDuration2[0]) == Type.ValueType.TInt ? Std.int((value28 > 0.0 ? value28 + 0.5 : (value28 < 0.0 ? value28 - 0.5 : 0.0))) : value28);
                                }
                            } else {
                                if (flag) {
                                    secPerStreak = (propsDuration2[0] + propsDuration2[1]) * 0.5;
                                } else {
                                    if (rand2 == null) {
                                        var propsDuration4: Float = propsDuration2[0];
                                        var propsDuration5: Float = propsDuration2[1];
                                        secPerStreak = propsDuration4 + Math.random() * (propsDuration5 - propsDuration4);
                                    } else {
                                        var propsDuration6: Float = propsDuration2[0];
                                        var seed2: Float = (rand2.seed * 16807.0) % 2147483647.0;
                                        rand2.seed = seed2;
                                        secPerStreak = propsDuration6 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (propsDuration2[1] - propsDuration6);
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
        var itemData;
        var item4: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind: tool.InventItemKind;
        var enumParam: String;
        super.fixedUpdate();
        var cd2: tool.Cooldown = this.cd;
        var value: Float = 0.06 * this.cd.baseFps;
        var flag: Bool;
        if (cd2.fastCheck.exists(1564475392)) {
            flag = true;
        } else {
            cd2._setF(1564475392, value, false);
            flag = false;
        }
        if (!flag) {
            var owner: en.Hero = (cast this.owner : en.Hero);
            var repelGrenadeArea: tool.Area = this.repelGrenadeArea;
            var item3: tool.InventItem = this.item;
            if (this.item == null) {
                itemData = null;
            } else {
                item4 = this.item;
                if (item4._itemData == null) {
                    dataItem = Data.item;
                    kind = item4.kind;
                    switch (kind) {
                        case Weapon(enumParam71):
                            enumParam = enumParam71;
                        case Active(enumParam72):
                            enumParam = enumParam72;
                        case Talisman(enumParam73):
                            enumParam = enumParam73;
                        case BagItem(enumParam74):
                            enumParam = enumParam74;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam75):
                            enumParam = enumParam75;
                        case PreciousLoot(enumParam76):
                            enumParam = enumParam76;
                        case Meta(enumParam77):
                            enumParam = enumParam77;
                        case Perk(enumParam78):
                            enumParam = enumParam78;
                        case Skin(enumParam79):
                            enumParam = enumParam79;
                        case Head(enumParam80):
                            enumParam = enumParam80;
                        case Aspect(enumParam81):
                            enumParam = enumParam81;
                        case BossRushStatueUnlock(enumParam82):
                            enumParam = enumParam82;
                    }
                    item4._itemData = dataItem.byId.get(enumParam);
                }
                itemData = item4._itemData;
            }
            owner.tryToKickGrenades(repelGrenadeArea, item3, cast(itemData.commonProps.grenadeKickPow, Float), this.tier, null, () -> (cast this.owner : en.Hero).resetCooldownForItem(this.item));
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
        var value: Float = 0.03 * this.cd.baseFps;
        var flag: Bool;
        if (cd2.fastCheck.exists(1566572544)) {
            flag = true;
        } else {
            cd2._setF(1566572544, value, false);
            flag = false;
        }
        if (!flag) {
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
            var value2: Float = owner3.cx + owner3.xr;
            var owner2: Entity = this.owner;
            var value3: Float = (owner2.cy + owner2.yr) * 24.0 - owner2.hei * 0.5;
            var rx: Float = this.owner.radius;
            var ownerHei: Float = this.owner.hei;
            var itemData: Rows.ItemRow2;
            if (this.item == null) {
                itemData = null;
            } else {
                var item: tool.InventItem = this.item;
                if (item._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var kind: tool.InventItemKind = item.kind;
                    var enumParam: String;
                    switch (kind) {
                        case Weapon(enumParam416):
                            enumParam = enumParam416;
                        case Active(enumParam417):
                            enumParam = enumParam417;
                        case Talisman(enumParam418):
                            enumParam = enumParam418;
                        case BagItem(enumParam419):
                            enumParam = enumParam419;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam420):
                            enumParam = enumParam420;
                        case PreciousLoot(enumParam421):
                            enumParam = enumParam421;
                        case Meta(enumParam422):
                            enumParam = enumParam422;
                        case Perk(enumParam423):
                            enumParam = enumParam423;
                        case Skin(enumParam424):
                            enumParam = enumParam424;
                        case Head(enumParam425):
                            enumParam = enumParam425;
                        case Aspect(enumParam426):
                            enumParam = enumParam426;
                        case BossRushStatueUnlock(enumParam427):
                            enumParam = enumParam427;
                    }
                    item._itemData = dataItem.byId.get(enumParam);
                }
                itemData = (cast item._itemData);
            }
            var propsColor: Null<Int> = itemData.props.color;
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
            var x: Float = value2 * 24.0;
            var y: Float = value3;
            var ry: Float = ownerHei;
            var color: Null<Int> = propsColor;
            var _assetsTiles: tool.FxTileCache = assetsFxTile;
            var _update: ((HParticle) -> Void) = this._killParticlesOnEndUpdate;
            rx *= 3.0;
            var p: HParticle = fx.allocMid(_assetsTiles._fxShieldBubble[Std.random(_assetsTiles._fxShieldBubble.length)], x, y, (null : { var __alloc: Int; }));
            var color2: Int = cast(color, Int);
            p.colorize(color2);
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
                var color3: Int = cast(color, Int);
                p.colorize(color3);
                p.setFadeS(rnd(0.3, 0.4) * (0.1 + 0.9 * sin(3.14 * i / (n - 1))), rnd(0.1, 0.3), rnd(0.2, 0.5));
                var a2: Float = p.maxAlpha * (0.7 + 0.3 * sin(time));
                if (a2 < p.a) {
                    p.a = a2;
                }
                p.maxAlpha = a2;
                p.rotation = rnd(0.0, 6.28);
                var rnd2: Float = rnd(0.6, 0.8);
                var value4: Float = 0.7 + 0.3 * sin(time);
                p.scaleX = p.scaleY = rnd2 * value4;
                p.set_lifeS(rnd(0.1, 0.2));
                p.onUpdate = _update;
            }
        }
    }

    public function applyOwnerAttackResult(a: tool.atk.AttackData): Void {
        if (a.hitResult != HitResult.Block) {
            return;
        }
        var get2: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(241172480);
        var frames: Float;
        if (get2 == null) {
            frames = 0.0;
        } else {
            frames = get2.frames;
        }
        var value: Float = frames / this.cd.baseFps;
        var itemData: Rows.ItemRow2;
        var enumParam: String;
        if (this.item == null) {
            itemData = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind2: tool.InventItemKind;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam263):
                        enumParam = enumParam263;
                    case Active(enumParam264):
                        enumParam = enumParam264;
                    case Talisman(enumParam265):
                        enumParam = enumParam265;
                    case BagItem(enumParam266):
                        enumParam = enumParam266;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam267):
                        enumParam = enumParam267;
                    case PreciousLoot(enumParam268):
                        enumParam = enumParam268;
                    case Meta(enumParam269):
                        enumParam = enumParam269;
                    case Perk(enumParam270):
                        enumParam = enumParam270;
                    case Skin(enumParam271):
                        enumParam = enumParam271;
                    case Head(enumParam272):
                        enumParam = enumParam272;
                    case Aspect(enumParam273):
                        enumParam = enumParam273;
                    case BossRushStatueUnlock(enumParam274):
                        enumParam = enumParam274;
                }
                item3._itemData = dataItem.byId.get(enumParam);
            }
            itemData = (cast item3._itemData);
        }
        this.setDurationS(value + cast(itemData.props.bonus, Float));
        if (a.hasTag(18) || a.source != null && a.carrier == null && !a.hasTag(14) && !a.hasTag(29)) {
            var aSource2: Entity = a.source;
            aSource2.dx *= 0.5;
            var aSource3: Entity = a.source;
            aSource3.dy *= 0.5;
            a.source.bump(this.owner.dir * 0.05, 0.0, null);
            if (!a.hasTag(22)) {
                var aSource4: Entity;
                aSource4 = a.source;
                var itemData2: Rows.ItemRow2;
                if (this.item == null) {
                    itemData2 = null;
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
                                enumParam = enumParam275;
                            case Active(enumParam276):
                                enumParam = enumParam276;
                            case Talisman(enumParam277):
                                enumParam = enumParam277;
                            case BagItem(enumParam278):
                                enumParam = enumParam278;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam279):
                                enumParam = enumParam279;
                            case PreciousLoot(enumParam280):
                                enumParam = enumParam280;
                            case Meta(enumParam281):
                                enumParam = enumParam281;
                            case Perk(enumParam282):
                                enumParam = enumParam282;
                            case Skin(enumParam283):
                                enumParam = enumParam283;
                            case Head(enumParam284):
                                enumParam = enumParam284;
                            case Aspect(enumParam285):
                                enumParam = enumParam285;
                            case BossRushStatueUnlock(enumParam286):
                                enumParam = enumParam286;
                        }
                        item4._itemData = dataItem2.byId.get(enumParam);
                    }
                    itemData2 = (cast item4._itemData);
                }
                aSource4.setAffectS(8, cast(itemData2.props.duration2, Float));
            }
        }
        var value2: Null<Float> = 0.2;
        var value3: Null<Float> = 0.1;
        if (value3 == null) {
            value3 = 0.1;
        }
        if (value2 == null) {
            value2 = 0.35;
        }
        this.owner._level.fx.customMask(9353156, cast(value2, Float), 0.04, cast(value3, Float), cast(value3, Float) * 1.5, null);
        this.owner._level.fx.frontShieldHit(this.owner, 6921449);
        var owner4: Entity = this.owner;
        var owner5: Entity = this.owner;
        var owner2: Entity = this.owner;
        var aSource: Entity = a.source;
        var fx2: Fx = this.owner._level.fx;
        fx2.hitLines((owner4.cx + owner4.xr) * 24.0, ((owner5.cy + owner5.yr) * 24.0 - owner5.hei * 0.5), (aSource == null ? owner2.dir : ((aSource.cx + aSource.xr) * 24.0 < (owner2.cx + owner2.xr) * 24.0 ? -1 : 1)), 16777215, null);
        this.owner.recoil(a.dirSourceToTarget() * 7);
        if (a.carrier != null) {
            var carrier: Entity;
            if (a.carrier != null) {
                carrier = a.carrier;
            } else {
                carrier = a.source;
            }
            var is2: Bool = Std.is(carrier, en.Bullet);
            if (is2) {
                var owner3: en.Hero;
                owner3 = (cast this.owner : en.Hero);
                var item5: tool.InventItem;
                item5 = this.item;
                var carrier2: Entity;
                if (a.carrier != null) {
                    carrier2 = a.carrier;
                } else {
                    carrier2 = a.source;
                }
                pow.BubbleShieldPower.createCounterBullet(owner3, item5, a, (cast carrier2 : en.Bullet));
            }
        }
        var flag: Bool;
        if (!a.hasTag(18) && (a.source == null || a.carrier != null || a.hasTag(14) || a.hasTag(29))) {
            flag = false;
        } else {
            var aSource5: Entity = a.source;
            flag = aSource5.life > 0 && !aSource5.destroyed;
        }
        if (flag) {
            this.shieldCounterAttack(a, true);
        }
        this.parriedSomething = true;
        if (!this.destroyed) {
            this.destroyed = true;
            if (!this.owner.destroyed && this.owner._level != null) {
                this.onEnd();
            }
        }
        var itemData3: Rows.ItemRow2;
        if (this.item == null) {
            itemData3 = null;
        } else {
            var item6: tool.InventItem = this.item;
            if (item6._itemData == null) {
                var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem3 = Data.item;
                var kind4: tool.InventItemKind;
                kind4 = item6.kind;
                switch (kind4) {
                    case Weapon(enumParam287):
                        enumParam = enumParam287;
                    case Active(enumParam288):
                        enumParam = enumParam288;
                    case Talisman(enumParam289):
                        enumParam = enumParam289;
                    case BagItem(enumParam290):
                        enumParam = enumParam290;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam291):
                        enumParam = enumParam291;
                    case PreciousLoot(enumParam292):
                        enumParam = enumParam292;
                    case Meta(enumParam293):
                        enumParam = enumParam293;
                    case Perk(enumParam294):
                        enumParam = enumParam294;
                    case Skin(enumParam295):
                        enumParam = enumParam295;
                    case Head(enumParam296):
                        enumParam = enumParam296;
                    case Aspect(enumParam297):
                        enumParam = enumParam297;
                    case BossRushStatueUnlock(enumParam298):
                        enumParam = enumParam298;
                }
                item6._itemData = dataItem3.byId.get(enumParam);
            }
            itemData3 = (cast item6._itemData);
        }
        if (cast(itemData3.props.lock, Float) <= 0.0) {
            (cast this.owner : en.Hero).resetCooldownForItem(this.item);
        } else {
            var owner6: en.Hero = (cast this.owner : en.Hero);
            var item7: tool.InventItem = this.item;
            var itemData4: Rows.ItemRow2;
            if (this.item == null) {
                itemData4 = null;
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
                            enumParam = enumParam299;
                        case Active(enumParam300):
                            enumParam = enumParam300;
                        case Talisman(enumParam301):
                            enumParam = enumParam301;
                        case BagItem(enumParam302):
                            enumParam = enumParam302;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam303):
                            enumParam = enumParam303;
                        case PreciousLoot(enumParam304):
                            enumParam = enumParam304;
                        case Meta(enumParam305):
                            enumParam = enumParam305;
                        case Perk(enumParam306):
                            enumParam = enumParam306;
                        case Skin(enumParam307):
                            enumParam = enumParam307;
                        case Head(enumParam308):
                            enumParam = enumParam308;
                        case Aspect(enumParam309):
                            enumParam = enumParam309;
                        case BossRushStatueUnlock(enumParam310):
                            enumParam = enumParam310;
                    }
                    item8._itemData = dataItem4.byId.get(enumParam);
                }
                itemData4 = (cast item8._itemData);
            }
            owner6.startCooldownForItem(item7, itemData4.props.lock);
        }
    }

    public function shieldCounterAttack(sourceAtk: tool.atk.AttackData, fullParry: Bool): Void {
        var owner: en.Hero = (cast this.owner : en.Hero);
        var item3: tool.InventItem = this.item;
        var itemData;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind: tool.InventItemKind;
        var enumParam: String;
        if (this.item == null) {
            itemData = null;
        } else {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                dataItem = Data.item;
                kind = item4.kind;
                switch (kind) {
                    case Weapon(enumParam40):
                        enumParam = enumParam40;
                    case Active(enumParam41):
                        enumParam = enumParam41;
                    case Talisman(enumParam42):
                        enumParam = enumParam42;
                    case BagItem(enumParam43):
                        enumParam = enumParam43;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam44):
                        enumParam = enumParam44;
                    case PreciousLoot(enumParam45):
                        enumParam = enumParam45;
                    case Meta(enumParam46):
                        enumParam = enumParam46;
                    case Perk(enumParam47):
                        enumParam = enumParam47;
                    case Skin(enumParam48):
                        enumParam = enumParam48;
                    case Head(enumParam49):
                        enumParam = enumParam49;
                    case Aspect(enumParam50):
                        enumParam = enumParam50;
                    case BossRushStatueUnlock(enumParam51):
                        enumParam = enumParam51;
                }
                item4._itemData = dataItem.byId.get(enumParam);
            }
            itemData = item4._itemData;
        }
        var ar: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(owner, item3, itemData.props.power);
        ar.addTag(13);
        ar.setTag(25, fullParry);
        ar.setTag(2, fullParry);
        tool.atk.AttackUtils.hit(ar, sourceAtk.source);
    }
}
