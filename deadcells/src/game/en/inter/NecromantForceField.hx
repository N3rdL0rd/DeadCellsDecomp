// This file has been completely decompiled.
package en.inter;

import level.LevelAudio;
import level.LevelMap;
import libs.MLib;
import libs.gx.MathEx;
import libs.heaps.HParticle;
import libs.misc.Color;
import libs.misc.Lib;
class Hitbox extends Entity {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.NecromantForceField.Hitbox);
    public static var __eclids: Array<Int> = [41882, 38538];

    public function new(lvl: pr.Level, x: Int, y: Int, parent: Entity) {
        super(lvl, x, y);
        this.radius = 24.0;
        this.hei = 48.0;
        super.set_targetable(true);
        this.parent = parent;
        super.set_team(parent._team);
        super.disableAllPhysics();
        super.setAffectS(21, 99999.0);
        super.setAffectS(18, 99999.0);
        super.initLife(99999.0, null);
    }

    public override function applyAttackResult(a: tool.atk.AttackData): Void {
        var var8: Bool;
        if (this.parent != null) {
            var parent2: Entity = this.parent;
            var8 = parent2.life > 0 && !parent2.destroyed;
        } else {
            var8 = false;
        }
        if (var8) {
            this.parent.applyAttackResult(a);
        }
    }

    public override function destroy(): Void {
        super.destroy();
        if (this.parent != null) {
            this.parent = null;
        }
    }

    public override function getCLID(): Int {
        return en.inter.NecromantForceField.Hitbox.__clid;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.NecromantForceField.Hitbox.__eclids;
    }
}

class NecromantForceField extends en.Interactive {
    public static var __eclids: Array<Int> = [41301, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.NecromantForceField);

    public var closed: Bool;
    public var cHei: Int;
    public var hitbox: en.inter.NecromantForceField.Hitbox;

    public function new(lvl: pr.Level, x: Int, y: Int, necromant: en.mob.Necromant, lifeDuration: Float, invulnerabilityDuration: Float) {
        super(lvl, x, y);
        this.closed = false;
        this.radius = 12.0;
        this.cHei = 1;
        while (true) {
            var var13: LevelMap;
            if (this._level == null) {
                var13 = null;
            } else {
                var13 = this._level.map;
            }
            var cx2: Int;
            cx2 = this.cx;
            var var37: Int;
            var37 = this.cy - this.cHei;
            if (cx2 < 0 || cx2 >= var13.wid || var37 < 0 || var37 >= var13.hei || var13.collisions[cx2 + var37 * var13.wid] & 1 != 0) {
                break;
            }
            this.cHei++;
        }
        this.hei = this.cHei * 24;
        this.isAlwaysUpdated = true;
        this.triggerability = Triggerability.Always;
        this.parent = necromant;
        super.set_team(necromant._team);
        super.disableAllPhysics();
        this.applyCollisions();
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(1895825408, lifeDuration * this.cd.baseFps, false);
        var cd3: tool.Cooldown = this.cd;
        cd3._setF(1897922560, invulnerabilityDuration * this.cd.baseFps, false);
        super.initLife(99999.0, null);
        super.setAffectS(25, 99999.0);
        super.setAffectS(26, 99999.0);
        super.setAffectS(76, 99999.0);
        this.close(true);
    }

