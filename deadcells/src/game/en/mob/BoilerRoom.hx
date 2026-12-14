// This file has been completely decompiled.
package en.mob;

import achievements.EAchievement;
import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Room;
import libs.heaps.HParticle;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import libs.misc.Bresenham;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import shader.GlowKey;
import tool.Cooldown.__ClosureCtx_12410;
import tool.Cooldown.__ClosureCtx_12415;
import tool.Cooldown.__ClosureCtx_12419;
import tool.Cooldown.__ClosureCtx_12421;
import tool.Cooldown.__ClosureCtx_12423;
import tool.Cooldown.__ClosureCtx_12428;
import tool.Cooldown.__ClosureCtx_12432;
import tool.Cooldown.__ClosureCtx_12436;
import tool.Cooldown.__ClosureCtx_12441;
class BoilerRoom extends en.Mob {
    public static var __eclids: Array<Int> = [36676, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.BoilerRoom);

    public var areaVertUp: tool.Area;
    public var areaVertBot: tool.Area;
    public var tentacles: Array<en.mob.AnimatedPaw>;
    public var tentacleCount: Int;
    public var hitPosition: tool.FPoint;
    public var chargePosition: tool.FPoint;
    public var cachedPosition: tool.FPoint;
    public var hasCCTarget: Bool;
    public var cachedPawMode: Bool;
    public var oneWayToDestroyCandidates: Array<en.inter.BreakableOneWay>;
    public var bodyAnimatedX: Bool;
    public var bodyAnimatedY: Bool;
    public var animPositionX: Float;
    public var animPositionY: Float;
    public var bodyChargePositionY: Float;
    public var bodyChargePositionX: Float;
    public var bodyHitPositionX: Float;
    public var bodyHitPositionY: Float;
    public var path: Array<tool.CPoint>;
    public var moveTo: tool.CPoint;
    public var targetPoint: tool.CPoint;
    public var eye: HSprite;
    public var eyeGlowShader: GlowKey;
    public var inCeiling: Bool;
    public var t: Float;
    public var black: Bool;
    public var moveSounds: Array<hxd.res.Sound>;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int, _black: Bool) {
        this.inCeiling = false;
        this.tentacleCount = 10;
        var mobKind: String = (_black ? "BlackBoilerRoom" : "BoilerRoom");
        super(lvl, x, y, mobKind, dmgTier, lifeTier);
        this.hei = 19.200000000000003;
        this.radius = 36.0;
        this.pfEndMinDist = 2;
        this.t = 0.0;
        this.hasGravity = false;
        this.collisionMode = CollisionMode.IgnoreOneWay;
        this.black = _black;
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int, _black: Bool): en.mob.BoilerRoom {
        var e: en.mob.BoilerRoom = new en.mob.BoilerRoom(lvl, x, y, dmgTier, lifeTier, _black);
        e.init();
        return e;
    }

    public function get_eyePosX(): Float {
        if (this.dir > 0) {
            return this.spr.x + 4.0;
        }
        return this.spr.x - 3.0;
    }

    public function get_eyePosY(): Float {
        return this.spr.y + 5.0;
    }

    public override function get_targetSprPosX(): Float {
        if (this.bodyAnimatedX) {
            return this.animPositionX;
        }
        return (this.cx + this.xr) * 24.0;
    }

    public override function get_targetSprPosY(): Float {
        var var58: Float;
        if (this.bodyAnimatedY) {
            return this.animPositionY;
        }
        if (!super.hasSkillCharging() && !super.aiLocked() && !this.isCrawling() && this.aTarget != null) {
            var var28: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var propsBounceMagnitude: Null<Float> = this._infos.props.bounceMagnitude;
            var t2: Float = this.t;
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            return var28 + cast(propsBounceMagnitude, Float) * Math.cos(t2 * cast(this._infos.props.bounceFrequence, Float) * 2.0);
        }
        if (!super.hasSkillCharging() && !super.aiLocked() && !this.isCrawling()) {
            var58 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
        } else {
            return (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        }
        var propsBounceMagnitude2: Null<Float> = this._infos.props.bounceMagnitude;
        var t3: Float = this.t;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        return var58 + cast(propsBounceMagnitude2, Float) * Math.cos(t3 * cast(this._infos.props.bounceFrequence, Float));
    }

    public override function get_globalUiX(): Float {
        var lastSprX2: Float = this.lastSprX;
        return (((this.cx + this.xr) * 24.0 - lastSprX2) * (this._level.accu * 0.5) + lastSprX2) * this._level.scroller.scaleX + this._level.scroller.x;
    }

    public override function get_globalUiY(): Float {
        var lastSprY2: Float = this.lastSprY;
        return (((this.cy + this.yr) * 24.0 - this.hei * 0.5 - lastSprY2) * (this._level.accu * 0.5) + lastSprY2) * this._level.scroller.scaleY + this._level.scroller.y;
    }

    public override function init(): Void {
        super.init();
        this.hitPosition = new tool.FPoint(0.0, 0.0);
        this.chargePosition = new tool.FPoint(0.0, 0.0);
        this.cachedPosition = new tool.FPoint(0.0, 0.0);
        this.hasCCTarget = false;
        this.cachedPawMode = false;
        this.oneWayToDestroyCandidates = ([] : Array<en.inter.BreakableOneWay>);
        this.bodyAnimatedX = false;
        this.bodyAnimatedY = false;
        this.animPositionX = 0.0;
        this.animPositionY = 0.0;
        this.initPaws();
        this.initEye();
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var var60: Int = -16777216 | cast(this._infos.props.color, Int);
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        super.setGlowColor(var60, -16777216 | cast(this._infos.props.color2, Int), null, null);
        this.path = ([] : Array<tool.CPoint>);
        this.moveTo = null;
        this.targetPoint = null;
        if (tool.BoilerRoomNavigation.instance == null) {
            new tool.BoilerRoomNavigation(this._level);
        } else {
            if (tool.BoilerRoomNavigation.instance.level != this._level) {
                tool.BoilerRoomNavigation.instance.setLevel(this._level);
            }
        }
        super.setAffectS(64, 99999.0, 0.0, null);
        this.updateIsInCeilingState();
        this.moveSounds = [(cast hxd.Res.get_loader().loadCache("sfx/enm/enm_staphy_move1.wav", hxd.res.Sound) : hxd.res.Sound), (cast hxd.Res.get_loader().loadCache("sfx/enm/enm_staphy_move2.wav", hxd.res.Sound) : hxd.res.Sound), (cast hxd.Res.get_loader().loadCache("sfx/enm/enm_staphy_move3.wav", hxd.res.Sound) : hxd.res.Sound), (cast hxd.Res.get_loader().loadCache("sfx/enm/enm_staphy_move4.wav", hxd.res.Sound) : hxd.res.Sound), (cast hxd.Res.get_loader().loadCache("sfx/enm/enm_staphy_move5.wav", hxd.res.Sound) : hxd.res.Sound), (cast hxd.Res.get_loader().loadCache("sfx/enm/enm_staphy_move6.wav", hxd.res.Sound) : hxd.res.Sound), (cast hxd.Res.get_loader().loadCache("sfx/enm/enm_staphy_move7.wav", hxd.res.Sound) : hxd.res.Sound)];
    }

    public function updateIsInCeilingState(): Void {
        var var13: Bool;
        var map2: LevelMap = this._level.map;
        var cx2: Int = this.cx;
        var var16: Int = this.cy + 1;
        if (cx2 < 0 || cx2 >= map2.wid || var16 < 0 || var16 >= map2.hei || map2.collisions[cx2 + var16 * map2.wid] & 1 != 0) {
            var map3: LevelMap = this._level.map;
            var cx3: Int = this.cx;
            var var33: Int = this.cy - 1;
            var13 = cx3 < 0 || cx3 >= map3.wid || var33 < 0 || var33 >= map3.hei || map3.collisions[cx3 + var33 * map3.wid] & 1 != 0;
        } else {
            var13 = false;
        }
        if (var13) {
            this.inCeiling = true;
        }
    }

    public function initEye(): Void {
        if (this.eye != null) {
            var eye3: HSprite = this.eye;
            if (eye3 != null && eye3.parent != null) {
                eye3.parent.removeChild(eye3);
            }
        }
        var get2: SpriteLib = Assets.lib.get("atlas/boilerroom.atlas");
        var var10: Null<Int> = 0;
        var var12: Null<Float> = 0.5;
        var var13: Null<Float> = 0.5;
        if (var13 == null) {
            var13 = 0.0;
        }
        if (var12 == null) {
            var12 = 0.0;
        }
        if (var10 == null) {
            var10 = 0;
        }
        var hSprite: HSprite = new HSprite(get2, "fxEyeGlow", var10, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var12, Float);
        pivot2.centerFactorY = cast(var13, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.eye = hSprite;
        var eye2: HSprite = this.eye;
        eye2.posChanged = true;
        eye2.rotation = 1.57;
        this.eye.blendMode = h2d.BlendMode.Add;
        this.eyeGlowShader = new GlowKey(null);
        (cast this.eye.addShader(this.eyeGlowShader) : GlowKey);
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var propsColor: Int = cast(this._infos.props.color, Int);
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var var32: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
        var32[0] = cast { inner: propsColor, outer: this._infos.props.color2 };
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(var32);
        this.eyeGlowShader.setGlowDatas(colorsData);
        this._level.scroller.addChildAt(this.eye, Const.DP_ROOM_MAIN);
    }

    public override function canCrawlThrought(x: Int, y: Int): Bool {
        var var3: LevelMap;
        var var17: Int;
        if (this._level == null) {
            var3 = null;
        } else {
            var3 = this._level.map;
        }
        if (x >= 0 && x < var3.wid && y >= 0 && y < var3.hei) {
            var17 = var3.collisions[x + y * var3.wid];
        } else {
            return false;
        }
        return var17 & 64 != 0;
    }

    public function initPaws(): Void {
        var tentacles2: Array<en.mob.AnimatedPaw>;
        var var13: SpriteLib;
        var animatedPaw: en.mob.AnimatedPaw;
        var mode: en.mob.PawMode;
        var propsFixedCD: Null<Float>;
        var var63: Float;
        var props2: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; };
        var moveCD2: Null<Float>;
        var startingCD: Float;
        var var90: en.mob.AnimatedPaw;
        var props3: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; };
        var moveCD3: Null<Float>;
        var var106: en.mob.AnimatedPaw;
        var props4: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; };
        var fixedCD2: Null<Float>;
        var var122: en.mob.AnimatedPaw;
        var props5: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; };
        var yStepOffset2: Null<Float>;
        var var137: en.mob.AnimatedPaw;
        var glowInnerColor2: Null<Int>;
        this.tentacles = ([] : Array<en.mob.AnimatedPaw>);
        var stepAng: Float = 2.0 * Math.PI / this.tentacleCount;
        var tentacleCount2: Int = this.tentacleCount;
        for (i in 0...tentacleCount2) {
            tentacles2 = cast this.tentacles;
            if (this.black) {
                var13 = Assets.lib.get("atlas/blackboilerroom.atlas");
            } else {
                var13 = Assets.lib.get("atlas/boilerroom.atlas");
            }
            animatedPaw = new en.mob.AnimatedPaw(this, var13, null, true);
            tentacles2[i] = animatedPaw;
            if (i < this.tentacleCount / 2.0) {
                mode = en.mob.PawMode.Ground;
            } else {
                mode = en.mob.PawMode.Ceiling;
            }
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            propsFixedCD = this._infos.props.fixedCD;
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var63 = cast(propsFixedCD, Float);
            props2 = this._infos.props;
            moveCD2 = props2.moveCD;
            startingCD = i * (var63 + cast(props2.moveCD, Float)) / this.tentacleCount;
            this.tentacles[i].init(this._level, 8, 5, mode, startingCD, stepAng * i + stepAng / 2.0);
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var90 = this.tentacles[i];
            props3 = this._infos.props;
            moveCD3 = props3.moveCD;
            var90.moveCD = cast(props3.moveCD, Float);
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var106 = this.tentacles[i];
            props4 = this._infos.props;
            fixedCD2 = props4.fixedCD;
            var106.fixedCD = cast(props4.fixedCD, Float);
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var122 = this.tentacles[i];
            props5 = this._infos.props;
            yStepOffset2 = props5.yStepOffset;
            var122.yStepOffset = cast(props5.yStepOffset, Float);
            this.tentacles[i].set_hasClaw(true);
            var137 = this.tentacles[i];
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            glowInnerColor2 = this._infos.glowInnerColor;
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var137.setGlowColor(cast(glowInnerColor2, Int), cast(this._infos.glowOuterColor, Int));
        }
        this._level.scroller.over(this.spr);
    }

    public override function dispose(): Void {
        super.dispose();
        var tentacleCount2: Int = this.tentacleCount;
        for (i in 0...tentacleCount2) {
            if (this.tentacles[i] != null) {
                this.tentacles[i].dispose();
            }
            this.tentacles[i] = null;
        }
        var path2: Array<tool.CPoint> = cast this.path;
        path2.splice(0, path2.length);
        var eye2: HSprite = this.eye;
        if (eye2 != null && eye2.parent != null) {
            eye2.parent.removeChild(eye2);
        }
        this.eye = null;
    }

    public override function initGfx(): Void {
        super.initGfx();
        if (this.black) {
            var get2: SpriteLib = Assets.lib.get("atlas/blackboilerroom.atlas");
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/blackboilerroom_n.png", hxd.res.Image) : hxd.res.Image)));
        } else {
            var get3: SpriteLib = Assets.lib.get("atlas/boilerroom.atlas");
            var loader2: hxd.res.Loader = hxd.Res.get_loader();
            super.initSprite(get3, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader2.loadCache("atlas/boilerroom_n.png", hxd.res.Image) : hxd.res.Image)));
        }
        var spr2: HSprite = this.spr;
        var var59: Float = 0.9 + Math.random() * 0.09999999999999998;
        spr2.posChanged = true;
        spr2.scaleX = var59;
        spr2.posChanged = true;
        spr2.scaleY = var59;
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15 || this.moveBlocked(), true, null);
        var anim: AnimManager = this.spr.get_anim();
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        anim.registerStateAnim("idle", 0, this._infos.props.idleAnimSpeed, null, true, null);
        this.spr.get_anim().registerTransition("idle", "stun", "idleToStun", null, null, null);
    }

    public override function setElite(disableEliteSkill: Bool): Void {
        super.setElite(disableEliteSkill);
        this.spr.get_anim().setStateAnimSpeed("walk", 2.0);
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        for (tentacle in this.tentacles) {
            tentacle.setVisible(!this.isOutOfGame && this.visible);
            this.eye.set_visible(!this.isOutOfGame && this.visible);
        }
    }

    public override function initSkills(): Void {
        super.initSkills();
        if (this.black) {
            return;
        }
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("ccTop");
        if (this.areaVertUp == null) {
            this.areaVertUp = new tool.Area(inf.radius * 24.0, cast(inf.props.height, Float) * 24.0);
            this.areaVertUp.setRelativePos(this, 0.0, -this.areaVertUp.heiPx * 0.5);
        }
        inf = super.getOldSkillInfos("ccTop");
        var atk: OldSkill = super.createOldSkill("ccTop", null);
        var announced: Array<Dynamic> = [false];
        atk.setTimers(inf.charge, inf.coolDown, null);
        atk.hitFrame = inf.hitFrame * 2;
        atk.useSoundsFromMob(inf);
        atk.dynOnChargeStart = (__anon_27488).bind(__ClosureCtx_12410.Ctx(inf, atk, announced, this));
        atk.dynOnCharging = (__anon_27491).bind(__ClosureCtx_12410.Ctx(inf, atk, announced, this), _);
        atk.dynOnChargeComplete = (__anon_27494).bind(__ClosureCtx_12415.Ctx(atk, this));
        atk.dynOnExecute = (__anon_27498).bind(__ClosureCtx_12419.Ctx(inf, this), _);
        atk.dynOnAttackAnim = (__anon_27499).bind(__ClosureCtx_12421.Ctx(inf, atk, this));
        inf = super.getOldSkillInfos("ccBot");
        if (this.areaVertBot == null) {
            this.areaVertBot = new tool.Area(inf.radius * 24.0, cast(inf.props.height, Float) * 24.0);
            this.areaVertBot.setRelativePos(this, 0.0, this.areaVertBot.heiPx * 0.5);
        }
        var atk2: OldSkill = super.createOldSkill("ccBot", null);
        var announced1: Array<Dynamic> = [false];
        atk2.setTimers(inf.charge, inf.coolDown, null);
        atk2.hitFrame = inf.hitFrame * 2;
        atk2.useSoundsFromMob(inf);
        atk2.dynOnChargeStart = (__anon_27500).bind(__ClosureCtx_12423.Ctx(this, inf, atk2, announced1));
        atk2.dynOnCharging = (__anon_27503).bind(__ClosureCtx_12423.Ctx(this, inf, atk2, announced1), _);
        atk2.dynOnChargeComplete = (__anon_27506).bind(__ClosureCtx_12428.Ctx(this, atk2));
        atk2.dynOnExecute = (__anon_27510).bind(__ClosureCtx_12432.Ctx(this, inf), _);
        atk2.dynOnAttackAnim = () -> {
        if (inf.fxId != null) {
            var p: HParticle = this._level.fx.playEnmAnimTop(inf.fxId, (this.cx + this.xr) * 24.0, this.animPositionY, this.dir, 1.0, atk2.getCastSpeed(), null);
            this._level.fx.attachToEntity(p, this, null, null);
        }
        return;
    };
        var inf1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("ccBody");
        var announced2: Array<Dynamic> = [false];
        var atk1: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
        atk1.addFrontRect(inf1.radius, cast(inf1.props.height, Float), null, null, null);
        atk1.setTimers(inf1.charge, inf1.coolDown, null);
        atk1.useSoundsFromMob(inf1);
        atk1.canUse = function(): Bool {
        if (!this.isCrawling()) {
            return !this.moveBlocked();
        }
        return false;
    };
        atk1.dynOnChargeStart = (__anon_27513).bind(__ClosureCtx_12436.Ctx(this, inf1, announced2, atk1));
        atk1.dynOnCharging = (__anon_27518).bind(__ClosureCtx_12436.Ctx(this, inf1, announced2, atk1), _);
        atk1.dynOnChargeComplete = (__anon_27523).bind(__ClosureCtx_12441.Ctx(this, atk1));
        atk1.dynOnTouchEntity = (inf) -> {
        var attackData: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf1.power, null);
        tool.atk.AttackUtils.hit(attackData, inf);
        if (attackData.isSuccess()) {
            inf.bump(this.dir * cast(inf1.props.bump, Float), 0.1, null);
            inf.setAffectS(8, cast(inf1.props.duration, Float), 0.0, null);
        }
        return;
    };
        atk1.dynOnExecute = (inf) -> {
        var oneWayToDestroyCandidatesLength: Int = this.oneWayToDestroyCandidates.length;
        if (oneWayToDestroyCandidatesLength != 0) {
            this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_staphy_break_wall.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
            for (e in this.oneWayToDestroyCandidates) {
                e.kill();
            }
            var oneWayToDestroyCandidates2: Array<Dynamic> = this.oneWayToDestroyCandidates;
            oneWayToDestroyCandidates2.splice(0, oneWayToDestroyCandidates2.length);
        }
        this.lockAiS(inf1.lockAiAfter);
        return;
    };
    }

    public override function interruptSkills(): Void {
        super.interruptSkills();
        this.bodyAnimatedX = this.bodyAnimatedY = false;
    }

    public override function onAffectChange(x: Int, isActive: Bool): Void {
        super.onAffectChange(x, isActive);
        if ((x == 8 || x == 15 || x == 23) && isActive) {
            this.interruptSkills();
        }
    }

    public override function getMoveSpeedMul(): Float {
        var var9: Null<Float>;
        var var29: Null<Float>;
        var moveSpeedMul: Float = super.getMoveSpeedMul();
        if (this.aTarget != null) {
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var9 = this._infos.props.runFactor;
        } else {
            var9 = cast 1;
        }
        if (this.isCrawling()) {
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var29 = this._infos.props.runFactor;
        } else {
            var29 = cast 1;
        }
        return moveSpeedMul * cast(var9, Float) * cast(var29, Float);
    }

    public function isCrawling(): Bool {
        var var1: LevelMap;
        var var17: Int;
        if (this._level == null) {
            var1 = null;
        } else {
            var1 = this._level.map;
        }
        var cx2: Int = this.cx;
        var cy2: Int = this.cy;
        if (cx2 >= 0 && cx2 < var1.wid && cy2 >= 0 && cy2 < var1.hei) {
            var17 = var1.collisions[cx2 + cy2 * var1.wid];
        } else {
            return false;
        }
        return var17 & 64 != 0;
    }

    public override function inDetectArea(e: Entity): Bool {
        var var3: Room;
        var var5: LevelMap;
        var var36: Room;
        var var38: LevelMap;
        var var44: Int;
        var var46: LevelMap;
        var cx2: Int;
        var cy2: Int;
        var var54: Int;
        var var59: Int;
        var var61: LevelMap;
        var eCx: Int;
        var eCy: Int;
        var var73: Int;
        var var78: Room;
        var var80: LevelMap;
        var var16: Room;
        var var86: LevelMap;
        var var90: Bool;
        var var17: Float;
        var var91: Float;
        var var98: Float;
        var var111: Float;
        if (!this.black) {
            if (this._level == null) {
                var3 = null;
            } else {
                if (this._level == null) {
                    var5 = null;
                } else {
                    var5 = this._level.map;
                }
                var3 = var5.getRoomAt(this.cx, this.cy);
            }
            if (var3 != null) {
                if (e._level == null) {
                    var36 = null;
                } else {
                    if (e._level == null) {
                        var38 = null;
                    } else {
                        var38 = e._level.map;
                    }
                    var36 = var38.getRoomAt(e.cx, e.cy);
                }
                if (var36 != null) {
                    if (this._level == null) {
                        var44 = -1;
                    } else {
                        if (this._level == null) {
                            var46 = null;
                        } else {
                            var46 = this._level.map;
                        }
                        cx2 = this.cx;
                        cy2 = this.cy;
                        if (cx2 >= 0 && cx2 < var46.wid && cy2 >= 0 && cy2 < var46.hei) {
                            var54 = var46.cellToRoom[cx2 + cy2 * var46.wid];
                        } else {
                            var54 = -1;
                        }
                        var44 = var54;
                    }
                    if (e._level == null) {
                        var59 = -1;
                    } else {
                        if (e._level == null) {
                            var61 = null;
                        } else {
                            var61 = e._level.map;
                        }
                        eCx = e.cx;
                        eCy = e.cy;
                        if (eCx >= 0 && eCx < var61.wid && eCy >= 0 && eCy < var61.hei) {
                            var73 = var61.cellToRoom[eCx + eCy * var61.wid];
                        } else {
                            var73 = -1;
                        }
                        var59 = var73;
                    }
                    if (var44 != var59) {
                        if (this._level == null) {
                            var78 = null;
                        } else {
                            if (this._level == null) {
                                var80 = null;
                            } else {
                                var80 = this._level.map;
                            }
                            var78 = var80.getRoomAt(this.cx, this.cy);
                        }
                        if (e._level == null) {
                            var16 = null;
                        } else {
                            if (e._level == null) {
                                var86 = null;
                            } else {
                                var86 = e._level.map;
                            }
                            var16 = var86.getRoomAt(e.cx, e.cy);
                        }
                        var90 = var78.isConnected(var16);
                    } else {
                        var90 = true;
                    }
                } else {
                    var90 = false;
                }
            } else {
                var90 = false;
            }
        } else {
            var90 = false;
        }
        if (var90) {
            if (e == null) {
                var17 = 99999.0;
            } else {
                if (e == null) {
                    var91 = 99999.0;
                } else {
                    var98 = this.cx + this.xr - (e.cx + e.xr);
                    var111 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                    var91 = var98 * var98 + var111 * var111;
                }
                var17 = Math.sqrt(var91);
            }
        } else {
            return false;
        }
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        return var17 <= (cast 15) * cast(this._infos.props.range, Float);
    }

    public override function behaviourAi(): Void {
        var var102: Int;
        var path2: Array<tool.CPoint>;
        var o: tool.Team.TeamIterator;
        var var121: tool.Team;
        var o1: Entity;
        var inSanctuaryRoom2: Bool;
        var var30: Room;
        var var32: LevelMap;
        var var33: Room;
        var var132: LevelMap;
        var o1Affects: Array<Dynamic>;
        var ccTopSkill: OldSkill;
        var ccBotSkill: OldSkill;
        var isReady2: Bool;
        var areaVertUp2: tool.Area;
        var var151: Float;
        var relativeTo3: Entity;
        var cx2: Int;
        var cx3: Float;
        var xr2: Float;
        var var158: Float;
        var relativeTo2: Entity;
        var o1Cx: Int;
        var o1Cx2: Float;
        var o1Xr: Float;
        var var168: Float;
        var o1Radius: Float;
        var var170: Float;
        var widPx2: Float;
        var var181: Float;
        var relativeTo4: Entity;
        var cx4: Int;
        var cx5: Float;
        var xr3: Float;
        var var188: Float;
        var relativeTo5: Entity;
        var o1Cx3: Int;
        var o1Cx4: Float;
        var o1Xr2: Float;
        var var199: Float;
        var o1Radius2: Float;
        var var201: Float;
        var widPx3: Float;
        var var43: Bool;
        var var212: Float;
        var relativeTo6: Entity;
        var relativeTo7: Entity;
        var cy3: Int;
        var cy4: Float;
        var yr2: Float;
        var var228: Float;
        var relativeTo8: Entity;
        var relativeTo9: Entity;
        var cy5: Int;
        var cy6: Float;
        var yr3: Float;
        var var241: Float;
        var hei2: Float;
        var o1Cy: Int;
        var o1Cy2: Float;
        var o1Yr: Float;
        var var252: Float;
        var o1Hei: Float;
        var var256: Float;
        var o1Hei2: Float;
        var var260: Float;
        var widPx4: Float;
        var var45: Bool;
        var var272: Float;
        var relativeTo10: Entity;
        var relativeTo11: Entity;
        var cy7: Int;
        var cy8: Float;
        var yr4: Float;
        var var288: Float;
        var relativeTo12: Entity;
        var relativeTo13: Entity;
        var cy9: Int;
        var cy10: Float;
        var yr5: Float;
        var var301: Float;
        var hei3: Float;
        var o1Cy3: Int;
        var o1Cy4: Float;
        var o1Yr2: Float;
        var var312: Float;
        var o1Hei3: Float;
        var var316: Float;
        var o1Hei4: Float;
        var var320: Float;
        var widPx5: Float;
        var var148: Bool;
        var var334: Float;
        var relativeTo14: Entity;
        var cx6: Int;
        var cx7: Float;
        var xr4: Float;
        var var341: Float;
        var relativeTo15: Entity;
        var o1Cx5: Int;
        var o1Cx6: Float;
        var o1Xr3: Float;
        var var352: Float;
        var o1Radius3: Float;
        var var354: Float;
        var widPx6: Float;
        var var360: Float;
        var relativeTo16: Entity;
        var cx8: Int;
        var cx9: Float;
        var xr5: Float;
        var var367: Float;
        var relativeTo17: Entity;
        var o1Cx7: Int;
        var o1Cx8: Float;
        var o1Xr4: Float;
        var var378: Float;
        var o1Radius4: Float;
        var var380: Float;
        var widPx7: Float;
        var var385: Bool;
        var var387: Float;
        var relativeTo18: Entity;
        var relativeTo19: Entity;
        var cy11: Int;
        var cy12: Float;
        var yr6: Float;
        var var403: Float;
        var relativeTo20: Entity;
        var relativeTo21: Entity;
        var cy13: Int;
        var cy14: Float;
        var yr7: Float;
        var var416: Float;
        var hei4: Float;
        var o1Cy5: Int;
        var o1Cy6: Float;
        var o1Yr3: Float;
        var var427: Float;
        var o1Hei5: Float;
        var var431: Float;
        var o1Hei6: Float;
        var var435: Float;
        var heiPx2: Float;
        var var440: Bool;
        var var442: Float;
        var relativeTo22: Entity;
        var relativeTo23: Entity;
        var cy15: Int;
        var cy16: Float;
        var yr8: Float;
        var var458: Float;
        var relativeTo24: Entity;
        var relativeTo25: Entity;
        var cy17: Int;
        var cy18: Float;
        var yr9: Float;
        var var471: Float;
        var hei5: Float;
        var o1Cy7: Int;
        var o1Cy8: Float;
        var o1Yr4: Float;
        var var482: Float;
        var o1Hei7: Float;
        var var486: Float;
        var o1Hei8: Float;
        var var490: Float;
        var heiPx3: Float;
        var var500: Float;
        var relativeTo26: Entity;
        var cx10: Int;
        var cx11: Float;
        var xr6: Float;
        var var505: Float;
        var relativeTo27: Entity;
        var var516: Float;
        var relativeTo28: Entity;
        var relativeTo29: Entity;
        var cy19: Int;
        var cy20: Float;
        var yr10: Float;
        var var530: Float;
        var relativeTo30: Entity;
        var relativeTo31: Entity;
        var cy21: Int;
        var cy22: Float;
        var yr11: Float;
        var var544: Float;
        var hei6: Float;
        var o1Cx9: Int;
        var o1Cx10: Float;
        var o1Xr5: Float;
        var var558: Float;
        var o1Cy9: Int;
        var o1Cy10: Float;
        var o1Yr5: Float;
        var var564: Float;
        var o1Hei9: Float;
        var var568: Float;
        var widPx8: Float;
        var var581: Float;
        var o1Radius5: Float;
        var var583: Float;
        var widPx9: Float;
        var var585: Float;
        var o1Radius6: Float;
        var var596: Float;
        var relativeTo32: Entity;
        var cx12: Int;
        var cx13: Float;
        var xr7: Float;
        var var601: Float;
        var relativeTo33: Entity;
        var o1Cx11: Int;
        var o1Cx12: Float;
        var o1Xr6: Float;
        var var615: Float;
        var widPx10: Float;
        var var619: Float;
        var o1Radius7: Float;
        var var626: Float;
        var relativeTo34: Entity;
        var cx14: Int;
        var cx15: Float;
        var xr8: Float;
        var var631: Float;
        var relativeTo35: Entity;
        var o1Cx13: Int;
        var o1Cx14: Float;
        var o1Xr7: Float;
        var var643: Float;
        var widPx11: Float;
        var var649: Float;
        var o1Radius8: Float;
        var var654: Bool;
        var var657: Float;
        var relativeTo36: Entity;
        var relativeTo37: Entity;
        var cy23: Int;
        var cy24: Float;
        var yr12: Float;
        var var671: Float;
        var relativeTo38: Entity;
        var relativeTo39: Entity;
        var cy25: Int;
        var cy26: Float;
        var yr13: Float;
        var var685: Float;
        var hei7: Float;
        var o1Cy11: Int;
        var o1Cy12: Float;
        var o1Yr6: Float;
        var var699: Float;
        var o1Hei10: Float;
        var var703: Float;
        var heiPx4: Float;
        var var707: Float;
        var o1Radius9: Float;
        var var712: Bool;
        var var715: Float;
        var relativeTo40: Entity;
        var relativeTo41: Entity;
        var cy27: Int;
        var cy28: Float;
        var yr14: Float;
        var var729: Float;
        var relativeTo42: Entity;
        var relativeTo43: Entity;
        var cy29: Int;
        var cy30: Float;
        var yr15: Float;
        var var743: Float;
        var hei8: Float;
        var o1Cy13: Int;
        var o1Cy14: Float;
        var o1Yr7: Float;
        var var757: Float;
        var o1Hei11: Float;
        var var761: Float;
        var heiPx5: Float;
        var var765: Float;
        var o1Radius10: Float;
        var is2: Bool;
        var var796: Bool;
        var var778: LevelMap;
        var o1Cx15: Int;
        var o1Cy15: Int;
        var wid4: Int;
        var o1Cx16: Int;
        var var799: Int;
        var o1Cy16: Int;
        var var809: Bool;
        var cx16: Int;
        var cx17: Float;
        var xr9: Float;
        var var818: Int;
        var cy31: Int;
        var cy32: Float;
        var yr16: Float;
        var var824: Float;
        var hei9: Float;
        var var831: Int;
        var o1Cx17: Int;
        var o1Cx18: Float;
        var o1Xr8: Float;
        var var840: Int;
        var o1Cy17: Int;
        var o1Cy18: Float;
        var o1Yr8: Float;
        var var846: Float;
        var o1Hei12: Float;
        var var853: Int;
        var var854: Int;
        var var855: Int;
        var var856: Int;
        var var17: Int;
        var var858: LevelMap;
        var wid2: Int;
        var var877: Bool;
        var wid5: Int;
        var var51: LevelMap;
        var var896: Array<Int>;
        var var897: Int;
        var var899: Int;
        var var901: Int;
        var var62: Bool;
        var var944: LevelMap;
        var var946: Int;
        var wid6: Int;
        var var949: Int;
        var var64: Bool;
        var fastSpots2: Array<SpotFlags>;
        var var65: SpotFlags;
        var var957: Int;
        var var963: LevelMap;
        var wid7: Int;
        var var985: Bool;
        var wid8: Int;
        var var60: LevelMap;
        var var1004: Array<Int>;
        var var1005: Int;
        var var1007: Int;
        var var1009: Int;
        var var66: Bool;
        var var1054: LevelMap;
        var var1056: Int;
        var wid9: Int;
        var var1059: Int;
        var var67: Bool;
        var fastSpots3: Array<SpotFlags>;
        var var1064: SpotFlags;
        var var1068: Int;
        var var1073: Bool;
        var var1076: Int;
        var var1077: Int;
        var var1079: Int;
        var var1081: Int;
        var var1082: Bool;
        var var1083: Int;
        var var1084: Int;
        var var1085: Int;
        var var1086: Int;
        var var1088: Int;
        var var1092: Int;
        var var71: Int;
        var var72: Int;
        var var1093: Bool;
        var var74: Int;
        var var1096: LevelMap;
        var wid3: Int;
        var var1115: Bool;
        var wid10: Int;
        var var1129: LevelMap;
        var var1135: Array<Int>;
        var var1136: Int;
        var var1138: Int;
        var var1140: Int;
        var var80: Bool;
        var var1183: LevelMap;
        var var1185: Int;
        var wid11: Int;
        var var1188: Int;
        var var82: Bool;
        var fastSpots4: Array<SpotFlags>;
        var var1193: SpotFlags;
        var var1197: Int;
        var var1203: Int;
        var var1209: Int;
        var var1212: LevelMap;
        var wid12: Int;
        var var1234: Bool;
        var wid13: Int;
        var var1248: LevelMap;
        var var1254: Array<Int>;
        var var1255: Int;
        var var1257: Int;
        var var1259: Int;
        var var1303: Bool;
        var var1305: LevelMap;
        var var1307: Int;
        var wid14: Int;
        var var1310: Int;
        var var1313: Bool;
        var fastSpots5: Array<SpotFlags>;
        var var1316: SpotFlags;
        var var1320: Int;
        var var1326: Int;
        var var1330: Int;
        var var1331: Int;
        var var1332: Int;
        var var1333: Int;
        var var83: ((Int, Int) -> Bool);
        var var1337: Int;
        var var1338: Int;
        var var1340: Int;
        var var1342: Int;
        var var1343: Bool;
        var var1344: Int;
        var var1345: Int;
        var var1346: Int;
        var var1347: Int;
        var var1351: Int;
        var var1355: Int;
        var var1356: Int;
        var var1357: Int;
        var var1358: Bool;
        var var1361: Int;
        var var1363: Bool;
        var var1365: Int;
        var var1371: Int;
        var var1373: Bool;
        var var1375: Int;
        var var1380: Bool;
        var is3: Bool;
        var var1409: Bool;
        var var1389: LevelMap;
        var o1Cx19: Int;
        var o1Cy19: Int;
        var wid15: Int;
        var o1Cx20: Int;
        var var1412: Int;
        var o1Cy20: Int;
        var var1425: Bool;
        var cx18: Int;
        var cx19: Float;
        var xr10: Float;
        var var1434: Int;
        var cy33: Int;
        var cy34: Float;
        var yr17: Float;
        var var1440: Float;
        var hei10: Float;
        var var1447: Int;
        var o1Cx21: Int;
        var o1Cx22: Float;
        var o1Xr9: Float;
        var var1456: Int;
        var o1Cy21: Int;
        var o1Cy22: Float;
        var o1Yr9: Float;
        var var1462: Float;
        var o1Hei13: Float;
        var var1469: Int;
        var var1470: Int;
        var var1471: Int;
        var var1472: Int;
        var var1473: Int;
        var var1475: LevelMap;
        var wid16: Int;
        var var1497: Bool;
        var wid17: Int;
        var var1511: LevelMap;
        var var1517: Array<Int>;
        var var1518: Int;
        var var1520: Int;
        var var1522: Int;
        var var1566: Bool;
        var var1568: LevelMap;
        var var1570: Int;
        var wid18: Int;
        var var1573: Int;
        var var1576: Bool;
        var fastSpots6: Array<SpotFlags>;
        var var1579: SpotFlags;
        var var1583: Int;
        var var1589: LevelMap;
        var wid19: Int;
        var var1611: Bool;
        var wid20: Int;
        var var1625: LevelMap;
        var var1631: Array<Int>;
        var var1632: Int;
        var var1634: Int;
        var var1636: Int;
        var var1680: Bool;
        var var1682: LevelMap;
        var var1684: Int;
        var wid21: Int;
        var var1687: Int;
        var var1690: Bool;
        var fastSpots7: Array<SpotFlags>;
        var var1693: SpotFlags;
        var var1697: Int;
        var var1703: Bool;
        var var1706: Int;
        var var1707: Int;
        var var1709: Int;
        var var1711: Int;
        var var1712: Bool;
        var var1713: Int;
        var var1714: Int;
        var var1715: Int;
        var var1716: Int;
        var var1720: Int;
        var var1724: Int;
        var var1725: Int;
        var var1726: Int;
        var var1727: Bool;
        var var1730: Int;
        var var1733: LevelMap;
        var wid22: Int;
        var var1755: Bool;
        var wid23: Int;
        var var1769: LevelMap;
        var var1775: Array<Int>;
        var var1776: Int;
        var var1778: Int;
        var var1780: Int;
        var var1824: Bool;
        var var1826: LevelMap;
        var var1828: Int;
        var wid24: Int;
        var var1831: Int;
        var var1834: Bool;
        var fastSpots8: Array<SpotFlags>;
        var var1837: SpotFlags;
        var var1841: Int;
        var var1847: Int;
        var var1853: Int;
        var var1856: LevelMap;
        var wid25: Int;
        var var1878: Bool;
        var wid26: Int;
        var var1892: LevelMap;
        var var1898: Array<Int>;
        var var1899: Int;
        var var1901: Int;
        var var1903: Int;
        var var1947: Bool;
        var var1949: LevelMap;
        var var1951: Int;
        var wid27: Int;
        var var1954: Int;
        var var1957: Bool;
        var fastSpots9: Array<SpotFlags>;
        var var1960: SpotFlags;
        var var1964: Int;
        var var1970: Int;
        var var1974: Int;
        var var1975: Int;
        var var1976: Int;
        var var1977: Int;
        var isPositionEmptyWithoutOneWay2: ((Int, Int) -> Bool);
        var var1982: Int;
        var var1983: Int;
        var var1985: Int;
        var var1987: Int;
        var var1988: Bool;
        var var1989: Int;
        var var1990: Int;
        var var1991: Int;
        var var1992: Int;
        var var1996: Int;
        var var2000: Int;
        var var2001: Int;
        var var2002: Int;
        var var2003: Bool;
        var var2006: Int;
        var var2008: Bool;
        var var2010: Int;
        var var2016: Int;
        var var2018: Bool;
        var var2020: Int;
        var oldSkill: OldSkill;
        var isReady3: Bool;
        var areaVertBot2: tool.Area;
        var var2042: Float;
        var relativeTo44: Entity;
        var cx20: Int;
        var cx21: Float;
        var xr11: Float;
        var var2049: Float;
        var relativeTo45: Entity;
        var o1Cx23: Int;
        var o1Cx24: Float;
        var o1Xr10: Float;
        var var2060: Float;
        var o1Radius11: Float;
        var var2062: Float;
        var widPx12: Float;
        var var2074: Float;
        var relativeTo46: Entity;
        var cx22: Int;
        var cx23: Float;
        var xr12: Float;
        var var2081: Float;
        var relativeTo47: Entity;
        var o1Cx25: Int;
        var o1Cx26: Float;
        var o1Xr11: Float;
        var var2092: Float;
        var o1Radius12: Float;
        var var2094: Float;
        var widPx13: Float;
        var var2105: Bool;
        var var2107: Float;
        var relativeTo48: Entity;
        var relativeTo49: Entity;
        var cy35: Int;
        var cy36: Float;
        var yr18: Float;
        var var2123: Float;
        var relativeTo50: Entity;
        var relativeTo51: Entity;
        var cy37: Int;
        var cy38: Float;
        var yr19: Float;
        var var2136: Float;
        var hei11: Float;
        var o1Cy23: Int;
        var o1Cy24: Float;
        var o1Yr10: Float;
        var var2147: Float;
        var o1Hei14: Float;
        var var2151: Float;
        var o1Hei15: Float;
        var var2155: Float;
        var widPx14: Float;
        var var2166: Bool;
        var var2168: Float;
        var relativeTo52: Entity;
        var relativeTo53: Entity;
        var cy39: Int;
        var cy40: Float;
        var yr20: Float;
        var var2184: Float;
        var relativeTo54: Entity;
        var relativeTo55: Entity;
        var cy41: Int;
        var cy42: Float;
        var yr21: Float;
        var var2197: Float;
        var hei12: Float;
        var o1Cy25: Int;
        var o1Cy26: Float;
        var o1Yr11: Float;
        var var2208: Float;
        var o1Hei16: Float;
        var var2212: Float;
        var o1Hei17: Float;
        var var2216: Float;
        var widPx15: Float;
        var var2038: Bool;
        var var2230: Float;
        var relativeTo56: Entity;
        var cx24: Int;
        var cx25: Float;
        var xr13: Float;
        var var2237: Float;
        var relativeTo57: Entity;
        var o1Cx27: Int;
        var o1Cx28: Float;
        var o1Xr12: Float;
        var var2248: Float;
        var o1Radius13: Float;
        var var2250: Float;
        var widPx16: Float;
        var var2256: Float;
        var relativeTo58: Entity;
        var cx26: Int;
        var cx27: Float;
        var xr14: Float;
        var var2263: Float;
        var relativeTo59: Entity;
        var o1Cx29: Int;
        var o1Cx30: Float;
        var o1Xr13: Float;
        var var2274: Float;
        var o1Radius14: Float;
        var var2276: Float;
        var widPx17: Float;
        var var2281: Bool;
        var var2283: Float;
        var relativeTo60: Entity;
        var relativeTo61: Entity;
        var cy43: Int;
        var cy44: Float;
        var yr22: Float;
        var var2299: Float;
        var relativeTo62: Entity;
        var relativeTo63: Entity;
        var cy45: Int;
        var cy46: Float;
        var yr23: Float;
        var var2312: Float;
        var hei13: Float;
        var o1Cy27: Int;
        var o1Cy28: Float;
        var o1Yr12: Float;
        var var2323: Float;
        var o1Hei18: Float;
        var var2327: Float;
        var o1Hei19: Float;
        var var2331: Float;
        var heiPx6: Float;
        var var2336: Bool;
        var var2338: Float;
        var relativeTo64: Entity;
        var relativeTo65: Entity;
        var cy47: Int;
        var cy48: Float;
        var yr24: Float;
        var var2354: Float;
        var relativeTo66: Entity;
        var relativeTo67: Entity;
        var cy49: Int;
        var cy50: Float;
        var yr25: Float;
        var var2367: Float;
        var hei14: Float;
        var o1Cy29: Int;
        var o1Cy30: Float;
        var o1Yr13: Float;
        var var2378: Float;
        var o1Hei20: Float;
        var var2382: Float;
        var o1Hei21: Float;
        var var2386: Float;
        var heiPx7: Float;
        var var2396: Float;
        var relativeTo68: Entity;
        var cx28: Int;
        var cx29: Float;
        var xr15: Float;
        var var2401: Float;
        var relativeTo69: Entity;
        var var2412: Float;
        var relativeTo70: Entity;
        var relativeTo71: Entity;
        var cy51: Int;
        var cy52: Float;
        var yr26: Float;
        var var2426: Float;
        var relativeTo72: Entity;
        var relativeTo73: Entity;
        var cy53: Int;
        var cy54: Float;
        var yr27: Float;
        var var2440: Float;
        var hei15: Float;
        var o1Cx31: Int;
        var o1Cx32: Float;
        var o1Xr14: Float;
        var var2454: Float;
        var o1Cy31: Int;
        var o1Cy32: Float;
        var o1Yr14: Float;
        var var2460: Float;
        var o1Hei22: Float;
        var var2464: Float;
        var widPx18: Float;
        var var2478: Float;
        var o1Radius15: Float;
        var var2480: Float;
        var widPx19: Float;
        var var2483: Float;
        var o1Radius16: Float;
        var var2494: Float;
        var relativeTo74: Entity;
        var cx30: Int;
        var cx31: Float;
        var xr16: Float;
        var var2499: Float;
        var relativeTo75: Entity;
        var o1Cx33: Int;
        var o1Cx34: Float;
        var o1Xr15: Float;
        var var2513: Float;
        var widPx20: Float;
        var var2517: Float;
        var o1Radius17: Float;
        var var2524: Float;
        var relativeTo76: Entity;
        var cx32: Int;
        var cx33: Float;
        var xr17: Float;
        var var2529: Float;
        var relativeTo77: Entity;
        var o1Cx35: Int;
        var o1Cx36: Float;
        var o1Xr16: Float;
        var var2541: Float;
        var widPx21: Float;
        var var2547: Float;
        var o1Radius18: Float;
        var var2552: Bool;
        var var2555: Float;
        var relativeTo78: Entity;
        var relativeTo79: Entity;
        var cy55: Int;
        var cy56: Float;
        var yr28: Float;
        var var2569: Float;
        var relativeTo80: Entity;
        var relativeTo81: Entity;
        var cy57: Int;
        var cy58: Float;
        var yr29: Float;
        var var2583: Float;
        var hei16: Float;
        var o1Cy33: Int;
        var o1Cy34: Float;
        var o1Yr15: Float;
        var var2597: Float;
        var o1Hei23: Float;
        var var2601: Float;
        var heiPx8: Float;
        var var2605: Float;
        var o1Radius19: Float;
        var var2610: Bool;
        var var2613: Float;
        var relativeTo82: Entity;
        var relativeTo83: Entity;
        var cy59: Int;
        var cy60: Float;
        var yr30: Float;
        var var2627: Float;
        var relativeTo84: Entity;
        var relativeTo85: Entity;
        var cy61: Int;
        var cy62: Float;
        var yr31: Float;
        var var2641: Float;
        var hei17: Float;
        var o1Cy35: Int;
        var o1Cy36: Float;
        var o1Yr16: Float;
        var var2655: Float;
        var o1Hei24: Float;
        var var2659: Float;
        var heiPx9: Float;
        var var2663: Float;
        var o1Radius20: Float;
        var is4: Bool;
        var var2699: Bool;
        var var2679: LevelMap;
        var o1Cx37: Int;
        var o1Cy37: Int;
        var wid28: Int;
        var o1Cx38: Int;
        var var2702: Int;
        var o1Cy38: Int;
        var var2715: Bool;
        var cx34: Int;
        var cx35: Float;
        var xr18: Float;
        var var2724: Int;
        var cy63: Int;
        var cy64: Float;
        var yr32: Float;
        var var2730: Float;
        var hei18: Float;
        var var2737: Int;
        var o1Cx39: Int;
        var o1Cx40: Float;
        var o1Xr17: Float;
        var var2746: Int;
        var o1Cy39: Int;
        var o1Cy40: Float;
        var o1Yr17: Float;
        var var2752: Float;
        var o1Hei25: Float;
        var var2759: Int;
        var var2760: Int;
        var var2761: Int;
        var var2762: Int;
        var var2763: Int;
        var var2765: LevelMap;
        var wid29: Int;
        var var2787: Bool;
        var wid30: Int;
        var var2801: LevelMap;
        var var2807: Array<Int>;
        var var2808: Int;
        var var2810: Int;
        var var2812: Int;
        var var2856: Bool;
        var var2858: LevelMap;
        var var2860: Int;
        var wid31: Int;
        var var2863: Int;
        var var2866: Bool;
        var fastSpots10: Array<SpotFlags>;
        var var2869: SpotFlags;
        var var2873: Int;
        var var2879: LevelMap;
        var wid32: Int;
        var var2901: Bool;
        var wid33: Int;
        var var2915: LevelMap;
        var var2921: Array<Int>;
        var var2922: Int;
        var var2924: Int;
        var var2926: Int;
        var var2970: Bool;
        var var2972: LevelMap;
        var var2974: Int;
        var wid34: Int;
        var var2977: Int;
        var var2980: Bool;
        var fastSpots11: Array<SpotFlags>;
        var var2983: SpotFlags;
        var var2987: Int;
        var var2992: Bool;
        var var2995: Int;
        var var2996: Int;
        var var2998: Int;
        var var3000: Int;
        var var3001: Bool;
        var var3002: Int;
        var var3003: Int;
        var var3004: Int;
        var var3005: Int;
        var var3009: Int;
        var var3013: Int;
        var var3014: Int;
        var var3015: Int;
        var var3016: Bool;
        var var3019: Int;
        var var3022: LevelMap;
        var wid35: Int;
        var var3044: Bool;
        var wid36: Int;
        var var3058: LevelMap;
        var var3064: Array<Int>;
        var var3065: Int;
        var var3067: Int;
        var var3069: Int;
        var var86: Bool;
        var var3114: LevelMap;
        var var3116: Int;
        var wid37: Int;
        var var3119: Int;
        var var87: Bool;
        var fastSpots12: Array<SpotFlags>;
        var var3124: SpotFlags;
        var var3128: Int;
        var var3134: Int;
        var var3140: Int;
        var var3143: LevelMap;
        var wid38: Int;
        var var3165: Bool;
        var wid39: Int;
        var var3179: LevelMap;
        var var3185: Array<Int>;
        var var3186: Int;
        var var3188: Int;
        var var3190: Int;
        var var3234: Bool;
        var var3236: LevelMap;
        var var3238: Int;
        var wid40: Int;
        var var3241: Int;
        var var3244: Bool;
        var fastSpots13: Array<SpotFlags>;
        var var3247: SpotFlags;
        var var3251: Int;
        var var3257: Int;
        var var3261: Int;
        var var3262: Int;
        var var3263: Int;
        var var3264: Int;
        var var3265: ((Int, Int) -> Bool);
        var var3269: Int;
        var var3270: Int;
        var var3272: Int;
        var var3274: Int;
        var var3275: Bool;
        var var3276: Int;
        var var3277: Int;
        var var3278: Int;
        var var3279: Int;
        var var3283: Int;
        var var3287: Int;
        var var3288: Int;
        var var3289: Int;
        var var3290: Bool;
        var var3293: Int;
        var var3295: Bool;
        var var3297: Int;
        var var3303: Int;
        var var3305: Bool;
        var var3307: Int;
        var var3312: Bool;
        var is5: Bool;
        var var3341: Bool;
        var var3321: LevelMap;
        var o1Cx41: Int;
        var o1Cy41: Int;
        var wid41: Int;
        var o1Cx42: Int;
        var var3344: Int;
        var o1Cy42: Int;
        var var3357: Bool;
        var cx36: Int;
        var cx37: Float;
        var xr19: Float;
        var var3366: Int;
        var cy65: Int;
        var cy66: Float;
        var yr33: Float;
        var var3372: Float;
        var hei19: Float;
        var var3379: Int;
        var o1Cx43: Int;
        var o1Cx44: Float;
        var o1Xr18: Float;
        var var3388: Int;
        var o1Cy43: Int;
        var o1Cy44: Float;
        var o1Yr18: Float;
        var var3394: Float;
        var o1Hei26: Float;
        var var3401: Int;
        var var3402: Int;
        var var3403: Int;
        var var3404: Int;
        var var3405: Int;
        var var3407: LevelMap;
        var wid42: Int;
        var var3429: Bool;
        var wid43: Int;
        var var3443: LevelMap;
        var var3449: Array<Int>;
        var var3450: Int;
        var var3452: Int;
        var var3454: Int;
        var var3498: Bool;
        var var3500: LevelMap;
        var var3502: Int;
        var wid44: Int;
        var var3505: Int;
        var var3508: Bool;
        var fastSpots14: Array<SpotFlags>;
        var var3511: SpotFlags;
        var var3515: Int;
        var var3521: LevelMap;
        var wid45: Int;
        var var3543: Bool;
        var wid46: Int;
        var var3557: LevelMap;
        var var3563: Array<Int>;
        var var3564: Int;
        var var3566: Int;
        var var3568: Int;
        var var3612: Bool;
        var var3614: LevelMap;
        var var3616: Int;
        var wid47: Int;
        var var3619: Int;
        var var3622: Bool;
        var fastSpots15: Array<SpotFlags>;
        var var3625: SpotFlags;
        var var3629: Int;
        var var3635: Bool;
        var var3638: Int;
        var var3639: Int;
        var var3641: Int;
        var var3643: Int;
        var var3644: Bool;
        var var3645: Int;
        var var3646: Int;
        var var3647: Int;
        var var3648: Int;
        var var3652: Int;
        var var3656: Int;
        var var3657: Int;
        var var3658: Int;
        var var3659: Bool;
        var var3662: Int;
        var var3665: LevelMap;
        var wid48: Int;
        var var3687: Bool;
        var wid49: Int;
        var var3701: LevelMap;
        var var3707: Array<Int>;
        var var3708: Int;
        var var3710: Int;
        var var3712: Int;
        var var3756: Bool;
        var var3758: LevelMap;
        var var3760: Int;
        var wid50: Int;
        var var3763: Int;
        var var3766: Bool;
        var fastSpots16: Array<SpotFlags>;
        var var3769: SpotFlags;
        var var3773: Int;
        var var3779: Int;
        var var3785: Int;
        var var3788: LevelMap;
        var wid51: Int;
        var var3810: Bool;
        var wid52: Int;
        var var3824: LevelMap;
        var var3830: Array<Int>;
        var var3831: Int;
        var var3833: Int;
        var var3835: Int;
        var var3879: Bool;
        var var3881: LevelMap;
        var var3883: Int;
        var wid53: Int;
        var var3886: Int;
        var var3889: Bool;
        var fastSpots17: Array<SpotFlags>;
        var var3892: SpotFlags;
        var var3896: Int;
        var var3902: Int;
        var var3906: Int;
        var var3907: Int;
        var var3908: Int;
        var var3909: Int;
        var isPositionEmptyWithoutOneWay3: ((Int, Int) -> Bool);
        var var3914: Int;
        var var3915: Int;
        var var3917: Int;
        var var3919: Int;
        var var3920: Bool;
        var var3921: Int;
        var var3922: Int;
        var var3923: Int;
        var var3924: Int;
        var var3928: Int;
        var var3932: Int;
        var var3933: Int;
        var var3934: Int;
        var var3935: Bool;
        var var3938: Int;
        var var3940: Bool;
        var var3942: Int;
        var var3948: Int;
        var var3950: Bool;
        var var3952: Int;
        var var3958: Bool;
        var oldSkill2: OldSkill;
        if (this.aTarget != null) {
            if (this.targetPoint != null) {
                this.targetPoint = null;
            }
            var boilerRoomNavigationInstance: tool.BoilerRoomNavigation = tool.BoilerRoomNavigation.instance;
            var cy2: Int = this.cy;
            var aTargetCy: Int = this.aTarget.cy;
            var var93: Int = Std.int(Math.abs(this.cx - this.aTarget.cx));
            var var96: Int = Std.int(Math.abs(cy2 - aTargetCy));
            if (var93 != 0 && var96 != 0) {
                var102 = Std.int(10.0 * Math.sqrt(var93 * var93 + var96 * var96));
            } else {
                var102 = 10 * (var93 + var96);
            }
            if (var102 > 250) {
                tool.BoilerRoomNavigation.instance.cancelPathRequest(this);
                path2 = cast this.path;
                path2.splice(0, path2.length);
            } else {
                tool.BoilerRoomNavigation.instance.pushOrUpdatePathRequest(this, new tool.CPoint(this.aTarget.cx, this.aTarget.cy));
            }
        } else {
            if (this.targetPoint == null) {
                if (this.delayedVolte != null) {
                    return;
                }
                this.targetPoint = this.randomPointInTheRoom();
            } else {
                tool.BoilerRoomNavigation.instance.pushOrUpdatePathRequest(this, this.targetPoint);
            }
        }
        if (this.black) {
            return;
        }
        if (!super.hasSkillCharging() && this.queuedOldSkill == null) {
            if (this._team == null) {
                o = null;
            } else {
                var121 = this._team;
                o = var121.opponentsIterator.reset(var121);
            }
            while (o.hasNext()) {
                o1 = o.next();
                inSanctuaryRoom2 = o1.inSanctuaryRoom(this);
                if (inSanctuaryRoom2) {
                    if (this._level == null) {
                        var30 = null;
                    } else {
                        if (this._level == null) {
                            var32 = null;
                        } else {
                            var32 = this._level.map;
                        }
                        var30 = var32.getRoomAt(this.cx, this.cy);
                    }
                    if (o1._level == null) {
                        var33 = null;
                    } else {
                        if (o1._level == null) {
                            var132 = null;
                        } else {
                            var132 = o1._level.map;
                        }
                        var33 = var132.getRoomAt(o1.cx, o1.cy);
                    }
                    if (var30 != var33) {
                        continue;
                    }
                }
                o1Affects = o1.affects;
                if (o1.affects[76].length <= 0 && !super.moveBlocked()) {
                    ccTopSkill = super.getOldSkill("ccTop");
                    ccBotSkill = super.getOldSkill("ccBot");
                    isReady2 = ccTopSkill.isReady();
                    if (isReady2) {
                        areaVertUp2 = this.areaVertUp;
                        if (o1.life > 0 && !o1.destroyed) {
                            if (o1.useRectHitbox) {
                                if (areaVertUp2.isCircle) {
                                    if (areaVertUp2.relativeTo == null) {
                                        var151 = areaVertUp2.x;
                                    } else {
                                        relativeTo3 = areaVertUp2.relativeTo;
                                        cx2 = relativeTo3.cx;
                                        cx3 = relativeTo3.cx;
                                        xr2 = relativeTo3.xr;
                                        var158 = (cx3 + relativeTo3.xr) * 24.0;
                                        relativeTo2 = areaVertUp2.relativeTo;
                                        var151 = var158 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                                    }
                                    o1Cx = o1.cx;
                                    o1Cx2 = o1.cx;
                                    o1Xr = o1.xr;
                                    var168 = (o1Cx2 + o1.xr) * 24.0;
                                    o1Radius = o1.radius;
                                    var170 = var168 - o1.radius;
                                    widPx2 = areaVertUp2.widPx;
                                    if (var151 >= var170 - areaVertUp2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                        if (areaVertUp2.relativeTo == null) {
                                            var181 = areaVertUp2.x;
                                        } else {
                                            relativeTo4 = areaVertUp2.relativeTo;
                                            cx4 = relativeTo4.cx;
                                            cx5 = relativeTo4.cx;
                                            xr3 = relativeTo4.xr;
                                            var188 = (cx5 + relativeTo4.xr) * 24.0;
                                            relativeTo5 = areaVertUp2.relativeTo;
                                            var181 = var188 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                                        }
                                        o1Cx3 = o1.cx;
                                        o1Cx4 = o1.cx;
                                        o1Xr2 = o1.xr;
                                        var199 = (o1Cx4 + o1.xr) * 24.0;
                                        o1Radius2 = o1.radius;
                                        var201 = var199 + o1.radius;
                                        widPx3 = areaVertUp2.widPx;
                                        var43 = var181 < var201 + areaVertUp2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                    } else {
                                        var43 = false;
                                    }
                                    if (var43) {
                                        if (areaVertUp2.relativeTo == null) {
                                            var212 = areaVertUp2.y;
                                        } else {
                                            relativeTo6 = areaVertUp2.relativeTo;
                                            if (areaVertUp2.relativeTo.affects[0].length > 0) {
                                                relativeTo7 = areaVertUp2.relativeTo;
                                                cy3 = relativeTo7.cy;
                                                cy4 = relativeTo7.cy;
                                                yr2 = relativeTo7.yr;
                                                var228 = (cy4 + relativeTo7.yr) * 24.0;
                                                relativeTo8 = areaVertUp2.relativeTo;
                                                var212 = var228 - areaVertUp2.relativeTo.hei * 0.5 + areaVertUp2.y;
                                            } else {
                                                relativeTo9 = areaVertUp2.relativeTo;
                                                cy5 = relativeTo9.cy;
                                                cy6 = relativeTo9.cy;
                                                yr3 = relativeTo9.yr;
                                                var241 = (cy6 + relativeTo9.yr) * 24.0;
                                                hei2 = relativeTo9.hei;
                                                var212 = var241 - relativeTo9.hei * 0.5 + areaVertUp2.y;
                                            }
                                        }
                                        o1Cy = o1.cy;
                                        o1Cy2 = o1.cy;
                                        o1Yr = o1.yr;
                                        var252 = (o1Cy2 + o1.yr) * 24.0;
                                        o1Hei = o1.hei;
                                        var256 = var252 - o1.hei * 0.5;
                                        o1Hei2 = o1.hei;
                                        var260 = var256 - o1.hei * 0.5;
                                        widPx4 = areaVertUp2.widPx;
                                        var45 = var212 >= var260 - areaVertUp2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                    } else {
                                        var45 = false;
                                    }
                                    if (var45) {
                                        if (areaVertUp2.relativeTo == null) {
                                            var272 = areaVertUp2.y;
                                        } else {
                                            relativeTo10 = areaVertUp2.relativeTo;
                                            if (areaVertUp2.relativeTo.affects[0].length > 0) {
                                                relativeTo11 = areaVertUp2.relativeTo;
                                                cy7 = relativeTo11.cy;
                                                cy8 = relativeTo11.cy;
                                                yr4 = relativeTo11.yr;
                                                var288 = (cy8 + relativeTo11.yr) * 24.0;
                                                relativeTo12 = areaVertUp2.relativeTo;
                                                var272 = var288 - areaVertUp2.relativeTo.hei * 0.5 + areaVertUp2.y;
                                            } else {
                                                relativeTo13 = areaVertUp2.relativeTo;
                                                cy9 = relativeTo13.cy;
                                                cy10 = relativeTo13.cy;
                                                yr5 = relativeTo13.yr;
                                                var301 = (cy10 + relativeTo13.yr) * 24.0;
                                                hei3 = relativeTo13.hei;
                                                var272 = var301 - relativeTo13.hei * 0.5 + areaVertUp2.y;
                                            }
                                        }
                                        o1Cy3 = o1.cy;
                                        o1Cy4 = o1.cy;
                                        o1Yr2 = o1.yr;
                                        var312 = (o1Cy4 + o1.yr) * 24.0;
                                        o1Hei3 = o1.hei;
                                        var316 = var312 - o1.hei * 0.5;
                                        o1Hei4 = o1.hei;
                                        var320 = var316 + o1.hei * 0.5;
                                        widPx5 = areaVertUp2.widPx;
                                        var148 = var272 < var320 + areaVertUp2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                    } else {
                                        var148 = false;
                                    }
                                } else {
                                    if (areaVertUp2.relativeTo == null) {
                                        var334 = areaVertUp2.x;
                                    } else {
                                        relativeTo14 = areaVertUp2.relativeTo;
                                        cx6 = relativeTo14.cx;
                                        cx7 = relativeTo14.cx;
                                        xr4 = relativeTo14.xr;
                                        var341 = (cx7 + relativeTo14.xr) * 24.0;
                                        relativeTo15 = areaVertUp2.relativeTo;
                                        var334 = var341 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                                    }
                                    o1Cx5 = o1.cx;
                                    o1Cx6 = o1.cx;
                                    o1Xr3 = o1.xr;
                                    var352 = (o1Cx6 + o1.xr) * 24.0;
                                    o1Radius3 = o1.radius;
                                    var354 = var352 - o1.radius;
                                    widPx6 = areaVertUp2.widPx;
                                    if (var334 >= var354 - areaVertUp2.widPx * 0.5) {
                                        if (areaVertUp2.relativeTo == null) {
                                            var360 = areaVertUp2.x;
                                        } else {
                                            relativeTo16 = areaVertUp2.relativeTo;
                                            cx8 = relativeTo16.cx;
                                            cx9 = relativeTo16.cx;
                                            xr5 = relativeTo16.xr;
                                            var367 = (cx9 + relativeTo16.xr) * 24.0;
                                            relativeTo17 = areaVertUp2.relativeTo;
                                            var360 = var367 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                                        }
                                        o1Cx7 = o1.cx;
                                        o1Cx8 = o1.cx;
                                        o1Xr4 = o1.xr;
                                        var378 = (o1Cx8 + o1.xr) * 24.0;
                                        o1Radius4 = o1.radius;
                                        var380 = var378 + o1.radius;
                                        widPx7 = areaVertUp2.widPx;
                                        var385 = var360 < var380 + areaVertUp2.widPx * 0.5;
                                    } else {
                                        var385 = false;
                                    }
                                    if (var385) {
                                        if (areaVertUp2.relativeTo == null) {
                                            var387 = areaVertUp2.y;
                                        } else {
                                            relativeTo18 = areaVertUp2.relativeTo;
                                            if (areaVertUp2.relativeTo.affects[0].length > 0) {
                                                relativeTo19 = areaVertUp2.relativeTo;
                                                cy11 = relativeTo19.cy;
                                                cy12 = relativeTo19.cy;
                                                yr6 = relativeTo19.yr;
                                                var403 = (cy12 + relativeTo19.yr) * 24.0;
                                                relativeTo20 = areaVertUp2.relativeTo;
                                                var387 = var403 - areaVertUp2.relativeTo.hei * 0.5 + areaVertUp2.y;
                                            } else {
                                                relativeTo21 = areaVertUp2.relativeTo;
                                                cy13 = relativeTo21.cy;
                                                cy14 = relativeTo21.cy;
                                                yr7 = relativeTo21.yr;
                                                var416 = (cy14 + relativeTo21.yr) * 24.0;
                                                hei4 = relativeTo21.hei;
                                                var387 = var416 - relativeTo21.hei * 0.5 + areaVertUp2.y;
                                            }
                                        }
                                        o1Cy5 = o1.cy;
                                        o1Cy6 = o1.cy;
                                        o1Yr3 = o1.yr;
                                        var427 = (o1Cy6 + o1.yr) * 24.0;
                                        o1Hei5 = o1.hei;
                                        var431 = var427 - o1.hei * 0.5;
                                        o1Hei6 = o1.hei;
                                        var435 = var431 - o1.hei * 0.5;
                                        heiPx2 = areaVertUp2.heiPx;
                                        var440 = var387 >= var435 - areaVertUp2.heiPx * 0.5;
                                    } else {
                                        var440 = false;
                                    }
                                    if (var440) {
                                        if (areaVertUp2.relativeTo == null) {
                                            var442 = areaVertUp2.y;
                                        } else {
                                            relativeTo22 = areaVertUp2.relativeTo;
                                            if (areaVertUp2.relativeTo.affects[0].length > 0) {
                                                relativeTo23 = areaVertUp2.relativeTo;
                                                cy15 = relativeTo23.cy;
                                                cy16 = relativeTo23.cy;
                                                yr8 = relativeTo23.yr;
                                                var458 = (cy16 + relativeTo23.yr) * 24.0;
                                                relativeTo24 = areaVertUp2.relativeTo;
                                                var442 = var458 - areaVertUp2.relativeTo.hei * 0.5 + areaVertUp2.y;
                                            } else {
                                                relativeTo25 = areaVertUp2.relativeTo;
                                                cy17 = relativeTo25.cy;
                                                cy18 = relativeTo25.cy;
                                                yr9 = relativeTo25.yr;
                                                var471 = (cy18 + relativeTo25.yr) * 24.0;
                                                hei5 = relativeTo25.hei;
                                                var442 = var471 - relativeTo25.hei * 0.5 + areaVertUp2.y;
                                            }
                                        }
                                        o1Cy7 = o1.cy;
                                        o1Cy8 = o1.cy;
                                        o1Yr4 = o1.yr;
                                        var482 = (o1Cy8 + o1.yr) * 24.0;
                                        o1Hei7 = o1.hei;
                                        var486 = var482 - o1.hei * 0.5;
                                        o1Hei8 = o1.hei;
                                        var490 = var486 + o1.hei * 0.5;
                                        heiPx3 = areaVertUp2.heiPx;
                                        var148 = var442 < var490 + areaVertUp2.heiPx * 0.5;
                                    } else {
                                        var148 = false;
                                    }
                                }
                            } else {
                                if (areaVertUp2.isCircle) {
                                    if (areaVertUp2.relativeTo == null) {
                                        var500 = areaVertUp2.x;
                                    } else {
                                        relativeTo26 = areaVertUp2.relativeTo;
                                        cx10 = relativeTo26.cx;
                                        cx11 = relativeTo26.cx;
                                        xr6 = relativeTo26.xr;
                                        var505 = cx11 + relativeTo26.xr;
                                        relativeTo27 = areaVertUp2.relativeTo;
                                        var500 = var505 * 24.0 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                                    }
                                    if (areaVertUp2.relativeTo == null) {
                                        var516 = areaVertUp2.y;
                                    } else {
                                        relativeTo28 = areaVertUp2.relativeTo;
                                        if (areaVertUp2.relativeTo.affects[0].length > 0) {
                                            relativeTo29 = areaVertUp2.relativeTo;
                                            cy19 = relativeTo29.cy;
                                            cy20 = relativeTo29.cy;
                                            yr10 = relativeTo29.yr;
                                            var530 = cy20 + relativeTo29.yr;
                                            relativeTo30 = areaVertUp2.relativeTo;
                                            var516 = var530 * 24.0 - areaVertUp2.relativeTo.hei * 0.5 + areaVertUp2.y;
                                        } else {
                                            relativeTo31 = areaVertUp2.relativeTo;
                                            cy21 = relativeTo31.cy;
                                            cy22 = relativeTo31.cy;
                                            yr11 = relativeTo31.yr;
                                            var544 = cy22 + relativeTo31.yr;
                                            hei6 = relativeTo31.hei;
                                            var516 = var544 * 24.0 - relativeTo31.hei * 0.5 + areaVertUp2.y;
                                        }
                                    }
                                    o1Cx9 = o1.cx;
                                    o1Cx10 = o1.cx;
                                    o1Xr5 = o1.xr;
                                    var558 = (o1Cx10 + o1.xr) * 24.0;
                                    o1Cy9 = o1.cy;
                                    o1Cy10 = o1.cy;
                                    o1Yr5 = o1.yr;
                                    var564 = (o1Cy10 + o1.yr) * 24.0;
                                    o1Hei9 = o1.hei;
                                    var568 = var564 - o1.hei * 0.5;
                                    widPx8 = areaVertUp2.widPx;
                                    var581 = areaVertUp2.widPx / 24.0 * 24.0 * 0.5;
                                    o1Radius5 = o1.radius;
                                    var583 = var581 + o1.radius;
                                    widPx9 = areaVertUp2.widPx;
                                    var585 = areaVertUp2.widPx / 24.0;
                                    o1Radius6 = o1.radius;
                                    var148 = (var500 - var558) * (var500 - var558) + (var516 - var568) * (var516 - var568) <= var583 * (var585 * 24.0 * 0.5 + o1.radius);
                                } else {
                                    if (areaVertUp2.relativeTo == null) {
                                        var596 = areaVertUp2.x;
                                    } else {
                                        relativeTo32 = areaVertUp2.relativeTo;
                                        cx12 = relativeTo32.cx;
                                        cx13 = relativeTo32.cx;
                                        xr7 = relativeTo32.xr;
                                        var601 = cx13 + relativeTo32.xr;
                                        relativeTo33 = areaVertUp2.relativeTo;
                                        var596 = var601 * 24.0 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                                    }
                                    o1Cx11 = o1.cx;
                                    o1Cx12 = o1.cx;
                                    o1Xr6 = o1.xr;
                                    var615 = (o1Cx12 + o1.xr) * 24.0;
                                    widPx10 = areaVertUp2.widPx;
                                    var619 = var596 - areaVertUp2.widPx * 0.5;
                                    o1Radius7 = o1.radius;
                                    if (var615 >= var619 - o1.radius * 0.75) {
                                        if (areaVertUp2.relativeTo == null) {
                                            var626 = areaVertUp2.x;
                                        } else {
                                            relativeTo34 = areaVertUp2.relativeTo;
                                            cx14 = relativeTo34.cx;
                                            cx15 = relativeTo34.cx;
                                            xr8 = relativeTo34.xr;
                                            var631 = cx15 + relativeTo34.xr;
                                            relativeTo35 = areaVertUp2.relativeTo;
                                            var626 = var631 * 24.0 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                                        }
                                        o1Cx13 = o1.cx;
                                        o1Cx14 = o1.cx;
                                        o1Xr7 = o1.xr;
                                        var643 = o1Cx14 + o1.xr;
                                        widPx11 = areaVertUp2.widPx;
                                        var649 = var626 + areaVertUp2.widPx * 0.5;
                                        o1Radius8 = o1.radius;
                                        var654 = var643 * 24.0 < var649 + o1.radius * 0.75;
                                    } else {
                                        var654 = false;
                                    }
                                    if (var654) {
                                        if (areaVertUp2.relativeTo == null) {
                                            var657 = areaVertUp2.y;
                                        } else {
                                            relativeTo36 = areaVertUp2.relativeTo;
                                            if (areaVertUp2.relativeTo.affects[0].length > 0) {
                                                relativeTo37 = areaVertUp2.relativeTo;
                                                cy23 = relativeTo37.cy;
                                                cy24 = relativeTo37.cy;
                                                yr12 = relativeTo37.yr;
                                                var671 = cy24 + relativeTo37.yr;
                                                relativeTo38 = areaVertUp2.relativeTo;
                                                var657 = var671 * 24.0 - areaVertUp2.relativeTo.hei * 0.5 + areaVertUp2.y;
                                            } else {
                                                relativeTo39 = areaVertUp2.relativeTo;
                                                cy25 = relativeTo39.cy;
                                                cy26 = relativeTo39.cy;
                                                yr13 = relativeTo39.yr;
                                                var685 = cy26 + relativeTo39.yr;
                                                hei7 = relativeTo39.hei;
                                                var657 = var685 * 24.0 - relativeTo39.hei * 0.5 + areaVertUp2.y;
                                            }
                                        }
                                        o1Cy11 = o1.cy;
                                        o1Cy12 = o1.cy;
                                        o1Yr6 = o1.yr;
                                        var699 = (o1Cy12 + o1.yr) * 24.0;
                                        o1Hei10 = o1.hei;
                                        var703 = var699 - o1.hei * 0.5;
                                        heiPx4 = areaVertUp2.heiPx;
                                        var707 = var657 - areaVertUp2.heiPx * 0.5;
                                        o1Radius9 = o1.radius;
                                        var712 = var703 >= var707 - o1.radius * 0.75;
                                    } else {
                                        var712 = false;
                                    }
                                    if (var712) {
                                        if (areaVertUp2.relativeTo == null) {
                                            var715 = areaVertUp2.y;
                                        } else {
                                            relativeTo40 = areaVertUp2.relativeTo;
                                            if (areaVertUp2.relativeTo.affects[0].length > 0) {
                                                relativeTo41 = areaVertUp2.relativeTo;
                                                cy27 = relativeTo41.cy;
                                                cy28 = relativeTo41.cy;
                                                yr14 = relativeTo41.yr;
                                                var729 = cy28 + relativeTo41.yr;
                                                relativeTo42 = areaVertUp2.relativeTo;
                                                var715 = var729 * 24.0 - areaVertUp2.relativeTo.hei * 0.5 + areaVertUp2.y;
                                            } else {
                                                relativeTo43 = areaVertUp2.relativeTo;
                                                cy29 = relativeTo43.cy;
                                                cy30 = relativeTo43.cy;
                                                yr15 = relativeTo43.yr;
                                                var743 = cy30 + relativeTo43.yr;
                                                hei8 = relativeTo43.hei;
                                                var715 = var743 * 24.0 - relativeTo43.hei * 0.5 + areaVertUp2.y;
                                            }
                                        }
                                        o1Cy13 = o1.cy;
                                        o1Cy14 = o1.cy;
                                        o1Yr7 = o1.yr;
                                        var757 = (o1Cy14 + o1.yr) * 24.0;
                                        o1Hei11 = o1.hei;
                                        var761 = var757 - o1.hei * 0.5;
                                        heiPx5 = areaVertUp2.heiPx;
                                        var765 = var715 + areaVertUp2.heiPx * 0.5;
                                        o1Radius10 = o1.radius;
                                        var148 = var761 < var765 + o1.radius * 0.75;
                                    } else {
                                        var148 = false;
                                    }
                                }
                            }
                        } else {
                            var148 = false;
                        }
                    } else {
                        var148 = false;
                    }
                    if (var148) {
                        is2 = Std.is(o1, en.inter.Door);
                        if (!is2 && !Std.is(o1, en.active.EtheralDoorSocle)) {
                            var796 = false;
                        } else {
                            if (this._level == null) {
                                var778 = null;
                            } else {
                                var778 = this._level.map;
                            }
                            o1Cx15 = o1.cx;
                            o1Cy15 = o1.cy;
                            if (o1Cx15 >= 0 && o1Cx15 < var778.wid && o1Cy15 >= 0 && o1Cy15 < var778.hei) {
                                wid4 = var778.wid;
                                var796 = var778.collisions[o1Cx15 + o1Cy15 * var778.wid] & 1 != 0;
                            } else {
                                var796 = true;
                            }
                        }
                        if (var796) {
                            o1Cx16 = o1.cx;
                            var799 = o1.cx - 1;
                            o1Cy16 = o1.cy;
                            var809 = this.sightCheckCase(var799, o1.cy, false, null) || this.sightCheckCase(o1.cx + 1, o1.cy, false, null);
                        } else {
                            cx16 = this.cx;
                            cx17 = this.cx;
                            xr9 = this.xr;
                            var818 = Std.int((cx17 + this.xr) * 24.0 / 24.0);
                            cy31 = this.cy;
                            cy32 = this.cy;
                            yr16 = this.yr;
                            var824 = (cy32 + this.yr) * 24.0;
                            hei9 = this.hei;
                            var831 = Std.int((var824 - this.hei * 0.5) / 24.0);
                            o1Cx17 = o1.cx;
                            o1Cx18 = o1.cx;
                            o1Xr8 = o1.xr;
                            var840 = Std.int((o1Cx18 + o1.xr) * 24.0 / 24.0);
                            o1Cy17 = o1.cy;
                            o1Cy18 = o1.cy;
                            o1Yr8 = o1.yr;
                            var846 = (o1Cy18 + o1.yr) * 24.0;
                            o1Hei12 = o1.hei;
                            var853 = Std.int((var846 - o1.hei * 0.5) / 24.0);
                            if (null != null) {
                                var854 = var818;
                                var855 = var831;
                                var856 = var840;
                                var17 = var853;
                                if (this._level == null) {
                                    var858 = null;
                                } else {
                                    var858 = this._level.map;
                                }
                                if (var818 >= 0 && var818 < var858.wid && var831 >= 0 && var831 < var858.hei) {
                                    if (var818 >= 0 && var818 < var858.wid && var831 >= 0 && var831 < var858.hei) {
                                        wid2 = var858.wid;
                                        var877 = var858.collisions[var818 + var831 * var858.wid] & 1 != 0;
                                    } else {
                                        var877 = true;
                                    }
                                    if (var877) {
                                        wid5 = var858.wid;
                                        if (var858.collisions[var818 + var831 * var858.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var51 = null;
                                                } else {
                                                    var51 = this._level.map;
                                                }
                                                if (var818 >= 0 && var818 < var51.wid && var831 >= 0 && var831 < var51.hei) {
                                                    var896 = var51.collisions;
                                                    var897 = var51.wid;
                                                    var899 = var818 + var831 * var897;
                                                    var901 = var896[var899];
                                                    if (var901 & 8 != 0) {
                                                        if (var818 < 0 || var818 >= var51.wid || var831 + 1 < 0 || var831 + 1 >= var51.hei || var51.collisions[var818 + (var831 + 1) * var51.wid] & 1 != 0) {
                                                            var62 = var818 >= 0 && var818 < var51.wid && var831 - 1 >= 0 && var831 - 1 < var51.hei && var51.collisions[var818 + (var831 - 1) * var51.wid] & 512 != 0;
                                                        } else {
                                                            var62 = true;
                                                        }
                                                    } else {
                                                        var62 = false;
                                                    }
                                                } else {
                                                    var62 = false;
                                                }
                                            } else {
                                                var62 = false;
                                            }
                                        } else {
                                            var62 = true;
                                        }
                                    } else {
                                        var62 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var51 = null;
                                        } else {
                                            var51 = this._level.map;
                                        }
                                        if (var818 >= 0 && var818 < var51.wid && var831 >= 0 && var831 < var51.hei) {
                                            var896 = var51.collisions;
                                            var897 = var51.wid;
                                            var899 = var818 + var831 * var897;
                                            var901 = var896[var899];
                                            if (var901 & 8 != 0) {
                                                if (var818 < 0 || var818 >= var51.wid || var831 + 1 < 0 || var831 + 1 >= var51.hei || var51.collisions[var818 + (var831 + 1) * var51.wid] & 1 != 0) {
                                                    var62 = var818 >= 0 && var818 < var51.wid && var831 - 1 >= 0 && var831 - 1 < var51.hei && var51.collisions[var818 + (var831 - 1) * var51.wid] & 512 != 0;
                                                } else {
                                                    var62 = true;
                                                }
                                            } else {
                                                var62 = false;
                                            }
                                        } else {
                                            var62 = false;
                                        }
                                    } else {
                                        var62 = false;
                                    }
                                }
                                if (!var62) {
                                    if (this._level == null) {
                                        var944 = null;
                                    } else {
                                        var944 = this._level.map;
                                    }
                                    var946 = cast(null, Int);
                                    wid6 = var944.wid;
                                    var949 = var818 + var831 * var944.wid;
                                    if (var949 >= var944.fastSpots.length) {
                                        var64 = false;
                                    } else {
                                        fastSpots2 = cast var944.fastSpots;
                                        var65 = var944.fastSpots[var949];
                                        if (var65 != null) {
                                            if (var946 > 31) {
                                                var957 = var65.high;
                                            } else {
                                                var957 = var65.low;
                                            }
                                            var64 = var957 & 1 << var946 != 0;
                                        } else {
                                            var64 = false;
                                        }
                                    }
                                } else {
                                    var64 = true;
                                }
                                if (var64) {
                                    if (this._level == null) {
                                        var963 = null;
                                    } else {
                                        var963 = this._level.map;
                                    }
                                    if (var840 >= 0 && var840 < var963.wid && var853 >= 0 && var853 < var963.hei) {
                                        if (var840 >= 0 && var840 < var963.wid && var853 >= 0 && var853 < var963.hei) {
                                            wid7 = var963.wid;
                                            var985 = var963.collisions[var840 + var853 * var963.wid] & 1 != 0;
                                        } else {
                                            var985 = true;
                                        }
                                        if (var985) {
                                            wid8 = var963.wid;
                                            if (var963.collisions[var840 + var853 * var963.wid] & 4 == 0) {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var60 = null;
                                                    } else {
                                                        var60 = this._level.map;
                                                    }
                                                    if (var840 >= 0 && var840 < var60.wid && var853 >= 0 && var853 < var60.hei) {
                                                        var1004 = var60.collisions;
                                                        var1005 = var60.wid;
                                                        var1007 = var840 + var853 * var1005;
                                                        var1009 = var1004[var1007];
                                                        if (var1009 & 8 != 0) {
                                                            if (var840 < 0 || var840 >= var60.wid || var853 + 1 < 0 || var853 + 1 >= var60.hei || var60.collisions[var840 + (var853 + 1) * var60.wid] & 1 != 0) {
                                                                var66 = var840 >= 0 && var840 < var60.wid && var853 - 1 >= 0 && var853 - 1 < var60.hei && var60.collisions[var840 + (var853 - 1) * var60.wid] & 512 != 0;
                                                            } else {
                                                                var66 = true;
                                                            }
                                                        } else {
                                                            var66 = false;
                                                        }
                                                    } else {
                                                        var66 = false;
                                                    }
                                                } else {
                                                    var66 = false;
                                                }
                                            } else {
                                                var66 = true;
                                            }
                                        } else {
                                            var66 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (this._level == null) {
                                                var60 = null;
                                            } else {
                                                var60 = this._level.map;
                                            }
                                            if (var840 >= 0 && var840 < var60.wid && var853 >= 0 && var853 < var60.hei) {
                                                var1004 = var60.collisions;
                                                var1005 = var60.wid;
                                                var1007 = var840 + var853 * var1005;
                                                var1009 = var1004[var1007];
                                                if (var1009 & 8 != 0) {
                                                    if (var840 < 0 || var840 >= var60.wid || var853 + 1 < 0 || var853 + 1 >= var60.hei || var60.collisions[var840 + (var853 + 1) * var60.wid] & 1 != 0) {
                                                        var66 = var840 >= 0 && var840 < var60.wid && var853 - 1 >= 0 && var853 - 1 < var60.hei && var60.collisions[var840 + (var853 - 1) * var60.wid] & 512 != 0;
                                                    } else {
                                                        var66 = true;
                                                    }
                                                } else {
                                                    var66 = false;
                                                }
                                            } else {
                                                var66 = false;
                                            }
                                        } else {
                                            var66 = false;
                                        }
                                    }
                                    if (!var66) {
                                        if (this._level == null) {
                                            var1054 = null;
                                        } else {
                                            var1054 = this._level.map;
                                        }
                                        var1056 = cast(null, Int);
                                        wid9 = var1054.wid;
                                        var1059 = var840 + var853 * var1054.wid;
                                        if (var1059 >= var1054.fastSpots.length) {
                                            var67 = false;
                                        } else {
                                            fastSpots3 = cast var1054.fastSpots;
                                            var1064 = var1054.fastSpots[var1059];
                                            if (var1064 != null) {
                                                if (var1056 > 31) {
                                                    var1068 = var1064.high;
                                                } else {
                                                    var1068 = var1064.low;
                                                }
                                                var67 = var1068 & 1 << var1056 != 0;
                                            } else {
                                                var67 = false;
                                            }
                                        }
                                    } else {
                                        var67 = true;
                                    }
                                    var1073 = !var67;
                                } else {
                                    var1073 = true;
                                }
                                if (var1073) {
                                    var809 = false;
                                } else {
                                    var1076 = var853 - var831;
                                    var1077 = var840 - var818;
                                    var1079 = (var1076 < 0 ? -var1076 : var1076);
                                    var1081 = (var1077 < 0 ? -var1077 : var1077);
                                    var1082 = var1079 > var1081;
                                    if (var1079 > var1081) {
                                        var854 = var831;
                                        var855 = var818;
                                        var856 = var853;
                                        var17 = var840;
                                    }
                                    if (var856 < var854) {
                                        var1083 = var854;
                                        var854 = var856;
                                        var856 = var1083;
                                        var1084 = var855;
                                        var855 = var17;
                                        var17 = var1084;
                                    }
                                    var1085 = var856 - var854;
                                    var1086 = var17 - var855;
                                    var1088 = Math.floor((var17 - var855 < 0 ? -var1086 : var1086));
                                    var1092 = Math.floor(var1085 / 2.0);
                                    var71 = var855;
                                    var72 = (var855 < var17 ? 1 : -1);
                                    var1093 = true;
                                    if (var1082) {
                                        var74 = var856 + 1;
                                        for (var1094 in var854...var74) {
                                            if (this._level == null) {
                                                var1096 = null;
                                            } else {
                                                var1096 = this._level.map;
                                            }
                                            if (var71 >= 0 && var71 < var1096.wid && var1094 >= 0 && var1094 < var1096.hei) {
                                                if (var71 >= 0 && var71 < var1096.wid && var1094 >= 0 && var1094 < var1096.hei) {
                                                    wid3 = var1096.wid;
                                                    var1115 = var1096.collisions[var71 + var1094 * var1096.wid] & 1 != 0;
                                                } else {
                                                    var1115 = true;
                                                }
                                                if (var1115) {
                                                    wid10 = var1096.wid;
                                                    if (var1096.collisions[var71 + var1094 * var1096.wid] & 4 == 0) {
                                                        if (false) {
                                                            if (this._level == null) {
                                                                var1129 = null;
                                                            } else {
                                                                var1129 = this._level.map;
                                                            }
                                                            if (var71 >= 0 && var71 < var1129.wid && var1094 >= 0 && var1094 < var1129.hei) {
                                                                var1135 = var1129.collisions;
                                                                var1136 = var1129.wid;
                                                                var1138 = var71 + var1094 * var1136;
                                                                var1140 = var1135[var1138];
                                                                if (var1140 & 8 != 0) {
                                                                    if (var71 < 0 || var71 >= var1129.wid || var1094 + 1 < 0 || var1094 + 1 >= var1129.hei || var1129.collisions[var71 + (var1094 + 1) * var1129.wid] & 1 != 0) {
                                                                        var80 = var71 >= 0 && var71 < var1129.wid && var1094 - 1 >= 0 && var1094 - 1 < var1129.hei && var1129.collisions[var71 + (var1094 - 1) * var1129.wid] & 512 != 0;
                                                                    } else {
                                                                        var80 = true;
                                                                    }
                                                                } else {
                                                                    var80 = false;
                                                                }
                                                            } else {
                                                                var80 = false;
                                                            }
                                                        } else {
                                                            var80 = false;
                                                        }
                                                    } else {
                                                        var80 = true;
                                                    }
                                                } else {
                                                    var80 = true;
                                                }
                                            } else {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var1129 = null;
                                                    } else {
                                                        var1129 = this._level.map;
                                                    }
                                                    if (var71 >= 0 && var71 < var1129.wid && var1094 >= 0 && var1094 < var1129.hei) {
                                                        var1135 = var1129.collisions;
                                                        var1136 = var1129.wid;
                                                        var1138 = var71 + var1094 * var1136;
                                                        var1140 = var1135[var1138];
                                                        if (var1140 & 8 != 0) {
                                                            if (var71 < 0 || var71 >= var1129.wid || var1094 + 1 < 0 || var1094 + 1 >= var1129.hei || var1129.collisions[var71 + (var1094 + 1) * var1129.wid] & 1 != 0) {
                                                                var80 = var71 >= 0 && var71 < var1129.wid && var1094 - 1 >= 0 && var1094 - 1 < var1129.hei && var1129.collisions[var71 + (var1094 - 1) * var1129.wid] & 512 != 0;
                                                            } else {
                                                                var80 = true;
                                                            }
                                                        } else {
                                                            var80 = false;
                                                        }
                                                    } else {
                                                        var80 = false;
                                                    }
                                                } else {
                                                    var80 = false;
                                                }
                                            }
                                            if (!var80) {
                                                if (this._level == null) {
                                                    var1183 = null;
                                                } else {
                                                    var1183 = this._level.map;
                                                }
                                                var1185 = cast(null, Int);
                                                wid11 = var1183.wid;
                                                var1188 = var71 + var1094 * var1183.wid;
                                                if (var1188 >= var1183.fastSpots.length) {
                                                    var82 = false;
                                                } else {
                                                    fastSpots4 = cast var1183.fastSpots;
                                                    var1193 = var1183.fastSpots[var1188];
                                                    if (var1193 != null) {
                                                        if (var1185 > 31) {
                                                            var1197 = var1193.high;
                                                        } else {
                                                            var1197 = var1193.low;
                                                        }
                                                        var82 = var1197 & 1 << var1185 != 0;
                                                    } else {
                                                        var82 = false;
                                                    }
                                                }
                                            } else {
                                                var82 = true;
                                            }
                                            if (!var82) {
                                                var1093 = false;
                                                break;
                                            }
                                            var1203 = var1092 - var1088;
                                            var1092 = var1203;
                                            if (var1203 < 0) {
                                                var71 += var72;
                                                var1092 += var1085;
                                            }
                                        }
                                    } else {
                                        var1209 = var856 + 1;
                                        for (var1210 in var854...var1209) {
                                            if (this._level == null) {
                                                var1212 = null;
                                            } else {
                                                var1212 = this._level.map;
                                            }
                                            if (var1210 >= 0 && var1210 < var1212.wid && var71 >= 0 && var71 < var1212.hei) {
                                                if (var1210 >= 0 && var1210 < var1212.wid && var71 >= 0 && var71 < var1212.hei) {
                                                    wid12 = var1212.wid;
                                                    var1234 = var1212.collisions[var1210 + var71 * var1212.wid] & 1 != 0;
                                                } else {
                                                    var1234 = true;
                                                }
                                                if (var1234) {
                                                    wid13 = var1212.wid;
                                                    if (var1212.collisions[var1210 + var71 * var1212.wid] & 4 == 0) {
                                                        if (false) {
                                                            if (this._level == null) {
                                                                var1248 = null;
                                                            } else {
                                                                var1248 = this._level.map;
                                                            }
                                                            if (var1210 >= 0 && var1210 < var1248.wid && var71 >= 0 && var71 < var1248.hei) {
                                                                var1254 = var1248.collisions;
                                                                var1255 = var1248.wid;
                                                                var1257 = var1210 + var71 * var1255;
                                                                var1259 = var1254[var1257];
                                                                if (var1259 & 8 != 0) {
                                                                    if (var1210 < 0 || var1210 >= var1248.wid || var71 + 1 < 0 || var71 + 1 >= var1248.hei || var1248.collisions[var1210 + (var71 + 1) * var1248.wid] & 1 != 0) {
                                                                        var1303 = var1210 >= 0 && var1210 < var1248.wid && var71 - 1 >= 0 && var71 - 1 < var1248.hei && var1248.collisions[var1210 + (var71 - 1) * var1248.wid] & 512 != 0;
                                                                    } else {
                                                                        var1303 = true;
                                                                    }
                                                                } else {
                                                                    var1303 = false;
                                                                }
                                                            } else {
                                                                var1303 = false;
                                                            }
                                                        } else {
                                                            var1303 = false;
                                                        }
                                                    } else {
                                                        var1303 = true;
                                                    }
                                                } else {
                                                    var1303 = true;
                                                }
                                            } else {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var1248 = null;
                                                    } else {
                                                        var1248 = this._level.map;
                                                    }
                                                    if (var1210 >= 0 && var1210 < var1248.wid && var71 >= 0 && var71 < var1248.hei) {
                                                        var1254 = var1248.collisions;
                                                        var1255 = var1248.wid;
                                                        var1257 = var1210 + var71 * var1255;
                                                        var1259 = var1254[var1257];
                                                        if (var1259 & 8 != 0) {
                                                            if (var1210 < 0 || var1210 >= var1248.wid || var71 + 1 < 0 || var71 + 1 >= var1248.hei || var1248.collisions[var1210 + (var71 + 1) * var1248.wid] & 1 != 0) {
                                                                var1303 = var1210 >= 0 && var1210 < var1248.wid && var71 - 1 >= 0 && var71 - 1 < var1248.hei && var1248.collisions[var1210 + (var71 - 1) * var1248.wid] & 512 != 0;
                                                            } else {
                                                                var1303 = true;
                                                            }
                                                        } else {
                                                            var1303 = false;
                                                        }
                                                    } else {
                                                        var1303 = false;
                                                    }
                                                } else {
                                                    var1303 = false;
                                                }
                                            }
                                            if (!var1303) {
                                                if (this._level == null) {
                                                    var1305 = null;
                                                } else {
                                                    var1305 = this._level.map;
                                                }
                                                var1307 = cast(null, Int);
                                                wid14 = var1305.wid;
                                                var1310 = var1210 + var71 * var1305.wid;
                                                if (var1310 >= var1305.fastSpots.length) {
                                                    var1313 = false;
                                                } else {
                                                    fastSpots5 = cast var1305.fastSpots;
                                                    var1316 = var1305.fastSpots[var1310];
                                                    if (var1316 != null) {
                                                        if (var1307 > 31) {
                                                            var1320 = var1316.high;
                                                        } else {
                                                            var1320 = var1316.low;
                                                        }
                                                        var1313 = var1320 & 1 << var1307 != 0;
                                                    } else {
                                                        var1313 = false;
                                                    }
                                                }
                                            } else {
                                                var1313 = true;
                                            }
                                            if (!var1313) {
                                                var1093 = false;
                                                break;
                                            }
                                            var1326 = var1092 - var1088;
                                            var1092 = var1326;
                                            if (var1326 < 0) {
                                                var71 += var72;
                                                var1092 += var1085;
                                            }
                                        }
                                    }
                                    var809 = var1093;
                                }
                            } else {
                                var1330 = var818;
                                var1331 = var831;
                                var1332 = var840;
                                var1333 = var853;
                                if (false) {
                                    var83 = this.isPositionEmptyWithoutOneWay;
                                } else {
                                    var83 = this.isPositionEmpty;
                                }
                                if (var83(var818, var831) && var83(var840, var853)) {
                                    var1337 = var853 - var831;
                                    var1338 = var840 - var818;
                                    var1340 = (var1337 < 0 ? -var1337 : var1337);
                                    var1342 = (var1338 < 0 ? -var1338 : var1338);
                                    var1343 = var1340 > var1342;
                                    if (var1340 > var1342) {
                                        var1330 = var831;
                                        var1331 = var818;
                                        var1332 = var853;
                                        var1333 = var840;
                                    }
                                    if (var1332 < var1330) {
                                        var1344 = var1330;
                                        var1330 = var1332;
                                        var1332 = var1344;
                                        var1345 = var1331;
                                        var1331 = var1333;
                                        var1333 = var1345;
                                    }
                                    var1346 = var1332 - var1330;
                                    var1347 = var1333 - var1331;
                                    var1351 = Math.floor((var1333 - var1331 < 0 ? -var1347 : var1347));
                                    var1355 = Math.floor(var1346 / 2.0);
                                    var1356 = var1331;
                                    var1357 = (var1331 < var1333 ? 1 : -1);
                                    var1358 = true;
                                    if (var1343) {
                                        var1361 = var1332 + 1;
                                        for (var1362 in var1330...var1361) {
                                            var1363 = var83(var1356, var1362);
                                            if (!var1363) {
                                                var1358 = false;
                                                break;
                                            }
                                            var1365 = var1355 - var1351;
                                            var1355 = var1365;
                                            if (var1365 < 0) {
                                                var1356 += var1357;
                                                var1355 += var1346;
                                            }
                                        }
                                    } else {
                                        var1371 = var1332 + 1;
                                        for (var1372 in var1330...var1371) {
                                            var1373 = var83(var1372, var1356);
                                            if (!var1373) {
                                                var1358 = false;
                                                break;
                                            }
                                            var1375 = var1355 - var1351;
                                            var1355 = var1375;
                                            if (var1375 < 0) {
                                                var1356 += var1357;
                                                var1355 += var1346;
                                            }
                                        }
                                    }
                                    var809 = var1358;
                                } else {
                                    var809 = false;
                                }
                            }
                        }
                        var1380 = !var809;
                    } else {
                        var1380 = false;
                    }
                    if (var1380) {
                        is3 = Std.is(o1, en.inter.Door);
                        if (!is3 && !Std.is(o1, en.active.EtheralDoorSocle)) {
                            var1409 = false;
                        } else {
                            if (this._level == null) {
                                var1389 = null;
                            } else {
                                var1389 = this._level.map;
                            }
                            o1Cx19 = o1.cx;
                            o1Cy19 = o1.cy;
                            if (o1Cx19 >= 0 && o1Cx19 < var1389.wid && o1Cy19 >= 0 && o1Cy19 < var1389.hei) {
                                wid15 = var1389.wid;
                                var1409 = var1389.collisions[o1Cx19 + o1Cy19 * var1389.wid] & 1 != 0;
                            } else {
                                var1409 = true;
                            }
                        }
                        if (var1409) {
                            o1Cx20 = o1.cx;
                            var1412 = o1.cx - 1;
                            o1Cy20 = o1.cy;
                            var1425 = this.sightCheckCase(var1412, o1.cy, false, null) || this.sightCheckCase(o1.cx + 1, o1.cy, false, null);
                        } else {
                            cx18 = this.cx;
                            cx19 = this.cx;
                            xr10 = this.xr;
                            var1434 = Std.int((cx19 + this.xr) * 24.0 / 24.0);
                            cy33 = this.cy;
                            cy34 = this.cy;
                            yr17 = this.yr;
                            var1440 = (cy34 + this.yr) * 24.0;
                            hei10 = this.hei;
                            var1447 = Std.int((var1440 - this.hei * 0.5) / 24.0);
                            o1Cx21 = o1.cx;
                            o1Cx22 = o1.cx;
                            o1Xr9 = o1.xr;
                            var1456 = Std.int((o1Cx22 + o1.xr) * 24.0 / 24.0);
                            o1Cy21 = o1.cy;
                            o1Cy22 = o1.cy;
                            o1Yr9 = o1.yr;
                            var1462 = (o1Cy22 + o1.yr) * 24.0;
                            o1Hei13 = o1.hei;
                            var1469 = Std.int((var1462 - o1.hei * 0.5) / 24.0);
                            if (null != null) {
                                var1470 = var1434;
                                var1471 = var1447;
                                var1472 = var1456;
                                var1473 = var1469;
                                if (this._level == null) {
                                    var1475 = null;
                                } else {
                                    var1475 = this._level.map;
                                }
                                if (var1434 >= 0 && var1434 < var1475.wid && var1447 >= 0 && var1447 < var1475.hei) {
                                    if (var1434 >= 0 && var1434 < var1475.wid && var1447 >= 0 && var1447 < var1475.hei) {
                                        wid16 = var1475.wid;
                                        var1497 = var1475.collisions[var1434 + var1447 * var1475.wid] & 1 != 0;
                                    } else {
                                        var1497 = true;
                                    }
                                    if (var1497) {
                                        wid17 = var1475.wid;
                                        if (var1475.collisions[var1434 + var1447 * var1475.wid] & 4 == 0) {
                                            if (this._level == null) {
                                                var1511 = null;
                                            } else {
                                                var1511 = this._level.map;
                                            }
                                            if (var1434 >= 0 && var1434 < var1511.wid && var1447 >= 0 && var1447 < var1511.hei) {
                                                var1517 = var1511.collisions;
                                                var1518 = var1511.wid;
                                                var1520 = var1434 + var1447 * var1518;
                                                var1522 = var1517[var1520];
                                                if (var1522 & 8 != 0) {
                                                    if (var1434 < 0 || var1434 >= var1511.wid || var1447 + 1 < 0 || var1447 + 1 >= var1511.hei || var1511.collisions[var1434 + (var1447 + 1) * var1511.wid] & 1 != 0) {
                                                        var1566 = var1434 >= 0 && var1434 < var1511.wid && var1447 - 1 >= 0 && var1447 - 1 < var1511.hei && var1511.collisions[var1434 + (var1447 - 1) * var1511.wid] & 512 != 0;
                                                    } else {
                                                        var1566 = true;
                                                    }
                                                } else {
                                                    var1566 = false;
                                                }
                                            } else {
                                                var1566 = false;
                                            }
                                        } else {
                                            var1566 = true;
                                        }
                                    } else {
                                        var1566 = true;
                                    }
                                } else {
                                    if (this._level == null) {
                                        var1511 = null;
                                    } else {
                                        var1511 = this._level.map;
                                    }
                                    if (var1434 >= 0 && var1434 < var1511.wid && var1447 >= 0 && var1447 < var1511.hei) {
                                        var1517 = var1511.collisions;
                                        var1518 = var1511.wid;
                                        var1520 = var1434 + var1447 * var1518;
                                        var1522 = var1517[var1520];
                                        if (var1522 & 8 != 0) {
                                            if (var1434 < 0 || var1434 >= var1511.wid || var1447 + 1 < 0 || var1447 + 1 >= var1511.hei || var1511.collisions[var1434 + (var1447 + 1) * var1511.wid] & 1 != 0) {
                                                var1566 = var1434 >= 0 && var1434 < var1511.wid && var1447 - 1 >= 0 && var1447 - 1 < var1511.hei && var1511.collisions[var1434 + (var1447 - 1) * var1511.wid] & 512 != 0;
                                            } else {
                                                var1566 = true;
                                            }
                                        } else {
                                            var1566 = false;
                                        }
                                    } else {
                                        var1566 = false;
                                    }
                                }
                                if (!var1566) {
                                    if (this._level == null) {
                                        var1568 = null;
                                    } else {
                                        var1568 = this._level.map;
                                    }
                                    var1570 = cast(null, Int);
                                    wid18 = var1568.wid;
                                    var1573 = var1434 + var1447 * var1568.wid;
                                    if (var1573 >= var1568.fastSpots.length) {
                                        var1576 = false;
                                    } else {
                                        fastSpots6 = cast var1568.fastSpots;
                                        var1579 = var1568.fastSpots[var1573];
                                        if (var1579 != null) {
                                            if (var1570 > 31) {
                                                var1583 = var1579.high;
                                            } else {
                                                var1583 = var1579.low;
                                            }
                                            var1576 = var1583 & 1 << var1570 != 0;
                                        } else {
                                            var1576 = false;
                                        }
                                    }
                                } else {
                                    var1576 = true;
                                }
                                if (var1576) {
                                    if (this._level == null) {
                                        var1589 = null;
                                    } else {
                                        var1589 = this._level.map;
                                    }
                                    if (var1456 >= 0 && var1456 < var1589.wid && var1469 >= 0 && var1469 < var1589.hei) {
                                        if (var1456 >= 0 && var1456 < var1589.wid && var1469 >= 0 && var1469 < var1589.hei) {
                                            wid19 = var1589.wid;
                                            var1611 = var1589.collisions[var1456 + var1469 * var1589.wid] & 1 != 0;
                                        } else {
                                            var1611 = true;
                                        }
                                        if (var1611) {
                                            wid20 = var1589.wid;
                                            if (var1589.collisions[var1456 + var1469 * var1589.wid] & 4 == 0) {
                                                if (this._level == null) {
                                                    var1625 = null;
                                                } else {
                                                    var1625 = this._level.map;
                                                }
                                                if (var1456 >= 0 && var1456 < var1625.wid && var1469 >= 0 && var1469 < var1625.hei) {
                                                    var1631 = var1625.collisions;
                                                    var1632 = var1625.wid;
                                                    var1634 = var1456 + var1469 * var1632;
                                                    var1636 = var1631[var1634];
                                                    if (var1636 & 8 != 0) {
                                                        if (var1456 < 0 || var1456 >= var1625.wid || var1469 + 1 < 0 || var1469 + 1 >= var1625.hei || var1625.collisions[var1456 + (var1469 + 1) * var1625.wid] & 1 != 0) {
                                                            var1680 = var1456 >= 0 && var1456 < var1625.wid && var1469 - 1 >= 0 && var1469 - 1 < var1625.hei && var1625.collisions[var1456 + (var1469 - 1) * var1625.wid] & 512 != 0;
                                                        } else {
                                                            var1680 = true;
                                                        }
                                                    } else {
                                                        var1680 = false;
                                                    }
                                                } else {
                                                    var1680 = false;
                                                }
                                            } else {
                                                var1680 = true;
                                            }
                                        } else {
                                            var1680 = true;
                                        }
                                    } else {
                                        if (this._level == null) {
                                            var1625 = null;
                                        } else {
                                            var1625 = this._level.map;
                                        }
                                        if (var1456 >= 0 && var1456 < var1625.wid && var1469 >= 0 && var1469 < var1625.hei) {
                                            var1631 = var1625.collisions;
                                            var1632 = var1625.wid;
                                            var1634 = var1456 + var1469 * var1632;
                                            var1636 = var1631[var1634];
                                            if (var1636 & 8 != 0) {
                                                if (var1456 < 0 || var1456 >= var1625.wid || var1469 + 1 < 0 || var1469 + 1 >= var1625.hei || var1625.collisions[var1456 + (var1469 + 1) * var1625.wid] & 1 != 0) {
                                                    var1680 = var1456 >= 0 && var1456 < var1625.wid && var1469 - 1 >= 0 && var1469 - 1 < var1625.hei && var1625.collisions[var1456 + (var1469 - 1) * var1625.wid] & 512 != 0;
                                                } else {
                                                    var1680 = true;
                                                }
                                            } else {
                                                var1680 = false;
                                            }
                                        } else {
                                            var1680 = false;
                                        }
                                    }
                                    if (!var1680) {
                                        if (this._level == null) {
                                            var1682 = null;
                                        } else {
                                            var1682 = this._level.map;
                                        }
                                        var1684 = cast(null, Int);
                                        wid21 = var1682.wid;
                                        var1687 = var1456 + var1469 * var1682.wid;
                                        if (var1687 >= var1682.fastSpots.length) {
                                            var1690 = false;
                                        } else {
                                            fastSpots7 = cast var1682.fastSpots;
                                            var1693 = var1682.fastSpots[var1687];
                                            if (var1693 != null) {
                                                if (var1684 > 31) {
                                                    var1697 = var1693.high;
                                                } else {
                                                    var1697 = var1693.low;
                                                }
                                                var1690 = var1697 & 1 << var1684 != 0;
                                            } else {
                                                var1690 = false;
                                            }
                                        }
                                    } else {
                                        var1690 = true;
                                    }
                                    var1703 = !var1690;
                                } else {
                                    var1703 = true;
                                }
                                if (var1703) {
                                    var1425 = false;
                                } else {
                                    var1706 = var1469 - var1447;
                                    var1707 = var1456 - var1434;
                                    var1709 = (var1706 < 0 ? -var1706 : var1706);
                                    var1711 = (var1707 < 0 ? -var1707 : var1707);
                                    var1712 = var1709 > var1711;
                                    if (var1709 > var1711) {
                                        var1470 = var1447;
                                        var1471 = var1434;
                                        var1472 = var1469;
                                        var1473 = var1456;
                                    }
                                    if (var1472 < var1470) {
                                        var1713 = var1470;
                                        var1470 = var1472;
                                        var1472 = var1713;
                                        var1714 = var1471;
                                        var1471 = var1473;
                                        var1473 = var1714;
                                    }
                                    var1715 = var1472 - var1470;
                                    var1716 = var1473 - var1471;
                                    var1720 = Math.floor((var1473 - var1471 < 0 ? -var1716 : var1716));
                                    var1724 = Math.floor(var1715 / 2.0);
                                    var1725 = var1471;
                                    var1726 = (var1471 < var1473 ? 1 : -1);
                                    var1727 = true;
                                    if (var1712) {
                                        var1730 = var1472 + 1;
                                        for (var1731 in var1470...var1730) {
                                            if (this._level == null) {
                                                var1733 = null;
                                            } else {
                                                var1733 = this._level.map;
                                            }
                                            if (var1725 >= 0 && var1725 < var1733.wid && var1731 >= 0 && var1731 < var1733.hei) {
                                                if (var1725 >= 0 && var1725 < var1733.wid && var1731 >= 0 && var1731 < var1733.hei) {
                                                    wid22 = var1733.wid;
                                                    var1755 = var1733.collisions[var1725 + var1731 * var1733.wid] & 1 != 0;
                                                } else {
                                                    var1755 = true;
                                                }
                                                if (var1755) {
                                                    wid23 = var1733.wid;
                                                    if (var1733.collisions[var1725 + var1731 * var1733.wid] & 4 == 0) {
                                                        if (this._level == null) {
                                                            var1769 = null;
                                                        } else {
                                                            var1769 = this._level.map;
                                                        }
                                                        if (var1725 >= 0 && var1725 < var1769.wid && var1731 >= 0 && var1731 < var1769.hei) {
                                                            var1775 = var1769.collisions;
                                                            var1776 = var1769.wid;
                                                            var1778 = var1725 + var1731 * var1776;
                                                            var1780 = var1775[var1778];
                                                            if (var1780 & 8 != 0) {
                                                                if (var1725 < 0 || var1725 >= var1769.wid || var1731 + 1 < 0 || var1731 + 1 >= var1769.hei || var1769.collisions[var1725 + (var1731 + 1) * var1769.wid] & 1 != 0) {
                                                                    var1824 = var1725 >= 0 && var1725 < var1769.wid && var1731 - 1 >= 0 && var1731 - 1 < var1769.hei && var1769.collisions[var1725 + (var1731 - 1) * var1769.wid] & 512 != 0;
                                                                } else {
                                                                    var1824 = true;
                                                                }
                                                            } else {
                                                                var1824 = false;
                                                            }
                                                        } else {
                                                            var1824 = false;
                                                        }
                                                    } else {
                                                        var1824 = true;
                                                    }
                                                } else {
                                                    var1824 = true;
                                                }
                                            } else {
                                                if (this._level == null) {
                                                    var1769 = null;
                                                } else {
                                                    var1769 = this._level.map;
                                                }
                                                if (var1725 >= 0 && var1725 < var1769.wid && var1731 >= 0 && var1731 < var1769.hei) {
                                                    var1775 = var1769.collisions;
                                                    var1776 = var1769.wid;
                                                    var1778 = var1725 + var1731 * var1776;
                                                    var1780 = var1775[var1778];
                                                    if (var1780 & 8 != 0) {
                                                        if (var1725 < 0 || var1725 >= var1769.wid || var1731 + 1 < 0 || var1731 + 1 >= var1769.hei || var1769.collisions[var1725 + (var1731 + 1) * var1769.wid] & 1 != 0) {
                                                            var1824 = var1725 >= 0 && var1725 < var1769.wid && var1731 - 1 >= 0 && var1731 - 1 < var1769.hei && var1769.collisions[var1725 + (var1731 - 1) * var1769.wid] & 512 != 0;
                                                        } else {
                                                            var1824 = true;
                                                        }
                                                    } else {
                                                        var1824 = false;
                                                    }
                                                } else {
                                                    var1824 = false;
                                                }
                                            }
                                            if (!var1824) {
                                                if (this._level == null) {
                                                    var1826 = null;
                                                } else {
                                                    var1826 = this._level.map;
                                                }
                                                var1828 = cast(null, Int);
                                                wid24 = var1826.wid;
                                                var1831 = var1725 + var1731 * var1826.wid;
                                                if (var1831 >= var1826.fastSpots.length) {
                                                    var1834 = false;
                                                } else {
                                                    fastSpots8 = cast var1826.fastSpots;
                                                    var1837 = var1826.fastSpots[var1831];
                                                    if (var1837 != null) {
                                                        if (var1828 > 31) {
                                                            var1841 = var1837.high;
                                                        } else {
                                                            var1841 = var1837.low;
                                                        }
                                                        var1834 = var1841 & 1 << var1828 != 0;
                                                    } else {
                                                        var1834 = false;
                                                    }
                                                }
                                            } else {
                                                var1834 = true;
                                            }
                                            if (!var1834) {
                                                var1727 = false;
                                                break;
                                            }
                                            var1847 = var1724 - var1720;
                                            var1724 = var1847;
                                            if (var1847 < 0) {
                                                var1725 += var1726;
                                                var1724 += var1715;
                                            }
                                        }
                                    } else {
                                        var1853 = var1472 + 1;
                                        for (var1854 in var1470...var1853) {
                                            if (this._level == null) {
                                                var1856 = null;
                                            } else {
                                                var1856 = this._level.map;
                                            }
                                            if (var1854 >= 0 && var1854 < var1856.wid && var1725 >= 0 && var1725 < var1856.hei) {
                                                if (var1854 >= 0 && var1854 < var1856.wid && var1725 >= 0 && var1725 < var1856.hei) {
                                                    wid25 = var1856.wid;
                                                    var1878 = var1856.collisions[var1854 + var1725 * var1856.wid] & 1 != 0;
                                                } else {
                                                    var1878 = true;
                                                }
                                                if (var1878) {
                                                    wid26 = var1856.wid;
                                                    if (var1856.collisions[var1854 + var1725 * var1856.wid] & 4 == 0) {
                                                        if (this._level == null) {
                                                            var1892 = null;
                                                        } else {
                                                            var1892 = this._level.map;
                                                        }
                                                        if (var1854 >= 0 && var1854 < var1892.wid && var1725 >= 0 && var1725 < var1892.hei) {
                                                            var1898 = var1892.collisions;
                                                            var1899 = var1892.wid;
                                                            var1901 = var1854 + var1725 * var1899;
                                                            var1903 = var1898[var1901];
                                                            if (var1903 & 8 != 0) {
                                                                if (var1854 < 0 || var1854 >= var1892.wid || var1725 + 1 < 0 || var1725 + 1 >= var1892.hei || var1892.collisions[var1854 + (var1725 + 1) * var1892.wid] & 1 != 0) {
                                                                    var1947 = var1854 >= 0 && var1854 < var1892.wid && var1725 - 1 >= 0 && var1725 - 1 < var1892.hei && var1892.collisions[var1854 + (var1725 - 1) * var1892.wid] & 512 != 0;
                                                                } else {
                                                                    var1947 = true;
                                                                }
                                                            } else {
                                                                var1947 = false;
                                                            }
                                                        } else {
                                                            var1947 = false;
                                                        }
                                                    } else {
                                                        var1947 = true;
                                                    }
                                                } else {
                                                    var1947 = true;
                                                }
                                            } else {
                                                if (this._level == null) {
                                                    var1892 = null;
                                                } else {
                                                    var1892 = this._level.map;
                                                }
                                                if (var1854 >= 0 && var1854 < var1892.wid && var1725 >= 0 && var1725 < var1892.hei) {
                                                    var1898 = var1892.collisions;
                                                    var1899 = var1892.wid;
                                                    var1901 = var1854 + var1725 * var1899;
                                                    var1903 = var1898[var1901];
                                                    if (var1903 & 8 != 0) {
                                                        if (var1854 < 0 || var1854 >= var1892.wid || var1725 + 1 < 0 || var1725 + 1 >= var1892.hei || var1892.collisions[var1854 + (var1725 + 1) * var1892.wid] & 1 != 0) {
                                                            var1947 = var1854 >= 0 && var1854 < var1892.wid && var1725 - 1 >= 0 && var1725 - 1 < var1892.hei && var1892.collisions[var1854 + (var1725 - 1) * var1892.wid] & 512 != 0;
                                                        } else {
                                                            var1947 = true;
                                                        }
                                                    } else {
                                                        var1947 = false;
                                                    }
                                                } else {
                                                    var1947 = false;
                                                }
                                            }
                                            if (!var1947) {
                                                if (this._level == null) {
                                                    var1949 = null;
                                                } else {
                                                    var1949 = this._level.map;
                                                }
                                                var1951 = cast(null, Int);
                                                wid27 = var1949.wid;
                                                var1954 = var1854 + var1725 * var1949.wid;
                                                if (var1954 >= var1949.fastSpots.length) {
                                                    var1957 = false;
                                                } else {
                                                    fastSpots9 = cast var1949.fastSpots;
                                                    var1960 = var1949.fastSpots[var1954];
                                                    if (var1960 != null) {
                                                        if (var1951 > 31) {
                                                            var1964 = var1960.high;
                                                        } else {
                                                            var1964 = var1960.low;
                                                        }
                                                        var1957 = var1964 & 1 << var1951 != 0;
                                                    } else {
                                                        var1957 = false;
                                                    }
                                                }
                                            } else {
                                                var1957 = true;
                                            }
                                            if (!var1957) {
                                                var1727 = false;
                                                break;
                                            }
                                            var1970 = var1724 - var1720;
                                            var1724 = var1970;
                                            if (var1970 < 0) {
                                                var1725 += var1726;
                                                var1724 += var1715;
                                            }
                                        }
                                    }
                                    var1425 = var1727;
                                }
                            } else {
                                var1974 = var1434;
                                var1975 = var1447;
                                var1976 = var1456;
                                var1977 = var1469;
                                isPositionEmptyWithoutOneWay2 = this.isPositionEmptyWithoutOneWay;
                                if (isPositionEmptyWithoutOneWay2(var1434, var1447) && isPositionEmptyWithoutOneWay2(var1456, var1469)) {
                                    var1982 = var1469 - var1447;
                                    var1983 = var1456 - var1434;
                                    var1985 = (var1982 < 0 ? -var1982 : var1982);
                                    var1987 = (var1983 < 0 ? -var1983 : var1983);
                                    var1988 = var1985 > var1987;
                                    if (var1985 > var1987) {
                                        var1974 = var1447;
                                        var1975 = var1434;
                                        var1976 = var1469;
                                        var1977 = var1456;
                                    }
                                    if (var1976 < var1974) {
                                        var1989 = var1974;
                                        var1974 = var1976;
                                        var1976 = var1989;
                                        var1990 = var1975;
                                        var1975 = var1977;
                                        var1977 = var1990;
                                    }
                                    var1991 = var1976 - var1974;
                                    var1992 = var1977 - var1975;
                                    var1996 = Math.floor((var1977 - var1975 < 0 ? -var1992 : var1992));
                                    var2000 = Math.floor(var1991 / 2.0);
                                    var2001 = var1975;
                                    var2002 = (var1975 < var1977 ? 1 : -1);
                                    var2003 = true;
                                    if (var1988) {
                                        var2006 = var1976 + 1;
                                        for (var2007 in var1974...var2006) {
                                            var2008 = isPositionEmptyWithoutOneWay2(var2001, var2007);
                                            if (!var2008) {
                                                var2003 = false;
                                                break;
                                            }
                                            var2010 = var2000 - var1996;
                                            var2000 = var2010;
                                            if (var2010 < 0) {
                                                var2001 += var2002;
                                                var2000 += var1991;
                                            }
                                        }
                                    } else {
                                        var2016 = var1976 + 1;
                                        for (var2017 in var1974...var2016) {
                                            var2018 = isPositionEmptyWithoutOneWay2(var2017, var2001);
                                            if (!var2018) {
                                                var2003 = false;
                                                break;
                                            }
                                            var2020 = var2000 - var1996;
                                            var2000 = var2020;
                                            if (var2020 < 0) {
                                                var2001 += var2002;
                                                var2000 += var1991;
                                            }
                                        }
                                    }
                                    var1425 = var2003;
                                } else {
                                    var1425 = false;
                                }
                            }
                        }
                    } else {
                        var1425 = false;
                    }
                    if (var1425 && o1.canBeHitBy(this) && o1.canBeDetected() && o1.get_pf() != null && this.checkSkillNearby("ccTop")) {
                        oldSkill = super.getOldSkill("ccTop");
                        oldSkill.prepare(null);
                        break;
                    }
                    isReady3 = ccBotSkill.isReady();
                    if (isReady3) {
                        areaVertBot2 = this.areaVertBot;
                        if (o1.life > 0 && !o1.destroyed) {
                            if (o1.useRectHitbox) {
                                if (areaVertBot2.isCircle) {
                                    if (areaVertBot2.relativeTo == null) {
                                        var2042 = areaVertBot2.x;
                                    } else {
                                        relativeTo44 = areaVertBot2.relativeTo;
                                        cx20 = relativeTo44.cx;
                                        cx21 = relativeTo44.cx;
                                        xr11 = relativeTo44.xr;
                                        var2049 = (cx21 + relativeTo44.xr) * 24.0;
                                        relativeTo45 = areaVertBot2.relativeTo;
                                        var2042 = var2049 + areaVertBot2.x * areaVertBot2.relativeTo.dir;
                                    }
                                    o1Cx23 = o1.cx;
                                    o1Cx24 = o1.cx;
                                    o1Xr10 = o1.xr;
                                    var2060 = (o1Cx24 + o1.xr) * 24.0;
                                    o1Radius11 = o1.radius;
                                    var2062 = var2060 - o1.radius;
                                    widPx12 = areaVertBot2.widPx;
                                    if (var2042 >= var2062 - areaVertBot2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                        if (areaVertBot2.relativeTo == null) {
                                            var2074 = areaVertBot2.x;
                                        } else {
                                            relativeTo46 = areaVertBot2.relativeTo;
                                            cx22 = relativeTo46.cx;
                                            cx23 = relativeTo46.cx;
                                            xr12 = relativeTo46.xr;
                                            var2081 = (cx23 + relativeTo46.xr) * 24.0;
                                            relativeTo47 = areaVertBot2.relativeTo;
                                            var2074 = var2081 + areaVertBot2.x * areaVertBot2.relativeTo.dir;
                                        }
                                        o1Cx25 = o1.cx;
                                        o1Cx26 = o1.cx;
                                        o1Xr11 = o1.xr;
                                        var2092 = (o1Cx26 + o1.xr) * 24.0;
                                        o1Radius12 = o1.radius;
                                        var2094 = var2092 + o1.radius;
                                        widPx13 = areaVertBot2.widPx;
                                        var2105 = var2074 < var2094 + areaVertBot2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                    } else {
                                        var2105 = false;
                                    }
                                    if (var2105) {
                                        if (areaVertBot2.relativeTo == null) {
                                            var2107 = areaVertBot2.y;
                                        } else {
                                            relativeTo48 = areaVertBot2.relativeTo;
                                            if (areaVertBot2.relativeTo.affects[0].length > 0) {
                                                relativeTo49 = areaVertBot2.relativeTo;
                                                cy35 = relativeTo49.cy;
                                                cy36 = relativeTo49.cy;
                                                yr18 = relativeTo49.yr;
                                                var2123 = (cy36 + relativeTo49.yr) * 24.0;
                                                relativeTo50 = areaVertBot2.relativeTo;
                                                var2107 = var2123 - areaVertBot2.relativeTo.hei * 0.5 + areaVertBot2.y;
                                            } else {
                                                relativeTo51 = areaVertBot2.relativeTo;
                                                cy37 = relativeTo51.cy;
                                                cy38 = relativeTo51.cy;
                                                yr19 = relativeTo51.yr;
                                                var2136 = (cy38 + relativeTo51.yr) * 24.0;
                                                hei11 = relativeTo51.hei;
                                                var2107 = var2136 - relativeTo51.hei * 0.5 + areaVertBot2.y;
                                            }
                                        }
                                        o1Cy23 = o1.cy;
                                        o1Cy24 = o1.cy;
                                        o1Yr10 = o1.yr;
                                        var2147 = (o1Cy24 + o1.yr) * 24.0;
                                        o1Hei14 = o1.hei;
                                        var2151 = var2147 - o1.hei * 0.5;
                                        o1Hei15 = o1.hei;
                                        var2155 = var2151 - o1.hei * 0.5;
                                        widPx14 = areaVertBot2.widPx;
                                        var2166 = var2107 >= var2155 - areaVertBot2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                    } else {
                                        var2166 = false;
                                    }
                                    if (var2166) {
                                        if (areaVertBot2.relativeTo == null) {
                                            var2168 = areaVertBot2.y;
                                        } else {
                                            relativeTo52 = areaVertBot2.relativeTo;
                                            if (areaVertBot2.relativeTo.affects[0].length > 0) {
                                                relativeTo53 = areaVertBot2.relativeTo;
                                                cy39 = relativeTo53.cy;
                                                cy40 = relativeTo53.cy;
                                                yr20 = relativeTo53.yr;
                                                var2184 = (cy40 + relativeTo53.yr) * 24.0;
                                                relativeTo54 = areaVertBot2.relativeTo;
                                                var2168 = var2184 - areaVertBot2.relativeTo.hei * 0.5 + areaVertBot2.y;
                                            } else {
                                                relativeTo55 = areaVertBot2.relativeTo;
                                                cy41 = relativeTo55.cy;
                                                cy42 = relativeTo55.cy;
                                                yr21 = relativeTo55.yr;
                                                var2197 = (cy42 + relativeTo55.yr) * 24.0;
                                                hei12 = relativeTo55.hei;
                                                var2168 = var2197 - relativeTo55.hei * 0.5 + areaVertBot2.y;
                                            }
                                        }
                                        o1Cy25 = o1.cy;
                                        o1Cy26 = o1.cy;
                                        o1Yr11 = o1.yr;
                                        var2208 = (o1Cy26 + o1.yr) * 24.0;
                                        o1Hei16 = o1.hei;
                                        var2212 = var2208 - o1.hei * 0.5;
                                        o1Hei17 = o1.hei;
                                        var2216 = var2212 + o1.hei * 0.5;
                                        widPx15 = areaVertBot2.widPx;
                                        var2038 = var2168 < var2216 + areaVertBot2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                    } else {
                                        var2038 = false;
                                    }
                                } else {
                                    if (areaVertBot2.relativeTo == null) {
                                        var2230 = areaVertBot2.x;
                                    } else {
                                        relativeTo56 = areaVertBot2.relativeTo;
                                        cx24 = relativeTo56.cx;
                                        cx25 = relativeTo56.cx;
                                        xr13 = relativeTo56.xr;
                                        var2237 = (cx25 + relativeTo56.xr) * 24.0;
                                        relativeTo57 = areaVertBot2.relativeTo;
                                        var2230 = var2237 + areaVertBot2.x * areaVertBot2.relativeTo.dir;
                                    }
                                    o1Cx27 = o1.cx;
                                    o1Cx28 = o1.cx;
                                    o1Xr12 = o1.xr;
                                    var2248 = (o1Cx28 + o1.xr) * 24.0;
                                    o1Radius13 = o1.radius;
                                    var2250 = var2248 - o1.radius;
                                    widPx16 = areaVertBot2.widPx;
                                    if (var2230 >= var2250 - areaVertBot2.widPx * 0.5) {
                                        if (areaVertBot2.relativeTo == null) {
                                            var2256 = areaVertBot2.x;
                                        } else {
                                            relativeTo58 = areaVertBot2.relativeTo;
                                            cx26 = relativeTo58.cx;
                                            cx27 = relativeTo58.cx;
                                            xr14 = relativeTo58.xr;
                                            var2263 = (cx27 + relativeTo58.xr) * 24.0;
                                            relativeTo59 = areaVertBot2.relativeTo;
                                            var2256 = var2263 + areaVertBot2.x * areaVertBot2.relativeTo.dir;
                                        }
                                        o1Cx29 = o1.cx;
                                        o1Cx30 = o1.cx;
                                        o1Xr13 = o1.xr;
                                        var2274 = (o1Cx30 + o1.xr) * 24.0;
                                        o1Radius14 = o1.radius;
                                        var2276 = var2274 + o1.radius;
                                        widPx17 = areaVertBot2.widPx;
                                        var2281 = var2256 < var2276 + areaVertBot2.widPx * 0.5;
                                    } else {
                                        var2281 = false;
                                    }
                                    if (var2281) {
                                        if (areaVertBot2.relativeTo == null) {
                                            var2283 = areaVertBot2.y;
                                        } else {
                                            relativeTo60 = areaVertBot2.relativeTo;
                                            if (areaVertBot2.relativeTo.affects[0].length > 0) {
                                                relativeTo61 = areaVertBot2.relativeTo;
                                                cy43 = relativeTo61.cy;
                                                cy44 = relativeTo61.cy;
                                                yr22 = relativeTo61.yr;
                                                var2299 = (cy44 + relativeTo61.yr) * 24.0;
                                                relativeTo62 = areaVertBot2.relativeTo;
                                                var2283 = var2299 - areaVertBot2.relativeTo.hei * 0.5 + areaVertBot2.y;
                                            } else {
                                                relativeTo63 = areaVertBot2.relativeTo;
                                                cy45 = relativeTo63.cy;
                                                cy46 = relativeTo63.cy;
                                                yr23 = relativeTo63.yr;
                                                var2312 = (cy46 + relativeTo63.yr) * 24.0;
                                                hei13 = relativeTo63.hei;
                                                var2283 = var2312 - relativeTo63.hei * 0.5 + areaVertBot2.y;
                                            }
                                        }
                                        o1Cy27 = o1.cy;
                                        o1Cy28 = o1.cy;
                                        o1Yr12 = o1.yr;
                                        var2323 = (o1Cy28 + o1.yr) * 24.0;
                                        o1Hei18 = o1.hei;
                                        var2327 = var2323 - o1.hei * 0.5;
                                        o1Hei19 = o1.hei;
                                        var2331 = var2327 - o1.hei * 0.5;
                                        heiPx6 = areaVertBot2.heiPx;
                                        var2336 = var2283 >= var2331 - areaVertBot2.heiPx * 0.5;
                                    } else {
                                        var2336 = false;
                                    }
                                    if (var2336) {
                                        if (areaVertBot2.relativeTo == null) {
                                            var2338 = areaVertBot2.y;
                                        } else {
                                            relativeTo64 = areaVertBot2.relativeTo;
                                            if (areaVertBot2.relativeTo.affects[0].length > 0) {
                                                relativeTo65 = areaVertBot2.relativeTo;
                                                cy47 = relativeTo65.cy;
                                                cy48 = relativeTo65.cy;
                                                yr24 = relativeTo65.yr;
                                                var2354 = (cy48 + relativeTo65.yr) * 24.0;
                                                relativeTo66 = areaVertBot2.relativeTo;
                                                var2338 = var2354 - areaVertBot2.relativeTo.hei * 0.5 + areaVertBot2.y;
                                            } else {
                                                relativeTo67 = areaVertBot2.relativeTo;
                                                cy49 = relativeTo67.cy;
                                                cy50 = relativeTo67.cy;
                                                yr25 = relativeTo67.yr;
                                                var2367 = (cy50 + relativeTo67.yr) * 24.0;
                                                hei14 = relativeTo67.hei;
                                                var2338 = var2367 - relativeTo67.hei * 0.5 + areaVertBot2.y;
                                            }
                                        }
                                        o1Cy29 = o1.cy;
                                        o1Cy30 = o1.cy;
                                        o1Yr13 = o1.yr;
                                        var2378 = (o1Cy30 + o1.yr) * 24.0;
                                        o1Hei20 = o1.hei;
                                        var2382 = var2378 - o1.hei * 0.5;
                                        o1Hei21 = o1.hei;
                                        var2386 = var2382 + o1.hei * 0.5;
                                        heiPx7 = areaVertBot2.heiPx;
                                        var2038 = var2338 < var2386 + areaVertBot2.heiPx * 0.5;
                                    } else {
                                        var2038 = false;
                                    }
                                }
                            } else {
                                if (areaVertBot2.isCircle) {
                                    if (areaVertBot2.relativeTo == null) {
                                        var2396 = areaVertBot2.x;
                                    } else {
                                        relativeTo68 = areaVertBot2.relativeTo;
                                        cx28 = relativeTo68.cx;
                                        cx29 = relativeTo68.cx;
                                        xr15 = relativeTo68.xr;
                                        var2401 = cx29 + relativeTo68.xr;
                                        relativeTo69 = areaVertBot2.relativeTo;
                                        var2396 = var2401 * 24.0 + areaVertBot2.x * areaVertBot2.relativeTo.dir;
                                    }
                                    if (areaVertBot2.relativeTo == null) {
                                        var2412 = areaVertBot2.y;
                                    } else {
                                        relativeTo70 = areaVertBot2.relativeTo;
                                        if (areaVertBot2.relativeTo.affects[0].length > 0) {
                                            relativeTo71 = areaVertBot2.relativeTo;
                                            cy51 = relativeTo71.cy;
                                            cy52 = relativeTo71.cy;
                                            yr26 = relativeTo71.yr;
                                            var2426 = cy52 + relativeTo71.yr;
                                            relativeTo72 = areaVertBot2.relativeTo;
                                            var2412 = var2426 * 24.0 - areaVertBot2.relativeTo.hei * 0.5 + areaVertBot2.y;
                                        } else {
                                            relativeTo73 = areaVertBot2.relativeTo;
                                            cy53 = relativeTo73.cy;
                                            cy54 = relativeTo73.cy;
                                            yr27 = relativeTo73.yr;
                                            var2440 = cy54 + relativeTo73.yr;
                                            hei15 = relativeTo73.hei;
                                            var2412 = var2440 * 24.0 - relativeTo73.hei * 0.5 + areaVertBot2.y;
                                        }
                                    }
                                    o1Cx31 = o1.cx;
                                    o1Cx32 = o1.cx;
                                    o1Xr14 = o1.xr;
                                    var2454 = (o1Cx32 + o1.xr) * 24.0;
                                    o1Cy31 = o1.cy;
                                    o1Cy32 = o1.cy;
                                    o1Yr14 = o1.yr;
                                    var2460 = (o1Cy32 + o1.yr) * 24.0;
                                    o1Hei22 = o1.hei;
                                    var2464 = var2460 - o1.hei * 0.5;
                                    widPx18 = areaVertBot2.widPx;
                                    var2478 = areaVertBot2.widPx / 24.0 * 24.0 * 0.5;
                                    o1Radius15 = o1.radius;
                                    var2480 = var2478 + o1.radius;
                                    widPx19 = areaVertBot2.widPx;
                                    var2483 = areaVertBot2.widPx / 24.0;
                                    o1Radius16 = o1.radius;
                                    var2038 = (var2396 - var2454) * (var2396 - var2454) + (var2412 - var2464) * (var2412 - var2464) <= var2480 * (var2483 * 24.0 * 0.5 + o1.radius);
                                } else {
                                    if (areaVertBot2.relativeTo == null) {
                                        var2494 = areaVertBot2.x;
                                    } else {
                                        relativeTo74 = areaVertBot2.relativeTo;
                                        cx30 = relativeTo74.cx;
                                        cx31 = relativeTo74.cx;
                                        xr16 = relativeTo74.xr;
                                        var2499 = cx31 + relativeTo74.xr;
                                        relativeTo75 = areaVertBot2.relativeTo;
                                        var2494 = var2499 * 24.0 + areaVertBot2.x * areaVertBot2.relativeTo.dir;
                                    }
                                    o1Cx33 = o1.cx;
                                    o1Cx34 = o1.cx;
                                    o1Xr15 = o1.xr;
                                    var2513 = (o1Cx34 + o1.xr) * 24.0;
                                    widPx20 = areaVertBot2.widPx;
                                    var2517 = var2494 - areaVertBot2.widPx * 0.5;
                                    o1Radius17 = o1.radius;
                                    if (var2513 >= var2517 - o1.radius * 0.75) {
                                        if (areaVertBot2.relativeTo == null) {
                                            var2524 = areaVertBot2.x;
                                        } else {
                                            relativeTo76 = areaVertBot2.relativeTo;
                                            cx32 = relativeTo76.cx;
                                            cx33 = relativeTo76.cx;
                                            xr17 = relativeTo76.xr;
                                            var2529 = cx33 + relativeTo76.xr;
                                            relativeTo77 = areaVertBot2.relativeTo;
                                            var2524 = var2529 * 24.0 + areaVertBot2.x * areaVertBot2.relativeTo.dir;
                                        }
                                        o1Cx35 = o1.cx;
                                        o1Cx36 = o1.cx;
                                        o1Xr16 = o1.xr;
                                        var2541 = o1Cx36 + o1.xr;
                                        widPx21 = areaVertBot2.widPx;
                                        var2547 = var2524 + areaVertBot2.widPx * 0.5;
                                        o1Radius18 = o1.radius;
                                        var2552 = var2541 * 24.0 < var2547 + o1.radius * 0.75;
                                    } else {
                                        var2552 = false;
                                    }
                                    if (var2552) {
                                        if (areaVertBot2.relativeTo == null) {
                                            var2555 = areaVertBot2.y;
                                        } else {
                                            relativeTo78 = areaVertBot2.relativeTo;
                                            if (areaVertBot2.relativeTo.affects[0].length > 0) {
                                                relativeTo79 = areaVertBot2.relativeTo;
                                                cy55 = relativeTo79.cy;
                                                cy56 = relativeTo79.cy;
                                                yr28 = relativeTo79.yr;
                                                var2569 = cy56 + relativeTo79.yr;
                                                relativeTo80 = areaVertBot2.relativeTo;
                                                var2555 = var2569 * 24.0 - areaVertBot2.relativeTo.hei * 0.5 + areaVertBot2.y;
                                            } else {
                                                relativeTo81 = areaVertBot2.relativeTo;
                                                cy57 = relativeTo81.cy;
                                                cy58 = relativeTo81.cy;
                                                yr29 = relativeTo81.yr;
                                                var2583 = cy58 + relativeTo81.yr;
                                                hei16 = relativeTo81.hei;
                                                var2555 = var2583 * 24.0 - relativeTo81.hei * 0.5 + areaVertBot2.y;
                                            }
                                        }
                                        o1Cy33 = o1.cy;
                                        o1Cy34 = o1.cy;
                                        o1Yr15 = o1.yr;
                                        var2597 = (o1Cy34 + o1.yr) * 24.0;
                                        o1Hei23 = o1.hei;
                                        var2601 = var2597 - o1.hei * 0.5;
                                        heiPx8 = areaVertBot2.heiPx;
                                        var2605 = var2555 - areaVertBot2.heiPx * 0.5;
                                        o1Radius19 = o1.radius;
                                        var2610 = var2601 >= var2605 - o1.radius * 0.75;
                                    } else {
                                        var2610 = false;
                                    }
                                    if (var2610) {
                                        if (areaVertBot2.relativeTo == null) {
                                            var2613 = areaVertBot2.y;
                                        } else {
                                            relativeTo82 = areaVertBot2.relativeTo;
                                            if (areaVertBot2.relativeTo.affects[0].length > 0) {
                                                relativeTo83 = areaVertBot2.relativeTo;
                                                cy59 = relativeTo83.cy;
                                                cy60 = relativeTo83.cy;
                                                yr30 = relativeTo83.yr;
                                                var2627 = cy60 + relativeTo83.yr;
                                                relativeTo84 = areaVertBot2.relativeTo;
                                                var2613 = var2627 * 24.0 - areaVertBot2.relativeTo.hei * 0.5 + areaVertBot2.y;
                                            } else {
                                                relativeTo85 = areaVertBot2.relativeTo;
                                                cy61 = relativeTo85.cy;
                                                cy62 = relativeTo85.cy;
                                                yr31 = relativeTo85.yr;
                                                var2641 = cy62 + relativeTo85.yr;
                                                hei17 = relativeTo85.hei;
                                                var2613 = var2641 * 24.0 - relativeTo85.hei * 0.5 + areaVertBot2.y;
                                            }
                                        }
                                        o1Cy35 = o1.cy;
                                        o1Cy36 = o1.cy;
                                        o1Yr16 = o1.yr;
                                        var2655 = (o1Cy36 + o1.yr) * 24.0;
                                        o1Hei24 = o1.hei;
                                        var2659 = var2655 - o1.hei * 0.5;
                                        heiPx9 = areaVertBot2.heiPx;
                                        var2663 = var2613 + areaVertBot2.heiPx * 0.5;
                                        o1Radius20 = o1.radius;
                                        var2038 = var2659 < var2663 + o1.radius * 0.75;
                                    } else {
                                        var2038 = false;
                                    }
                                }
                            }
                        } else {
                            var2038 = false;
                        }
                    } else {
                        var2038 = false;
                    }
                    if (var2038) {
                        is4 = Std.is(o1, en.inter.Door);
                        if (!is4 && !Std.is(o1, en.active.EtheralDoorSocle)) {
                            var2699 = false;
                        } else {
                            if (this._level == null) {
                                var2679 = null;
                            } else {
                                var2679 = this._level.map;
                            }
                            o1Cx37 = o1.cx;
                            o1Cy37 = o1.cy;
                            if (o1Cx37 >= 0 && o1Cx37 < var2679.wid && o1Cy37 >= 0 && o1Cy37 < var2679.hei) {
                                wid28 = var2679.wid;
                                var2699 = var2679.collisions[o1Cx37 + o1Cy37 * var2679.wid] & 1 != 0;
                            } else {
                                var2699 = true;
                            }
                        }
                        if (var2699) {
                            o1Cx38 = o1.cx;
                            var2702 = o1.cx - 1;
                            o1Cy38 = o1.cy;
                            var2715 = this.sightCheckCase(var2702, o1.cy, false, null) || this.sightCheckCase(o1.cx + 1, o1.cy, false, null);
                        } else {
                            cx34 = this.cx;
                            cx35 = this.cx;
                            xr18 = this.xr;
                            var2724 = Std.int((cx35 + this.xr) * 24.0 / 24.0);
                            cy63 = this.cy;
                            cy64 = this.cy;
                            yr32 = this.yr;
                            var2730 = (cy64 + this.yr) * 24.0;
                            hei18 = this.hei;
                            var2737 = Std.int((var2730 - this.hei * 0.5) / 24.0);
                            o1Cx39 = o1.cx;
                            o1Cx40 = o1.cx;
                            o1Xr17 = o1.xr;
                            var2746 = Std.int((o1Cx40 + o1.xr) * 24.0 / 24.0);
                            o1Cy39 = o1.cy;
                            o1Cy40 = o1.cy;
                            o1Yr17 = o1.yr;
                            var2752 = (o1Cy40 + o1.yr) * 24.0;
                            o1Hei25 = o1.hei;
                            var2759 = Std.int((var2752 - o1.hei * 0.5) / 24.0);
                            if (null != null) {
                                var2760 = var2724;
                                var2761 = var2737;
                                var2762 = var2746;
                                var2763 = var2759;
                                if (this._level == null) {
                                    var2765 = null;
                                } else {
                                    var2765 = this._level.map;
                                }
                                if (var2724 >= 0 && var2724 < var2765.wid && var2737 >= 0 && var2737 < var2765.hei) {
                                    if (var2724 >= 0 && var2724 < var2765.wid && var2737 >= 0 && var2737 < var2765.hei) {
                                        wid29 = var2765.wid;
                                        var2787 = var2765.collisions[var2724 + var2737 * var2765.wid] & 1 != 0;
                                    } else {
                                        var2787 = true;
                                    }
                                    if (var2787) {
                                        wid30 = var2765.wid;
                                        if (var2765.collisions[var2724 + var2737 * var2765.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var2801 = null;
                                                } else {
                                                    var2801 = this._level.map;
                                                }
                                                if (var2724 >= 0 && var2724 < var2801.wid && var2737 >= 0 && var2737 < var2801.hei) {
                                                    var2807 = var2801.collisions;
                                                    var2808 = var2801.wid;
                                                    var2810 = var2724 + var2737 * var2808;
                                                    var2812 = var2807[var2810];
                                                    if (var2812 & 8 != 0) {
                                                        if (var2724 < 0 || var2724 >= var2801.wid || var2737 + 1 < 0 || var2737 + 1 >= var2801.hei || var2801.collisions[var2724 + (var2737 + 1) * var2801.wid] & 1 != 0) {
                                                            var2856 = var2724 >= 0 && var2724 < var2801.wid && var2737 - 1 >= 0 && var2737 - 1 < var2801.hei && var2801.collisions[var2724 + (var2737 - 1) * var2801.wid] & 512 != 0;
                                                        } else {
                                                            var2856 = true;
                                                        }
                                                    } else {
                                                        var2856 = false;
                                                    }
                                                } else {
                                                    var2856 = false;
                                                }
                                            } else {
                                                var2856 = false;
                                            }
                                        } else {
                                            var2856 = true;
                                        }
                                    } else {
                                        var2856 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var2801 = null;
                                        } else {
                                            var2801 = this._level.map;
                                        }
                                        if (var2724 >= 0 && var2724 < var2801.wid && var2737 >= 0 && var2737 < var2801.hei) {
                                            var2807 = var2801.collisions;
                                            var2808 = var2801.wid;
                                            var2810 = var2724 + var2737 * var2808;
                                            var2812 = var2807[var2810];
                                            if (var2812 & 8 != 0) {
                                                if (var2724 < 0 || var2724 >= var2801.wid || var2737 + 1 < 0 || var2737 + 1 >= var2801.hei || var2801.collisions[var2724 + (var2737 + 1) * var2801.wid] & 1 != 0) {
                                                    var2856 = var2724 >= 0 && var2724 < var2801.wid && var2737 - 1 >= 0 && var2737 - 1 < var2801.hei && var2801.collisions[var2724 + (var2737 - 1) * var2801.wid] & 512 != 0;
                                                } else {
                                                    var2856 = true;
                                                }
                                            } else {
                                                var2856 = false;
                                            }
                                        } else {
                                            var2856 = false;
                                        }
                                    } else {
                                        var2856 = false;
                                    }
                                }
                                if (!var2856) {
                                    if (this._level == null) {
                                        var2858 = null;
                                    } else {
                                        var2858 = this._level.map;
                                    }
                                    var2860 = cast(null, Int);
                                    wid31 = var2858.wid;
                                    var2863 = var2724 + var2737 * var2858.wid;
                                    if (var2863 >= var2858.fastSpots.length) {
                                        var2866 = false;
                                    } else {
                                        fastSpots10 = cast var2858.fastSpots;
                                        var2869 = var2858.fastSpots[var2863];
                                        if (var2869 != null) {
                                            if (var2860 > 31) {
                                                var2873 = var2869.high;
                                            } else {
                                                var2873 = var2869.low;
                                            }
                                            var2866 = var2873 & 1 << var2860 != 0;
                                        } else {
                                            var2866 = false;
                                        }
                                    }
                                } else {
                                    var2866 = true;
                                }
                                if (var2866) {
                                    if (this._level == null) {
                                        var2879 = null;
                                    } else {
                                        var2879 = this._level.map;
                                    }
                                    if (var2746 >= 0 && var2746 < var2879.wid && var2759 >= 0 && var2759 < var2879.hei) {
                                        if (var2746 >= 0 && var2746 < var2879.wid && var2759 >= 0 && var2759 < var2879.hei) {
                                            wid32 = var2879.wid;
                                            var2901 = var2879.collisions[var2746 + var2759 * var2879.wid] & 1 != 0;
                                        } else {
                                            var2901 = true;
                                        }
                                        if (var2901) {
                                            wid33 = var2879.wid;
                                            if (var2879.collisions[var2746 + var2759 * var2879.wid] & 4 == 0) {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var2915 = null;
                                                    } else {
                                                        var2915 = this._level.map;
                                                    }
                                                    if (var2746 >= 0 && var2746 < var2915.wid && var2759 >= 0 && var2759 < var2915.hei) {
                                                        var2921 = var2915.collisions;
                                                        var2922 = var2915.wid;
                                                        var2924 = var2746 + var2759 * var2922;
                                                        var2926 = var2921[var2924];
                                                        if (var2926 & 8 != 0) {
                                                            if (var2746 < 0 || var2746 >= var2915.wid || var2759 + 1 < 0 || var2759 + 1 >= var2915.hei || var2915.collisions[var2746 + (var2759 + 1) * var2915.wid] & 1 != 0) {
                                                                var2970 = var2746 >= 0 && var2746 < var2915.wid && var2759 - 1 >= 0 && var2759 - 1 < var2915.hei && var2915.collisions[var2746 + (var2759 - 1) * var2915.wid] & 512 != 0;
                                                            } else {
                                                                var2970 = true;
                                                            }
                                                        } else {
                                                            var2970 = false;
                                                        }
                                                    } else {
                                                        var2970 = false;
                                                    }
                                                } else {
                                                    var2970 = false;
                                                }
                                            } else {
                                                var2970 = true;
                                            }
                                        } else {
                                            var2970 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (this._level == null) {
                                                var2915 = null;
                                            } else {
                                                var2915 = this._level.map;
                                            }
                                            if (var2746 >= 0 && var2746 < var2915.wid && var2759 >= 0 && var2759 < var2915.hei) {
                                                var2921 = var2915.collisions;
                                                var2922 = var2915.wid;
                                                var2924 = var2746 + var2759 * var2922;
                                                var2926 = var2921[var2924];
                                                if (var2926 & 8 != 0) {
                                                    if (var2746 < 0 || var2746 >= var2915.wid || var2759 + 1 < 0 || var2759 + 1 >= var2915.hei || var2915.collisions[var2746 + (var2759 + 1) * var2915.wid] & 1 != 0) {
                                                        var2970 = var2746 >= 0 && var2746 < var2915.wid && var2759 - 1 >= 0 && var2759 - 1 < var2915.hei && var2915.collisions[var2746 + (var2759 - 1) * var2915.wid] & 512 != 0;
                                                    } else {
                                                        var2970 = true;
                                                    }
                                                } else {
                                                    var2970 = false;
                                                }
                                            } else {
                                                var2970 = false;
                                            }
                                        } else {
                                            var2970 = false;
                                        }
                                    }
                                    if (!var2970) {
                                        if (this._level == null) {
                                            var2972 = null;
                                        } else {
                                            var2972 = this._level.map;
                                        }
                                        var2974 = cast(null, Int);
                                        wid34 = var2972.wid;
                                        var2977 = var2746 + var2759 * var2972.wid;
                                        if (var2977 >= var2972.fastSpots.length) {
                                            var2980 = false;
                                        } else {
                                            fastSpots11 = cast var2972.fastSpots;
                                            var2983 = var2972.fastSpots[var2977];
                                            if (var2983 != null) {
                                                if (var2974 > 31) {
                                                    var2987 = var2983.high;
                                                } else {
                                                    var2987 = var2983.low;
                                                }
                                                var2980 = var2987 & 1 << var2974 != 0;
                                            } else {
                                                var2980 = false;
                                            }
                                        }
                                    } else {
                                        var2980 = true;
                                    }
                                    var2992 = !var2980;
                                } else {
                                    var2992 = true;
                                }
                                if (var2992) {
                                    var2715 = false;
                                } else {
                                    var2995 = var2759 - var2737;
                                    var2996 = var2746 - var2724;
                                    var2998 = (var2995 < 0 ? -var2995 : var2995);
                                    var3000 = (var2996 < 0 ? -var2996 : var2996);
                                    var3001 = var2998 > var3000;
                                    if (var2998 > var3000) {
                                        var2760 = var2737;
                                        var2761 = var2724;
                                        var2762 = var2759;
                                        var2763 = var2746;
                                    }
                                    if (var2762 < var2760) {
                                        var3002 = var2760;
                                        var2760 = var2762;
                                        var2762 = var3002;
                                        var3003 = var2761;
                                        var2761 = var2763;
                                        var2763 = var3003;
                                    }
                                    var3004 = var2762 - var2760;
                                    var3005 = var2763 - var2761;
                                    var3009 = Math.floor((var2763 - var2761 < 0 ? -var3005 : var3005));
                                    var3013 = Math.floor(var3004 / 2.0);
                                    var3014 = var2761;
                                    var3015 = (var2761 < var2763 ? 1 : -1);
                                    var3016 = true;
                                    if (var3001) {
                                        var3019 = var2762 + 1;
                                        for (var3020 in var2760...var3019) {
                                            if (this._level == null) {
                                                var3022 = null;
                                            } else {
                                                var3022 = this._level.map;
                                            }
                                            if (var3014 >= 0 && var3014 < var3022.wid && var3020 >= 0 && var3020 < var3022.hei) {
                                                if (var3014 >= 0 && var3014 < var3022.wid && var3020 >= 0 && var3020 < var3022.hei) {
                                                    wid35 = var3022.wid;
                                                    var3044 = var3022.collisions[var3014 + var3020 * var3022.wid] & 1 != 0;
                                                } else {
                                                    var3044 = true;
                                                }
                                                if (var3044) {
                                                    wid36 = var3022.wid;
                                                    if (var3022.collisions[var3014 + var3020 * var3022.wid] & 4 == 0) {
                                                        if (false) {
                                                            if (this._level == null) {
                                                                var3058 = null;
                                                            } else {
                                                                var3058 = this._level.map;
                                                            }
                                                            if (var3014 >= 0 && var3014 < var3058.wid && var3020 >= 0 && var3020 < var3058.hei) {
                                                                var3064 = var3058.collisions;
                                                                var3065 = var3058.wid;
                                                                var3067 = var3014 + var3020 * var3065;
                                                                var3069 = var3064[var3067];
                                                                if (var3069 & 8 != 0) {
                                                                    if (var3014 < 0 || var3014 >= var3058.wid || var3020 + 1 < 0 || var3020 + 1 >= var3058.hei || var3058.collisions[var3014 + (var3020 + 1) * var3058.wid] & 1 != 0) {
                                                                        var86 = var3014 >= 0 && var3014 < var3058.wid && var3020 - 1 >= 0 && var3020 - 1 < var3058.hei && var3058.collisions[var3014 + (var3020 - 1) * var3058.wid] & 512 != 0;
                                                                    } else {
                                                                        var86 = true;
                                                                    }
                                                                } else {
                                                                    var86 = false;
                                                                }
                                                            } else {
                                                                var86 = false;
                                                            }
                                                        } else {
                                                            var86 = false;
                                                        }
                                                    } else {
                                                        var86 = true;
                                                    }
                                                } else {
                                                    var86 = true;
                                                }
                                            } else {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var3058 = null;
                                                    } else {
                                                        var3058 = this._level.map;
                                                    }
                                                    if (var3014 >= 0 && var3014 < var3058.wid && var3020 >= 0 && var3020 < var3058.hei) {
                                                        var3064 = var3058.collisions;
                                                        var3065 = var3058.wid;
                                                        var3067 = var3014 + var3020 * var3065;
                                                        var3069 = var3064[var3067];
                                                        if (var3069 & 8 != 0) {
                                                            if (var3014 < 0 || var3014 >= var3058.wid || var3020 + 1 < 0 || var3020 + 1 >= var3058.hei || var3058.collisions[var3014 + (var3020 + 1) * var3058.wid] & 1 != 0) {
                                                                var86 = var3014 >= 0 && var3014 < var3058.wid && var3020 - 1 >= 0 && var3020 - 1 < var3058.hei && var3058.collisions[var3014 + (var3020 - 1) * var3058.wid] & 512 != 0;
                                                            } else {
                                                                var86 = true;
                                                            }
                                                        } else {
                                                            var86 = false;
                                                        }
                                                    } else {
                                                        var86 = false;
                                                    }
                                                } else {
                                                    var86 = false;
                                                }
                                            }
                                            if (!var86) {
                                                if (this._level == null) {
                                                    var3114 = null;
                                                } else {
                                                    var3114 = this._level.map;
                                                }
                                                var3116 = cast(null, Int);
                                                wid37 = var3114.wid;
                                                var3119 = var3014 + var3020 * var3114.wid;
                                                if (var3119 >= var3114.fastSpots.length) {
                                                    var87 = false;
                                                } else {
                                                    fastSpots12 = cast var3114.fastSpots;
                                                    var3124 = var3114.fastSpots[var3119];
                                                    if (var3124 != null) {
                                                        if (var3116 > 31) {
                                                            var3128 = var3124.high;
                                                        } else {
                                                            var3128 = var3124.low;
                                                        }
                                                        var87 = var3128 & 1 << var3116 != 0;
                                                    } else {
                                                        var87 = false;
                                                    }
                                                }
                                            } else {
                                                var87 = true;
                                            }
                                            if (!var87) {
                                                var3016 = false;
                                                break;
                                            }
                                            var3134 = var3013 - var3009;
                                            var3013 = var3134;
                                            if (var3134 < 0) {
                                                var3014 += var3015;
                                                var3013 += var3004;
                                            }
                                        }
                                    } else {
                                        var3140 = var2762 + 1;
                                        for (var3141 in var2760...var3140) {
                                            if (this._level == null) {
                                                var3143 = null;
                                            } else {
                                                var3143 = this._level.map;
                                            }
                                            if (var3141 >= 0 && var3141 < var3143.wid && var3014 >= 0 && var3014 < var3143.hei) {
                                                if (var3141 >= 0 && var3141 < var3143.wid && var3014 >= 0 && var3014 < var3143.hei) {
                                                    wid38 = var3143.wid;
                                                    var3165 = var3143.collisions[var3141 + var3014 * var3143.wid] & 1 != 0;
                                                } else {
                                                    var3165 = true;
                                                }
                                                if (var3165) {
                                                    wid39 = var3143.wid;
                                                    if (var3143.collisions[var3141 + var3014 * var3143.wid] & 4 == 0) {
                                                        if (false) {
                                                            if (this._level == null) {
                                                                var3179 = null;
                                                            } else {
                                                                var3179 = this._level.map;
                                                            }
                                                            if (var3141 >= 0 && var3141 < var3179.wid && var3014 >= 0 && var3014 < var3179.hei) {
                                                                var3185 = var3179.collisions;
                                                                var3186 = var3179.wid;
                                                                var3188 = var3141 + var3014 * var3186;
                                                                var3190 = var3185[var3188];
                                                                if (var3190 & 8 != 0) {
                                                                    if (var3141 < 0 || var3141 >= var3179.wid || var3014 + 1 < 0 || var3014 + 1 >= var3179.hei || var3179.collisions[var3141 + (var3014 + 1) * var3179.wid] & 1 != 0) {
                                                                        var3234 = var3141 >= 0 && var3141 < var3179.wid && var3014 - 1 >= 0 && var3014 - 1 < var3179.hei && var3179.collisions[var3141 + (var3014 - 1) * var3179.wid] & 512 != 0;
                                                                    } else {
                                                                        var3234 = true;
                                                                    }
                                                                } else {
                                                                    var3234 = false;
                                                                }
                                                            } else {
                                                                var3234 = false;
                                                            }
                                                        } else {
                                                            var3234 = false;
                                                        }
                                                    } else {
                                                        var3234 = true;
                                                    }
                                                } else {
                                                    var3234 = true;
                                                }
                                            } else {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var3179 = null;
                                                    } else {
                                                        var3179 = this._level.map;
                                                    }
                                                    if (var3141 >= 0 && var3141 < var3179.wid && var3014 >= 0 && var3014 < var3179.hei) {
                                                        var3185 = var3179.collisions;
                                                        var3186 = var3179.wid;
                                                        var3188 = var3141 + var3014 * var3186;
                                                        var3190 = var3185[var3188];
                                                        if (var3190 & 8 != 0) {
                                                            if (var3141 < 0 || var3141 >= var3179.wid || var3014 + 1 < 0 || var3014 + 1 >= var3179.hei || var3179.collisions[var3141 + (var3014 + 1) * var3179.wid] & 1 != 0) {
                                                                var3234 = var3141 >= 0 && var3141 < var3179.wid && var3014 - 1 >= 0 && var3014 - 1 < var3179.hei && var3179.collisions[var3141 + (var3014 - 1) * var3179.wid] & 512 != 0;
                                                            } else {
                                                                var3234 = true;
                                                            }
                                                        } else {
                                                            var3234 = false;
                                                        }
                                                    } else {
                                                        var3234 = false;
                                                    }
                                                } else {
                                                    var3234 = false;
                                                }
                                            }
                                            if (!var3234) {
                                                if (this._level == null) {
                                                    var3236 = null;
                                                } else {
                                                    var3236 = this._level.map;
                                                }
                                                var3238 = cast(null, Int);
                                                wid40 = var3236.wid;
                                                var3241 = var3141 + var3014 * var3236.wid;
                                                if (var3241 >= var3236.fastSpots.length) {
                                                    var3244 = false;
                                                } else {
                                                    fastSpots13 = cast var3236.fastSpots;
                                                    var3247 = var3236.fastSpots[var3241];
                                                    if (var3247 != null) {
                                                        if (var3238 > 31) {
                                                            var3251 = var3247.high;
                                                        } else {
                                                            var3251 = var3247.low;
                                                        }
                                                        var3244 = var3251 & 1 << var3238 != 0;
                                                    } else {
                                                        var3244 = false;
                                                    }
                                                }
                                            } else {
                                                var3244 = true;
                                            }
                                            if (!var3244) {
                                                var3016 = false;
                                                break;
                                            }
                                            var3257 = var3013 - var3009;
                                            var3013 = var3257;
                                            if (var3257 < 0) {
                                                var3014 += var3015;
                                                var3013 += var3004;
                                            }
                                        }
                                    }
                                    var2715 = var3016;
                                }
                            } else {
                                var3261 = var2724;
                                var3262 = var2737;
                                var3263 = var2746;
                                var3264 = var2759;
                                if (false) {
                                    var3265 = this.isPositionEmptyWithoutOneWay;
                                } else {
                                    var3265 = this.isPositionEmpty;
                                }
                                if (var3265(var2724, var2737) && var3265(var2746, var2759)) {
                                    var3269 = var2759 - var2737;
                                    var3270 = var2746 - var2724;
                                    var3272 = (var3269 < 0 ? -var3269 : var3269);
                                    var3274 = (var3270 < 0 ? -var3270 : var3270);
                                    var3275 = var3272 > var3274;
                                    if (var3272 > var3274) {
                                        var3261 = var2737;
                                        var3262 = var2724;
                                        var3263 = var2759;
                                        var3264 = var2746;
                                    }
                                    if (var3263 < var3261) {
                                        var3276 = var3261;
                                        var3261 = var3263;
                                        var3263 = var3276;
                                        var3277 = var3262;
                                        var3262 = var3264;
                                        var3264 = var3277;
                                    }
                                    var3278 = var3263 - var3261;
                                    var3279 = var3264 - var3262;
                                    var3283 = Math.floor((var3264 - var3262 < 0 ? -var3279 : var3279));
                                    var3287 = Math.floor(var3278 / 2.0);
                                    var3288 = var3262;
                                    var3289 = (var3262 < var3264 ? 1 : -1);
                                    var3290 = true;
                                    if (var3275) {
                                        var3293 = var3263 + 1;
                                        for (var3294 in var3261...var3293) {
                                            var3295 = var3265(var3288, var3294);
                                            if (!var3295) {
                                                var3290 = false;
                                                break;
                                            }
                                            var3297 = var3287 - var3283;
                                            var3287 = var3297;
                                            if (var3297 < 0) {
                                                var3288 += var3289;
                                                var3287 += var3278;
                                            }
                                        }
                                    } else {
                                        var3303 = var3263 + 1;
                                        for (var3304 in var3261...var3303) {
                                            var3305 = var3265(var3304, var3288);
                                            if (!var3305) {
                                                var3290 = false;
                                                break;
                                            }
                                            var3307 = var3287 - var3283;
                                            var3287 = var3307;
                                            if (var3307 < 0) {
                                                var3288 += var3289;
                                                var3287 += var3278;
                                            }
                                        }
                                    }
                                    var2715 = var3290;
                                } else {
                                    var2715 = false;
                                }
                            }
                        }
                        var3312 = !var2715;
                    } else {
                        var3312 = false;
                    }
                    if (var3312) {
                        is5 = Std.is(o1, en.inter.Door);
                        if (!is5 && !Std.is(o1, en.active.EtheralDoorSocle)) {
                            var3341 = false;
                        } else {
                            if (this._level == null) {
                                var3321 = null;
                            } else {
                                var3321 = this._level.map;
                            }
                            o1Cx41 = o1.cx;
                            o1Cy41 = o1.cy;
                            if (o1Cx41 >= 0 && o1Cx41 < var3321.wid && o1Cy41 >= 0 && o1Cy41 < var3321.hei) {
                                wid41 = var3321.wid;
                                var3341 = var3321.collisions[o1Cx41 + o1Cy41 * var3321.wid] & 1 != 0;
                            } else {
                                var3341 = true;
                            }
                        }
                        if (var3341) {
                            o1Cx42 = o1.cx;
                            var3344 = o1.cx - 1;
                            o1Cy42 = o1.cy;
                            var3357 = this.sightCheckCase(var3344, o1.cy, false, null) || this.sightCheckCase(o1.cx + 1, o1.cy, false, null);
                        } else {
                            cx36 = this.cx;
                            cx37 = this.cx;
                            xr19 = this.xr;
                            var3366 = Std.int((cx37 + this.xr) * 24.0 / 24.0);
                            cy65 = this.cy;
                            cy66 = this.cy;
                            yr33 = this.yr;
                            var3372 = (cy66 + this.yr) * 24.0;
                            hei19 = this.hei;
                            var3379 = Std.int((var3372 - this.hei * 0.5) / 24.0);
                            o1Cx43 = o1.cx;
                            o1Cx44 = o1.cx;
                            o1Xr18 = o1.xr;
                            var3388 = Std.int((o1Cx44 + o1.xr) * 24.0 / 24.0);
                            o1Cy43 = o1.cy;
                            o1Cy44 = o1.cy;
                            o1Yr18 = o1.yr;
                            var3394 = (o1Cy44 + o1.yr) * 24.0;
                            o1Hei26 = o1.hei;
                            var3401 = Std.int((var3394 - o1.hei * 0.5) / 24.0);
                            if (null != null) {
                                var3402 = var3366;
                                var3403 = var3379;
                                var3404 = var3388;
                                var3405 = var3401;
                                if (this._level == null) {
                                    var3407 = null;
                                } else {
                                    var3407 = this._level.map;
                                }
                                if (var3366 >= 0 && var3366 < var3407.wid && var3379 >= 0 && var3379 < var3407.hei) {
                                    if (var3366 >= 0 && var3366 < var3407.wid && var3379 >= 0 && var3379 < var3407.hei) {
                                        wid42 = var3407.wid;
                                        var3429 = var3407.collisions[var3366 + var3379 * var3407.wid] & 1 != 0;
                                    } else {
                                        var3429 = true;
                                    }
                                    if (var3429) {
                                        wid43 = var3407.wid;
                                        if (var3407.collisions[var3366 + var3379 * var3407.wid] & 4 == 0) {
                                            if (this._level == null) {
                                                var3443 = null;
                                            } else {
                                                var3443 = this._level.map;
                                            }
                                            if (var3366 >= 0 && var3366 < var3443.wid && var3379 >= 0 && var3379 < var3443.hei) {
                                                var3449 = var3443.collisions;
                                                var3450 = var3443.wid;
                                                var3452 = var3366 + var3379 * var3450;
                                                var3454 = var3449[var3452];
                                                if (var3454 & 8 != 0) {
                                                    if (var3366 < 0 || var3366 >= var3443.wid || var3379 + 1 < 0 || var3379 + 1 >= var3443.hei || var3443.collisions[var3366 + (var3379 + 1) * var3443.wid] & 1 != 0) {
                                                        var3498 = var3366 >= 0 && var3366 < var3443.wid && var3379 - 1 >= 0 && var3379 - 1 < var3443.hei && var3443.collisions[var3366 + (var3379 - 1) * var3443.wid] & 512 != 0;
                                                    } else {
                                                        var3498 = true;
                                                    }
                                                } else {
                                                    var3498 = false;
                                                }
                                            } else {
                                                var3498 = false;
                                            }
                                        } else {
                                            var3498 = true;
                                        }
                                    } else {
                                        var3498 = true;
                                    }
                                } else {
                                    if (this._level == null) {
                                        var3443 = null;
                                    } else {
                                        var3443 = this._level.map;
                                    }
                                    if (var3366 >= 0 && var3366 < var3443.wid && var3379 >= 0 && var3379 < var3443.hei) {
                                        var3449 = var3443.collisions;
                                        var3450 = var3443.wid;
                                        var3452 = var3366 + var3379 * var3450;
                                        var3454 = var3449[var3452];
                                        if (var3454 & 8 != 0) {
                                            if (var3366 < 0 || var3366 >= var3443.wid || var3379 + 1 < 0 || var3379 + 1 >= var3443.hei || var3443.collisions[var3366 + (var3379 + 1) * var3443.wid] & 1 != 0) {
                                                var3498 = var3366 >= 0 && var3366 < var3443.wid && var3379 - 1 >= 0 && var3379 - 1 < var3443.hei && var3443.collisions[var3366 + (var3379 - 1) * var3443.wid] & 512 != 0;
                                            } else {
                                                var3498 = true;
                                            }
                                        } else {
                                            var3498 = false;
                                        }
                                    } else {
                                        var3498 = false;
                                    }
                                }
                                if (!var3498) {
                                    if (this._level == null) {
                                        var3500 = null;
                                    } else {
                                        var3500 = this._level.map;
                                    }
                                    var3502 = cast(null, Int);
                                    wid44 = var3500.wid;
                                    var3505 = var3366 + var3379 * var3500.wid;
                                    if (var3505 >= var3500.fastSpots.length) {
                                        var3508 = false;
                                    } else {
                                        fastSpots14 = cast var3500.fastSpots;
                                        var3511 = var3500.fastSpots[var3505];
                                        if (var3511 != null) {
                                            if (var3502 > 31) {
                                                var3515 = var3511.high;
                                            } else {
                                                var3515 = var3511.low;
                                            }
                                            var3508 = var3515 & 1 << var3502 != 0;
                                        } else {
                                            var3508 = false;
                                        }
                                    }
                                } else {
                                    var3508 = true;
                                }
                                if (var3508) {
                                    if (this._level == null) {
                                        var3521 = null;
                                    } else {
                                        var3521 = this._level.map;
                                    }
                                    if (var3388 >= 0 && var3388 < var3521.wid && var3401 >= 0 && var3401 < var3521.hei) {
                                        if (var3388 >= 0 && var3388 < var3521.wid && var3401 >= 0 && var3401 < var3521.hei) {
                                            wid45 = var3521.wid;
                                            var3543 = var3521.collisions[var3388 + var3401 * var3521.wid] & 1 != 0;
                                        } else {
                                            var3543 = true;
                                        }
                                        if (var3543) {
                                            wid46 = var3521.wid;
                                            if (var3521.collisions[var3388 + var3401 * var3521.wid] & 4 == 0) {
                                                if (this._level == null) {
                                                    var3557 = null;
                                                } else {
                                                    var3557 = this._level.map;
                                                }
                                                if (var3388 >= 0 && var3388 < var3557.wid && var3401 >= 0 && var3401 < var3557.hei) {
                                                    var3563 = var3557.collisions;
                                                    var3564 = var3557.wid;
                                                    var3566 = var3388 + var3401 * var3564;
                                                    var3568 = var3563[var3566];
                                                    if (var3568 & 8 != 0) {
                                                        if (var3388 < 0 || var3388 >= var3557.wid || var3401 + 1 < 0 || var3401 + 1 >= var3557.hei || var3557.collisions[var3388 + (var3401 + 1) * var3557.wid] & 1 != 0) {
                                                            var3612 = var3388 >= 0 && var3388 < var3557.wid && var3401 - 1 >= 0 && var3401 - 1 < var3557.hei && var3557.collisions[var3388 + (var3401 - 1) * var3557.wid] & 512 != 0;
                                                        } else {
                                                            var3612 = true;
                                                        }
                                                    } else {
                                                        var3612 = false;
                                                    }
                                                } else {
                                                    var3612 = false;
                                                }
                                            } else {
                                                var3612 = true;
                                            }
                                        } else {
                                            var3612 = true;
                                        }
                                    } else {
                                        if (this._level == null) {
                                            var3557 = null;
                                        } else {
                                            var3557 = this._level.map;
                                        }
                                        if (var3388 >= 0 && var3388 < var3557.wid && var3401 >= 0 && var3401 < var3557.hei) {
                                            var3563 = var3557.collisions;
                                            var3564 = var3557.wid;
                                            var3566 = var3388 + var3401 * var3564;
                                            var3568 = var3563[var3566];
                                            if (var3568 & 8 != 0) {
                                                if (var3388 < 0 || var3388 >= var3557.wid || var3401 + 1 < 0 || var3401 + 1 >= var3557.hei || var3557.collisions[var3388 + (var3401 + 1) * var3557.wid] & 1 != 0) {
                                                    var3612 = var3388 >= 0 && var3388 < var3557.wid && var3401 - 1 >= 0 && var3401 - 1 < var3557.hei && var3557.collisions[var3388 + (var3401 - 1) * var3557.wid] & 512 != 0;
                                                } else {
                                                    var3612 = true;
                                                }
                                            } else {
                                                var3612 = false;
                                            }
                                        } else {
                                            var3612 = false;
                                        }
                                    }
                                    if (!var3612) {
                                        if (this._level == null) {
                                            var3614 = null;
                                        } else {
                                            var3614 = this._level.map;
                                        }
                                        var3616 = cast(null, Int);
                                        wid47 = var3614.wid;
                                        var3619 = var3388 + var3401 * var3614.wid;
                                        if (var3619 >= var3614.fastSpots.length) {
                                            var3622 = false;
                                        } else {
                                            fastSpots15 = cast var3614.fastSpots;
                                            var3625 = var3614.fastSpots[var3619];
                                            if (var3625 != null) {
                                                if (var3616 > 31) {
                                                    var3629 = var3625.high;
                                                } else {
                                                    var3629 = var3625.low;
                                                }
                                                var3622 = var3629 & 1 << var3616 != 0;
                                            } else {
                                                var3622 = false;
                                            }
                                        }
                                    } else {
                                        var3622 = true;
                                    }
                                    var3635 = !var3622;
                                } else {
                                    var3635 = true;
                                }
                                if (var3635) {
                                    var3357 = false;
                                } else {
                                    var3638 = var3401 - var3379;
                                    var3639 = var3388 - var3366;
                                    var3641 = (var3638 < 0 ? -var3638 : var3638);
                                    var3643 = (var3639 < 0 ? -var3639 : var3639);
                                    var3644 = var3641 > var3643;
                                    if (var3641 > var3643) {
                                        var3402 = var3379;
                                        var3403 = var3366;
                                        var3404 = var3401;
                                        var3405 = var3388;
                                    }
                                    if (var3404 < var3402) {
                                        var3645 = var3402;
                                        var3402 = var3404;
                                        var3404 = var3645;
                                        var3646 = var3403;
                                        var3403 = var3405;
                                        var3405 = var3646;
                                    }
                                    var3647 = var3404 - var3402;
                                    var3648 = var3405 - var3403;
                                    var3652 = Math.floor((var3405 - var3403 < 0 ? -var3648 : var3648));
                                    var3656 = Math.floor(var3647 / 2.0);
                                    var3657 = var3403;
                                    var3658 = (var3403 < var3405 ? 1 : -1);
                                    var3659 = true;
                                    if (var3644) {
                                        var3662 = var3404 + 1;
                                        for (var3663 in var3402...var3662) {
                                            if (this._level == null) {
                                                var3665 = null;
                                            } else {
                                                var3665 = this._level.map;
                                            }
                                            if (var3657 >= 0 && var3657 < var3665.wid && var3663 >= 0 && var3663 < var3665.hei) {
                                                if (var3657 >= 0 && var3657 < var3665.wid && var3663 >= 0 && var3663 < var3665.hei) {
                                                    wid48 = var3665.wid;
                                                    var3687 = var3665.collisions[var3657 + var3663 * var3665.wid] & 1 != 0;
                                                } else {
                                                    var3687 = true;
                                                }
                                                if (var3687) {
                                                    wid49 = var3665.wid;
                                                    if (var3665.collisions[var3657 + var3663 * var3665.wid] & 4 == 0) {
                                                        if (this._level == null) {
                                                            var3701 = null;
                                                        } else {
                                                            var3701 = this._level.map;
                                                        }
                                                        if (var3657 >= 0 && var3657 < var3701.wid && var3663 >= 0 && var3663 < var3701.hei) {
                                                            var3707 = var3701.collisions;
                                                            var3708 = var3701.wid;
                                                            var3710 = var3657 + var3663 * var3708;
                                                            var3712 = var3707[var3710];
                                                            if (var3712 & 8 != 0) {
                                                                if (var3657 < 0 || var3657 >= var3701.wid || var3663 + 1 < 0 || var3663 + 1 >= var3701.hei || var3701.collisions[var3657 + (var3663 + 1) * var3701.wid] & 1 != 0) {
                                                                    var3756 = var3657 >= 0 && var3657 < var3701.wid && var3663 - 1 >= 0 && var3663 - 1 < var3701.hei && var3701.collisions[var3657 + (var3663 - 1) * var3701.wid] & 512 != 0;
                                                                } else {
                                                                    var3756 = true;
                                                                }
                                                            } else {
                                                                var3756 = false;
                                                            }
                                                        } else {
                                                            var3756 = false;
                                                        }
                                                    } else {
                                                        var3756 = true;
                                                    }
                                                } else {
                                                    var3756 = true;
                                                }
                                            } else {
                                                if (this._level == null) {
                                                    var3701 = null;
                                                } else {
                                                    var3701 = this._level.map;
                                                }
                                                if (var3657 >= 0 && var3657 < var3701.wid && var3663 >= 0 && var3663 < var3701.hei) {
                                                    var3707 = var3701.collisions;
                                                    var3708 = var3701.wid;
                                                    var3710 = var3657 + var3663 * var3708;
                                                    var3712 = var3707[var3710];
                                                    if (var3712 & 8 != 0) {
                                                        if (var3657 < 0 || var3657 >= var3701.wid || var3663 + 1 < 0 || var3663 + 1 >= var3701.hei || var3701.collisions[var3657 + (var3663 + 1) * var3701.wid] & 1 != 0) {
                                                            var3756 = var3657 >= 0 && var3657 < var3701.wid && var3663 - 1 >= 0 && var3663 - 1 < var3701.hei && var3701.collisions[var3657 + (var3663 - 1) * var3701.wid] & 512 != 0;
                                                        } else {
                                                            var3756 = true;
                                                        }
                                                    } else {
                                                        var3756 = false;
                                                    }
                                                } else {
                                                    var3756 = false;
                                                }
                                            }
                                            if (!var3756) {
                                                if (this._level == null) {
                                                    var3758 = null;
                                                } else {
                                                    var3758 = this._level.map;
                                                }
                                                var3760 = cast(null, Int);
                                                wid50 = var3758.wid;
                                                var3763 = var3657 + var3663 * var3758.wid;
                                                if (var3763 >= var3758.fastSpots.length) {
                                                    var3766 = false;
                                                } else {
                                                    fastSpots16 = cast var3758.fastSpots;
                                                    var3769 = var3758.fastSpots[var3763];
                                                    if (var3769 != null) {
                                                        if (var3760 > 31) {
                                                            var3773 = var3769.high;
                                                        } else {
                                                            var3773 = var3769.low;
                                                        }
                                                        var3766 = var3773 & 1 << var3760 != 0;
                                                    } else {
                                                        var3766 = false;
                                                    }
                                                }
                                            } else {
                                                var3766 = true;
                                            }
                                            if (!var3766) {
                                                var3659 = false;
                                                break;
                                            }
                                            var3779 = var3656 - var3652;
                                            var3656 = var3779;
                                            if (var3779 < 0) {
                                                var3657 += var3658;
                                                var3656 += var3647;
                                            }
                                        }
                                    } else {
                                        var3785 = var3404 + 1;
                                        for (var3786 in var3402...var3785) {
                                            if (this._level == null) {
                                                var3788 = null;
                                            } else {
                                                var3788 = this._level.map;
                                            }
                                            if (var3786 >= 0 && var3786 < var3788.wid && var3657 >= 0 && var3657 < var3788.hei) {
                                                if (var3786 >= 0 && var3786 < var3788.wid && var3657 >= 0 && var3657 < var3788.hei) {
                                                    wid51 = var3788.wid;
                                                    var3810 = var3788.collisions[var3786 + var3657 * var3788.wid] & 1 != 0;
                                                } else {
                                                    var3810 = true;
                                                }
                                                if (var3810) {
                                                    wid52 = var3788.wid;
                                                    if (var3788.collisions[var3786 + var3657 * var3788.wid] & 4 == 0) {
                                                        if (this._level == null) {
                                                            var3824 = null;
                                                        } else {
                                                            var3824 = this._level.map;
                                                        }
                                                        if (var3786 >= 0 && var3786 < var3824.wid && var3657 >= 0 && var3657 < var3824.hei) {
                                                            var3830 = var3824.collisions;
                                                            var3831 = var3824.wid;
                                                            var3833 = var3786 + var3657 * var3831;
                                                            var3835 = var3830[var3833];
                                                            if (var3835 & 8 != 0) {
                                                                if (var3786 < 0 || var3786 >= var3824.wid || var3657 + 1 < 0 || var3657 + 1 >= var3824.hei || var3824.collisions[var3786 + (var3657 + 1) * var3824.wid] & 1 != 0) {
                                                                    var3879 = var3786 >= 0 && var3786 < var3824.wid && var3657 - 1 >= 0 && var3657 - 1 < var3824.hei && var3824.collisions[var3786 + (var3657 - 1) * var3824.wid] & 512 != 0;
                                                                } else {
                                                                    var3879 = true;
                                                                }
                                                            } else {
                                                                var3879 = false;
                                                            }
                                                        } else {
                                                            var3879 = false;
                                                        }
                                                    } else {
                                                        var3879 = true;
                                                    }
                                                } else {
                                                    var3879 = true;
                                                }
                                            } else {
                                                if (this._level == null) {
                                                    var3824 = null;
                                                } else {
                                                    var3824 = this._level.map;
                                                }
                                                if (var3786 >= 0 && var3786 < var3824.wid && var3657 >= 0 && var3657 < var3824.hei) {
                                                    var3830 = var3824.collisions;
                                                    var3831 = var3824.wid;
                                                    var3833 = var3786 + var3657 * var3831;
                                                    var3835 = var3830[var3833];
                                                    if (var3835 & 8 != 0) {
                                                        if (var3786 < 0 || var3786 >= var3824.wid || var3657 + 1 < 0 || var3657 + 1 >= var3824.hei || var3824.collisions[var3786 + (var3657 + 1) * var3824.wid] & 1 != 0) {
                                                            var3879 = var3786 >= 0 && var3786 < var3824.wid && var3657 - 1 >= 0 && var3657 - 1 < var3824.hei && var3824.collisions[var3786 + (var3657 - 1) * var3824.wid] & 512 != 0;
                                                        } else {
                                                            var3879 = true;
                                                        }
                                                    } else {
                                                        var3879 = false;
                                                    }
                                                } else {
                                                    var3879 = false;
                                                }
                                            }
                                            if (!var3879) {
                                                if (this._level == null) {
                                                    var3881 = null;
                                                } else {
                                                    var3881 = this._level.map;
                                                }
                                                var3883 = cast(null, Int);
                                                wid53 = var3881.wid;
                                                var3886 = var3786 + var3657 * var3881.wid;
                                                if (var3886 >= var3881.fastSpots.length) {
                                                    var3889 = false;
                                                } else {
                                                    fastSpots17 = cast var3881.fastSpots;
                                                    var3892 = var3881.fastSpots[var3886];
                                                    if (var3892 != null) {
                                                        if (var3883 > 31) {
                                                            var3896 = var3892.high;
                                                        } else {
                                                            var3896 = var3892.low;
                                                        }
                                                        var3889 = var3896 & 1 << var3883 != 0;
                                                    } else {
                                                        var3889 = false;
                                                    }
                                                }
                                            } else {
                                                var3889 = true;
                                            }
                                            if (!var3889) {
                                                var3659 = false;
                                                break;
                                            }
                                            var3902 = var3656 - var3652;
                                            var3656 = var3902;
                                            if (var3902 < 0) {
                                                var3657 += var3658;
                                                var3656 += var3647;
                                            }
                                        }
                                    }
                                    var3357 = var3659;
                                }
                            } else {
                                var3906 = var3366;
                                var3907 = var3379;
                                var3908 = var3388;
                                var3909 = var3401;
                                isPositionEmptyWithoutOneWay3 = this.isPositionEmptyWithoutOneWay;
                                if (isPositionEmptyWithoutOneWay3(var3366, var3379) && isPositionEmptyWithoutOneWay3(var3388, var3401)) {
                                    var3914 = var3401 - var3379;
                                    var3915 = var3388 - var3366;
                                    var3917 = (var3914 < 0 ? -var3914 : var3914);
                                    var3919 = (var3915 < 0 ? -var3915 : var3915);
                                    var3920 = var3917 > var3919;
                                    if (var3917 > var3919) {
                                        var3906 = var3379;
                                        var3907 = var3366;
                                        var3908 = var3401;
                                        var3909 = var3388;
                                    }
                                    if (var3908 < var3906) {
                                        var3921 = var3906;
                                        var3906 = var3908;
                                        var3908 = var3921;
                                        var3922 = var3907;
                                        var3907 = var3909;
                                        var3909 = var3922;
                                    }
                                    var3923 = var3908 - var3906;
                                    var3924 = var3909 - var3907;
                                    var3928 = Math.floor((var3909 - var3907 < 0 ? -var3924 : var3924));
                                    var3932 = Math.floor(var3923 / 2.0);
                                    var3933 = var3907;
                                    var3934 = (var3907 < var3909 ? 1 : -1);
                                    var3935 = true;
                                    if (var3920) {
                                        var3938 = var3908 + 1;
                                        for (var3939 in var3906...var3938) {
                                            var3940 = isPositionEmptyWithoutOneWay3(var3933, var3939);
                                            if (!var3940) {
                                                var3935 = false;
                                                break;
                                            }
                                            var3942 = var3932 - var3928;
                                            var3932 = var3942;
                                            if (var3942 < 0) {
                                                var3933 += var3934;
                                                var3932 += var3923;
                                            }
                                        }
                                    } else {
                                        var3948 = var3908 + 1;
                                        for (var3949 in var3906...var3948) {
                                            var3950 = isPositionEmptyWithoutOneWay3(var3949, var3933);
                                            if (!var3950) {
                                                var3935 = false;
                                                break;
                                            }
                                            var3952 = var3932 - var3928;
                                            var3932 = var3952;
                                            if (var3952 < 0) {
                                                var3933 += var3934;
                                                var3932 += var3923;
                                            }
                                        }
                                    }
                                    var3357 = var3935;
                                } else {
                                    var3357 = false;
                                }
                            }
                        }
                        var3958 = var3357 || this.inCeiling;
                    } else {
                        var3958 = false;
                    }
                    if (var3958 && o1.canBeHitBy(this) && o1.canBeDetected() && o1.get_pf() != null && this.checkSkillNearby("ccBot")) {
                        oldSkill2 = super.getOldSkill("ccBot");
                        oldSkill2.prepare(null);
                        break;
                    }
                }
            }
        }
    }

    public function onPathGenerated(genPath: Array<tool.CPoint>): Void {
        var var19: Float;
        var var25: Float;
        var var30: Float;
        var var34: Float;
        if (this.life <= 0 || this.destroyed) {
            return;
        }
        this.path = genPath;
        if (this.path.length == 0) {
            if (this.aTarget != null) {
                var19 = this.cx + this.xr;
                var25 = this.cy + this.yr - this.hei * 0.020833333333333332;
                var30 = this.aTarget.cx + 0.5;
                var34 = this.aTarget.cy + 0.5;
                if ((var19 - var30) * (var19 - var30) + (var25 - var34) * (var25 - var34) >= 3.0) {
                    this.aTarget = null;
                }
            } else {
                super.setDirDelayed((this.dx > 0.0 ? -1 : 1));
                this.targetPoint = null;
            }
            this.moveTo = null;
        }
    }

    public function checkSkillNearby(id: String): Bool {
        var var15: Float;
        var var35: Float;
        var var48: Float;
        var var22: Bool;
        var t: Float;
        var oldSkill: OldSkill;
        var result: Bool = true;
        for (e in this._team.asMobs) {
            if (e != this && e.type == this.type && e.life > 0) {
                if (e == null) {
                    var15 = 99999.0;
                } else {
                    var35 = this.cx + this.xr - (e.cx + e.xr);
                    var48 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                    var15 = var35 * var35 + var48 * var48;
                }
                var22 = var15 <= 25.0;
            } else {
                var22 = false;
            }
            if (var22) {
                for (a in (cast e.oldSkills : Array<OldSkill>)) {
                    if (a.id == id && a.chargeF > 0.0) {
                        t = (a.chargeMaxF + a.coolDownMaxF) * 0.6;
                        oldSkill = super.getOldSkill(id);
                        oldSkill.coolDownF = t;
                        oldSkill.onSetCooldown(t);
                        result = false;
                    }
                }
            }
        }
        return result;
    }

    public function randomPointInTheRoom(): tool.CPoint {
        var var2: Room;
        var var4: LevelMap;
        var var19: Room;
        var var21: LevelMap;
        var var27: Room;
        var var29: LevelMap;
        var var40: Room;
        var var42: LevelMap;
        var var48: Room;
        var var50: LevelMap;
        if (this._level == null) {
            var2 = null;
        } else {
            if (this._level == null) {
                var4 = null;
            } else {
                var4 = this._level.map;
            }
            var2 = var4.getRoomAt(this.cx, this.cy);
        }
        if (var2 == null) {
            return null;
        }
        if (this._level == null) {
            var19 = null;
        } else {
            if (this._level == null) {
                var21 = null;
            } else {
                var21 = this._level.map;
            }
            var19 = var21.getRoomAt(this.cx, this.cy);
        }
        var x2: Int = var19.x;
        if (this._level == null) {
            var27 = null;
        } else {
            if (this._level == null) {
                var29 = null;
            } else {
                var29 = this._level.map;
            }
            var27 = var29.getRoomAt(this.cx, this.cy);
        }
        var cx: Int = x2 + 1 + Std.random(var27.wid - 1 - 1 + 1);
        if (this._level == null) {
            var40 = null;
        } else {
            if (this._level == null) {
                var42 = null;
            } else {
                var42 = this._level.map;
            }
            var40 = var42.getRoomAt(this.cx, this.cy);
        }
        var y2: Int = var40.y;
        if (this._level == null) {
            var48 = null;
        } else {
            if (this._level == null) {
                var50 = null;
            } else {
                var50 = this._level.map;
            }
            var48 = var50.getRoomAt(this.cx, this.cy);
        }
        var cy: Int = y2 + 1 + Std.random(var48.hei - 1 - 1 + 1);
        if (!this.forbiddenPosition(cx, cy)) {
            return new tool.CPoint(cx, cy);
        }
        return null;
    }

    public function forbiddenPosition(x: Int, y: Int): Bool {
        var var18: Int;
        var var10: LevelMap;
        var var17: Int = x + 2;
        for (cx in x - 1...var17) {
            var18 = y + 2;
            for (cy in y - 1...var18) {
                if (this._level == null) {
                    var10 = null;
                } else {
                    var10 = this._level.map;
                }
                if (cx < 0 || cx >= var10.wid || cy < 0 || cy >= var10.hei || var10.collisions[cx + cy * var10.wid] & 1 != 0) {
                    return true;
                }
            }
        }
        return false;
    }

    public override function lookAtDelayed(e: Entity): Bool {
        return false;
    }

    public override function fixedUpdate(): Void {
        var a: Float;
        super.fixedUpdate();
        if (this.path.length > 0) {
            this.moveTo = this.path.pop();
        }
        if (!super.aiLocked() && this.moveTo != null) {
            if (this.affects[8].length <= 0 && !super.moveBlocked()) {
                a = Math.atan2((this.moveTo.cy + 0.5) * 24.0 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (this.moveTo.cx + 0.5) * 24.0 - (this.cx + this.xr) * 24.0);
                this.dx += Math.cos(a) / 4.0 * this.getMoveSpeedMul();
                this.dy += Math.sin(a) / 4.0 * this.getMoveSpeedMul();
            }
        }
        this.dx *= 0.4;
        this.dy *= 0.4;
        if (this.dx > 0.0) {
            if (this.onDirChange != null && this.dir != 1) {
                this.onDirChange(1);
            }
            this.dir = 1;
        } else {
            if (this.dx < 0.0) {
                if (this.onDirChange != null && this.dir != -1) {
                    this.onDirChange(-1);
                }
                this.dir = -1;
            }
        }
    }

    public override function postUpdate(): Void {
        this.t += super.get_tmod();
        super.postUpdate();
        this.updatePaws();
    }

    public override function spriteUpdate(): Void {
        super.spriteUpdate();
        this.updateEye();
        this.updateGlow();
    }

    public function updatePaws(): Void {
        var runFactor: Null<Float>;
        var tentacle: en.mob.AnimatedPaw;
        var pt: tool.FPoint;
        var tentacleCd: tool.Cooldown;
        var var148: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        if (super.canMovePaws()) {
            if (this.aTarget != null) {
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                runFactor = this._infos.props.runFactor;
            } else {
                runFactor = cast 1;
            }
            var offset: tool.FPoint = new tool.FPoint((this.cx + this.xr) * 24.0 + 168.0 * (this.dx + this.bdx), (this.cy + this.yr) * 24.0 - this.hei * 0.5 + 168.0 * (this.dy + this.bdy));
            var tentacleCount2: Int = this.tentacleCount;
            for (i in 0...tentacleCount2) {
                tentacle = this.tentacles[i];
                pt = tentacle.anchoredPoint;
                if (!tentacle.cd.fastCheck.exists(945815552) && !tentacle.cd.fastCheck.exists(148897792) || (pt.x - (this.cx + this.xr) * 24.0) * (pt.x - (this.cx + this.xr) * 24.0) + (pt.y - ((this.cy + this.yr) * 24.0 - this.hei * 0.5)) * (pt.y - ((this.cy + this.yr) * 24.0 - this.hei * 0.5)) > 28224.0) {
                    tentacle.moveTo = super.chooseAnchoredPoint(5, null, offset);
                    if (tentacle.moveTo.y < (this.cy + this.yr) * 24.0 - this.hei * 0.5) {
                        tentacle.setMode(en.mob.PawMode.Ceiling);
                    } else {
                        tentacle.setMode(en.mob.PawMode.Ground);
                    }
                    tentacle.moveFrom = tentacle.anchoredPoint;
                    tentacle.state = en.mob.PawState.Moving;
                    tentacleCd = tentacle.cd;
                    var148 = Math.ffloor(tentacle.moveCD / cast(runFactor, Float) * tentacle.cd.baseFps * 1000.0) / 1000.0;
                    get2 = tentacleCd.fastCheck.get(945815552);
                    if (get2 == null || var148 >= get2.frames || !false) {
                        if (var148 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                tentacleCd.cdList.remove(get2);
                                get2.frames = 0.0;
                                tentacleCd.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var148;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(945815552, var148);
                                tentacleCd.fastCheck.set(945815552, cdInst);
                                tentacleCd.cdList.push(cdInst);
                            }
                        }
                    }
                    this._level.lAudio.playEventAt(this.moveSounds[Std.random(this.moveSounds.length)], pt.x, pt.y, 0.33, null, null);
                }
            }
        }
        var tentacleCount3: Int = this.tentacleCount;
        for (i in 0...tentacleCount3) {
            if (this.tentacles[i] != null) {
                this.tentacles[i].update(this.getMoveSpeedMul());
            }
        }
    }

    public function updateEye(): Void {
        if (this.eye.visible) {
            if (this.affects[8].length > 0 && super.getHighestAffectDurationS(8) > 0.15) {
                this.eye.set_visible(false);
            } else {
                if (!this.eye.visible) {
                    if (this.affects[8].length <= 0) {
                        this.eye.set_visible(true);
                    }
                }
            }
        } else {
            if (!this.eye.visible) {
                if (this.affects[8].length <= 0) {
                    this.eye.set_visible(true);
                }
            }
        }
        var eye2: HSprite = this.eye;
        var eyePosX: Float = this.get_eyePosX();
        eye2.posChanged = true;
        eye2.x = eyePosX;
        var eye3: HSprite = this.eye;
        var eyePosY: Float = this.get_eyePosY();
        eye3.posChanged = true;
        eye3.y = eyePosY;
    }

    public function updateGlow(): Void {
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>;
        var var135: en.mob.AnimatedPaw;
        var propsColor3: Null<Int>;
        var var155: Int;
        var props2: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; };
        var color22: Null<Int>;
        var var27: en.mob.AnimatedPaw;
        var glowInnerColor4: Null<Int>;
        if (this.aTarget == null && !this.black) {
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var propsColor: Int = cast(this._infos.props.color, Int);
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var var100: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
            var100[0] = cast { inner: propsColor, outer: this._infos.props.color2 };
            colorsData = cast hl.types.ArrayObj.alloc(var100);
            this.eyeGlowShader.setGlowDatas(colorsData);
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var propsColor2: Null<Int> = this._infos.props.color;
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            super.setGlowColor(cast(propsColor2, Int), this._infos.props.color2, null, null);
            var tentacleCount3: Int = this.tentacleCount;
            for (i in 0...tentacleCount3) {
                var135 = this.tentacles[i];
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                propsColor3 = this._infos.props.color;
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                var155 = cast(propsColor3, Int);
                props2 = this._infos.props;
                color22 = props2.color2;
                var135.setGlowColor(var155, cast(props2.color2, Int));
            }
        } else {
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var glowInnerColor2: Int = cast(this._infos.glowInnerColor, Int);
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var var13: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
            var13[0] = cast { inner: glowInnerColor2, outer: this._infos.glowOuterColor };
            colorsData = cast hl.types.ArrayObj.alloc(var13);
            this.eyeGlowShader.setGlowDatas(colorsData);
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var glowInnerColor3: Null<Int> = this._infos.glowInnerColor;
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            super.setGlowColor(cast(glowInnerColor3, Int), this._infos.glowOuterColor, null, null);
            var tentacleCount2: Int = this.tentacleCount;
            for (i in 0...tentacleCount2) {
                var27 = this.tentacles[i];
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                glowInnerColor4 = this._infos.glowInnerColor;
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                var27.setGlowColor(cast(glowInnerColor4, Int), cast(this._infos.glowOuterColor, Int));
            }
        }
    }

    public override function disposeGfx(): Void {
        super.disposeGfx();
    }

    public override function sightCheckCase(tx: Int, ty: Int, ignoreOneWay: Bool = false, ignoreSpotType: Null<Int>): Bool {
        var var14: LevelMap;
        var var18: LevelMap;
        var var25: Bool;
        var var140: LevelMap;
        var var142: Int;
        var var145: Int;
        var var28: Bool;
        var var29: SpotFlags;
        var var150: Int;
        var var156: LevelMap;
        var var23: LevelMap;
        var var32: Bool;
        var var247: LevelMap;
        var var249: Int;
        var var252: Int;
        var var33: Bool;
        var var257: SpotFlags;
        var var261: Int;
        var var266: Bool;
        var var290: LevelMap;
        var var323: LevelMap;
        var var46: Bool;
        var var377: LevelMap;
        var var379: Int;
        var var382: Int;
        var var48: Bool;
        var var387: SpotFlags;
        var var391: Int;
        var var397: Int;
        var var406: LevelMap;
        var var442: LevelMap;
        var var497: Bool;
        var var499: LevelMap;
        var var501: Int;
        var var504: Int;
        var var507: Bool;
        var var510: SpotFlags;
        var var514: Int;
        var var520: Int;
        var var7: Int = this.cx;
        var var57: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
        var var12: Int = tx;
        var var13: Int = ty;
        if (this._level == null) {
            var14 = null;
        } else {
            var14 = this._level.map;
        }
        if (var7 >= 0 && var7 < var14.wid && var57 >= 0 && var57 < var14.hei) {
            if (var7 < 0 || var7 >= var14.wid || var57 < 0 || var57 >= var14.hei || var14.collisions[var7 + var57 * var14.wid] & 1 != 0 && var14.collisions[var7 + var57 * var14.wid] & 4 == 0) {
                if (ignoreOneWay) {
                    if (this._level == null) {
                        var18 = null;
                    } else {
                        var18 = this._level.map;
                    }
                    if (var7 >= 0 && var7 < var18.wid && var57 >= 0 && var57 < var18.hei) {
                        if (var18.collisions[var7 + var57 * var18.wid] & 8 != 0) {
                            if (var7 < 0 || var7 >= var18.wid || var57 + 1 < 0 || var57 + 1 >= var18.hei || var18.collisions[var7 + (var57 + 1) * var18.wid] & 1 != 0) {
                                var25 = var7 >= 0 && var7 < var18.wid && var57 - 1 >= 0 && var57 - 1 < var18.hei && var18.collisions[var7 + (var57 - 1) * var18.wid] & 512 != 0;
                            } else {
                                var25 = true;
                            }
                        } else {
                            var25 = false;
                        }
                    } else {
                        var25 = false;
                    }
                } else {
                    var25 = false;
                }
            } else {
                var25 = true;
            }
        } else {
            if (ignoreOneWay) {
                if (this._level == null) {
                    var18 = null;
                } else {
                    var18 = this._level.map;
                }
                if (var7 >= 0 && var7 < var18.wid && var57 >= 0 && var57 < var18.hei) {
                    if (var18.collisions[var7 + var57 * var18.wid] & 8 != 0) {
                        if (var7 < 0 || var7 >= var18.wid || var57 + 1 < 0 || var57 + 1 >= var18.hei || var18.collisions[var7 + (var57 + 1) * var18.wid] & 1 != 0) {
                            var25 = var7 >= 0 && var7 < var18.wid && var57 - 1 >= 0 && var57 - 1 < var18.hei && var18.collisions[var7 + (var57 - 1) * var18.wid] & 512 != 0;
                        } else {
                            var25 = true;
                        }
                    } else {
                        var25 = false;
                    }
                } else {
                    var25 = false;
                }
            } else {
                var25 = false;
            }
        }
        if (!var25) {
            if (ignoreSpotType != null) {
                if (this._level == null) {
                    var140 = null;
                } else {
                    var140 = this._level.map;
                }
                var142 = cast(ignoreSpotType, Int);
                var145 = var7 + var57 * var140.wid;
                if (var145 >= var140.fastSpots.length) {
                    var28 = false;
                } else {
                    var29 = var140.fastSpots[var145];
                    if (var29 != null) {
                        if (var142 > 31) {
                            var150 = var29.high;
                        } else {
                            var150 = var29.low;
                        }
                        var28 = var150 & 1 << var142 != 0;
                    } else {
                        var28 = false;
                    }
                }
            } else {
                var28 = false;
            }
        } else {
            var28 = true;
        }
        if (var28) {
            if (this._level == null) {
                var156 = null;
            } else {
                var156 = this._level.map;
            }
            if (tx >= 0 && tx < var156.wid && ty >= 0 && ty < var156.hei) {
                if (tx < 0 || tx >= var156.wid || ty < 0 || ty >= var156.hei || var156.collisions[tx + ty * var156.wid] & 1 != 0 && var156.collisions[tx + ty * var156.wid] & 4 == 0) {
                    if (ignoreOneWay) {
                        if (this._level == null) {
                            var23 = null;
                        } else {
                            var23 = this._level.map;
                        }
                        if (tx >= 0 && tx < var23.wid && ty >= 0 && ty < var23.hei) {
                            if (var23.collisions[tx + ty * var23.wid] & 8 != 0) {
                                if (tx < 0 || tx >= var23.wid || ty + 1 < 0 || ty + 1 >= var23.hei || var23.collisions[tx + (ty + 1) * var23.wid] & 1 != 0) {
                                    var32 = tx >= 0 && tx < var23.wid && ty - 1 >= 0 && ty - 1 < var23.hei && var23.collisions[tx + (ty - 1) * var23.wid] & 512 != 0;
                                } else {
                                    var32 = true;
                                }
                            } else {
                                var32 = false;
                            }
                        } else {
                            var32 = false;
                        }
                    } else {
                        var32 = false;
                    }
                } else {
                    var32 = true;
                }
            } else {
                if (ignoreOneWay) {
                    if (this._level == null) {
                        var23 = null;
                    } else {
                        var23 = this._level.map;
                    }
                    if (tx >= 0 && tx < var23.wid && ty >= 0 && ty < var23.hei) {
                        if (var23.collisions[tx + ty * var23.wid] & 8 != 0) {
                            if (tx < 0 || tx >= var23.wid || ty + 1 < 0 || ty + 1 >= var23.hei || var23.collisions[tx + (ty + 1) * var23.wid] & 1 != 0) {
                                var32 = tx >= 0 && tx < var23.wid && ty - 1 >= 0 && ty - 1 < var23.hei && var23.collisions[tx + (ty - 1) * var23.wid] & 512 != 0;
                            } else {
                                var32 = true;
                            }
                        } else {
                            var32 = false;
                        }
                    } else {
                        var32 = false;
                    }
                } else {
                    var32 = false;
                }
            }
            if (!var32) {
                if (ignoreSpotType != null) {
                    if (this._level == null) {
                        var247 = null;
                    } else {
                        var247 = this._level.map;
                    }
                    var249 = cast(ignoreSpotType, Int);
                    var252 = tx + ty * var247.wid;
                    if (var252 >= var247.fastSpots.length) {
                        var33 = false;
                    } else {
                        var257 = var247.fastSpots[var252];
                        if (var257 != null) {
                            if (var249 > 31) {
                                var261 = var257.high;
                            } else {
                                var261 = var257.low;
                            }
                            var33 = var261 & 1 << var249 != 0;
                        } else {
                            var33 = false;
                        }
                    }
                } else {
                    var33 = false;
                }
            } else {
                var33 = true;
            }
            var266 = !var33;
        } else {
            var266 = true;
        }
        if (var266) {
            return false;
        }
        var var269: Int = ty - var57;
        var var270: Int = tx - var7;
        var var272: Int = (var269 < 0 ? -var269 : var269);
        var var274: Int = (var270 < 0 ? -var270 : var270);
        var var275: Bool = var272 > var274;
        if (var272 > var274) {
            var var276: Int = var7;
            var7 = var57;
            var57 = var276;
            var12 = ty;
            var13 = tx;
        }
        if (var12 < var7) {
            var var277: Int = var7;
            var7 = var12;
            var12 = var277;
            var var278: Int = var57;
            var57 = var13;
            var13 = var278;
        }
        var var279: Int = var12 - var7;
        var var280: Int = var13 - var57;
        var var282: Int = Math.floor((var13 - var57 < 0 ? -var280 : var280));
        var var286: Int = Math.floor(var279 / 2.0);
        var var37: Int = var57;
        var var38: Int = (var57 < var13 ? 1 : -1);
        var var287: Bool = true;
        if (var275) {
            var var40: Int = var12 + 1;
            for (var288 in var7...var40) {
                if (this._level == null) {
                    var290 = null;
                } else {
                    var290 = this._level.map;
                }
                if (var37 >= 0 && var37 < var290.wid && var288 >= 0 && var288 < var290.hei) {
                    if (var37 < 0 || var37 >= var290.wid || var288 < 0 || var288 >= var290.hei || var290.collisions[var37 + var288 * var290.wid] & 1 != 0 && var290.collisions[var37 + var288 * var290.wid] & 4 == 0) {
                        if (ignoreOneWay) {
                            if (this._level == null) {
                                var323 = null;
                            } else {
                                var323 = this._level.map;
                            }
                            if (var37 >= 0 && var37 < var323.wid && var288 >= 0 && var288 < var323.hei) {
                                if (var323.collisions[var37 + var288 * var323.wid] & 8 != 0) {
                                    if (var37 < 0 || var37 >= var323.wid || var288 + 1 < 0 || var288 + 1 >= var323.hei || var323.collisions[var37 + (var288 + 1) * var323.wid] & 1 != 0) {
                                        var46 = var37 >= 0 && var37 < var323.wid && var288 - 1 >= 0 && var288 - 1 < var323.hei && var323.collisions[var37 + (var288 - 1) * var323.wid] & 512 != 0;
                                    } else {
                                        var46 = true;
                                    }
                                } else {
                                    var46 = false;
                                }
                            } else {
                                var46 = false;
                            }
                        } else {
                            var46 = false;
                        }
                    } else {
                        var46 = true;
                    }
                } else {
                    if (ignoreOneWay) {
                        if (this._level == null) {
                            var323 = null;
                        } else {
                            var323 = this._level.map;
                        }
                        if (var37 >= 0 && var37 < var323.wid && var288 >= 0 && var288 < var323.hei) {
                            if (var323.collisions[var37 + var288 * var323.wid] & 8 != 0) {
                                if (var37 < 0 || var37 >= var323.wid || var288 + 1 < 0 || var288 + 1 >= var323.hei || var323.collisions[var37 + (var288 + 1) * var323.wid] & 1 != 0) {
                                    var46 = var37 >= 0 && var37 < var323.wid && var288 - 1 >= 0 && var288 - 1 < var323.hei && var323.collisions[var37 + (var288 - 1) * var323.wid] & 512 != 0;
                                } else {
                                    var46 = true;
                                }
                            } else {
                                var46 = false;
                            }
                        } else {
                            var46 = false;
                        }
                    } else {
                        var46 = false;
                    }
                }
                if (!var46) {
                    if (ignoreSpotType != null) {
                        if (this._level == null) {
                            var377 = null;
                        } else {
                            var377 = this._level.map;
                        }
                        var379 = cast(ignoreSpotType, Int);
                        var382 = var37 + var288 * var377.wid;
                        if (var382 >= var377.fastSpots.length) {
                            var48 = false;
                        } else {
                            var387 = var377.fastSpots[var382];
                            if (var387 != null) {
                                if (var379 > 31) {
                                    var391 = var387.high;
                                } else {
                                    var391 = var387.low;
                                }
                                var48 = var391 & 1 << var379 != 0;
                            } else {
                                var48 = false;
                            }
                        }
                    } else {
                        var48 = false;
                    }
                } else {
                    var48 = true;
                }
                if (!var48) {
                    var287 = false;
                    break;
                }
                var397 = var286 - var282;
                var286 = var397;
                if (var397 < 0) {
                    var37 += var38;
                    var286 += var279;
                }
            }
        } else {
            var var403: Int = var12 + 1;
            for (var404 in var7...var403) {
                if (this._level == null) {
                    var406 = null;
                } else {
                    var406 = this._level.map;
                }
                if (var404 >= 0 && var404 < var406.wid && var37 >= 0 && var37 < var406.hei) {
                    if (var404 < 0 || var404 >= var406.wid || var37 < 0 || var37 >= var406.hei || var406.collisions[var404 + var37 * var406.wid] & 1 != 0 && var406.collisions[var404 + var37 * var406.wid] & 4 == 0) {
                        if (ignoreOneWay) {
                            if (this._level == null) {
                                var442 = null;
                            } else {
                                var442 = this._level.map;
                            }
                            if (var404 >= 0 && var404 < var442.wid && var37 >= 0 && var37 < var442.hei) {
                                if (var442.collisions[var404 + var37 * var442.wid] & 8 != 0) {
                                    if (var404 < 0 || var404 >= var442.wid || var37 + 1 < 0 || var37 + 1 >= var442.hei || var442.collisions[var404 + (var37 + 1) * var442.wid] & 1 != 0) {
                                        var497 = var404 >= 0 && var404 < var442.wid && var37 - 1 >= 0 && var37 - 1 < var442.hei && var442.collisions[var404 + (var37 - 1) * var442.wid] & 512 != 0;
                                    } else {
                                        var497 = true;
                                    }
                                } else {
                                    var497 = false;
                                }
                            } else {
                                var497 = false;
                            }
                        } else {
                            var497 = false;
                        }
                    } else {
                        var497 = true;
                    }
                } else {
                    if (ignoreOneWay) {
                        if (this._level == null) {
                            var442 = null;
                        } else {
                            var442 = this._level.map;
                        }
                        if (var404 >= 0 && var404 < var442.wid && var37 >= 0 && var37 < var442.hei) {
                            if (var442.collisions[var404 + var37 * var442.wid] & 8 != 0) {
                                if (var404 < 0 || var404 >= var442.wid || var37 + 1 < 0 || var37 + 1 >= var442.hei || var442.collisions[var404 + (var37 + 1) * var442.wid] & 1 != 0) {
                                    var497 = var404 >= 0 && var404 < var442.wid && var37 - 1 >= 0 && var37 - 1 < var442.hei && var442.collisions[var404 + (var37 - 1) * var442.wid] & 512 != 0;
                                } else {
                                    var497 = true;
                                }
                            } else {
                                var497 = false;
                            }
                        } else {
                            var497 = false;
                        }
                    } else {
                        var497 = false;
                    }
                }
                if (!var497) {
                    if (ignoreSpotType != null) {
                        if (this._level == null) {
                            var499 = null;
                        } else {
                            var499 = this._level.map;
                        }
                        var501 = cast(ignoreSpotType, Int);
                        var504 = var404 + var37 * var499.wid;
                        if (var504 >= var499.fastSpots.length) {
                            var507 = false;
                        } else {
                            var510 = var499.fastSpots[var504];
                            if (var510 != null) {
                                if (var501 > 31) {
                                    var514 = var510.high;
                                } else {
                                    var514 = var510.low;
                                }
                                var507 = var514 & 1 << var501 != 0;
                            } else {
                                var507 = false;
                            }
                        }
                    } else {
                        var507 = false;
                    }
                } else {
                    var507 = true;
                }
                if (!var507) {
                    var287 = false;
                    break;
                }
                var520 = var286 - var282;
                var286 = var520;
                if (var520 < 0) {
                    var37 += var38;
                    var286 += var279;
                }
            }
        }
        return var287;
    }

    public override function minimapTracking(): Void {
        if (this.black) {
            return;
        }
        super.minimapTracking();
    }

    public override function tryToPreventDeath(a: tool.atk.AttackData, prevLife: Float): Bool {
        super.tryToPreventDeath(a, prevLife);
        if (a.source != null && Std.is(a.source, en.mob.S_LilStaphy)) {
            Achievements.setAchievement(EAchievement.FEAT_STAPHY_KILL_STAPHY);
        }
        return false;
    }

    public override function dropLoot(): Void {
        var var17: LevelMap;
        var pointX2: Int;
        var pointY2: Int;
        var var20: LevelMap;
        var groundY: Int;
        var var59: LevelMap;
        var var63: Int;
        var var27: Bool;
        var var28: SpotFlags;
        var var70: Int;
        var var26: LevelMap;
        var lastStablePt2: tool.CPoint;
        var potentialPoints: Array<{ var x: Int; var y: Int; }> = Bresenham.getFatLine(this.cx, this.cy, this._level.game.hero.cx, this._level.game.hero.cy, true);
        var debugPoint: ((Int, Int, Int) -> Void) = function(pointX: Int, pointY: Int, c: Int) {
        if (ui.Console.ME.flags.exists("loot")) {
            this._level.fx.debugCircle((pointX + 0.5) * 24.0, (pointY + 0.5) * 24.0, 12.0, c, cast 1, cast 0, cast 5);
        }
    };
        var foundSpot: Bool = false;
        for (point in potentialPoints) {
            if (this._level == null) {
                var17 = null;
            } else {
                var17 = this._level.map;
            }
            pointX2 = point.x;
            pointY2 = point.y;
            if (pointX2 < 0 || pointX2 >= var17.wid || pointY2 < 0 || pointY2 >= var17.hei || var17.collisions[pointX2 + pointY2 * var17.wid] & 1 != 0) {
                continue;
            }
            if (this._level == null) {
                var20 = null;
            } else {
                var20 = this._level.map;
            }
            groundY = var20.getGroundY(point.x, point.y);
            if (this._level == null) {
                var59 = null;
            } else {
                var59 = this._level.map;
            }
            var63 = point.x + groundY * var59.wid;
            if (var63 >= var59.fastSpots.length) {
                var27 = false;
            } else {
                var28 = var59.fastSpots[var63];
                if (var28 != null) {
                    if (31 < 17) {
                        var70 = var28.high;
                    } else {
                        var70 = var28.low;
                    }
                    var27 = var70 & 1 << 17 != 0;
                } else {
                    var27 = false;
                }
            }
            if (var27) {
                continue;
            }
            if (this._level == null) {
                var26 = null;
            } else {
                var26 = this._level.map;
            }
            if (var26.hasMarker("SecretBlackWall", point.x, point.y)) {
                continue;
            }
            foundSpot = true;
            lastStablePt2 = this.lastStablePt;
            lastStablePt2.cx = point.x;
            lastStablePt2.cy = point.y;
            break;
        }
        if (!foundSpot) {
            var lastStablePt3: tool.CPoint = this.lastStablePt;
            lastStablePt3.cx = this._level.game.hero.lastStablePt.cx;
            lastStablePt3.cy = this._level.game.hero.lastStablePt.cy;
        }
        super.dropLoot();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.BoilerRoom.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.BoilerRoom.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var var3: Int = (this.black ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var3;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("black");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.BoilerRoom.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.tentacleCount = 10;
        this.inCeiling = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        __ctx.inPos = inPos2 + 1;
        this.black = input2.get(inPos2) != 0;
    }

    public static function __anon_6276(var0: (Void -> Dynamic)): Float {
        return cast(var0(), Float);
    }

    public static function __anon_6278(var0: ((Dynamic) -> Void), var1: Float): Void {
        var0(var1);
    }

    public static function __anon_27488(inf: __ClosureCtx_12410): Void {
        var areaVertUp2: tool.Area;
        var var31: Float;
        var relativeTo2: Entity;
        var var117: Float;
        var relativeTo3: Entity;
        var var36: Bool;
        var var148: Float;
        var relativeTo4: Entity;
        var relativeTo5: Entity;
        var var38: Bool;
        var var208: Float;
        var relativeTo6: Entity;
        var relativeTo7: Entity;
        var var87: Bool;
        var var270: Float;
        var relativeTo8: Entity;
        var var296: Float;
        var relativeTo9: Entity;
        var var321: Bool;
        var var323: Float;
        var relativeTo10: Entity;
        var relativeTo11: Entity;
        var var376: Bool;
        var var378: Float;
        var relativeTo12: Entity;
        var relativeTo13: Entity;
        var var436: Float;
        var relativeTo14: Entity;
        var var452: Float;
        var relativeTo15: Entity;
        var relativeTo16: Entity;
        var var494: Float;
        var var504: Float;
        var var532: Float;
        var relativeTo17: Entity;
        var var562: Float;
        var relativeTo18: Entity;
        var var590: Bool;
        var var593: Float;
        var relativeTo19: Entity;
        var relativeTo20: Entity;
        var var648: Bool;
        var var651: Float;
        var relativeTo21: Entity;
        var relativeTo22: Entity;
        var var48: (Void -> Float);
        var var50: ((Float) -> Void);
        if ((switch (inf) { case __ClosureCtx_12410.Ctx(__param, _, _, _): __param; }).chargeAnim != null && (switch (inf) { case __ClosureCtx_12410.Ctx(__param, _, _, _): __param; }).chargeAnimSpd != null) {
            var loop2: AnimManager = (switch (inf) { case __ClosureCtx_12410.Ctx(_, _, _, __param): __param; }).spr.get_anim().play((switch (inf) { case __ClosureCtx_12410.Ctx(__param, _, _, _): __param; }).chargeAnim, null, null).loop(null);
            if (!loop2.destroyed && loop2.stack.length > 0) {
                loop2.stack[loop2.stack.length - 1].speed = cast((switch (inf) { case __ClosureCtx_12410.Ctx(__param, _, _, _): __param; }).chargeAnimSpd, Float);
            }
        }
        (switch (inf) { case __ClosureCtx_12410.Ctx(_, __param, _, _): __param; }).playChargeSfx(null, null, false, 0.0, null);
        var var66: Array<Dynamic> = (switch (inf) { case __ClosureCtx_12410.Ctx(_, _, __param, _): __param; });
        var66[0] = false;
        var oneWayToDestroyCandidates2: Array<Dynamic> = (switch (inf) { case __ClosureCtx_12410.Ctx(_, _, _, __param): __param; }).oneWayToDestroyCandidates;
        oneWayToDestroyCandidates2.splice(0, oneWayToDestroyCandidates2.length);
        for (entity in (switch (inf) { case __ClosureCtx_12410.Ctx(_, _, _, __param): __param; })._level.listCurrentQuadElements) {
            areaVertUp2 = (switch (inf) { case __ClosureCtx_12410.Ctx(_, _, _, __param): __param; }).areaVertUp;
            if (entity.life > 0 && !entity.destroyed) {
                if (entity.useRectHitbox) {
                    if (areaVertUp2.isCircle) {
                        if (areaVertUp2.relativeTo == null) {
                            var31 = areaVertUp2.x;
                        } else {
                            relativeTo2 = areaVertUp2.relativeTo;
                            var31 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                        }
                        if (var31 >= (entity.cx + entity.xr) * 24.0 - entity.radius - areaVertUp2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            if (areaVertUp2.relativeTo == null) {
                                var117 = areaVertUp2.x;
                            } else {
                                relativeTo3 = areaVertUp2.relativeTo;
                                var117 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                            }
                            var36 = var117 < (entity.cx + entity.xr) * 24.0 + entity.radius + areaVertUp2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var36 = false;
                        }
                        if (var36) {
                            if (areaVertUp2.relativeTo == null) {
                                var148 = areaVertUp2.y;
                            } else {
                                if (areaVertUp2.relativeTo.affects[0].length > 0) {
                                    relativeTo4 = areaVertUp2.relativeTo;
                                    var148 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - areaVertUp2.relativeTo.hei * 0.5 + areaVertUp2.y;
                                } else {
                                    relativeTo5 = areaVertUp2.relativeTo;
                                    var148 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + areaVertUp2.y;
                                }
                            }
                            var38 = var148 >= (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5 - entity.hei * 0.5 - areaVertUp2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var38 = false;
                        }
                        if (var38) {
                            if (areaVertUp2.relativeTo == null) {
                                var208 = areaVertUp2.y;
                            } else {
                                if (areaVertUp2.relativeTo.affects[0].length > 0) {
                                    relativeTo6 = areaVertUp2.relativeTo;
                                    var208 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - areaVertUp2.relativeTo.hei * 0.5 + areaVertUp2.y;
                                } else {
                                    relativeTo7 = areaVertUp2.relativeTo;
                                    var208 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + areaVertUp2.y;
                                }
                            }
                            var87 = var208 < (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5 + entity.hei * 0.5 + areaVertUp2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var87 = false;
                        }
                    } else {
                        if (areaVertUp2.relativeTo == null) {
                            var270 = areaVertUp2.x;
                        } else {
                            relativeTo8 = areaVertUp2.relativeTo;
                            var270 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                        }
                        if (var270 >= (entity.cx + entity.xr) * 24.0 - entity.radius - areaVertUp2.widPx * 0.5) {
                            if (areaVertUp2.relativeTo == null) {
                                var296 = areaVertUp2.x;
                            } else {
                                relativeTo9 = areaVertUp2.relativeTo;
                                var296 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                            }
                            var321 = var296 < (entity.cx + entity.xr) * 24.0 + entity.radius + areaVertUp2.widPx * 0.5;
                        } else {
                            var321 = false;
                        }
                        if (var321) {
                            if (areaVertUp2.relativeTo == null) {
                                var323 = areaVertUp2.y;
                            } else {
                                if (areaVertUp2.relativeTo.affects[0].length > 0) {
                                    relativeTo10 = areaVertUp2.relativeTo;
                                    var323 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - areaVertUp2.relativeTo.hei * 0.5 + areaVertUp2.y;
                                } else {
                                    relativeTo11 = areaVertUp2.relativeTo;
                                    var323 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + areaVertUp2.y;
                                }
                            }
                            var376 = var323 >= (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5 - entity.hei * 0.5 - areaVertUp2.heiPx * 0.5;
                        } else {
                            var376 = false;
                        }
                        if (var376) {
                            if (areaVertUp2.relativeTo == null) {
                                var378 = areaVertUp2.y;
                            } else {
                                if (areaVertUp2.relativeTo.affects[0].length > 0) {
                                    relativeTo12 = areaVertUp2.relativeTo;
                                    var378 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - areaVertUp2.relativeTo.hei * 0.5 + areaVertUp2.y;
                                } else {
                                    relativeTo13 = areaVertUp2.relativeTo;
                                    var378 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + areaVertUp2.y;
                                }
                            }
                            var87 = var378 < (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5 + entity.hei * 0.5 + areaVertUp2.heiPx * 0.5;
                        } else {
                            var87 = false;
                        }
                    }
                } else {
                    if (areaVertUp2.isCircle) {
                        if (areaVertUp2.relativeTo == null) {
                            var436 = areaVertUp2.x;
                        } else {
                            relativeTo14 = areaVertUp2.relativeTo;
                            var436 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                        }
                        if (areaVertUp2.relativeTo == null) {
                            var452 = areaVertUp2.y;
                        } else {
                            if (areaVertUp2.relativeTo.affects[0].length > 0) {
                                relativeTo15 = areaVertUp2.relativeTo;
                                var452 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - areaVertUp2.relativeTo.hei * 0.5 + areaVertUp2.y;
                            } else {
                                relativeTo16 = areaVertUp2.relativeTo;
                                var452 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + areaVertUp2.y;
                            }
                        }
                        var494 = (entity.cx + entity.xr) * 24.0;
                        var504 = (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5;
                        var87 = (var436 - var494) * (var436 - var494) + (var452 - var504) * (var452 - var504) <= (areaVertUp2.widPx / 24.0 * 24.0 * 0.5 + entity.radius) * (areaVertUp2.widPx / 24.0 * 24.0 * 0.5 + entity.radius);
                    } else {
                        if (areaVertUp2.relativeTo == null) {
                            var532 = areaVertUp2.x;
                        } else {
                            relativeTo17 = areaVertUp2.relativeTo;
                            var532 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                        }
                        if ((entity.cx + entity.xr) * 24.0 >= var532 - areaVertUp2.widPx * 0.5 - entity.radius * 0.75) {
                            if (areaVertUp2.relativeTo == null) {
                                var562 = areaVertUp2.x;
                            } else {
                                relativeTo18 = areaVertUp2.relativeTo;
                                var562 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                            }
                            var590 = (entity.cx + entity.xr) * 24.0 < var562 + areaVertUp2.widPx * 0.5 + entity.radius * 0.75;
                        } else {
                            var590 = false;
                        }
                        if (var590) {
                            if (areaVertUp2.relativeTo == null) {
                                var593 = areaVertUp2.y;
                            } else {
                                if (areaVertUp2.relativeTo.affects[0].length > 0) {
                                    relativeTo19 = areaVertUp2.relativeTo;
                                    var593 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - areaVertUp2.relativeTo.hei * 0.5 + areaVertUp2.y;
                                } else {
                                    relativeTo20 = areaVertUp2.relativeTo;
                                    var593 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + areaVertUp2.y;
                                }
                            }
                            var648 = (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5 >= var593 - areaVertUp2.heiPx * 0.5 - entity.radius * 0.75;
                        } else {
                            var648 = false;
                        }
                        if (var648) {
                            if (areaVertUp2.relativeTo == null) {
                                var651 = areaVertUp2.y;
                            } else {
                                if (areaVertUp2.relativeTo.affects[0].length > 0) {
                                    relativeTo21 = areaVertUp2.relativeTo;
                                    var651 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - areaVertUp2.relativeTo.hei * 0.5 + areaVertUp2.y;
                                } else {
                                    relativeTo22 = areaVertUp2.relativeTo;
                                    var651 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + areaVertUp2.y;
                                }
                            }
                            var87 = (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5 < var651 + areaVertUp2.heiPx * 0.5 + entity.radius * 0.75;
                        } else {
                            var87 = false;
                        }
                    }
                }
            } else {
                var87 = false;
            }
            if (var87 && Std.is(entity, en.inter.BreakableOneWay)) {
                (switch (inf) { case __ClosureCtx_12410.Ctx(_, _, _, __param): __param; }).oneWayToDestroyCandidates.push((cast entity : en.inter.BreakableOneWay));
            }
        }
        (switch (inf) { case __ClosureCtx_12410.Ctx(_, _, _, __param): __param; }).bodyChargePositionY = ((switch (inf) { case __ClosureCtx_12410.Ctx(_, _, _, __param): __param; }).cy + (switch (inf) { case __ClosureCtx_12410.Ctx(_, _, _, __param): __param; }).yr) * 24.0 - (switch (inf) { case __ClosureCtx_12410.Ctx(_, _, _, __param): __param; }).hei * 0.5 + 24.0;
        var cd: Float = (switch (inf) { case __ClosureCtx_12410.Ctx(__param, _, _, _): __param; }).charge * cast((switch (inf) { case __ClosureCtx_12410.Ctx(__param, _, _, _): __param; }).props.delay, Float);
        (switch (inf) { case __ClosureCtx_12410.Ctx(_, _, _, __param): __param; }).animPositionY = ((switch (inf) { case __ClosureCtx_12410.Ctx(_, _, _, __param): __param; }).cy + (switch (inf) { case __ClosureCtx_12410.Ctx(_, _, _, __param): __param; }).yr) * 24.0 - (switch (inf) { case __ClosureCtx_12410.Ctx(_, _, _, __param): __param; }).hei * 0.5;
        var tw2: Tweenie = (switch (inf) { case __ClosureCtx_12410.Ctx(_, _, _, __param): __param; }).tw;
        var var47: (Void -> Dynamic) = () -> (switch (inf) { case __ClosureCtx_12410.Ctx(_, _, _, __param): __param; }).animPositionY;
        if (var47 == null) {
            var48 = null;
        } else {
            var48 = () -> cast(var47(), Float);
        }
        var var49: ((Dynamic) -> Void) = (atk) -> (switch (inf) { case __ClosureCtx_12410.Ctx(_, _, _, __param): __param; }).animPositionY = cast(atk, Float);
        var50 = var49;
        var _tween: Tween = tw2.create_(var48, var50, null, (switch (inf) { case __ClosureCtx_12410.Ctx(_, _, _, __param): __param; }).bodyChargePositionY, TType.TBurnOut, cd * 1000.0);
        (switch (inf) { case __ClosureCtx_12410.Ctx(_, _, _, __param): __param; }).bodyAnimatedY = true;
        (switch (inf) { case __ClosureCtx_12410.Ctx(_, _, _, __param): __param; }).hasCCTarget = false;
    }

    public static function __anon_27491(inf: __ClosureCtx_12410, atk: Float): Void {
        var var47: Float;
        var var49: Array<Dynamic>;
        var var21: LevelMap;
        var var29: (Void -> Float);
        var var31: ((Float) -> Void);
        var loop2: AnimManager;
        var var6: Bool = (switch (inf) { case __ClosureCtx_12410.Ctx(_, _, __param, _): __param; })[0];
        if (!var6) {
            var chargeF2: Float = (switch (inf) { case __ClosureCtx_12410.Ctx(_, __param, _, _): __param; }).chargeF;
            if (chargeF2 > 0.0) {
                var47 = (switch (inf) { case __ClosureCtx_12410.Ctx(_, __param, _, _): __param; }).framesToSec((switch (inf) { case __ClosureCtx_12410.Ctx(_, __param, _, _): __param; }).chargeF);
            } else {
                var47 = 0.0;
            }
            if (var47 <= 0.32) {
                var49 = (switch (inf) { case __ClosureCtx_12410.Ctx(_, _, __param, _): __param; });
                var49[0] = true;
                (switch (inf) { case __ClosureCtx_12410.Ctx(_, _, _, __param): __param; })._level.fx.attackAnnounceFree((switch (inf) { case __ClosureCtx_12410.Ctx(_, _, _, __param): __param; }).get_targetSprPosX(), (switch (inf) { case __ClosureCtx_12410.Ctx(_, _, _, __param): __param; }).get_targetSprPosY() - 10.0, null);
            }
        }
        var propsStayDuration: Float = cast((switch (inf) { case __ClosureCtx_12410.Ctx(__param, _, _, _): __param; }).props.stayDuration, Float);
        if (propsStayDuration < atk && !(switch (inf) { case __ClosureCtx_12410.Ctx(_, _, _, __param): __param; }).hasCCTarget) {
            if ((switch (inf) { case __ClosureCtx_12410.Ctx(_, _, _, __param): __param; })._level == null) {
                var21 = null;
            } else {
                var21 = (switch (inf) { case __ClosureCtx_12410.Ctx(_, _, _, __param): __param; })._level.map;
            }
            var ceilY: Int = var21.getCeilY((switch (inf) { case __ClosureCtx_12410.Ctx(_, _, _, __param): __param; }).cx, (switch (inf) { case __ClosureCtx_12410.Ctx(_, _, _, __param): __param; }).cy, null, null);
            var targetSprPosY: Float = (switch (inf) { case __ClosureCtx_12410.Ctx(_, _, _, __param): __param; }).get_targetSprPosY();
            var var78: en.mob.BoilerRoom = (switch (inf) { case __ClosureCtx_12410.Ctx(_, _, _, __param): __param; });
            var var83: Float = cast((switch (inf) { case __ClosureCtx_12410.Ctx(__param, _, _, _): __param; }).props.height, Float) * 24.0;
            var78.bodyHitPositionY = Math.max((ceilY + 1) * 24, targetSprPosY - var83);
            var cd: Float = (switch (inf) { case __ClosureCtx_12410.Ctx(__param, _, _, _): __param; }).charge - (switch (inf) { case __ClosureCtx_12410.Ctx(__param, _, _, _): __param; }).charge * cast((switch (inf) { case __ClosureCtx_12410.Ctx(__param, _, _, _): __param; }).props.stayDuration, Float);
            var tw2: Tweenie = (switch (inf) { case __ClosureCtx_12410.Ctx(_, _, _, __param): __param; }).tw;
            var var28: (Void -> Dynamic) = () -> (switch (inf) { case __ClosureCtx_12410.Ctx(_, _, _, __param): __param; }).animPositionY;
            if (var28 == null) {
                var29 = null;
            } else {
                var29 = () -> cast(var28(), Float);
            }
            var var30: ((Dynamic) -> Void) = (atk) -> (switch (inf) { case __ClosureCtx_12410.Ctx(_, _, _, __param): __param; }).animPositionY = cast(atk, Float);
            var31 = var30;
            var _tween: Tween = tw2.create_(var29, var31, null, (switch (inf) { case __ClosureCtx_12410.Ctx(_, _, _, __param): __param; }).bodyHitPositionY, TType.TElasticBoth, cd * 1000.0);
            (switch (inf) { case __ClosureCtx_12410.Ctx(_, _, _, __param): __param; }).hasCCTarget = true;
            (switch (inf) { case __ClosureCtx_12410.Ctx(_, _, _, __param): __param; })._level.fx.boilerRoomAttackTail((switch (inf) { case __ClosureCtx_12410.Ctx(_, _, _, __param): __param; }).get_targetSprPosX(), (switch (inf) { case __ClosureCtx_12410.Ctx(_, _, _, __param): __param; }).animPositionY, (switch (inf) { case __ClosureCtx_12410.Ctx(_, _, _, __param): __param; }).get_targetSprPosX(), (switch (inf) { case __ClosureCtx_12410.Ctx(_, _, _, __param): __param; }).bodyHitPositionY, 9109564);
            if ((switch (inf) { case __ClosureCtx_12410.Ctx(__param, _, _, _): __param; }).chargeAnim != null && (switch (inf) { case __ClosureCtx_12410.Ctx(__param, _, _, _): __param; }).chargeAnimSpd != null) {
                loop2 = (switch (inf) { case __ClosureCtx_12410.Ctx(_, _, _, __param): __param; }).spr.get_anim().play((switch (inf) { case __ClosureCtx_12410.Ctx(__param, _, _, _): __param; }).execAnim, null, null).loop(null);
                if (!loop2.destroyed && loop2.stack.length > 0) {
                    loop2.stack[loop2.stack.length - 1].speed = cast((switch (inf) { case __ClosureCtx_12410.Ctx(__param, _, _, _): __param; }).execAnimSpd, Float);
                }
            }
        }
    }

    public static function __anon_27494(atk: __ClosureCtx_12415): Void {
        var var20: (Void -> Float);
        var var22: ((Float) -> Void);
        (switch (atk) { case __ClosureCtx_12415.Ctx(_, __param): __param; }).spr.get_anim().stopWithStateAnims();
        (switch (atk) { case __ClosureCtx_12415.Ctx(_, __param): __param; }).hasCCTarget = false;
        (switch (atk) { case __ClosureCtx_12415.Ctx(__param, _): __param; }).playReleaseSfx(null, null, false, 0.0, null);
        (switch (atk) { case __ClosureCtx_12415.Ctx(_, __param): __param; })._level.viewport.shakeS(0.5, 0.3, 0.3);
        var tw2: Tweenie = (switch (atk) { case __ClosureCtx_12415.Ctx(_, __param): __param; }).tw;
        var var19: (Void -> Dynamic) = () -> (switch (atk) { case __ClosureCtx_12415.Ctx(_, __param): __param; }).animPositionY;
        if (var19 == null) {
            var20 = null;
        } else {
            var20 = () -> cast(var19(), Float);
        }
        var var21: ((Dynamic) -> Void) = (this_) -> (switch (atk) { case __ClosureCtx_12415.Ctx(_, __param): __param; }).animPositionY = cast(this_, Float);
        var22 = var21;
        var _tween: Tween = tw2.create_(var20, var22, null, ((switch (atk) { case __ClosureCtx_12415.Ctx(_, __param): __param; }).cy + (switch (atk) { case __ClosureCtx_12415.Ctx(_, __param): __param; }).yr) * 24.0 - (switch (atk) { case __ClosureCtx_12415.Ctx(_, __param): __param; }).hei * 0.5, TType.TElasticBoth, 300.0);
        var tweenieY: Tween = _tween;
        _tween.onEnd = () -> (switch (atk) { case __ClosureCtx_12415.Ctx(_, __param): __param; }).bodyAnimatedY = false;
    }

    public static function __anon_27498(inf: __ClosureCtx_12419, this_: Float): Void {
        var o: tool.Team.TeamIterator;
        var o1: Entity;
        var var27: Float;
        var relativeTo2: Entity;
        var var104: Float;
        var relativeTo3: Entity;
        var var32: Bool;
        var var135: Float;
        var relativeTo4: Entity;
        var relativeTo5: Entity;
        var var34: Bool;
        var var195: Float;
        var relativeTo6: Entity;
        var relativeTo7: Entity;
        var var74: Bool;
        var var257: Float;
        var relativeTo8: Entity;
        var var283: Float;
        var relativeTo9: Entity;
        var var308: Bool;
        var var310: Float;
        var relativeTo10: Entity;
        var relativeTo11: Entity;
        var var363: Bool;
        var var365: Float;
        var relativeTo12: Entity;
        var relativeTo13: Entity;
        var var423: Float;
        var relativeTo14: Entity;
        var var439: Float;
        var relativeTo15: Entity;
        var relativeTo16: Entity;
        var var481: Float;
        var var491: Float;
        var var519: Float;
        var relativeTo17: Entity;
        var var549: Float;
        var relativeTo18: Entity;
        var var577: Bool;
        var var580: Float;
        var relativeTo19: Entity;
        var relativeTo20: Entity;
        var var635: Bool;
        var var638: Float;
        var relativeTo21: Entity;
        var relativeTo22: Entity;
        var propsBump: Float;
        if ((switch (inf) { case __ClosureCtx_12419.Ctx(__param, _): __param; }).chargeAnim != null && (switch (inf) { case __ClosureCtx_12419.Ctx(__param, _): __param; }).chargeAnimSpd != null) {
            var play2: AnimManager = (switch (inf) { case __ClosureCtx_12419.Ctx(_, __param): __param; }).spr.get_anim().play((switch (inf) { case __ClosureCtx_12419.Ctx(__param, _): __param; }).execAnim, null, null);
            if (!play2.destroyed && play2.stack.length > 0) {
                play2.stack[play2.stack.length - 1].speed = cast((switch (inf) { case __ClosureCtx_12419.Ctx(__param, _): __param; }).execAnimSpd, Float);
            }
        }
        (switch (inf) { case __ClosureCtx_12419.Ctx(_, __param): __param; }).lockAiS((switch (inf) { case __ClosureCtx_12419.Ctx(__param, _): __param; }).lockAiAfter);
        if ((switch (inf) { case __ClosureCtx_12419.Ctx(_, __param): __param; })._team == null) {
            o = null;
        } else {
            var var66: tool.Team = (switch (inf) { case __ClosureCtx_12419.Ctx(_, __param): __param; })._team;
            o = var66.opponentsIterator.reset(var66);
        }
        while (o.hasNext()) {
            o1 = o.next();
            var areaVertUp2: tool.Area = (switch (inf) { case __ClosureCtx_12419.Ctx(_, __param): __param; }).areaVertUp;
            if (o1.life > 0 && !o1.destroyed) {
                if (o1.useRectHitbox) {
                    if (areaVertUp2.isCircle) {
                        if (areaVertUp2.relativeTo == null) {
                            var27 = areaVertUp2.x;
                        } else {
                            relativeTo2 = areaVertUp2.relativeTo;
                            var27 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                        }
                        if (var27 >= (o1.cx + o1.xr) * 24.0 - o1.radius - areaVertUp2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            if (areaVertUp2.relativeTo == null) {
                                var104 = areaVertUp2.x;
                            } else {
                                relativeTo3 = areaVertUp2.relativeTo;
                                var104 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                            }
                            var32 = var104 < (o1.cx + o1.xr) * 24.0 + o1.radius + areaVertUp2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var32 = false;
                        }
                        if (var32) {
                            if (areaVertUp2.relativeTo == null) {
                                var135 = areaVertUp2.y;
                            } else {
                                if (areaVertUp2.relativeTo.affects[0].length > 0) {
                                    relativeTo4 = areaVertUp2.relativeTo;
                                    var135 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - areaVertUp2.relativeTo.hei * 0.5 + areaVertUp2.y;
                                } else {
                                    relativeTo5 = areaVertUp2.relativeTo;
                                    var135 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + areaVertUp2.y;
                                }
                            }
                            var34 = var135 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - areaVertUp2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var34 = false;
                        }
                        if (var34) {
                            if (areaVertUp2.relativeTo == null) {
                                var195 = areaVertUp2.y;
                            } else {
                                if (areaVertUp2.relativeTo.affects[0].length > 0) {
                                    relativeTo6 = areaVertUp2.relativeTo;
                                    var195 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - areaVertUp2.relativeTo.hei * 0.5 + areaVertUp2.y;
                                } else {
                                    relativeTo7 = areaVertUp2.relativeTo;
                                    var195 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + areaVertUp2.y;
                                }
                            }
                            var74 = var195 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + areaVertUp2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var74 = false;
                        }
                    } else {
                        if (areaVertUp2.relativeTo == null) {
                            var257 = areaVertUp2.x;
                        } else {
                            relativeTo8 = areaVertUp2.relativeTo;
                            var257 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                        }
                        if (var257 >= (o1.cx + o1.xr) * 24.0 - o1.radius - areaVertUp2.widPx * 0.5) {
                            if (areaVertUp2.relativeTo == null) {
                                var283 = areaVertUp2.x;
                            } else {
                                relativeTo9 = areaVertUp2.relativeTo;
                                var283 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                            }
                            var308 = var283 < (o1.cx + o1.xr) * 24.0 + o1.radius + areaVertUp2.widPx * 0.5;
                        } else {
                            var308 = false;
                        }
                        if (var308) {
                            if (areaVertUp2.relativeTo == null) {
                                var310 = areaVertUp2.y;
                            } else {
                                if (areaVertUp2.relativeTo.affects[0].length > 0) {
                                    relativeTo10 = areaVertUp2.relativeTo;
                                    var310 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - areaVertUp2.relativeTo.hei * 0.5 + areaVertUp2.y;
                                } else {
                                    relativeTo11 = areaVertUp2.relativeTo;
                                    var310 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + areaVertUp2.y;
                                }
                            }
                            var363 = var310 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - areaVertUp2.heiPx * 0.5;
                        } else {
                            var363 = false;
                        }
                        if (var363) {
                            if (areaVertUp2.relativeTo == null) {
                                var365 = areaVertUp2.y;
                            } else {
                                if (areaVertUp2.relativeTo.affects[0].length > 0) {
                                    relativeTo12 = areaVertUp2.relativeTo;
                                    var365 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - areaVertUp2.relativeTo.hei * 0.5 + areaVertUp2.y;
                                } else {
                                    relativeTo13 = areaVertUp2.relativeTo;
                                    var365 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + areaVertUp2.y;
                                }
                            }
                            var74 = var365 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + areaVertUp2.heiPx * 0.5;
                        } else {
                            var74 = false;
                        }
                    }
                } else {
                    if (areaVertUp2.isCircle) {
                        if (areaVertUp2.relativeTo == null) {
                            var423 = areaVertUp2.x;
                        } else {
                            relativeTo14 = areaVertUp2.relativeTo;
                            var423 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                        }
                        if (areaVertUp2.relativeTo == null) {
                            var439 = areaVertUp2.y;
                        } else {
                            if (areaVertUp2.relativeTo.affects[0].length > 0) {
                                relativeTo15 = areaVertUp2.relativeTo;
                                var439 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - areaVertUp2.relativeTo.hei * 0.5 + areaVertUp2.y;
                            } else {
                                relativeTo16 = areaVertUp2.relativeTo;
                                var439 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + areaVertUp2.y;
                            }
                        }
                        var481 = (o1.cx + o1.xr) * 24.0;
                        var491 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5;
                        var74 = (var423 - var481) * (var423 - var481) + (var439 - var491) * (var439 - var491) <= (areaVertUp2.widPx / 24.0 * 24.0 * 0.5 + o1.radius) * (areaVertUp2.widPx / 24.0 * 24.0 * 0.5 + o1.radius);
                    } else {
                        if (areaVertUp2.relativeTo == null) {
                            var519 = areaVertUp2.x;
                        } else {
                            relativeTo17 = areaVertUp2.relativeTo;
                            var519 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                        }
                        if ((o1.cx + o1.xr) * 24.0 >= var519 - areaVertUp2.widPx * 0.5 - o1.radius * 0.75) {
                            if (areaVertUp2.relativeTo == null) {
                                var549 = areaVertUp2.x;
                            } else {
                                relativeTo18 = areaVertUp2.relativeTo;
                                var549 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                            }
                            var577 = (o1.cx + o1.xr) * 24.0 < var549 + areaVertUp2.widPx * 0.5 + o1.radius * 0.75;
                        } else {
                            var577 = false;
                        }
                        if (var577) {
                            if (areaVertUp2.relativeTo == null) {
                                var580 = areaVertUp2.y;
                            } else {
                                if (areaVertUp2.relativeTo.affects[0].length > 0) {
                                    relativeTo19 = areaVertUp2.relativeTo;
                                    var580 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - areaVertUp2.relativeTo.hei * 0.5 + areaVertUp2.y;
                                } else {
                                    relativeTo20 = areaVertUp2.relativeTo;
                                    var580 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + areaVertUp2.y;
                                }
                            }
                            var635 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 >= var580 - areaVertUp2.heiPx * 0.5 - o1.radius * 0.75;
                        } else {
                            var635 = false;
                        }
                        if (var635) {
                            if (areaVertUp2.relativeTo == null) {
                                var638 = areaVertUp2.y;
                            } else {
                                if (areaVertUp2.relativeTo.affects[0].length > 0) {
                                    relativeTo21 = areaVertUp2.relativeTo;
                                    var638 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - areaVertUp2.relativeTo.hei * 0.5 + areaVertUp2.y;
                                } else {
                                    relativeTo22 = areaVertUp2.relativeTo;
                                    var638 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + areaVertUp2.y;
                                }
                            }
                            var74 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 < var638 + areaVertUp2.heiPx * 0.5 + o1.radius * 0.75;
                        } else {
                            var74 = false;
                        }
                    }
                }
            } else {
                var74 = false;
            }
            if (var74) {
                var ad: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob((switch (inf) { case __ClosureCtx_12419.Ctx(_, __param): __param; }), (switch (inf) { case __ClosureCtx_12419.Ctx(__param, _): __param; }).power, null);
                ad.addTag(7);
                tool.atk.AttackUtils.hit(ad, o1);
                if (ad.isSuccess()) {
                    propsBump = cast((switch (inf) { case __ClosureCtx_12419.Ctx(__param, _): __param; }).props.bump, Float);
                    o1.bump(0.0, propsBump, null);
                }
            }
        }
        var oneWayToDestroyCandidatesLength: Int = (switch (inf) { case __ClosureCtx_12419.Ctx(_, __param): __param; }).oneWayToDestroyCandidates.length;
        if (oneWayToDestroyCandidatesLength != 0) {
            (switch (inf) { case __ClosureCtx_12419.Ctx(_, __param): __param; })._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_staphy_break_wall.wav", hxd.res.Sound) : hxd.res.Sound), ((switch (inf) { case __ClosureCtx_12419.Ctx(_, __param): __param; }).cx + (switch (inf) { case __ClosureCtx_12419.Ctx(_, __param): __param; }).xr) * 24.0, ((switch (inf) { case __ClosureCtx_12419.Ctx(_, __param): __param; }).cy + (switch (inf) { case __ClosureCtx_12419.Ctx(_, __param): __param; }).yr) * 24.0 - (switch (inf) { case __ClosureCtx_12419.Ctx(_, __param): __param; }).hei * 0.5, null, null, null);
            for (e in (switch (inf) { case __ClosureCtx_12419.Ctx(_, __param): __param; }).oneWayToDestroyCandidates) {
                e.kill();
            }
            var oneWayToDestroyCandidates2: Array<Dynamic> = (switch (inf) { case __ClosureCtx_12419.Ctx(_, __param): __param; }).oneWayToDestroyCandidates;
            oneWayToDestroyCandidates2.splice(0, oneWayToDestroyCandidates2.length);
        }
    }

    public static function __anon_27499(inf: __ClosureCtx_12421): Void {
        if ((switch (inf) { case __ClosureCtx_12421.Ctx(__param, _, _): __param; }).fxId != null) {
            var p: HParticle = (switch (inf) { case __ClosureCtx_12421.Ctx(_, _, __param): __param; })._level.fx.playEnmAnimTop((switch (inf) { case __ClosureCtx_12421.Ctx(__param, _, _): __param; }).fxId, ((switch (inf) { case __ClosureCtx_12421.Ctx(_, _, __param): __param; }).cx + (switch (inf) { case __ClosureCtx_12421.Ctx(_, _, __param): __param; }).xr) * 24.0, (switch (inf) { case __ClosureCtx_12421.Ctx(_, _, __param): __param; }).animPositionY, (switch (inf) { case __ClosureCtx_12421.Ctx(_, _, __param): __param; }).dir, 1.0, (switch (inf) { case __ClosureCtx_12421.Ctx(_, __param, _): __param; }).getCastSpeed(), null);
            (switch (inf) { case __ClosureCtx_12421.Ctx(_, _, __param): __param; })._level.fx.attachToEntity(p, (switch (inf) { case __ClosureCtx_12421.Ctx(_, _, __param): __param; }), null, null);
        }
    }

    public static function __anon_27500(arg0: __ClosureCtx_12423): Void {
        var areaVertBot2: tool.Area;
        var var31: Float;
        var relativeTo2: Entity;
        var var117: Float;
        var relativeTo3: Entity;
        var var36: Bool;
        var var148: Float;
        var relativeTo4: Entity;
        var relativeTo5: Entity;
        var var38: Bool;
        var var208: Float;
        var relativeTo6: Entity;
        var relativeTo7: Entity;
        var var87: Bool;
        var var270: Float;
        var relativeTo8: Entity;
        var var296: Float;
        var relativeTo9: Entity;
        var var321: Bool;
        var var323: Float;
        var relativeTo10: Entity;
        var relativeTo11: Entity;
        var var376: Bool;
        var var378: Float;
        var relativeTo12: Entity;
        var relativeTo13: Entity;
        var var436: Float;
        var relativeTo14: Entity;
        var var452: Float;
        var relativeTo15: Entity;
        var relativeTo16: Entity;
        var var494: Float;
        var var504: Float;
        var var532: Float;
        var relativeTo17: Entity;
        var var562: Float;
        var relativeTo18: Entity;
        var var590: Bool;
        var var593: Float;
        var relativeTo19: Entity;
        var relativeTo20: Entity;
        var var648: Bool;
        var var651: Float;
        var relativeTo21: Entity;
        var relativeTo22: Entity;
        var var48: (Void -> Float);
        var var50: ((Float) -> Void);
        if ((switch (arg0) { case __ClosureCtx_12423.Ctx(_, __param, _, _): __param; }).chargeAnim != null && (switch (arg0) { case __ClosureCtx_12423.Ctx(_, __param, _, _): __param; }).chargeAnimSpd != null) {
            var loop2: AnimManager = (switch (arg0) { case __ClosureCtx_12423.Ctx(__param, _, _, _): __param; }).spr.get_anim().play((switch (arg0) { case __ClosureCtx_12423.Ctx(_, __param, _, _): __param; }).chargeAnim, null, null).loop(null);
            if (!loop2.destroyed && loop2.stack.length > 0) {
                loop2.stack[loop2.stack.length - 1].speed = cast((switch (arg0) { case __ClosureCtx_12423.Ctx(_, __param, _, _): __param; }).chargeAnimSpd, Float);
            }
        }
        (switch (arg0) { case __ClosureCtx_12423.Ctx(_, _, __param, _): __param; }).playChargeSfx(null, null, false, 0.0, null);
        var var66: Array<Dynamic> = (switch (arg0) { case __ClosureCtx_12423.Ctx(_, _, _, __param): __param; });
        var66[0] = false;
        var oneWayToDestroyCandidates2: Array<Dynamic> = (switch (arg0) { case __ClosureCtx_12423.Ctx(__param, _, _, _): __param; }).oneWayToDestroyCandidates;
        oneWayToDestroyCandidates2.splice(0, oneWayToDestroyCandidates2.length);
        for (entity in (switch (arg0) { case __ClosureCtx_12423.Ctx(__param, _, _, _): __param; })._level.listCurrentQuadElements) {
            areaVertBot2 = (switch (arg0) { case __ClosureCtx_12423.Ctx(__param, _, _, _): __param; }).areaVertBot;
            if (entity.life > 0 && !entity.destroyed) {
                if (entity.useRectHitbox) {
                    if (areaVertBot2.isCircle) {
                        if (areaVertBot2.relativeTo == null) {
                            var31 = areaVertBot2.x;
                        } else {
                            relativeTo2 = areaVertBot2.relativeTo;
                            var31 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + areaVertBot2.x * areaVertBot2.relativeTo.dir;
                        }
                        if (var31 >= (entity.cx + entity.xr) * 24.0 - entity.radius - areaVertBot2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            if (areaVertBot2.relativeTo == null) {
                                var117 = areaVertBot2.x;
                            } else {
                                relativeTo3 = areaVertBot2.relativeTo;
                                var117 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + areaVertBot2.x * areaVertBot2.relativeTo.dir;
                            }
                            var36 = var117 < (entity.cx + entity.xr) * 24.0 + entity.radius + areaVertBot2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var36 = false;
                        }
                        if (var36) {
                            if (areaVertBot2.relativeTo == null) {
                                var148 = areaVertBot2.y;
                            } else {
                                if (areaVertBot2.relativeTo.affects[0].length > 0) {
                                    relativeTo4 = areaVertBot2.relativeTo;
                                    var148 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - areaVertBot2.relativeTo.hei * 0.5 + areaVertBot2.y;
                                } else {
                                    relativeTo5 = areaVertBot2.relativeTo;
                                    var148 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + areaVertBot2.y;
                                }
                            }
                            var38 = var148 >= (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5 - entity.hei * 0.5 - areaVertBot2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var38 = false;
                        }
                        if (var38) {
                            if (areaVertBot2.relativeTo == null) {
                                var208 = areaVertBot2.y;
                            } else {
                                if (areaVertBot2.relativeTo.affects[0].length > 0) {
                                    relativeTo6 = areaVertBot2.relativeTo;
                                    var208 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - areaVertBot2.relativeTo.hei * 0.5 + areaVertBot2.y;
                                } else {
                                    relativeTo7 = areaVertBot2.relativeTo;
                                    var208 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + areaVertBot2.y;
                                }
                            }
                            var87 = var208 < (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5 + entity.hei * 0.5 + areaVertBot2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var87 = false;
                        }
                    } else {
                        if (areaVertBot2.relativeTo == null) {
                            var270 = areaVertBot2.x;
                        } else {
                            relativeTo8 = areaVertBot2.relativeTo;
                            var270 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + areaVertBot2.x * areaVertBot2.relativeTo.dir;
                        }
                        if (var270 >= (entity.cx + entity.xr) * 24.0 - entity.radius - areaVertBot2.widPx * 0.5) {
                            if (areaVertBot2.relativeTo == null) {
                                var296 = areaVertBot2.x;
                            } else {
                                relativeTo9 = areaVertBot2.relativeTo;
                                var296 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + areaVertBot2.x * areaVertBot2.relativeTo.dir;
                            }
                            var321 = var296 < (entity.cx + entity.xr) * 24.0 + entity.radius + areaVertBot2.widPx * 0.5;
                        } else {
                            var321 = false;
                        }
                        if (var321) {
                            if (areaVertBot2.relativeTo == null) {
                                var323 = areaVertBot2.y;
                            } else {
                                if (areaVertBot2.relativeTo.affects[0].length > 0) {
                                    relativeTo10 = areaVertBot2.relativeTo;
                                    var323 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - areaVertBot2.relativeTo.hei * 0.5 + areaVertBot2.y;
                                } else {
                                    relativeTo11 = areaVertBot2.relativeTo;
                                    var323 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + areaVertBot2.y;
                                }
                            }
                            var376 = var323 >= (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5 - entity.hei * 0.5 - areaVertBot2.heiPx * 0.5;
                        } else {
                            var376 = false;
                        }
                        if (var376) {
                            if (areaVertBot2.relativeTo == null) {
                                var378 = areaVertBot2.y;
                            } else {
                                if (areaVertBot2.relativeTo.affects[0].length > 0) {
                                    relativeTo12 = areaVertBot2.relativeTo;
                                    var378 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - areaVertBot2.relativeTo.hei * 0.5 + areaVertBot2.y;
                                } else {
                                    relativeTo13 = areaVertBot2.relativeTo;
                                    var378 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + areaVertBot2.y;
                                }
                            }
                            var87 = var378 < (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5 + entity.hei * 0.5 + areaVertBot2.heiPx * 0.5;
                        } else {
                            var87 = false;
                        }
                    }
                } else {
                    if (areaVertBot2.isCircle) {
                        if (areaVertBot2.relativeTo == null) {
                            var436 = areaVertBot2.x;
                        } else {
                            relativeTo14 = areaVertBot2.relativeTo;
                            var436 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + areaVertBot2.x * areaVertBot2.relativeTo.dir;
                        }
                        if (areaVertBot2.relativeTo == null) {
                            var452 = areaVertBot2.y;
                        } else {
                            if (areaVertBot2.relativeTo.affects[0].length > 0) {
                                relativeTo15 = areaVertBot2.relativeTo;
                                var452 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - areaVertBot2.relativeTo.hei * 0.5 + areaVertBot2.y;
                            } else {
                                relativeTo16 = areaVertBot2.relativeTo;
                                var452 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + areaVertBot2.y;
                            }
                        }
                        var494 = (entity.cx + entity.xr) * 24.0;
                        var504 = (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5;
                        var87 = (var436 - var494) * (var436 - var494) + (var452 - var504) * (var452 - var504) <= (areaVertBot2.widPx / 24.0 * 24.0 * 0.5 + entity.radius) * (areaVertBot2.widPx / 24.0 * 24.0 * 0.5 + entity.radius);
                    } else {
                        if (areaVertBot2.relativeTo == null) {
                            var532 = areaVertBot2.x;
                        } else {
                            relativeTo17 = areaVertBot2.relativeTo;
                            var532 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + areaVertBot2.x * areaVertBot2.relativeTo.dir;
                        }
                        if ((entity.cx + entity.xr) * 24.0 >= var532 - areaVertBot2.widPx * 0.5 - entity.radius * 0.75) {
                            if (areaVertBot2.relativeTo == null) {
                                var562 = areaVertBot2.x;
                            } else {
                                relativeTo18 = areaVertBot2.relativeTo;
                                var562 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + areaVertBot2.x * areaVertBot2.relativeTo.dir;
                            }
                            var590 = (entity.cx + entity.xr) * 24.0 < var562 + areaVertBot2.widPx * 0.5 + entity.radius * 0.75;
                        } else {
                            var590 = false;
                        }
                        if (var590) {
                            if (areaVertBot2.relativeTo == null) {
                                var593 = areaVertBot2.y;
                            } else {
                                if (areaVertBot2.relativeTo.affects[0].length > 0) {
                                    relativeTo19 = areaVertBot2.relativeTo;
                                    var593 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - areaVertBot2.relativeTo.hei * 0.5 + areaVertBot2.y;
                                } else {
                                    relativeTo20 = areaVertBot2.relativeTo;
                                    var593 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + areaVertBot2.y;
                                }
                            }
                            var648 = (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5 >= var593 - areaVertBot2.heiPx * 0.5 - entity.radius * 0.75;
                        } else {
                            var648 = false;
                        }
                        if (var648) {
                            if (areaVertBot2.relativeTo == null) {
                                var651 = areaVertBot2.y;
                            } else {
                                if (areaVertBot2.relativeTo.affects[0].length > 0) {
                                    relativeTo21 = areaVertBot2.relativeTo;
                                    var651 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - areaVertBot2.relativeTo.hei * 0.5 + areaVertBot2.y;
                                } else {
                                    relativeTo22 = areaVertBot2.relativeTo;
                                    var651 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + areaVertBot2.y;
                                }
                            }
                            var87 = (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5 < var651 + areaVertBot2.heiPx * 0.5 + entity.radius * 0.75;
                        } else {
                            var87 = false;
                        }
                    }
                }
            } else {
                var87 = false;
            }
            if (var87 && Std.is(entity, en.inter.BreakableOneWay)) {
                (switch (arg0) { case __ClosureCtx_12423.Ctx(__param, _, _, _): __param; }).oneWayToDestroyCandidates.push((cast entity : en.inter.BreakableOneWay));
            }
        }
        (switch (arg0) { case __ClosureCtx_12423.Ctx(__param, _, _, _): __param; }).bodyChargePositionY = ((switch (arg0) { case __ClosureCtx_12423.Ctx(__param, _, _, _): __param; }).cy + (switch (arg0) { case __ClosureCtx_12423.Ctx(__param, _, _, _): __param; }).yr) * 24.0 - (switch (arg0) { case __ClosureCtx_12423.Ctx(__param, _, _, _): __param; }).hei * 0.5 - 24.0;
        var cd: Float = (switch (arg0) { case __ClosureCtx_12423.Ctx(_, __param, _, _): __param; }).charge * cast((switch (arg0) { case __ClosureCtx_12423.Ctx(_, __param, _, _): __param; }).props.delay, Float);
        (switch (arg0) { case __ClosureCtx_12423.Ctx(__param, _, _, _): __param; }).animPositionY = ((switch (arg0) { case __ClosureCtx_12423.Ctx(__param, _, _, _): __param; }).cy + (switch (arg0) { case __ClosureCtx_12423.Ctx(__param, _, _, _): __param; }).yr) * 24.0 - (switch (arg0) { case __ClosureCtx_12423.Ctx(__param, _, _, _): __param; }).hei * 0.5;
        var tw2: Tweenie = (switch (arg0) { case __ClosureCtx_12423.Ctx(__param, _, _, _): __param; }).tw;
        var var47: (Void -> Dynamic) = () -> (switch (arg0) { case __ClosureCtx_12423.Ctx(__param, _, _, _): __param; }).animPositionY;
        if (var47 == null) {
            var48 = null;
        } else {
            var48 = () -> cast(var47(), Float);
        }
        var var49: ((Dynamic) -> Void) = (inf) -> (switch (arg0) { case __ClosureCtx_12423.Ctx(__param, _, _, _): __param; }).animPositionY = cast(inf, Float);
        var50 = var49;
        var _tween: Tween = tw2.create_(var48, var50, null, (switch (arg0) { case __ClosureCtx_12423.Ctx(__param, _, _, _): __param; }).bodyChargePositionY, TType.TBurnOut, cd * 1000.0);
        (switch (arg0) { case __ClosureCtx_12423.Ctx(__param, _, _, _): __param; }).bodyAnimatedY = true;
        (switch (arg0) { case __ClosureCtx_12423.Ctx(__param, _, _, _): __param; }).hasCCTarget = false;
    }

    public static function __anon_27503(arg0: __ClosureCtx_12423, inf: Float): Void {
        var var46: Float;
        var var48: Array<Dynamic>;
        var var21: LevelMap;
        var var27: (Void -> Float);
        var var29: ((Float) -> Void);
        var loop2: AnimManager;
        var var6: Bool = (switch (arg0) { case __ClosureCtx_12423.Ctx(_, _, _, __param): __param; })[0];
        if (!var6) {
            var chargeF2: Float = (switch (arg0) { case __ClosureCtx_12423.Ctx(_, _, __param, _): __param; }).chargeF;
            if (chargeF2 > 0.0) {
                var46 = (switch (arg0) { case __ClosureCtx_12423.Ctx(_, _, __param, _): __param; }).framesToSec((switch (arg0) { case __ClosureCtx_12423.Ctx(_, _, __param, _): __param; }).chargeF);
            } else {
                var46 = 0.0;
            }
            if (var46 <= 0.32) {
                var48 = (switch (arg0) { case __ClosureCtx_12423.Ctx(_, _, _, __param): __param; });
                var48[0] = true;
                (switch (arg0) { case __ClosureCtx_12423.Ctx(__param, _, _, _): __param; })._level.fx.attackAnnounceFree((switch (arg0) { case __ClosureCtx_12423.Ctx(__param, _, _, _): __param; }).get_targetSprPosX(), (switch (arg0) { case __ClosureCtx_12423.Ctx(__param, _, _, _): __param; }).get_targetSprPosY() - 10.0, null);
            }
        }
        var propsStayDuration: Float = cast((switch (arg0) { case __ClosureCtx_12423.Ctx(_, __param, _, _): __param; }).props.stayDuration, Float);
        if (propsStayDuration < inf && !(switch (arg0) { case __ClosureCtx_12423.Ctx(__param, _, _, _): __param; }).hasCCTarget) {
            if ((switch (arg0) { case __ClosureCtx_12423.Ctx(__param, _, _, _): __param; })._level == null) {
                var21 = null;
            } else {
                var21 = (switch (arg0) { case __ClosureCtx_12423.Ctx(__param, _, _, _): __param; })._level.map;
            }
            var groundY: Int = var21.getGroundY((switch (arg0) { case __ClosureCtx_12423.Ctx(__param, _, _, _): __param; }).cx, (switch (arg0) { case __ClosureCtx_12423.Ctx(__param, _, _, _): __param; }).cy);
            var targetSprPosY: Float = (switch (arg0) { case __ClosureCtx_12423.Ctx(__param, _, _, _): __param; }).get_targetSprPosY();
            var var75: en.mob.BoilerRoom = (switch (arg0) { case __ClosureCtx_12423.Ctx(__param, _, _, _): __param; });
            var var80: Float = cast((switch (arg0) { case __ClosureCtx_12423.Ctx(_, __param, _, _): __param; }).props.height, Float) * 24.0;
            var75.bodyHitPositionY = Math.min(groundY * 24, targetSprPosY + var80);
            var cd: Float = (switch (arg0) { case __ClosureCtx_12423.Ctx(_, __param, _, _): __param; }).charge - (switch (arg0) { case __ClosureCtx_12423.Ctx(_, __param, _, _): __param; }).charge * cast((switch (arg0) { case __ClosureCtx_12423.Ctx(_, __param, _, _): __param; }).props.stayDuration, Float);
            var tw2: Tweenie = (switch (arg0) { case __ClosureCtx_12423.Ctx(__param, _, _, _): __param; }).tw;
            var var26: (Void -> Dynamic) = () -> (switch (arg0) { case __ClosureCtx_12423.Ctx(__param, _, _, _): __param; }).animPositionY;
            if (var26 == null) {
                var27 = null;
            } else {
                var27 = () -> cast(var26(), Float);
            }
            var var28: ((Dynamic) -> Void) = (inf) -> (switch (arg0) { case __ClosureCtx_12423.Ctx(__param, _, _, _): __param; }).animPositionY = cast(inf, Float);
            var29 = var28;
            var _tween: Tween = tw2.create_(var27, var29, null, (switch (arg0) { case __ClosureCtx_12423.Ctx(__param, _, _, _): __param; }).bodyHitPositionY, TType.TElasticBoth, cd * 1000.0);
            (switch (arg0) { case __ClosureCtx_12423.Ctx(__param, _, _, _): __param; }).hasCCTarget = true;
            (switch (arg0) { case __ClosureCtx_12423.Ctx(__param, _, _, _): __param; })._level.fx.boilerRoomAttackTail((switch (arg0) { case __ClosureCtx_12423.Ctx(__param, _, _, _): __param; }).get_targetSprPosX(), (switch (arg0) { case __ClosureCtx_12423.Ctx(__param, _, _, _): __param; }).animPositionY, (switch (arg0) { case __ClosureCtx_12423.Ctx(__param, _, _, _): __param; }).get_targetSprPosX(), (switch (arg0) { case __ClosureCtx_12423.Ctx(__param, _, _, _): __param; }).bodyHitPositionY, 9109564);
            if ((switch (arg0) { case __ClosureCtx_12423.Ctx(_, __param, _, _): __param; }).chargeAnim != null && (switch (arg0) { case __ClosureCtx_12423.Ctx(_, __param, _, _): __param; }).chargeAnimSpd != null) {
                loop2 = (switch (arg0) { case __ClosureCtx_12423.Ctx(__param, _, _, _): __param; }).spr.get_anim().play((switch (arg0) { case __ClosureCtx_12423.Ctx(_, __param, _, _): __param; }).execAnim, null, null).loop(null);
                if (!loop2.destroyed && loop2.stack.length > 0) {
                    loop2.stack[loop2.stack.length - 1].speed = cast((switch (arg0) { case __ClosureCtx_12423.Ctx(_, __param, _, _): __param; }).execAnimSpd, Float);
                }
            }
        }
    }

    public static function __anon_27506(arg0: __ClosureCtx_12428): Void {
        var var20: (Void -> Float);
        var var22: ((Float) -> Void);
        (switch (arg0) { case __ClosureCtx_12428.Ctx(__param, _): __param; }).spr.get_anim().stopWithStateAnims();
        (switch (arg0) { case __ClosureCtx_12428.Ctx(__param, _): __param; }).hasCCTarget = false;
        (switch (arg0) { case __ClosureCtx_12428.Ctx(_, __param): __param; }).playReleaseSfx(null, null, false, 0.0, null);
        (switch (arg0) { case __ClosureCtx_12428.Ctx(__param, _): __param; })._level.viewport.shakeS(0.5, 0.3, 0.3);
        var tw2: Tweenie = (switch (arg0) { case __ClosureCtx_12428.Ctx(__param, _): __param; }).tw;
        var var19: (Void -> Dynamic) = () -> (switch (arg0) { case __ClosureCtx_12428.Ctx(__param, _): __param; }).animPositionY;
        if (var19 == null) {
            var20 = null;
        } else {
            var20 = () -> cast(var19(), Float);
        }
        var var21: ((Dynamic) -> Void) = (atk) -> (switch (arg0) { case __ClosureCtx_12428.Ctx(__param, _): __param; }).animPositionY = cast(atk, Float);
        var22 = var21;
        var _tween: Tween = tw2.create_(var20, var22, null, ((switch (arg0) { case __ClosureCtx_12428.Ctx(__param, _): __param; }).cy + (switch (arg0) { case __ClosureCtx_12428.Ctx(__param, _): __param; }).yr) * 24.0 - (switch (arg0) { case __ClosureCtx_12428.Ctx(__param, _): __param; }).hei * 0.5, TType.TElasticBoth, 300.0);
        var tweenieY: Tween = _tween;
        _tween.onEnd = () -> (switch (arg0) { case __ClosureCtx_12428.Ctx(__param, _): __param; }).bodyAnimatedY = false;
    }

    public static function __anon_27510(arg0: __ClosureCtx_12432, inf: Float): Void {
        if ((switch (arg0) { case __ClosureCtx_12432.Ctx(_, __param): __param; }).chargeAnim != null && (switch (arg0) { case __ClosureCtx_12432.Ctx(_, __param): __param; }).chargeAnimSpd != null) {
            var play2: AnimManager = (switch (arg0) { case __ClosureCtx_12432.Ctx(__param, _): __param; }).spr.get_anim().play((switch (arg0) { case __ClosureCtx_12432.Ctx(_, __param): __param; }).execAnim, null, null);
            if (!play2.destroyed && play2.stack.length > 0) {
                play2.stack[play2.stack.length - 1].speed = cast((switch (arg0) { case __ClosureCtx_12432.Ctx(_, __param): __param; }).execAnimSpd, Float);
            }
        }
        (switch (arg0) { case __ClosureCtx_12432.Ctx(__param, _): __param; }).lockAiS((switch (arg0) { case __ClosureCtx_12432.Ctx(_, __param): __param; }).lockAiAfter);
        var oneWayToDestroyCandidatesLength: Int = (switch (arg0) { case __ClosureCtx_12432.Ctx(__param, _): __param; }).oneWayToDestroyCandidates.length;
        if (oneWayToDestroyCandidatesLength != 0) {
            (switch (arg0) { case __ClosureCtx_12432.Ctx(__param, _): __param; })._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_staphy_break_wall.wav", hxd.res.Sound) : hxd.res.Sound), ((switch (arg0) { case __ClosureCtx_12432.Ctx(__param, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_12432.Ctx(__param, _): __param; }).xr) * 24.0, ((switch (arg0) { case __ClosureCtx_12432.Ctx(__param, _): __param; }).cy + (switch (arg0) { case __ClosureCtx_12432.Ctx(__param, _): __param; }).yr) * 24.0 - (switch (arg0) { case __ClosureCtx_12432.Ctx(__param, _): __param; }).hei * 0.5, null, null, null);
            for (e in (switch (arg0) { case __ClosureCtx_12432.Ctx(__param, _): __param; }).oneWayToDestroyCandidates) {
                e.kill();
            }
            var oneWayToDestroyCandidates2: Array<Dynamic> = (switch (arg0) { case __ClosureCtx_12432.Ctx(__param, _): __param; }).oneWayToDestroyCandidates;
            oneWayToDestroyCandidates2.splice(0, oneWayToDestroyCandidates2.length);
        }
        (switch (arg0) { case __ClosureCtx_12432.Ctx(__param, _): __param; }).setAffectS(63, cast((switch (arg0) { case __ClosureCtx_12432.Ctx(_, __param): __param; }).props.duration, Float), 0.0, null);
        (switch (arg0) { case __ClosureCtx_12432.Ctx(__param, _): __param; }).inCeiling = false;
    }

    public static function __anon_27513(arg0: __ClosureCtx_12436): Void {
        var var38: (Void -> Float);
        var var40: ((Float) -> Void);
        var var148: (Void -> Float);
        var var150: ((Float) -> Void);
        if ((switch (arg0) { case __ClosureCtx_12436.Ctx(_, __param, _, _): __param; }).chargeAnim != null && (switch (arg0) { case __ClosureCtx_12436.Ctx(_, __param, _, _): __param; }).chargeAnimSpd != null) {
            var loop2: AnimManager = (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).spr.get_anim().play((switch (arg0) { case __ClosureCtx_12436.Ctx(_, __param, _, _): __param; }).chargeAnim, null, null).loop(null);
            if (!loop2.destroyed && loop2.stack.length > 0) {
                loop2.stack[loop2.stack.length - 1].speed = cast((switch (arg0) { case __ClosureCtx_12436.Ctx(_, __param, _, _): __param; }).chargeAnimSpd, Float);
            }
        }
        (switch (arg0) { case __ClosureCtx_12436.Ctx(_, _, _, __param): __param; }).playChargeSfx(null, null, false, 0.0, null);
        var var58: Array<Dynamic> = (switch (arg0) { case __ClosureCtx_12436.Ctx(_, _, __param, _): __param; });
        var58[0] = false;
        var oneWayToDestroyCandidates2: Array<Dynamic> = (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).oneWayToDestroyCandidates;
        oneWayToDestroyCandidates2.splice(0, oneWayToDestroyCandidates2.length);
        for (entity in (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; })._level.listCurrentQuadElements) {
            if ((switch (arg0) { case __ClosureCtx_12436.Ctx(_, _, _, __param): __param; }).getTouchingAreaFor(entity) != null && Std.is(entity, en.inter.BreakableOneWay)) {
                (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).oneWayToDestroyCandidates.push((cast entity : en.inter.BreakableOneWay));
            }
        }
        var cd: Float = (switch (arg0) { case __ClosureCtx_12436.Ctx(_, __param, _, _): __param; }).charge * cast((switch (arg0) { case __ClosureCtx_12436.Ctx(_, __param, _, _): __param; }).props.delay, Float);
        (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).bodyChargePositionX = ((switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).xr) * 24.0 - (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).dir * 48;
        (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).animPositionX = ((switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).xr) * 24.0;
        var tw2: Tweenie = (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).tw;
        var var37: (Void -> Dynamic) = () -> (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).animPositionX;
        if (var37 == null) {
            var38 = null;
        } else {
            var38 = () -> cast(var37(), Float);
        }
        var var39: ((Dynamic) -> Void) = (inf) -> (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).animPositionX = cast(inf, Float);
        var40 = var39;
        var _tween: Tween = tw2.create_(var38, var40, null, (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).bodyChargePositionX, TType.TBurnOut, cd * 1000.0);
        (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).bodyAnimatedX = true;
        (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).bodyChargePositionY = ((switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).cy + (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).yr) * 24.0 - (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).hei * 0.5 - 24.0;
        (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).animPositionY = ((switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).cy + (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).yr) * 24.0 - (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).hei * 0.5;
        var tw3: Tweenie = (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).tw;
        var var147: (Void -> Dynamic) = () -> (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).animPositionY;
        if (var147 == null) {
            var148 = null;
        } else {
            var148 = () -> cast(var147(), Float);
        }
        var var149: ((Dynamic) -> Void) = (inf) -> (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).animPositionY = cast(inf, Float);
        var150 = var149;
        _tween = tw3.create_(var148, var150, null, (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).bodyChargePositionY, TType.TBurnOut, cd * 1000.0);
        (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).bodyAnimatedY = true;
        (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).hasCCTarget = false;
    }

    public static function __anon_27518(arg0: __ClosureCtx_12436, inf: Float): Void {
        var var45: Float;
        var var47: Array<Dynamic>;
        var var27: (Void -> Float);
        var var29: ((Float) -> Void);
        var var135: (Void -> Float);
        var var137: ((Float) -> Void);
        var loop2: AnimManager;
        var var6: Bool = (switch (arg0) { case __ClosureCtx_12436.Ctx(_, _, __param, _): __param; })[0];
        if (!var6) {
            var chargeF2: Float = (switch (arg0) { case __ClosureCtx_12436.Ctx(_, _, _, __param): __param; }).chargeF;
            if (chargeF2 > 0.0) {
                var45 = (switch (arg0) { case __ClosureCtx_12436.Ctx(_, _, _, __param): __param; }).framesToSec((switch (arg0) { case __ClosureCtx_12436.Ctx(_, _, _, __param): __param; }).chargeF);
            } else {
                var45 = 0.0;
            }
            if (var45 <= 0.32) {
                var47 = (switch (arg0) { case __ClosureCtx_12436.Ctx(_, _, __param, _): __param; });
                var47[0] = true;
                (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; })._level.fx.attackAnnounceFree((switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).get_targetSprPosX(), (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).get_targetSprPosY() - 10.0, null);
            }
        }
        var propsStayDuration: Float = cast((switch (arg0) { case __ClosureCtx_12436.Ctx(_, __param, _, _): __param; }).props.stayDuration, Float);
        if (inf < propsStayDuration) {
            var charge2: Float = (switch (arg0) { case __ClosureCtx_12436.Ctx(_, __param, _, _): __param; }).charge;
            var propsDelay: Float = cast((switch (arg0) { case __ClosureCtx_12436.Ctx(_, __param, _, _): __param; }).props.delay, Float);
            if (charge2 * propsDelay < inf) {
                (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).animPositionX = (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).get_targetSprPosX();
                (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).animPositionY = (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).get_targetSprPosY();
            }
        }
        var propsStayDuration2: Float = cast((switch (arg0) { case __ClosureCtx_12436.Ctx(_, __param, _, _): __param; }).props.stayDuration, Float);
        if (propsStayDuration2 < inf && !(switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).hasCCTarget) {
            (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).animPositionX = (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).get_targetSprPosX();
            (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).animPositionY = (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).get_targetSprPosY();
            var cd: Float = (switch (arg0) { case __ClosureCtx_12436.Ctx(_, __param, _, _): __param; }).charge - (switch (arg0) { case __ClosureCtx_12436.Ctx(_, __param, _, _): __param; }).charge * cast((switch (arg0) { case __ClosureCtx_12436.Ctx(_, __param, _, _): __param; }).props.stayDuration, Float);
            (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).bodyHitPositionX = ((switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).xr) * 24.0 + (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).dir * ((switch (arg0) { case __ClosureCtx_12436.Ctx(_, __param, _, _): __param; }).radius * 0.75) * 24.0;
            var tw2: Tweenie = (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).tw;
            var var26: (Void -> Dynamic) = () -> (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).animPositionX;
            if (var26 == null) {
                var27 = null;
            } else {
                var27 = () -> cast(var26(), Float);
            }
            var var28: ((Dynamic) -> Void) = (inf) -> (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).animPositionX = cast(inf, Float);
            var29 = var28;
            var _tween: Tween = tw2.create_(var27, var29, null, (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).bodyHitPositionX, TType.TElasticBoth, cd * 1000.0);
            var tweenie: Tween = _tween;
            (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).hasCCTarget = true;
            (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).bodyHitPositionY = ((switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).cy + (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).yr) * 24.0 - (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).hei * 0.5;
            var tw3: Tweenie = (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).tw;
            var var134: (Void -> Dynamic) = () -> (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).animPositionY;
            if (var134 == null) {
                var135 = null;
            } else {
                var135 = () -> cast(var134(), Float);
            }
            var var136: ((Dynamic) -> Void) = (inf) -> (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).animPositionY = cast(inf, Float);
            var137 = var136;
            _tween = tw3.create_(var135, var137, null, (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).bodyHitPositionY, TType.TElasticBoth, cd * 1000.0);
            (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).hasCCTarget = true;
            (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; })._level.fx.boilerRoomAttackTail((switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).animPositionX, (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).animPositionY, (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).bodyHitPositionX, (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).bodyHitPositionY, 9109564);
            if ((switch (arg0) { case __ClosureCtx_12436.Ctx(_, __param, _, _): __param; }).chargeAnim != null && (switch (arg0) { case __ClosureCtx_12436.Ctx(_, __param, _, _): __param; }).chargeAnimSpd != null) {
                loop2 = (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).spr.get_anim().play((switch (arg0) { case __ClosureCtx_12436.Ctx(_, __param, _, _): __param; }).execAnim, null, null).loop(null);
                if (!loop2.destroyed && loop2.stack.length > 0) {
                    loop2.stack[loop2.stack.length - 1].speed = cast((switch (arg0) { case __ClosureCtx_12436.Ctx(_, __param, _, _): __param; }).execAnimSpd, Float);
                }
            }
        }
    }

    public static function __anon_27523(arg0: __ClosureCtx_12441): Void {
        var var26: Bool;
        var var34: (Void -> Float);
        var var36: ((Float) -> Void);
        var var106: (Void -> Float);
        var var108: ((Float) -> Void);
        (switch (arg0) { case __ClosureCtx_12441.Ctx(__param, _): __param; }).spr.get_anim().stopWithStateAnims();
        (switch (arg0) { case __ClosureCtx_12441.Ctx(__param, _): __param; }).hasCCTarget = false;
        (switch (arg0) { case __ClosureCtx_12441.Ctx(_, __param): __param; }).playReleaseSfx(null, null, false, 0.0, null);
        (switch (arg0) { case __ClosureCtx_12441.Ctx(__param, _): __param; })._level.viewport.shakeS(0.5, 0.3, 0.3);
        var currentCX: Int = Std.int((switch (arg0) { case __ClosureCtx_12441.Ctx(__param, _): __param; }).get_targetSprPosX() * 0.041666666666666664);
        var currentCY: Int = Std.int((switch (arg0) { case __ClosureCtx_12441.Ctx(__param, _): __param; }).get_targetSprPosY() * 0.041666666666666664);
        var map2: LevelMap = (switch (arg0) { case __ClosureCtx_12441.Ctx(__param, _): __param; })._level.map;
        if (!(currentCX < 0 || currentCX >= map2.wid || currentCY < 0 || currentCY >= map2.hei || map2.collisions[currentCX + currentCY * map2.wid] & 1 != 0)) {
            var map3: LevelMap = (switch (arg0) { case __ClosureCtx_12441.Ctx(__param, _): __param; })._level.map;
            var26 = currentCX < 0 || currentCX >= map3.wid || currentCY + 1 < 0 || currentCY + 1 >= map3.hei || map3.collisions[currentCX + (currentCY + 1) * map3.wid] & 1 != 0;
        } else {
            var26 = true;
        }
        if (var26) {
            (switch (arg0) { case __ClosureCtx_12441.Ctx(__param, _): __param; })._level.fx.wood((switch (arg0) { case __ClosureCtx_12441.Ctx(__param, _): __param; }).get_targetSprPosX(), (switch (arg0) { case __ClosureCtx_12441.Ctx(__param, _): __param; }).get_targetSprPosY(), 100, null);
        }
        var tw2: Tweenie = (switch (arg0) { case __ClosureCtx_12441.Ctx(__param, _): __param; }).tw;
        var var33: (Void -> Dynamic) = () -> (switch (arg0) { case __ClosureCtx_12441.Ctx(__param, _): __param; }).animPositionX;
        if (var33 == null) {
            var34 = null;
        } else {
            var34 = () -> cast(var33(), Float);
        }
        var var35: ((Dynamic) -> Void) = (atk) -> (switch (arg0) { case __ClosureCtx_12441.Ctx(__param, _): __param; }).animPositionX = cast(atk, Float);
        var36 = var35;
        var _tween: Tween = tw2.create_(var34, var36, null, ((switch (arg0) { case __ClosureCtx_12441.Ctx(__param, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_12441.Ctx(__param, _): __param; }).xr) * 24.0, TType.TElasticBoth, 300.0);
        var tweenieX: Tween = _tween;
        _tween.onEnd = () -> (switch (arg0) { case __ClosureCtx_12441.Ctx(__param, _): __param; }).bodyAnimatedX = false;
        var tw3: Tweenie = (switch (arg0) { case __ClosureCtx_12441.Ctx(__param, _): __param; }).tw;
        var var105: (Void -> Dynamic) = () -> (switch (arg0) { case __ClosureCtx_12441.Ctx(__param, _): __param; }).animPositionY;
        if (var105 == null) {
            var106 = null;
        } else {
            var106 = () -> cast(var105(), Float);
        }
        var var107: ((Dynamic) -> Void) = (atk) -> (switch (arg0) { case __ClosureCtx_12441.Ctx(__param, _): __param; }).animPositionY = cast(atk, Float);
        var108 = var107;
        _tween = tw3.create_(var106, var108, null, ((switch (arg0) { case __ClosureCtx_12441.Ctx(__param, _): __param; }).cy + (switch (arg0) { case __ClosureCtx_12441.Ctx(__param, _): __param; }).yr) * 24.0 - (switch (arg0) { case __ClosureCtx_12441.Ctx(__param, _): __param; }).hei * 0.5, TType.TElasticBoth, 300.0);
        var tweenieY: Tween = _tween;
        _tween.onEnd = () -> (switch (arg0) { case __ClosureCtx_12441.Ctx(__param, _): __param; }).bodyAnimatedY = false;
    }
}
