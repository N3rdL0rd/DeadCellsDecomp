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
            var var13: LevelMap = (this._level == null ? null : this._level.map);
            var cx2: Int;
            cx2 = this.cx;
            var var37: Int;
            var37 = this.cy - this.cHei;
            if (var13.hasColl(cx2, var37)) {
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
            var fx2: Fx = this._level.fx;
            var hitbox2: en.inter.NecromantForceField.Hitbox = this.hitbox;
            var var96: Float = (hitbox2.cx + hitbox2.xr) * 24.0;
            var hitbox3: en.inter.NecromantForceField.Hitbox = this.hitbox;
            var var106: Float = (hitbox3.cy + hitbox3.yr) * 24.0 - hitbox3.hei * 0.5;
            var dirSourceToTarget2: Int = a.dirSourceToTarget();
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
            var fx: Fx = fx2;
            var _assetsTile: tool.FxTileCache = assetsFxTile;
            var y: Float = var106;
            var x: Float = var96;
            var dir: Int = dirSourceToTarget2;
            var i: Int = 0;
            var p: HParticle;
            while (i < 20) {
                i++;
                p = fx.allocMid(_assetsTile._fxLineWhite[Std.random(_assetsTile._fxLineWhite.length)], x + rnd(10.0, 20.0) * dir, y + rnd(0.0, 10.0, true), (null : { var __alloc: Int; }));
                colorizeWhite(p, colorMain);
                var var178: Float = rnd(10.0, 25.0);
                var var183: Float = Math.atan2((y - p.y : Float), x - p.x);
                p.dx = -(Math.cos(var183) : Float) * var178;
                p.dy = -(Math.sin(var183) : Float) * var178;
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
                p = fx.allocBg(tile, (x + (sin(ang) : Float) * r + rnd(0.0, 5.0, true) : Float), (y + (cos(ang) : Float) * r + rnd(0.0, 5.0, true) : Float), (null : { var __alloc: Int; }));
                colorizeWhite(p, colorMain);
                p.scaleX = p.scaleY = rnd(0.5, 0.8);
                p.rotation = rnd(0.0, 6.28);
                p.dr = rnd(0.1, 0.3, true);
                var var330: Float = rnd(5.0, 15.0);
                var var335: Float = Math.atan2((y - p.y : Float), x - p.x);
                p.dx = -(Math.cos(var335) : Float) * var330;
                p.dy = -(Math.sin(var335) : Float) * var330;
                p.frictX = p.frictY = rnd(0.88, 0.98);
                p.setFadeS(0.6, 0.0, 0.5);
                p.set_lifeS(rnd(0.25, 0.5));
            }
            var lAudio2: LevelAudio = this._level.lAudio;
            var loadCache2: hxd.res.Sound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/enm_necromant_break_barrier.wav", hxd.res.Sound); }) : hxd.res.Sound);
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
            var var6: LevelMap = (this._level == null ? null : this._level.map);
            var c: Int;
            c = var6.collisions[this.cx + (this.cy - d) * var6.wid];
            c = c & -3;
            c = (this.closed ? c | 1 : c & -2);
            c = c & -5;
            c = c | 32;
            var var9: LevelMap = (this._level == null ? null : this._level.map);
            var9.collisions[this.cx + (this.cy - d) * var9.wid] = c;
        }
    }

    public function open(): Void { if (!this.closed) return; this.closed = false; this.applyCollisions(); this._level.needReparsePlatforms(new tool.CPoint(this.cx, this.cy)); var wrap: ((Float, Float, Float) -> Float) = MLib.fwrap; var sqrt: ((Float) -> Float) = Math.sqrt; var sin: ((Float) -> Float) = Math.sin; var signMod: ((Float, Float) -> Float) = MLib.hMod; var sign: ((Float) -> Int) = MLib.sign; var round: ((Float) -> Int) = MLib.round; var rnd: ((Float, Float, ?Bool) -> Float) = Lib.rnd; var randRange: ((Float, Float, (Void -> Float)) -> Float) = MLib.frandRange; var rand: ((Null<Int>, (Void -> Float)) -> Int) = MLib.rand; var rad: ((Float) -> Float) = MLib.toRad; var pow: ((Float, Float) -> Float) = Math.pow; var mod: ((Float, Float) -> Float) = MLib.sMod; var min: ((Float, Float) -> Float) = MLib.fmin; var max: ((Float, Float) -> Float) = MLib.fmax; var lerpColor: ((Int, Int, Float) -> Int) = Color.interpolateInt; var lerp: ((Float, Float, Float) -> Float) = MLib.lerp; var isNaN: ((Float) -> Bool) = Math.isNaN; var isEven: ((Int) -> Bool) = MLib.isEven; var irnd: ((Int, Int, ?Bool) -> Int) = Lib.irnd; var int: ((Int) -> Int) = (v) -> v; var imin: ((Int, Int) -> Int) = MLib.min; var floor: ((Float) -> Int) = MLib.floor; var distGx: ((Float, Float, Float, Float) -> Float) = MathEx.dist; var distBetween: ((Float, Float, Float, Float) -> Float) = Lib.distance; var dist: ((Float, Float) -> Float) = MLib.dist2Sq; var deg: ((Float) -> Float) = MLib.toDeg; var cos: ((Float) -> Float) = Math.cos; var fx2: Fx = this._level.fx; var colorMain0: Int = 54783; var colorUnused: Int = 6306536; var assetsFxTile: tool.FxTileCache = Assets.fxTile; var ftime2: Float = pr.Game.ME.ftime; var clamp: ((Float, Float, Float) -> Float) = MLib.fclamp; var ceil: ((Float) -> Int) = MLib.ceil; var brightnessInt: ((Int, Float) -> Int) = Color.brightnessInt; var atan2: ((Float, Float) -> Float) = Math.atan2; var abs: ((Float) -> Float) = MLib.fabs; var PIHALF: Float = 1.5707963267948966; var PI2: Float = 6.283185307179586; var PI: Float = 3.141592653589793; var GRID: Int = 24; var fx: Fx = fx2; var colorMain: Int = colorMain0; var _assetsTile: tool.FxTileCache = assetsFxTile; var ConstGRID: Int = 24; var self: en.inter.NecromantForceField = this; var hei: Int = self.cHei * ConstGRID; var w: Float = 0.3 * ConstGRID; var x: Float = (self.cx + self.xr) * 24.0; var y: Float = (self.cy + self.yr) * 24.0; var topY: Float = y - hei; for (i in 0...floor(hei / ConstGRID)) { for (teta in 0...6) { var tile: tool.FxTileCache.FxTile = (irnd(0, 4) == 0 ? _assetsTile._fxHollowFace[Std.random(_assetsTile._fxHollowFace.length)] : _assetsTile._fxFace[Std.random(_assetsTile._fxFace.length)]); var p: HParticle; p = fx.allocMid(tile, x, y - i * ConstGRID + rnd(0.0, 0.3 * ConstGRID, true), (null : { var __alloc: Int; })); p.setFadeS(rnd(0.3, 0.5), 0.0, rnd(0.5, 0.8)); p.colorAnimS(colorMain, 1118481, rnd(0.2, 0.3)); p.rotation = 1.57; p.dx = (teta % 2 == 0 ? -1 : 1) * 7; p.frictX = p.frictY = rnd(0.5, 0.8); p.scaleMul = rnd(0.94, 0.96); p.scaleX = p.scaleY = rnd(0.3, 0.5); p.ds = rnd(0.01, 0.02); p.dsFrict = 0.8; p.set_lifeS(rnd(0.4, 1.0)); } } }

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
            var self: en.inter.NecromantForceField = this;
            var hei: Int = self.cHei * ConstGRID;
            var w: Float = 0.3 * ConstGRID;
            var x: Float = (self.cx + self.xr) * 24.0;
            var y: Float = (self.cy + self.yr) * 24.0;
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
            this.hitbox.setPosPixel((this.cx + this.xr) * 24.0, ({ var hero3: en.Hero = this.get_hero(); (hero3.cy + hero3.yr) * 24.0; }));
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
            for (j in 0...n) {
                var p: HParticle = fx.allocTop(fxLongChargeLine, x + -1.0 * w, y - h * 0.5 - j * h, (null : { var __alloc: Int; }));
                colorizeWhite(p, colorMain);
                p.setFadeS(rnd(0.2, 0.6), 0.0, rnd(0.1, 0.15));
                p.rotation = 1.57;
                p.scaleX = h / p.t.width;
                p.scaleX *= irnd(1, 1, true);
                p.scaleY = rnd(1.0, 2.5);
                p.set_lifeS(rnd(0.03, 0.06));
            }
            for (j in 0...n) {
                var rtParticleValue107: HParticle = fx.allocTop(fxLongChargeLine, x + w, y - h * 0.5 - j * h, (null : { var __alloc: Int; }));
                colorizeWhite(rtParticleValue107, colorMain);
                rtParticleValue107.setFadeS(rnd(0.2, 0.6), 0.0, rnd(0.1, 0.15));
                rtParticleValue107.rotation = 1.57;
                rtParticleValue107.scaleX = h / rtParticleValue107.t.width;
                rtParticleValue107.scaleX *= irnd(1, 1, true);
                rtParticleValue107.scaleY = rnd(1.0, 2.5);
                rtParticleValue107.set_lifeS(rnd(0.03, 0.06));
            }
            for (j in 0...n) {
                var rtParticleValue119: HParticle = fx.allocTop(fxLongChargeLine, x + 6.0, y - h * 0.5 - j * h, (null : { var __alloc: Int; }));
                colorizeWhite(rtParticleValue119, colorMain);
                rtParticleValue119.a = 0.1;
                rtParticleValue119.rotation = 1.57;
                rtParticleValue119.scaleX = h / rtParticleValue119.t.width;
                rtParticleValue119.scaleX *= irnd(1, 1, true);
                rtParticleValue119.scaleY = w / rtParticleValue119.t.height * 6.0;
                rtParticleValue119.set_lifeS(rnd(0.03, 0.06));
            }
            var rx: Float = w - 2.0;
            var i: Int;
            for (h1 in 0...barrier.cHei) {
                var time2: Float = time * 2.0;
                var rtParticleValue133: Int = irnd(2, 4);
                for (i in 0...rtParticleValue133) {
                    if (i == 0 && h1 == 0) {
                        continue;
                    }
                    if (i == rtParticleValue133 - 1 && h1 == barrier.cHei - 1) {
                        continue;
                    }
                    var tile: tool.FxTileCache.FxTile;
                    if (irnd(0, 4) == 0) {
                        tile = _assetsTile._fxHollowFace[Std.random(_assetsTile._fxHollowFace.length)];
                    } else {
                        tile = _assetsTile._fxFace[Std.random(_assetsTile._fxFace.length)];
                    }
                    var rtParticleValue144: HParticle = fx.allocTop(tile, x + rx * cos(time2), (y - h1 * ConstGRID - i * (ConstGRID / (rtParticleValue133 - 1))), (null : { var __alloc: Int; }));
                    colorizeWhite(rtParticleValue144, colorMain);
                    rtParticleValue144.setFadeS(rnd(0.3, 0.4) * (0.1 + 0.9 * sin(3.14 * i / (rtParticleValue133 - 1))), rnd(0.1, 0.3), rnd(0.2, 0.5));
                    var var657: Float = rtParticleValue144.maxAlpha * (0.7 + 0.3 * sin(time2));
                    if (var657 < rtParticleValue144.a) {
                        rtParticleValue144.a = var657;
                    }
                    rtParticleValue144.maxAlpha = var657;
                    rtParticleValue144.rotation = rnd(0.0, 6.28);
                    rtParticleValue144.scaleY = rnd(0.5, 0.8) * (0.7 + 0.3 * sin(time2));
                    rtParticleValue144.scaleX = rnd(0.3, 0.5);
                    rtParticleValue144.set_lifeS(rnd(0.1, 0.2));
                }
            }
            i = 0;
            while (i < 8) {
                i++;
                var rtParticleValue161: HParticle = fx.allocTop(fxDotWhite, x - 1.0 + irnd(1, 1, true) * w, y - rnd(30.0, hei - 30), (null : { var __alloc: Int; }));
                colorizeWhite(rtParticleValue161, colorMain);
                rtParticleValue161.dy = -rnd(0.0, 4.0);
                rtParticleValue161.frictX = rtParticleValue161.frictY = rnd(0.85, 0.9);
                rtParticleValue161.set_lifeS(rnd(0.03, 0.1));
            }
            var rtParticleValue167: HParticle = fx.allocTop(fxLightning, x + rnd(0.0, 10.0, true), y, (null : { var __alloc: Int; }));
            colorizeWhite(rtParticleValue167, colorMain);
            var var850: Float = rnd(0.6, 0.9);
            if (var850 < rtParticleValue167.a) {
                rtParticleValue167.a = var850;
            }
            rtParticleValue167.maxAlpha = var850;
            rtParticleValue167.alphaFlicker = 0.5;
            rtParticleValue167.scaleX = rnd(0.6, 0.8, true);
            rtParticleValue167.scaleY = rnd(0.3, 0.5, true);
            rtParticleValue167.scaleMul = rnd(0.94, 0.97);
            rtParticleValue167.set_lifeS(rnd(0.03, 0.06));
            var rtParticleValue179: HParticle = fx.allocTop(fxLightning, x + rnd(0.0, 10.0, true), y, (null : { var __alloc: Int; }));
            colorizeWhite(rtParticleValue179, colorMain);
            var var943: Float = rnd(0.6, 0.9);
            if (var943 < rtParticleValue179.a) {
                rtParticleValue179.a = var943;
            }
            rtParticleValue179.maxAlpha = var943;
            rtParticleValue179.alphaFlicker = 0.5;
            rtParticleValue179.scaleX = rnd(0.6, 0.8, true);
            rtParticleValue179.scaleY = rnd(0.3, 0.5, true);
            rtParticleValue179.scaleMul = rnd(0.94, 0.97);
            rtParticleValue179.set_lifeS(rnd(0.03, 0.06));
            i = 0;
            while (i < 4) {
                i++;
                var d: Float = rnd(0.0, 1.0);
                var rtParticleValue197: HParticle = fx.allocTop(fxDotWhite, (x + d * 40.0 * irnd(1, 1, true)), y + rnd(-5.0, 10.0), (null : { var __alloc: Int; }));
                rtParticleValue197.setFadeS(rnd(0.6, 1.0), rnd(0.1, 0.2), rnd(0.1, 0.2));
                colorizeWhite(rtParticleValue197, colorMain);
                var var1062: Float = rnd(2.0, 3.0) * d;
                var var1067: Float = Math.atan2((y - rtParticleValue197.y), x - rtParticleValue197.x);
                rtParticleValue197.dx = Math.cos(var1067) * var1062;
                rtParticleValue197.dy = Math.sin(var1067) * var1062;
                var a: Float = atan2((y - 100.0 - rtParticleValue197.y), x - rtParticleValue197.x);
                var s: Float = rnd(0.15, 0.3) * (1.0 - d);
                rtParticleValue197.gy = sin(a) * s;
                rtParticleValue197.frictX = rtParticleValue197.frictY = rnd(0.8, 0.9);
                rtParticleValue197.set_lifeS(rnd(0.4, 1.0));
            }
            var rtParticleValue210: HParticle = fx.allocTop(fxLightning, x + rnd(0.0, 10.0, true), topY, (null : { var __alloc: Int; }));
            colorizeWhite(rtParticleValue210, colorMain);
            var var1168: Float = rnd(0.6, 0.9);
            if (var1168 < rtParticleValue210.a) {
                rtParticleValue210.a = var1168;
            }
            rtParticleValue210.maxAlpha = var1168;
            rtParticleValue210.alphaFlicker = 0.5;
            rtParticleValue210.scaleX = rnd(0.6, 0.8, true);
            rtParticleValue210.scaleY = rnd(0.3, 0.5, true);
            rtParticleValue210.scaleMul = rnd(0.94, 0.97);
            rtParticleValue210.set_lifeS(rnd(0.03, 0.06));
            var rtParticleValue222: HParticle = fx.allocTop(fxLightning, x + rnd(0.0, 10.0, true), topY, (null : { var __alloc: Int; }));
            colorizeWhite(rtParticleValue222, colorMain);
            var var1261: Float = rnd(0.6, 0.9);
            if (var1261 < rtParticleValue222.a) {
                rtParticleValue222.a = var1261;
            }
            rtParticleValue222.maxAlpha = var1261;
            rtParticleValue222.alphaFlicker = 0.5;
            rtParticleValue222.scaleX = rnd(0.6, 0.8, true);
            rtParticleValue222.scaleY = rnd(0.3, 0.5, true);
            rtParticleValue222.scaleMul = rnd(0.94, 0.97);
            rtParticleValue222.set_lifeS(rnd(0.03, 0.06));
            i = 0;
            while (i < 4) {
                i++;
                var rtParticleValue237: Float = rnd(0.0, 1.0);
                var rtParticleValue238: HParticle = fx.allocTop(fxDotWhite, (x + rtParticleValue237 * 40.0 * irnd(1, 1, true)), topY + rnd(-10.0, 5.0), (null : { var __alloc: Int; }));
                rtParticleValue238.setFadeS(rnd(0.6, 1.0), rnd(0.1, 0.2), rnd(0.1, 0.2));
                colorizeWhite(rtParticleValue238, colorMain);
                var var1380: Float = rnd(2.0, 3.0) * rtParticleValue237;
                var var1385: Float = Math.atan2((topY - rtParticleValue238.y), x - rtParticleValue238.x);
                rtParticleValue238.dx = Math.cos(var1385) * var1380;
                rtParticleValue238.dy = Math.sin(var1385) * var1380;
                var rtParticleValue245: Float = atan2((topY - 100.0 - rtParticleValue238.y), x - rtParticleValue238.x);
                var rtParticleValue246: Float = rnd(0.15, 0.3) * (1.0 - rtParticleValue237);
                rtParticleValue238.gy = -sin(rtParticleValue245) * rtParticleValue246;
                rtParticleValue238.frictX = rtParticleValue238.frictY = rnd(0.8, 0.9);
                rtParticleValue238.set_lifeS(rnd(0.4, 1.0));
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