    public override function init(): Void {
        super.init();
        var var9: Bool;
        if (this.hitbox != null) {
            var hitbox2: en.inter.NecromantForceField.Hitbox = this.hitbox;
            var9 = !(hitbox2.life > 0 && !hitbox2.destroyed);
        } else {
            var9 = true;
        }
        if (var9) {
            var hitbox3: en.inter.NecromantForceField.Hitbox = new en.inter.NecromantForceField.Hitbox(this._level, this.cx, this.cy, this);
            hitbox3.init();
            this.hitbox = hitbox3;
        }
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        if (a.isSuccess() && !this.cd.fastCheck.exists(1897922560)) {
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
            var fx2: Fx = this._level.fx;
            var hitbox2: en.inter.NecromantForceField.Hitbox = this.hitbox;
            var var96: Float = hitbox2.cx + hitbox2.xr;
            var hitbox3: en.inter.NecromantForceField.Hitbox = this.hitbox;
            var var106: Float = (hitbox3.cy + hitbox3.yr) * 24.0 - hitbox3.hei * 0.5;
            var dirSourceToTarget2: Int = a.dirSourceToTarget();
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
            var colorMain: Int = 54783;
            var _assetsTile: tool.FxTileCache = assetsFxTile;
            var y: Float = var106;
            var x: Float = var96 * 24.0;
            var dir: Int = dirSourceToTarget2;
            var i: Int = 0;
            var p: HParticle;
            while (i < 20) {
                i++;
                p = fx.allocMid(_assetsTile._fxLineWhite[Std.random(_assetsTile._fxLineWhite.length)], x + rnd(10.0, 20.0) * dir, y + rnd(0.0, 10.0, true), (null : { var __alloc: Int; }));
                var var122: Float;
                var122 = 16777215 >>> 16;
                var var127: Float;
                var127 = ((colorMain >>> 16) - var122) * 1.0;
                var var128: Float;
                var128 = var122 + var127;
                p.r = Std.int((var122 + var127 > 0.0 ? var128 + 0.5 : (var128 < 0.0 ? var128 - 0.5 : 0.0))) / 255.0;
                var var142: Float;
                var142 = 16777215 >>> 8 & 255;
                var var149: Float;
                var149 = var142 + ((colorMain >>> 8 & 255) - var142) * 1.0;
                p.g = Std.int((var149 > 0.0 ? var149 + 0.5 : (var149 < 0.0 ? var149 - 0.5 : 0.0))) / 255.0;
                var var161: Float;
                var161 = 16777215 & 255;
                var var165: Float;
                var165 = ((colorMain & 255) - var161) * 1.0;
                var var166: Float;
                var166 = var161 + var165;
                p.b = Std.int((var161 + var165 > 0.0 ? var166 + 0.5 : (var166 < 0.0 ? var166 - 0.5 : 0.0))) / 255.0;
                var var178: Float;
                var178 = rnd(10.0, 25.0);
                var pY: Float;
                pY = p.y;
                var var180: Float;
                var180 = y - p.y;
                var pX: Float;
                pX = p.x;
                var var183: Float;
                var183 = Math.atan2(var180, x - p.x);
                var var184: Float;
                var184 = Math.cos(var183);
                p.dx = -var184 * var178;
                var var187: Float;
                var187 = Math.sin(var183);
                p.dy = -var187 * var178;
                var pDx: Float;
                pDx = p.dx;
                var var192: Float;
                var192 = Math.atan2(p.dy, p.dx);
                p.rotation = var192;
                p.scaleX = p.scaleY = rnd(1.0, 3.0);
                p.scaleMul = rnd(0.8, 0.95);
                p.set_lifeS(rnd(0.5, 1.0));
                p.frictX = p.frictY = rnd(0.7, 0.9);
            }
            var n: Int = 30;
            var r: Int = 10;
            i = 0;
            while (i < n) {
                i++;
                var ang: Float;
                ang = rnd(0.0, 3.14) * dir;
                var tile: tool.FxTileCache.FxTile;
                if (irnd(0, 4) == 0) {
                    tile = _assetsTile._fxHollowFace[Std.random(_assetsTile._fxHollowFace.length)];
                } else {
                    tile = _assetsTile._fxFace[Std.random(_assetsTile._fxFace.length)];
                }
                var var233: Float;
                var233 = sin(ang);
                var var241: Float;
                var241 = x + var233 * r + rnd(0.0, 5.0, true);
                var var242: Float;
                var242 = cos(ang);
                var var250: Float;
                var250 = y + var242 * r + rnd(0.0, 5.0, true);
                p = fx.allocBg(tile, var241, var250, (null : { var __alloc: Int; }));
                var var258: Float;
                var258 = 16777215 >>> 16;
                var var263: Float;
                var263 = ((colorMain >>> 16) - var258) * 1.0;
                var var264: Float;
                var264 = var258 + var263;
                p.r = Std.int((var258 + var263 > 0.0 ? var264 + 0.5 : (var264 < 0.0 ? var264 - 0.5 : 0.0))) / 255.0;
                var var279: Float;
                var279 = 16777215 >>> 8 & 255;
                var var287: Float;
                var287 = var279 + ((colorMain >>> 8 & 255) - var279) * 1.0;
                p.g = Std.int((var287 > 0.0 ? var287 + 0.5 : (var287 < 0.0 ? var287 - 0.5 : 0.0))) / 255.0;
                var var300: Float;
                var300 = 16777215 & 255;
                var var305: Float;
                var305 = ((colorMain & 255) - var300) * 1.0;
                var var306: Float;
                var306 = var300 + var305;
                p.b = Std.int((var300 + var305 > 0.0 ? var306 + 0.5 : (var306 < 0.0 ? var306 - 0.5 : 0.0))) / 255.0;
                p.scaleX = p.scaleY = rnd(0.5, 0.8);
                p.rotation = rnd(0.0, 6.28);
                p.dr = rnd(0.1, 0.3, true);
                var var330: Float;
                var330 = rnd(5.0, 15.0);
                var pY2: Float;
                pY2 = p.y;
                var var332: Float;
                var332 = y - p.y;
                var pX2: Float;
                pX2 = p.x;
                var var335: Float;
                var335 = Math.atan2(var332, x - p.x);
                var var336: Float;
                var336 = Math.cos(var335);
                p.dx = -var336 * var330;
                var var339: Float;
                var339 = Math.sin(var335);
                p.dy = -var339 * var330;
                p.frictX = p.frictY = rnd(0.88, 0.98);
                p.setFadeS(0.6, 0.0, 0.5);
                p.set_lifeS(rnd(0.25, 0.5));
            }
            var lAudio2: LevelAudio = this._level.lAudio;
            var loadCache2: hxd.res.Sound = (cast hxd.Res.get_loader().loadCache("sfx/enm/enm_necromant_break_barrier.wav", hxd.res.Sound) : hxd.res.Sound);
            var hitbox4: en.inter.NecromantForceField.Hitbox = this.hitbox;
            var hitbox5: en.inter.NecromantForceField.Hitbox = this.hitbox;
            lAudio2.playEventAt(loadCache2, (hitbox4.cx + hitbox4.xr) * 24.0, (hitbox5.cy + hitbox5.yr) * 24.0 - hitbox5.hei * 0.5, null, null, null);
            this.open();
            this.destroy();
        }
    }

