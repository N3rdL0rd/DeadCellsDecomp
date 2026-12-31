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
    @:generated public static var __eclids: Array<Int> = [41882, 38538];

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
        var flag: Bool;
        if (this.parent != null) {
            var parent: Entity = this.parent;
            flag = parent.life > 0 && !parent.destroyed;
        } else {
            flag = false;
        }
        if (flag) {
            this.parent.applyAttackResult(a);
        }
    }

    public override function destroy(): Void {
        super.destroy();
        if (this.parent != null) {
            this.parent = null;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.NecromantForceField.Hitbox.__eclids;
    }
}

class NecromantForceField extends en.Interactive {
    public static var __eclids: Array<Int> = [41301, 47977, 38538];

    @:s public var closed: Bool;
    @:s public var cHei: Int;
    @:s public var hitbox: en.inter.NecromantForceField.Hitbox;

    public function new(lvl: pr.Level, x: Int, y: Int, necromant: en.mob.Necromant, lifeDuration: Float, invulnerabilityDuration: Float) {
        super(lvl, x, y);
        this.closed = false;
        this.radius = 12.0;
        this.cHei = 1;
        while (true) {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            var cx2: Int;
            cx2 = this.cx;
            var n: Int;
            n = this.cy - this.cHei;
            if (levelMap.hasColl(cx2, n)) {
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
        var flag: Bool;
        if (this.hitbox != null) {
            var hitbox2: en.inter.NecromantForceField.Hitbox = this.hitbox;
            flag = !(hitbox2.life > 0 && !hitbox2.destroyed);
        } else {
            flag = true;
        }
        if (flag) {
            var hitbox3: en.inter.NecromantForceField.Hitbox = new en.inter.NecromantForceField.Hitbox(this._level, this.cx, this.cy, this);
            hitbox3.init();
            this.hitbox = hitbox3;
        }
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        inline function colorizeWhite(p: HParticle, c: Int): Void {
            var ratio: Float = 1.0;
            var r: Float = ((16777215 : UInt) >>> 16 : UInt);
            var r2: Float = r + ((c >>> 16 : UInt) - r) * ratio;
            p.r = Std.int((r2 > 0.0 ? r2 + 0.5 : (r2 < 0.0 ? r2 - 0.5 : 0.0))) / 255.0;
            var g: Float = ((16777215 : UInt) >>> 8 & 255 : UInt);
            var g2: Float = g + ((c >>> 8 & 255 : UInt) - g) * ratio;
            p.g = Std.int((g2 > 0.0 ? g2 + 0.5 : (g2 < 0.0 ? g2 - 0.5 : 0.0))) / 255.0;
            var b: Float = ((16777215 : UInt) & 255 : UInt);
            var b2: Float = b + ((c & 255 : UInt) - b) * ratio;
            p.b = Std.int((b2 > 0.0 ? b2 + 0.5 : (b2 < 0.0 ? b2 - 0.5 : 0.0))) / 255.0;
        }
        if (a.isSuccess() && !this.cd.fastCheck.exists(1897922560)) {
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
            var pow = Math.pow;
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
            var fx2: Fx = this._level.fx;
            var hitbox2: en.inter.NecromantForceField.Hitbox = this.hitbox;
            var value: Float = (hitbox2.cx + hitbox2.xr) * 24.0;
            var hitbox3: en.inter.NecromantForceField.Hitbox = this.hitbox;
            var value2: Float = (hitbox3.cy + hitbox3.yr) * 24.0 - hitbox3.hei * 0.5;
            var dirSourceToTarget: Int = a.dirSourceToTarget();
            var assetsFxTile: tool.FxTileCache = Assets.fxTile;
            var colorMain: Int = 54783;
            var clamp: ((Float, Float, Float) -> Float) = MLib.fclamp;
            var ceil: ((Float) -> Int) = MLib.ceil;
            var brightnessInt: ((Int, Float) -> Int) = Color.brightnessInt;
            var atan2: ((Float, Float) -> Float) = Math.atan2;
            var abs: ((Float) -> Float) = MLib.fabs;
            var PIHALF: Float = 1.5707963267948966;
            var PI2: Float = 6.283185307179586;
            var PI: Float = 3.141592653589793;
            var GRID: Int = 24;
            var colorMain2: Fx = fx2;
            var _assetsTile: tool.FxTileCache = assetsFxTile;
            var y: Float = value2;
            var x: Float = value;
            var dir: Int = dirSourceToTarget;
            var i: Int = 0;
            var p: HParticle;
            while (i < 20) {
                i++;
                p = colorMain2.allocMid(_assetsTile._fxLineWhite[Std.random(_assetsTile._fxLineWhite.length)], x + rnd(10.0, 20.0) * dir, y + rnd(0.0, 10.0, true), (null : { var __alloc: Int; }));
                colorizeWhite(p, colorMain);
                var rnd2: Float = rnd(10.0, 25.0);
                var value3: Float = Math.atan2((y - p.y : Float), x - p.x);
                p.dx = -(Math.cos(value3) : Float) * rnd2;
                p.dy = -(Math.sin(value3) : Float) * rnd2;
                p.rotation = (Math.atan2(p.dy, p.dx) : Float);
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
                var ang: Float = rnd(0.0, 3.14) * dir;
                var tile = (irnd(0, 4) == 0 ? _assetsTile._fxHollowFace[Std.random(_assetsTile._fxHollowFace.length)] : _assetsTile._fxFace[Std.random(_assetsTile._fxFace.length)]);
                p = colorMain2.allocBg(tile, (x + (sin(ang) : Float) * r + rnd(0.0, 5.0, true) : Float), (y + (cos(ang) : Float) * r + rnd(0.0, 5.0, true) : Float), (null : { var __alloc: Int; }));
                colorizeWhite(p, colorMain);
                p.scaleX = p.scaleY = rnd(0.5, 0.8);
                p.rotation = rnd(0.0, 6.28);
                p.dr = rnd(0.1, 0.3, true);
                var rnd3: Float = rnd(5.0, 15.0);
                var value4: Float = Math.atan2((y - p.y : Float), x - p.x);
                p.dx = -(Math.cos(value4) : Float) * rnd3;
                p.dy = -(Math.sin(value4) : Float) * rnd3;
                p.frictX = p.frictY = rnd(0.88, 0.98);
                p.setFadeS(0.6, 0.0, 0.5);
                p.set_lifeS(rnd(0.25, 0.5));
            }
            var lAudio: LevelAudio = this._level.lAudio;
            var loadCache: hxd.res.Sound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/enm_necromant_break_barrier.wav", hxd.res.Sound); }) : hxd.res.Sound);
            var hitbox4: en.inter.NecromantForceField.Hitbox = this.hitbox;
            var hitbox5: en.inter.NecromantForceField.Hitbox = this.hitbox;
            lAudio.playEventAt(loadCache, (hitbox4.cx + hitbox4.xr) * 24.0, (hitbox5.cy + hitbox5.yr) * 24.0 - hitbox5.hei * 0.5, null, null, null);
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
        var cHei: Int = this.cHei;
        for (d in 0...cHei) {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            var c: Int;
            c = levelMap.collisions[this.cx + (this.cy - d) * levelMap.wid];
            c = c & -3;
            c = (this.closed ? c | 1 : c & -2);
            c = c & -5;
            c = c | 32;
            var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
            levelMap2.collisions[this.cx + (this.cy - d) * levelMap2.wid] = c;
        }
    }

    public function open(): Void { if (!this.closed) return; this.closed = false; this.applyCollisions(); this._level.needReparsePlatforms(new tool.CPoint(this.cx, this.cy)); var wrap: ((Float, Float, Float) -> Float) = MLib.fwrap; var sqrt: ((Float) -> Float) = Math.sqrt; var sin: ((Float) -> Float) = Math.sin; var signMod: ((Float, Float) -> Float) = MLib.hMod; var sign: ((Float) -> Int) = MLib.sign; var round: ((Float) -> Int) = MLib.round; var rnd: ((Float, Float, ?Bool) -> Float) = Lib.rnd; var randRange: ((Float, Float, (Void -> Float)) -> Float) = MLib.frandRange; var rand: ((Null<Int>, (Void -> Float)) -> Int) = MLib.rand; var rad: ((Float) -> Float) = MLib.toRad; var pow: ((Float, Float) -> Float) = Math.pow; var mod: ((Float, Float) -> Float) = MLib.sMod; var min: ((Float, Float) -> Float) = MLib.fmin; var max: ((Float, Float) -> Float) = MLib.fmax; var lerpColor: ((Int, Int, Float) -> Int) = Color.interpolateInt; var lerp: ((Float, Float, Float) -> Float) = MLib.lerp; var isNaN: ((Float) -> Bool) = Math.isNaN; var isEven: ((Int) -> Bool) = MLib.isEven; var irnd: ((Int, Int, ?Bool) -> Int) = Lib.irnd; var int: ((Int) -> Int) = (v) -> v; var imin: ((Int, Int) -> Int) = MLib.min; var floor: ((Float) -> Int) = MLib.floor; var distGx: ((Float, Float, Float, Float) -> Float) = MathEx.dist; var distBetween: ((Float, Float, Float, Float) -> Float) = Lib.distance; var dist: ((Float, Float) -> Float) = MLib.dist2Sq; var deg: ((Float) -> Float) = MLib.toDeg; var cos: ((Float) -> Float) = Math.cos; var fx2: Fx = this._level.fx; var colorMain0: Int = 54783; var colorUnused: Int = 6306536; var assetsFxTile: tool.FxTileCache = Assets.fxTile; var ftime: Float = pr.Game.ME.ftime; var clamp: ((Float, Float, Float) -> Float) = MLib.fclamp; var ceil: ((Float) -> Int) = MLib.ceil; var brightnessInt: ((Int, Float) -> Int) = Color.brightnessInt; var atan2: ((Float, Float) -> Float) = Math.atan2; var abs: ((Float) -> Float) = MLib.fabs; var PIHALF: Float = 1.5707963267948966; var PI2: Float = 6.283185307179586; var PI: Float = 3.141592653589793; var GRID: Int = 24; var fx: Fx = fx2; var colorMain: Int = colorMain0; var _assetsTile: tool.FxTileCache = assetsFxTile; var ConstGRID: Int = 24; var barrier: en.inter.NecromantForceField = this; var hei: Int = barrier.cHei * ConstGRID; var w: Float = 0.3 * ConstGRID; var x: Float = (barrier.cx + barrier.xr) * 24.0; var y: Float = (barrier.cy + barrier.yr) * 24.0; var topY: Float = y - hei; for (i in 0...floor(hei / ConstGRID)) { for (teta in 0...6) { var tile: tool.FxTileCache.FxTile = (irnd(0, 4) == 0 ? _assetsTile._fxHollowFace[Std.random(_assetsTile._fxHollowFace.length)] : _assetsTile._fxFace[Std.random(_assetsTile._fxFace.length)]); var p: HParticle; p = fx.allocMid(tile, x, y - i * ConstGRID + rnd(0.0, 0.3 * ConstGRID, true), (null : { var __alloc: Int; })); p.setFadeS(rnd(0.3, 0.5), 0.0, rnd(0.5, 0.8)); p.colorAnimS(colorMain, 1118481, rnd(0.2, 0.3)); p.rotation = 1.57; p.dx = (teta % 2 == 0 ? -1 : 1) * 7; p.frictX = p.frictY = rnd(0.5, 0.8); p.scaleMul = rnd(0.94, 0.96); p.scaleX = p.scaleY = rnd(0.3, 0.5); p.ds = rnd(0.01, 0.02); p.dsFrict = 0.8; p.set_lifeS(rnd(0.4, 1.0)); } } }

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
            var fx2: Fx = this._level.fx;
            var assetsFxTile: tool.FxTileCache = Assets.fxTile;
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
            var colorMain: Int = 54783;
            var _assetsTile: tool.FxTileCache = assetsFxTile;
            var ConstGRID: Int = 24;
            var barrier: en.inter.NecromantForceField = this;
            var hei: Int = barrier.cHei * ConstGRID;
            var w: Float = 0.3 * ConstGRID;
            var x: Float = (barrier.cx + barrier.xr) * 24.0;
            var y: Float = (barrier.cy + barrier.yr) * 24.0;
            var topY: Float = y - hei;
            for (i in 0...floor(hei / ConstGRID)) {
                var teta: Int;
                teta = 0;
                while (teta < 3) {
                    teta++;
                    var tile: tool.FxTileCache.FxTile = (irnd(0, 4) == 0 ? _assetsTile._fxHollowFace[Std.random(_assetsTile._fxHollowFace.length)] : _assetsTile._fxFace[Std.random(_assetsTile._fxFace.length)]);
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
        inline function colorizeWhite(p: HParticle, c: Int): Void {
            var ratio: Float = 1.0;
            var r: Float = ((16777215 : UInt) >>> 16 : UInt);
            var r2: Float = r + ((c >>> 16 : UInt) - r) * ratio;
            p.r = Std.int((r2 > 0.0 ? r2 + 0.5 : (r2 < 0.0 ? r2 - 0.5 : 0.0))) / 255.0;
            var g: Float = ((16777215 : UInt) >>> 8 & 255 : UInt);
            var g2: Float = g + ((c >>> 8 & 255 : UInt) - g) * ratio;
            p.g = Std.int((g2 > 0.0 ? g2 + 0.5 : (g2 < 0.0 ? g2 - 0.5 : 0.0))) / 255.0;
            var b: Float = ((16777215 : UInt) & 255 : UInt);
            var b2: Float = b + ((c & 255 : UInt) - b) * ratio;
            p.b = Std.int((b2 > 0.0 ? b2 + 0.5 : (b2 < 0.0 ? b2 - 0.5 : 0.0))) / 255.0;
        }
        super.fixedUpdate();
        var flag: Bool;
        if (this.get_hero() != null) {
            var hero: en.Hero = this.get_hero();
            flag = (hero.cy + hero.yr) * 24.0 <= (this.cy + this.yr) * 24.0;
        } else {
            flag = false;
        }
        var flag2: Bool;
        if (flag) {
            var hero2: en.Hero = this.get_hero();
            flag2 = (hero2.cy + hero2.yr) * 24.0 >= super.get_headY() + this.hitbox.hei;
        } else {
            flag2 = false;
        }
        if (flag2) {
            this.hitbox.setPosPixel((this.cx + this.xr) * 24.0, ({ var hero3: en.Hero = this.get_hero(); (hero3.cy + hero3.yr) * 24.0; }));
        }
        var flag3: Bool;
        if (this.parent != null) {
            var parent: Entity = this.parent;
            flag3 = !(parent.life > 0 && !parent.destroyed);
        } else {
            flag3 = true;
        }
        if (flag3 || !this.cd.fastCheck.exists(1895825408)) {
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
            var fx2: Fx = this._level.fx;
            var colorMain: Int = 54783;
            var colorCore: Int = 6306536;
            var assetsFxTile: tool.FxTileCache = Assets.fxTile;
            var fxLongChargeLine2: tool.FxTileCache.FxTile = assetsFxTile._fxLongChargeLine[Std.random(assetsFxTile._fxLongChargeLine.length)];
            var assetsFxTile2: tool.FxTileCache = Assets.fxTile;
            var fxLightning2: tool.FxTileCache.FxTile = assetsFxTile2._fxLightning[Std.random(assetsFxTile2._fxLightning.length)];
            var assetsFxTile3: tool.FxTileCache = Assets.fxTile;
            var fxDotWhite2: tool.FxTileCache.FxTile = assetsFxTile3._fxDotWhite[Std.random(assetsFxTile3._fxDotWhite.length)];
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
            var barrier2: Fx = fx2;
            var colorMain2: en.inter.NecromantForceField = this;
            var fxLongChargeLine: tool.FxTileCache.FxTile = fxLongChargeLine2;
            var fxLightning: tool.FxTileCache.FxTile = fxLightning2;
            var fxDotWhite: tool.FxTileCache.FxTile = fxDotWhite2;
            var _assetsTile: tool.FxTileCache = assetsFxTile4;
            var ConstGRID: Int = 24;
            var hei: Int = colorMain2.cHei * ConstGRID;
            var w: Float = 0.3 * ConstGRID;
            var x: Float = (colorMain2.cx + colorMain2.xr) * 24.0;
            var y: Float = (colorMain2.cy + colorMain2.yr) * 24.0;
            var topY: Float = y - hei;
            var time: Float = ftime * 0.06;
            var n: Int = ceil(hei / (6 * ConstGRID));
            var h: Float = hei / n;
            for (j in 0...n) {
                var p: HParticle = barrier2.allocTop(fxLongChargeLine, x + -1.0 * w, y - h * 0.5 - j * h, (null : { var __alloc: Int; }));
                colorizeWhite(p, colorMain);
                p.setFadeS(rnd(0.2, 0.6), 0.0, rnd(0.1, 0.15));
                p.rotation = 1.57;
                p.scaleX = h / p.t.width;
                p.scaleX *= irnd(1, 1, true);
                p.scaleY = rnd(1.0, 2.5);
                p.set_lifeS(rnd(0.03, 0.06));
            }
            for (j in 0...n) {
                var p: HParticle = barrier2.allocTop(fxLongChargeLine, x + w, y - h * 0.5 - j * h, (null : { var __alloc: Int; }));
                colorizeWhite(p, colorMain);
                p.setFadeS(rnd(0.2, 0.6), 0.0, rnd(0.1, 0.15));
                p.rotation = 1.57;
                p.scaleX = h / p.t.width;
                p.scaleX *= irnd(1, 1, true);
                p.scaleY = rnd(1.0, 2.5);
                p.set_lifeS(rnd(0.03, 0.06));
            }
            for (j in 0...n) {
                var p: HParticle = barrier2.allocTop(fxLongChargeLine, x + 6.0, y - h * 0.5 - j * h, (null : { var __alloc: Int; }));
                colorizeWhite(p, colorMain);
                p.a = 0.1;
                p.rotation = 1.57;
                p.scaleX = h / p.t.width;
                p.scaleX *= irnd(1, 1, true);
                p.scaleY = w / p.t.height * 6.0;
                p.set_lifeS(rnd(0.03, 0.06));
            }
            var rx: Float = w - 2.0;
            var i: Int;
            for (h in 0...colorMain2.cHei) {
                var time: Float = time * 2.0;
                var n: Int = irnd(2, 4);
                for (i in 0...n) {
                    if (i == 0 && h == 0) {
                        continue;
                    }
                    if (i == n - 1 && h == colorMain2.cHei - 1) {
                        continue;
                    }
                    var tile: tool.FxTileCache.FxTile;
                    if (irnd(0, 4) == 0) {
                        tile = _assetsTile._fxHollowFace[Std.random(_assetsTile._fxHollowFace.length)];
                    } else {
                        tile = _assetsTile._fxFace[Std.random(_assetsTile._fxFace.length)];
                    }
                    var p: HParticle = barrier2.allocTop(tile, x + rx * cos(time), (y - h * ConstGRID - i * (ConstGRID / (n - 1))), (null : { var __alloc: Int; }));
                    colorizeWhite(p, colorMain);
                    p.setFadeS(rnd(0.3, 0.4) * (0.1 + 0.9 * sin(3.14 * i / (n - 1))), rnd(0.1, 0.3), rnd(0.2, 0.5));
                    var a2: Float = p.maxAlpha * (0.7 + 0.3 * sin(time));
                    p.maxAlpha = a2;
                    p.rotation = rnd(0.0, 6.28);
                    p.scaleY = rnd(0.5, 0.8) * (0.7 + 0.3 * sin(time));
                    p.scaleX = rnd(0.3, 0.5);
                    p.set_lifeS(rnd(0.1, 0.2));
                }
            }
            i = 0;
            while (i < 8) {
                i++;
                var p: HParticle = barrier2.allocTop(fxDotWhite, x - 1.0 + irnd(1, 1, true) * w, y - rnd(30.0, hei - 30), (null : { var __alloc: Int; }));
                colorizeWhite(p, colorMain);
                p.dy = -rnd(0.0, 4.0);
                p.frictX = p.frictY = rnd(0.85, 0.9);
                p.set_lifeS(rnd(0.03, 0.1));
            }
            var p: HParticle = barrier2.allocTop(fxLightning, x + rnd(0.0, 10.0, true), y, (null : { var __alloc: Int; }));
            colorizeWhite(p, colorMain);
            var rnd2: Float = rnd(0.6, 0.9);
            p.maxAlpha = rnd2;
            p.alphaFlicker = 0.5;
            p.scaleX = rnd(0.6, 0.8, true);
            p.scaleY = rnd(0.3, 0.5, true);
            p.scaleMul = rnd(0.94, 0.97);
            p.set_lifeS(rnd(0.03, 0.06));
            var p2: HParticle = barrier2.allocTop(fxLightning, x + rnd(0.0, 10.0, true), y, (null : { var __alloc: Int; }));
            colorizeWhite(p2, colorMain);
            var rnd3: Float = rnd(0.6, 0.9);
            p2.maxAlpha = rnd3;
            p2.alphaFlicker = 0.5;
            p2.scaleX = rnd(0.6, 0.8, true);
            p2.scaleY = rnd(0.3, 0.5, true);
            p2.scaleMul = rnd(0.94, 0.97);
            p2.set_lifeS(rnd(0.03, 0.06));
            i = 0;
            while (i < 4) {
                i++;
                var d: Float = rnd(0.0, 1.0);
                var p: HParticle = barrier2.allocTop(fxDotWhite, (x + d * 40.0 * irnd(1, 1, true)), y + rnd(-5.0, 10.0), (null : { var __alloc: Int; }));
                p.setFadeS(rnd(0.6, 1.0), rnd(0.1, 0.2), rnd(0.1, 0.2));
                colorizeWhite(p, colorMain);
                var value: Float = rnd(2.0, 3.0) * d;
                var value2: Float = Math.atan2((y - p.y), x - p.x);
                p.dx = Math.cos(value2) * value;
                p.dy = Math.sin(value2) * value;
                var a: Float = atan2((y - 100.0 - p.y), x - p.x);
                var s: Float = rnd(0.15, 0.3) * (1.0 - d);
                p.gy = sin(a) * s;
                p.frictX = p.frictY = rnd(0.8, 0.9);
                p.set_lifeS(rnd(0.4, 1.0));
            }
            var p3: HParticle = barrier2.allocTop(fxLightning, x + rnd(0.0, 10.0, true), topY, (null : { var __alloc: Int; }));
            colorizeWhite(p3, colorMain);
            var rnd4: Float = rnd(0.6, 0.9);
            p3.maxAlpha = rnd4;
            p3.alphaFlicker = 0.5;
            p3.scaleX = rnd(0.6, 0.8, true);
            p3.scaleY = rnd(0.3, 0.5, true);
            p3.scaleMul = rnd(0.94, 0.97);
            p3.set_lifeS(rnd(0.03, 0.06));
            var p4: HParticle = barrier2.allocTop(fxLightning, x + rnd(0.0, 10.0, true), topY, (null : { var __alloc: Int; }));
            colorizeWhite(p4, colorMain);
            var rnd5: Float = rnd(0.6, 0.9);
            p4.maxAlpha = rnd5;
            p4.alphaFlicker = 0.5;
            p4.scaleX = rnd(0.6, 0.8, true);
            p4.scaleY = rnd(0.3, 0.5, true);
            p4.scaleMul = rnd(0.94, 0.97);
            p4.set_lifeS(rnd(0.03, 0.06));
            i = 0;
            while (i < 4) {
                i++;
                var d: Float = rnd(0.0, 1.0);
                var p: HParticle = barrier2.allocTop(fxDotWhite, (x + d * 40.0 * irnd(1, 1, true)), topY + rnd(-10.0, 5.0), (null : { var __alloc: Int; }));
                p.setFadeS(rnd(0.6, 1.0), rnd(0.1, 0.2), rnd(0.1, 0.2));
                colorizeWhite(p, colorMain);
                var value3: Float = rnd(2.0, 3.0) * d;
                var value4: Float = Math.atan2((topY - p.y), x - p.x);
                p.dx = Math.cos(value4) * value3;
                p.dy = Math.sin(value4) * value3;
                var a: Float = atan2((topY - 100.0 - p.y), x - p.x);
                var s: Float = rnd(0.15, 0.3) * (1.0 - d);
                p.gy = -sin(a) * s;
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
}
