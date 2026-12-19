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
        var var58: Float;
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
        super.setAffectS(64, 99999.0);
        this.updateIsInCeilingState();
        var snd1: hxd.res.Sound = (cast hxd.Res.get_loader().loadCache("sfx/enm/enm_staphy_move1.wav", hxd.res.Sound) : hxd.res.Sound);
        var snd2: hxd.res.Sound = (cast hxd.Res.get_loader().loadCache("sfx/enm/enm_staphy_move2.wav", hxd.res.Sound) : hxd.res.Sound);
        var snd3: hxd.res.Sound = (cast hxd.Res.get_loader().loadCache("sfx/enm/enm_staphy_move3.wav", hxd.res.Sound) : hxd.res.Sound);
        var snd4: hxd.res.Sound = (cast hxd.Res.get_loader().loadCache("sfx/enm/enm_staphy_move4.wav", hxd.res.Sound) : hxd.res.Sound);
        var snd5: hxd.res.Sound = (cast hxd.Res.get_loader().loadCache("sfx/enm/enm_staphy_move5.wav", hxd.res.Sound) : hxd.res.Sound);
        var snd6: hxd.res.Sound = (cast hxd.Res.get_loader().loadCache("sfx/enm/enm_staphy_move6.wav", hxd.res.Sound) : hxd.res.Sound);
        var snd7: hxd.res.Sound = (cast hxd.Res.get_loader().loadCache("sfx/enm/enm_staphy_move7.wav", hxd.res.Sound) : hxd.res.Sound);
        this.moveSounds = [snd1, snd2, snd3, snd4, snd5, snd6, snd7];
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
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = [{ inner: propsColor, outer: this._infos.props.color2 }];
        this.eyeGlowShader.setGlowDatas(colorsData);
        this._level.scroller.addChildAt(this.eye, Const.DP_ROOM_MAIN);
    }

    public override function canCrawlThrought(x: Int, y: Int): Bool {
        var var3: LevelMap;
        if (this._level == null) {
            var3 = null;
        } else {
            var3 = this._level.map;
        }
        var var17: Int;
        if (x >= 0 && x < var3.wid && y >= 0 && y < var3.hei) {
            var17 = var3.collisions[x + y * var3.wid];
        } else {
            return false;
        }
        return var17 & 64 != 0;
    }

    public function initPaws(): Void {
        this.tentacles = ([] : Array<en.mob.AnimatedPaw>);
        var stepAng: Float = 2.0 * Math.PI / this.tentacleCount;
        for (i in 0...(this.tentacleCount)) {
            var tentacles2: Array<en.mob.AnimatedPaw>;
            tentacles2 = cast this.tentacles;
            var var13: SpriteLib;
            if (this.black) {
                var13 = Assets.lib.get("atlas/blackboilerroom.atlas");
            } else {
                var13 = Assets.lib.get("atlas/boilerroom.atlas");
            }
            var animatedPaw: en.mob.AnimatedPaw;
            animatedPaw = new en.mob.AnimatedPaw(this, var13, null, true);
            tentacles2[i] = animatedPaw;
            var mode: en.mob.PawMode;
            if (i < this.tentacleCount / 2.0) {
                mode = en.mob.PawMode.Ground;
            } else {
                mode = en.mob.PawMode.Ceiling;
            }
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var propsFixedCD: Null<Float>;
            propsFixedCD = this._infos.props.fixedCD;
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var var63: Float;
            var63 = cast(propsFixedCD, Float);
            var props2: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; };
            props2 = this._infos.props;
            var moveCD2: Null<Float>;
            moveCD2 = props2.moveCD;
            var startingCD: Float;
            startingCD = i * (var63 + cast(props2.moveCD, Float)) / this.tentacleCount;
            this.tentacles[i].init(this._level, 8, 5, mode, startingCD, stepAng * i + stepAng / 2.0);
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var var90: en.mob.AnimatedPaw;
            var90 = this.tentacles[i];
            var props3: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; };
            props3 = this._infos.props;
            var moveCD3: Null<Float>;
            moveCD3 = props3.moveCD;
            var90.moveCD = cast(props3.moveCD, Float);
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var var106: en.mob.AnimatedPaw;
            var106 = this.tentacles[i];
            var props4: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; };
            props4 = this._infos.props;
            var fixedCD2: Null<Float>;
            fixedCD2 = props4.fixedCD;
            var106.fixedCD = cast(props4.fixedCD, Float);
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var var122: en.mob.AnimatedPaw;
            var122 = this.tentacles[i];
            var props5: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; };
            props5 = this._infos.props;
            var yStepOffset2: Null<Float>;
            yStepOffset2 = props5.yStepOffset;
            var122.yStepOffset = cast(props5.yStepOffset, Float);
            this.tentacles[i].set_hasClaw(true);
            var var137: en.mob.AnimatedPaw;
            var137 = this.tentacles[i];
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var glowInnerColor2: Null<Int>;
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
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15 || this.moveBlocked());
        var anim: AnimManager = this.spr.get_anim();
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        anim.registerStateAnim("idle", 0, this._infos.props.idleAnimSpeed, null);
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
        var announced: Array<Bool> = [false];
        atk.setTimers(inf.charge, inf.coolDown, null);
        atk.hitFrame = inf.hitFrame * 2;
        atk.useSoundsFromMob(inf);
        atk.dynOnChargeStart = function(): Void { __anon_27488(__ClosureCtx_12410.Ctx(inf, atk, announced, this)); };
        atk.dynOnCharging = function(__lam0: Float): Void { __anon_27491(__ClosureCtx_12410.Ctx(inf, atk, announced, this), __lam0); };
        atk.dynOnChargeComplete = function(): Void { __anon_27494(__ClosureCtx_12415.Ctx(atk, this)); };
        atk.dynOnExecute = function(__lam0: Float): Void { __anon_27498(__ClosureCtx_12419.Ctx(inf, this), __lam0); };
        atk.dynOnAttackAnim = function(): Void { __anon_27499(__ClosureCtx_12421.Ctx(inf, atk, this)); };
        inf = super.getOldSkillInfos("ccBot");
        if (this.areaVertBot == null) {
            this.areaVertBot = new tool.Area(inf.radius * 24.0, cast(inf.props.height, Float) * 24.0);
            this.areaVertBot.setRelativePos(this, 0.0, this.areaVertBot.heiPx * 0.5);
        }
        var atk2: OldSkill = super.createOldSkill("ccBot", null);
        var announced1: Array<Bool> = [false];
        atk2.setTimers(inf.charge, inf.coolDown, null);
        atk2.hitFrame = inf.hitFrame * 2;
        atk2.useSoundsFromMob(inf);
        atk2.dynOnChargeStart = function(): Void { __anon_27500(__ClosureCtx_12423.Ctx(this, inf, atk2, announced1)); };
        atk2.dynOnCharging = function(__lam0: Float): Void { __anon_27503(__ClosureCtx_12423.Ctx(this, inf, atk2, announced1), __lam0); };
        atk2.dynOnChargeComplete = function(): Void { __anon_27506(__ClosureCtx_12428.Ctx(this, atk2)); };
        atk2.dynOnExecute = function(__lam0: Float): Void { __anon_27510(__ClosureCtx_12432.Ctx(this, inf), __lam0); };
        atk2.dynOnAttackAnim = () -> {
        if (inf.fxId != null) {
            var p: HParticle = this._level.fx.playEnmAnimTop(inf.fxId, (this.cx + this.xr) * 24.0, this.animPositionY, this.dir, 1.0, atk2.getCastSpeed(), null);
            this._level.fx.attachToEntity(p, this, null, null);
        }
        return;
    };
        var inf1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("ccBody");
        var announced2: Array<Bool> = [false];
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
        atk1.dynOnChargeStart = function(): Void { __anon_27513(__ClosureCtx_12436.Ctx(this, inf1, announced2, atk1)); };
        atk1.dynOnCharging = function(__lam0: Float): Void { __anon_27518(__ClosureCtx_12436.Ctx(this, inf1, announced2, atk1), __lam0); };
        atk1.dynOnChargeComplete = function(): Void { __anon_27523(__ClosureCtx_12441.Ctx(this, atk1)); };
        atk1.dynOnTouchEntity = (inf) -> {
        var attackData: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf1.power, null);
        tool.atk.AttackUtils.hit(attackData, inf);
        if (attackData.isSuccess()) {
            inf.bump(this.dir * cast(inf1.props.bump, Float), 0.1, null);
            inf.setAffectS(8, cast(inf1.props.duration, Float));
        }
        return;
    };
        atk1.dynOnExecute = (inf) -> {
        var oneWayToDestroyCandidatesLength: Int = this.oneWayToDestroyCandidates.length;
        if (oneWayToDestroyCandidatesLength != 0) {
            var audioTmp1 = this._level.lAudio;
            var loaderTmp1 = hxd.Res.get_loader();
            audioTmp1.playEventAt((cast loaderTmp1.loadCache("sfx/enm/enm_staphy_break_wall.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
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
        var moveSpeedMul: Float = super.getMoveSpeedMul();
        var var9: Null<Float>;
        if (this.aTarget != null) {
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var9 = this._infos.props.runFactor;
        } else {
            var9 = cast 1;
        }
        var var29: Null<Float>;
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
        if (this._level == null) {
            var1 = null;
        } else {
            var1 = this._level.map;
        }
        var cx2: Int = this.cx;
        var cy2: Int = this.cy;
        var var17: Int;
        if (cx2 >= 0 && cx2 < var1.wid && cy2 >= 0 && cy2 < var1.hei) {
            var17 = var1.collisions[cx2 + cy2 * var1.wid];
        } else {
            return false;
        }
        return var17 & 64 != 0;
    }

    public override function inDetectArea(e: Entity): Bool {
        var var90: Bool;
        if (!this.black) {
            var var3: Room;
            if (this._level == null) {
                var3 = null;
            } else {
                var var5: LevelMap;
                if (this._level == null) {
                    var5 = null;
                } else {
                    var5 = this._level.map;
                }
                var3 = var5.getRoomAt(this.cx, this.cy);
            }
            if (var3 != null) {
                var var36: Room;
                if (e._level == null) {
                    var36 = null;
                } else {
                    var var38: LevelMap;
                    if (e._level == null) {
                        var38 = null;
                    } else {
                        var38 = e._level.map;
                    }
                    var36 = var38.getRoomAt(e.cx, e.cy);
                }
                if (var36 != null) {
                    var var44: Int;
                    if (this._level == null) {
                        var44 = -1;
                    } else {
                        var var46: LevelMap;
                        if (this._level == null) {
                            var46 = null;
                        } else {
                            var46 = this._level.map;
                        }
                        var cx2: Int;
                        cx2 = this.cx;
                        var cy2: Int;
                        cy2 = this.cy;
                        var var54: Int;
                        if (cx2 >= 0 && cx2 < var46.wid && cy2 >= 0 && cy2 < var46.hei) {
                            var54 = var46.cellToRoom[cx2 + cy2 * var46.wid];
                        } else {
                            var54 = -1;
                        }
                        var44 = var54;
                    }
                    var var59: Int;
                    if (e._level == null) {
                        var59 = -1;
                    } else {
                        var var61: LevelMap;
                        if (e._level == null) {
                            var61 = null;
                        } else {
                            var61 = e._level.map;
                        }
                        var eCx: Int;
                        eCx = e.cx;
                        var eCy: Int;
                        eCy = e.cy;
                        var var73: Int;
                        if (eCx >= 0 && eCx < var61.wid && eCy >= 0 && eCy < var61.hei) {
                            var73 = var61.cellToRoom[eCx + eCy * var61.wid];
                        } else {
                            var73 = -1;
                        }
                        var59 = var73;
                    }
                    if (var44 != var59) {
                        var var78: Room;
                        if (this._level == null) {
                            var78 = null;
                        } else {
                            var var80: LevelMap;
                            if (this._level == null) {
                                var80 = null;
                            } else {
                                var80 = this._level.map;
                            }
                            var78 = var80.getRoomAt(this.cx, this.cy);
                        }
                        var var16: Room;
                        if (e._level == null) {
                            var16 = null;
                        } else {
                            var var86: LevelMap;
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
        var var17: Float;
        if (var90) {
            if (e == null) {
                var17 = 99999.0;
            } else {
                var var91: Float;
                if (e == null) {
                    var91 = 99999.0;
                } else {
                    var var98: Float;
                    var98 = this.cx + this.xr - (e.cx + e.xr);
                    var var111: Float;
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
        if (this.aTarget != null) {
            if (this.targetPoint != null) {
                this.targetPoint = null;
            }
            var boilerRoomNavigationInstance: tool.BoilerRoomNavigation = tool.BoilerRoomNavigation.instance;
            var cy2: Int = this.cy;
            var aTargetCy: Int = this.aTarget.cy;
            var var93: Int = Std.int(Math.abs(this.cx - this.aTarget.cx));
            var var96: Int = Std.int(Math.abs(cy2 - aTargetCy));
            var var102: Int;
            if (var93 != 0 && var96 != 0) {
                var102 = Std.int(10.0 * Math.sqrt(var93 * var93 + var96 * var96));
            } else {
                var102 = 10 * (var93 + var96);
            }
            if (var102 > 250) {
                tool.BoilerRoomNavigation.instance.cancelPathRequest(this);
                var path2: Array<tool.CPoint>;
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
            var o: tool.Team.TeamIterator;
            if (this._team == null) {
                o = null;
            } else {
                var var121: tool.Team;
                var121 = this._team;
                o = var121.opponentsIterator.reset(var121);
            }
            while (o.hasNext()) {
                var o1: Entity;
                o1 = o.next();
                var inSanctuaryRoom2: Bool;
                inSanctuaryRoom2 = o1.inSanctuaryRoom(this);
                if (inSanctuaryRoom2) {
                    var var30: Room;
                    if (this._level == null) {
                        var30 = null;
                    } else {
                        var var32: LevelMap;
                        if (this._level == null) {
                            var32 = null;
                        } else {
                            var32 = this._level.map;
                        }
                        var30 = var32.getRoomAt(this.cx, this.cy);
                    }
                    var var33: Room;
                    if (o1._level == null) {
                        var33 = null;
                    } else {
                        var var132: LevelMap;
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
                var o1Affects: Array<Dynamic>;
                o1Affects = o1.affects;
                if (o1.affects[76].length <= 0 && !super.moveBlocked()) {
                    var ccTopSkill: OldSkill;
                    ccTopSkill = super.getOldSkill("ccTop");
                    var ccBotSkill: OldSkill;
                    ccBotSkill = super.getOldSkill("ccBot");
                    var isReady2: Bool;
                    isReady2 = ccTopSkill.isReady();
                    var var148: Bool;
                    if (isReady2) {
                        var areaVertUp2: tool.Area;
                        areaVertUp2 = this.areaVertUp;
                        if (o1.life > 0 && !o1.destroyed) {
                            if (o1.useRectHitbox) {
                                if (areaVertUp2.isCircle) {
                                    var var151: Float;
                                    if (areaVertUp2.relativeTo == null) {
                                        var151 = areaVertUp2.x;
                                    } else {
                                        var relativeTo3: Entity;
                                        relativeTo3 = areaVertUp2.relativeTo;
                                        var cx2: Int;
                                        cx2 = relativeTo3.cx;
                                        var cx3: Float;
                                        cx3 = relativeTo3.cx;
                                        var xr2: Float;
                                        xr2 = relativeTo3.xr;
                                        var var158: Float;
                                        var158 = (cx3 + relativeTo3.xr) * 24.0;
                                        var relativeTo2: Entity;
                                        relativeTo2 = areaVertUp2.relativeTo;
                                        var151 = var158 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                                    }
                                    var o1Cx: Int;
                                    o1Cx = o1.cx;
                                    var o1Cx2: Float;
                                    o1Cx2 = o1.cx;
                                    var o1Xr: Float;
                                    o1Xr = o1.xr;
                                    var var168: Float;
                                    var168 = (o1Cx2 + o1.xr) * 24.0;
                                    var o1Radius: Float;
                                    o1Radius = o1.radius;
                                    var var170: Float;
                                    var170 = var168 - o1.radius;
                                    var widPx2: Float;
                                    widPx2 = areaVertUp2.widPx;
                                    var var43: Bool;
                                    if (var151 >= var170 - areaVertUp2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                        var var181: Float;
                                        if (areaVertUp2.relativeTo == null) {
                                            var181 = areaVertUp2.x;
                                        } else {
                                            var relativeTo4: Entity;
                                            relativeTo4 = areaVertUp2.relativeTo;
                                            var cx4: Int;
                                            cx4 = relativeTo4.cx;
                                            var cx5: Float;
                                            cx5 = relativeTo4.cx;
                                            var xr3: Float;
                                            xr3 = relativeTo4.xr;
                                            var var188: Float;
                                            var188 = (cx5 + relativeTo4.xr) * 24.0;
                                            var relativeTo5: Entity;
                                            relativeTo5 = areaVertUp2.relativeTo;
                                            var181 = var188 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                                        }
                                        var o1Cx3: Int;
                                        o1Cx3 = o1.cx;
                                        var o1Cx4: Float;
                                        o1Cx4 = o1.cx;
                                        var o1Xr2: Float;
                                        o1Xr2 = o1.xr;
                                        var var199: Float;
                                        var199 = (o1Cx4 + o1.xr) * 24.0;
                                        var o1Radius2: Float;
                                        o1Radius2 = o1.radius;
                                        var var201: Float;
                                        var201 = var199 + o1.radius;
                                        var widPx3: Float;
                                        widPx3 = areaVertUp2.widPx;
                                        var43 = var181 < var201 + areaVertUp2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                    } else {
                                        var43 = false;
                                    }
                                    var var45: Bool;
                                    if (var43) {
                                        var var212: Float;
                                        if (areaVertUp2.relativeTo == null) {
                                            var212 = areaVertUp2.y;
                                        } else {
                                            var relativeTo6: Entity;
                                            relativeTo6 = areaVertUp2.relativeTo;
                                            if (areaVertUp2.relativeTo.affects[0].length > 0) {
                                                var relativeTo7: Entity;
                                                relativeTo7 = areaVertUp2.relativeTo;
                                                var cy3: Int;
                                                cy3 = relativeTo7.cy;
                                                var cy4: Float;
                                                cy4 = relativeTo7.cy;
                                                var yr2: Float;
                                                yr2 = relativeTo7.yr;
                                                var var228: Float;
                                                var228 = (cy4 + relativeTo7.yr) * 24.0;
                                                var relativeTo8: Entity;
                                                relativeTo8 = areaVertUp2.relativeTo;
                                                var212 = var228 - areaVertUp2.relativeTo.hei * 0.5 + areaVertUp2.y;
                                            } else {
                                                var relativeTo9: Entity;
                                                relativeTo9 = areaVertUp2.relativeTo;
                                                var cy5: Int;
                                                cy5 = relativeTo9.cy;
                                                var cy6: Float;
                                                cy6 = relativeTo9.cy;
                                                var yr3: Float;
                                                yr3 = relativeTo9.yr;
                                                var var241: Float;
                                                var241 = (cy6 + relativeTo9.yr) * 24.0;
                                                var hei2: Float;
                                                hei2 = relativeTo9.hei;
                                                var212 = var241 - relativeTo9.hei * 0.5 + areaVertUp2.y;
                                            }
                                        }
                                        var o1Cy: Int;
                                        o1Cy = o1.cy;
                                        var o1Cy2: Float;
                                        o1Cy2 = o1.cy;
                                        var o1Yr: Float;
                                        o1Yr = o1.yr;
                                        var var252: Float;
                                        var252 = (o1Cy2 + o1.yr) * 24.0;
                                        var o1Hei: Float;
                                        o1Hei = o1.hei;
                                        var var256: Float;
                                        var256 = var252 - o1.hei * 0.5;
                                        var o1Hei2: Float;
                                        o1Hei2 = o1.hei;
                                        var var260: Float;
                                        var260 = var256 - o1.hei * 0.5;
                                        var widPx4: Float;
                                        widPx4 = areaVertUp2.widPx;
                                        var45 = var212 >= var260 - areaVertUp2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                    } else {
                                        var45 = false;
                                    }
                                    if (var45) {
                                        var var272: Float;
                                        if (areaVertUp2.relativeTo == null) {
                                            var272 = areaVertUp2.y;
                                        } else {
                                            var relativeTo10: Entity;
                                            relativeTo10 = areaVertUp2.relativeTo;
                                            if (areaVertUp2.relativeTo.affects[0].length > 0) {
                                                var relativeTo11: Entity;
                                                relativeTo11 = areaVertUp2.relativeTo;
                                                var cy7: Int;
                                                cy7 = relativeTo11.cy;
                                                var cy8: Float;
                                                cy8 = relativeTo11.cy;
                                                var yr4: Float;
                                                yr4 = relativeTo11.yr;
                                                var var288: Float;
                                                var288 = (cy8 + relativeTo11.yr) * 24.0;
                                                var relativeTo12: Entity;
                                                relativeTo12 = areaVertUp2.relativeTo;
                                                var272 = var288 - areaVertUp2.relativeTo.hei * 0.5 + areaVertUp2.y;
                                            } else {
                                                var relativeTo13: Entity;
                                                relativeTo13 = areaVertUp2.relativeTo;
                                                var cy9: Int;
                                                cy9 = relativeTo13.cy;
                                                var cy10: Float;
                                                cy10 = relativeTo13.cy;
                                                var yr5: Float;
                                                yr5 = relativeTo13.yr;
                                                var var301: Float;
                                                var301 = (cy10 + relativeTo13.yr) * 24.0;
                                                var hei3: Float;
                                                hei3 = relativeTo13.hei;
                                                var272 = var301 - relativeTo13.hei * 0.5 + areaVertUp2.y;
                                            }
                                        }
                                        var o1Cy3: Int;
                                        o1Cy3 = o1.cy;
                                        var o1Cy4: Float;
                                        o1Cy4 = o1.cy;
                                        var o1Yr2: Float;
                                        o1Yr2 = o1.yr;
                                        var var312: Float;
                                        var312 = (o1Cy4 + o1.yr) * 24.0;
                                        var o1Hei3: Float;
                                        o1Hei3 = o1.hei;
                                        var var316: Float;
                                        var316 = var312 - o1.hei * 0.5;
                                        var o1Hei4: Float;
                                        o1Hei4 = o1.hei;
                                        var var320: Float;
                                        var320 = var316 + o1.hei * 0.5;
                                        var widPx5: Float;
                                        widPx5 = areaVertUp2.widPx;
                                        var148 = var272 < var320 + areaVertUp2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                    } else {
                                        var148 = false;
                                    }
                                } else {
                                    var var334: Float;
                                    if (areaVertUp2.relativeTo == null) {
                                        var334 = areaVertUp2.x;
                                    } else {
                                        var relativeTo14: Entity;
                                        relativeTo14 = areaVertUp2.relativeTo;
                                        var cx6: Int;
                                        cx6 = relativeTo14.cx;
                                        var cx7: Float;
                                        cx7 = relativeTo14.cx;
                                        var xr4: Float;
                                        xr4 = relativeTo14.xr;
                                        var var341: Float;
                                        var341 = (cx7 + relativeTo14.xr) * 24.0;
                                        var relativeTo15: Entity;
                                        relativeTo15 = areaVertUp2.relativeTo;
                                        var334 = var341 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                                    }
                                    var o1Cx5: Int;
                                    o1Cx5 = o1.cx;
                                    var o1Cx6: Float;
                                    o1Cx6 = o1.cx;
                                    var o1Xr3: Float;
                                    o1Xr3 = o1.xr;
                                    var var352: Float;
                                    var352 = (o1Cx6 + o1.xr) * 24.0;
                                    var o1Radius3: Float;
                                    o1Radius3 = o1.radius;
                                    var var354: Float;
                                    var354 = var352 - o1.radius;
                                    var widPx6: Float;
                                    widPx6 = areaVertUp2.widPx;
                                    var var385: Bool;
                                    if (var334 >= var354 - areaVertUp2.widPx * 0.5) {
                                        var var360: Float;
                                        if (areaVertUp2.relativeTo == null) {
                                            var360 = areaVertUp2.x;
                                        } else {
                                            var relativeTo16: Entity;
                                            relativeTo16 = areaVertUp2.relativeTo;
                                            var cx8: Int;
                                            cx8 = relativeTo16.cx;
                                            var cx9: Float;
                                            cx9 = relativeTo16.cx;
                                            var xr5: Float;
                                            xr5 = relativeTo16.xr;
                                            var var367: Float;
                                            var367 = (cx9 + relativeTo16.xr) * 24.0;
                                            var relativeTo17: Entity;
                                            relativeTo17 = areaVertUp2.relativeTo;
                                            var360 = var367 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                                        }
                                        var o1Cx7: Int;
                                        o1Cx7 = o1.cx;
                                        var o1Cx8: Float;
                                        o1Cx8 = o1.cx;
                                        var o1Xr4: Float;
                                        o1Xr4 = o1.xr;
                                        var var378: Float;
                                        var378 = (o1Cx8 + o1.xr) * 24.0;
                                        var o1Radius4: Float;
                                        o1Radius4 = o1.radius;
                                        var var380: Float;
                                        var380 = var378 + o1.radius;
                                        var widPx7: Float;
                                        widPx7 = areaVertUp2.widPx;
                                        var385 = var360 < var380 + areaVertUp2.widPx * 0.5;
                                    } else {
                                        var385 = false;
                                    }
                                    var var440: Bool;
                                    if (var385) {
                                        var var387: Float;
                                        if (areaVertUp2.relativeTo == null) {
                                            var387 = areaVertUp2.y;
                                        } else {
                                            var relativeTo18: Entity;
                                            relativeTo18 = areaVertUp2.relativeTo;
                                            if (areaVertUp2.relativeTo.affects[0].length > 0) {
                                                var relativeTo19: Entity;
                                                relativeTo19 = areaVertUp2.relativeTo;
                                                var cy11: Int;
                                                cy11 = relativeTo19.cy;
                                                var cy12: Float;
                                                cy12 = relativeTo19.cy;
                                                var yr6: Float;
                                                yr6 = relativeTo19.yr;
                                                var var403: Float;
                                                var403 = (cy12 + relativeTo19.yr) * 24.0;
                                                var relativeTo20: Entity;
                                                relativeTo20 = areaVertUp2.relativeTo;
                                                var387 = var403 - areaVertUp2.relativeTo.hei * 0.5 + areaVertUp2.y;
                                            } else {
                                                var relativeTo21: Entity;
                                                relativeTo21 = areaVertUp2.relativeTo;
                                                var cy13: Int;
                                                cy13 = relativeTo21.cy;
                                                var cy14: Float;
                                                cy14 = relativeTo21.cy;
                                                var yr7: Float;
                                                yr7 = relativeTo21.yr;
                                                var var416: Float;
                                                var416 = (cy14 + relativeTo21.yr) * 24.0;
                                                var hei4: Float;
                                                hei4 = relativeTo21.hei;
                                                var387 = var416 - relativeTo21.hei * 0.5 + areaVertUp2.y;
                                            }
                                        }
                                        var o1Cy5: Int;
                                        o1Cy5 = o1.cy;
                                        var o1Cy6: Float;
                                        o1Cy6 = o1.cy;
                                        var o1Yr3: Float;
                                        o1Yr3 = o1.yr;
                                        var var427: Float;
                                        var427 = (o1Cy6 + o1.yr) * 24.0;
                                        var o1Hei5: Float;
                                        o1Hei5 = o1.hei;
                                        var var431: Float;
                                        var431 = var427 - o1.hei * 0.5;
                                        var o1Hei6: Float;
                                        o1Hei6 = o1.hei;
                                        var var435: Float;
                                        var435 = var431 - o1.hei * 0.5;
                                        var heiPx2: Float;
                                        heiPx2 = areaVertUp2.heiPx;
                                        var440 = var387 >= var435 - areaVertUp2.heiPx * 0.5;
                                    } else {
                                        var440 = false;
                                    }
                                    if (var440) {
                                        var var442: Float;
                                        if (areaVertUp2.relativeTo == null) {
                                            var442 = areaVertUp2.y;
                                        } else {
                                            var relativeTo22: Entity;
                                            relativeTo22 = areaVertUp2.relativeTo;
                                            if (areaVertUp2.relativeTo.affects[0].length > 0) {
                                                var relativeTo23: Entity;
                                                relativeTo23 = areaVertUp2.relativeTo;
                                                var cy15: Int;
                                                cy15 = relativeTo23.cy;
                                                var cy16: Float;
                                                cy16 = relativeTo23.cy;
                                                var yr8: Float;
                                                yr8 = relativeTo23.yr;
                                                var var458: Float;
                                                var458 = (cy16 + relativeTo23.yr) * 24.0;
                                                var relativeTo24: Entity;
                                                relativeTo24 = areaVertUp2.relativeTo;
                                                var442 = var458 - areaVertUp2.relativeTo.hei * 0.5 + areaVertUp2.y;
                                            } else {
                                                var relativeTo25: Entity;
                                                relativeTo25 = areaVertUp2.relativeTo;
                                                var cy17: Int;
                                                cy17 = relativeTo25.cy;
                                                var cy18: Float;
                                                cy18 = relativeTo25.cy;
                                                var yr9: Float;
                                                yr9 = relativeTo25.yr;
                                                var var471: Float;
                                                var471 = (cy18 + relativeTo25.yr) * 24.0;
                                                var hei5: Float;
                                                hei5 = relativeTo25.hei;
                                                var442 = var471 - relativeTo25.hei * 0.5 + areaVertUp2.y;
                                            }
                                        }
                                        var o1Cy7: Int;
                                        o1Cy7 = o1.cy;
                                        var o1Cy8: Float;
                                        o1Cy8 = o1.cy;
                                        var o1Yr4: Float;
                                        o1Yr4 = o1.yr;
                                        var var482: Float;
                                        var482 = (o1Cy8 + o1.yr) * 24.0;
                                        var o1Hei7: Float;
                                        o1Hei7 = o1.hei;
                                        var var486: Float;
                                        var486 = var482 - o1.hei * 0.5;
                                        var o1Hei8: Float;
                                        o1Hei8 = o1.hei;
                                        var var490: Float;
                                        var490 = var486 + o1.hei * 0.5;
                                        var heiPx3: Float;
                                        heiPx3 = areaVertUp2.heiPx;
                                        var148 = var442 < var490 + areaVertUp2.heiPx * 0.5;
                                    } else {
                                        var148 = false;
                                    }
                                }
                            } else {
                                if (areaVertUp2.isCircle) {
                                    var var500: Float;
                                    if (areaVertUp2.relativeTo == null) {
                                        var500 = areaVertUp2.x;
                                    } else {
                                        var relativeTo26: Entity;
                                        relativeTo26 = areaVertUp2.relativeTo;
                                        var cx10: Int;
                                        cx10 = relativeTo26.cx;
                                        var cx11: Float;
                                        cx11 = relativeTo26.cx;
                                        var xr6: Float;
                                        xr6 = relativeTo26.xr;
                                        var var505: Float;
                                        var505 = cx11 + relativeTo26.xr;
                                        var relativeTo27: Entity;
                                        relativeTo27 = areaVertUp2.relativeTo;
                                        var500 = var505 * 24.0 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                                    }
                                    var var516: Float;
                                    if (areaVertUp2.relativeTo == null) {
                                        var516 = areaVertUp2.y;
                                    } else {
                                        var relativeTo28: Entity;
                                        relativeTo28 = areaVertUp2.relativeTo;
                                        if (areaVertUp2.relativeTo.affects[0].length > 0) {
                                            var relativeTo29: Entity;
                                            relativeTo29 = areaVertUp2.relativeTo;
                                            var cy19: Int;
                                            cy19 = relativeTo29.cy;
                                            var cy20: Float;
                                            cy20 = relativeTo29.cy;
                                            var yr10: Float;
                                            yr10 = relativeTo29.yr;
                                            var var530: Float;
                                            var530 = cy20 + relativeTo29.yr;
                                            var relativeTo30: Entity;
                                            relativeTo30 = areaVertUp2.relativeTo;
                                            var516 = var530 * 24.0 - areaVertUp2.relativeTo.hei * 0.5 + areaVertUp2.y;
                                        } else {
                                            var relativeTo31: Entity;
                                            relativeTo31 = areaVertUp2.relativeTo;
                                            var cy21: Int;
                                            cy21 = relativeTo31.cy;
                                            var cy22: Float;
                                            cy22 = relativeTo31.cy;
                                            var yr11: Float;
                                            yr11 = relativeTo31.yr;
                                            var var544: Float;
                                            var544 = cy22 + relativeTo31.yr;
                                            var hei6: Float;
                                            hei6 = relativeTo31.hei;
                                            var516 = var544 * 24.0 - relativeTo31.hei * 0.5 + areaVertUp2.y;
                                        }
                                    }
                                    var o1Cx9: Int;
                                    o1Cx9 = o1.cx;
                                    var o1Cx10: Float;
                                    o1Cx10 = o1.cx;
                                    var o1Xr5: Float;
                                    o1Xr5 = o1.xr;
                                    var var558: Float;
                                    var558 = (o1Cx10 + o1.xr) * 24.0;
                                    var o1Cy9: Int;
                                    o1Cy9 = o1.cy;
                                    var o1Cy10: Float;
                                    o1Cy10 = o1.cy;
                                    var o1Yr5: Float;
                                    o1Yr5 = o1.yr;
                                    var var564: Float;
                                    var564 = (o1Cy10 + o1.yr) * 24.0;
                                    var o1Hei9: Float;
                                    o1Hei9 = o1.hei;
                                    var var568: Float;
                                    var568 = var564 - o1.hei * 0.5;
                                    var widPx8: Float;
                                    widPx8 = areaVertUp2.widPx;
                                    var var581: Float;
                                    var581 = areaVertUp2.widPx / 24.0 * 24.0 * 0.5;
                                    var o1Radius5: Float;
                                    o1Radius5 = o1.radius;
                                    var var583: Float;
                                    var583 = var581 + o1.radius;
                                    var widPx9: Float;
                                    widPx9 = areaVertUp2.widPx;
                                    var var585: Float;
                                    var585 = areaVertUp2.widPx / 24.0;
                                    var o1Radius6: Float;
                                    o1Radius6 = o1.radius;
                                    var148 = (var500 - var558) * (var500 - var558) + (var516 - var568) * (var516 - var568) <= var583 * (var585 * 24.0 * 0.5 + o1.radius);
                                } else {
                                    var var596: Float;
                                    if (areaVertUp2.relativeTo == null) {
                                        var596 = areaVertUp2.x;
                                    } else {
                                        var relativeTo32: Entity;
                                        relativeTo32 = areaVertUp2.relativeTo;
                                        var cx12: Int;
                                        cx12 = relativeTo32.cx;
                                        var cx13: Float;
                                        cx13 = relativeTo32.cx;
                                        var xr7: Float;
                                        xr7 = relativeTo32.xr;
                                        var var601: Float;
                                        var601 = cx13 + relativeTo32.xr;
                                        var relativeTo33: Entity;
                                        relativeTo33 = areaVertUp2.relativeTo;
                                        var596 = var601 * 24.0 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                                    }
                                    var o1Cx11: Int;
                                    o1Cx11 = o1.cx;
                                    var o1Cx12: Float;
                                    o1Cx12 = o1.cx;
                                    var o1Xr6: Float;
                                    o1Xr6 = o1.xr;
                                    var var615: Float;
                                    var615 = (o1Cx12 + o1.xr) * 24.0;
                                    var widPx10: Float;
                                    widPx10 = areaVertUp2.widPx;
                                    var var619: Float;
                                    var619 = var596 - areaVertUp2.widPx * 0.5;
                                    var o1Radius7: Float;
                                    o1Radius7 = o1.radius;
                                    var var654: Bool;
                                    if (var615 >= var619 - o1.radius * 0.75) {
                                        var var626: Float;
                                        if (areaVertUp2.relativeTo == null) {
                                            var626 = areaVertUp2.x;
                                        } else {
                                            var relativeTo34: Entity;
                                            relativeTo34 = areaVertUp2.relativeTo;
                                            var cx14: Int;
                                            cx14 = relativeTo34.cx;
                                            var cx15: Float;
                                            cx15 = relativeTo34.cx;
                                            var xr8: Float;
                                            xr8 = relativeTo34.xr;
                                            var var631: Float;
                                            var631 = cx15 + relativeTo34.xr;
                                            var relativeTo35: Entity;
                                            relativeTo35 = areaVertUp2.relativeTo;
                                            var626 = var631 * 24.0 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                                        }
                                        var o1Cx13: Int;
                                        o1Cx13 = o1.cx;
                                        var o1Cx14: Float;
                                        o1Cx14 = o1.cx;
                                        var o1Xr7: Float;
                                        o1Xr7 = o1.xr;
                                        var var643: Float;
                                        var643 = o1Cx14 + o1.xr;
                                        var widPx11: Float;
                                        widPx11 = areaVertUp2.widPx;
                                        var var649: Float;
                                        var649 = var626 + areaVertUp2.widPx * 0.5;
                                        var o1Radius8: Float;
                                        o1Radius8 = o1.radius;
                                        var654 = var643 * 24.0 < var649 + o1.radius * 0.75;
                                    } else {
                                        var654 = false;
                                    }
                                    var var712: Bool;
                                    if (var654) {
                                        var var657: Float;
                                        if (areaVertUp2.relativeTo == null) {
                                            var657 = areaVertUp2.y;
                                        } else {
                                            var relativeTo36: Entity;
                                            relativeTo36 = areaVertUp2.relativeTo;
                                            if (areaVertUp2.relativeTo.affects[0].length > 0) {
                                                var relativeTo37: Entity;
                                                relativeTo37 = areaVertUp2.relativeTo;
                                                var cy23: Int;
                                                cy23 = relativeTo37.cy;
                                                var cy24: Float;
                                                cy24 = relativeTo37.cy;
                                                var yr12: Float;
                                                yr12 = relativeTo37.yr;
                                                var var671: Float;
                                                var671 = cy24 + relativeTo37.yr;
                                                var relativeTo38: Entity;
                                                relativeTo38 = areaVertUp2.relativeTo;
                                                var657 = var671 * 24.0 - areaVertUp2.relativeTo.hei * 0.5 + areaVertUp2.y;
                                            } else {
                                                var relativeTo39: Entity;
                                                relativeTo39 = areaVertUp2.relativeTo;
                                                var cy25: Int;
                                                cy25 = relativeTo39.cy;
                                                var cy26: Float;
                                                cy26 = relativeTo39.cy;
                                                var yr13: Float;
                                                yr13 = relativeTo39.yr;
                                                var var685: Float;
                                                var685 = cy26 + relativeTo39.yr;
                                                var hei7: Float;
                                                hei7 = relativeTo39.hei;
                                                var657 = var685 * 24.0 - relativeTo39.hei * 0.5 + areaVertUp2.y;
                                            }
                                        }
                                        var o1Cy11: Int;
                                        o1Cy11 = o1.cy;
                                        var o1Cy12: Float;
                                        o1Cy12 = o1.cy;
                                        var o1Yr6: Float;
                                        o1Yr6 = o1.yr;
                                        var var699: Float;
                                        var699 = (o1Cy12 + o1.yr) * 24.0;
                                        var o1Hei10: Float;
                                        o1Hei10 = o1.hei;
                                        var var703: Float;
                                        var703 = var699 - o1.hei * 0.5;
                                        var heiPx4: Float;
                                        heiPx4 = areaVertUp2.heiPx;
                                        var var707: Float;
                                        var707 = var657 - areaVertUp2.heiPx * 0.5;
                                        var o1Radius9: Float;
                                        o1Radius9 = o1.radius;
                                        var712 = var703 >= var707 - o1.radius * 0.75;
                                    } else {
                                        var712 = false;
                                    }
                                    if (var712) {
                                        var var715: Float;
                                        if (areaVertUp2.relativeTo == null) {
                                            var715 = areaVertUp2.y;
                                        } else {
                                            var relativeTo40: Entity;
                                            relativeTo40 = areaVertUp2.relativeTo;
                                            if (areaVertUp2.relativeTo.affects[0].length > 0) {
                                                var relativeTo41: Entity;
                                                relativeTo41 = areaVertUp2.relativeTo;
                                                var cy27: Int;
                                                cy27 = relativeTo41.cy;
                                                var cy28: Float;
                                                cy28 = relativeTo41.cy;
                                                var yr14: Float;
                                                yr14 = relativeTo41.yr;
                                                var var729: Float;
                                                var729 = cy28 + relativeTo41.yr;
                                                var relativeTo42: Entity;
                                                relativeTo42 = areaVertUp2.relativeTo;
                                                var715 = var729 * 24.0 - areaVertUp2.relativeTo.hei * 0.5 + areaVertUp2.y;
                                            } else {
                                                var relativeTo43: Entity;
                                                relativeTo43 = areaVertUp2.relativeTo;
                                                var cy29: Int;
                                                cy29 = relativeTo43.cy;
                                                var cy30: Float;
                                                cy30 = relativeTo43.cy;
                                                var yr15: Float;
                                                yr15 = relativeTo43.yr;
                                                var var743: Float;
                                                var743 = cy30 + relativeTo43.yr;
                                                var hei8: Float;
                                                hei8 = relativeTo43.hei;
                                                var715 = var743 * 24.0 - relativeTo43.hei * 0.5 + areaVertUp2.y;
                                            }
                                        }
                                        var o1Cy13: Int;
                                        o1Cy13 = o1.cy;
                                        var o1Cy14: Float;
                                        o1Cy14 = o1.cy;
                                        var o1Yr7: Float;
                                        o1Yr7 = o1.yr;
                                        var var757: Float;
                                        var757 = (o1Cy14 + o1.yr) * 24.0;
                                        var o1Hei11: Float;
                                        o1Hei11 = o1.hei;
                                        var var761: Float;
                                        var761 = var757 - o1.hei * 0.5;
                                        var heiPx5: Float;
                                        heiPx5 = areaVertUp2.heiPx;
                                        var var765: Float;
                                        var765 = var715 + areaVertUp2.heiPx * 0.5;
                                        var o1Radius10: Float;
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
                    var var1380: Bool;
                    if (var148) {
                        var is2: Bool;
                        is2 = Std.is(o1, en.inter.Door);
                        var var796: Bool;
                        if (!is2 && !Std.is(o1, en.active.EtheralDoorSocle)) {
                            var796 = false;
                        } else {
                            var var778: LevelMap;
                            if (this._level == null) {
                                var778 = null;
                            } else {
                                var778 = this._level.map;
                            }
                            var o1Cx15: Int;
                            o1Cx15 = o1.cx;
                            var o1Cy15: Int;
                            o1Cy15 = o1.cy;
                            if (o1Cx15 >= 0 && o1Cx15 < var778.wid && o1Cy15 >= 0 && o1Cy15 < var778.hei) {
                                var wid4: Int;
                                wid4 = var778.wid;
                                var796 = var778.collisions[o1Cx15 + o1Cy15 * var778.wid] & 1 != 0;
                            } else {
                                var796 = true;
                            }
                        }
                        var var809: Bool;
                        if (var796) {
                            var o1Cx16: Int;
                            o1Cx16 = o1.cx;
                            var var799: Int;
                            var799 = o1.cx - 1;
                            var o1Cy16: Int;
                            o1Cy16 = o1.cy;
                            var809 = this.sightCheckCase(var799, o1.cy, false, null) || this.sightCheckCase(o1.cx + 1, o1.cy, false, null);
                        } else {
                            var cx16: Int;
                            cx16 = this.cx;
                            var cx17: Float;
                            cx17 = this.cx;
                            var xr9: Float;
                            xr9 = this.xr;
                            var var818: Int;
                            var818 = Std.int((cx17 + this.xr) * 24.0 / 24.0);
                            var cy31: Int;
                            cy31 = this.cy;
                            var cy32: Float;
                            cy32 = this.cy;
                            var yr16: Float;
                            yr16 = this.yr;
                            var var824: Float;
                            var824 = (cy32 + this.yr) * 24.0;
                            var hei9: Float;
                            hei9 = this.hei;
                            var var831: Int;
                            var831 = Std.int((var824 - this.hei * 0.5) / 24.0);
                            var o1Cx17: Int;
                            o1Cx17 = o1.cx;
                            var o1Cx18: Float;
                            o1Cx18 = o1.cx;
                            var o1Xr8: Float;
                            o1Xr8 = o1.xr;
                            var var840: Int;
                            var840 = Std.int((o1Cx18 + o1.xr) * 24.0 / 24.0);
                            var o1Cy17: Int;
                            o1Cy17 = o1.cy;
                            var o1Cy18: Float;
                            o1Cy18 = o1.cy;
                            var o1Yr8: Float;
                            o1Yr8 = o1.yr;
                            var var846: Float;
                            var846 = (o1Cy18 + o1.yr) * 24.0;
                            var o1Hei12: Float;
                            o1Hei12 = o1.hei;
                            var var853: Int;
                            var853 = Std.int((var846 - o1.hei * 0.5) / 24.0);
                            if (null != null) {
                                var var854: Int;
                                var854 = var818;
                                var var855: Int;
                                var855 = var831;
                                var var856: Int;
                                var856 = var840;
                                var var17: Int;
                                var17 = var853;
                                var var858: LevelMap;
                                if (this._level == null) {
                                    var858 = null;
                                } else {
                                    var858 = this._level.map;
                                }
                                var var51: LevelMap;
                                var var896: Array<Int>;
                                var var897: Int;
                                var var899: Int;
                                var var901: Int;
                                var var62: Bool;
                                if (var818 >= 0 && var818 < var858.wid && var831 >= 0 && var831 < var858.hei) {
                                    var var877: Bool;
                                    if (var818 >= 0 && var818 < var858.wid && var831 >= 0 && var831 < var858.hei) {
                                        var wid2: Int;
                                        wid2 = var858.wid;
                                        var877 = var858.collisions[var818 + var831 * var858.wid] & 1 != 0;
                                    } else {
                                        var877 = true;
                                    }
                                    if (var877) {
                                        var wid5: Int;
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
                                var var64: Bool;
                                if (!var62) {
                                    var var944: LevelMap;
                                    if (this._level == null) {
                                        var944 = null;
                                    } else {
                                        var944 = this._level.map;
                                    }
                                    var var946: Int;
                                    var946 = cast(null, Int);
                                    var wid6: Int;
                                    wid6 = var944.wid;
                                    var var949: Int;
                                    var949 = var818 + var831 * var944.wid;
                                    if (var949 >= var944.fastSpots.length) {
                                        var64 = false;
                                    } else {
                                        var fastSpots2: Array<SpotFlags>;
                                        fastSpots2 = cast var944.fastSpots;
                                        var var65: SpotFlags;
                                        var65 = var944.fastSpots[var949];
                                        if (var65 != null) {
                                            var var957: Int;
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
                                var var1073: Bool;
                                if (var64) {
                                    var var963: LevelMap;
                                    if (this._level == null) {
                                        var963 = null;
                                    } else {
                                        var963 = this._level.map;
                                    }
                                    var var60: LevelMap;
                                    var var1004: Array<Int>;
                                    var var1005: Int;
                                    var var1007: Int;
                                    var var1009: Int;
                                    var var66: Bool;
                                    if (var840 >= 0 && var840 < var963.wid && var853 >= 0 && var853 < var963.hei) {
                                        var var985: Bool;
                                        if (var840 >= 0 && var840 < var963.wid && var853 >= 0 && var853 < var963.hei) {
                                            var wid7: Int;
                                            wid7 = var963.wid;
                                            var985 = var963.collisions[var840 + var853 * var963.wid] & 1 != 0;
                                        } else {
                                            var985 = true;
                                        }
                                        if (var985) {
                                            var wid8: Int;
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
                                    var var67: Bool;
                                    if (!var66) {
                                        var var1054: LevelMap;
                                        if (this._level == null) {
                                            var1054 = null;
                                        } else {
                                            var1054 = this._level.map;
                                        }
                                        var var1056: Int;
                                        var1056 = cast(null, Int);
                                        var wid9: Int;
                                        wid9 = var1054.wid;
                                        var var1059: Int;
                                        var1059 = var840 + var853 * var1054.wid;
                                        if (var1059 >= var1054.fastSpots.length) {
                                            var67 = false;
                                        } else {
                                            var fastSpots3: Array<SpotFlags>;
                                            fastSpots3 = cast var1054.fastSpots;
                                            var var1064: SpotFlags;
                                            var1064 = var1054.fastSpots[var1059];
                                            if (var1064 != null) {
                                                var var1068: Int;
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
                                    var var1076: Int;
                                    var1076 = var853 - var831;
                                    var var1077: Int;
                                    var1077 = var840 - var818;
                                    var var1079: Int;
                                    var1079 = (var1076 < 0 ? -var1076 : var1076);
                                    var var1081: Int;
                                    var1081 = (var1077 < 0 ? -var1077 : var1077);
                                    var var1082: Bool;
                                    var1082 = var1079 > var1081;
                                    if (var1079 > var1081) {
                                        var854 = var831;
                                        var855 = var818;
                                        var856 = var853;
                                        var17 = var840;
                                    }
                                    if (var856 < var854) {
                                        var var1083: Int;
                                        var1083 = var854;
                                        var854 = var856;
                                        var856 = var1083;
                                        var var1084: Int;
                                        var1084 = var855;
                                        var855 = var17;
                                        var17 = var1084;
                                    }
                                    var var1085: Int;
                                    var1085 = var856 - var854;
                                    var var1086: Int;
                                    var1086 = var17 - var855;
                                    var var1088: Int;
                                    var1088 = Math.floor((var17 - var855 < 0 ? -var1086 : var1086));
                                    var var1092: Int;
                                    var1092 = Math.floor(var1085 / 2.0);
                                    var var71: Int;
                                    var71 = var855;
                                    var var72: Int;
                                    var72 = (var855 < var17 ? 1 : -1);
                                    var var1093: Bool;
                                    var1093 = true;
                                    if (var1082) {
                                        var var74: Int;
                                        var74 = var856 + 1;
                                        for (var1094 in var854...var74) {
                                            var var1096: LevelMap;
                                            if (this._level == null) {
                                                var1096 = null;
                                            } else {
                                                var1096 = this._level.map;
                                            }
                                            var var1129: LevelMap;
                                            var var1135: Array<Int>;
                                            var var1136: Int;
                                            var var1138: Int;
                                            var var1140: Int;
                                            var var80: Bool;
                                            if (var71 >= 0 && var71 < var1096.wid && var1094 >= 0 && var1094 < var1096.hei) {
                                                var var1115: Bool;
                                                if (var71 >= 0 && var71 < var1096.wid && var1094 >= 0 && var1094 < var1096.hei) {
                                                    var wid3: Int;
                                                    wid3 = var1096.wid;
                                                    var1115 = var1096.collisions[var71 + var1094 * var1096.wid] & 1 != 0;
                                                } else {
                                                    var1115 = true;
                                                }
                                                if (var1115) {
                                                    var wid10: Int;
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
                                            var var82: Bool;
                                            if (!var80) {
                                                var var1183: LevelMap;
                                                if (this._level == null) {
                                                    var1183 = null;
                                                } else {
                                                    var1183 = this._level.map;
                                                }
                                                var var1185: Int;
                                                var1185 = cast(null, Int);
                                                var wid11: Int;
                                                wid11 = var1183.wid;
                                                var var1188: Int;
                                                var1188 = var71 + var1094 * var1183.wid;
                                                if (var1188 >= var1183.fastSpots.length) {
                                                    var82 = false;
                                                } else {
                                                    var fastSpots4: Array<SpotFlags>;
                                                    fastSpots4 = cast var1183.fastSpots;
                                                    var var1193: SpotFlags;
                                                    var1193 = var1183.fastSpots[var1188];
                                                    if (var1193 != null) {
                                                        var var1197: Int;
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
                                            var var1203: Int;
                                            var1203 = var1092 - var1088;
                                            var1092 = var1203;
                                            if (var1203 < 0) {
                                                var71 += var72;
                                                var1092 += var1085;
                                            }
                                        }
                                    } else {
                                        var var1209: Int;
                                        var1209 = var856 + 1;
                                        for (var1210 in var854...var1209) {
                                            var var1212: LevelMap;
                                            if (this._level == null) {
                                                var1212 = null;
                                            } else {
                                                var1212 = this._level.map;
                                            }
                                            var var1248: LevelMap;
                                            var var1254: Array<Int>;
                                            var var1255: Int;
                                            var var1257: Int;
                                            var var1259: Int;
                                            var var1303: Bool;
                                            if (var1210 >= 0 && var1210 < var1212.wid && var71 >= 0 && var71 < var1212.hei) {
                                                var var1234: Bool;
                                                if (var1210 >= 0 && var1210 < var1212.wid && var71 >= 0 && var71 < var1212.hei) {
                                                    var wid12: Int;
                                                    wid12 = var1212.wid;
                                                    var1234 = var1212.collisions[var1210 + var71 * var1212.wid] & 1 != 0;
                                                } else {
                                                    var1234 = true;
                                                }
                                                if (var1234) {
                                                    var wid13: Int;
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
                                            var var1313: Bool;
                                            if (!var1303) {
                                                var var1305: LevelMap;
                                                if (this._level == null) {
                                                    var1305 = null;
                                                } else {
                                                    var1305 = this._level.map;
                                                }
                                                var var1307: Int;
                                                var1307 = cast(null, Int);
                                                var wid14: Int;
                                                wid14 = var1305.wid;
                                                var var1310: Int;
                                                var1310 = var1210 + var71 * var1305.wid;
                                                if (var1310 >= var1305.fastSpots.length) {
                                                    var1313 = false;
                                                } else {
                                                    var fastSpots5: Array<SpotFlags>;
                                                    fastSpots5 = cast var1305.fastSpots;
                                                    var var1316: SpotFlags;
                                                    var1316 = var1305.fastSpots[var1310];
                                                    if (var1316 != null) {
                                                        var var1320: Int;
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
                                            var var1326: Int;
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
                                var var1330: Int;
                                var1330 = var818;
                                var var1331: Int;
                                var1331 = var831;
                                var var1332: Int;
                                var1332 = var840;
                                var var1333: Int;
                                var1333 = var853;
                                var var83: ((Int, Int) -> Bool);
                                if (false) {
                                    var83 = this.isPositionEmptyWithoutOneWay;
                                } else {
                                    var83 = this.isPositionEmpty;
                                }
                                if (var83(var818, var831) && var83(var840, var853)) {
                                    var var1337: Int;
                                    var1337 = var853 - var831;
                                    var var1338: Int;
                                    var1338 = var840 - var818;
                                    var var1340: Int;
                                    var1340 = (var1337 < 0 ? -var1337 : var1337);
                                    var var1342: Int;
                                    var1342 = (var1338 < 0 ? -var1338 : var1338);
                                    var var1343: Bool;
                                    var1343 = var1340 > var1342;
                                    if (var1340 > var1342) {
                                        var1330 = var831;
                                        var1331 = var818;
                                        var1332 = var853;
                                        var1333 = var840;
                                    }
                                    if (var1332 < var1330) {
                                        var var1344: Int;
                                        var1344 = var1330;
                                        var1330 = var1332;
                                        var1332 = var1344;
                                        var var1345: Int;
                                        var1345 = var1331;
                                        var1331 = var1333;
                                        var1333 = var1345;
                                    }
                                    var var1346: Int;
                                    var1346 = var1332 - var1330;
                                    var var1347: Int;
                                    var1347 = var1333 - var1331;
                                    var var1351: Int;
                                    var1351 = Math.floor((var1333 - var1331 < 0 ? -var1347 : var1347));
                                    var var1355: Int;
                                    var1355 = Math.floor(var1346 / 2.0);
                                    var var1356: Int;
                                    var1356 = var1331;
                                    var var1357: Int;
                                    var1357 = (var1331 < var1333 ? 1 : -1);
                                    var var1358: Bool;
                                    var1358 = true;
                                    if (var1343) {
                                        var var1361: Int;
                                        var1361 = var1332 + 1;
                                        for (var1362 in var1330...var1361) {
                                            var var1363: Bool;
                                            var1363 = var83(var1356, var1362);
                                            if (!var1363) {
                                                var1358 = false;
                                                break;
                                            }
                                            var var1365: Int;
                                            var1365 = var1355 - var1351;
                                            var1355 = var1365;
                                            if (var1365 < 0) {
                                                var1356 += var1357;
                                                var1355 += var1346;
                                            }
                                        }
                                    } else {
                                        var var1371: Int;
                                        var1371 = var1332 + 1;
                                        for (var1372 in var1330...var1371) {
                                            var var1373: Bool;
                                            var1373 = var83(var1372, var1356);
                                            if (!var1373) {
                                                var1358 = false;
                                                break;
                                            }
                                            var var1375: Int;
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
                    var var1425: Bool;
                    if (var1380) {
                        var is3: Bool;
                        is3 = Std.is(o1, en.inter.Door);
                        var var1409: Bool;
                        if (!is3 && !Std.is(o1, en.active.EtheralDoorSocle)) {
                            var1409 = false;
                        } else {
                            var var1389: LevelMap;
                            if (this._level == null) {
                                var1389 = null;
                            } else {
                                var1389 = this._level.map;
                            }
                            var o1Cx19: Int;
                            o1Cx19 = o1.cx;
                            var o1Cy19: Int;
                            o1Cy19 = o1.cy;
                            if (o1Cx19 >= 0 && o1Cx19 < var1389.wid && o1Cy19 >= 0 && o1Cy19 < var1389.hei) {
                                var wid15: Int;
                                wid15 = var1389.wid;
                                var1409 = var1389.collisions[o1Cx19 + o1Cy19 * var1389.wid] & 1 != 0;
                            } else {
                                var1409 = true;
                            }
                        }
                        if (var1409) {
                            var o1Cx20: Int;
                            o1Cx20 = o1.cx;
                            var var1412: Int;
                            var1412 = o1.cx - 1;
                            var o1Cy20: Int;
                            o1Cy20 = o1.cy;
                            var1425 = this.sightCheckCase(var1412, o1.cy, false, null) || this.sightCheckCase(o1.cx + 1, o1.cy, false, null);
                        } else {
                            var cx18: Int;
                            cx18 = this.cx;
                            var cx19: Float;
                            cx19 = this.cx;
                            var xr10: Float;
                            xr10 = this.xr;
                            var var1434: Int;
                            var1434 = Std.int((cx19 + this.xr) * 24.0 / 24.0);
                            var cy33: Int;
                            cy33 = this.cy;
                            var cy34: Float;
                            cy34 = this.cy;
                            var yr17: Float;
                            yr17 = this.yr;
                            var var1440: Float;
                            var1440 = (cy34 + this.yr) * 24.0;
                            var hei10: Float;
                            hei10 = this.hei;
                            var var1447: Int;
                            var1447 = Std.int((var1440 - this.hei * 0.5) / 24.0);
                            var o1Cx21: Int;
                            o1Cx21 = o1.cx;
                            var o1Cx22: Float;
                            o1Cx22 = o1.cx;
                            var o1Xr9: Float;
                            o1Xr9 = o1.xr;
                            var var1456: Int;
                            var1456 = Std.int((o1Cx22 + o1.xr) * 24.0 / 24.0);
                            var o1Cy21: Int;
                            o1Cy21 = o1.cy;
                            var o1Cy22: Float;
                            o1Cy22 = o1.cy;
                            var o1Yr9: Float;
                            o1Yr9 = o1.yr;
                            var var1462: Float;
                            var1462 = (o1Cy22 + o1.yr) * 24.0;
                            var o1Hei13: Float;
                            o1Hei13 = o1.hei;
                            var var1469: Int;
                            var1469 = Std.int((var1462 - o1.hei * 0.5) / 24.0);
                            if (null != null) {
                                var var1470: Int;
                                var1470 = var1434;
                                var var1471: Int;
                                var1471 = var1447;
                                var var1472: Int;
                                var1472 = var1456;
                                var var1473: Int;
                                var1473 = var1469;
                                var var1475: LevelMap;
                                if (this._level == null) {
                                    var1475 = null;
                                } else {
                                    var1475 = this._level.map;
                                }
                                var var1511: LevelMap;
                                var var1517: Array<Int>;
                                var var1518: Int;
                                var var1520: Int;
                                var var1522: Int;
                                var var1566: Bool;
                                if (var1434 >= 0 && var1434 < var1475.wid && var1447 >= 0 && var1447 < var1475.hei) {
                                    var var1497: Bool;
                                    if (var1434 >= 0 && var1434 < var1475.wid && var1447 >= 0 && var1447 < var1475.hei) {
                                        var wid16: Int;
                                        wid16 = var1475.wid;
                                        var1497 = var1475.collisions[var1434 + var1447 * var1475.wid] & 1 != 0;
                                    } else {
                                        var1497 = true;
                                    }
                                    if (var1497) {
                                        var wid17: Int;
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
                                var var1576: Bool;
                                if (!var1566) {
                                    var var1568: LevelMap;
                                    if (this._level == null) {
                                        var1568 = null;
                                    } else {
                                        var1568 = this._level.map;
                                    }
                                    var var1570: Int;
                                    var1570 = cast(null, Int);
                                    var wid18: Int;
                                    wid18 = var1568.wid;
                                    var var1573: Int;
                                    var1573 = var1434 + var1447 * var1568.wid;
                                    if (var1573 >= var1568.fastSpots.length) {
                                        var1576 = false;
                                    } else {
                                        var fastSpots6: Array<SpotFlags>;
                                        fastSpots6 = cast var1568.fastSpots;
                                        var var1579: SpotFlags;
                                        var1579 = var1568.fastSpots[var1573];
                                        if (var1579 != null) {
                                            var var1583: Int;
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
                                var var1703: Bool;
                                if (var1576) {
                                    var var1589: LevelMap;
                                    if (this._level == null) {
                                        var1589 = null;
                                    } else {
                                        var1589 = this._level.map;
                                    }
                                    var var1625: LevelMap;
                                    var var1631: Array<Int>;
                                    var var1632: Int;
                                    var var1634: Int;
                                    var var1636: Int;
                                    var var1680: Bool;
                                    if (var1456 >= 0 && var1456 < var1589.wid && var1469 >= 0 && var1469 < var1589.hei) {
                                        var var1611: Bool;
                                        if (var1456 >= 0 && var1456 < var1589.wid && var1469 >= 0 && var1469 < var1589.hei) {
                                            var wid19: Int;
                                            wid19 = var1589.wid;
                                            var1611 = var1589.collisions[var1456 + var1469 * var1589.wid] & 1 != 0;
                                        } else {
                                            var1611 = true;
                                        }
                                        if (var1611) {
                                            var wid20: Int;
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
                                    var var1690: Bool;
                                    if (!var1680) {
                                        var var1682: LevelMap;
                                        if (this._level == null) {
                                            var1682 = null;
                                        } else {
                                            var1682 = this._level.map;
                                        }
                                        var var1684: Int;
                                        var1684 = cast(null, Int);
                                        var wid21: Int;
                                        wid21 = var1682.wid;
                                        var var1687: Int;
                                        var1687 = var1456 + var1469 * var1682.wid;
                                        if (var1687 >= var1682.fastSpots.length) {
                                            var1690 = false;
                                        } else {
                                            var fastSpots7: Array<SpotFlags>;
                                            fastSpots7 = cast var1682.fastSpots;
                                            var var1693: SpotFlags;
                                            var1693 = var1682.fastSpots[var1687];
                                            if (var1693 != null) {
                                                var var1697: Int;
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
                                    var var1706: Int;
                                    var1706 = var1469 - var1447;
                                    var var1707: Int;
                                    var1707 = var1456 - var1434;
                                    var var1709: Int;
                                    var1709 = (var1706 < 0 ? -var1706 : var1706);
                                    var var1711: Int;
                                    var1711 = (var1707 < 0 ? -var1707 : var1707);
                                    var var1712: Bool;
                                    var1712 = var1709 > var1711;
                                    if (var1709 > var1711) {
                                        var1470 = var1447;
                                        var1471 = var1434;
                                        var1472 = var1469;
                                        var1473 = var1456;
                                    }
                                    if (var1472 < var1470) {
                                        var var1713: Int;
                                        var1713 = var1470;
                                        var1470 = var1472;
                                        var1472 = var1713;
                                        var var1714: Int;
                                        var1714 = var1471;
                                        var1471 = var1473;
                                        var1473 = var1714;
                                    }
                                    var var1715: Int;
                                    var1715 = var1472 - var1470;
                                    var var1716: Int;
                                    var1716 = var1473 - var1471;
                                    var var1720: Int;
                                    var1720 = Math.floor((var1473 - var1471 < 0 ? -var1716 : var1716));
                                    var var1724: Int;
                                    var1724 = Math.floor(var1715 / 2.0);
                                    var var1725: Int;
                                    var1725 = var1471;
                                    var var1726: Int;
                                    var1726 = (var1471 < var1473 ? 1 : -1);
                                    var var1727: Bool;
                                    var1727 = true;
                                    if (var1712) {
                                        var var1730: Int;
                                        var1730 = var1472 + 1;
                                        for (var1731 in var1470...var1730) {
                                            var var1733: LevelMap;
                                            if (this._level == null) {
                                                var1733 = null;
                                            } else {
                                                var1733 = this._level.map;
                                            }
                                            var var1769: LevelMap;
                                            var var1775: Array<Int>;
                                            var var1776: Int;
                                            var var1778: Int;
                                            var var1780: Int;
                                            var var1824: Bool;
                                            if (var1725 >= 0 && var1725 < var1733.wid && var1731 >= 0 && var1731 < var1733.hei) {
                                                var var1755: Bool;
                                                if (var1725 >= 0 && var1725 < var1733.wid && var1731 >= 0 && var1731 < var1733.hei) {
                                                    var wid22: Int;
                                                    wid22 = var1733.wid;
                                                    var1755 = var1733.collisions[var1725 + var1731 * var1733.wid] & 1 != 0;
                                                } else {
                                                    var1755 = true;
                                                }
                                                if (var1755) {
                                                    var wid23: Int;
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
                                            var var1834: Bool;
                                            if (!var1824) {
                                                var var1826: LevelMap;
                                                if (this._level == null) {
                                                    var1826 = null;
                                                } else {
                                                    var1826 = this._level.map;
                                                }
                                                var var1828: Int;
                                                var1828 = cast(null, Int);
                                                var wid24: Int;
                                                wid24 = var1826.wid;
                                                var var1831: Int;
                                                var1831 = var1725 + var1731 * var1826.wid;
                                                if (var1831 >= var1826.fastSpots.length) {
                                                    var1834 = false;
                                                } else {
                                                    var fastSpots8: Array<SpotFlags>;
                                                    fastSpots8 = cast var1826.fastSpots;
                                                    var var1837: SpotFlags;
                                                    var1837 = var1826.fastSpots[var1831];
                                                    if (var1837 != null) {
                                                        var var1841: Int;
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
                                            var var1847: Int;
                                            var1847 = var1724 - var1720;
                                            var1724 = var1847;
                                            if (var1847 < 0) {
                                                var1725 += var1726;
                                                var1724 += var1715;
                                            }
                                        }
                                    } else {
                                        var var1853: Int;
                                        var1853 = var1472 + 1;
                                        for (var1854 in var1470...var1853) {
                                            var var1856: LevelMap;
                                            if (this._level == null) {
                                                var1856 = null;
                                            } else {
                                                var1856 = this._level.map;
                                            }
                                            var var1892: LevelMap;
                                            var var1898: Array<Int>;
                                            var var1899: Int;
                                            var var1901: Int;
                                            var var1903: Int;
                                            var var1947: Bool;
                                            if (var1854 >= 0 && var1854 < var1856.wid && var1725 >= 0 && var1725 < var1856.hei) {
                                                var var1878: Bool;
                                                if (var1854 >= 0 && var1854 < var1856.wid && var1725 >= 0 && var1725 < var1856.hei) {
                                                    var wid25: Int;
                                                    wid25 = var1856.wid;
                                                    var1878 = var1856.collisions[var1854 + var1725 * var1856.wid] & 1 != 0;
                                                } else {
                                                    var1878 = true;
                                                }
                                                if (var1878) {
                                                    var wid26: Int;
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
                                            var var1957: Bool;
                                            if (!var1947) {
                                                var var1949: LevelMap;
                                                if (this._level == null) {
                                                    var1949 = null;
                                                } else {
                                                    var1949 = this._level.map;
                                                }
                                                var var1951: Int;
                                                var1951 = cast(null, Int);
                                                var wid27: Int;
                                                wid27 = var1949.wid;
                                                var var1954: Int;
                                                var1954 = var1854 + var1725 * var1949.wid;
                                                if (var1954 >= var1949.fastSpots.length) {
                                                    var1957 = false;
                                                } else {
                                                    var fastSpots9: Array<SpotFlags>;
                                                    fastSpots9 = cast var1949.fastSpots;
                                                    var var1960: SpotFlags;
                                                    var1960 = var1949.fastSpots[var1954];
                                                    if (var1960 != null) {
                                                        var var1964: Int;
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
                                            var var1970: Int;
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
                                var var1974: Int;
                                var1974 = var1434;
                                var var1975: Int;
                                var1975 = var1447;
                                var var1976: Int;
                                var1976 = var1456;
                                var var1977: Int;
                                var1977 = var1469;
                                var isPositionEmptyWithoutOneWay2: ((Int, Int) -> Bool);
                                isPositionEmptyWithoutOneWay2 = this.isPositionEmptyWithoutOneWay;
                                if (isPositionEmptyWithoutOneWay2(var1434, var1447) && isPositionEmptyWithoutOneWay2(var1456, var1469)) {
                                    var var1982: Int;
                                    var1982 = var1469 - var1447;
                                    var var1983: Int;
                                    var1983 = var1456 - var1434;
                                    var var1985: Int;
                                    var1985 = (var1982 < 0 ? -var1982 : var1982);
                                    var var1987: Int;
                                    var1987 = (var1983 < 0 ? -var1983 : var1983);
                                    var var1988: Bool;
                                    var1988 = var1985 > var1987;
                                    if (var1985 > var1987) {
                                        var1974 = var1447;
                                        var1975 = var1434;
                                        var1976 = var1469;
                                        var1977 = var1456;
                                    }
                                    if (var1976 < var1974) {
                                        var var1989: Int;
                                        var1989 = var1974;
                                        var1974 = var1976;
                                        var1976 = var1989;
                                        var var1990: Int;
                                        var1990 = var1975;
                                        var1975 = var1977;
                                        var1977 = var1990;
                                    }
                                    var var1991: Int;
                                    var1991 = var1976 - var1974;
                                    var var1992: Int;
                                    var1992 = var1977 - var1975;
                                    var var1996: Int;
                                    var1996 = Math.floor((var1977 - var1975 < 0 ? -var1992 : var1992));
                                    var var2000: Int;
                                    var2000 = Math.floor(var1991 / 2.0);
                                    var var2001: Int;
                                    var2001 = var1975;
                                    var var2002: Int;
                                    var2002 = (var1975 < var1977 ? 1 : -1);
                                    var var2003: Bool;
                                    var2003 = true;
                                    if (var1988) {
                                        var var2006: Int;
                                        var2006 = var1976 + 1;
                                        for (var2007 in var1974...var2006) {
                                            var var2008: Bool;
                                            var2008 = isPositionEmptyWithoutOneWay2(var2001, var2007);
                                            if (!var2008) {
                                                var2003 = false;
                                                break;
                                            }
                                            var var2010: Int;
                                            var2010 = var2000 - var1996;
                                            var2000 = var2010;
                                            if (var2010 < 0) {
                                                var2001 += var2002;
                                                var2000 += var1991;
                                            }
                                        }
                                    } else {
                                        var var2016: Int;
                                        var2016 = var1976 + 1;
                                        for (var2017 in var1974...var2016) {
                                            var var2018: Bool;
                                            var2018 = isPositionEmptyWithoutOneWay2(var2017, var2001);
                                            if (!var2018) {
                                                var2003 = false;
                                                break;
                                            }
                                            var var2020: Int;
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
                        var oldSkill: OldSkill;
                        oldSkill = super.getOldSkill("ccTop");
                        oldSkill.prepare(null);
                        break;
                    }
                    var isReady3: Bool;
                    isReady3 = ccBotSkill.isReady();
                    var var2038: Bool;
                    if (isReady3) {
                        var areaVertBot2: tool.Area;
                        areaVertBot2 = this.areaVertBot;
                        if (o1.life > 0 && !o1.destroyed) {
                            if (o1.useRectHitbox) {
                                if (areaVertBot2.isCircle) {
                                    var var2042: Float;
                                    if (areaVertBot2.relativeTo == null) {
                                        var2042 = areaVertBot2.x;
                                    } else {
                                        var relativeTo44: Entity;
                                        relativeTo44 = areaVertBot2.relativeTo;
                                        var cx20: Int;
                                        cx20 = relativeTo44.cx;
                                        var cx21: Float;
                                        cx21 = relativeTo44.cx;
                                        var xr11: Float;
                                        xr11 = relativeTo44.xr;
                                        var var2049: Float;
                                        var2049 = (cx21 + relativeTo44.xr) * 24.0;
                                        var relativeTo45: Entity;
                                        relativeTo45 = areaVertBot2.relativeTo;
                                        var2042 = var2049 + areaVertBot2.x * areaVertBot2.relativeTo.dir;
                                    }
                                    var o1Cx23: Int;
                                    o1Cx23 = o1.cx;
                                    var o1Cx24: Float;
                                    o1Cx24 = o1.cx;
                                    var o1Xr10: Float;
                                    o1Xr10 = o1.xr;
                                    var var2060: Float;
                                    var2060 = (o1Cx24 + o1.xr) * 24.0;
                                    var o1Radius11: Float;
                                    o1Radius11 = o1.radius;
                                    var var2062: Float;
                                    var2062 = var2060 - o1.radius;
                                    var widPx12: Float;
                                    widPx12 = areaVertBot2.widPx;
                                    var var2105: Bool;
                                    if (var2042 >= var2062 - areaVertBot2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                        var var2074: Float;
                                        if (areaVertBot2.relativeTo == null) {
                                            var2074 = areaVertBot2.x;
                                        } else {
                                            var relativeTo46: Entity;
                                            relativeTo46 = areaVertBot2.relativeTo;
                                            var cx22: Int;
                                            cx22 = relativeTo46.cx;
                                            var cx23: Float;
                                            cx23 = relativeTo46.cx;
                                            var xr12: Float;
                                            xr12 = relativeTo46.xr;
                                            var var2081: Float;
                                            var2081 = (cx23 + relativeTo46.xr) * 24.0;
                                            var relativeTo47: Entity;
                                            relativeTo47 = areaVertBot2.relativeTo;
                                            var2074 = var2081 + areaVertBot2.x * areaVertBot2.relativeTo.dir;
                                        }
                                        var o1Cx25: Int;
                                        o1Cx25 = o1.cx;
                                        var o1Cx26: Float;
                                        o1Cx26 = o1.cx;
                                        var o1Xr11: Float;
                                        o1Xr11 = o1.xr;
                                        var var2092: Float;
                                        var2092 = (o1Cx26 + o1.xr) * 24.0;
                                        var o1Radius12: Float;
                                        o1Radius12 = o1.radius;
                                        var var2094: Float;
                                        var2094 = var2092 + o1.radius;
                                        var widPx13: Float;
                                        widPx13 = areaVertBot2.widPx;
                                        var2105 = var2074 < var2094 + areaVertBot2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                    } else {
                                        var2105 = false;
                                    }
                                    var var2166: Bool;
                                    if (var2105) {
                                        var var2107: Float;
                                        if (areaVertBot2.relativeTo == null) {
                                            var2107 = areaVertBot2.y;
                                        } else {
                                            var relativeTo48: Entity;
                                            relativeTo48 = areaVertBot2.relativeTo;
                                            if (areaVertBot2.relativeTo.affects[0].length > 0) {
                                                var relativeTo49: Entity;
                                                relativeTo49 = areaVertBot2.relativeTo;
                                                var cy35: Int;
                                                cy35 = relativeTo49.cy;
                                                var cy36: Float;
                                                cy36 = relativeTo49.cy;
                                                var yr18: Float;
                                                yr18 = relativeTo49.yr;
                                                var var2123: Float;
                                                var2123 = (cy36 + relativeTo49.yr) * 24.0;
                                                var relativeTo50: Entity;
                                                relativeTo50 = areaVertBot2.relativeTo;
                                                var2107 = var2123 - areaVertBot2.relativeTo.hei * 0.5 + areaVertBot2.y;
                                            } else {
                                                var relativeTo51: Entity;
                                                relativeTo51 = areaVertBot2.relativeTo;
                                                var cy37: Int;
                                                cy37 = relativeTo51.cy;
                                                var cy38: Float;
                                                cy38 = relativeTo51.cy;
                                                var yr19: Float;
                                                yr19 = relativeTo51.yr;
                                                var var2136: Float;
                                                var2136 = (cy38 + relativeTo51.yr) * 24.0;
                                                var hei11: Float;
                                                hei11 = relativeTo51.hei;
                                                var2107 = var2136 - relativeTo51.hei * 0.5 + areaVertBot2.y;
                                            }
                                        }
                                        var o1Cy23: Int;
                                        o1Cy23 = o1.cy;
                                        var o1Cy24: Float;
                                        o1Cy24 = o1.cy;
                                        var o1Yr10: Float;
                                        o1Yr10 = o1.yr;
                                        var var2147: Float;
                                        var2147 = (o1Cy24 + o1.yr) * 24.0;
                                        var o1Hei14: Float;
                                        o1Hei14 = o1.hei;
                                        var var2151: Float;
                                        var2151 = var2147 - o1.hei * 0.5;
                                        var o1Hei15: Float;
                                        o1Hei15 = o1.hei;
                                        var var2155: Float;
                                        var2155 = var2151 - o1.hei * 0.5;
                                        var widPx14: Float;
                                        widPx14 = areaVertBot2.widPx;
                                        var2166 = var2107 >= var2155 - areaVertBot2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                    } else {
                                        var2166 = false;
                                    }
                                    if (var2166) {
                                        var var2168: Float;
                                        if (areaVertBot2.relativeTo == null) {
                                            var2168 = areaVertBot2.y;
                                        } else {
                                            var relativeTo52: Entity;
                                            relativeTo52 = areaVertBot2.relativeTo;
                                            if (areaVertBot2.relativeTo.affects[0].length > 0) {
                                                var relativeTo53: Entity;
                                                relativeTo53 = areaVertBot2.relativeTo;
                                                var cy39: Int;
                                                cy39 = relativeTo53.cy;
                                                var cy40: Float;
                                                cy40 = relativeTo53.cy;
                                                var yr20: Float;
                                                yr20 = relativeTo53.yr;
                                                var var2184: Float;
                                                var2184 = (cy40 + relativeTo53.yr) * 24.0;
                                                var relativeTo54: Entity;
                                                relativeTo54 = areaVertBot2.relativeTo;
                                                var2168 = var2184 - areaVertBot2.relativeTo.hei * 0.5 + areaVertBot2.y;
                                            } else {
                                                var relativeTo55: Entity;
                                                relativeTo55 = areaVertBot2.relativeTo;
                                                var cy41: Int;
                                                cy41 = relativeTo55.cy;
                                                var cy42: Float;
                                                cy42 = relativeTo55.cy;
                                                var yr21: Float;
                                                yr21 = relativeTo55.yr;
                                                var var2197: Float;
                                                var2197 = (cy42 + relativeTo55.yr) * 24.0;
                                                var hei12: Float;
                                                hei12 = relativeTo55.hei;
                                                var2168 = var2197 - relativeTo55.hei * 0.5 + areaVertBot2.y;
                                            }
                                        }
                                        var o1Cy25: Int;
                                        o1Cy25 = o1.cy;
                                        var o1Cy26: Float;
                                        o1Cy26 = o1.cy;
                                        var o1Yr11: Float;
                                        o1Yr11 = o1.yr;
                                        var var2208: Float;
                                        var2208 = (o1Cy26 + o1.yr) * 24.0;
                                        var o1Hei16: Float;
                                        o1Hei16 = o1.hei;
                                        var var2212: Float;
                                        var2212 = var2208 - o1.hei * 0.5;
                                        var o1Hei17: Float;
                                        o1Hei17 = o1.hei;
                                        var var2216: Float;
                                        var2216 = var2212 + o1.hei * 0.5;
                                        var widPx15: Float;
                                        widPx15 = areaVertBot2.widPx;
                                        var2038 = var2168 < var2216 + areaVertBot2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                    } else {
                                        var2038 = false;
                                    }
                                } else {
                                    var var2230: Float;
                                    if (areaVertBot2.relativeTo == null) {
                                        var2230 = areaVertBot2.x;
                                    } else {
                                        var relativeTo56: Entity;
                                        relativeTo56 = areaVertBot2.relativeTo;
                                        var cx24: Int;
                                        cx24 = relativeTo56.cx;
                                        var cx25: Float;
                                        cx25 = relativeTo56.cx;
                                        var xr13: Float;
                                        xr13 = relativeTo56.xr;
                                        var var2237: Float;
                                        var2237 = (cx25 + relativeTo56.xr) * 24.0;
                                        var relativeTo57: Entity;
                                        relativeTo57 = areaVertBot2.relativeTo;
                                        var2230 = var2237 + areaVertBot2.x * areaVertBot2.relativeTo.dir;
                                    }
                                    var o1Cx27: Int;
                                    o1Cx27 = o1.cx;
                                    var o1Cx28: Float;
                                    o1Cx28 = o1.cx;
                                    var o1Xr12: Float;
                                    o1Xr12 = o1.xr;
                                    var var2248: Float;
                                    var2248 = (o1Cx28 + o1.xr) * 24.0;
                                    var o1Radius13: Float;
                                    o1Radius13 = o1.radius;
                                    var var2250: Float;
                                    var2250 = var2248 - o1.radius;
                                    var widPx16: Float;
                                    widPx16 = areaVertBot2.widPx;
                                    var var2281: Bool;
                                    if (var2230 >= var2250 - areaVertBot2.widPx * 0.5) {
                                        var var2256: Float;
                                        if (areaVertBot2.relativeTo == null) {
                                            var2256 = areaVertBot2.x;
                                        } else {
                                            var relativeTo58: Entity;
                                            relativeTo58 = areaVertBot2.relativeTo;
                                            var cx26: Int;
                                            cx26 = relativeTo58.cx;
                                            var cx27: Float;
                                            cx27 = relativeTo58.cx;
                                            var xr14: Float;
                                            xr14 = relativeTo58.xr;
                                            var var2263: Float;
                                            var2263 = (cx27 + relativeTo58.xr) * 24.0;
                                            var relativeTo59: Entity;
                                            relativeTo59 = areaVertBot2.relativeTo;
                                            var2256 = var2263 + areaVertBot2.x * areaVertBot2.relativeTo.dir;
                                        }
                                        var o1Cx29: Int;
                                        o1Cx29 = o1.cx;
                                        var o1Cx30: Float;
                                        o1Cx30 = o1.cx;
                                        var o1Xr13: Float;
                                        o1Xr13 = o1.xr;
                                        var var2274: Float;
                                        var2274 = (o1Cx30 + o1.xr) * 24.0;
                                        var o1Radius14: Float;
                                        o1Radius14 = o1.radius;
                                        var var2276: Float;
                                        var2276 = var2274 + o1.radius;
                                        var widPx17: Float;
                                        widPx17 = areaVertBot2.widPx;
                                        var2281 = var2256 < var2276 + areaVertBot2.widPx * 0.5;
                                    } else {
                                        var2281 = false;
                                    }
                                    var var2336: Bool;
                                    if (var2281) {
                                        var var2283: Float;
                                        if (areaVertBot2.relativeTo == null) {
                                            var2283 = areaVertBot2.y;
                                        } else {
                                            var relativeTo60: Entity;
                                            relativeTo60 = areaVertBot2.relativeTo;
                                            if (areaVertBot2.relativeTo.affects[0].length > 0) {
                                                var relativeTo61: Entity;
                                                relativeTo61 = areaVertBot2.relativeTo;
                                                var cy43: Int;
                                                cy43 = relativeTo61.cy;
                                                var cy44: Float;
                                                cy44 = relativeTo61.cy;
                                                var yr22: Float;
                                                yr22 = relativeTo61.yr;
                                                var var2299: Float;
                                                var2299 = (cy44 + relativeTo61.yr) * 24.0;
                                                var relativeTo62: Entity;
                                                relativeTo62 = areaVertBot2.relativeTo;
                                                var2283 = var2299 - areaVertBot2.relativeTo.hei * 0.5 + areaVertBot2.y;
                                            } else {
                                                var relativeTo63: Entity;
                                                relativeTo63 = areaVertBot2.relativeTo;
                                                var cy45: Int;
                                                cy45 = relativeTo63.cy;
                                                var cy46: Float;
                                                cy46 = relativeTo63.cy;
                                                var yr23: Float;
                                                yr23 = relativeTo63.yr;
                                                var var2312: Float;
                                                var2312 = (cy46 + relativeTo63.yr) * 24.0;
                                                var hei13: Float;
                                                hei13 = relativeTo63.hei;
                                                var2283 = var2312 - relativeTo63.hei * 0.5 + areaVertBot2.y;
                                            }
                                        }
                                        var o1Cy27: Int;
                                        o1Cy27 = o1.cy;
                                        var o1Cy28: Float;
                                        o1Cy28 = o1.cy;
                                        var o1Yr12: Float;
                                        o1Yr12 = o1.yr;
                                        var var2323: Float;
                                        var2323 = (o1Cy28 + o1.yr) * 24.0;
                                        var o1Hei18: Float;
                                        o1Hei18 = o1.hei;
                                        var var2327: Float;
                                        var2327 = var2323 - o1.hei * 0.5;
                                        var o1Hei19: Float;
                                        o1Hei19 = o1.hei;
                                        var var2331: Float;
                                        var2331 = var2327 - o1.hei * 0.5;
                                        var heiPx6: Float;
                                        heiPx6 = areaVertBot2.heiPx;
                                        var2336 = var2283 >= var2331 - areaVertBot2.heiPx * 0.5;
                                    } else {
                                        var2336 = false;
                                    }
                                    if (var2336) {
                                        var var2338: Float;
                                        if (areaVertBot2.relativeTo == null) {
                                            var2338 = areaVertBot2.y;
                                        } else {
                                            var relativeTo64: Entity;
                                            relativeTo64 = areaVertBot2.relativeTo;
                                            if (areaVertBot2.relativeTo.affects[0].length > 0) {
                                                var relativeTo65: Entity;
                                                relativeTo65 = areaVertBot2.relativeTo;
                                                var cy47: Int;
                                                cy47 = relativeTo65.cy;
                                                var cy48: Float;
                                                cy48 = relativeTo65.cy;
                                                var yr24: Float;
                                                yr24 = relativeTo65.yr;
                                                var var2354: Float;
                                                var2354 = (cy48 + relativeTo65.yr) * 24.0;
                                                var relativeTo66: Entity;
                                                relativeTo66 = areaVertBot2.relativeTo;
                                                var2338 = var2354 - areaVertBot2.relativeTo.hei * 0.5 + areaVertBot2.y;
                                            } else {
                                                var relativeTo67: Entity;
                                                relativeTo67 = areaVertBot2.relativeTo;
                                                var cy49: Int;
                                                cy49 = relativeTo67.cy;
                                                var cy50: Float;
                                                cy50 = relativeTo67.cy;
                                                var yr25: Float;
                                                yr25 = relativeTo67.yr;
                                                var var2367: Float;
                                                var2367 = (cy50 + relativeTo67.yr) * 24.0;
                                                var hei14: Float;
                                                hei14 = relativeTo67.hei;
                                                var2338 = var2367 - relativeTo67.hei * 0.5 + areaVertBot2.y;
                                            }
                                        }
                                        var o1Cy29: Int;
                                        o1Cy29 = o1.cy;
                                        var o1Cy30: Float;
                                        o1Cy30 = o1.cy;
                                        var o1Yr13: Float;
                                        o1Yr13 = o1.yr;
                                        var var2378: Float;
                                        var2378 = (o1Cy30 + o1.yr) * 24.0;
                                        var o1Hei20: Float;
                                        o1Hei20 = o1.hei;
                                        var var2382: Float;
                                        var2382 = var2378 - o1.hei * 0.5;
                                        var o1Hei21: Float;
                                        o1Hei21 = o1.hei;
                                        var var2386: Float;
                                        var2386 = var2382 + o1.hei * 0.5;
                                        var heiPx7: Float;
                                        heiPx7 = areaVertBot2.heiPx;
                                        var2038 = var2338 < var2386 + areaVertBot2.heiPx * 0.5;
                                    } else {
                                        var2038 = false;
                                    }
                                }
                            } else {
                                if (areaVertBot2.isCircle) {
                                    var var2396: Float;
                                    if (areaVertBot2.relativeTo == null) {
                                        var2396 = areaVertBot2.x;
                                    } else {
                                        var relativeTo68: Entity;
                                        relativeTo68 = areaVertBot2.relativeTo;
                                        var cx28: Int;
                                        cx28 = relativeTo68.cx;
                                        var cx29: Float;
                                        cx29 = relativeTo68.cx;
                                        var xr15: Float;
                                        xr15 = relativeTo68.xr;
                                        var var2401: Float;
                                        var2401 = cx29 + relativeTo68.xr;
                                        var relativeTo69: Entity;
                                        relativeTo69 = areaVertBot2.relativeTo;
                                        var2396 = var2401 * 24.0 + areaVertBot2.x * areaVertBot2.relativeTo.dir;
                                    }
                                    var var2412: Float;
                                    if (areaVertBot2.relativeTo == null) {
                                        var2412 = areaVertBot2.y;
                                    } else {
                                        var relativeTo70: Entity;
                                        relativeTo70 = areaVertBot2.relativeTo;
                                        if (areaVertBot2.relativeTo.affects[0].length > 0) {
                                            var relativeTo71: Entity;
                                            relativeTo71 = areaVertBot2.relativeTo;
                                            var cy51: Int;
                                            cy51 = relativeTo71.cy;
                                            var cy52: Float;
                                            cy52 = relativeTo71.cy;
                                            var yr26: Float;
                                            yr26 = relativeTo71.yr;
                                            var var2426: Float;
                                            var2426 = cy52 + relativeTo71.yr;
                                            var relativeTo72: Entity;
                                            relativeTo72 = areaVertBot2.relativeTo;
                                            var2412 = var2426 * 24.0 - areaVertBot2.relativeTo.hei * 0.5 + areaVertBot2.y;
                                        } else {
                                            var relativeTo73: Entity;
                                            relativeTo73 = areaVertBot2.relativeTo;
                                            var cy53: Int;
                                            cy53 = relativeTo73.cy;
                                            var cy54: Float;
                                            cy54 = relativeTo73.cy;
                                            var yr27: Float;
                                            yr27 = relativeTo73.yr;
                                            var var2440: Float;
                                            var2440 = cy54 + relativeTo73.yr;
                                            var hei15: Float;
                                            hei15 = relativeTo73.hei;
                                            var2412 = var2440 * 24.0 - relativeTo73.hei * 0.5 + areaVertBot2.y;
                                        }
                                    }
                                    var o1Cx31: Int;
                                    o1Cx31 = o1.cx;
                                    var o1Cx32: Float;
                                    o1Cx32 = o1.cx;
                                    var o1Xr14: Float;
                                    o1Xr14 = o1.xr;
                                    var var2454: Float;
                                    var2454 = (o1Cx32 + o1.xr) * 24.0;
                                    var o1Cy31: Int;
                                    o1Cy31 = o1.cy;
                                    var o1Cy32: Float;
                                    o1Cy32 = o1.cy;
                                    var o1Yr14: Float;
                                    o1Yr14 = o1.yr;
                                    var var2460: Float;
                                    var2460 = (o1Cy32 + o1.yr) * 24.0;
                                    var o1Hei22: Float;
                                    o1Hei22 = o1.hei;
                                    var var2464: Float;
                                    var2464 = var2460 - o1.hei * 0.5;
                                    var widPx18: Float;
                                    widPx18 = areaVertBot2.widPx;
                                    var var2478: Float;
                                    var2478 = areaVertBot2.widPx / 24.0 * 24.0 * 0.5;
                                    var o1Radius15: Float;
                                    o1Radius15 = o1.radius;
                                    var var2480: Float;
                                    var2480 = var2478 + o1.radius;
                                    var widPx19: Float;
                                    widPx19 = areaVertBot2.widPx;
                                    var var2483: Float;
                                    var2483 = areaVertBot2.widPx / 24.0;
                                    var o1Radius16: Float;
                                    o1Radius16 = o1.radius;
                                    var2038 = (var2396 - var2454) * (var2396 - var2454) + (var2412 - var2464) * (var2412 - var2464) <= var2480 * (var2483 * 24.0 * 0.5 + o1.radius);
                                } else {
                                    var var2494: Float;
                                    if (areaVertBot2.relativeTo == null) {
                                        var2494 = areaVertBot2.x;
                                    } else {
                                        var relativeTo74: Entity;
                                        relativeTo74 = areaVertBot2.relativeTo;
                                        var cx30: Int;
                                        cx30 = relativeTo74.cx;
                                        var cx31: Float;
                                        cx31 = relativeTo74.cx;
                                        var xr16: Float;
                                        xr16 = relativeTo74.xr;
                                        var var2499: Float;
                                        var2499 = cx31 + relativeTo74.xr;
                                        var relativeTo75: Entity;
                                        relativeTo75 = areaVertBot2.relativeTo;
                                        var2494 = var2499 * 24.0 + areaVertBot2.x * areaVertBot2.relativeTo.dir;
                                    }
                                    var o1Cx33: Int;
                                    o1Cx33 = o1.cx;
                                    var o1Cx34: Float;
                                    o1Cx34 = o1.cx;
                                    var o1Xr15: Float;
                                    o1Xr15 = o1.xr;
                                    var var2513: Float;
                                    var2513 = (o1Cx34 + o1.xr) * 24.0;
                                    var widPx20: Float;
                                    widPx20 = areaVertBot2.widPx;
                                    var var2517: Float;
                                    var2517 = var2494 - areaVertBot2.widPx * 0.5;
                                    var o1Radius17: Float;
                                    o1Radius17 = o1.radius;
                                    var var2552: Bool;
                                    if (var2513 >= var2517 - o1.radius * 0.75) {
                                        var var2524: Float;
                                        if (areaVertBot2.relativeTo == null) {
                                            var2524 = areaVertBot2.x;
                                        } else {
                                            var relativeTo76: Entity;
                                            relativeTo76 = areaVertBot2.relativeTo;
                                            var cx32: Int;
                                            cx32 = relativeTo76.cx;
                                            var cx33: Float;
                                            cx33 = relativeTo76.cx;
                                            var xr17: Float;
                                            xr17 = relativeTo76.xr;
                                            var var2529: Float;
                                            var2529 = cx33 + relativeTo76.xr;
                                            var relativeTo77: Entity;
                                            relativeTo77 = areaVertBot2.relativeTo;
                                            var2524 = var2529 * 24.0 + areaVertBot2.x * areaVertBot2.relativeTo.dir;
                                        }
                                        var o1Cx35: Int;
                                        o1Cx35 = o1.cx;
                                        var o1Cx36: Float;
                                        o1Cx36 = o1.cx;
                                        var o1Xr16: Float;
                                        o1Xr16 = o1.xr;
                                        var var2541: Float;
                                        var2541 = o1Cx36 + o1.xr;
                                        var widPx21: Float;
                                        widPx21 = areaVertBot2.widPx;
                                        var var2547: Float;
                                        var2547 = var2524 + areaVertBot2.widPx * 0.5;
                                        var o1Radius18: Float;
                                        o1Radius18 = o1.radius;
                                        var2552 = var2541 * 24.0 < var2547 + o1.radius * 0.75;
                                    } else {
                                        var2552 = false;
                                    }
                                    var var2610: Bool;
                                    if (var2552) {
                                        var var2555: Float;
                                        if (areaVertBot2.relativeTo == null) {
                                            var2555 = areaVertBot2.y;
                                        } else {
                                            var relativeTo78: Entity;
                                            relativeTo78 = areaVertBot2.relativeTo;
                                            if (areaVertBot2.relativeTo.affects[0].length > 0) {
                                                var relativeTo79: Entity;
                                                relativeTo79 = areaVertBot2.relativeTo;
                                                var cy55: Int;
                                                cy55 = relativeTo79.cy;
                                                var cy56: Float;
                                                cy56 = relativeTo79.cy;
                                                var yr28: Float;
                                                yr28 = relativeTo79.yr;
                                                var var2569: Float;
                                                var2569 = cy56 + relativeTo79.yr;
                                                var relativeTo80: Entity;
                                                relativeTo80 = areaVertBot2.relativeTo;
                                                var2555 = var2569 * 24.0 - areaVertBot2.relativeTo.hei * 0.5 + areaVertBot2.y;
                                            } else {
                                                var relativeTo81: Entity;
                                                relativeTo81 = areaVertBot2.relativeTo;
                                                var cy57: Int;
                                                cy57 = relativeTo81.cy;
                                                var cy58: Float;
                                                cy58 = relativeTo81.cy;
                                                var yr29: Float;
                                                yr29 = relativeTo81.yr;
                                                var var2583: Float;
                                                var2583 = cy58 + relativeTo81.yr;
                                                var hei16: Float;
                                                hei16 = relativeTo81.hei;
                                                var2555 = var2583 * 24.0 - relativeTo81.hei * 0.5 + areaVertBot2.y;
                                            }
                                        }
                                        var o1Cy33: Int;
                                        o1Cy33 = o1.cy;
                                        var o1Cy34: Float;
                                        o1Cy34 = o1.cy;
                                        var o1Yr15: Float;
                                        o1Yr15 = o1.yr;
                                        var var2597: Float;
                                        var2597 = (o1Cy34 + o1.yr) * 24.0;
                                        var o1Hei23: Float;
                                        o1Hei23 = o1.hei;
                                        var var2601: Float;
                                        var2601 = var2597 - o1.hei * 0.5;
                                        var heiPx8: Float;
                                        heiPx8 = areaVertBot2.heiPx;
                                        var var2605: Float;
                                        var2605 = var2555 - areaVertBot2.heiPx * 0.5;
                                        var o1Radius19: Float;
                                        o1Radius19 = o1.radius;
                                        var2610 = var2601 >= var2605 - o1.radius * 0.75;
                                    } else {
                                        var2610 = false;
                                    }
                                    if (var2610) {
                                        var var2613: Float;
                                        if (areaVertBot2.relativeTo == null) {
                                            var2613 = areaVertBot2.y;
                                        } else {
                                            var relativeTo82: Entity;
                                            relativeTo82 = areaVertBot2.relativeTo;
                                            if (areaVertBot2.relativeTo.affects[0].length > 0) {
                                                var relativeTo83: Entity;
                                                relativeTo83 = areaVertBot2.relativeTo;
                                                var cy59: Int;
                                                cy59 = relativeTo83.cy;
                                                var cy60: Float;
                                                cy60 = relativeTo83.cy;
                                                var yr30: Float;
                                                yr30 = relativeTo83.yr;
                                                var var2627: Float;
                                                var2627 = cy60 + relativeTo83.yr;
                                                var relativeTo84: Entity;
                                                relativeTo84 = areaVertBot2.relativeTo;
                                                var2613 = var2627 * 24.0 - areaVertBot2.relativeTo.hei * 0.5 + areaVertBot2.y;
                                            } else {
                                                var relativeTo85: Entity;
                                                relativeTo85 = areaVertBot2.relativeTo;
                                                var cy61: Int;
                                                cy61 = relativeTo85.cy;
                                                var cy62: Float;
                                                cy62 = relativeTo85.cy;
                                                var yr31: Float;
                                                yr31 = relativeTo85.yr;
                                                var var2641: Float;
                                                var2641 = cy62 + relativeTo85.yr;
                                                var hei17: Float;
                                                hei17 = relativeTo85.hei;
                                                var2613 = var2641 * 24.0 - relativeTo85.hei * 0.5 + areaVertBot2.y;
                                            }
                                        }
                                        var o1Cy35: Int;
                                        o1Cy35 = o1.cy;
                                        var o1Cy36: Float;
                                        o1Cy36 = o1.cy;
                                        var o1Yr16: Float;
                                        o1Yr16 = o1.yr;
                                        var var2655: Float;
                                        var2655 = (o1Cy36 + o1.yr) * 24.0;
                                        var o1Hei24: Float;
                                        o1Hei24 = o1.hei;
                                        var var2659: Float;
                                        var2659 = var2655 - o1.hei * 0.5;
                                        var heiPx9: Float;
                                        heiPx9 = areaVertBot2.heiPx;
                                        var var2663: Float;
                                        var2663 = var2613 + areaVertBot2.heiPx * 0.5;
                                        var o1Radius20: Float;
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
                    var var3312: Bool;
                    if (var2038) {
                        var is4: Bool;
                        is4 = Std.is(o1, en.inter.Door);
                        var var2699: Bool;
                        if (!is4 && !Std.is(o1, en.active.EtheralDoorSocle)) {
                            var2699 = false;
                        } else {
                            var var2679: LevelMap;
                            if (this._level == null) {
                                var2679 = null;
                            } else {
                                var2679 = this._level.map;
                            }
                            var o1Cx37: Int;
                            o1Cx37 = o1.cx;
                            var o1Cy37: Int;
                            o1Cy37 = o1.cy;
                            if (o1Cx37 >= 0 && o1Cx37 < var2679.wid && o1Cy37 >= 0 && o1Cy37 < var2679.hei) {
                                var wid28: Int;
                                wid28 = var2679.wid;
                                var2699 = var2679.collisions[o1Cx37 + o1Cy37 * var2679.wid] & 1 != 0;
                            } else {
                                var2699 = true;
                            }
                        }
                        var var2715: Bool;
                        if (var2699) {
                            var o1Cx38: Int;
                            o1Cx38 = o1.cx;
                            var var2702: Int;
                            var2702 = o1.cx - 1;
                            var o1Cy38: Int;
                            o1Cy38 = o1.cy;
                            var2715 = this.sightCheckCase(var2702, o1.cy, false, null) || this.sightCheckCase(o1.cx + 1, o1.cy, false, null);
                        } else {
                            var cx34: Int;
                            cx34 = this.cx;
                            var cx35: Float;
                            cx35 = this.cx;
                            var xr18: Float;
                            xr18 = this.xr;
                            var var2724: Int;
                            var2724 = Std.int((cx35 + this.xr) * 24.0 / 24.0);
                            var cy63: Int;
                            cy63 = this.cy;
                            var cy64: Float;
                            cy64 = this.cy;
                            var yr32: Float;
                            yr32 = this.yr;
                            var var2730: Float;
                            var2730 = (cy64 + this.yr) * 24.0;
                            var hei18: Float;
                            hei18 = this.hei;
                            var var2737: Int;
                            var2737 = Std.int((var2730 - this.hei * 0.5) / 24.0);
                            var o1Cx39: Int;
                            o1Cx39 = o1.cx;
                            var o1Cx40: Float;
                            o1Cx40 = o1.cx;
                            var o1Xr17: Float;
                            o1Xr17 = o1.xr;
                            var var2746: Int;
                            var2746 = Std.int((o1Cx40 + o1.xr) * 24.0 / 24.0);
                            var o1Cy39: Int;
                            o1Cy39 = o1.cy;
                            var o1Cy40: Float;
                            o1Cy40 = o1.cy;
                            var o1Yr17: Float;
                            o1Yr17 = o1.yr;
                            var var2752: Float;
                            var2752 = (o1Cy40 + o1.yr) * 24.0;
                            var o1Hei25: Float;
                            o1Hei25 = o1.hei;
                            var var2759: Int;
                            var2759 = Std.int((var2752 - o1.hei * 0.5) / 24.0);
                            if (null != null) {
                                var var2760: Int;
                                var2760 = var2724;
                                var var2761: Int;
                                var2761 = var2737;
                                var var2762: Int;
                                var2762 = var2746;
                                var var2763: Int;
                                var2763 = var2759;
                                var var2765: LevelMap;
                                if (this._level == null) {
                                    var2765 = null;
                                } else {
                                    var2765 = this._level.map;
                                }
                                var var2801: LevelMap;
                                var var2807: Array<Int>;
                                var var2808: Int;
                                var var2810: Int;
                                var var2812: Int;
                                var var2856: Bool;
                                if (var2724 >= 0 && var2724 < var2765.wid && var2737 >= 0 && var2737 < var2765.hei) {
                                    var var2787: Bool;
                                    if (var2724 >= 0 && var2724 < var2765.wid && var2737 >= 0 && var2737 < var2765.hei) {
                                        var wid29: Int;
                                        wid29 = var2765.wid;
                                        var2787 = var2765.collisions[var2724 + var2737 * var2765.wid] & 1 != 0;
                                    } else {
                                        var2787 = true;
                                    }
                                    if (var2787) {
                                        var wid30: Int;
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
                                var var2866: Bool;
                                if (!var2856) {
                                    var var2858: LevelMap;
                                    if (this._level == null) {
                                        var2858 = null;
                                    } else {
                                        var2858 = this._level.map;
                                    }
                                    var var2860: Int;
                                    var2860 = cast(null, Int);
                                    var wid31: Int;
                                    wid31 = var2858.wid;
                                    var var2863: Int;
                                    var2863 = var2724 + var2737 * var2858.wid;
                                    if (var2863 >= var2858.fastSpots.length) {
                                        var2866 = false;
                                    } else {
                                        var fastSpots10: Array<SpotFlags>;
                                        fastSpots10 = cast var2858.fastSpots;
                                        var var2869: SpotFlags;
                                        var2869 = var2858.fastSpots[var2863];
                                        if (var2869 != null) {
                                            var var2873: Int;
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
                                var var2992: Bool;
                                if (var2866) {
                                    var var2879: LevelMap;
                                    if (this._level == null) {
                                        var2879 = null;
                                    } else {
                                        var2879 = this._level.map;
                                    }
                                    var var2915: LevelMap;
                                    var var2921: Array<Int>;
                                    var var2922: Int;
                                    var var2924: Int;
                                    var var2926: Int;
                                    var var2970: Bool;
                                    if (var2746 >= 0 && var2746 < var2879.wid && var2759 >= 0 && var2759 < var2879.hei) {
                                        var var2901: Bool;
                                        if (var2746 >= 0 && var2746 < var2879.wid && var2759 >= 0 && var2759 < var2879.hei) {
                                            var wid32: Int;
                                            wid32 = var2879.wid;
                                            var2901 = var2879.collisions[var2746 + var2759 * var2879.wid] & 1 != 0;
                                        } else {
                                            var2901 = true;
                                        }
                                        if (var2901) {
                                            var wid33: Int;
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
                                    var var2980: Bool;
                                    if (!var2970) {
                                        var var2972: LevelMap;
                                        if (this._level == null) {
                                            var2972 = null;
                                        } else {
                                            var2972 = this._level.map;
                                        }
                                        var var2974: Int;
                                        var2974 = cast(null, Int);
                                        var wid34: Int;
                                        wid34 = var2972.wid;
                                        var var2977: Int;
                                        var2977 = var2746 + var2759 * var2972.wid;
                                        if (var2977 >= var2972.fastSpots.length) {
                                            var2980 = false;
                                        } else {
                                            var fastSpots11: Array<SpotFlags>;
                                            fastSpots11 = cast var2972.fastSpots;
                                            var var2983: SpotFlags;
                                            var2983 = var2972.fastSpots[var2977];
                                            if (var2983 != null) {
                                                var var2987: Int;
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
                                    var var2995: Int;
                                    var2995 = var2759 - var2737;
                                    var var2996: Int;
                                    var2996 = var2746 - var2724;
                                    var var2998: Int;
                                    var2998 = (var2995 < 0 ? -var2995 : var2995);
                                    var var3000: Int;
                                    var3000 = (var2996 < 0 ? -var2996 : var2996);
                                    var var3001: Bool;
                                    var3001 = var2998 > var3000;
                                    if (var2998 > var3000) {
                                        var2760 = var2737;
                                        var2761 = var2724;
                                        var2762 = var2759;
                                        var2763 = var2746;
                                    }
                                    if (var2762 < var2760) {
                                        var var3002: Int;
                                        var3002 = var2760;
                                        var2760 = var2762;
                                        var2762 = var3002;
                                        var var3003: Int;
                                        var3003 = var2761;
                                        var2761 = var2763;
                                        var2763 = var3003;
                                    }
                                    var var3004: Int;
                                    var3004 = var2762 - var2760;
                                    var var3005: Int;
                                    var3005 = var2763 - var2761;
                                    var var3009: Int;
                                    var3009 = Math.floor((var2763 - var2761 < 0 ? -var3005 : var3005));
                                    var var3013: Int;
                                    var3013 = Math.floor(var3004 / 2.0);
                                    var var3014: Int;
                                    var3014 = var2761;
                                    var var3015: Int;
                                    var3015 = (var2761 < var2763 ? 1 : -1);
                                    var var3016: Bool;
                                    var3016 = true;
                                    if (var3001) {
                                        var var3019: Int;
                                        var3019 = var2762 + 1;
                                        for (var3020 in var2760...var3019) {
                                            var var3022: LevelMap;
                                            if (this._level == null) {
                                                var3022 = null;
                                            } else {
                                                var3022 = this._level.map;
                                            }
                                            var var3058: LevelMap;
                                            var var3064: Array<Int>;
                                            var var3065: Int;
                                            var var3067: Int;
                                            var var3069: Int;
                                            var var86: Bool;
                                            if (var3014 >= 0 && var3014 < var3022.wid && var3020 >= 0 && var3020 < var3022.hei) {
                                                var var3044: Bool;
                                                if (var3014 >= 0 && var3014 < var3022.wid && var3020 >= 0 && var3020 < var3022.hei) {
                                                    var wid35: Int;
                                                    wid35 = var3022.wid;
                                                    var3044 = var3022.collisions[var3014 + var3020 * var3022.wid] & 1 != 0;
                                                } else {
                                                    var3044 = true;
                                                }
                                                if (var3044) {
                                                    var wid36: Int;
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
                                            var var87: Bool;
                                            if (!var86) {
                                                var var3114: LevelMap;
                                                if (this._level == null) {
                                                    var3114 = null;
                                                } else {
                                                    var3114 = this._level.map;
                                                }
                                                var var3116: Int;
                                                var3116 = cast(null, Int);
                                                var wid37: Int;
                                                wid37 = var3114.wid;
                                                var var3119: Int;
                                                var3119 = var3014 + var3020 * var3114.wid;
                                                if (var3119 >= var3114.fastSpots.length) {
                                                    var87 = false;
                                                } else {
                                                    var fastSpots12: Array<SpotFlags>;
                                                    fastSpots12 = cast var3114.fastSpots;
                                                    var var3124: SpotFlags;
                                                    var3124 = var3114.fastSpots[var3119];
                                                    if (var3124 != null) {
                                                        var var3128: Int;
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
                                            var var3134: Int;
                                            var3134 = var3013 - var3009;
                                            var3013 = var3134;
                                            if (var3134 < 0) {
                                                var3014 += var3015;
                                                var3013 += var3004;
                                            }
                                        }
                                    } else {
                                        var var3140: Int;
                                        var3140 = var2762 + 1;
                                        for (var3141 in var2760...var3140) {
                                            var var3143: LevelMap;
                                            if (this._level == null) {
                                                var3143 = null;
                                            } else {
                                                var3143 = this._level.map;
                                            }
                                            var var3179: LevelMap;
                                            var var3185: Array<Int>;
                                            var var3186: Int;
                                            var var3188: Int;
                                            var var3190: Int;
                                            var var3234: Bool;
                                            if (var3141 >= 0 && var3141 < var3143.wid && var3014 >= 0 && var3014 < var3143.hei) {
                                                var var3165: Bool;
                                                if (var3141 >= 0 && var3141 < var3143.wid && var3014 >= 0 && var3014 < var3143.hei) {
                                                    var wid38: Int;
                                                    wid38 = var3143.wid;
                                                    var3165 = var3143.collisions[var3141 + var3014 * var3143.wid] & 1 != 0;
                                                } else {
                                                    var3165 = true;
                                                }
                                                if (var3165) {
                                                    var wid39: Int;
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
                                            var var3244: Bool;
                                            if (!var3234) {
                                                var var3236: LevelMap;
                                                if (this._level == null) {
                                                    var3236 = null;
                                                } else {
                                                    var3236 = this._level.map;
                                                }
                                                var var3238: Int;
                                                var3238 = cast(null, Int);
                                                var wid40: Int;
                                                wid40 = var3236.wid;
                                                var var3241: Int;
                                                var3241 = var3141 + var3014 * var3236.wid;
                                                if (var3241 >= var3236.fastSpots.length) {
                                                    var3244 = false;
                                                } else {
                                                    var fastSpots13: Array<SpotFlags>;
                                                    fastSpots13 = cast var3236.fastSpots;
                                                    var var3247: SpotFlags;
                                                    var3247 = var3236.fastSpots[var3241];
                                                    if (var3247 != null) {
                                                        var var3251: Int;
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
                                            var var3257: Int;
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
                                var var3261: Int;
                                var3261 = var2724;
                                var var3262: Int;
                                var3262 = var2737;
                                var var3263: Int;
                                var3263 = var2746;
                                var var3264: Int;
                                var3264 = var2759;
                                var var3265: ((Int, Int) -> Bool);
                                if (false) {
                                    var3265 = this.isPositionEmptyWithoutOneWay;
                                } else {
                                    var3265 = this.isPositionEmpty;
                                }
                                if (var3265(var2724, var2737) && var3265(var2746, var2759)) {
                                    var var3269: Int;
                                    var3269 = var2759 - var2737;
                                    var var3270: Int;
                                    var3270 = var2746 - var2724;
                                    var var3272: Int;
                                    var3272 = (var3269 < 0 ? -var3269 : var3269);
                                    var var3274: Int;
                                    var3274 = (var3270 < 0 ? -var3270 : var3270);
                                    var var3275: Bool;
                                    var3275 = var3272 > var3274;
                                    if (var3272 > var3274) {
                                        var3261 = var2737;
                                        var3262 = var2724;
                                        var3263 = var2759;
                                        var3264 = var2746;
                                    }
                                    if (var3263 < var3261) {
                                        var var3276: Int;
                                        var3276 = var3261;
                                        var3261 = var3263;
                                        var3263 = var3276;
                                        var var3277: Int;
                                        var3277 = var3262;
                                        var3262 = var3264;
                                        var3264 = var3277;
                                    }
                                    var var3278: Int;
                                    var3278 = var3263 - var3261;
                                    var var3279: Int;
                                    var3279 = var3264 - var3262;
                                    var var3283: Int;
                                    var3283 = Math.floor((var3264 - var3262 < 0 ? -var3279 : var3279));
                                    var var3287: Int;
                                    var3287 = Math.floor(var3278 / 2.0);
                                    var var3288: Int;
                                    var3288 = var3262;
                                    var var3289: Int;
                                    var3289 = (var3262 < var3264 ? 1 : -1);
                                    var var3290: Bool;
                                    var3290 = true;
                                    if (var3275) {
                                        var var3293: Int;
                                        var3293 = var3263 + 1;
                                        for (var3294 in var3261...var3293) {
                                            var var3295: Bool;
                                            var3295 = var3265(var3288, var3294);
                                            if (!var3295) {
                                                var3290 = false;
                                                break;
                                            }
                                            var var3297: Int;
                                            var3297 = var3287 - var3283;
                                            var3287 = var3297;
                                            if (var3297 < 0) {
                                                var3288 += var3289;
                                                var3287 += var3278;
                                            }
                                        }
                                    } else {
                                        var var3303: Int;
                                        var3303 = var3263 + 1;
                                        for (var3304 in var3261...var3303) {
                                            var var3305: Bool;
                                            var3305 = var3265(var3304, var3288);
                                            if (!var3305) {
                                                var3290 = false;
                                                break;
                                            }
                                            var var3307: Int;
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
                    var var3958: Bool;
                    if (var3312) {
                        var is5: Bool;
                        is5 = Std.is(o1, en.inter.Door);
                        var var3341: Bool;
                        if (!is5 && !Std.is(o1, en.active.EtheralDoorSocle)) {
                            var3341 = false;
                        } else {
                            var var3321: LevelMap;
                            if (this._level == null) {
                                var3321 = null;
                            } else {
                                var3321 = this._level.map;
                            }
                            var o1Cx41: Int;
                            o1Cx41 = o1.cx;
                            var o1Cy41: Int;
                            o1Cy41 = o1.cy;
                            if (o1Cx41 >= 0 && o1Cx41 < var3321.wid && o1Cy41 >= 0 && o1Cy41 < var3321.hei) {
                                var wid41: Int;
                                wid41 = var3321.wid;
                                var3341 = var3321.collisions[o1Cx41 + o1Cy41 * var3321.wid] & 1 != 0;
                            } else {
                                var3341 = true;
                            }
                        }
                        var var3357: Bool;
                        if (var3341) {
                            var o1Cx42: Int;
                            o1Cx42 = o1.cx;
                            var var3344: Int;
                            var3344 = o1.cx - 1;
                            var o1Cy42: Int;
                            o1Cy42 = o1.cy;
                            var3357 = this.sightCheckCase(var3344, o1.cy, false, null) || this.sightCheckCase(o1.cx + 1, o1.cy, false, null);
                        } else {
                            var cx36: Int;
                            cx36 = this.cx;
                            var cx37: Float;
                            cx37 = this.cx;
                            var xr19: Float;
                            xr19 = this.xr;
                            var var3366: Int;
                            var3366 = Std.int((cx37 + this.xr) * 24.0 / 24.0);
                            var cy65: Int;
                            cy65 = this.cy;
                            var cy66: Float;
                            cy66 = this.cy;
                            var yr33: Float;
                            yr33 = this.yr;
                            var var3372: Float;
                            var3372 = (cy66 + this.yr) * 24.0;
                            var hei19: Float;
                            hei19 = this.hei;
                            var var3379: Int;
                            var3379 = Std.int((var3372 - this.hei * 0.5) / 24.0);
                            var o1Cx43: Int;
                            o1Cx43 = o1.cx;
                            var o1Cx44: Float;
                            o1Cx44 = o1.cx;
                            var o1Xr18: Float;
                            o1Xr18 = o1.xr;
                            var var3388: Int;
                            var3388 = Std.int((o1Cx44 + o1.xr) * 24.0 / 24.0);
                            var o1Cy43: Int;
                            o1Cy43 = o1.cy;
                            var o1Cy44: Float;
                            o1Cy44 = o1.cy;
                            var o1Yr18: Float;
                            o1Yr18 = o1.yr;
                            var var3394: Float;
                            var3394 = (o1Cy44 + o1.yr) * 24.0;
                            var o1Hei26: Float;
                            o1Hei26 = o1.hei;
                            var var3401: Int;
                            var3401 = Std.int((var3394 - o1.hei * 0.5) / 24.0);
                            if (null != null) {
                                var var3402: Int;
                                var3402 = var3366;
                                var var3403: Int;
                                var3403 = var3379;
                                var var3404: Int;
                                var3404 = var3388;
                                var var3405: Int;
                                var3405 = var3401;
                                var var3407: LevelMap;
                                if (this._level == null) {
                                    var3407 = null;
                                } else {
                                    var3407 = this._level.map;
                                }
                                var var3443: LevelMap;
                                var var3449: Array<Int>;
                                var var3450: Int;
                                var var3452: Int;
                                var var3454: Int;
                                var var3498: Bool;
                                if (var3366 >= 0 && var3366 < var3407.wid && var3379 >= 0 && var3379 < var3407.hei) {
                                    var var3429: Bool;
                                    if (var3366 >= 0 && var3366 < var3407.wid && var3379 >= 0 && var3379 < var3407.hei) {
                                        var wid42: Int;
                                        wid42 = var3407.wid;
                                        var3429 = var3407.collisions[var3366 + var3379 * var3407.wid] & 1 != 0;
                                    } else {
                                        var3429 = true;
                                    }
                                    if (var3429) {
                                        var wid43: Int;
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
                                var var3508: Bool;
                                if (!var3498) {
                                    var var3500: LevelMap;
                                    if (this._level == null) {
                                        var3500 = null;
                                    } else {
                                        var3500 = this._level.map;
                                    }
                                    var var3502: Int;
                                    var3502 = cast(null, Int);
                                    var wid44: Int;
                                    wid44 = var3500.wid;
                                    var var3505: Int;
                                    var3505 = var3366 + var3379 * var3500.wid;
                                    if (var3505 >= var3500.fastSpots.length) {
                                        var3508 = false;
                                    } else {
                                        var fastSpots14: Array<SpotFlags>;
                                        fastSpots14 = cast var3500.fastSpots;
                                        var var3511: SpotFlags;
                                        var3511 = var3500.fastSpots[var3505];
                                        if (var3511 != null) {
                                            var var3515: Int;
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
                                var var3635: Bool;
                                if (var3508) {
                                    var var3521: LevelMap;
                                    if (this._level == null) {
                                        var3521 = null;
                                    } else {
                                        var3521 = this._level.map;
                                    }
                                    var var3557: LevelMap;
                                    var var3563: Array<Int>;
                                    var var3564: Int;
                                    var var3566: Int;
                                    var var3568: Int;
                                    var var3612: Bool;
                                    if (var3388 >= 0 && var3388 < var3521.wid && var3401 >= 0 && var3401 < var3521.hei) {
                                        var var3543: Bool;
                                        if (var3388 >= 0 && var3388 < var3521.wid && var3401 >= 0 && var3401 < var3521.hei) {
                                            var wid45: Int;
                                            wid45 = var3521.wid;
                                            var3543 = var3521.collisions[var3388 + var3401 * var3521.wid] & 1 != 0;
                                        } else {
                                            var3543 = true;
                                        }
                                        if (var3543) {
                                            var wid46: Int;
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
                                    var var3622: Bool;
                                    if (!var3612) {
                                        var var3614: LevelMap;
                                        if (this._level == null) {
                                            var3614 = null;
                                        } else {
                                            var3614 = this._level.map;
                                        }
                                        var var3616: Int;
                                        var3616 = cast(null, Int);
                                        var wid47: Int;
                                        wid47 = var3614.wid;
                                        var var3619: Int;
                                        var3619 = var3388 + var3401 * var3614.wid;
                                        if (var3619 >= var3614.fastSpots.length) {
                                            var3622 = false;
                                        } else {
                                            var fastSpots15: Array<SpotFlags>;
                                            fastSpots15 = cast var3614.fastSpots;
                                            var var3625: SpotFlags;
                                            var3625 = var3614.fastSpots[var3619];
                                            if (var3625 != null) {
                                                var var3629: Int;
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
                                    var var3638: Int;
                                    var3638 = var3401 - var3379;
                                    var var3639: Int;
                                    var3639 = var3388 - var3366;
                                    var var3641: Int;
                                    var3641 = (var3638 < 0 ? -var3638 : var3638);
                                    var var3643: Int;
                                    var3643 = (var3639 < 0 ? -var3639 : var3639);
                                    var var3644: Bool;
                                    var3644 = var3641 > var3643;
                                    if (var3641 > var3643) {
                                        var3402 = var3379;
                                        var3403 = var3366;
                                        var3404 = var3401;
                                        var3405 = var3388;
                                    }
                                    if (var3404 < var3402) {
                                        var var3645: Int;
                                        var3645 = var3402;
                                        var3402 = var3404;
                                        var3404 = var3645;
                                        var var3646: Int;
                                        var3646 = var3403;
                                        var3403 = var3405;
                                        var3405 = var3646;
                                    }
                                    var var3647: Int;
                                    var3647 = var3404 - var3402;
                                    var var3648: Int;
                                    var3648 = var3405 - var3403;
                                    var var3652: Int;
                                    var3652 = Math.floor((var3405 - var3403 < 0 ? -var3648 : var3648));
                                    var var3656: Int;
                                    var3656 = Math.floor(var3647 / 2.0);
                                    var var3657: Int;
                                    var3657 = var3403;
                                    var var3658: Int;
                                    var3658 = (var3403 < var3405 ? 1 : -1);
                                    var var3659: Bool;
                                    var3659 = true;
                                    if (var3644) {
                                        var var3662: Int;
                                        var3662 = var3404 + 1;
                                        for (var3663 in var3402...var3662) {
                                            var var3665: LevelMap;
                                            if (this._level == null) {
                                                var3665 = null;
                                            } else {
                                                var3665 = this._level.map;
                                            }
                                            var var3701: LevelMap;
                                            var var3707: Array<Int>;
                                            var var3708: Int;
                                            var var3710: Int;
                                            var var3712: Int;
                                            var var3756: Bool;
                                            if (var3657 >= 0 && var3657 < var3665.wid && var3663 >= 0 && var3663 < var3665.hei) {
                                                var var3687: Bool;
                                                if (var3657 >= 0 && var3657 < var3665.wid && var3663 >= 0 && var3663 < var3665.hei) {
                                                    var wid48: Int;
                                                    wid48 = var3665.wid;
                                                    var3687 = var3665.collisions[var3657 + var3663 * var3665.wid] & 1 != 0;
                                                } else {
                                                    var3687 = true;
                                                }
                                                if (var3687) {
                                                    var wid49: Int;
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
                                            var var3766: Bool;
                                            if (!var3756) {
                                                var var3758: LevelMap;
                                                if (this._level == null) {
                                                    var3758 = null;
                                                } else {
                                                    var3758 = this._level.map;
                                                }
                                                var var3760: Int;
                                                var3760 = cast(null, Int);
                                                var wid50: Int;
                                                wid50 = var3758.wid;
                                                var var3763: Int;
                                                var3763 = var3657 + var3663 * var3758.wid;
                                                if (var3763 >= var3758.fastSpots.length) {
                                                    var3766 = false;
                                                } else {
                                                    var fastSpots16: Array<SpotFlags>;
                                                    fastSpots16 = cast var3758.fastSpots;
                                                    var var3769: SpotFlags;
                                                    var3769 = var3758.fastSpots[var3763];
                                                    if (var3769 != null) {
                                                        var var3773: Int;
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
                                            var var3779: Int;
                                            var3779 = var3656 - var3652;
                                            var3656 = var3779;
                                            if (var3779 < 0) {
                                                var3657 += var3658;
                                                var3656 += var3647;
                                            }
                                        }
                                    } else {
                                        var var3785: Int;
                                        var3785 = var3404 + 1;
                                        for (var3786 in var3402...var3785) {
                                            var var3788: LevelMap;
                                            if (this._level == null) {
                                                var3788 = null;
                                            } else {
                                                var3788 = this._level.map;
                                            }
                                            var var3824: LevelMap;
                                            var var3830: Array<Int>;
                                            var var3831: Int;
                                            var var3833: Int;
                                            var var3835: Int;
                                            var var3879: Bool;
                                            if (var3786 >= 0 && var3786 < var3788.wid && var3657 >= 0 && var3657 < var3788.hei) {
                                                var var3810: Bool;
                                                if (var3786 >= 0 && var3786 < var3788.wid && var3657 >= 0 && var3657 < var3788.hei) {
                                                    var wid51: Int;
                                                    wid51 = var3788.wid;
                                                    var3810 = var3788.collisions[var3786 + var3657 * var3788.wid] & 1 != 0;
                                                } else {
                                                    var3810 = true;
                                                }
                                                if (var3810) {
                                                    var wid52: Int;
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
                                            var var3889: Bool;
                                            if (!var3879) {
                                                var var3881: LevelMap;
                                                if (this._level == null) {
                                                    var3881 = null;
                                                } else {
                                                    var3881 = this._level.map;
                                                }
                                                var var3883: Int;
                                                var3883 = cast(null, Int);
                                                var wid53: Int;
                                                wid53 = var3881.wid;
                                                var var3886: Int;
                                                var3886 = var3786 + var3657 * var3881.wid;
                                                if (var3886 >= var3881.fastSpots.length) {
                                                    var3889 = false;
                                                } else {
                                                    var fastSpots17: Array<SpotFlags>;
                                                    fastSpots17 = cast var3881.fastSpots;
                                                    var var3892: SpotFlags;
                                                    var3892 = var3881.fastSpots[var3886];
                                                    if (var3892 != null) {
                                                        var var3896: Int;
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
                                            var var3902: Int;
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
                                var var3906: Int;
                                var3906 = var3366;
                                var var3907: Int;
                                var3907 = var3379;
                                var var3908: Int;
                                var3908 = var3388;
                                var var3909: Int;
                                var3909 = var3401;
                                var isPositionEmptyWithoutOneWay3: ((Int, Int) -> Bool);
                                isPositionEmptyWithoutOneWay3 = this.isPositionEmptyWithoutOneWay;
                                if (isPositionEmptyWithoutOneWay3(var3366, var3379) && isPositionEmptyWithoutOneWay3(var3388, var3401)) {
                                    var var3914: Int;
                                    var3914 = var3401 - var3379;
                                    var var3915: Int;
                                    var3915 = var3388 - var3366;
                                    var var3917: Int;
                                    var3917 = (var3914 < 0 ? -var3914 : var3914);
                                    var var3919: Int;
                                    var3919 = (var3915 < 0 ? -var3915 : var3915);
                                    var var3920: Bool;
                                    var3920 = var3917 > var3919;
                                    if (var3917 > var3919) {
                                        var3906 = var3379;
                                        var3907 = var3366;
                                        var3908 = var3401;
                                        var3909 = var3388;
                                    }
                                    if (var3908 < var3906) {
                                        var var3921: Int;
                                        var3921 = var3906;
                                        var3906 = var3908;
                                        var3908 = var3921;
                                        var var3922: Int;
                                        var3922 = var3907;
                                        var3907 = var3909;
                                        var3909 = var3922;
                                    }
                                    var var3923: Int;
                                    var3923 = var3908 - var3906;
                                    var var3924: Int;
                                    var3924 = var3909 - var3907;
                                    var var3928: Int;
                                    var3928 = Math.floor((var3909 - var3907 < 0 ? -var3924 : var3924));
                                    var var3932: Int;
                                    var3932 = Math.floor(var3923 / 2.0);
                                    var var3933: Int;
                                    var3933 = var3907;
                                    var var3934: Int;
                                    var3934 = (var3907 < var3909 ? 1 : -1);
                                    var var3935: Bool;
                                    var3935 = true;
                                    if (var3920) {
                                        var var3938: Int;
                                        var3938 = var3908 + 1;
                                        for (var3939 in var3906...var3938) {
                                            var var3940: Bool;
                                            var3940 = isPositionEmptyWithoutOneWay3(var3933, var3939);
                                            if (!var3940) {
                                                var3935 = false;
                                                break;
                                            }
                                            var var3942: Int;
                                            var3942 = var3932 - var3928;
                                            var3932 = var3942;
                                            if (var3942 < 0) {
                                                var3933 += var3934;
                                                var3932 += var3923;
                                            }
                                        }
                                    } else {
                                        var var3948: Int;
                                        var3948 = var3908 + 1;
                                        for (var3949 in var3906...var3948) {
                                            var var3950: Bool;
                                            var3950 = isPositionEmptyWithoutOneWay3(var3949, var3933);
                                            if (!var3950) {
                                                var3935 = false;
                                                break;
                                            }
                                            var var3952: Int;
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
                        var oldSkill2: OldSkill;
                        oldSkill2 = super.getOldSkill("ccBot");
                        oldSkill2.prepare(null);
                        break;
                    }
                }
            }
        }
    }

    public function onPathGenerated(genPath: Array<tool.CPoint>): Void {
        if (this.life <= 0 || this.destroyed) {
            return;
        }
        this.path = genPath;
        if (this.path.length == 0) {
            if (this.aTarget != null) {
                var var19: Float;
                var19 = this.cx + this.xr;
                var var25: Float;
                var25 = this.cy + this.yr - this.hei * 0.020833333333333332;
                var var30: Float;
                var30 = this.aTarget.cx + 0.5;
                var var34: Float;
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
        var result: Bool = true;
        for (e in this._team.asMobs) {
            var var22: Bool;
            if (e != this && e.type == this.type && e.life > 0) {
                var var15: Float;
                if (e == null) {
                    var15 = 99999.0;
                } else {
                    var var35: Float;
                    var35 = this.cx + this.xr - (e.cx + e.xr);
                    var var48: Float;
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
                        var t: Float;
                        t = (a.chargeMaxF + a.coolDownMaxF) * 0.6;
                        var oldSkill: OldSkill;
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
        if (this._level == null) {
            var2 = null;
        } else {
            var var4: LevelMap;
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
        var var19: Room;
        if (this._level == null) {
            var19 = null;
        } else {
            var var21: LevelMap;
            if (this._level == null) {
                var21 = null;
            } else {
                var21 = this._level.map;
            }
            var19 = var21.getRoomAt(this.cx, this.cy);
        }
        var x2: Int = var19.x;
        var var27: Room;
        if (this._level == null) {
            var27 = null;
        } else {
            var var29: LevelMap;
            if (this._level == null) {
                var29 = null;
            } else {
                var29 = this._level.map;
            }
            var27 = var29.getRoomAt(this.cx, this.cy);
        }
        var cx: Int = x2 + 1 + Std.random(var27.wid - 1 - 1 + 1);
        var var40: Room;
        if (this._level == null) {
            var40 = null;
        } else {
            var var42: LevelMap;
            if (this._level == null) {
                var42 = null;
            } else {
                var42 = this._level.map;
            }
            var40 = var42.getRoomAt(this.cx, this.cy);
        }
        var y2: Int = var40.y;
        var var48: Room;
        if (this._level == null) {
            var48 = null;
        } else {
            var var50: LevelMap;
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
        var var17: Int = x + 2;
        for (cx in x - 1...var17) {
            var var18: Int;
            var18 = y + 2;
            for (cy in y - 1...var18) {
                var var10: LevelMap;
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
        super.fixedUpdate();
        if (this.path.length > 0) {
            this.moveTo = this.path.pop();
        }
        if (!super.aiLocked() && this.moveTo != null) {
            if (this.affects[8].length <= 0 && !super.moveBlocked()) {
                var a: Float;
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
            for (i in 0...(this.tentacleCount)) {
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
                    tentacleCd._setF(945815552, tentacle.moveCD / cast(runFactor, Float) * tentacle.cd.baseFps, false);
                    this._level.lAudio.playEventAt(this.moveSounds[Std.random(this.moveSounds.length)], pt.x, pt.y, 0.33, null, null);
                }
            }
        }
        for (i in 0...(this.tentacleCount)) {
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
            for (i in 0...(this.tentacleCount)) {
                var var135: en.mob.AnimatedPaw;
                var135 = this.tentacles[i];
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                var propsColor3: Null<Int>;
                propsColor3 = this._infos.props.color;
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                var var155: Int;
                var155 = cast(propsColor3, Int);
                var props2: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; };
                props2 = this._infos.props;
                var color22: Null<Int>;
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
            for (i in 0...(this.tentacleCount)) {
                var var27: en.mob.AnimatedPaw;
                var27 = this.tentacles[i];
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                var glowInnerColor4: Null<Int>;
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
        var var7: Int = this.cx;
        var var57: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
        var var12: Int = tx;
        var var13: Int = ty;
        var var14: LevelMap;
        if (this._level == null) {
            var14 = null;
        } else {
            var14 = this._level.map;
        }
        var var18: LevelMap;
        var var25: Bool;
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
        var var28: Bool;
        if (!var25) {
            if (ignoreSpotType != null) {
                var var140: LevelMap;
                if (this._level == null) {
                    var140 = null;
                } else {
                    var140 = this._level.map;
                }
                var var142: Int;
                var142 = cast(ignoreSpotType, Int);
                var var145: Int;
                var145 = var7 + var57 * var140.wid;
                if (var145 >= var140.fastSpots.length) {
                    var28 = false;
                } else {
                    var var29: SpotFlags;
                    var29 = var140.fastSpots[var145];
                    if (var29 != null) {
                        var var150: Int;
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
        var var266: Bool;
        if (var28) {
            var var156: LevelMap;
            if (this._level == null) {
                var156 = null;
            } else {
                var156 = this._level.map;
            }
            var var23: LevelMap;
            var var32: Bool;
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
            var var33: Bool;
            if (!var32) {
                if (ignoreSpotType != null) {
                    var var247: LevelMap;
                    if (this._level == null) {
                        var247 = null;
                    } else {
                        var247 = this._level.map;
                    }
                    var var249: Int;
                    var249 = cast(ignoreSpotType, Int);
                    var var252: Int;
                    var252 = tx + ty * var247.wid;
                    if (var252 >= var247.fastSpots.length) {
                        var33 = false;
                    } else {
                        var var257: SpotFlags;
                        var257 = var247.fastSpots[var252];
                        if (var257 != null) {
                            var var261: Int;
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
                var var290: LevelMap;
                if (this._level == null) {
                    var290 = null;
                } else {
                    var290 = this._level.map;
                }
                var var323: LevelMap;
                var var46: Bool;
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
                var var48: Bool;
                if (!var46) {
                    if (ignoreSpotType != null) {
                        var var377: LevelMap;
                        if (this._level == null) {
                            var377 = null;
                        } else {
                            var377 = this._level.map;
                        }
                        var var379: Int;
                        var379 = cast(ignoreSpotType, Int);
                        var var382: Int;
                        var382 = var37 + var288 * var377.wid;
                        if (var382 >= var377.fastSpots.length) {
                            var48 = false;
                        } else {
                            var var387: SpotFlags;
                            var387 = var377.fastSpots[var382];
                            if (var387 != null) {
                                var var391: Int;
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
                var var397: Int;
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
                var var406: LevelMap;
                if (this._level == null) {
                    var406 = null;
                } else {
                    var406 = this._level.map;
                }
                var var442: LevelMap;
                var var497: Bool;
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
                var var507: Bool;
                if (!var497) {
                    if (ignoreSpotType != null) {
                        var var499: LevelMap;
                        if (this._level == null) {
                            var499 = null;
                        } else {
                            var499 = this._level.map;
                        }
                        var var501: Int;
                        var501 = cast(ignoreSpotType, Int);
                        var var504: Int;
                        var504 = var404 + var37 * var499.wid;
                        if (var504 >= var499.fastSpots.length) {
                            var507 = false;
                        } else {
                            var var510: SpotFlags;
                            var510 = var499.fastSpots[var504];
                            if (var510 != null) {
                                var var514: Int;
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
                var var520: Int;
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
        this.black = __ctx.input.get(__ctx.inPos++) != 0;
    }

    public static function __anon_6276(var0: (Void -> Dynamic)): Float {
        return cast(var0(), Float);
    }

    public static function __anon_6278(var0: ((Dynamic) -> Void), var1: Float): Void {
        var0(var1);
    }

    public static function __anon_27488(inf: __ClosureCtx_12410): Void {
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
            var areaVertUp2: tool.Area;
            areaVertUp2 = (switch (inf) { case __ClosureCtx_12410.Ctx(_, _, _, __param): __param; }).areaVertUp;
            var var87: Bool;
            if (entity.life > 0 && !entity.destroyed) {
                if (entity.useRectHitbox) {
                    if (areaVertUp2.isCircle) {
                        var var31: Float;
                        if (areaVertUp2.relativeTo == null) {
                            var31 = areaVertUp2.x;
                        } else {
                            var relativeTo2: Entity;
                            relativeTo2 = areaVertUp2.relativeTo;
                            var31 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                        }
                        var var36: Bool;
                        if (var31 >= (entity.cx + entity.xr) * 24.0 - entity.radius - areaVertUp2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            var var117: Float;
                            if (areaVertUp2.relativeTo == null) {
                                var117 = areaVertUp2.x;
                            } else {
                                var relativeTo3: Entity;
                                relativeTo3 = areaVertUp2.relativeTo;
                                var117 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                            }
                            var36 = var117 < (entity.cx + entity.xr) * 24.0 + entity.radius + areaVertUp2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var36 = false;
                        }
                        var var38: Bool;
                        if (var36) {
                            var var148: Float;
                            if (areaVertUp2.relativeTo == null) {
                                var148 = areaVertUp2.y;
                            } else {
                                if (areaVertUp2.relativeTo.affects[0].length > 0) {
                                    var relativeTo4: Entity;
                                    relativeTo4 = areaVertUp2.relativeTo;
                                    var148 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - areaVertUp2.relativeTo.hei * 0.5 + areaVertUp2.y;
                                } else {
                                    var relativeTo5: Entity;
                                    relativeTo5 = areaVertUp2.relativeTo;
                                    var148 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + areaVertUp2.y;
                                }
                            }
                            var38 = var148 >= (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5 - entity.hei * 0.5 - areaVertUp2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var38 = false;
                        }
                        if (var38) {
                            var var208: Float;
                            if (areaVertUp2.relativeTo == null) {
                                var208 = areaVertUp2.y;
                            } else {
                                if (areaVertUp2.relativeTo.affects[0].length > 0) {
                                    var relativeTo6: Entity;
                                    relativeTo6 = areaVertUp2.relativeTo;
                                    var208 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - areaVertUp2.relativeTo.hei * 0.5 + areaVertUp2.y;
                                } else {
                                    var relativeTo7: Entity;
                                    relativeTo7 = areaVertUp2.relativeTo;
                                    var208 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + areaVertUp2.y;
                                }
                            }
                            var87 = var208 < (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5 + entity.hei * 0.5 + areaVertUp2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var87 = false;
                        }
                    } else {
                        var var270: Float;
                        if (areaVertUp2.relativeTo == null) {
                            var270 = areaVertUp2.x;
                        } else {
                            var relativeTo8: Entity;
                            relativeTo8 = areaVertUp2.relativeTo;
                            var270 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                        }
                        var var321: Bool;
                        if (var270 >= (entity.cx + entity.xr) * 24.0 - entity.radius - areaVertUp2.widPx * 0.5) {
                            var var296: Float;
                            if (areaVertUp2.relativeTo == null) {
                                var296 = areaVertUp2.x;
                            } else {
                                var relativeTo9: Entity;
                                relativeTo9 = areaVertUp2.relativeTo;
                                var296 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                            }
                            var321 = var296 < (entity.cx + entity.xr) * 24.0 + entity.radius + areaVertUp2.widPx * 0.5;
                        } else {
                            var321 = false;
                        }
                        var var376: Bool;
                        if (var321) {
                            var var323: Float;
                            if (areaVertUp2.relativeTo == null) {
                                var323 = areaVertUp2.y;
                            } else {
                                if (areaVertUp2.relativeTo.affects[0].length > 0) {
                                    var relativeTo10: Entity;
                                    relativeTo10 = areaVertUp2.relativeTo;
                                    var323 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - areaVertUp2.relativeTo.hei * 0.5 + areaVertUp2.y;
                                } else {
                                    var relativeTo11: Entity;
                                    relativeTo11 = areaVertUp2.relativeTo;
                                    var323 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + areaVertUp2.y;
                                }
                            }
                            var376 = var323 >= (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5 - entity.hei * 0.5 - areaVertUp2.heiPx * 0.5;
                        } else {
                            var376 = false;
                        }
                        if (var376) {
                            var var378: Float;
                            if (areaVertUp2.relativeTo == null) {
                                var378 = areaVertUp2.y;
                            } else {
                                if (areaVertUp2.relativeTo.affects[0].length > 0) {
                                    var relativeTo12: Entity;
                                    relativeTo12 = areaVertUp2.relativeTo;
                                    var378 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - areaVertUp2.relativeTo.hei * 0.5 + areaVertUp2.y;
                                } else {
                                    var relativeTo13: Entity;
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
                        var var436: Float;
                        if (areaVertUp2.relativeTo == null) {
                            var436 = areaVertUp2.x;
                        } else {
                            var relativeTo14: Entity;
                            relativeTo14 = areaVertUp2.relativeTo;
                            var436 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                        }
                        var var452: Float;
                        if (areaVertUp2.relativeTo == null) {
                            var452 = areaVertUp2.y;
                        } else {
                            if (areaVertUp2.relativeTo.affects[0].length > 0) {
                                var relativeTo15: Entity;
                                relativeTo15 = areaVertUp2.relativeTo;
                                var452 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - areaVertUp2.relativeTo.hei * 0.5 + areaVertUp2.y;
                            } else {
                                var relativeTo16: Entity;
                                relativeTo16 = areaVertUp2.relativeTo;
                                var452 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + areaVertUp2.y;
                            }
                        }
                        var var494: Float;
                        var494 = (entity.cx + entity.xr) * 24.0;
                        var var504: Float;
                        var504 = (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5;
                        var87 = (var436 - var494) * (var436 - var494) + (var452 - var504) * (var452 - var504) <= (areaVertUp2.widPx / 24.0 * 24.0 * 0.5 + entity.radius) * (areaVertUp2.widPx / 24.0 * 24.0 * 0.5 + entity.radius);
                    } else {
                        var var532: Float;
                        if (areaVertUp2.relativeTo == null) {
                            var532 = areaVertUp2.x;
                        } else {
                            var relativeTo17: Entity;
                            relativeTo17 = areaVertUp2.relativeTo;
                            var532 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                        }
                        var var590: Bool;
                        if ((entity.cx + entity.xr) * 24.0 >= var532 - areaVertUp2.widPx * 0.5 - entity.radius * 0.75) {
                            var var562: Float;
                            if (areaVertUp2.relativeTo == null) {
                                var562 = areaVertUp2.x;
                            } else {
                                var relativeTo18: Entity;
                                relativeTo18 = areaVertUp2.relativeTo;
                                var562 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                            }
                            var590 = (entity.cx + entity.xr) * 24.0 < var562 + areaVertUp2.widPx * 0.5 + entity.radius * 0.75;
                        } else {
                            var590 = false;
                        }
                        var var648: Bool;
                        if (var590) {
                            var var593: Float;
                            if (areaVertUp2.relativeTo == null) {
                                var593 = areaVertUp2.y;
                            } else {
                                if (areaVertUp2.relativeTo.affects[0].length > 0) {
                                    var relativeTo19: Entity;
                                    relativeTo19 = areaVertUp2.relativeTo;
                                    var593 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - areaVertUp2.relativeTo.hei * 0.5 + areaVertUp2.y;
                                } else {
                                    var relativeTo20: Entity;
                                    relativeTo20 = areaVertUp2.relativeTo;
                                    var593 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + areaVertUp2.y;
                                }
                            }
                            var648 = (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5 >= var593 - areaVertUp2.heiPx * 0.5 - entity.radius * 0.75;
                        } else {
                            var648 = false;
                        }
                        if (var648) {
                            var var651: Float;
                            if (areaVertUp2.relativeTo == null) {
                                var651 = areaVertUp2.y;
                            } else {
                                if (areaVertUp2.relativeTo.affects[0].length > 0) {
                                    var relativeTo21: Entity;
                                    relativeTo21 = areaVertUp2.relativeTo;
                                    var651 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - areaVertUp2.relativeTo.hei * 0.5 + areaVertUp2.y;
                                } else {
                                    var relativeTo22: Entity;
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
        var var48: (Void -> Float);
        if (var47 == null) {
            var48 = null;
        } else {
            var48 = () -> cast(var47(), Float);
        }
        var var49: ((Dynamic) -> Void) = (atk) -> (switch (inf) { case __ClosureCtx_12410.Ctx(_, _, _, __param): __param; }).animPositionY = cast(atk, Float);
        var var50: ((Float) -> Void);
        var50 = var49;
        var _tween: Tween = tw2.create_(var48, var50, null, (switch (inf) { case __ClosureCtx_12410.Ctx(_, _, _, __param): __param; }).bodyChargePositionY, TType.TBurnOut, cd * 1000.0);
        (switch (inf) { case __ClosureCtx_12410.Ctx(_, _, _, __param): __param; }).bodyAnimatedY = true;
        (switch (inf) { case __ClosureCtx_12410.Ctx(_, _, _, __param): __param; }).hasCCTarget = false;
    }

    public static function __anon_27491(inf: __ClosureCtx_12410, atk: Float): Void {
        var var6: Bool = (switch (inf) { case __ClosureCtx_12410.Ctx(_, _, __param, _): __param; })[0];
        if (!var6) {
            var chargeF2: Float = (switch (inf) { case __ClosureCtx_12410.Ctx(_, __param, _, _): __param; }).chargeF;
            var var47: Float;
            if (chargeF2 > 0.0) {
                var47 = (switch (inf) { case __ClosureCtx_12410.Ctx(_, __param, _, _): __param; }).framesToSec((switch (inf) { case __ClosureCtx_12410.Ctx(_, __param, _, _): __param; }).chargeF);
            } else {
                var47 = 0.0;
            }
            if (var47 <= 0.32) {
                var var49: Array<Dynamic>;
                var49 = (switch (inf) { case __ClosureCtx_12410.Ctx(_, _, __param, _): __param; });
                var49[0] = true;
                (switch (inf) { case __ClosureCtx_12410.Ctx(_, _, _, __param): __param; })._level.fx.attackAnnounceFree((switch (inf) { case __ClosureCtx_12410.Ctx(_, _, _, __param): __param; }).get_targetSprPosX(), (switch (inf) { case __ClosureCtx_12410.Ctx(_, _, _, __param): __param; }).get_targetSprPosY() - 10.0, null);
            }
        }
        var propsStayDuration: Float = cast((switch (inf) { case __ClosureCtx_12410.Ctx(__param, _, _, _): __param; }).props.stayDuration, Float);
        if (propsStayDuration < atk && !(switch (inf) { case __ClosureCtx_12410.Ctx(_, _, _, __param): __param; }).hasCCTarget) {
            var var21: LevelMap;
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
            var var29: (Void -> Float);
            if (var28 == null) {
                var29 = null;
            } else {
                var29 = () -> cast(var28(), Float);
            }
            var var30: ((Dynamic) -> Void) = (atk) -> (switch (inf) { case __ClosureCtx_12410.Ctx(_, _, _, __param): __param; }).animPositionY = cast(atk, Float);
            var var31: ((Float) -> Void);
            var31 = var30;
            var _tween: Tween = tw2.create_(var29, var31, null, (switch (inf) { case __ClosureCtx_12410.Ctx(_, _, _, __param): __param; }).bodyHitPositionY, TType.TElasticBoth, cd * 1000.0);
            (switch (inf) { case __ClosureCtx_12410.Ctx(_, _, _, __param): __param; }).hasCCTarget = true;
            (switch (inf) { case __ClosureCtx_12410.Ctx(_, _, _, __param): __param; })._level.fx.boilerRoomAttackTail((switch (inf) { case __ClosureCtx_12410.Ctx(_, _, _, __param): __param; }).get_targetSprPosX(), (switch (inf) { case __ClosureCtx_12410.Ctx(_, _, _, __param): __param; }).animPositionY, (switch (inf) { case __ClosureCtx_12410.Ctx(_, _, _, __param): __param; }).get_targetSprPosX(), (switch (inf) { case __ClosureCtx_12410.Ctx(_, _, _, __param): __param; }).bodyHitPositionY, 9109564);
            if ((switch (inf) { case __ClosureCtx_12410.Ctx(__param, _, _, _): __param; }).chargeAnim != null && (switch (inf) { case __ClosureCtx_12410.Ctx(__param, _, _, _): __param; }).chargeAnimSpd != null) {
                var loop2: AnimManager;
                loop2 = (switch (inf) { case __ClosureCtx_12410.Ctx(_, _, _, __param): __param; }).spr.get_anim().play((switch (inf) { case __ClosureCtx_12410.Ctx(__param, _, _, _): __param; }).execAnim, null, null).loop(null);
                if (!loop2.destroyed && loop2.stack.length > 0) {
                    loop2.stack[loop2.stack.length - 1].speed = cast((switch (inf) { case __ClosureCtx_12410.Ctx(__param, _, _, _): __param; }).execAnimSpd, Float);
                }
            }
        }
    }

    public static function __anon_27494(atk: __ClosureCtx_12415): Void {
        (switch (atk) { case __ClosureCtx_12415.Ctx(_, __param): __param; }).spr.get_anim().stopWithStateAnims();
        (switch (atk) { case __ClosureCtx_12415.Ctx(_, __param): __param; }).hasCCTarget = false;
        (switch (atk) { case __ClosureCtx_12415.Ctx(__param, _): __param; }).playReleaseSfx(null, null, false, 0.0, null);
        (switch (atk) { case __ClosureCtx_12415.Ctx(_, __param): __param; })._level.viewport.shakeS(0.5, 0.3, 0.3);
        var tw2: Tweenie = (switch (atk) { case __ClosureCtx_12415.Ctx(_, __param): __param; }).tw;
        var var19: (Void -> Dynamic) = () -> (switch (atk) { case __ClosureCtx_12415.Ctx(_, __param): __param; }).animPositionY;
        var var20: (Void -> Float);
        if (var19 == null) {
            var20 = null;
        } else {
            var20 = () -> cast(var19(), Float);
        }
        var var21: ((Dynamic) -> Void) = (this_) -> (switch (atk) { case __ClosureCtx_12415.Ctx(_, __param): __param; }).animPositionY = cast(this_, Float);
        var var22: ((Float) -> Void);
        var22 = var21;
        var _tween: Tween = tw2.create_(var20, var22, null, ((switch (atk) { case __ClosureCtx_12415.Ctx(_, __param): __param; }).cy + (switch (atk) { case __ClosureCtx_12415.Ctx(_, __param): __param; }).yr) * 24.0 - (switch (atk) { case __ClosureCtx_12415.Ctx(_, __param): __param; }).hei * 0.5, TType.TElasticBoth, 300.0);
        var tweenieY: Tween = _tween;
        _tween.onEnd = () -> (switch (atk) { case __ClosureCtx_12415.Ctx(_, __param): __param; }).bodyAnimatedY = false;
    }

    public static function __anon_27498(inf: __ClosureCtx_12419, this_: Float): Void {
        if ((switch (inf) { case __ClosureCtx_12419.Ctx(__param, _): __param; }).chargeAnim != null && (switch (inf) { case __ClosureCtx_12419.Ctx(__param, _): __param; }).chargeAnimSpd != null) {
            var play2: AnimManager = (switch (inf) { case __ClosureCtx_12419.Ctx(_, __param): __param; }).spr.get_anim().play((switch (inf) { case __ClosureCtx_12419.Ctx(__param, _): __param; }).execAnim, null, null);
            if (!play2.destroyed && play2.stack.length > 0) {
                play2.stack[play2.stack.length - 1].speed = cast((switch (inf) { case __ClosureCtx_12419.Ctx(__param, _): __param; }).execAnimSpd, Float);
            }
        }
        (switch (inf) { case __ClosureCtx_12419.Ctx(_, __param): __param; }).lockAiS((switch (inf) { case __ClosureCtx_12419.Ctx(__param, _): __param; }).lockAiAfter);
        var o: tool.Team.TeamIterator;
        if ((switch (inf) { case __ClosureCtx_12419.Ctx(_, __param): __param; })._team == null) {
            o = null;
        } else {
            var var66: tool.Team = (switch (inf) { case __ClosureCtx_12419.Ctx(_, __param): __param; })._team;
            o = var66.opponentsIterator.reset(var66);
        }
        while (o.hasNext()) {
            var o1: Entity;
            o1 = o.next();
            var areaVertUp2: tool.Area = (switch (inf) { case __ClosureCtx_12419.Ctx(_, __param): __param; }).areaVertUp;
            var var74: Bool;
            if (o1.life > 0 && !o1.destroyed) {
                if (o1.useRectHitbox) {
                    if (areaVertUp2.isCircle) {
                        var var27: Float;
                        if (areaVertUp2.relativeTo == null) {
                            var27 = areaVertUp2.x;
                        } else {
                            var relativeTo2: Entity;
                            relativeTo2 = areaVertUp2.relativeTo;
                            var27 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                        }
                        var var32: Bool;
                        if (var27 >= (o1.cx + o1.xr) * 24.0 - o1.radius - areaVertUp2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            var var104: Float;
                            if (areaVertUp2.relativeTo == null) {
                                var104 = areaVertUp2.x;
                            } else {
                                var relativeTo3: Entity;
                                relativeTo3 = areaVertUp2.relativeTo;
                                var104 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                            }
                            var32 = var104 < (o1.cx + o1.xr) * 24.0 + o1.radius + areaVertUp2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var32 = false;
                        }
                        var var34: Bool;
                        if (var32) {
                            var var135: Float;
                            if (areaVertUp2.relativeTo == null) {
                                var135 = areaVertUp2.y;
                            } else {
                                if (areaVertUp2.relativeTo.affects[0].length > 0) {
                                    var relativeTo4: Entity;
                                    relativeTo4 = areaVertUp2.relativeTo;
                                    var135 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - areaVertUp2.relativeTo.hei * 0.5 + areaVertUp2.y;
                                } else {
                                    var relativeTo5: Entity;
                                    relativeTo5 = areaVertUp2.relativeTo;
                                    var135 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + areaVertUp2.y;
                                }
                            }
                            var34 = var135 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - areaVertUp2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var34 = false;
                        }
                        if (var34) {
                            var var195: Float;
                            if (areaVertUp2.relativeTo == null) {
                                var195 = areaVertUp2.y;
                            } else {
                                if (areaVertUp2.relativeTo.affects[0].length > 0) {
                                    var relativeTo6: Entity;
                                    relativeTo6 = areaVertUp2.relativeTo;
                                    var195 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - areaVertUp2.relativeTo.hei * 0.5 + areaVertUp2.y;
                                } else {
                                    var relativeTo7: Entity;
                                    relativeTo7 = areaVertUp2.relativeTo;
                                    var195 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + areaVertUp2.y;
                                }
                            }
                            var74 = var195 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + areaVertUp2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var74 = false;
                        }
                    } else {
                        var var257: Float;
                        if (areaVertUp2.relativeTo == null) {
                            var257 = areaVertUp2.x;
                        } else {
                            var relativeTo8: Entity;
                            relativeTo8 = areaVertUp2.relativeTo;
                            var257 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                        }
                        var var308: Bool;
                        if (var257 >= (o1.cx + o1.xr) * 24.0 - o1.radius - areaVertUp2.widPx * 0.5) {
                            var var283: Float;
                            if (areaVertUp2.relativeTo == null) {
                                var283 = areaVertUp2.x;
                            } else {
                                var relativeTo9: Entity;
                                relativeTo9 = areaVertUp2.relativeTo;
                                var283 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                            }
                            var308 = var283 < (o1.cx + o1.xr) * 24.0 + o1.radius + areaVertUp2.widPx * 0.5;
                        } else {
                            var308 = false;
                        }
                        var var363: Bool;
                        if (var308) {
                            var var310: Float;
                            if (areaVertUp2.relativeTo == null) {
                                var310 = areaVertUp2.y;
                            } else {
                                if (areaVertUp2.relativeTo.affects[0].length > 0) {
                                    var relativeTo10: Entity;
                                    relativeTo10 = areaVertUp2.relativeTo;
                                    var310 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - areaVertUp2.relativeTo.hei * 0.5 + areaVertUp2.y;
                                } else {
                                    var relativeTo11: Entity;
                                    relativeTo11 = areaVertUp2.relativeTo;
                                    var310 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + areaVertUp2.y;
                                }
                            }
                            var363 = var310 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - areaVertUp2.heiPx * 0.5;
                        } else {
                            var363 = false;
                        }
                        if (var363) {
                            var var365: Float;
                            if (areaVertUp2.relativeTo == null) {
                                var365 = areaVertUp2.y;
                            } else {
                                if (areaVertUp2.relativeTo.affects[0].length > 0) {
                                    var relativeTo12: Entity;
                                    relativeTo12 = areaVertUp2.relativeTo;
                                    var365 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - areaVertUp2.relativeTo.hei * 0.5 + areaVertUp2.y;
                                } else {
                                    var relativeTo13: Entity;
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
                        var var423: Float;
                        if (areaVertUp2.relativeTo == null) {
                            var423 = areaVertUp2.x;
                        } else {
                            var relativeTo14: Entity;
                            relativeTo14 = areaVertUp2.relativeTo;
                            var423 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                        }
                        var var439: Float;
                        if (areaVertUp2.relativeTo == null) {
                            var439 = areaVertUp2.y;
                        } else {
                            if (areaVertUp2.relativeTo.affects[0].length > 0) {
                                var relativeTo15: Entity;
                                relativeTo15 = areaVertUp2.relativeTo;
                                var439 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - areaVertUp2.relativeTo.hei * 0.5 + areaVertUp2.y;
                            } else {
                                var relativeTo16: Entity;
                                relativeTo16 = areaVertUp2.relativeTo;
                                var439 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + areaVertUp2.y;
                            }
                        }
                        var var481: Float;
                        var481 = (o1.cx + o1.xr) * 24.0;
                        var var491: Float;
                        var491 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5;
                        var74 = (var423 - var481) * (var423 - var481) + (var439 - var491) * (var439 - var491) <= (areaVertUp2.widPx / 24.0 * 24.0 * 0.5 + o1.radius) * (areaVertUp2.widPx / 24.0 * 24.0 * 0.5 + o1.radius);
                    } else {
                        var var519: Float;
                        if (areaVertUp2.relativeTo == null) {
                            var519 = areaVertUp2.x;
                        } else {
                            var relativeTo17: Entity;
                            relativeTo17 = areaVertUp2.relativeTo;
                            var519 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                        }
                        var var577: Bool;
                        if ((o1.cx + o1.xr) * 24.0 >= var519 - areaVertUp2.widPx * 0.5 - o1.radius * 0.75) {
                            var var549: Float;
                            if (areaVertUp2.relativeTo == null) {
                                var549 = areaVertUp2.x;
                            } else {
                                var relativeTo18: Entity;
                                relativeTo18 = areaVertUp2.relativeTo;
                                var549 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                            }
                            var577 = (o1.cx + o1.xr) * 24.0 < var549 + areaVertUp2.widPx * 0.5 + o1.radius * 0.75;
                        } else {
                            var577 = false;
                        }
                        var var635: Bool;
                        if (var577) {
                            var var580: Float;
                            if (areaVertUp2.relativeTo == null) {
                                var580 = areaVertUp2.y;
                            } else {
                                if (areaVertUp2.relativeTo.affects[0].length > 0) {
                                    var relativeTo19: Entity;
                                    relativeTo19 = areaVertUp2.relativeTo;
                                    var580 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - areaVertUp2.relativeTo.hei * 0.5 + areaVertUp2.y;
                                } else {
                                    var relativeTo20: Entity;
                                    relativeTo20 = areaVertUp2.relativeTo;
                                    var580 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + areaVertUp2.y;
                                }
                            }
                            var635 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 >= var580 - areaVertUp2.heiPx * 0.5 - o1.radius * 0.75;
                        } else {
                            var635 = false;
                        }
                        if (var635) {
                            var var638: Float;
                            if (areaVertUp2.relativeTo == null) {
                                var638 = areaVertUp2.y;
                            } else {
                                if (areaVertUp2.relativeTo.affects[0].length > 0) {
                                    var relativeTo21: Entity;
                                    relativeTo21 = areaVertUp2.relativeTo;
                                    var638 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - areaVertUp2.relativeTo.hei * 0.5 + areaVertUp2.y;
                                } else {
                                    var relativeTo22: Entity;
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
                    var propsBump: Float;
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
            var areaVertBot2: tool.Area;
            areaVertBot2 = (switch (arg0) { case __ClosureCtx_12423.Ctx(__param, _, _, _): __param; }).areaVertBot;
            var var87: Bool;
            if (entity.life > 0 && !entity.destroyed) {
                if (entity.useRectHitbox) {
                    if (areaVertBot2.isCircle) {
                        var var31: Float;
                        if (areaVertBot2.relativeTo == null) {
                            var31 = areaVertBot2.x;
                        } else {
                            var relativeTo2: Entity;
                            relativeTo2 = areaVertBot2.relativeTo;
                            var31 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + areaVertBot2.x * areaVertBot2.relativeTo.dir;
                        }
                        var var36: Bool;
                        if (var31 >= (entity.cx + entity.xr) * 24.0 - entity.radius - areaVertBot2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            var var117: Float;
                            if (areaVertBot2.relativeTo == null) {
                                var117 = areaVertBot2.x;
                            } else {
                                var relativeTo3: Entity;
                                relativeTo3 = areaVertBot2.relativeTo;
                                var117 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + areaVertBot2.x * areaVertBot2.relativeTo.dir;
                            }
                            var36 = var117 < (entity.cx + entity.xr) * 24.0 + entity.radius + areaVertBot2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var36 = false;
                        }
                        var var38: Bool;
                        if (var36) {
                            var var148: Float;
                            if (areaVertBot2.relativeTo == null) {
                                var148 = areaVertBot2.y;
                            } else {
                                if (areaVertBot2.relativeTo.affects[0].length > 0) {
                                    var relativeTo4: Entity;
                                    relativeTo4 = areaVertBot2.relativeTo;
                                    var148 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - areaVertBot2.relativeTo.hei * 0.5 + areaVertBot2.y;
                                } else {
                                    var relativeTo5: Entity;
                                    relativeTo5 = areaVertBot2.relativeTo;
                                    var148 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + areaVertBot2.y;
                                }
                            }
                            var38 = var148 >= (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5 - entity.hei * 0.5 - areaVertBot2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var38 = false;
                        }
                        if (var38) {
                            var var208: Float;
                            if (areaVertBot2.relativeTo == null) {
                                var208 = areaVertBot2.y;
                            } else {
                                if (areaVertBot2.relativeTo.affects[0].length > 0) {
                                    var relativeTo6: Entity;
                                    relativeTo6 = areaVertBot2.relativeTo;
                                    var208 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - areaVertBot2.relativeTo.hei * 0.5 + areaVertBot2.y;
                                } else {
                                    var relativeTo7: Entity;
                                    relativeTo7 = areaVertBot2.relativeTo;
                                    var208 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + areaVertBot2.y;
                                }
                            }
                            var87 = var208 < (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5 + entity.hei * 0.5 + areaVertBot2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var87 = false;
                        }
                    } else {
                        var var270: Float;
                        if (areaVertBot2.relativeTo == null) {
                            var270 = areaVertBot2.x;
                        } else {
                            var relativeTo8: Entity;
                            relativeTo8 = areaVertBot2.relativeTo;
                            var270 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + areaVertBot2.x * areaVertBot2.relativeTo.dir;
                        }
                        var var321: Bool;
                        if (var270 >= (entity.cx + entity.xr) * 24.0 - entity.radius - areaVertBot2.widPx * 0.5) {
                            var var296: Float;
                            if (areaVertBot2.relativeTo == null) {
                                var296 = areaVertBot2.x;
                            } else {
                                var relativeTo9: Entity;
                                relativeTo9 = areaVertBot2.relativeTo;
                                var296 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + areaVertBot2.x * areaVertBot2.relativeTo.dir;
                            }
                            var321 = var296 < (entity.cx + entity.xr) * 24.0 + entity.radius + areaVertBot2.widPx * 0.5;
                        } else {
                            var321 = false;
                        }
                        var var376: Bool;
                        if (var321) {
                            var var323: Float;
                            if (areaVertBot2.relativeTo == null) {
                                var323 = areaVertBot2.y;
                            } else {
                                if (areaVertBot2.relativeTo.affects[0].length > 0) {
                                    var relativeTo10: Entity;
                                    relativeTo10 = areaVertBot2.relativeTo;
                                    var323 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - areaVertBot2.relativeTo.hei * 0.5 + areaVertBot2.y;
                                } else {
                                    var relativeTo11: Entity;
                                    relativeTo11 = areaVertBot2.relativeTo;
                                    var323 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + areaVertBot2.y;
                                }
                            }
                            var376 = var323 >= (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5 - entity.hei * 0.5 - areaVertBot2.heiPx * 0.5;
                        } else {
                            var376 = false;
                        }
                        if (var376) {
                            var var378: Float;
                            if (areaVertBot2.relativeTo == null) {
                                var378 = areaVertBot2.y;
                            } else {
                                if (areaVertBot2.relativeTo.affects[0].length > 0) {
                                    var relativeTo12: Entity;
                                    relativeTo12 = areaVertBot2.relativeTo;
                                    var378 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - areaVertBot2.relativeTo.hei * 0.5 + areaVertBot2.y;
                                } else {
                                    var relativeTo13: Entity;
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
                        var var436: Float;
                        if (areaVertBot2.relativeTo == null) {
                            var436 = areaVertBot2.x;
                        } else {
                            var relativeTo14: Entity;
                            relativeTo14 = areaVertBot2.relativeTo;
                            var436 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + areaVertBot2.x * areaVertBot2.relativeTo.dir;
                        }
                        var var452: Float;
                        if (areaVertBot2.relativeTo == null) {
                            var452 = areaVertBot2.y;
                        } else {
                            if (areaVertBot2.relativeTo.affects[0].length > 0) {
                                var relativeTo15: Entity;
                                relativeTo15 = areaVertBot2.relativeTo;
                                var452 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - areaVertBot2.relativeTo.hei * 0.5 + areaVertBot2.y;
                            } else {
                                var relativeTo16: Entity;
                                relativeTo16 = areaVertBot2.relativeTo;
                                var452 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + areaVertBot2.y;
                            }
                        }
                        var var494: Float;
                        var494 = (entity.cx + entity.xr) * 24.0;
                        var var504: Float;
                        var504 = (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5;
                        var87 = (var436 - var494) * (var436 - var494) + (var452 - var504) * (var452 - var504) <= (areaVertBot2.widPx / 24.0 * 24.0 * 0.5 + entity.radius) * (areaVertBot2.widPx / 24.0 * 24.0 * 0.5 + entity.radius);
                    } else {
                        var var532: Float;
                        if (areaVertBot2.relativeTo == null) {
                            var532 = areaVertBot2.x;
                        } else {
                            var relativeTo17: Entity;
                            relativeTo17 = areaVertBot2.relativeTo;
                            var532 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + areaVertBot2.x * areaVertBot2.relativeTo.dir;
                        }
                        var var590: Bool;
                        if ((entity.cx + entity.xr) * 24.0 >= var532 - areaVertBot2.widPx * 0.5 - entity.radius * 0.75) {
                            var var562: Float;
                            if (areaVertBot2.relativeTo == null) {
                                var562 = areaVertBot2.x;
                            } else {
                                var relativeTo18: Entity;
                                relativeTo18 = areaVertBot2.relativeTo;
                                var562 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + areaVertBot2.x * areaVertBot2.relativeTo.dir;
                            }
                            var590 = (entity.cx + entity.xr) * 24.0 < var562 + areaVertBot2.widPx * 0.5 + entity.radius * 0.75;
                        } else {
                            var590 = false;
                        }
                        var var648: Bool;
                        if (var590) {
                            var var593: Float;
                            if (areaVertBot2.relativeTo == null) {
                                var593 = areaVertBot2.y;
                            } else {
                                if (areaVertBot2.relativeTo.affects[0].length > 0) {
                                    var relativeTo19: Entity;
                                    relativeTo19 = areaVertBot2.relativeTo;
                                    var593 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - areaVertBot2.relativeTo.hei * 0.5 + areaVertBot2.y;
                                } else {
                                    var relativeTo20: Entity;
                                    relativeTo20 = areaVertBot2.relativeTo;
                                    var593 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + areaVertBot2.y;
                                }
                            }
                            var648 = (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5 >= var593 - areaVertBot2.heiPx * 0.5 - entity.radius * 0.75;
                        } else {
                            var648 = false;
                        }
                        if (var648) {
                            var var651: Float;
                            if (areaVertBot2.relativeTo == null) {
                                var651 = areaVertBot2.y;
                            } else {
                                if (areaVertBot2.relativeTo.affects[0].length > 0) {
                                    var relativeTo21: Entity;
                                    relativeTo21 = areaVertBot2.relativeTo;
                                    var651 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - areaVertBot2.relativeTo.hei * 0.5 + areaVertBot2.y;
                                } else {
                                    var relativeTo22: Entity;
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
        var var48: (Void -> Float);
        if (var47 == null) {
            var48 = null;
        } else {
            var48 = () -> cast(var47(), Float);
        }
        var var49: ((Dynamic) -> Void) = (inf) -> (switch (arg0) { case __ClosureCtx_12423.Ctx(__param, _, _, _): __param; }).animPositionY = cast(inf, Float);
        var var50: ((Float) -> Void);
        var50 = var49;
        var _tween: Tween = tw2.create_(var48, var50, null, (switch (arg0) { case __ClosureCtx_12423.Ctx(__param, _, _, _): __param; }).bodyChargePositionY, TType.TBurnOut, cd * 1000.0);
        (switch (arg0) { case __ClosureCtx_12423.Ctx(__param, _, _, _): __param; }).bodyAnimatedY = true;
        (switch (arg0) { case __ClosureCtx_12423.Ctx(__param, _, _, _): __param; }).hasCCTarget = false;
    }

    public static function __anon_27503(arg0: __ClosureCtx_12423, inf: Float): Void {
        var var6: Bool = (switch (arg0) { case __ClosureCtx_12423.Ctx(_, _, _, __param): __param; })[0];
        if (!var6) {
            var chargeF2: Float = (switch (arg0) { case __ClosureCtx_12423.Ctx(_, _, __param, _): __param; }).chargeF;
            var var46: Float;
            if (chargeF2 > 0.0) {
                var46 = (switch (arg0) { case __ClosureCtx_12423.Ctx(_, _, __param, _): __param; }).framesToSec((switch (arg0) { case __ClosureCtx_12423.Ctx(_, _, __param, _): __param; }).chargeF);
            } else {
                var46 = 0.0;
            }
            if (var46 <= 0.32) {
                var var48: Array<Dynamic>;
                var48 = (switch (arg0) { case __ClosureCtx_12423.Ctx(_, _, _, __param): __param; });
                var48[0] = true;
                (switch (arg0) { case __ClosureCtx_12423.Ctx(__param, _, _, _): __param; })._level.fx.attackAnnounceFree((switch (arg0) { case __ClosureCtx_12423.Ctx(__param, _, _, _): __param; }).get_targetSprPosX(), (switch (arg0) { case __ClosureCtx_12423.Ctx(__param, _, _, _): __param; }).get_targetSprPosY() - 10.0, null);
            }
        }
        var propsStayDuration: Float = cast((switch (arg0) { case __ClosureCtx_12423.Ctx(_, __param, _, _): __param; }).props.stayDuration, Float);
        if (propsStayDuration < inf && !(switch (arg0) { case __ClosureCtx_12423.Ctx(__param, _, _, _): __param; }).hasCCTarget) {
            var var21: LevelMap;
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
            var var27: (Void -> Float);
            if (var26 == null) {
                var27 = null;
            } else {
                var27 = () -> cast(var26(), Float);
            }
            var var28: ((Dynamic) -> Void) = (inf) -> (switch (arg0) { case __ClosureCtx_12423.Ctx(__param, _, _, _): __param; }).animPositionY = cast(inf, Float);
            var var29: ((Float) -> Void);
            var29 = var28;
            var _tween: Tween = tw2.create_(var27, var29, null, (switch (arg0) { case __ClosureCtx_12423.Ctx(__param, _, _, _): __param; }).bodyHitPositionY, TType.TElasticBoth, cd * 1000.0);
            (switch (arg0) { case __ClosureCtx_12423.Ctx(__param, _, _, _): __param; }).hasCCTarget = true;
            (switch (arg0) { case __ClosureCtx_12423.Ctx(__param, _, _, _): __param; })._level.fx.boilerRoomAttackTail((switch (arg0) { case __ClosureCtx_12423.Ctx(__param, _, _, _): __param; }).get_targetSprPosX(), (switch (arg0) { case __ClosureCtx_12423.Ctx(__param, _, _, _): __param; }).animPositionY, (switch (arg0) { case __ClosureCtx_12423.Ctx(__param, _, _, _): __param; }).get_targetSprPosX(), (switch (arg0) { case __ClosureCtx_12423.Ctx(__param, _, _, _): __param; }).bodyHitPositionY, 9109564);
            if ((switch (arg0) { case __ClosureCtx_12423.Ctx(_, __param, _, _): __param; }).chargeAnim != null && (switch (arg0) { case __ClosureCtx_12423.Ctx(_, __param, _, _): __param; }).chargeAnimSpd != null) {
                var loop2: AnimManager;
                loop2 = (switch (arg0) { case __ClosureCtx_12423.Ctx(__param, _, _, _): __param; }).spr.get_anim().play((switch (arg0) { case __ClosureCtx_12423.Ctx(_, __param, _, _): __param; }).execAnim, null, null).loop(null);
                if (!loop2.destroyed && loop2.stack.length > 0) {
                    loop2.stack[loop2.stack.length - 1].speed = cast((switch (arg0) { case __ClosureCtx_12423.Ctx(_, __param, _, _): __param; }).execAnimSpd, Float);
                }
            }
        }
    }

    public static function __anon_27506(arg0: __ClosureCtx_12428): Void {
        (switch (arg0) { case __ClosureCtx_12428.Ctx(__param, _): __param; }).spr.get_anim().stopWithStateAnims();
        (switch (arg0) { case __ClosureCtx_12428.Ctx(__param, _): __param; }).hasCCTarget = false;
        (switch (arg0) { case __ClosureCtx_12428.Ctx(_, __param): __param; }).playReleaseSfx(null, null, false, 0.0, null);
        (switch (arg0) { case __ClosureCtx_12428.Ctx(__param, _): __param; })._level.viewport.shakeS(0.5, 0.3, 0.3);
        var tw2: Tweenie = (switch (arg0) { case __ClosureCtx_12428.Ctx(__param, _): __param; }).tw;
        var var19: (Void -> Dynamic) = () -> (switch (arg0) { case __ClosureCtx_12428.Ctx(__param, _): __param; }).animPositionY;
        var var20: (Void -> Float);
        if (var19 == null) {
            var20 = null;
        } else {
            var20 = () -> cast(var19(), Float);
        }
        var var21: ((Dynamic) -> Void) = (atk) -> (switch (arg0) { case __ClosureCtx_12428.Ctx(__param, _): __param; }).animPositionY = cast(atk, Float);
        var var22: ((Float) -> Void);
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
        (switch (arg0) { case __ClosureCtx_12432.Ctx(__param, _): __param; }).setAffectS(63, cast((switch (arg0) { case __ClosureCtx_12432.Ctx(_, __param): __param; }).props.duration, Float));
        (switch (arg0) { case __ClosureCtx_12432.Ctx(__param, _): __param; }).inCeiling = false;
    }

    public static function __anon_27513(arg0: __ClosureCtx_12436): Void {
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
        var var38: (Void -> Float);
        if (var37 == null) {
            var38 = null;
        } else {
            var38 = () -> cast(var37(), Float);
        }
        var var39: ((Dynamic) -> Void) = (inf) -> (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).animPositionX = cast(inf, Float);
        var var40: ((Float) -> Void);
        var40 = var39;
        var _tween: Tween = tw2.create_(var38, var40, null, (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).bodyChargePositionX, TType.TBurnOut, cd * 1000.0);
        (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).bodyAnimatedX = true;
        (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).bodyChargePositionY = ((switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).cy + (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).yr) * 24.0 - (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).hei * 0.5 - 24.0;
        (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).animPositionY = ((switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).cy + (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).yr) * 24.0 - (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).hei * 0.5;
        var tw3: Tweenie = (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).tw;
        var var147: (Void -> Dynamic) = () -> (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).animPositionY;
        var var148: (Void -> Float);
        if (var147 == null) {
            var148 = null;
        } else {
            var148 = () -> cast(var147(), Float);
        }
        var var149: ((Dynamic) -> Void) = (inf) -> (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).animPositionY = cast(inf, Float);
        var var150: ((Float) -> Void);
        var150 = var149;
        _tween = tw3.create_(var148, var150, null, (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).bodyChargePositionY, TType.TBurnOut, cd * 1000.0);
        (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).bodyAnimatedY = true;
        (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).hasCCTarget = false;
    }

    public static function __anon_27518(arg0: __ClosureCtx_12436, inf: Float): Void {
        var var6: Bool = (switch (arg0) { case __ClosureCtx_12436.Ctx(_, _, __param, _): __param; })[0];
        if (!var6) {
            var chargeF2: Float = (switch (arg0) { case __ClosureCtx_12436.Ctx(_, _, _, __param): __param; }).chargeF;
            var var45: Float;
            if (chargeF2 > 0.0) {
                var45 = (switch (arg0) { case __ClosureCtx_12436.Ctx(_, _, _, __param): __param; }).framesToSec((switch (arg0) { case __ClosureCtx_12436.Ctx(_, _, _, __param): __param; }).chargeF);
            } else {
                var45 = 0.0;
            }
            if (var45 <= 0.32) {
                var var47: Array<Dynamic>;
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
            var var27: (Void -> Float);
            if (var26 == null) {
                var27 = null;
            } else {
                var27 = () -> cast(var26(), Float);
            }
            var var28: ((Dynamic) -> Void) = (inf) -> (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).animPositionX = cast(inf, Float);
            var var29: ((Float) -> Void);
            var29 = var28;
            var _tween: Tween = tw2.create_(var27, var29, null, (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).bodyHitPositionX, TType.TElasticBoth, cd * 1000.0);
            var tweenie: Tween = _tween;
            (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).hasCCTarget = true;
            (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).bodyHitPositionY = ((switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).cy + (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).yr) * 24.0 - (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).hei * 0.5;
            var tw3: Tweenie = (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).tw;
            var var134: (Void -> Dynamic) = () -> (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).animPositionY;
            var var135: (Void -> Float);
            if (var134 == null) {
                var135 = null;
            } else {
                var135 = () -> cast(var134(), Float);
            }
            var var136: ((Dynamic) -> Void) = (inf) -> (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).animPositionY = cast(inf, Float);
            var var137: ((Float) -> Void);
            var137 = var136;
            _tween = tw3.create_(var135, var137, null, (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).bodyHitPositionY, TType.TElasticBoth, cd * 1000.0);
            (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).hasCCTarget = true;
            (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; })._level.fx.boilerRoomAttackTail((switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).animPositionX, (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).animPositionY, (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).bodyHitPositionX, (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).bodyHitPositionY, 9109564);
            if ((switch (arg0) { case __ClosureCtx_12436.Ctx(_, __param, _, _): __param; }).chargeAnim != null && (switch (arg0) { case __ClosureCtx_12436.Ctx(_, __param, _, _): __param; }).chargeAnimSpd != null) {
                var loop2: AnimManager;
                loop2 = (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).spr.get_anim().play((switch (arg0) { case __ClosureCtx_12436.Ctx(_, __param, _, _): __param; }).execAnim, null, null).loop(null);
                if (!loop2.destroyed && loop2.stack.length > 0) {
                    loop2.stack[loop2.stack.length - 1].speed = cast((switch (arg0) { case __ClosureCtx_12436.Ctx(_, __param, _, _): __param; }).execAnimSpd, Float);
                }
            }
        }
    }

    public static function __anon_27523(arg0: __ClosureCtx_12441): Void {
        (switch (arg0) { case __ClosureCtx_12441.Ctx(__param, _): __param; }).spr.get_anim().stopWithStateAnims();
        (switch (arg0) { case __ClosureCtx_12441.Ctx(__param, _): __param; }).hasCCTarget = false;
        (switch (arg0) { case __ClosureCtx_12441.Ctx(_, __param): __param; }).playReleaseSfx(null, null, false, 0.0, null);
        (switch (arg0) { case __ClosureCtx_12441.Ctx(__param, _): __param; })._level.viewport.shakeS(0.5, 0.3, 0.3);
        var currentCX: Int = Std.int((switch (arg0) { case __ClosureCtx_12441.Ctx(__param, _): __param; }).get_targetSprPosX() * 0.041666666666666664);
        var currentCY: Int = Std.int((switch (arg0) { case __ClosureCtx_12441.Ctx(__param, _): __param; }).get_targetSprPosY() * 0.041666666666666664);
        var map2: LevelMap = (switch (arg0) { case __ClosureCtx_12441.Ctx(__param, _): __param; })._level.map;
        var var26: Bool;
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
        var var34: (Void -> Float);
        if (var33 == null) {
            var34 = null;
        } else {
            var34 = () -> cast(var33(), Float);
        }
        var var35: ((Dynamic) -> Void) = (atk) -> (switch (arg0) { case __ClosureCtx_12441.Ctx(__param, _): __param; }).animPositionX = cast(atk, Float);
        var var36: ((Float) -> Void);
        var36 = var35;
        var _tween: Tween = tw2.create_(var34, var36, null, ((switch (arg0) { case __ClosureCtx_12441.Ctx(__param, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_12441.Ctx(__param, _): __param; }).xr) * 24.0, TType.TElasticBoth, 300.0);
        var tweenieX: Tween = _tween;
        _tween.onEnd = () -> (switch (arg0) { case __ClosureCtx_12441.Ctx(__param, _): __param; }).bodyAnimatedX = false;
        var tw3: Tweenie = (switch (arg0) { case __ClosureCtx_12441.Ctx(__param, _): __param; }).tw;
        var var105: (Void -> Dynamic) = () -> (switch (arg0) { case __ClosureCtx_12441.Ctx(__param, _): __param; }).animPositionY;
        var var106: (Void -> Float);
        if (var105 == null) {
            var106 = null;
        } else {
            var106 = () -> cast(var105(), Float);
        }
        var var107: ((Dynamic) -> Void) = (atk) -> (switch (arg0) { case __ClosureCtx_12441.Ctx(__param, _): __param; }).animPositionY = cast(atk, Float);
        var var108: ((Float) -> Void);
        var108 = var107;
        _tween = tw3.create_(var106, var108, null, ((switch (arg0) { case __ClosureCtx_12441.Ctx(__param, _): __param; }).cy + (switch (arg0) { case __ClosureCtx_12441.Ctx(__param, _): __param; }).yr) * 24.0 - (switch (arg0) { case __ClosureCtx_12441.Ctx(__param, _): __param; }).hei * 0.5, TType.TElasticBoth, 300.0);
        var tweenieY: Tween = _tween;
        _tween.onEnd = () -> (switch (arg0) { case __ClosureCtx_12441.Ctx(__param, _): __param; }).bodyAnimatedY = false;
    }
}