    public override function onDistantTrigger(trigger: en.Interactive, by: Entity): Void {
        super.onDistantTrigger(trigger, by);
        if (this.closed) {
            this.open();
        } else {
            this.close(null);
        }
    }

    public function applyCollisions(): Void {
        var cHei2: Int = this.cHei;
        for (d in 0...cHei2) {
            var var6: LevelMap;
            if (this._level == null) {
                var6 = null;
            } else {
                var6 = this._level.map;
            }
            var c: Int;
            c = var6.collisions[this.cx + (this.cy - d) * var6.wid];
            c = c & -3;
            c = (this.closed ? c | 1 : c & -2);
            c = c & -5;
            c = c | 32;
            var var9: LevelMap;
            if (this._level == null) {
                var9 = null;
            } else {
                var9 = this._level.map;
            }
            var9.collisions[this.cx + (this.cy - d) * var9.wid] = c;
        }
    }

    public function open(): Void {
        if (!this.closed) {
            return;
        }
        this.closed = false;
        this.applyCollisions();
        this._level.needReparsePlatforms(new tool.CPoint(this.cx, this.cy));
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
        var fx2: Fx = this._level.fx;
        var assetsFxTile: tool.FxTileCache = Assets.fxTile;
        var ftime2: Float = pr.Game.ME.ftime;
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
        var colorMain: Int = 54783;
        var _assetsTile: tool.FxTileCache = assetsFxTile;
        var ConstGRID: Int = 24;
        var hei: Int = this.cHei * ConstGRID;
        var w: Float = 0.3 * ConstGRID;
        var x: Float = (this.cx + this.xr) * 24.0;
        var y: Float = (this.cy + this.yr) * 24.0;
        var topY: Float = y - hei;
        var var62: Int = floor(hei / ConstGRID);
        for (i in 0...var62) {
            for (teta in 0...6) {
                var tile: tool.FxTileCache.FxTile;
                if (irnd(0, 4) == 0) {
                    tile = _assetsTile._fxHollowFace[Std.random(_assetsTile._fxHollowFace.length)];
                } else {
                    tile = _assetsTile._fxFace[Std.random(_assetsTile._fxFace.length)];
                }
                var p: HParticle;
                p = fx.allocMid(tile, x, y - i * ConstGRID + rnd(0.0, 0.3 * ConstGRID, true), (null : { var __alloc: Int; }));
                p.setFadeS(rnd(0.3, 0.5), 0.0, rnd(0.5, 0.8));
                p.colorAnimS(colorMain, 1118481, rnd(0.2, 0.3));
                p.rotation = 1.57;
                p.dx = (teta % 2 == 0 ? -1 : 1) * 7;
                p.frictX = p.frictY = rnd(0.5, 0.8);
                p.scaleMul = rnd(0.94, 0.96);
                p.scaleX = p.scaleY = rnd(0.3, 0.5);
                p.ds = rnd(0.01, 0.02);
                p.dsFrict = 0.8;
                p.set_lifeS(rnd(0.4, 1.0));
            }
        }
    }

    public function close(feedbacks: Null<Bool> = true): Void {
        if (this.closed) {
            return;
        }
        this.closed = true;
        this.applyCollisions();
        this._level.needReparsePlatforms(new tool.CPoint(this.cx, this.cy));
        if (cast(feedbacks, Bool)) {
            var audioRecv = this._level.lAudio;
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            audioRecv.playEventOn((cast loader.loadCache("sfx/enm/enm_necromancer_barrier.wav", hxd.res.Sound) : hxd.res.Sound), this, null, null, null);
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
            var fx2: Fx = this._level.fx;
            var assetsFxTile: tool.FxTileCache = Assets.fxTile;
            var ftime2: Float = pr.Game.ME.ftime;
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
            var colorMain: Int = 54783;
            var _assetsTile: tool.FxTileCache = assetsFxTile;
            var ConstGRID: Int = 24;
            var hei: Int = this.cHei * ConstGRID;
            var w: Float = 0.3 * ConstGRID;
            var x: Float = (this.cx + this.xr) * 24.0;
            var y: Float = (this.cy + this.yr) * 24.0;
            var topY: Float = y - hei;
            var var72: Int = floor(hei / ConstGRID);
            for (i in 0...var72) {
                var teta: Int;
                teta = 0;
                while (teta < 3) {
                    teta++;
                    var tile: tool.FxTileCache.FxTile;
                    if (irnd(0, 4) == 0) {
                        tile = _assetsTile._fxHollowFace[Std.random(_assetsTile._fxHollowFace.length)];
                    } else {
                        tile = _assetsTile._fxFace[Std.random(_assetsTile._fxFace.length)];
                    }
                    var p: HParticle;
                    p = fx.allocMid(tile, x + ConstGRID * rnd(1.0, 1.5, true), y - i * ConstGRID + rnd(0.0, 0.3 * ConstGRID, true), (null : { var __alloc: Int; }));
                    p.setFadeS(rnd(0.3, 0.5), 0.0, rnd(0.3, 0.6));
                    p.colorAnimS(0, colorMain, rnd(0.2, 0.3));
                    p.rotation = 1.57;
                    p.dx = (x < p.x ? -1 : 1) * 7;
                    p.frictX = p.frictY = 0.75;
                    p.scaleMul = rnd(0.94, 0.96);
                    p.scaleX = p.scaleY = rnd(0.6, 1.0);
                    p.ds = -0.02;
                    p.dsFrict = 0.7;
                    p.set_lifeS(rnd(0.4, 1.0));
                }
            }
        }
    }

