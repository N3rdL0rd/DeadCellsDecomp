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
        super(lvl, x, y);
        this.hei = 36.0;
        this.radius = this.hei / 2.0;
        super.set_targetable(false);
        super.disableAllPhysics();
        this.mobKind = kind;
        this.activator = null;
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(683671552, 3.0 * this.cd.baseFps, false);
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
            var a: Float;
            p.a = 0.5;
            p.set_lifeS(0.15);
            p = fx.allocRadius(x, y, radius - 10.0, colorDisc, null);
            p.a = 0.5;
            p.ds = 0.5;
            p.dsFrict = 0.6;
            p.set_lifeS(0.1);
            var n: Int = 30;
            var px: Float;
            var py: Float;
            for (i in 0...n) {
                a = 6.28 * i / n + rnd(0.0, 0.2, true);
                var radius1: Float;
                radius1 = radius + rnd(0.0, 10.0, true);
                px = x + Math.cos(a) * radius1;
                py = y + Math.sin(a) * radius1;
                p = fx.allocBg(fxDotWhite, px, py, (null : { var __alloc: Int; }));
                var var145: Int = (irnd(0, 1) == 0 ? colorParticles1 : colorParticles2);
                var var84: Float;
                var84 = 16777215 >>> 16;
                var var152: Float;
                var152 = ((var145 >>> 16) - var84) * 1.0;
                var var89: Float;
                var89 = var84 + var152;
                p.r = Std.int((var84 + var152 > 0.0 ? var89 + 0.5 : (var89 < 0.0 ? var89 - 0.5 : 0.0))) / 255.0;
                var var166: Float;
                var166 = 16777215 >>> 8 & 255;
                var var173: Float;
                var173 = var166 + ((var145 >>> 8 & 255) - var166) * 1.0;
                p.g = Std.int((var173 > 0.0 ? var173 + 0.5 : (var173 < 0.0 ? var173 - 0.5 : 0.0))) / 255.0;
                var var185: Float;
                var185 = 16777215 & 255;
                var var189: Float;
                var189 = ((var145 & 255) - var185) * 1.0;
                var var190: Float;
                var190 = var185 + var189;
                p.b = Std.int((var185 + var189 > 0.0 ? var190 + 0.5 : (var190 < 0.0 ? var190 - 0.5 : 0.0))) / 255.0;
                p.alphaFlicker = 0.5;
                p.gx = rnd(0.0, 0.05, true);
                p.gy = -rnd(0.0, 0.1);
                p.frictX = p.frictY = rnd(0.9, 0.96);
                p.set_lifeS(rnd(1.5, 3.0));
                var var221: Float;
                var221 = rnd(0.1, 0.3);
                var pFps: Int;
                pFps = p.fps;
                var pFps2: Float;
                pFps2 = p.fps;
                var var224: Float;
                var224 = var221 * pFps2;
                var var226: Float;
                var226 = (var221 * pFps2 < 0.0 ? 0.0 : var224);
                var pKilled: Bool;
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
                var var254: Int = (irnd(0, 1) == 0 ? colorParticles1 : colorParticles2);
                var var258: Float;
                var258 = 16777215 >>> 16;
                var var263: Float;
                var263 = ((var254 >>> 16) - var258) * 1.0;
                var var264: Float;
                var264 = var258 + var263;
                p.r = Std.int((var258 + var263 > 0.0 ? var264 + 0.5 : (var264 < 0.0 ? var264 - 0.5 : 0.0))) / 255.0;
                var var279: Float;
                var279 = 16777215 >>> 8 & 255;
                var var287: Float;
                var287 = var279 + ((var254 >>> 8 & 255) - var279) * 1.0;
                p.g = Std.int((var287 > 0.0 ? var287 + 0.5 : (var287 < 0.0 ? var287 - 0.5 : 0.0))) / 255.0;
                var var300: Float;
                var300 = 16777215 & 255;
                var var305: Float;
                var305 = ((var254 & 255) - var300) * 1.0;
                var var306: Float;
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
            cd2._setF(685768704, 1.5 * this.cd.baseFps, false);
        } else {
            if (k == "ressurectDelayAfterBurst") {
            }
        }
    }

    public function activateByNecromant(necromancerSource: en.mob.Necromant): Entity {
        if (!this.canStartNecromancy()) {
            return null;
        }
        this.activator = necromancerSource;
        var dmgTier: Int = this._level.map.mobDmgTier;
        var lifeTier: Int = this._level.map.mobLifeTier;
        var x: Float;
        var y: Float;
        var inf: { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; } = Data.mob.byId.get(this.mobKind);
        var cy: Int;
        if (inf.genTags & 1 << 4 != 0) {
            cy = this._level.map.getCeilY(this.cx, this.cy, null, null);
        } else {
            cy = this.cy;
        }
        var e: en.Mob = en.Mob.create(this.mobKind, this._level, this.cx, cy, dmgTier, lifeTier);
        var v: Int;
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
        eCd._setF(505413632, 1.5 * e.cd.baseFps, false);
        var eCd2: tool.Cooldown = e.cd;
        eCd2._setF(262144000, e.cd.baseFps, false);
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
            var offX: Float;
            if (i != 0 && i != n - 1) {
                offX = rnd(2.0, 4.0, true);
            } else {
                offX = 0.0;
            }
            var offY: Float;
            if (i != 0 && i != n - 1) {
                offY = rnd(2.0, 4.0, true);
            } else {
                offY = 0.0;
            }
            x = fromX + cos(a) * d * ((1 + i) / n) + offX;
            y = fromY + sin(a) * d * ((1 + i) / n) + offY;
            for (j in 0...5) {
                var ang: Float;
                ang = atan2(ly - y, lx - x);
                var p: HParticle;
                p = fx.allocTop(_assetsTile._fxLongLine[Std.random(_assetsTile._fxLongLine.length)], x + rnd(0.0, 1.0, true), y + rnd(0.0, 1.0, true), (null : { var __alloc: Int; }));
                var c: Int;
                c = lerpColor(cast(colorStart, Int), cast(colorEnd, Int), clamp(i / n + 0.5, 0.0, 1.0));
                var var331: Float;
                var331 = 16777215 >>> 16;
                var var334: Float;
                var334 = c >>> 16;
                var var337: Float;
                var337 = var331 + (var334 - var331) * 1.0;
                p.r = Std.int((var331 + (var334 - var331) * 1.0 > 0.0 ? var337 + 0.5 : (var337 < 0.0 ? var337 - 0.5 : 0.0))) / 255.0;
                var var351: Float;
                var351 = 16777215 >>> 8 & 255;
                var var123: Float;
                var123 = c >>> 8 & 255;
                var var358: Float;
                var358 = var351 + (var123 - var351) * 1.0;
                p.g = Std.int((var351 + (var123 - var351) * 1.0 > 0.0 ? var358 + 0.5 : (var358 < 0.0 ? var358 - 0.5 : 0.0))) / 255.0;
                var var370: Float;
                var370 = 16777215 & 255;
                var var125: Float;
                var125 = c & 255;
                var var375: Float;
                var375 = var370 + (var125 - var370) * 1.0;
                p.b = Std.int((var370 + (var125 - var370) * 1.0 > 0.0 ? var375 + 0.5 : (var375 < 0.0 ? var375 - 0.5 : 0.0))) / 255.0;
                p.setFadeS(rnd(0.6, 0.8) * (1.0 - i / n), 0.1 * j, 0.2 + 0.1 * j);
                var pT: h2d.Tile;
                pT = p.t;
                var width2: Int;
                width2 = pT.width;
                pT.dx = -Std.int(0.08 * pT.width);
                var height2: Int;
                height2 = pT.height;
                pT.dy = -Std.int(0.5 * pT.height);
                p.animXr = 0.08;
                p.animYr = 0.5;
                var var427: Float;
                var427 = sqrt(dist(x - lx, ly - y)) + step * 0.5 + rnd(0.0, 4.0);
                var pT2: h2d.Tile;
                pT2 = p.t;
                p.scaleX = var427 / p.t.width;
                p.scaleY = rnd(1.0, 1.5, true);
                p.rotation = ang + rnd(0.0, 0.02, true);
                p.set_lifeS(rnd(0.2, 0.3));
                var var452: Float;
                var452 = j * (0.2 * i / n);
                var pFps: Int;
                pFps = p.fps;
                var pFps2: Float;
                pFps2 = p.fps;
                var var455: Float;
                var455 = var452 * pFps2;
                var var457: Float;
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
        super.postUpdate();
        if (this.cd.fastCheck.exists(683671552)) {
            if (!this.cd._hasSetF(687865856, 0.1 * this.cd.baseFps, false)) {
                var wrap: ((Float, Float, Float) -> Float);
                wrap = MLib.fwrap;
                var sqrt: ((Float) -> Float);
                sqrt = Math.sqrt;
                var sin: ((Float) -> Float);
                sin = Math.sin;
                var signMod: ((Float, Float) -> Float);
                signMod = MLib.hMod;
                var sign: ((Float) -> Int);
                sign = MLib.sign;
                var round: ((Float) -> Int);
                round = MLib.round;
                var rnd: ((Float, Float, ?Bool) -> Float);
                rnd = Lib.rnd;
                var randRange: ((Float, Float, (Void -> Float)) -> Float);
                randRange = MLib.frandRange;
                var rand: ((Null<Int>, (Void -> Float)) -> Int);
                rand = MLib.rand;
                var rad: ((Float) -> Float);
                rad = MLib.toRad;
                var pow: ((Float, Float) -> Float);
                pow = Math.pow;
                var mod: ((Float, Float) -> Float);
                mod = MLib.sMod;
                var min: ((Float, Float) -> Float);
                min = MLib.fmin;
                var max: ((Float, Float) -> Float);
                max = MLib.fmax;
                var lerpColor: ((Int, Int, Float) -> Int);
                lerpColor = Color.interpolateInt;
                var lerp: ((Float, Float, Float) -> Float);
                lerp = MLib.lerp;
                var isNaN: ((Float) -> Bool);
                isNaN = Math.isNaN;
                var isEven: ((Int) -> Bool);
                isEven = MLib.isEven;
                var irnd: ((Int, Int, ?Bool) -> Int);
                irnd = Lib.irnd;
                var int: ((Int) -> Int);
                int = (v) -> v;
                var imin: ((Int, Int) -> Int);
                imin = MLib.min;
                var floor: ((Float) -> Int);
                floor = MLib.floor;
                var distGx: ((Float, Float, Float, Float) -> Float);
                var dist: ((Float, Float) -> Float);
                distGx = MathEx.dist;
                var distBetween: ((Float, Float, Float, Float) -> Float);
                distBetween = Lib.distance;
                dist = MLib.dist2Sq;
                var deg: ((Float) -> Float);
                deg = MLib.toDeg;
                var cos: ((Float) -> Float);
                cos = Math.cos;
                var fx: Fx;
                fx = this._level.fx;
                var x: Float;
                x = super.get_headX();
                var y: Float;
                y = this.get_headY();
                var _assetsTile: tool.FxTileCache;
                _assetsTile = Assets.fxTile;
                var var101: Float;
                var101 = this.cd._getRatio(683671552);
                var color: Int;
                color = 12993279;
                var clamp: ((Float, Float, Float) -> Float);
                clamp = MLib.fclamp;
                var ceil: ((Float) -> Int);
                ceil = MLib.ceil;
                var brightnessInt: ((Int, Float) -> Int);
                brightnessInt = Color.brightnessInt;
                var atan2: ((Float, Float) -> Float);
                atan2 = Math.atan2;
                var abs: ((Float) -> Float);
                abs = MLib.fabs;
                var PIHALF: Float;
                PIHALF = 1.5707963267948966;
                var PI2: Float;
                PI2 = 6.283185307179586;
                var PI: Float;
                PI = 3.141592653589793;
                var GRID: Int;
                GRID = 24;
                var ratio: Float;
                ratio = 1.0 - var101;
                var maxAlpha: Float;
                maxAlpha = 0.2 + 0.8 * ratio;
                var p: HParticle;
                p = fx.allocBg(_assetsTile._fxDirt[Std.random(_assetsTile._fxDirt.length)], x + rnd(0.0, 2.0, true), y + rnd(0.0, 2.0, true), (null : { var __alloc: Int; }));
                var colorRatio: Float = 1.0;
                var var6: Float = (16777215 >>> 16 : UInt);
                var var8: Float = var6 + (((color >>> 16) : UInt) - var6) * colorRatio;
                p.r = Std.int((var8 > 0.0 ? var8 + 0.5 : (var8 < 0.0 ? var8 - 0.5 : 0.0))) / 255.0;
                var var33: Float = (16777215 >>> 8 & 255 : UInt);
                var var40: Float = var33 + (((color >>> 8 & 255) : UInt) - var33) * colorRatio;
                p.g = Std.int((var40 > 0.0 ? var40 + 0.5 : (var40 < 0.0 ? var40 - 0.5 : 0.0))) / 255.0;
                var var52: Float = (16777215 & 255 : UInt);
                var var57: Float = var52 + (((color & 255) : UInt) - var52) * colorRatio;
                p.b = Std.int((var57 > 0.0 ? var57 + 0.5 : (var57 < 0.0 ? var57 - 0.5 : 0.0))) / 255.0;
                p.setFadeS(rnd(0.5, 0.9) * maxAlpha, 0.2, 0.2);
                p.dx = 0.0;
                p.dy = 0.0;
                var var182: Float;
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
                var out3: haxe.io.BytesBuffer;
                out3 = __ctx.out;
                if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                    (@:privateAccess out3.__expand(0));
                }
                var b3: hl.Bytes;
                b3 = (@:privateAccess out3.b);
                var pos3: Int;
                pos3 = (@:privateAccess out3.pos);
                @:privateAccess out3.pos = pos3 + 1;
                b3[pos3] = var20;
            } else {
                var out4: haxe.io.BytesBuffer;
                out4 = __ctx.out;
                if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                    (@:privateAccess out4.__expand(0));
                }
                var b4: hl.Bytes;
                b4 = (@:privateAccess out4.b);
                var pos4: Int;
                pos4 = (@:privateAccess out4.pos);
                @:privateAccess out4.pos = pos4 + 1;
                b4[pos4] = 128;
                var out5: haxe.io.BytesBuffer;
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
        super.unserialize(__ctx);
        var var15: Int = __ctx.input.get(__ctx.inPos++);
        if (var15 == 128) {
            var15 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var v0: String;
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
