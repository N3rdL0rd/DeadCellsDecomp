// This file has been completely decompiled.
package en;

import libs.MLib;
import libs.gx.MathEx;
import libs.heaps.HParticle;
import libs.misc.Color;
import libs.misc.Lib;
import en.loot.HealDrop;
import en.loot.Ammo;
class NecromancySpot extends Entity implements en.interfaces.INecromancable {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.NecromancySpot);
    public static var __eclids: Array<Int> = [11059, 38538];

    public var mobKind: String;
    public var activator: en.mob.Necromant;
    public var flameBobSpeed: Float;
    public var bobDist: Float;
    public var smallSoul: en.SmallSoul;

    public function new(lvl: pr.Level, x: Int, y: Int, kind: String) {
        var cdInst: tool.Cooldown.CdInst;
        super(lvl, x, y);
        this.hei = 36.0;
        this.radius = this.hei / 2.0;
        super.set_targetable(false);
        super.disableAllPhysics();
        this.mobKind = kind;
        this.activator = null;
        var cd2: tool.Cooldown = this.cd;
        var var29: Float = Math.ffloor(3.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(683671552);
        if (get2 == null || var29 >= get2.frames || !false) {
            if (var29 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var29;
                } else {
                    cdInst = new tool.Cooldown.CdInst(683671552, var29);
                    cd2.fastCheck.set(683671552, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
    }

    public function get_activated(): Bool {
        return this.activator != null;
    }

    public function canStartNecromancy(): Bool {
        if (!this.get_activated() && !this.cd.fastCheck.exists(683671552) && !this.cd.fastCheck.exists(685768704)) {
            return this.isOnScreen;
        }
        return false;
    }

    public override function init(): Void {
        super.init();
        this.flameBobSpeed = 0.8 + Math.random() * 0.3999999999999999;
        this.bobDist = 3.0 + Math.random() * 2.0;
        var smallSoul2: en.SmallSoul = new en.SmallSoul(this._level, this.cx, this.cy, false);
        smallSoul2.init();
        this.smallSoul = smallSoul2;
    }

    public override function initGfx(): Void {
        super.initGfx();
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        var a: Float;
        var radius1: Float;
        var px: Float;
        var py: Float;
        var var145: Int;
        var var84: Float;
        var var152: Float;
        var var89: Float;
        var var166: Float;
        var var173: Float;
        var var185: Float;
        var var189: Float;
        var var190: Float;
        var var221: Float;
        var pFps: Int;
        var pFps2: Float;
        var var224: Float;
        var var226: Float;
        var pKilled: Bool;
        var var254: Int;
        var var258: Float;
        var var263: Float;
        var var264: Float;
        var var279: Float;
        var var287: Float;
        var var300: Float;
        var var305: Float;
        var var306: Float;
        var cdInst: tool.Cooldown.CdInst;
        super.onCooldownEnd(k, subIndex);
        if (k == "resurrectDelay") {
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
            var headX: Float = super.get_headX();
            var headY: Float = this.get_headY();
            var assetsFxTile: tool.FxTileCache = Assets.fxTile;
            var var44: tool.FxTileCache.FxTile = assetsFxTile._fxDotWhite[Std.random(assetsFxTile._fxDotWhite.length)];
            var assetsFxTile2: tool.FxTileCache = Assets.fxTile;
            var var47: tool.FxTileCache.FxTile = assetsFxTile2._fxLightning[Std.random(assetsFxTile2._fxLightning.length)];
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
            var x: Float = headX;
            var y: Float = headY;
            var radius: Float = 7.199999999999999;
            var fxDotWhite: tool.FxTileCache.FxTile = var44;
            var fxLightning: tool.FxTileCache.FxTile = var47;
            var colorDisc: Int = 6819281;
            var colorParticles1: Int = 12357623;
            var colorParticles2: Int = 6306536;
            var p: HParticle = fx.allocDisk(x, y, radius, colorDisc, null);
            p.a = 0.5;
            p.set_lifeS(0.15);
            p = fx.allocRadius(x, y, radius - 10.0, colorDisc, null);
            p.a = 0.5;
            p.ds = 0.5;
            p.dsFrict = 0.6;
            p.set_lifeS(0.1);
            var n: Int = 30;
            for (i in 0...n) {
                a = 6.28 * i / n + rnd(0.0, 0.2, true);
                radius1 = radius + rnd(0.0, 10.0, true);
                px = x + Math.cos(a) * radius1;
                py = y + Math.sin(a) * radius1;
                p = fx.allocBg(fxDotWhite, px, py, (null : { var __alloc: Int; }));
                if (irnd(0, 1) == 0) {
                    var145 = colorParticles1;
                } else {
                    var145 = colorParticles2;
                }
                var84 = 16777215 >>> 16;
                var152 = ((var145 >>> 16) - var84) * 1.0;
                var89 = var84 + var152;
                p.r = Std.int((var84 + var152 > 0.0 ? var89 + 0.5 : (var89 < 0.0 ? var89 - 0.5 : 0.0))) / 255.0;
                var166 = 16777215 >>> 8 & 255;
                var173 = var166 + ((var145 >>> 8 & 255) - var166) * 1.0;
                p.g = Std.int((var173 > 0.0 ? var173 + 0.5 : (var173 < 0.0 ? var173 - 0.5 : 0.0))) / 255.0;
                var185 = 16777215 & 255;
                var189 = ((var145 & 255) - var185) * 1.0;
                var190 = var185 + var189;
                p.b = Std.int((var185 + var189 > 0.0 ? var190 + 0.5 : (var190 < 0.0 ? var190 - 0.5 : 0.0))) / 255.0;
                p.alphaFlicker = 0.5;
                p.gx = rnd(0.0, 0.05, true);
                p.gy = -rnd(0.0, 0.1);
                p.frictX = p.frictY = rnd(0.9, 0.96);
                p.set_lifeS(rnd(1.5, 3.0));
                var221 = rnd(0.1, 0.3);
                pFps = p.fps;
                pFps2 = p.fps;
                var224 = var221 * pFps2;
                var226 = (var221 * pFps2 < 0.0 ? 0.0 : var224);
                pKilled = p.killed;
                p.visible = !p.killed && var226 <= 0.0;
                p.delayF = var226;
            }
            n = 45;
            for (i in 0...n) {
                a = 6.28 * i / n + rnd(0.0, 0.2, true);
                radius += rnd(0.0, 5.0, true);
                px = x + Math.cos(a) * radius;
                py = y + Math.sin(a) * radius;
                p = fx.allocBg(fxLightning, px, py, (null : { var __alloc: Int; }));
                if (irnd(0, 1) == 0) {
                    var254 = colorParticles1;
                } else {
                    var254 = colorParticles2;
                }
                var258 = 16777215 >>> 16;
                var263 = ((var254 >>> 16) - var258) * 1.0;
                var264 = var258 + var263;
                p.r = Std.int((var258 + var263 > 0.0 ? var264 + 0.5 : (var264 < 0.0 ? var264 - 0.5 : 0.0))) / 255.0;
                var279 = 16777215 >>> 8 & 255;
                var287 = var279 + ((var254 >>> 8 & 255) - var279) * 1.0;
                p.g = Std.int((var287 > 0.0 ? var287 + 0.5 : (var287 < 0.0 ? var287 - 0.5 : 0.0))) / 255.0;
                var300 = 16777215 & 255;
                var305 = ((var254 & 255) - var300) * 1.0;
                var306 = var300 + var305;
                p.b = Std.int((var300 + var305 > 0.0 ? var306 + 0.5 : (var306 < 0.0 ? var306 - 0.5 : 0.0))) / 255.0;
                p.scaleX = p.scaleY = rnd(0.75, 1.25);
                p.alphaFlicker = 0.5;
                p.scaleMul = rnd(0.93, 0.96);
                p.rotation = a + 1.57 + rnd(0.0, 0.1, true);
                p.set_lifeS(rnd(0.8, 1.2));
            }
            this.smallSoul.setActive(true);
            var cd2: tool.Cooldown = this.cd;
            var var344: Float = Math.ffloor(1.5 * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(685768704);
            if (get2 == null || var344 >= get2.frames || !false) {
                if (var344 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var344;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(685768704, var344);
                        cd2.fastCheck.set(685768704, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
        } else {
            if (k == "ressurectDelayAfterBurst") {
            }
        }
    }

    public function activateByNecromant(necromancerSource: en.mob.Necromant): Entity {
        var cy: Int;
        var v: Int;
        var cdInst: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var offX: Float;
        var offY: Float;
        var x: Float;
        var y: Float;
        var ang: Float;
        var p: HParticle;
        var c: Int;
        var var331: Float;
        var var334: Float;
        var var337: Float;
        var var351: Float;
        var var123: Float;
        var var358: Float;
        var var370: Float;
        var var125: Float;
        var var375: Float;
        var pT: h2d.Tile;
        var width2: Int;
        var height2: Int;
        var var427: Float;
        var pT2: h2d.Tile;
        var var452: Float;
        var pFps: Int;
        var pFps2: Float;
        var var455: Float;
        var var457: Float;
        if (!this.canStartNecromancy()) {
            return null;
        }
        this.activator = necromancerSource;
        var dmgTier: Int = this._level.map.mobDmgTier;
        var lifeTier: Int = this._level.map.mobLifeTier;
        var inf: { var active: Bool; @:optional var blueprints: Array<Dynamic>; var canBeElite: Bool; @:optional var colorSwaps: Array<Dynamic>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<Dynamic>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<Dynamic>; @:optional var name: String; @:optional var newSkill: Array<Dynamic>; @:optional var particles: Array<Dynamic>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<Dynamic>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; } = Data.mob.byId.get(this.mobKind);
        if (inf.genTags & 1 << 4 != 0) {
            cy = this._level.map.getCeilY(this.cx, this.cy, null, null);
        } else {
            cy = this.cy;
        }
        var e: en.Mob = en.Mob.create(this.mobKind, this._level, this.cx, cy, dmgTier, lifeTier);
        for (l in e.loots) {
            switch ((l : LootType)) {
                case MoneyGold(enumParam486):
                    v = enumParam486;
                    e.addMoneyToLoot(enumParam486, true);
                case MoneyGem(enumParam487):
                    v = enumParam487;
                    e.addMoneyToLoot(enumParam487, false);
                case GenericCell, GenericCellBonus:
                    e.addToLoot(l);
                case Blueprint(_):
                    e.addToLoot(l);
                case InvItem(_):
                    e.addToLoot(l);
                case Ammo(_, _):
                case LeechDrop:
                case HealDrop(_):
                case MoneyGoldCombo(_):
                case MoneyGemCombo(_):
                case Heart(_):
            }
        }
        var eCd: tool.Cooldown = e.cd;
        var var159: Float = Math.ffloor(1.5 * e.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = eCd.fastCheck.get(505413632);
        if (get2 == null || var159 >= get2.frames || !false) {
            if (var159 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    eCd.cdList.remove(get2);
                    get2.frames = 0.0;
                    eCd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var159;
                } else {
                    cdInst = new tool.Cooldown.CdInst(505413632, var159);
                    eCd.fastCheck.set(505413632, cdInst);
                    eCd.cdList.push(cdInst);
                }
            }
        }
        var eCd2: tool.Cooldown = e.cd;
        var var180: Float = Math.ffloor(e.cd.baseFps * 1000.0) / 1000.0;
        var get3: tool.Cooldown.CdInst = eCd2.fastCheck.get(262144000);
        if (get3 == null || var180 >= get3.frames || !false) {
            if (var180 <= 0.0 && get3 != null) {
                if (get3 != null) {
                    eCd2.cdList.remove(get3);
                    get3.frames = 0.0;
                    eCd2.fastCheck.remove(get3.k);
                }
            } else {
                if (get3 != null) {
                    get3.frames = var180;
                } else {
                    cdInst2 = new tool.Cooldown.CdInst(262144000, var180);
                    eCd2.fastCheck.set(262144000, cdInst2);
                    eCd2.cdList.push(cdInst2);
                }
            }
        }
        this._level.fx.risingMob((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 0.5, 14305573, 1501552);
        e.setAffectS(8, 0.5);
        e.setAffectS(79, 99999.0);
        e.parent = necromancerSource;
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
        var activator2: en.mob.Necromant = this.activator;
        if (activator2._infos == null) {
            activator2._infos = Data.mob.byId.get(activator2.type);
        }
        var glowOuterColor2: Null<Int> = activator2._infos.glowOuterColor;
        var activator3: en.mob.Necromant = this.activator;
        if (activator3._infos == null) {
            activator3._infos = Data.mob.byId.get(activator3.type);
        }
        var glowInnerColor2: Null<Int> = activator3._infos.glowInnerColor;
        var necromant: en.mob.Necromant = this.activator;
        var soul: en.SmallSoul = this.smallSoul;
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
        var _assetsTile: tool.FxTileCache = assetsFxTile;
        var colorStart: Null<Int> = glowOuterColor2;
        var colorEnd: Null<Int> = glowInnerColor2;
        var offset: Int = (necromant.dir > 0 ? 48 : -48);
        var fromX: Float = (necromant.cx + necromant.xr) * 24.0 + offset;
        var fromY: Float = (necromant.cy + necromant.yr) * 24.0 - necromant.hei * 0.5;
        var targetX: Float = (soul.cx + soul.xr) * 24.0;
        var targetY: Float = (soul.cy + soul.yr) * 24.0 - soul.hei * 0.5;
        var ConstGRID: Int = 24;
        var a: Float = atan2(targetY - fromY, targetX - fromX);
        fromX += cos(a) * 25.0;
        fromY += sin(a) * 25.0;
        var d: Float = sqrt(dist(targetX - fromX, targetY - fromY));
        var var278: Float = rnd(1.0, 3.0);
        var step: Float = ConstGRID * var278;
        var lx: Float = fromX;
        var ly: Float = fromY;
        var n: Int = ceil(d / step);
        for (i in 0...n) {
            if (i != 0 && i != n - 1) {
                offX = rnd(2.0, 4.0, true);
            } else {
                offX = 0.0;
            }
            if (i != 0 && i != n - 1) {
                offY = rnd(2.0, 4.0, true);
            } else {
                offY = 0.0;
            }
            x = fromX + cos(a) * d * ((1 + i) / n) + offX;
            y = fromY + sin(a) * d * ((1 + i) / n) + offY;
            for (j in 0...5) {
                ang = atan2(ly - y, lx - x);
                p = fx.allocTop(_assetsTile._fxLongLine[Std.random(_assetsTile._fxLongLine.length)], x + rnd(0.0, 1.0, true), y + rnd(0.0, 1.0, true), (null : { var __alloc: Int; }));
                c = lerpColor(cast(colorStart, Int), cast(colorEnd, Int), clamp(i / n + 0.5, 0.0, 1.0));
                var331 = 16777215 >>> 16;
                var334 = c >>> 16;
                var337 = var331 + (var334 - var331) * 1.0;
                p.r = Std.int((var331 + (var334 - var331) * 1.0 > 0.0 ? var337 + 0.5 : (var337 < 0.0 ? var337 - 0.5 : 0.0))) / 255.0;
                var351 = 16777215 >>> 8 & 255;
                var123 = c >>> 8 & 255;
                var358 = var351 + (var123 - var351) * 1.0;
                p.g = Std.int((var351 + (var123 - var351) * 1.0 > 0.0 ? var358 + 0.5 : (var358 < 0.0 ? var358 - 0.5 : 0.0))) / 255.0;
                var370 = 16777215 & 255;
                var125 = c & 255;
                var375 = var370 + (var125 - var370) * 1.0;
                p.b = Std.int((var370 + (var125 - var370) * 1.0 > 0.0 ? var375 + 0.5 : (var375 < 0.0 ? var375 - 0.5 : 0.0))) / 255.0;
                p.setFadeS(rnd(0.6, 0.8) * (1.0 - i / n), 0.1 * j, 0.2 + 0.1 * j);
                pT = p.t;
                width2 = pT.width;
                pT.dx = -Std.int(0.08 * pT.width);
                height2 = pT.height;
                pT.dy = -Std.int(0.5 * pT.height);
                p.animXr = 0.08;
                p.animYr = 0.5;
                var427 = sqrt(dist(x - lx, ly - y)) + step * 0.5 + rnd(0.0, 4.0);
                pT2 = p.t;
                p.scaleX = var427 / p.t.width;
                p.scaleY = rnd(1.0, 1.5, true);
                p.rotation = ang + rnd(0.0, 0.02, true);
                p.set_lifeS(rnd(0.2, 0.3));
                var452 = j * (0.2 * i / n);
                pFps = p.fps;
                pFps2 = p.fps;
                var455 = var452 * pFps2;
                var457 = (var452 * pFps2 < 0.0 ? 0.0 : var455);
                p.visible = !p.killed && var457 <= 0.0;
                p.delayF = var457;
            }
            lx = x;
            ly = y;
        }
        this.smallSoul.destroy();
        super.destroy();
        return e;
    }

    public override function get_headY(): Float {
        if (this.cd != null) {
            if (this.cd.fastCheck.exists(683671552)) {
                return (this.cy + this.yr) * 24.0 - this.hei * (1.0 - this.cd._getRatio(683671552));
            }
            return (this.cy + this.yr) * 24.0 - this.hei + Math.cos(pr.Game.ME.ftime * 0.03 * Math.PI * this.flameBobSpeed) * this.bobDist;
        }
        return super.get_headY();
    }

    public override function postUpdate(): Void {
        var var9: Bool;
        var var86: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var wrap: ((Float, Float, Float) -> Float);
        var sqrt: ((Float) -> Float);
        var sin: ((Float) -> Float);
        var signMod: ((Float, Float) -> Float);
        var sign: ((Float) -> Int);
        var round: ((Float) -> Int);
        var rnd: ((Float, Float, ?Null<Bool>) -> Float);
        var randRange: ((Float, Float, (Void -> Float)) -> Float);
        var rand: ((Null<Int>, (Void -> Float)) -> Int);
        var rad: ((Float) -> Float);
        var mod: ((Float, Float) -> Float);
        var min: ((Float, Float) -> Float);
        var max: ((Float, Float) -> Float);
        var lerpColor: ((Int, Int, Float) -> Int);
        var lerp: ((Float, Float, Float) -> Float);
        var isNaN: ((Float) -> Bool);
        var isEven: ((Int) -> Bool);
        var irnd: ((Int, Int, ?Null<Bool>) -> Int);
        var int: ((Int) -> Int);
        var imin: ((Int, Int) -> Int);
        var floor: ((Float) -> Int);
        var distGx: ((Float, Float, Float, Float) -> Float);
        var distBetween: ((Float, Float, Float, Float) -> Float);
        var dist: ((Float, Float) -> Float);
        var deg: ((Float) -> Float);
        var cos: ((Float) -> Float);
        var fx: Fx;
        var x: Float;
        var y: Float;
        var _assetsTile: tool.FxTileCache;
        var var101: Float;
        var color: Int;
        var clamp: ((Float, Float, Float) -> Float);
        var ceil: ((Float) -> Int);
        var brightnessInt: ((Int, Float) -> Int);
        var atan2: ((Float, Float) -> Float);
        var abs: ((Float) -> Float);
        var PIHALF: Float;
        var PI2: Float;
        var PI: Float;
        var GRID: Int;
        var ratio: Float;
        var maxAlpha: Float;
        var p: HParticle;
        var var117: Float;
        var var123: Float;
        var var137: Float;
        var var144: Float;
        var var156: Float;
        var var161: Float;
        var var182: Float;
        super.postUpdate();
        if (this.cd.fastCheck.exists(683671552)) {
            var cd2: tool.Cooldown = this.cd;
            var var80: Float = 0.1 * this.cd.baseFps;
            if (cd2.fastCheck.exists(687865856)) {
                var9 = true;
            } else {
                var86 = Math.ffloor(var80 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(687865856);
                if (get2 == null || var86 >= get2.frames || !false) {
                    if (var86 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var86;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(687865856, var86);
                            cd2.fastCheck.set(687865856, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var9 = false;
            }
            if (!var9) {
                wrap = MLib.fwrap;
                sqrt = Math.sqrt;
                sin = Math.sin;
                signMod = MLib.hMod;
                sign = MLib.sign;
                round = MLib.round;
                rnd = Lib.rnd;
                randRange = MLib.frandRange;
                rand = MLib.rand;
                rad = MLib.toRad;
                mod = MLib.sMod;
                min = MLib.fmin;
                max = MLib.fmax;
                lerpColor = Color.interpolateInt;
                lerp = MLib.lerp;
                isNaN = Math.isNaN;
                isEven = MLib.isEven;
                irnd = Lib.irnd;
                int = (v) -> v;
                imin = MLib.min;
                floor = MLib.floor;
                distGx = MathEx.dist;
                distBetween = Lib.distance;
                dist = MLib.dist2Sq;
                deg = MLib.toDeg;
                cos = Math.cos;
                fx = this._level.fx;
                x = super.get_headX();
                y = this.get_headY();
                _assetsTile = Assets.fxTile;
                var101 = this.cd._getRatio(683671552);
                color = 12993279;
                clamp = MLib.fclamp;
                ceil = MLib.ceil;
                brightnessInt = Color.brightnessInt;
                atan2 = Math.atan2;
                abs = MLib.fabs;
                PIHALF = 1.5707963267948966;
                PI2 = 6.283185307179586;
                PI = 3.141592653589793;
                GRID = 24;
                ratio = 1.0 - var101;
                maxAlpha = 0.2 + 0.8 * ratio;
                p = fx.allocBg(_assetsTile._fxDirt[Std.random(_assetsTile._fxDirt.length)], x + rnd(0.0, 2.0, true), y + rnd(0.0, 2.0, true), (null : { var __alloc: Int; }));
                var117 = 16777215 >>> 16;
                var123 = var117 + ((color >>> 16) - var117) * 1.0;
                p.r = Std.int((var123 > 0.0 ? var123 + 0.5 : (var123 < 0.0 ? var123 - 0.5 : 0.0))) / 255.0;
                var137 = 16777215 >>> 8 & 255;
                var144 = var137 + ((color >>> 8 & 255) - var137) * 1.0;
                p.g = Std.int((var144 > 0.0 ? var144 + 0.5 : (var144 < 0.0 ? var144 - 0.5 : 0.0))) / 255.0;
                var156 = 16777215 & 255;
                var161 = var156 + ((color & 255) - var156) * 1.0;
                p.b = Std.int((var161 > 0.0 ? var161 + 0.5 : (var161 < 0.0 ? var161 - 0.5 : 0.0))) / 255.0;
                p.setFadeS(rnd(0.5, 0.9) * maxAlpha, 0.2, 0.2);
                p.dx = 0.0;
                p.dy = 0.0;
                var182 = rnd(2.0, 3.0);
                p.scaleX = p.scaleY = var182 * ratio;
                p.rotation = rnd(0.0, 6.28);
                p.dr = rnd(0.02, 0.05, true);
                p.ds = 0.1;
                p.dsFrict = 0.8;
                p.frictX = p.frictY = 0.9;
                p.scaleMul = 0.97;
            }
        } else {
            this.smallSoul.setPosPixel(super.get_headX(), this.get_headY());
        }
    }

    public override function getCLID(): Int {
        return en.NecromancySpot.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        var out3: haxe.io.BytesBuffer;
        var b3: hl.Bytes;
        var pos3: Int;
        var out4: haxe.io.BytesBuffer;
        var b4: hl.Bytes;
        var pos4: Int;
        var out5: haxe.io.BytesBuffer;
        super.serialize(__ctx);
        var mobKind2: String = this.mobKind;
        if (mobKind2 == null) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            var ofString2: haxe.io.Bytes = haxe.io.Bytes.ofString(mobKind2, null);
            var var20: Int = ofString2.length + 1;
            if (var20 >= 0 && var20 < 128) {
                out3 = __ctx.out;
                if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                    (@:privateAccess out3.__expand(0));
                }
                b3 = (@:privateAccess out3.b);
                pos3 = (@:privateAccess out3.pos);
                @:privateAccess out3.pos = pos3 + 1;
                b3[pos3] = var20;
            } else {
                out4 = __ctx.out;
                if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                    (@:privateAccess out4.__expand(0));
                }
                b4 = (@:privateAccess out4.b);
                pos4 = (@:privateAccess out4.pos);
                @:privateAccess out4.pos = pos4 + 1;
                b4[pos4] = 128;
                out5 = __ctx.out;
                if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
                    (@:privateAccess out5.__expand(0));
                }
                (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), var20);
                @:privateAccess out5.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
        }
        __ctx.addKnownRef(this.activator);
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("mobKind");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.fieldsNames.push("activator");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.mob.Necromant"));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.NecromancySpot.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        var v0: String;
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var15: Int = input2.get(inPos2);
        if (var15 == 128) {
            var15 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var15 == 0) {
            v0 = null;
        } else {
            v0 = __ctx.input.getString(__ctx.inPos, var15 - 1, null);
            __ctx.inPos += var15 - 1;
        }
        this.mobKind = v0;
        this.activator = (cast __ctx.getRef(en.mob.Necromant, en.mob.Necromant.__clid) : en.mob.Necromant);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.NecromancySpot.__eclids;
    }
}