    public function get_hero(): en.Hero {
        if (pr.Game.ME != null) {
            return pr.Game.ME.hero;
        }
        return null;
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var var3: Bool;
        if (this.get_hero() != null) {
            var hero: en.Hero = this.get_hero();
            var3 = (hero.cy + hero.yr) * 24.0 <= (this.cy + this.yr) * 24.0;
        } else {
            var3 = false;
        }
        var var8: Bool;
        if (var3) {
            var hero2: en.Hero = this.get_hero();
            var8 = (hero2.cy + hero2.yr) * 24.0 >= super.get_headY() + this.hitbox.hei;
        } else {
            var8 = false;
        }
        if (var8) {
            var hitbox2: en.inter.NecromantForceField.Hitbox = this.hitbox;
            var var154: Float = this.cx + this.xr;
            var hero3: en.Hero = this.get_hero();
            hitbox2.setPosPixel(var154 * 24.0, (hero3.cy + hero3.yr) * 24.0);
        }
        var var12: Bool;
        if (this.parent != null) {
            var parent2: Entity = this.parent;
            var12 = !(parent2.life > 0 && !parent2.destroyed);
        } else {
            var12 = true;
        }
        if (var12 || !this.cd.fastCheck.exists(1895825408)) {
            this.open();
            this.destroy();
        }
        if (this.closed && !this.cd._hasSetF(1006632960, 0.04 * this.cd.baseFps, false)) {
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
            var fx2: Fx = this._level.fx;
            var colorCore: Int = 6306536;
            var assetsFxTile: tool.FxTileCache = Assets.fxTile;
            var var58: tool.FxTileCache.FxTile = assetsFxTile._fxLongChargeLine[Std.random(assetsFxTile._fxLongChargeLine.length)];
            var assetsFxTile2: tool.FxTileCache = Assets.fxTile;
            var var61: tool.FxTileCache.FxTile = assetsFxTile2._fxLightning[Std.random(assetsFxTile2._fxLightning.length)];
            var assetsFxTile3: tool.FxTileCache = Assets.fxTile;
            var var63: tool.FxTileCache.FxTile = assetsFxTile3._fxDotWhite[Std.random(assetsFxTile3._fxDotWhite.length)];
            var assetsFxTile4: tool.FxTileCache = Assets.fxTile;
            var ftime: Float = pr.Game.ME.ftime;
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
            var barrier: en.inter.NecromantForceField = this;
            var colorMain: Int = 54783;
            var fxLongChargeLine: tool.FxTileCache.FxTile = var58;
            var fxLightning: tool.FxTileCache.FxTile = var61;
            var fxDotWhite: tool.FxTileCache.FxTile = var63;
            var _assetsTile: tool.FxTileCache = assetsFxTile4;
            var ConstGRID: Int = 24;
            var hei: Int = barrier.cHei * ConstGRID;
            var w: Float = 0.3 * ConstGRID;
            var x: Float = (barrier.cx + barrier.xr) * 24.0;
            var y: Float = (barrier.cy + barrier.yr) * 24.0;
            var topY: Float = y - hei;
            var time: Float = ftime * 0.06;
            var n: Int = ceil(hei / (6 * ConstGRID));
            var h: Float = hei / n;
            var p: HParticle;
            for (j in 0...n) {
                p = fx.allocTop(fxLongChargeLine, x + -1.0 * w, y - h * 0.5 - j * h, (null : { var __alloc: Int; }));
                var var235: Float;
                var235 = 16777215 >>> 16;
                var var241: Float;
                var241 = var235 + ((colorMain >>> 16) - var235) * 1.0;
                p.r = Std.int((var241 > 0.0 ? var241 + 0.5 : (var241 < 0.0 ? var241 - 0.5 : 0.0))) / 255.0;
                var var255: Float;
                var255 = 16777215 >>> 8 & 255;
                var var262: Float;
                var262 = var255 + ((colorMain >>> 8 & 255) - var255) * 1.0;
                p.g = Std.int((var262 > 0.0 ? var262 + 0.5 : (var262 < 0.0 ? var262 - 0.5 : 0.0))) / 255.0;
                var var274: Float;
                var274 = 16777215 & 255;
                var var279: Float;
                var279 = var274 + ((colorMain & 255) - var274) * 1.0;
                p.b = Std.int((var279 > 0.0 ? var279 + 0.5 : (var279 < 0.0 ? var279 - 0.5 : 0.0))) / 255.0;
                p.setFadeS(rnd(0.2, 0.6), 0.0, rnd(0.1, 0.15));
                p.rotation = 1.57;
                var pT: h2d.Tile;
                pT = p.t;
                p.scaleX = h / p.t.width;
                var pScaleX: Float;
                pScaleX = p.scaleX;
                p.scaleX *= irnd(1, 1, true);
                p.scaleY = rnd(1.0, 2.5);
                p.set_lifeS(rnd(0.03, 0.06));
            }
            for (j in 0...n) {
                p = fx.allocTop(fxLongChargeLine, x + w, y - h * 0.5 - j * h, (null : { var __alloc: Int; }));
                var var333: Float;
                var333 = 16777215 >>> 16;
                var var339: Float;
                var339 = var333 + ((colorMain >>> 16) - var333) * 1.0;
                p.r = Std.int((var339 > 0.0 ? var339 + 0.5 : (var339 < 0.0 ? var339 - 0.5 : 0.0))) / 255.0;
                var var354: Float;
                var354 = 16777215 >>> 8 & 255;
                var var362: Float;
                var362 = var354 + ((colorMain >>> 8 & 255) - var354) * 1.0;
                p.g = Std.int((var362 > 0.0 ? var362 + 0.5 : (var362 < 0.0 ? var362 - 0.5 : 0.0))) / 255.0;
                var var375: Float;
                var375 = 16777215 & 255;
                var var381: Float;
                var381 = var375 + ((colorMain & 255) - var375) * 1.0;
                p.b = Std.int((var381 > 0.0 ? var381 + 0.5 : (var381 < 0.0 ? var381 - 0.5 : 0.0))) / 255.0;
                p.setFadeS(rnd(0.2, 0.6), 0.0, rnd(0.1, 0.15));
                p.rotation = 1.57;
                var pT2: h2d.Tile;
                pT2 = p.t;
                p.scaleX = h / p.t.width;
                var pScaleX2: Float;
                pScaleX2 = p.scaleX;
                p.scaleX *= irnd(1, 1, true);
                p.scaleY = rnd(1.0, 2.5);
                p.set_lifeS(rnd(0.03, 0.06));
            }
            var a: Float;
            for (j in 0...n) {
                p = fx.allocTop(fxLongChargeLine, x + 6.0, y - h * 0.5 - j * h, (null : { var __alloc: Int; }));
                var var438: Float;
                var438 = 16777215 >>> 16;
                var var444: Float;
                var444 = var438 + ((colorMain >>> 16) - var438) * 1.0;
                p.r = Std.int((var444 > 0.0 ? var444 + 0.5 : (var444 < 0.0 ? var444 - 0.5 : 0.0))) / 255.0;
                var var459: Float;
                var459 = 16777215 >>> 8 & 255;
                var var467: Float;
                var467 = var459 + ((colorMain >>> 8 & 255) - var459) * 1.0;
                p.g = Std.int((var467 > 0.0 ? var467 + 0.5 : (var467 < 0.0 ? var467 - 0.5 : 0.0))) / 255.0;
                var var480: Float;
                var480 = 16777215 & 255;
                var var486: Float;
                var486 = var480 + ((colorMain & 255) - var480) * 1.0;
                p.b = Std.int((var486 > 0.0 ? var486 + 0.5 : (var486 < 0.0 ? var486 - 0.5 : 0.0))) / 255.0;
                p.a = 0.1;
                p.rotation = 1.57;
                var pT3: h2d.Tile;
                pT3 = p.t;
                p.scaleX = h / p.t.width;
                var pScaleX3: Float;
                pScaleX3 = p.scaleX;
                p.scaleX *= irnd(1, 1, true);
                var pT4: h2d.Tile;
                pT4 = p.t;
                p.scaleY = w / p.t.height * 6.0;
                p.set_lifeS(rnd(0.03, 0.06));
            }
            var rx: Float = w - 2.0;
            var barrierCHei: Int = barrier.cHei;
            var i: Int;
            for (h1 in 0...barrierCHei) {
                time *= 2.0;
                n = irnd(2, 4);
                for (i in 0...n) {
                    if (i == 0 && h1 == 0 || i == n - 1 && h1 == barrier.cHei - 1) {
                        continue;
                    }
                    var tile: tool.FxTileCache.FxTile;
                    if (irnd(0, 4) == 0) {
                        var var538: Array<tool.FxTileCache.FxTile>;
                        var538 = cast _assetsTile._fxHollowFace;
                        tile = _assetsTile._fxHollowFace[Std.random(_assetsTile._fxHollowFace.length)];
                    } else {
                        var var545: Array<tool.FxTileCache.FxTile>;
                        var545 = cast _assetsTile._fxFace;
                        tile = _assetsTile._fxFace[Std.random(_assetsTile._fxFace.length)];
                    }
                    var lightningY: Float;
                    lightningY = y - h1 * ConstGRID - i * (ConstGRID / (n - 1));
                    p = fx.allocTop(tile, x + rx * cos(time), lightningY, (null : { var __alloc: Int; }));
                    var var571: Float;
                    var571 = 16777215 >>> 16;
                    var var577: Float;
                    var577 = var571 + ((colorMain >>> 16) - var571) * 1.0;
                    p.r = Std.int((var577 > 0.0 ? var577 + 0.5 : (var577 < 0.0 ? var577 - 0.5 : 0.0))) / 255.0;
                    var var592: Float;
                    var592 = 16777215 >>> 8 & 255;
                    var var600: Float;
                    var600 = var592 + ((colorMain >>> 8 & 255) - var592) * 1.0;
                    p.g = Std.int((var600 > 0.0 ? var600 + 0.5 : (var600 < 0.0 ? var600 - 0.5 : 0.0))) / 255.0;
                    var var612: Float;
                    var612 = 16777215 & 255;
                    var var617: Float;
                    var617 = var612 + ((colorMain & 255) - var612) * 1.0;
                    p.b = Std.int((var617 > 0.0 ? var617 + 0.5 : (var617 < 0.0 ? var617 - 0.5 : 0.0))) / 255.0;
                    p.setFadeS(rnd(0.3, 0.4) * (0.1 + 0.9 * sin(3.14 * i / (n - 1))), rnd(0.1, 0.3), rnd(0.2, 0.5));
                    var pMaxAlpha: Float;
                    pMaxAlpha = p.maxAlpha;
                    var var657: Float;
                    var657 = p.maxAlpha * (0.7 + 0.3 * sin(time));
                    if (var657 < p.a) {
                        p.a = var657;
                    }
                    p.maxAlpha = var657;
                    p.rotation = rnd(0.0, 6.28);
                    p.scaleY = rnd(0.5, 0.8) * (0.7 + 0.3 * sin(time));
                    p.scaleX = rnd(0.3, 0.5);
                    p.set_lifeS(rnd(0.1, 0.2));
                }
            }
            i = 0;
            while (i < 8) {
                i++;
                p = fx.allocTop(fxDotWhite, x - 1.0 + irnd(1, 1, true) * w, y - rnd(30.0, hei - 30), (null : { var __alloc: Int; }));
                var var705: Float;
                var705 = 16777215 >>> 16;
                var var711: Float;
                var711 = var705 + ((colorMain >>> 16) - var705) * 1.0;
                p.r = Std.int((var711 > 0.0 ? var711 + 0.5 : (var711 < 0.0 ? var711 - 0.5 : 0.0))) / 255.0;
                var var726: Float;
                var726 = 16777215 >>> 8 & 255;
                var var734: Float;
                var734 = var726 + ((colorMain >>> 8 & 255) - var726) * 1.0;
                p.g = Std.int((var734 > 0.0 ? var734 + 0.5 : (var734 < 0.0 ? var734 - 0.5 : 0.0))) / 255.0;
                var var747: Float;
                var747 = 16777215 & 255;
                var var753: Float;
                var753 = var747 + ((colorMain & 255) - var747) * 1.0;
                p.b = Std.int((var753 > 0.0 ? var753 + 0.5 : (var753 < 0.0 ? var753 - 0.5 : 0.0))) / 255.0;
                p.dy = -rnd(0.0, 4.0);
                p.frictX = p.frictY = rnd(0.85, 0.9);
                p.set_lifeS(rnd(0.03, 0.1));
            }
            p = fx.allocTop(fxLightning, x + rnd(0.0, 10.0, true), y, (null : { var __alloc: Int; }));
            var var789: Float = 16777215 >>> 16;
            var var795: Float = var789 + ((colorMain >>> 16) - var789) * 1.0;
            p.r = Std.int((var795 > 0.0 ? var795 + 0.5 : (var795 < 0.0 ? var795 - 0.5 : 0.0))) / 255.0;
            var var810: Float = 16777215 >>> 8 & 255;
            var var818: Float = var810 + ((colorMain >>> 8 & 255) - var810) * 1.0;
            p.g = Std.int((var818 > 0.0 ? var818 + 0.5 : (var818 < 0.0 ? var818 - 0.5 : 0.0))) / 255.0;
            var var831: Float = 16777215 & 255;
            var var837: Float = var831 + ((colorMain & 255) - var831) * 1.0;
            p.b = Std.int((var837 > 0.0 ? var837 + 0.5 : (var837 < 0.0 ? var837 - 0.5 : 0.0))) / 255.0;
            var var850: Float = rnd(0.6, 0.9);
            if (var850 < p.a) {
                p.a = var850;
            }
            p.maxAlpha = var850;
            p.alphaFlicker = 0.5;
            p.scaleX = rnd(0.6, 0.8, true);
            p.scaleY = rnd(0.3, 0.5, true);
            p.scaleMul = rnd(0.94, 0.97);
            p.set_lifeS(rnd(0.03, 0.06));
            p = fx.allocTop(fxLightning, x + rnd(0.0, 10.0, true), y, (null : { var __alloc: Int; }));
            var var882: Float = 16777215 >>> 16;
            var var888: Float = var882 + ((colorMain >>> 16) - var882) * 1.0;
            p.r = Std.int((var888 > 0.0 ? var888 + 0.5 : (var888 < 0.0 ? var888 - 0.5 : 0.0))) / 255.0;
            var var903: Float = 16777215 >>> 8 & 255;
            var var911: Float = var903 + ((colorMain >>> 8 & 255) - var903) * 1.0;
            p.g = Std.int((var911 > 0.0 ? var911 + 0.5 : (var911 < 0.0 ? var911 - 0.5 : 0.0))) / 255.0;
            var var924: Float = 16777215 & 255;
            var var930: Float = var924 + ((colorMain & 255) - var924) * 1.0;
            p.b = Std.int((var930 > 0.0 ? var930 + 0.5 : (var930 < 0.0 ? var930 - 0.5 : 0.0))) / 255.0;
            var var943: Float = rnd(0.6, 0.9);
            if (var943 < p.a) {
                p.a = var943;
            }
            p.maxAlpha = var943;
            p.alphaFlicker = 0.5;
            p.scaleX = rnd(0.6, 0.8, true);
            p.scaleY = rnd(0.3, 0.5, true);
            p.scaleMul = rnd(0.94, 0.97);
            p.set_lifeS(rnd(0.03, 0.06));
            i = 0;
            var d: Float;
            var s: Float;
            while (i < 4) {
                i++;
                d = rnd(0.0, 1.0);
                var var975: Float;
                var975 = x + d * 40.0 * irnd(1, 1, true);
                p = fx.allocTop(fxDotWhite, var975, y + rnd(-5.0, 10.0), (null : { var __alloc: Int; }));
                p.setFadeS(rnd(0.6, 1.0), rnd(0.1, 0.2), rnd(0.1, 0.2));
                var var1000: Float;
                var1000 = 16777215 >>> 16;
                var var1006: Float;
                var1006 = var1000 + ((colorMain >>> 16) - var1000) * 1.0;
                p.r = Std.int((var1006 > 0.0 ? var1006 + 0.5 : (var1006 < 0.0 ? var1006 - 0.5 : 0.0))) / 255.0;
                var var1021: Float;
                var1021 = 16777215 >>> 8 & 255;
                var var1029: Float;
                var1029 = var1021 + ((colorMain >>> 8 & 255) - var1021) * 1.0;
                p.g = Std.int((var1029 > 0.0 ? var1029 + 0.5 : (var1029 < 0.0 ? var1029 - 0.5 : 0.0))) / 255.0;
                var var1042: Float;
                var1042 = 16777215 & 255;
                var var1048: Float;
                var1048 = var1042 + ((colorMain & 255) - var1042) * 1.0;
                p.b = Std.int((var1048 > 0.0 ? var1048 + 0.5 : (var1048 < 0.0 ? var1048 - 0.5 : 0.0))) / 255.0;
                var var1062: Float;
                var1062 = rnd(2.0, 3.0) * d;
                var pY: Float;
                pY = p.y;
                var var1064: Float;
                var1064 = y - p.y;
                var pX: Float;
                pX = p.x;
                var var1067: Float;
                var1067 = Math.atan2(var1064, x - p.x);
                var var1068: Float;
                var1068 = Math.cos(var1067);
                p.dx = var1068 * var1062;
                var var1070: Float;
                var1070 = Math.sin(var1067);
                p.dy = var1070 * var1062;
                var pY2: Float;
                pY2 = p.y;
                var var1075: Float;
                var1075 = y - 100.0 - p.y;
                var pX2: Float;
                pX2 = p.x;
                a = atan2(var1075, x - p.x);
                s = rnd(0.15, 0.3) * (1.0 - d);
                var var1084: Float;
                var1084 = sin(a);
                p.gy = var1084 * s;
                p.frictX = p.frictY = rnd(0.8, 0.9);
                p.set_lifeS(rnd(0.4, 1.0));
            }
            p = fx.allocTop(fxLightning, x + rnd(0.0, 10.0, true), topY, (null : { var __alloc: Int; }));
            var var1107: Float = 16777215 >>> 16;
            var var1113: Float = var1107 + ((colorMain >>> 16) - var1107) * 1.0;
            p.r = Std.int((var1113 > 0.0 ? var1113 + 0.5 : (var1113 < 0.0 ? var1113 - 0.5 : 0.0))) / 255.0;
            var var1128: Float = 16777215 >>> 8 & 255;
            var var1136: Float = var1128 + ((colorMain >>> 8 & 255) - var1128) * 1.0;
            p.g = Std.int((var1136 > 0.0 ? var1136 + 0.5 : (var1136 < 0.0 ? var1136 - 0.5 : 0.0))) / 255.0;
            var var1149: Float = 16777215 & 255;
            var var1155: Float = var1149 + ((colorMain & 255) - var1149) * 1.0;
            p.b = Std.int((var1155 > 0.0 ? var1155 + 0.5 : (var1155 < 0.0 ? var1155 - 0.5 : 0.0))) / 255.0;
            var var1168: Float = rnd(0.6, 0.9);
            if (var1168 < p.a) {
                p.a = var1168;
            }
            p.maxAlpha = var1168;
            p.alphaFlicker = 0.5;
            p.scaleX = rnd(0.6, 0.8, true);
            p.scaleY = rnd(0.3, 0.5, true);
            p.scaleMul = rnd(0.94, 0.97);
            p.set_lifeS(rnd(0.03, 0.06));
            p = fx.allocTop(fxLightning, x + rnd(0.0, 10.0, true), topY, (null : { var __alloc: Int; }));
            var var1200: Float = 16777215 >>> 16;
            var var1206: Float = var1200 + ((colorMain >>> 16) - var1200) * 1.0;
            p.r = Std.int((var1206 > 0.0 ? var1206 + 0.5 : (var1206 < 0.0 ? var1206 - 0.5 : 0.0))) / 255.0;
            var var1221: Float = 16777215 >>> 8 & 255;
            var var1229: Float = var1221 + ((colorMain >>> 8 & 255) - var1221) * 1.0;
            p.g = Std.int((var1229 > 0.0 ? var1229 + 0.5 : (var1229 < 0.0 ? var1229 - 0.5 : 0.0))) / 255.0;
            var var1242: Float = 16777215 & 255;
            var var1248: Float = var1242 + ((colorMain & 255) - var1242) * 1.0;
            p.b = Std.int((var1248 > 0.0 ? var1248 + 0.5 : (var1248 < 0.0 ? var1248 - 0.5 : 0.0))) / 255.0;
            var var1261: Float = rnd(0.6, 0.9);
            if (var1261 < p.a) {
                p.a = var1261;
            }
            p.maxAlpha = var1261;
            p.alphaFlicker = 0.5;
            p.scaleX = rnd(0.6, 0.8, true);
            p.scaleY = rnd(0.3, 0.5, true);
            p.scaleMul = rnd(0.94, 0.97);
            p.set_lifeS(rnd(0.03, 0.06));
            i = 0;
            while (i < 4) {
                i++;
                d = rnd(0.0, 1.0);
                var var1293: Float;
                var1293 = x + d * 40.0 * irnd(1, 1, true);
                p = fx.allocTop(fxDotWhite, var1293, topY + rnd(-10.0, 5.0), (null : { var __alloc: Int; }));
                p.setFadeS(rnd(0.6, 1.0), rnd(0.1, 0.2), rnd(0.1, 0.2));
                var var1318: Float;
                var1318 = 16777215 >>> 16;
                var var1324: Float;
                var1324 = var1318 + ((colorMain >>> 16) - var1318) * 1.0;
                p.r = Std.int((var1324 > 0.0 ? var1324 + 0.5 : (var1324 < 0.0 ? var1324 - 0.5 : 0.0))) / 255.0;
                var var1339: Float;
                var1339 = 16777215 >>> 8 & 255;
                var var1347: Float;
                var1347 = var1339 + ((colorMain >>> 8 & 255) - var1339) * 1.0;
                p.g = Std.int((var1347 > 0.0 ? var1347 + 0.5 : (var1347 < 0.0 ? var1347 - 0.5 : 0.0))) / 255.0;
                var var1360: Float;
                var1360 = 16777215 & 255;
                var var1366: Float;
                var1366 = var1360 + ((colorMain & 255) - var1360) * 1.0;
                p.b = Std.int((var1366 > 0.0 ? var1366 + 0.5 : (var1366 < 0.0 ? var1366 - 0.5 : 0.0))) / 255.0;
                var var1380: Float;
                var1380 = rnd(2.0, 3.0) * d;
                var pY3: Float;
                pY3 = p.y;
                var var1382: Float;
                var1382 = topY - p.y;
                var pX3: Float;
                pX3 = p.x;
                var var1385: Float;
                var1385 = Math.atan2(var1382, x - p.x);
                var var1386: Float;
                var1386 = Math.cos(var1385);
                p.dx = var1386 * var1380;
                var var1388: Float;
                var1388 = Math.sin(var1385);
                p.dy = var1388 * var1380;
                var pY4: Float;
                pY4 = p.y;
                var var1393: Float;
                var1393 = topY - 100.0 - p.y;
                var pX4: Float;
                pX4 = p.x;
                a = atan2(var1393, x - p.x);
                s = rnd(0.15, 0.3) * (1.0 - d);
                var var1402: Float;
                var1402 = sin(a);
                p.gy = -var1402 * s;
                p.frictX = p.frictY = rnd(0.8, 0.9);
                p.set_lifeS(rnd(0.4, 1.0));
            }
        }
    }

    public override function destroy(): Void {
        super.destroy();
        if (this.hitbox != null) {
            this.hitbox.destroy();
            this.hitbox = null;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.NecromantForceField.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.NecromantForceField.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var var3: Int = (this.closed ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var3;
        var cHei2: Int = this.cHei;
        if (cHei2 >= 0 && cHei2 < 128) {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out3.b);
            var pos3: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos3 + 1;
            b3[pos3] = cHei2;
        } else {
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                (@:privateAccess out4.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out4.b);
            var pos4: Int = (@:privateAccess out4.pos);
            @:privateAccess out4.pos = pos4 + 1;
            b4[pos4] = 128;
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
                (@:privateAccess out5.__expand(0));
            }
            (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), cHei2);
            @:privateAccess out5.pos += 4;
        }
        __ctx.addKnownRef(this.hitbox);
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("closed");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("cHei");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("hitbox");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.inter.Hitbox"));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.NecromantForceField.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.closed = __ctx.input.get(__ctx.inPos++) != 0;
        var var19: Int = __ctx.input.get(__ctx.inPos++);
        if (var19 == 128) {
            var19 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.cHei = var19;
        this.hitbox = (cast __ctx.getRef(en.inter.NecromantForceField.Hitbox, en.inter.NecromantForceField.Hitbox.__clid) : en.inter.NecromantForceField.Hitbox);
    }
}
