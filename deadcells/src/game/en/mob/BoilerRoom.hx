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
        this.moveSounds = [
            (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/enm_staphy_move1.wav", hxd.res.Sound); }) : hxd.res.Sound),
            (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/enm_staphy_move2.wav", hxd.res.Sound); }) : hxd.res.Sound),
            (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/enm_staphy_move3.wav", hxd.res.Sound); }) : hxd.res.Sound),
            (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/enm_staphy_move4.wav", hxd.res.Sound); }) : hxd.res.Sound),
            (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/enm_staphy_move5.wav", hxd.res.Sound); }) : hxd.res.Sound),
            (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/enm_staphy_move6.wav", hxd.res.Sound); }) : hxd.res.Sound),
            (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/enm_staphy_move7.wav", hxd.res.Sound); }) : hxd.res.Sound)
        ];
    }

    public function updateIsInCeilingState(): Void {
        var var13: Bool;
        var map2: LevelMap = this._level.map;
        var cx2: Int = this.cx;
        var var16: Int = this.cy + 1;
        if (map2.hasColl(cx2, var16)) {
            var map3: LevelMap = this._level.map;
            var cx3: Int = this.cx;
            var var33: Int = this.cy - 1;
            var13 = map3.hasColl(cx3, var33);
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
        var hSprite: HSprite = new HSprite(get2, "fxEyeGlow", var10);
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
        var var3: LevelMap = (this._level == null ? null : this._level.map);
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
		this.tentacles[i] = new en.mob.AnimatedPaw(this, (this.black ? Assets.lib.get("atlas/blackboilerroom.atlas") : Assets.lib.get("atlas/boilerroom.atlas")), null, true);
		var mode: en.mob.PawMode = (i < this.tentacleCount / 2.0 ? en.mob.PawMode.Ground : en.mob.PawMode.Ceiling);
		if (this._infos == null) {
			this._infos = Data.mob.byId.get(this.type);
		}
		var propsFixedCD: Null<Float> = this._infos.props.fixedCD;
		if (this._infos == null) {
			this._infos = Data.mob.byId.get(this.type);
		}
		var startingCD: Float = i * (cast(propsFixedCD, Float) + cast(this._infos.props.moveCD, Float)) / this.tentacleCount;
		this.tentacles[i].init(this._level, 8, 5, mode, startingCD, stepAng * i + stepAng / 2.0);
		if (this._infos == null) {
			this._infos = Data.mob.byId.get(this.type);
		}
		this.tentacles[i].moveCD = cast(this._infos.props.moveCD, Float);
		if (this._infos == null) {
			this._infos = Data.mob.byId.get(this.type);
		}
		this.tentacles[i].fixedCD = cast(this._infos.props.fixedCD, Float);
		if (this._infos == null) {
			this._infos = Data.mob.byId.get(this.type);
		}
		this.tentacles[i].yStepOffset = cast(this._infos.props.yStepOffset, Float);
		this.tentacles[i].set_hasClaw(true);
		var paw: en.mob.AnimatedPaw = this.tentacles[i];
		if (this._infos == null) {
			this._infos = Data.mob.byId.get(this.type);
		}
		var glowInnerColor: Null<Int> = this._infos.glowInnerColor;
		if (this._infos == null) {
			this._infos = Data.mob.byId.get(this.type);
		}
		paw.setGlowColor(cast(glowInnerColor, Int), cast(this._infos.glowOuterColor, Int));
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
        var inf = super.getOldSkillInfos("ccTop");
        var atk: OldSkill = super.createOldSkill("ccTop", null);
        var announced: Bool = false;
        atk.setTimers(inf.charge, inf.coolDown, null);
        atk.hitFrame = inf.hitFrame * 2;
        atk.useSoundsFromMob(inf);
        atk.dynOnChargeStart = function(): Void {
            if (inf.chargeAnim != null && inf.chargeAnimSpd != null) {
                var loop2: AnimManager = this.spr.get_anim().play(inf.chargeAnim, null, null).loop(null);
                if (!loop2.destroyed && loop2.stack.length > 0) {
                    loop2.stack[loop2.stack.length - 1].speed = cast(inf.chargeAnimSpd, Float);
                }
            }
            atk.playChargeSfx(null, null);
            announced= false;
            var oneWayToDestroyCandidates2: Array<en.inter.BreakableOneWay> = this.oneWayToDestroyCandidates;
            oneWayToDestroyCandidates2.splice(0, oneWayToDestroyCandidates2.length);
            for (entity in this._level.listCurrentQuadElements) {
                var areaVertUp2: tool.Area;
                areaVertUp2 = this.areaVertUp;
                var var87: Bool;
                if(entity.life<=0 || entity.destroyed){var87=false;} else {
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
                }
                if (var87 && Std.is(entity, en.inter.BreakableOneWay)) {
                    this.oneWayToDestroyCandidates.push((cast entity : en.inter.BreakableOneWay));
                }
            }
            this.bodyChargePositionY = (this.cy + this.yr) * 24.0 - this.hei * 0.5 + 24.0;
            var cd: Float = inf.charge * cast(inf.props.delay, Float);
            this.animPositionY = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            var tw2: Tweenie = this.tw;
            var _tween: Tween = tw2.create_(function(): Dynamic { return this.animPositionY; }, function(atk: Dynamic): Void { this.animPositionY = cast(atk, Float); }, null, this.bodyChargePositionY, TType.TBurnOut, cd * 1000.0);
            this.bodyAnimatedY = true;
            this.hasCCTarget = false;
        };
        atk.dynOnCharging = function(__lam0: Float): Void {
            var var6: Bool = announced;
            if (!var6) {
                var chargeF2: Float = atk.chargeF;
                var var47: Float = (chargeF2 > 0.0 ? atk.framesToSec(atk.chargeF) : 0.0);
                if (var47 <= 0.32) {
                    announced= true;
                    this._level.fx.attackAnnounceFree(this.get_targetSprPosX(), this.get_targetSprPosY() - 10.0, null);
                }
            }
            var propsStayDuration: Float = cast(inf.props.stayDuration, Float);
            if (propsStayDuration < __lam0 && !this.hasCCTarget) {
                var var21: LevelMap = (this._level == null ? null : this._level.map);
                var ceilY: Int = var21.getCeilY(this.cx, this.cy, null, null);
                var extraY = (ceilY+1)*24; var targetSprPosY: Float = this.get_targetSprPosY();
                var var78: en.mob.BoilerRoom = this;
                var78.bodyHitPositionY = Math.max(extraY, targetSprPosY - cast(inf.props.height,Float)*24.0);
                var cd: Float = inf.charge - inf.charge * cast(inf.props.stayDuration, Float);
                var tw2: Tweenie = this.tw;
                var _tween: Tween = tw2.create_(function(): Dynamic { return this.animPositionY; }, function(__lam0: Dynamic): Void { this.animPositionY = cast(__lam0, Float); }, null, this.bodyHitPositionY, TType.TElasticBoth, cd * 1000.0);
                this.hasCCTarget = true;
                this._level.fx.boilerRoomAttackTail(this.get_targetSprPosX(), this.animPositionY, this.get_targetSprPosX(), this.bodyHitPositionY, 9109564);
                if (inf.chargeAnim != null && inf.chargeAnimSpd != null) {
                    var loop2: AnimManager;
                    loop2 = this.spr.get_anim().play(inf.execAnim, null, null).loop(null);
                    if (!loop2.destroyed && loop2.stack.length > 0) {
                        loop2.stack[loop2.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
                    }
                }
            }
        };
        atk.dynOnChargeComplete = function(): Void {
            this.spr.get_anim().stopWithStateAnims();
            this.hasCCTarget = false;
            atk.playReleaseSfx(null, null);
            this._level.viewport.shakeS(0.5, 0.3, 0.3);
            var tw2: Tweenie = this.tw;
            var _tween: Tween = tw2.create_(function(): Dynamic { return this.animPositionY; }, function(this_: Dynamic): Void { this.animPositionY = cast(this_, Float); }, null, (this.cy + this.yr) * 24.0 - this.hei * 0.5, TType.TElasticBoth, 300.0);
            var tweenieY: Tween = _tween;
            _tween.onEnd = function(): Void { this.bodyAnimatedY = false; };
        };
        atk.dynOnExecute = function(this_: Float): Void {
            if (inf.chargeAnim != null && inf.chargeAnimSpd != null) {
                var play2: AnimManager = this.spr.get_anim().play(inf.execAnim, null, null);
                if (!play2.destroyed && play2.stack.length > 0) {
                    play2.stack[play2.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
                }
            }
            this.lockAiS(inf.lockAiAfter);
            var o: tool.Team.TeamIterator;
            if (this._team == null) {
                o = null;
            } else {
                var var66: tool.Team = this._team;
                o = var66.opponentsIterator.reset(var66);
            }
            while (o.hasNext()) {
                var o1: Entity = o.next();
                var areaVertUp2: tool.Area = this.areaVertUp;
                var var74: Bool;
                if (o1.life > 0 && !o1.destroyed) {
                    if (o1.useRectHitbox) {
                        if (areaVertUp2.isCircle) {
                            var var27: Float;
                            if (areaVertUp2.relativeTo == null) {
                                var27 = areaVertUp2.x;
                            } else {
                                var relativeTo2: Entity = areaVertUp2.relativeTo;
                                var27 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                            }
                            var var32: Bool;
                            if (var27 >= (o1.cx + o1.xr) * 24.0 - o1.radius - areaVertUp2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var var104: Float;
                                if (areaVertUp2.relativeTo == null) {
                                    var104 = areaVertUp2.x;
                                } else {
                                    var relativeTo3: Entity = areaVertUp2.relativeTo;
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
                                        var relativeTo4: Entity = areaVertUp2.relativeTo;
                                        var135 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - areaVertUp2.relativeTo.hei * 0.5 + areaVertUp2.y;
                                    } else {
                                        var relativeTo5: Entity = areaVertUp2.relativeTo;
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
                                        var relativeTo6: Entity = areaVertUp2.relativeTo;
                                        var195 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - areaVertUp2.relativeTo.hei * 0.5 + areaVertUp2.y;
                                    } else {
                                        var relativeTo7: Entity = areaVertUp2.relativeTo;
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
                                var relativeTo8: Entity = areaVertUp2.relativeTo;
                                var257 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                            }
                            var var308: Bool;
                            if (var257 >= (o1.cx + o1.xr) * 24.0 - o1.radius - areaVertUp2.widPx * 0.5) {
                                var var283: Float;
                                if (areaVertUp2.relativeTo == null) {
                                    var283 = areaVertUp2.x;
                                } else {
                                    var relativeTo9: Entity = areaVertUp2.relativeTo;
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
                                        var relativeTo10: Entity = areaVertUp2.relativeTo;
                                        var310 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - areaVertUp2.relativeTo.hei * 0.5 + areaVertUp2.y;
                                    } else {
                                        var relativeTo11: Entity = areaVertUp2.relativeTo;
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
                                        var relativeTo12: Entity = areaVertUp2.relativeTo;
                                        var365 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - areaVertUp2.relativeTo.hei * 0.5 + areaVertUp2.y;
                                    } else {
                                        var relativeTo13: Entity = areaVertUp2.relativeTo;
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
                                var relativeTo14: Entity = areaVertUp2.relativeTo;
                                var423 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                            }
                            var var439: Float;
                            if (areaVertUp2.relativeTo == null) {
                                var439 = areaVertUp2.y;
                            } else {
                                if (areaVertUp2.relativeTo.affects[0].length > 0) {
                                    var relativeTo15: Entity = areaVertUp2.relativeTo;
                                    var439 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - areaVertUp2.relativeTo.hei * 0.5 + areaVertUp2.y;
                                } else {
                                    var relativeTo16: Entity = areaVertUp2.relativeTo;
                                    var439 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + areaVertUp2.y;
                                }
                            }
                            var var481: Float = (o1.cx + o1.xr) * 24.0;
                            var var491: Float = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5;
                            var74 = (var423 - var481) * (var423 - var481) + (var439 - var491) * (var439 - var491) <= (areaVertUp2.widPx / 24.0 * 24.0 * 0.5 + o1.radius) * (areaVertUp2.widPx / 24.0 * 24.0 * 0.5 + o1.radius);
                        } else {
                            var var519: Float;
                            if (areaVertUp2.relativeTo == null) {
                                var519 = areaVertUp2.x;
                            } else {
                                var relativeTo17: Entity = areaVertUp2.relativeTo;
                                var519 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                            }
                            var var577: Bool;
                            if ((o1.cx + o1.xr) * 24.0 >= var519 - areaVertUp2.widPx * 0.5 - o1.radius * 0.75) {
                                var var549: Float;
                                if (areaVertUp2.relativeTo == null) {
                                    var549 = areaVertUp2.x;
                                } else {
                                    var relativeTo18: Entity = areaVertUp2.relativeTo;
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
                                        var relativeTo19: Entity = areaVertUp2.relativeTo;
                                        var580 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - areaVertUp2.relativeTo.hei * 0.5 + areaVertUp2.y;
                                    } else {
                                        var relativeTo20: Entity = areaVertUp2.relativeTo;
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
                                        var relativeTo21: Entity = areaVertUp2.relativeTo;
                                        var638 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - areaVertUp2.relativeTo.hei * 0.5 + areaVertUp2.y;
                                    } else {
                                        var relativeTo22: Entity = areaVertUp2.relativeTo;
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
                    var ad: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
                    ad.addTag(7);
                    tool.atk.AttackUtils.hit(ad, o1);
                    if (ad.isSuccess()) {
                        var propsBump: Float = cast(inf.props.bump, Float);
                        o1.bump(0.0, propsBump, null);
                    }
                }
            }
            var oneWayToDestroyCandidatesLength: Int = this.oneWayToDestroyCandidates.length;
            if (oneWayToDestroyCandidatesLength != 0) {
                this._level.lAudio.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/enm_staphy_break_wall.wav", hxd.res.Sound); }) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
                for (e in this.oneWayToDestroyCandidates) {
                    e.kill();
                }
                var oneWayToDestroyCandidates2: Array<en.inter.BreakableOneWay> = this.oneWayToDestroyCandidates;
                oneWayToDestroyCandidates2.splice(0, oneWayToDestroyCandidates2.length);
            }
        };
        atk.dynOnAttackAnim = function(): Void {
            if (inf.fxId != null) {
                var p: HParticle = this._level.fx.playEnmAnimTop(inf.fxId, (this.cx + this.xr) * 24.0, this.animPositionY, this.dir, 1.0, atk.getCastSpeed(), null);
                this._level.fx.attachToEntity(p, this, null, null);
            }
        };
        var inf = super.getOldSkillInfos("ccBot");
        if (this.areaVertBot == null) {
            this.areaVertBot = new tool.Area(inf.radius * 24.0, cast(inf.props.height, Float) * 24.0);
            this.areaVertBot.setRelativePos(this, 0.0, this.areaVertBot.heiPx * 0.5);
        }
        var atk2: OldSkill = super.createOldSkill("ccBot", null);
        var announced1: Bool = false;
        atk2.setTimers(inf.charge, inf.coolDown, null);
        atk2.hitFrame = inf.hitFrame * 2;
        atk2.useSoundsFromMob(inf);
        atk2.dynOnChargeStart = function(): Void {
            if (inf.chargeAnim != null && inf.chargeAnimSpd != null) {
                var loop2: AnimManager = this.spr.get_anim().play(inf.chargeAnim, null, null).loop(null);
                if (!loop2.destroyed && loop2.stack.length > 0) {
                    loop2.stack[loop2.stack.length - 1].speed = cast(inf.chargeAnimSpd, Float);
                }
            }
            atk2.playChargeSfx(null, null);
            announced1= false;
            var oneWayToDestroyCandidates2: Array<en.inter.BreakableOneWay> = this.oneWayToDestroyCandidates;
            oneWayToDestroyCandidates2.splice(0, oneWayToDestroyCandidates2.length);
            for (entity in this._level.listCurrentQuadElements) {
                var areaVertBot2: tool.Area;
                areaVertBot2 = this.areaVertBot;
                var var87: Bool;
                if(entity.life<=0 || entity.destroyed){var87=false;} else {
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
                }
                if (var87 && Std.is(entity, en.inter.BreakableOneWay)) {
                    this.oneWayToDestroyCandidates.push((cast entity : en.inter.BreakableOneWay));
                }
            }
            this.bodyChargePositionY = (this.cy + this.yr) * 24.0 - this.hei * 0.5 - 24.0;
            var cd: Float = inf.charge * cast(inf.props.delay, Float);
            this.animPositionY = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            var tw2: Tweenie = this.tw;
            var _tween: Tween = tw2.create_(function(): Dynamic { return this.animPositionY; }, function(inf: Dynamic): Void { this.animPositionY = cast(inf, Float); }, null, this.bodyChargePositionY, TType.TBurnOut, cd * 1000.0);
            this.bodyAnimatedY = true;
            this.hasCCTarget = false;
        };
        atk2.dynOnCharging = function(__lam0: Float): Void {
            var var6: Bool = announced1;
            if (!var6) {
                var chargeF2: Float = atk2.chargeF;
                var var46: Float = (chargeF2 > 0.0 ? atk2.framesToSec(atk2.chargeF) : 0.0);
                if (var46 <= 0.32) {
                    announced1= true;
                    this._level.fx.attackAnnounceFree(this.get_targetSprPosX(), this.get_targetSprPosY() - 10.0, null);
                }
            }
            var propsStayDuration: Float = cast(inf.props.stayDuration, Float);
            if (propsStayDuration < __lam0 && !this.hasCCTarget) {
                var var21: LevelMap = (this._level == null ? null : this._level.map);
                var groundY: Int = var21.getGroundY(this.cx, this.cy);
                var targetSprPosY: Float = this.get_targetSprPosY();
                var var75: en.mob.BoilerRoom = this;
                var var80: Float = cast(inf.props.height, Float) * 24.0;
                var75.bodyHitPositionY = Math.min(groundY * 24, targetSprPosY + var80);
                var cd: Float = inf.charge - inf.charge * cast(inf.props.stayDuration, Float);
                var tw2: Tweenie = this.tw;
                var _tween: Tween = tw2.create_(function(): Dynamic { return this.animPositionY; }, function(__lam0: Dynamic): Void { this.animPositionY = cast(__lam0, Float); }, null, this.bodyHitPositionY, TType.TElasticBoth, cd * 1000.0);
                this.hasCCTarget = true;
                this._level.fx.boilerRoomAttackTail(this.get_targetSprPosX(), this.animPositionY, this.get_targetSprPosX(), this.bodyHitPositionY, 9109564);
                if (inf.chargeAnim != null && inf.chargeAnimSpd != null) {
                    var loop2: AnimManager;
                    loop2 = this.spr.get_anim().play(inf.execAnim, null, null).loop(null);
                    if (!loop2.destroyed && loop2.stack.length > 0) {
                        loop2.stack[loop2.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
                    }
                }
            }
        };
        atk2.dynOnChargeComplete = function(): Void {
            this.spr.get_anim().stopWithStateAnims();
            this.hasCCTarget = false;
            atk2.playReleaseSfx(null, null);
            this._level.viewport.shakeS(0.5, 0.3, 0.3);
            var tw2: Tweenie = this.tw;
            var _tween: Tween = tw2.create_(function(): Dynamic { return this.animPositionY; }, function(atk: Dynamic): Void { this.animPositionY = cast(atk, Float); }, null, (this.cy + this.yr) * 24.0 - this.hei * 0.5, TType.TElasticBoth, 300.0);
            var tweenieY: Tween = _tween;
            _tween.onEnd = function(): Void { this.bodyAnimatedY = false; };
        };
        atk2.dynOnExecute = function(rtLiftedArg0: Float): Void {
            if (inf.chargeAnim != null && inf.chargeAnimSpd != null) {
                var play2: AnimManager = this.spr.get_anim().play(inf.execAnim, null, null);
                if (!play2.destroyed && play2.stack.length > 0) {
                    play2.stack[play2.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
                }
            }
            this.lockAiS(inf.lockAiAfter);
            var oneWayToDestroyCandidatesLength: Int = this.oneWayToDestroyCandidates.length;
            if (oneWayToDestroyCandidatesLength != 0) {
                this._level.lAudio.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/enm_staphy_break_wall.wav", hxd.res.Sound); }) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
                for (e in this.oneWayToDestroyCandidates) {
                    e.kill();
                }
                var oneWayToDestroyCandidates2: Array<en.inter.BreakableOneWay> = this.oneWayToDestroyCandidates;
                oneWayToDestroyCandidates2.splice(0, oneWayToDestroyCandidates2.length);
            }
            this.setAffectS(63, cast(inf.props.duration, Float));
            this.inCeiling = false;
        };
        atk2.dynOnAttackAnim = () -> {
            if (inf.fxId != null) {
                var p: HParticle = this._level.fx.playEnmAnimTop(inf.fxId, (this.cx + this.xr) * 24.0, this.animPositionY, this.dir, 1.0, atk2.getCastSpeed(), null);
                this._level.fx.attachToEntity(p, this, null, null);
            }
            return;
        };
        var inf1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("ccBody");
        var announced2: Bool = false;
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
        atk1.dynOnChargeStart = function(): Void {
            if (inf1.chargeAnim != null && inf1.chargeAnimSpd != null) {
                var loop2: AnimManager = this.spr.get_anim().play(inf1.chargeAnim, null, null).loop(null);
                if (!loop2.destroyed && loop2.stack.length > 0) {
                    loop2.stack[loop2.stack.length - 1].speed = cast(inf1.chargeAnimSpd, Float);
                }
            }
            atk1.playChargeSfx(null, null);
            announced2= false;
            var oneWayToDestroyCandidates2: Array<en.inter.BreakableOneWay> = this.oneWayToDestroyCandidates;
            oneWayToDestroyCandidates2.splice(0, oneWayToDestroyCandidates2.length);
            for (entity in this._level.listCurrentQuadElements) {
                if (atk1.getTouchingAreaFor(entity) != null && Std.is(entity, en.inter.BreakableOneWay)) {
                    this.oneWayToDestroyCandidates.push((cast entity : en.inter.BreakableOneWay));
                }
            }
            var cd: Float = inf1.charge * cast(inf1.props.delay, Float);
            this.bodyChargePositionX = (this.cx + this.xr) * 24.0 - this.dir * 48;
            this.animPositionX = (this.cx + this.xr) * 24.0;
            var tw2: Tweenie = this.tw;
            var _tween: Tween = tw2.create_(function(): Dynamic { return this.animPositionX; }, function(inf: Dynamic): Void { this.animPositionX = cast(inf, Float); }, null, this.bodyChargePositionX, TType.TBurnOut, cd * 1000.0);
            this.bodyAnimatedX = true;
            this.bodyChargePositionY = (this.cy + this.yr) * 24.0 - this.hei * 0.5 - 24.0;
            this.animPositionY = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            var tw3: Tweenie = this.tw;
            _tween = tw3.create_(function(): Dynamic { return this.animPositionY; }, function(inf: Dynamic): Void { this.animPositionY = cast(inf, Float); }, null, this.bodyChargePositionY, TType.TBurnOut, cd * 1000.0);
            this.bodyAnimatedY = true;
            this.hasCCTarget = false;
        };
        atk1.dynOnCharging = function(inf: Float): Void {
            var var6: Bool = announced2;
            if (!var6) {
                var chargeF2: Float = atk1.chargeF;
                var var45: Float = (chargeF2 > 0.0 ? atk1.framesToSec(atk1.chargeF) : 0.0);
                if (var45 <= 0.32) {
                    announced2= true;
                    this._level.fx.attackAnnounceFree(this.get_targetSprPosX(), this.get_targetSprPosY() - 10.0, null);
                }
            }
            var propsStayDuration: Float = cast(inf1.props.stayDuration, Float);
            if (inf < propsStayDuration) {
                var charge2: Float = inf1.charge;
                var propsDelay: Float = cast(inf1.props.delay, Float);
                if (charge2 * propsDelay < inf) {
                    this.animPositionX = this.get_targetSprPosX();
                    this.animPositionY = this.get_targetSprPosY();
                }
            }
            var propsStayDuration2: Float = cast(inf1.props.stayDuration, Float);
            if (propsStayDuration2 < inf && !this.hasCCTarget) {
                this.animPositionX = this.get_targetSprPosX();
                this.animPositionY = this.get_targetSprPosY();
                var cd: Float = inf1.charge - inf1.charge * cast(inf1.props.stayDuration, Float);
                this.bodyHitPositionX = (this.cx + this.xr) * 24.0 + this.dir * (inf1.radius * 0.75) * 24.0;
                var tw2: Tweenie = this.tw;
                var _tween: Tween = tw2.create_(function(): Dynamic { return this.animPositionX; }, function(inf: Dynamic): Void { this.animPositionX = cast(inf, Float); }, null, this.bodyHitPositionX, TType.TElasticBoth, cd * 1000.0);
                var tweenie: Tween = _tween;
                this.hasCCTarget = true;
                this.bodyHitPositionY = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                var tw3: Tweenie = this.tw;
                _tween = tw3.create_(function(): Dynamic { return this.animPositionY; }, function(inf: Dynamic): Void { this.animPositionY = cast(inf, Float); }, null, this.bodyHitPositionY, TType.TElasticBoth, cd * 1000.0);
                this.hasCCTarget = true;
                this._level.fx.boilerRoomAttackTail(this.animPositionX, this.animPositionY, this.bodyHitPositionX, this.bodyHitPositionY, 9109564);
                if (inf1.chargeAnim != null && inf1.chargeAnimSpd != null) {
                    var loop2: AnimManager = this.spr.get_anim().play(inf1.execAnim, null, null).loop(null);
                    if (!loop2.destroyed && loop2.stack.length > 0) {
                        loop2.stack[loop2.stack.length - 1].speed = cast(inf1.execAnimSpd, Float);
                    }
                }
            }
        };
        atk1.dynOnChargeComplete = function(): Void {
            this.spr.get_anim().stopWithStateAnims();
            this.hasCCTarget = false;
            atk1.playReleaseSfx(null, null);
            this._level.viewport.shakeS(0.5, 0.3, 0.3);
            var currentCX: Int = Std.int(this.get_targetSprPosX() * 0.041666666666666664);
            var currentCY: Int = Std.int(this.get_targetSprPosY() * 0.041666666666666664);
            var map2: LevelMap = this._level.map;
            var var26: Bool;
            if (!(map2.hasColl(currentCX, currentCY))) {
                var map3: LevelMap = this._level.map;
                var26 = map3.hasColl(currentCX, currentCY + 1);
            } else {
                var26 = true;
            }
            if (var26) {
                this._level.fx.wood(this.get_targetSprPosX(), this.get_targetSprPosY(), 100, null);
            }
            var tw2: Tweenie = this.tw;
            var _tween: Tween = tw2.create_(function(): Dynamic { return this.animPositionX; }, function(atk: Dynamic): Void { this.animPositionX = cast(atk, Float); }, null, (this.cx + this.xr) * 24.0, TType.TElasticBoth, 300.0);
            var tweenieX: Tween = _tween;
            _tween.onEnd = function(): Void { this.bodyAnimatedX = false; };
            var tw3: Tweenie = this.tw;
            _tween = tw3.create_(function(): Dynamic { return this.animPositionY; }, function(atk: Dynamic): Void { this.animPositionY = cast(atk, Float); }, null, (this.cy + this.yr) * 24.0 - this.hei * 0.5, TType.TElasticBoth, 300.0);
            var tweenieY: Tween = _tween;
            _tween.onEnd = function(): Void { this.bodyAnimatedY = false; };
        };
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
                var oneWayToDestroyCandidates2: Array<en.inter.BreakableOneWay> = this.oneWayToDestroyCandidates;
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
        var var1: LevelMap = (this._level == null ? null : this._level.map);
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
                var var5: LevelMap = (this._level == null ? null : this._level.map);
                var3 = var5.getRoomAt(this.cx, this.cy);
            }
            if (var3 != null) {
                var var36: Room;
                if (e._level == null) {
                    var36 = null;
                } else {
                    var var38: LevelMap = (e._level == null ? null : e._level.map);
                    var36 = var38.getRoomAt(e.cx, e.cy);
                }
                if (var36 != null) {
                    var var44: Int;
                    if (this._level == null) {
                        var44 = -1;
                    } else {
                        var var46: LevelMap = (this._level == null ? null : this._level.map);
                        var cx2: Int;
                        cx2 = this.cx;
                        var cy2: Int;
                        cy2 = this.cy;
                        var var54: Int = (cx2 >= 0 && cx2 < var46.wid && cy2 >= 0 && cy2 < var46.hei ? var46.cellToRoom[cx2 + cy2 * var46.wid] : -1);
                        var44 = var54;
                    }
                    var var59: Int;
                    if (e._level == null) {
                        var59 = -1;
                    } else {
                        var var61: LevelMap = (e._level == null ? null : e._level.map);
                        var eCx: Int;
                        eCx = e.cx;
                        var eCy: Int;
                        eCy = e.cy;
                        var var73: Int = (eCx >= 0 && eCx < var61.wid && eCy >= 0 && eCy < var61.hei ? var61.cellToRoom[eCx + eCy * var61.wid] : -1);
                        var59 = var73;
                    }
                    var90 = var44 == var59 || (this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)).isConnected((e._level == null ? null : (e._level == null ? null : e._level.map).getRoomAt(e.cx, e.cy)));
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
                    var roundtripScale:Float = 0.020833333333333332;
                    var var98: Float;
                    var98 = this.cx + this.xr - (e.cx + e.xr);
                    var var111: Float;
                    var111 = this.cy + this.yr - roundtripScale * this.hei - (e.cy + e.yr - roundtripScale * e.hei);
                    var91 = var98 * var98 + var111 * var111;
                }
                var17 = Math.sqrt(var91);
            }

        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        return var17 <= (cast 15) * cast(this._infos.props.range, Float);
        } else {
            return false;
        }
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
            var var102: Int = (var93 != 0 && var96 != 0 ? Std.int(10.0 * Math.sqrt(var93 * var93 + var96 * var96)) : 10 * (var93 + var96));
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
                        var var32: LevelMap = (this._level == null ? null : this._level.map);
                        var30 = var32.getRoomAt(this.cx, this.cy);
                    }
                    var var33: Room;
                    if (o1._level == null) {
                        var33 = null;
                    } else {
                        var var132: LevelMap = (o1._level == null ? null : o1._level.map);
                        var33 = var132.getRoomAt(o1.cx, o1.cy);
                    }
                    if (var30 != var33) {
                        continue;
                    }
                }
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
                        var var809: Bool;
                        var tr0_var9: level.LevelMap;
                        var tr0_var129: level.LevelMap;
                        var tr0_var16: level.LevelMap;
                        var tr0_var215: level.LevelMap;
                        var tr0_var41: level.LevelTypes.SpotFlags;
                        var tr0_var231: level.LevelMap;
                        var tr0_var35: level.LevelMap;
                        var tr0_var322: level.LevelMap;
                        var tr0_var332: level.LevelTypes.SpotFlags;
                        var tr0_var354: Int;
                        var tr0_var364: level.LevelMap;
                        var tr0_var397: level.LevelMap;
                        var tr0_var451: level.LevelMap;
                        var tr0_var461: level.LevelTypes.SpotFlags;
                        var tr0_var480: level.LevelMap;
                        var tr0_var516: level.LevelMap;
                        var tr0_var573: level.LevelMap;
                        var tr0_var584: level.LevelTypes.SpotFlags;
                        var tr0_var615: Int;
                        var tr0_rtFlag0:Bool = false;
                        var tr0_rtLimit0:Null<Int> = null;
                        var tr0_rtOwner0:Entity = this;
                        var tr0_var13: Bool;
                        if (Std.is(o1, en.inter.Door) || Std.is(o1, en.active.EtheralDoorSocle)) {
                            if (this._level == null) {
                                tr0_var9 = null;
                            } else {
                                tr0_var9 = this._level.map;
                            }
                            var tr0_eCx: Int = o1.cx;
                            var tr0_eCy: Int = o1.cy;
                            tr0_var13 = tr0_var9.hasColl(tr0_eCx, tr0_eCy);
                        } else {
                            tr0_var13 = false;
                        }
                        if (tr0_var13) {
                            var809 = this.sightCheckCase(o1.cx - 1, o1.cy, (null : Null<Int>)) || this.sightCheckCase(o1.cx + 1, o1.cy, (null : Null<Int>));
                        } else {
                            var tr0_var95: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                            var tr0_var106: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                            var tr0_var115: Int = Std.int((o1.cx + o1.xr) * 24.0 / 24.0);
                            var tr0_var126: Int = Std.int(((o1.cy + o1.yr) * 24.0 - o1.hei * 0.5) / 24.0);
                            if (tr0_rtLimit0 != null) {
                                var tr0_var127: Int = tr0_var95;
                                var tr0_var29: Int = tr0_var106;
                                var tr0_var30: Int = tr0_var115;
                                var tr0_var31: Int = tr0_var126;
                                if ((this : Entity)._level == null) {
                                    tr0_var129 = null;
                                } else {
                                    tr0_var129 = (this : Entity)._level.map;
                                }
                                var tr0_var37: Bool;
                                if (!(tr0_var95 >= 0 && tr0_var95 < tr0_var129.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var129.hei) || tr0_var129.hasColl(tr0_var95, tr0_var106) && tr0_var129.collisions[tr0_var95 + tr0_var106 * tr0_var129.wid] & 4 == 0) {
                                    if (tr0_rtFlag0) {
                                        if ((this : Entity)._level == null) {
                                            tr0_var16 = null;
                                        } else {
                                            tr0_var16 = (this : Entity)._level.map;
                                        }
                                        if (tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var16.hei) {
                                            if (tr0_var16.collisions[tr0_var95 + tr0_var106 * tr0_var16.wid] & 8 != 0) {
                                                if (tr0_var16.hasColl(tr0_var95, tr0_var106 + 1)) {
                                                    var tr0_rtIndex = tr0_var106 - 1;
                                                    tr0_var37 = tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var16.hei && tr0_var16.collisions[tr0_var95 + (tr0_rtIndex) * tr0_var16.wid] & 512 != 0;
                                                } else {
                                                    tr0_var37 = true;
                                                }
                                            } else {
                                                tr0_var37 = false;
                                            }
                                        } else {
                                            tr0_var37 = false;
                                        }
                                    } else {
                                        tr0_var37 = false;
                                    }
                                } else {
                                    tr0_var37 = true;
                                }
                                var tr0_var40: Bool;
                                if (!tr0_var37) {
                                    if ((this : Entity)._level == null) {
                                        tr0_var215 = null;
                                    } else {
                                        tr0_var215 = (this : Entity)._level.map;
                                    }
                                    var tr0_var217: Int = cast(tr0_rtLimit0, Int);
                                    var tr0_var220: Int = tr0_var95 + tr0_var106 * tr0_var215.wid;
                                    if (tr0_var220 >= tr0_var215.fastSpots.length) {
                                        tr0_var40 = false;
                                    } else {
                                        tr0_var41 = tr0_var215.fastSpots[tr0_var220];
                                        if (tr0_var41 != null && (tr0_var217 > 31 ? tr0_var41.high : tr0_var41.low) & 1 << tr0_var217 != 0) { tr0_var40 = true; } else { tr0_var40 = false; }
                                    }
                                } else {
                                    tr0_var40 = true;
                                }
                                var tr0_var341: Bool;
                                if (tr0_var40) {
                                    if ((this : Entity)._level == null) {
                                        tr0_var231 = null;
                                    } else {
                                        tr0_var231 = (this : Entity)._level.map;
                                    }
                                    var tr0_var44: Bool;
                                    if (!(tr0_var115 >= 0 && tr0_var115 < tr0_var231.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var231.hei) || tr0_var231.hasColl(tr0_var115, tr0_var126) && tr0_var231.collisions[tr0_var115 + tr0_var126 * tr0_var231.wid] & 4 == 0) {
                                        if (tr0_rtFlag0) {
                                            if ((this : Entity)._level == null) {
                                                tr0_var35 = null;
                                            } else {
                                                tr0_var35 = (this : Entity)._level.map;
                                            }
                                            if (tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var35.hei) {
                                                if (tr0_var35.collisions[tr0_var115 + tr0_var126 * tr0_var35.wid] & 8 != 0) {
                                                    if (tr0_var35.hasColl(tr0_var115, tr0_var126 + 1)) {
                                                        var tr0_rtIndex = tr0_var126 - 1;
                                                        tr0_var44 = tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var35.hei && tr0_var35.collisions[tr0_var115 + (tr0_rtIndex) * tr0_var35.wid] & 512 != 0;
                                                    } else {
                                                        tr0_var44 = true;
                                                    }
                                                } else {
                                                    tr0_var44 = false;
                                                }
                                            } else {
                                                tr0_var44 = false;
                                            }
                                        } else {
                                            tr0_var44 = false;
                                        }
                                    } else {
                                        tr0_var44 = true;
                                    }
                                    var tr0_var45: Bool;
                                    if (!tr0_var44) {
                                        if ((this : Entity)._level == null) {
                                            tr0_var322 = null;
                                        } else {
                                            tr0_var322 = (this : Entity)._level.map;
                                        }
                                        var tr0_var324: Int = cast(tr0_rtLimit0, Int);
                                        var tr0_var327: Int = tr0_var115 + tr0_var126 * tr0_var322.wid;
                                        if (tr0_var327 >= tr0_var322.fastSpots.length) {
                                            tr0_var45 = false;
                                        } else {
                                            tr0_var332 = tr0_var322.fastSpots[tr0_var327];
                                            if (tr0_var332 != null && (tr0_var324 > 31 ? tr0_var332.high : tr0_var332.low) & 1 << tr0_var324 != 0) { tr0_var45 = true; } else { tr0_var45 = false; }
                                        }
                                    } else {
                                        tr0_var45 = true;
                                    }
                                    tr0_var341 = !tr0_var45;
                                } else {
                                    tr0_var341 = true;
                                }
                                if (tr0_var341) {
                                    var809 = false;
                                } else {
                                    var tr0_var344: Int = tr0_var126 - tr0_var106;
                                    var tr0_var345: Int = tr0_var115 - tr0_var95;
                                    var tr0_var347: Int = (tr0_var344 < 0 ? -tr0_var344 : tr0_var344);
                                    var tr0_var349: Int = (tr0_var345 < 0 ? -tr0_var345 : tr0_var345);
                                    var tr0_var350: Bool = tr0_var347 > tr0_var349;
                                    if (tr0_var350) {
                                        tr0_var127 = tr0_var106;
                                        tr0_var29 = tr0_var95;
                                        tr0_var30 = tr0_var126;
                                        tr0_var31 = tr0_var115;
                                    }
                                    if (tr0_var30 < tr0_var127) {
                                        var tr0_var351: Int = tr0_var127;
                                        tr0_var127 = tr0_var30;
                                        tr0_var30 = tr0_var351;
                                        var tr0_var352: Int = tr0_var29;
                                        tr0_var29 = tr0_var31;
                                        tr0_var31 = tr0_var352;
                                    }
                                    var tr0_var353: Int = tr0_var30 - tr0_var127;
                                    var tr0_var354: Int = tr0_var31 - tr0_var29;
                                    var tr0_var356T: Int = (tr0_var354 < 0 ? -tr0_var354 : tr0_var354);
                                    var tr0_var356: Int = Math.floor(tr0_var356T);
                                    var tr0_var360: Int = Math.floor(tr0_var353 / 2.0);
                                    var tr0_var49: Int = tr0_var29;
                                    var tr0_var50: Int = (tr0_var29 < tr0_var31 ? 1 : -1);
                                    var tr0_var361: Bool = true;
                                    if (tr0_var350) {
                                        for (tr0_var362 in tr0_var127...(tr0_var30 + 1)) {
                                            if (tr0_rtOwner0._level == null) {
                                                tr0_var364 = null;
                                            } else {
                                                tr0_var364 = tr0_rtOwner0._level.map;
                                            }
                                            var tr0_var58: Bool;
                                            if (!(tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei) || (tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei ? tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 1 != 0 : true) && tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 4 == 0) {
                                                if (tr0_rtFlag0) {
                                                    if (tr0_rtOwner0._level == null) {
                                                        tr0_var397 = null;
                                                    } else {
                                                        tr0_var397 = tr0_rtOwner0._level.map;
                                                    }
                                                    if (tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var397.hei) {
                                                        if (tr0_var397.collisions[tr0_var49 + tr0_var362 * tr0_var397.wid] & 8 != 0) {
                                                            if (tr0_var397.hasColl(tr0_var49, tr0_var362 + 1)) {
                                                                var tr0_rtIndex = tr0_var362 - 1;
                                                                tr0_var58 = tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var397.hei && tr0_var397.collisions[tr0_var49 + (tr0_rtIndex) * tr0_var397.wid] & 512 != 0;
                                                            } else {
                                                                tr0_var58 = true;
                                                            }
                                                        } else {
                                                            tr0_var58 = false;
                                                        }
                                                    } else {
                                                        tr0_var58 = false;
                                                    }
                                                } else {
                                                    tr0_var58 = false;
                                                }
                                            } else {
                                                tr0_var58 = true;
                                            }
                                            var tr0_var60: Bool;
                                            if (!tr0_var58) {
                                                if (tr0_rtOwner0._level == null) {
                                                    tr0_var451 = null;
                                                } else {
                                                    tr0_var451 = tr0_rtOwner0._level.map;
                                                }
                                                var tr0_var453: Int = cast(tr0_rtLimit0, Int);
                                                var tr0_var456: Int = tr0_var49 + tr0_var362 * tr0_var451.wid;
                                                if (tr0_var456 >= tr0_var451.fastSpots.length) {
                                                    tr0_var60 = false;
                                                } else {
                                                    tr0_var461 = tr0_var451.fastSpots[tr0_var456];
                                                    if (tr0_var461 != null && (tr0_var453 > 31 ? tr0_var461.high : tr0_var461.low) & 1 << tr0_var453 != 0) { tr0_var60 = true; } else { tr0_var60 = false; }
                                                }
                                            } else {
                                                tr0_var60 = true;
                                            }
                                            if (!tr0_var60) {
                                                tr0_var361 = false;
                                                break;
                                            }
                                            var tr0_var471: Int = tr0_var360 - tr0_var356;
                                            tr0_var360 = tr0_var471;
                                            if (tr0_var471 < 0) {
                                                tr0_var49 += tr0_var50;
                                                tr0_var360 += tr0_var353;
                                            }
                                        }
                                    } else {
                                        for (tr0_var478 in tr0_var127...(tr0_var30 + 1)) {
                                            if (tr0_rtOwner0._level == null) {
                                                tr0_var480 = null;
                                            } else {
                                                tr0_var480 = tr0_rtOwner0._level.map;
                                            }
                                            var tr0_var571: Bool;
                                            if (!(tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei) || (tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei ? tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 1 != 0 : true) && tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 4 == 0) {
                                                if (tr0_rtFlag0) {
                                                    if (tr0_rtOwner0._level == null) {
                                                        tr0_var516 = null;
                                                    } else {
                                                        tr0_var516 = tr0_rtOwner0._level.map;
                                                    }
                                                    if (tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var516.hei) {
                                                        if (tr0_var516.collisions[tr0_var478 + tr0_var49 * tr0_var516.wid] & 8 != 0) {
                                                            if (tr0_var516.hasColl(tr0_var478, tr0_var49 + 1)) {
                                                                var tr0_rtIndex = tr0_var49 - 1;
                                                                tr0_var571 = tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var516.hei && tr0_var516.collisions[tr0_var478 + (tr0_rtIndex) * tr0_var516.wid] & 512 != 0;
                                                            } else {
                                                                tr0_var571 = true;
                                                            }
                                                        } else {
                                                            tr0_var571 = false;
                                                        }
                                                    } else {
                                                        tr0_var571 = false;
                                                    }
                                                } else {
                                                    tr0_var571 = false;
                                                }
                                            } else {
                                                tr0_var571 = true;
                                            }
                                            var tr0_var581: Bool;
                                            if (!tr0_var571) {
                                                if (tr0_rtOwner0._level == null) {
                                                    tr0_var573 = null;
                                                } else {
                                                    tr0_var573 = tr0_rtOwner0._level.map;
                                                }
                                                var tr0_var575: Int = cast(tr0_rtLimit0, Int);
                                                var tr0_var578: Int = tr0_var478 + tr0_var49 * tr0_var573.wid;
                                                if (tr0_var578 >= tr0_var573.fastSpots.length) {
                                                    tr0_var581 = false;
                                                } else {
                                                    tr0_var584 = tr0_var573.fastSpots[tr0_var578];
                                                    if (tr0_var584 != null && (tr0_var575 > 31 ? tr0_var584.high : tr0_var584.low) & 1 << tr0_var575 != 0) { tr0_var581 = true; } else { tr0_var581 = false; }
                                                }
                                            } else {
                                                tr0_var581 = true;
                                            }
                                            if (!tr0_var581) {
                                                tr0_var361 = false;
                                                break;
                                            }
                                            var tr0_var594: Int = tr0_var360 - tr0_var356;
                                            tr0_var360 = tr0_var594;
                                            if (tr0_var594 < 0) {
                                                tr0_var49 += tr0_var50;
                                                tr0_var360 += tr0_var353;
                                            }
                                        }
                                    }
                                    var809 = tr0_var361;
                                }
                            } else {
                                var tr0_var598: Int = tr0_var95;
                                var tr0_var599: Int = tr0_var106;
                                var tr0_var600: Int = tr0_var115;
                                var tr0_var601: Int = tr0_var126;
                                var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                                if (!(tr0_var61(tr0_var95, tr0_var106) && tr0_var61(tr0_var115, tr0_var126))) {
                                    var809 = false;
                                } else {
                                    var tr0_var605: Int = tr0_var126 - tr0_var106;
                                    var tr0_var606: Int = tr0_var115 - tr0_var95;
                                    var tr0_var608: Int = (tr0_var605 < 0 ? -tr0_var605 : tr0_var605);
                                    var tr0_var610: Int = (tr0_var606 < 0 ? -tr0_var606 : tr0_var606);
                                    var tr0_var611: Bool = tr0_var608 > tr0_var610;
                                    if (tr0_var611) {
                                        tr0_var598 = tr0_var106;
                                        tr0_var599 = tr0_var95;
                                        tr0_var600 = tr0_var126;
                                        tr0_var601 = tr0_var115;
                                    }
                                    if (tr0_var600 < tr0_var598) {
                                        var tr0_var612: Int = tr0_var598;
                                        tr0_var598 = tr0_var600;
                                        tr0_var600 = tr0_var612;
                                        var tr0_var613: Int = tr0_var599;
                                        tr0_var599 = tr0_var601;
                                        tr0_var601 = tr0_var613;
                                    }
                                    var tr0_var614: Int = tr0_var600 - tr0_var598;
                                    var tr0_var615: Int = tr0_var601 - tr0_var599;
                                    var tr0_var619T: Int = (tr0_var615 < 0 ? -tr0_var615 : tr0_var615);
                                    var tr0_var619: Int = Math.floor(tr0_var619T);
                                    var tr0_var623: Int = Math.floor(tr0_var614 / 2.0);
                                    var tr0_var624: Int = tr0_var599;
                                    var tr0_var625: Int = (tr0_var599 < tr0_var601 ? 1 : -1);
                                    var tr0_var626: Bool = true;
                                    if (tr0_var611) {
                                        for (tr0_var630 in tr0_var598...(tr0_var600 + 1)) {
                                            if (!tr0_var61(tr0_var624, tr0_var630)) {
                                                tr0_var626 = false;
                                                break;
                                            }
                                            var tr0_var633: Int = tr0_var623 - tr0_var619;
                                            tr0_var623 = tr0_var633;
                                            if (tr0_var633 < 0) {
                                                tr0_var624 += tr0_var625;
                                                tr0_var623 += tr0_var614;
                                            }
                                        }
                                    } else {
                                        for (tr0_var640 in tr0_var598...(tr0_var600 + 1)) {
                                            if (!tr0_var61(tr0_var640, tr0_var624)) {
                                                tr0_var626 = false;
                                                break;
                                            }
                                            var tr0_var643: Int = tr0_var623 - tr0_var619;
                                            tr0_var623 = tr0_var643;
                                            if (tr0_var643 < 0) {
                                                tr0_var624 += tr0_var625;
                                                tr0_var623 += tr0_var614;
                                            }
                                        }
                                    }
                                    var809 = tr0_var626;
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
                        var tr1_var9: level.LevelMap;
                        var tr1_var129: level.LevelMap;
                        var tr1_var16: level.LevelMap;
                        var tr1_var215: level.LevelMap;
                        var tr1_var41: level.LevelTypes.SpotFlags;
                        var tr1_var231: level.LevelMap;
                        var tr1_var35: level.LevelMap;
                        var tr1_var322: level.LevelMap;
                        var tr1_var332: level.LevelTypes.SpotFlags;
                        var tr1_var354: Int;
                        var tr1_var364: level.LevelMap;
                        var tr1_var397: level.LevelMap;
                        var tr1_var451: level.LevelMap;
                        var tr1_var461: level.LevelTypes.SpotFlags;
                        var tr1_var480: level.LevelMap;
                        var tr1_var516: level.LevelMap;
                        var tr1_var573: level.LevelMap;
                        var tr1_var584: level.LevelTypes.SpotFlags;
                        var tr1_var615: Int;

                        var tr1_rtLimit0:Null<Int> = null;
                        var tr1_rtOwner0:Entity = this;
                        var tr1_var13: Bool;
                        if (Std.is(o1, en.inter.Door) || Std.is(o1, en.active.EtheralDoorSocle)) {
                            if (this._level == null) {
                                tr1_var9 = null;
                            } else {
                                tr1_var9 = this._level.map;
                            }
                            var tr1_eCx: Int = o1.cx;
                            var tr1_eCy: Int = o1.cy;
                            tr1_var13 = tr1_var9.hasColl(tr1_eCx, tr1_eCy);
                        } else {
                            tr1_var13 = false;
                        }
                        if (tr1_var13) {
                            var1425 = this.sightCheckCase(o1.cx - 1, o1.cy, (null : Null<Int>)) || this.sightCheckCase(o1.cx + 1, o1.cy, (null : Null<Int>));
                        } else {
                            var tr1_var95: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                            var tr1_var106: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                            var tr1_var115: Int = Std.int((o1.cx + o1.xr) * 24.0 / 24.0);
                            var tr1_var126: Int = Std.int(((o1.cy + o1.yr) * 24.0 - o1.hei * 0.5) / 24.0);
                            if (tr1_rtLimit0 != null) {
                                var tr1_var127: Int = tr1_var95;
                                var tr1_var29: Int = tr1_var106;
                                var tr1_var30: Int = tr1_var115;
                                var tr1_var31: Int = tr1_var126;
                                if ((this : Entity)._level == null) {
                                    tr1_var129 = null;
                                } else {
                                    tr1_var129 = (this : Entity)._level.map;
                                }
                                var tr1_var37: Bool;
                                if (!(tr1_var95 >= 0 && tr1_var95 < tr1_var129.wid && tr1_var106 >= 0 && tr1_var106 < tr1_var129.hei) || tr1_var129.hasColl(tr1_var95, tr1_var106) && tr1_var129.collisions[tr1_var95 + tr1_var106 * tr1_var129.wid] & 4 == 0) {
                                    if (true) {
                                        if ((this : Entity)._level == null) {
                                            tr1_var16 = null;
                                        } else {
                                            tr1_var16 = (this : Entity)._level.map;
                                        }
                                        if (tr1_var95 >= 0 && tr1_var95 < tr1_var16.wid && tr1_var106 >= 0 && tr1_var106 < tr1_var16.hei) {
                                            if (tr1_var16.collisions[tr1_var95 + tr1_var106 * tr1_var16.wid] & 8 != 0) {
                                                if (tr1_var16.hasColl(tr1_var95, tr1_var106 + 1)) {
                                                    var tr1_rtIndex = tr1_var106 - 1;
                                                    tr1_var37 = tr1_var95 >= 0 && tr1_var95 < tr1_var16.wid && tr1_rtIndex >= 0 && tr1_rtIndex < tr1_var16.hei && tr1_var16.collisions[tr1_var95 + (tr1_rtIndex) * tr1_var16.wid] & 512 != 0;
                                                } else {
                                                    tr1_var37 = true;
                                                }
                                            } else {
                                                tr1_var37 = false;
                                            }
                                        } else {
                                            tr1_var37 = false;
                                        }
                                    } else {
                                        tr1_var37 = false;
                                    }
                                } else {
                                    tr1_var37 = true;
                                }
                                var tr1_var40: Bool;
                                if (!tr1_var37) {
                                    if ((this : Entity)._level == null) {
                                        tr1_var215 = null;
                                    } else {
                                        tr1_var215 = (this : Entity)._level.map;
                                    }
                                    var tr1_var217: Int = cast(tr1_rtLimit0, Int);
                                    var tr1_var220: Int = tr1_var95 + tr1_var106 * tr1_var215.wid;
                                    if (tr1_var220 >= tr1_var215.fastSpots.length) {
                                        tr1_var40 = false;
                                    } else {
                                        tr1_var41 = tr1_var215.fastSpots[tr1_var220];
                                        if (tr1_var41 != null && (tr1_var217 > 31 ? tr1_var41.high : tr1_var41.low) & 1 << tr1_var217 != 0) { tr1_var40 = true; } else { tr1_var40 = false; }
                                    }
                                } else {
                                    tr1_var40 = true;
                                }
                                var tr1_var341: Bool;
                                if (tr1_var40) {
                                    if ((this : Entity)._level == null) {
                                        tr1_var231 = null;
                                    } else {
                                        tr1_var231 = (this : Entity)._level.map;
                                    }
                                    var tr1_var44: Bool;
                                    if (!(tr1_var115 >= 0 && tr1_var115 < tr1_var231.wid && tr1_var126 >= 0 && tr1_var126 < tr1_var231.hei) || tr1_var231.hasColl(tr1_var115, tr1_var126) && tr1_var231.collisions[tr1_var115 + tr1_var126 * tr1_var231.wid] & 4 == 0) {
                                        if (true) {
                                            if ((this : Entity)._level == null) {
                                                tr1_var35 = null;
                                            } else {
                                                tr1_var35 = (this : Entity)._level.map;
                                            }
                                            if (tr1_var115 >= 0 && tr1_var115 < tr1_var35.wid && tr1_var126 >= 0 && tr1_var126 < tr1_var35.hei) {
                                                if (tr1_var35.collisions[tr1_var115 + tr1_var126 * tr1_var35.wid] & 8 != 0) {
                                                    if (tr1_var35.hasColl(tr1_var115, tr1_var126 + 1)) {
                                                        var tr1_rtIndex = tr1_var126 - 1;
                                                        tr1_var44 = tr1_var115 >= 0 && tr1_var115 < tr1_var35.wid && tr1_rtIndex >= 0 && tr1_rtIndex < tr1_var35.hei && tr1_var35.collisions[tr1_var115 + (tr1_rtIndex) * tr1_var35.wid] & 512 != 0;
                                                    } else {
                                                        tr1_var44 = true;
                                                    }
                                                } else {
                                                    tr1_var44 = false;
                                                }
                                            } else {
                                                tr1_var44 = false;
                                            }
                                        } else {
                                            tr1_var44 = false;
                                        }
                                    } else {
                                        tr1_var44 = true;
                                    }
                                    var tr1_var45: Bool;
                                    if (!tr1_var44) {
                                        if ((this : Entity)._level == null) {
                                            tr1_var322 = null;
                                        } else {
                                            tr1_var322 = (this : Entity)._level.map;
                                        }
                                        var tr1_var324: Int = cast(tr1_rtLimit0, Int);
                                        var tr1_var327: Int = tr1_var115 + tr1_var126 * tr1_var322.wid;
                                        if (tr1_var327 >= tr1_var322.fastSpots.length) {
                                            tr1_var45 = false;
                                        } else {
                                            tr1_var332 = tr1_var322.fastSpots[tr1_var327];
                                            if (tr1_var332 != null && (tr1_var324 > 31 ? tr1_var332.high : tr1_var332.low) & 1 << tr1_var324 != 0) { tr1_var45 = true; } else { tr1_var45 = false; }
                                        }
                                    } else {
                                        tr1_var45 = true;
                                    }
                                    tr1_var341 = !tr1_var45;
                                } else {
                                    tr1_var341 = true;
                                }
                                if (tr1_var341) {
                                    var1425 = false;
                                } else {
                                    var tr1_var344: Int = tr1_var126 - tr1_var106;
                                    var tr1_var345: Int = tr1_var115 - tr1_var95;
                                    var tr1_var347: Int = (tr1_var344 < 0 ? -tr1_var344 : tr1_var344);
                                    var tr1_var349: Int = (tr1_var345 < 0 ? -tr1_var345 : tr1_var345);
                                    var tr1_var350: Bool = tr1_var347 > tr1_var349;
                                    if (tr1_var350) {
                                        tr1_var127 = tr1_var106;
                                        tr1_var29 = tr1_var95;
                                        tr1_var30 = tr1_var126;
                                        tr1_var31 = tr1_var115;
                                    }
                                    if (tr1_var30 < tr1_var127) {
                                        var tr1_var351: Int = tr1_var127;
                                        tr1_var127 = tr1_var30;
                                        tr1_var30 = tr1_var351;
                                        var tr1_var352: Int = tr1_var29;
                                        tr1_var29 = tr1_var31;
                                        tr1_var31 = tr1_var352;
                                    }
                                    var tr1_var353: Int = tr1_var30 - tr1_var127;
                                    var tr1_var354: Int = tr1_var31 - tr1_var29;
                                    var tr1_var356T: Int = (tr1_var354 < 0 ? -tr1_var354 : tr1_var354);
                                    var tr1_var356: Int = Math.floor(tr1_var356T);
                                    var tr1_var360: Int = Math.floor(tr1_var353 / 2.0);
                                    var tr1_var49: Int = tr1_var29;
                                    var tr1_var50: Int = (tr1_var29 < tr1_var31 ? 1 : -1);
                                    var tr1_var361: Bool = true;
                                    if (tr1_var350) {
                                        for (tr1_var362 in tr1_var127...(tr1_var30 + 1)) {
                                            if (tr1_rtOwner0._level == null) {
                                                tr1_var364 = null;
                                            } else {
                                                tr1_var364 = tr1_rtOwner0._level.map;
                                            }
                                            var tr1_var58: Bool;
                                            if (!(tr1_var49 >= 0 && tr1_var49 < tr1_var364.wid && tr1_var362 >= 0 && tr1_var362 < tr1_var364.hei) || (tr1_var49 >= 0 && tr1_var49 < tr1_var364.wid && tr1_var362 >= 0 && tr1_var362 < tr1_var364.hei ? tr1_var364.collisions[tr1_var49 + tr1_var362 * tr1_var364.wid] & 1 != 0 : true) && tr1_var364.collisions[tr1_var49 + tr1_var362 * tr1_var364.wid] & 4 == 0) {
                                                if (true) {
                                                    if (tr1_rtOwner0._level == null) {
                                                        tr1_var397 = null;
                                                    } else {
                                                        tr1_var397 = tr1_rtOwner0._level.map;
                                                    }
                                                    if (tr1_var49 >= 0 && tr1_var49 < tr1_var397.wid && tr1_var362 >= 0 && tr1_var362 < tr1_var397.hei) {
                                                        if (tr1_var397.collisions[tr1_var49 + tr1_var362 * tr1_var397.wid] & 8 != 0) {
                                                            if (tr1_var397.hasColl(tr1_var49, tr1_var362 + 1)) {
                                                                var tr1_rtIndex = tr1_var362 - 1;
                                                                tr1_var58 = tr1_var49 >= 0 && tr1_var49 < tr1_var397.wid && tr1_rtIndex >= 0 && tr1_rtIndex < tr1_var397.hei && tr1_var397.collisions[tr1_var49 + (tr1_rtIndex) * tr1_var397.wid] & 512 != 0;
                                                            } else {
                                                                tr1_var58 = true;
                                                            }
                                                        } else {
                                                            tr1_var58 = false;
                                                        }
                                                    } else {
                                                        tr1_var58 = false;
                                                    }
                                                } else {
                                                    tr1_var58 = false;
                                                }
                                            } else {
                                                tr1_var58 = true;
                                            }
                                            var tr1_var60: Bool;
                                            if (!tr1_var58) {
                                                if (tr1_rtOwner0._level == null) {
                                                    tr1_var451 = null;
                                                } else {
                                                    tr1_var451 = tr1_rtOwner0._level.map;
                                                }
                                                var tr1_var453: Int = cast(tr1_rtLimit0, Int);
                                                var tr1_var456: Int = tr1_var49 + tr1_var362 * tr1_var451.wid;
                                                if (tr1_var456 >= tr1_var451.fastSpots.length) {
                                                    tr1_var60 = false;
                                                } else {
                                                    tr1_var461 = tr1_var451.fastSpots[tr1_var456];
                                                    if (tr1_var461 != null && (tr1_var453 > 31 ? tr1_var461.high : tr1_var461.low) & 1 << tr1_var453 != 0) { tr1_var60 = true; } else { tr1_var60 = false; }
                                                }
                                            } else {
                                                tr1_var60 = true;
                                            }
                                            if (!tr1_var60) {
                                                tr1_var361 = false;
                                                break;
                                            }
                                            var tr1_var471: Int = tr1_var360 - tr1_var356;
                                            tr1_var360 = tr1_var471;
                                            if (tr1_var471 < 0) {
                                                tr1_var49 += tr1_var50;
                                                tr1_var360 += tr1_var353;
                                            }
                                        }
                                    } else {
                                        for (tr1_var478 in tr1_var127...(tr1_var30 + 1)) {
                                            if (tr1_rtOwner0._level == null) {
                                                tr1_var480 = null;
                                            } else {
                                                tr1_var480 = tr1_rtOwner0._level.map;
                                            }
                                            var tr1_var571: Bool;
                                            if (!(tr1_var478 >= 0 && tr1_var478 < tr1_var480.wid && tr1_var49 >= 0 && tr1_var49 < tr1_var480.hei) || (tr1_var478 >= 0 && tr1_var478 < tr1_var480.wid && tr1_var49 >= 0 && tr1_var49 < tr1_var480.hei ? tr1_var480.collisions[tr1_var478 + tr1_var49 * tr1_var480.wid] & 1 != 0 : true) && tr1_var480.collisions[tr1_var478 + tr1_var49 * tr1_var480.wid] & 4 == 0) {
                                                if (true) {
                                                    if (tr1_rtOwner0._level == null) {
                                                        tr1_var516 = null;
                                                    } else {
                                                        tr1_var516 = tr1_rtOwner0._level.map;
                                                    }
                                                    if (tr1_var478 >= 0 && tr1_var478 < tr1_var516.wid && tr1_var49 >= 0 && tr1_var49 < tr1_var516.hei) {
                                                        if (tr1_var516.collisions[tr1_var478 + tr1_var49 * tr1_var516.wid] & 8 != 0) {
                                                            if (tr1_var516.hasColl(tr1_var478, tr1_var49 + 1)) {
                                                                var tr1_rtIndex = tr1_var49 - 1;
                                                                tr1_var571 = tr1_var478 >= 0 && tr1_var478 < tr1_var516.wid && tr1_rtIndex >= 0 && tr1_rtIndex < tr1_var516.hei && tr1_var516.collisions[tr1_var478 + (tr1_rtIndex) * tr1_var516.wid] & 512 != 0;
                                                            } else {
                                                                tr1_var571 = true;
                                                            }
                                                        } else {
                                                            tr1_var571 = false;
                                                        }
                                                    } else {
                                                        tr1_var571 = false;
                                                    }
                                                } else {
                                                    tr1_var571 = false;
                                                }
                                            } else {
                                                tr1_var571 = true;
                                            }
                                            var tr1_var581: Bool;
                                            if (!tr1_var571) {
                                                if (tr1_rtOwner0._level == null) {
                                                    tr1_var573 = null;
                                                } else {
                                                    tr1_var573 = tr1_rtOwner0._level.map;
                                                }
                                                var tr1_var575: Int = cast(tr1_rtLimit0, Int);
                                                var tr1_var578: Int = tr1_var478 + tr1_var49 * tr1_var573.wid;
                                                if (tr1_var578 >= tr1_var573.fastSpots.length) {
                                                    tr1_var581 = false;
                                                } else {
                                                    tr1_var584 = tr1_var573.fastSpots[tr1_var578];
                                                    if (tr1_var584 != null && (tr1_var575 > 31 ? tr1_var584.high : tr1_var584.low) & 1 << tr1_var575 != 0) { tr1_var581 = true; } else { tr1_var581 = false; }
                                                }
                                            } else {
                                                tr1_var581 = true;
                                            }
                                            if (!tr1_var581) {
                                                tr1_var361 = false;
                                                break;
                                            }
                                            var tr1_var594: Int = tr1_var360 - tr1_var356;
                                            tr1_var360 = tr1_var594;
                                            if (tr1_var594 < 0) {
                                                tr1_var49 += tr1_var50;
                                                tr1_var360 += tr1_var353;
                                            }
                                        }
                                    }
                                    var1425 = tr1_var361;
                                }
                            } else {
                                var tr1_var598: Int = tr1_var95;
                                var tr1_var599: Int = tr1_var106;
                                var tr1_var600: Int = tr1_var115;
                                var tr1_var601: Int = tr1_var126;
                                var tr1_var61: ((Int, Int) -> Bool) = (true ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                                if (!(tr1_var61(tr1_var95, tr1_var106) && tr1_var61(tr1_var115, tr1_var126))) {
                                    var1425 = false;
                                } else {
                                    var tr1_var605: Int = tr1_var126 - tr1_var106;
                                    var tr1_var606: Int = tr1_var115 - tr1_var95;
                                    var tr1_var608: Int = (tr1_var605 < 0 ? -tr1_var605 : tr1_var605);
                                    var tr1_var610: Int = (tr1_var606 < 0 ? -tr1_var606 : tr1_var606);
                                    var tr1_var611: Bool = tr1_var608 > tr1_var610;
                                    if (tr1_var611) {
                                        tr1_var598 = tr1_var106;
                                        tr1_var599 = tr1_var95;
                                        tr1_var600 = tr1_var126;
                                        tr1_var601 = tr1_var115;
                                    }
                                    if (tr1_var600 < tr1_var598) {
                                        var tr1_var612: Int = tr1_var598;
                                        tr1_var598 = tr1_var600;
                                        tr1_var600 = tr1_var612;
                                        var tr1_var613: Int = tr1_var599;
                                        tr1_var599 = tr1_var601;
                                        tr1_var601 = tr1_var613;
                                    }
                                    var tr1_var614: Int = tr1_var600 - tr1_var598;
                                    var tr1_var615: Int = tr1_var601 - tr1_var599;
                                    var tr1_var619T: Int = (tr1_var615 < 0 ? -tr1_var615 : tr1_var615);
                                    var tr1_var619: Int = Math.floor(tr1_var619T);
                                    var tr1_var623: Int = Math.floor(tr1_var614 / 2.0);
                                    var tr1_var624: Int = tr1_var599;
                                    var tr1_var625: Int = (tr1_var599 < tr1_var601 ? 1 : -1);
                                    var tr1_var626: Bool = true;
                                    if (tr1_var611) {
                                        for (tr1_var630 in tr1_var598...(tr1_var600 + 1)) {
                                            if (!tr1_var61(tr1_var624, tr1_var630)) {
                                                tr1_var626 = false;
                                                break;
                                            }
                                            var tr1_var633: Int = tr1_var623 - tr1_var619;
                                            tr1_var623 = tr1_var633;
                                            if (tr1_var633 < 0) {
                                                tr1_var624 += tr1_var625;
                                                tr1_var623 += tr1_var614;
                                            }
                                        }
                                    } else {
                                        for (tr1_var640 in tr1_var598...(tr1_var600 + 1)) {
                                            if (!tr1_var61(tr1_var640, tr1_var624)) {
                                                tr1_var626 = false;
                                                break;
                                            }
                                            var tr1_var643: Int = tr1_var623 - tr1_var619;
                                            tr1_var623 = tr1_var643;
                                            if (tr1_var643 < 0) {
                                                tr1_var624 += tr1_var625;
                                                tr1_var623 += tr1_var614;
                                            }
                                        }
                                    }
                                    var1425 = tr1_var626;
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
                        var var2715: Bool;
                        var tr2_var9: level.LevelMap;
                        var tr2_var129: level.LevelMap;
                        var tr2_var16: level.LevelMap;
                        var tr2_var215: level.LevelMap;
                        var tr2_var41: level.LevelTypes.SpotFlags;
                        var tr2_var231: level.LevelMap;
                        var tr2_var35: level.LevelMap;
                        var tr2_var322: level.LevelMap;
                        var tr2_var332: level.LevelTypes.SpotFlags;
                        var tr2_var354: Int;
                        var tr2_var364: level.LevelMap;
                        var tr2_var397: level.LevelMap;
                        var tr2_var451: level.LevelMap;
                        var tr2_var461: level.LevelTypes.SpotFlags;
                        var tr2_var480: level.LevelMap;
                        var tr2_var516: level.LevelMap;
                        var tr2_var573: level.LevelMap;
                        var tr2_var584: level.LevelTypes.SpotFlags;
                        var tr2_var615: Int;
                        var tr2_rtFlag0:Bool = false;
                        var tr2_rtLimit0:Null<Int> = null;
                        var tr2_rtOwner0:Entity = this;
                        var tr2_var13: Bool;
                        if (Std.is(o1, en.inter.Door) || Std.is(o1, en.active.EtheralDoorSocle)) {
                            if (this._level == null) {
                                tr2_var9 = null;
                            } else {
                                tr2_var9 = this._level.map;
                            }
                            var tr2_eCx: Int = o1.cx;
                            var tr2_eCy: Int = o1.cy;
                            tr2_var13 = tr2_var9.hasColl(tr2_eCx, tr2_eCy);
                        } else {
                            tr2_var13 = false;
                        }
                        if (tr2_var13) {
                            var2715 = this.sightCheckCase(o1.cx - 1, o1.cy, (null : Null<Int>)) || this.sightCheckCase(o1.cx + 1, o1.cy, (null : Null<Int>));
                        } else {
                            var tr2_var95: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                            var tr2_var106: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                            var tr2_var115: Int = Std.int((o1.cx + o1.xr) * 24.0 / 24.0);
                            var tr2_var126: Int = Std.int(((o1.cy + o1.yr) * 24.0 - o1.hei * 0.5) / 24.0);
                            if (tr2_rtLimit0 != null) {
                                var tr2_var127: Int = tr2_var95;
                                var tr2_var29: Int = tr2_var106;
                                var tr2_var30: Int = tr2_var115;
                                var tr2_var31: Int = tr2_var126;
                                if ((this : Entity)._level == null) {
                                    tr2_var129 = null;
                                } else {
                                    tr2_var129 = (this : Entity)._level.map;
                                }
                                var tr2_var37: Bool;
                                if (!(tr2_var95 >= 0 && tr2_var95 < tr2_var129.wid && tr2_var106 >= 0 && tr2_var106 < tr2_var129.hei) || tr2_var129.hasColl(tr2_var95, tr2_var106) && tr2_var129.collisions[tr2_var95 + tr2_var106 * tr2_var129.wid] & 4 == 0) {
                                    if (tr2_rtFlag0) {
                                        if ((this : Entity)._level == null) {
                                            tr2_var16 = null;
                                        } else {
                                            tr2_var16 = (this : Entity)._level.map;
                                        }
                                        if (tr2_var95 >= 0 && tr2_var95 < tr2_var16.wid && tr2_var106 >= 0 && tr2_var106 < tr2_var16.hei) {
                                            if (tr2_var16.collisions[tr2_var95 + tr2_var106 * tr2_var16.wid] & 8 != 0) {
                                                if (tr2_var16.hasColl(tr2_var95, tr2_var106 + 1)) {
                                                    var tr2_rtIndex = tr2_var106 - 1;
                                                    tr2_var37 = tr2_var95 >= 0 && tr2_var95 < tr2_var16.wid && tr2_rtIndex >= 0 && tr2_rtIndex < tr2_var16.hei && tr2_var16.collisions[tr2_var95 + (tr2_rtIndex) * tr2_var16.wid] & 512 != 0;
                                                } else {
                                                    tr2_var37 = true;
                                                }
                                            } else {
                                                tr2_var37 = false;
                                            }
                                        } else {
                                            tr2_var37 = false;
                                        }
                                    } else {
                                        tr2_var37 = false;
                                    }
                                } else {
                                    tr2_var37 = true;
                                }
                                var tr2_var40: Bool;
                                if (!tr2_var37) {
                                    if ((this : Entity)._level == null) {
                                        tr2_var215 = null;
                                    } else {
                                        tr2_var215 = (this : Entity)._level.map;
                                    }
                                    var tr2_var217: Int = cast(tr2_rtLimit0, Int);
                                    var tr2_var220: Int = tr2_var95 + tr2_var106 * tr2_var215.wid;
                                    if (tr2_var220 >= tr2_var215.fastSpots.length) {
                                        tr2_var40 = false;
                                    } else {
                                        tr2_var41 = tr2_var215.fastSpots[tr2_var220];
                                        if (tr2_var41 != null && (tr2_var217 > 31 ? tr2_var41.high : tr2_var41.low) & 1 << tr2_var217 != 0) { tr2_var40 = true; } else { tr2_var40 = false; }
                                    }
                                } else {
                                    tr2_var40 = true;
                                }
                                var tr2_var341: Bool;
                                if (tr2_var40) {
                                    if ((this : Entity)._level == null) {
                                        tr2_var231 = null;
                                    } else {
                                        tr2_var231 = (this : Entity)._level.map;
                                    }
                                    var tr2_var44: Bool;
                                    if (!(tr2_var115 >= 0 && tr2_var115 < tr2_var231.wid && tr2_var126 >= 0 && tr2_var126 < tr2_var231.hei) || tr2_var231.hasColl(tr2_var115, tr2_var126) && tr2_var231.collisions[tr2_var115 + tr2_var126 * tr2_var231.wid] & 4 == 0) {
                                        if (tr2_rtFlag0) {
                                            if ((this : Entity)._level == null) {
                                                tr2_var35 = null;
                                            } else {
                                                tr2_var35 = (this : Entity)._level.map;
                                            }
                                            if (tr2_var115 >= 0 && tr2_var115 < tr2_var35.wid && tr2_var126 >= 0 && tr2_var126 < tr2_var35.hei) {
                                                if (tr2_var35.collisions[tr2_var115 + tr2_var126 * tr2_var35.wid] & 8 != 0) {
                                                    if (tr2_var35.hasColl(tr2_var115, tr2_var126 + 1)) {
                                                        var tr2_rtIndex = tr2_var126 - 1;
                                                        tr2_var44 = tr2_var115 >= 0 && tr2_var115 < tr2_var35.wid && tr2_rtIndex >= 0 && tr2_rtIndex < tr2_var35.hei && tr2_var35.collisions[tr2_var115 + (tr2_rtIndex) * tr2_var35.wid] & 512 != 0;
                                                    } else {
                                                        tr2_var44 = true;
                                                    }
                                                } else {
                                                    tr2_var44 = false;
                                                }
                                            } else {
                                                tr2_var44 = false;
                                            }
                                        } else {
                                            tr2_var44 = false;
                                        }
                                    } else {
                                        tr2_var44 = true;
                                    }
                                    var tr2_var45: Bool;
                                    if (!tr2_var44) {
                                        if ((this : Entity)._level == null) {
                                            tr2_var322 = null;
                                        } else {
                                            tr2_var322 = (this : Entity)._level.map;
                                        }
                                        var tr2_var324: Int = cast(tr2_rtLimit0, Int);
                                        var tr2_var327: Int = tr2_var115 + tr2_var126 * tr2_var322.wid;
                                        if (tr2_var327 >= tr2_var322.fastSpots.length) {
                                            tr2_var45 = false;
                                        } else {
                                            tr2_var332 = tr2_var322.fastSpots[tr2_var327];
                                            if (tr2_var332 != null && (tr2_var324 > 31 ? tr2_var332.high : tr2_var332.low) & 1 << tr2_var324 != 0) { tr2_var45 = true; } else { tr2_var45 = false; }
                                        }
                                    } else {
                                        tr2_var45 = true;
                                    }
                                    tr2_var341 = !tr2_var45;
                                } else {
                                    tr2_var341 = true;
                                }
                                if (tr2_var341) {
                                    var2715 = false;
                                } else {
                                    var tr2_var344: Int = tr2_var126 - tr2_var106;
                                    var tr2_var345: Int = tr2_var115 - tr2_var95;
                                    var tr2_var347: Int = (tr2_var344 < 0 ? -tr2_var344 : tr2_var344);
                                    var tr2_var349: Int = (tr2_var345 < 0 ? -tr2_var345 : tr2_var345);
                                    var tr2_var350: Bool = tr2_var347 > tr2_var349;
                                    if (tr2_var350) {
                                        tr2_var127 = tr2_var106;
                                        tr2_var29 = tr2_var95;
                                        tr2_var30 = tr2_var126;
                                        tr2_var31 = tr2_var115;
                                    }
                                    if (tr2_var30 < tr2_var127) {
                                        var tr2_var351: Int = tr2_var127;
                                        tr2_var127 = tr2_var30;
                                        tr2_var30 = tr2_var351;
                                        var tr2_var352: Int = tr2_var29;
                                        tr2_var29 = tr2_var31;
                                        tr2_var31 = tr2_var352;
                                    }
                                    var tr2_var353: Int = tr2_var30 - tr2_var127;
                                    var tr2_var354: Int = tr2_var31 - tr2_var29;
                                    var tr2_var356T: Int = (tr2_var354 < 0 ? -tr2_var354 : tr2_var354);
                                    var tr2_var356: Int = Math.floor(tr2_var356T);
                                    var tr2_var360: Int = Math.floor(tr2_var353 / 2.0);
                                    var tr2_var49: Int = tr2_var29;
                                    var tr2_var50: Int = (tr2_var29 < tr2_var31 ? 1 : -1);
                                    var tr2_var361: Bool = true;
                                    if (tr2_var350) {
                                        for (tr2_var362 in tr2_var127...(tr2_var30 + 1)) {
                                            if (tr2_rtOwner0._level == null) {
                                                tr2_var364 = null;
                                            } else {
                                                tr2_var364 = tr2_rtOwner0._level.map;
                                            }
                                            var tr2_var58: Bool;
                                            if (!(tr2_var49 >= 0 && tr2_var49 < tr2_var364.wid && tr2_var362 >= 0 && tr2_var362 < tr2_var364.hei) || (tr2_var49 >= 0 && tr2_var49 < tr2_var364.wid && tr2_var362 >= 0 && tr2_var362 < tr2_var364.hei ? tr2_var364.collisions[tr2_var49 + tr2_var362 * tr2_var364.wid] & 1 != 0 : true) && tr2_var364.collisions[tr2_var49 + tr2_var362 * tr2_var364.wid] & 4 == 0) {
                                                if (tr2_rtFlag0) {
                                                    if (tr2_rtOwner0._level == null) {
                                                        tr2_var397 = null;
                                                    } else {
                                                        tr2_var397 = tr2_rtOwner0._level.map;
                                                    }
                                                    if (tr2_var49 >= 0 && tr2_var49 < tr2_var397.wid && tr2_var362 >= 0 && tr2_var362 < tr2_var397.hei) {
                                                        if (tr2_var397.collisions[tr2_var49 + tr2_var362 * tr2_var397.wid] & 8 != 0) {
                                                            if (tr2_var397.hasColl(tr2_var49, tr2_var362 + 1)) {
                                                                var tr2_rtIndex = tr2_var362 - 1;
                                                                tr2_var58 = tr2_var49 >= 0 && tr2_var49 < tr2_var397.wid && tr2_rtIndex >= 0 && tr2_rtIndex < tr2_var397.hei && tr2_var397.collisions[tr2_var49 + (tr2_rtIndex) * tr2_var397.wid] & 512 != 0;
                                                            } else {
                                                                tr2_var58 = true;
                                                            }
                                                        } else {
                                                            tr2_var58 = false;
                                                        }
                                                    } else {
                                                        tr2_var58 = false;
                                                    }
                                                } else {
                                                    tr2_var58 = false;
                                                }
                                            } else {
                                                tr2_var58 = true;
                                            }
                                            var tr2_var60: Bool;
                                            if (!tr2_var58) {
                                                if (tr2_rtOwner0._level == null) {
                                                    tr2_var451 = null;
                                                } else {
                                                    tr2_var451 = tr2_rtOwner0._level.map;
                                                }
                                                var tr2_var453: Int = cast(tr2_rtLimit0, Int);
                                                var tr2_var456: Int = tr2_var49 + tr2_var362 * tr2_var451.wid;
                                                if (tr2_var456 >= tr2_var451.fastSpots.length) {
                                                    tr2_var60 = false;
                                                } else {
                                                    tr2_var461 = tr2_var451.fastSpots[tr2_var456];
                                                    if (tr2_var461 != null && (tr2_var453 > 31 ? tr2_var461.high : tr2_var461.low) & 1 << tr2_var453 != 0) { tr2_var60 = true; } else { tr2_var60 = false; }
                                                }
                                            } else {
                                                tr2_var60 = true;
                                            }
                                            if (!tr2_var60) {
                                                tr2_var361 = false;
                                                break;
                                            }
                                            var tr2_var471: Int = tr2_var360 - tr2_var356;
                                            tr2_var360 = tr2_var471;
                                            if (tr2_var471 < 0) {
                                                tr2_var49 += tr2_var50;
                                                tr2_var360 += tr2_var353;
                                            }
                                        }
                                    } else {
                                        for (tr2_var478 in tr2_var127...(tr2_var30 + 1)) {
                                            if (tr2_rtOwner0._level == null) {
                                                tr2_var480 = null;
                                            } else {
                                                tr2_var480 = tr2_rtOwner0._level.map;
                                            }
                                            var tr2_var571: Bool;
                                            if (!(tr2_var478 >= 0 && tr2_var478 < tr2_var480.wid && tr2_var49 >= 0 && tr2_var49 < tr2_var480.hei) || (tr2_var478 >= 0 && tr2_var478 < tr2_var480.wid && tr2_var49 >= 0 && tr2_var49 < tr2_var480.hei ? tr2_var480.collisions[tr2_var478 + tr2_var49 * tr2_var480.wid] & 1 != 0 : true) && tr2_var480.collisions[tr2_var478 + tr2_var49 * tr2_var480.wid] & 4 == 0) {
                                                if (tr2_rtFlag0) {
                                                    if (tr2_rtOwner0._level == null) {
                                                        tr2_var516 = null;
                                                    } else {
                                                        tr2_var516 = tr2_rtOwner0._level.map;
                                                    }
                                                    if (tr2_var478 >= 0 && tr2_var478 < tr2_var516.wid && tr2_var49 >= 0 && tr2_var49 < tr2_var516.hei) {
                                                        if (tr2_var516.collisions[tr2_var478 + tr2_var49 * tr2_var516.wid] & 8 != 0) {
                                                            if (tr2_var516.hasColl(tr2_var478, tr2_var49 + 1)) {
                                                                var tr2_rtIndex = tr2_var49 - 1;
                                                                tr2_var571 = tr2_var478 >= 0 && tr2_var478 < tr2_var516.wid && tr2_rtIndex >= 0 && tr2_rtIndex < tr2_var516.hei && tr2_var516.collisions[tr2_var478 + (tr2_rtIndex) * tr2_var516.wid] & 512 != 0;
                                                            } else {
                                                                tr2_var571 = true;
                                                            }
                                                        } else {
                                                            tr2_var571 = false;
                                                        }
                                                    } else {
                                                        tr2_var571 = false;
                                                    }
                                                } else {
                                                    tr2_var571 = false;
                                                }
                                            } else {
                                                tr2_var571 = true;
                                            }
                                            var tr2_var581: Bool;
                                            if (!tr2_var571) {
                                                if (tr2_rtOwner0._level == null) {
                                                    tr2_var573 = null;
                                                } else {
                                                    tr2_var573 = tr2_rtOwner0._level.map;
                                                }
                                                var tr2_var575: Int = cast(tr2_rtLimit0, Int);
                                                var tr2_var578: Int = tr2_var478 + tr2_var49 * tr2_var573.wid;
                                                if (tr2_var578 >= tr2_var573.fastSpots.length) {
                                                    tr2_var581 = false;
                                                } else {
                                                    tr2_var584 = tr2_var573.fastSpots[tr2_var578];
                                                    if (tr2_var584 != null && (tr2_var575 > 31 ? tr2_var584.high : tr2_var584.low) & 1 << tr2_var575 != 0) { tr2_var581 = true; } else { tr2_var581 = false; }
                                                }
                                            } else {
                                                tr2_var581 = true;
                                            }
                                            if (!tr2_var581) {
                                                tr2_var361 = false;
                                                break;
                                            }
                                            var tr2_var594: Int = tr2_var360 - tr2_var356;
                                            tr2_var360 = tr2_var594;
                                            if (tr2_var594 < 0) {
                                                tr2_var49 += tr2_var50;
                                                tr2_var360 += tr2_var353;
                                            }
                                        }
                                    }
                                    var2715 = tr2_var361;
                                }
                            } else {
                                var tr2_var598: Int = tr2_var95;
                                var tr2_var599: Int = tr2_var106;
                                var tr2_var600: Int = tr2_var115;
                                var tr2_var601: Int = tr2_var126;
                                var tr2_var61: ((Int, Int) -> Bool) = (tr2_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                                if (!(tr2_var61(tr2_var95, tr2_var106) && tr2_var61(tr2_var115, tr2_var126))) {
                                    var2715 = false;
                                } else {
                                    var tr2_var605: Int = tr2_var126 - tr2_var106;
                                    var tr2_var606: Int = tr2_var115 - tr2_var95;
                                    var tr2_var608: Int = (tr2_var605 < 0 ? -tr2_var605 : tr2_var605);
                                    var tr2_var610: Int = (tr2_var606 < 0 ? -tr2_var606 : tr2_var606);
                                    var tr2_var611: Bool = tr2_var608 > tr2_var610;
                                    if (tr2_var611) {
                                        tr2_var598 = tr2_var106;
                                        tr2_var599 = tr2_var95;
                                        tr2_var600 = tr2_var126;
                                        tr2_var601 = tr2_var115;
                                    }
                                    if (tr2_var600 < tr2_var598) {
                                        var tr2_var612: Int = tr2_var598;
                                        tr2_var598 = tr2_var600;
                                        tr2_var600 = tr2_var612;
                                        var tr2_var613: Int = tr2_var599;
                                        tr2_var599 = tr2_var601;
                                        tr2_var601 = tr2_var613;
                                    }
                                    var tr2_var614: Int = tr2_var600 - tr2_var598;
                                    var tr2_var615: Int = tr2_var601 - tr2_var599;
                                    var tr2_var619T: Int = (tr2_var615 < 0 ? -tr2_var615 : tr2_var615);
                                    var tr2_var619: Int = Math.floor(tr2_var619T);
                                    var tr2_var623: Int = Math.floor(tr2_var614 / 2.0);
                                    var tr2_var624: Int = tr2_var599;
                                    var tr2_var625: Int = (tr2_var599 < tr2_var601 ? 1 : -1);
                                    var tr2_var626: Bool = true;
                                    if (tr2_var611) {
                                        for (tr2_var630 in tr2_var598...(tr2_var600 + 1)) {
                                            if (!tr2_var61(tr2_var624, tr2_var630)) {
                                                tr2_var626 = false;
                                                break;
                                            }
                                            var tr2_var633: Int = tr2_var623 - tr2_var619;
                                            tr2_var623 = tr2_var633;
                                            if (tr2_var633 < 0) {
                                                tr2_var624 += tr2_var625;
                                                tr2_var623 += tr2_var614;
                                            }
                                        }
                                    } else {
                                        for (tr2_var640 in tr2_var598...(tr2_var600 + 1)) {
                                            if (!tr2_var61(tr2_var640, tr2_var624)) {
                                                tr2_var626 = false;
                                                break;
                                            }
                                            var tr2_var643: Int = tr2_var623 - tr2_var619;
                                            tr2_var623 = tr2_var643;
                                            if (tr2_var643 < 0) {
                                                tr2_var624 += tr2_var625;
                                                tr2_var623 += tr2_var614;
                                            }
                                        }
                                    }
                                    var2715 = tr2_var626;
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
                        var var3357: Bool;
                        var tr3_var9: level.LevelMap;
                        var tr3_var129: level.LevelMap;
                        var tr3_var16: level.LevelMap;
                        var tr3_var215: level.LevelMap;
                        var tr3_var41: level.LevelTypes.SpotFlags;
                        var tr3_var231: level.LevelMap;
                        var tr3_var35: level.LevelMap;
                        var tr3_var322: level.LevelMap;
                        var tr3_var332: level.LevelTypes.SpotFlags;
                        var tr3_var354: Int;
                        var tr3_var364: level.LevelMap;
                        var tr3_var397: level.LevelMap;
                        var tr3_var451: level.LevelMap;
                        var tr3_var461: level.LevelTypes.SpotFlags;
                        var tr3_var480: level.LevelMap;
                        var tr3_var516: level.LevelMap;
                        var tr3_var573: level.LevelMap;
                        var tr3_var584: level.LevelTypes.SpotFlags;
                        var tr3_var615: Int;

                        var tr3_rtLimit0:Null<Int> = null;
                        var tr3_rtOwner0:Entity = this;
                        var tr3_var13: Bool;
                        if (Std.is(o1, en.inter.Door) || Std.is(o1, en.active.EtheralDoorSocle)) {
                            if (this._level == null) {
                                tr3_var9 = null;
                            } else {
                                tr3_var9 = this._level.map;
                            }
                            var tr3_eCx: Int = o1.cx;
                            var tr3_eCy: Int = o1.cy;
                            tr3_var13 = tr3_var9.hasColl(tr3_eCx, tr3_eCy);
                        } else {
                            tr3_var13 = false;
                        }
                        if (tr3_var13) {
                            var3357 = this.sightCheckCase(o1.cx - 1, o1.cy, (null : Null<Int>)) || this.sightCheckCase(o1.cx + 1, o1.cy, (null : Null<Int>));
                        } else {
                            var tr3_var95: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                            var tr3_var106: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                            var tr3_var115: Int = Std.int((o1.cx + o1.xr) * 24.0 / 24.0);
                            var tr3_var126: Int = Std.int(((o1.cy + o1.yr) * 24.0 - o1.hei * 0.5) / 24.0);
                            if (tr3_rtLimit0 != null) {
                                var tr3_var127: Int = tr3_var95;
                                var tr3_var29: Int = tr3_var106;
                                var tr3_var30: Int = tr3_var115;
                                var tr3_var31: Int = tr3_var126;
                                if ((this : Entity)._level == null) {
                                    tr3_var129 = null;
                                } else {
                                    tr3_var129 = (this : Entity)._level.map;
                                }
                                var tr3_var37: Bool;
                                if (!(tr3_var95 >= 0 && tr3_var95 < tr3_var129.wid && tr3_var106 >= 0 && tr3_var106 < tr3_var129.hei) || tr3_var129.hasColl(tr3_var95, tr3_var106) && tr3_var129.collisions[tr3_var95 + tr3_var106 * tr3_var129.wid] & 4 == 0) {
                                    if (true) {
                                        if ((this : Entity)._level == null) {
                                            tr3_var16 = null;
                                        } else {
                                            tr3_var16 = (this : Entity)._level.map;
                                        }
                                        if (tr3_var95 >= 0 && tr3_var95 < tr3_var16.wid && tr3_var106 >= 0 && tr3_var106 < tr3_var16.hei) {
                                            if (tr3_var16.collisions[tr3_var95 + tr3_var106 * tr3_var16.wid] & 8 != 0) {
                                                if (tr3_var16.hasColl(tr3_var95, tr3_var106 + 1)) {
                                                    var tr3_rtIndex = tr3_var106 - 1;
                                                    tr3_var37 = tr3_var95 >= 0 && tr3_var95 < tr3_var16.wid && tr3_rtIndex >= 0 && tr3_rtIndex < tr3_var16.hei && tr3_var16.collisions[tr3_var95 + (tr3_rtIndex) * tr3_var16.wid] & 512 != 0;
                                                } else {
                                                    tr3_var37 = true;
                                                }
                                            } else {
                                                tr3_var37 = false;
                                            }
                                        } else {
                                            tr3_var37 = false;
                                        }
                                    } else {
                                        tr3_var37 = false;
                                    }
                                } else {
                                    tr3_var37 = true;
                                }
                                var tr3_var40: Bool;
                                if (!tr3_var37) {
                                    if ((this : Entity)._level == null) {
                                        tr3_var215 = null;
                                    } else {
                                        tr3_var215 = (this : Entity)._level.map;
                                    }
                                    var tr3_var217: Int = cast(tr3_rtLimit0, Int);
                                    var tr3_var220: Int = tr3_var95 + tr3_var106 * tr3_var215.wid;
                                    if (tr3_var220 >= tr3_var215.fastSpots.length) {
                                        tr3_var40 = false;
                                    } else {
                                        tr3_var41 = tr3_var215.fastSpots[tr3_var220];
                                        if (tr3_var41 != null && (tr3_var217 > 31 ? tr3_var41.high : tr3_var41.low) & 1 << tr3_var217 != 0) { tr3_var40 = true; } else { tr3_var40 = false; }
                                    }
                                } else {
                                    tr3_var40 = true;
                                }
                                var tr3_var341: Bool;
                                if (tr3_var40) {
                                    if ((this : Entity)._level == null) {
                                        tr3_var231 = null;
                                    } else {
                                        tr3_var231 = (this : Entity)._level.map;
                                    }
                                    var tr3_var44: Bool;
                                    if (!(tr3_var115 >= 0 && tr3_var115 < tr3_var231.wid && tr3_var126 >= 0 && tr3_var126 < tr3_var231.hei) || tr3_var231.hasColl(tr3_var115, tr3_var126) && tr3_var231.collisions[tr3_var115 + tr3_var126 * tr3_var231.wid] & 4 == 0) {
                                        if (true) {
                                            if ((this : Entity)._level == null) {
                                                tr3_var35 = null;
                                            } else {
                                                tr3_var35 = (this : Entity)._level.map;
                                            }
                                            if (tr3_var115 >= 0 && tr3_var115 < tr3_var35.wid && tr3_var126 >= 0 && tr3_var126 < tr3_var35.hei) {
                                                if (tr3_var35.collisions[tr3_var115 + tr3_var126 * tr3_var35.wid] & 8 != 0) {
                                                    if (tr3_var35.hasColl(tr3_var115, tr3_var126 + 1)) {
                                                        var tr3_rtIndex = tr3_var126 - 1;
                                                        tr3_var44 = tr3_var115 >= 0 && tr3_var115 < tr3_var35.wid && tr3_rtIndex >= 0 && tr3_rtIndex < tr3_var35.hei && tr3_var35.collisions[tr3_var115 + (tr3_rtIndex) * tr3_var35.wid] & 512 != 0;
                                                    } else {
                                                        tr3_var44 = true;
                                                    }
                                                } else {
                                                    tr3_var44 = false;
                                                }
                                            } else {
                                                tr3_var44 = false;
                                            }
                                        } else {
                                            tr3_var44 = false;
                                        }
                                    } else {
                                        tr3_var44 = true;
                                    }
                                    var tr3_var45: Bool;
                                    if (!tr3_var44) {
                                        if ((this : Entity)._level == null) {
                                            tr3_var322 = null;
                                        } else {
                                            tr3_var322 = (this : Entity)._level.map;
                                        }
                                        var tr3_var324: Int = cast(tr3_rtLimit0, Int);
                                        var tr3_var327: Int = tr3_var115 + tr3_var126 * tr3_var322.wid;
                                        if (tr3_var327 >= tr3_var322.fastSpots.length) {
                                            tr3_var45 = false;
                                        } else {
                                            tr3_var332 = tr3_var322.fastSpots[tr3_var327];
                                            if (tr3_var332 != null && (tr3_var324 > 31 ? tr3_var332.high : tr3_var332.low) & 1 << tr3_var324 != 0) { tr3_var45 = true; } else { tr3_var45 = false; }
                                        }
                                    } else {
                                        tr3_var45 = true;
                                    }
                                    tr3_var341 = !tr3_var45;
                                } else {
                                    tr3_var341 = true;
                                }
                                if (tr3_var341) {
                                    var3357 = false;
                                } else {
                                    var tr3_var344: Int = tr3_var126 - tr3_var106;
                                    var tr3_var345: Int = tr3_var115 - tr3_var95;
                                    var tr3_var347: Int = (tr3_var344 < 0 ? -tr3_var344 : tr3_var344);
                                    var tr3_var349: Int = (tr3_var345 < 0 ? -tr3_var345 : tr3_var345);
                                    var tr3_var350: Bool = tr3_var347 > tr3_var349;
                                    if (tr3_var350) {
                                        tr3_var127 = tr3_var106;
                                        tr3_var29 = tr3_var95;
                                        tr3_var30 = tr3_var126;
                                        tr3_var31 = tr3_var115;
                                    }
                                    if (tr3_var30 < tr3_var127) {
                                        var tr3_var351: Int = tr3_var127;
                                        tr3_var127 = tr3_var30;
                                        tr3_var30 = tr3_var351;
                                        var tr3_var352: Int = tr3_var29;
                                        tr3_var29 = tr3_var31;
                                        tr3_var31 = tr3_var352;
                                    }
                                    var tr3_var353: Int = tr3_var30 - tr3_var127;
                                    var tr3_var354: Int = tr3_var31 - tr3_var29;
                                    var tr3_var356T: Int = (tr3_var354 < 0 ? -tr3_var354 : tr3_var354);
                                    var tr3_var356: Int = Math.floor(tr3_var356T);
                                    var tr3_var360: Int = Math.floor(tr3_var353 / 2.0);
                                    var tr3_var49: Int = tr3_var29;
                                    var tr3_var50: Int = (tr3_var29 < tr3_var31 ? 1 : -1);
                                    var tr3_var361: Bool = true;
                                    if (tr3_var350) {
                                        for (tr3_var362 in tr3_var127...(tr3_var30 + 1)) {
                                            if (tr3_rtOwner0._level == null) {
                                                tr3_var364 = null;
                                            } else {
                                                tr3_var364 = tr3_rtOwner0._level.map;
                                            }
                                            var tr3_var58: Bool;
                                            if (!(tr3_var49 >= 0 && tr3_var49 < tr3_var364.wid && tr3_var362 >= 0 && tr3_var362 < tr3_var364.hei) || (tr3_var49 >= 0 && tr3_var49 < tr3_var364.wid && tr3_var362 >= 0 && tr3_var362 < tr3_var364.hei ? tr3_var364.collisions[tr3_var49 + tr3_var362 * tr3_var364.wid] & 1 != 0 : true) && tr3_var364.collisions[tr3_var49 + tr3_var362 * tr3_var364.wid] & 4 == 0) {
                                                if (true) {
                                                    if (tr3_rtOwner0._level == null) {
                                                        tr3_var397 = null;
                                                    } else {
                                                        tr3_var397 = tr3_rtOwner0._level.map;
                                                    }
                                                    if (tr3_var49 >= 0 && tr3_var49 < tr3_var397.wid && tr3_var362 >= 0 && tr3_var362 < tr3_var397.hei) {
                                                        if (tr3_var397.collisions[tr3_var49 + tr3_var362 * tr3_var397.wid] & 8 != 0) {
                                                            if (tr3_var397.hasColl(tr3_var49, tr3_var362 + 1)) {
                                                                var tr3_rtIndex = tr3_var362 - 1;
                                                                tr3_var58 = tr3_var49 >= 0 && tr3_var49 < tr3_var397.wid && tr3_rtIndex >= 0 && tr3_rtIndex < tr3_var397.hei && tr3_var397.collisions[tr3_var49 + (tr3_rtIndex) * tr3_var397.wid] & 512 != 0;
                                                            } else {
                                                                tr3_var58 = true;
                                                            }
                                                        } else {
                                                            tr3_var58 = false;
                                                        }
                                                    } else {
                                                        tr3_var58 = false;
                                                    }
                                                } else {
                                                    tr3_var58 = false;
                                                }
                                            } else {
                                                tr3_var58 = true;
                                            }
                                            var tr3_var60: Bool;
                                            if (!tr3_var58) {
                                                if (tr3_rtOwner0._level == null) {
                                                    tr3_var451 = null;
                                                } else {
                                                    tr3_var451 = tr3_rtOwner0._level.map;
                                                }
                                                var tr3_var453: Int = cast(tr3_rtLimit0, Int);
                                                var tr3_var456: Int = tr3_var49 + tr3_var362 * tr3_var451.wid;
                                                if (tr3_var456 >= tr3_var451.fastSpots.length) {
                                                    tr3_var60 = false;
                                                } else {
                                                    tr3_var461 = tr3_var451.fastSpots[tr3_var456];
                                                    if (tr3_var461 != null && (tr3_var453 > 31 ? tr3_var461.high : tr3_var461.low) & 1 << tr3_var453 != 0) { tr3_var60 = true; } else { tr3_var60 = false; }
                                                }
                                            } else {
                                                tr3_var60 = true;
                                            }
                                            if (!tr3_var60) {
                                                tr3_var361 = false;
                                                break;
                                            }
                                            var tr3_var471: Int = tr3_var360 - tr3_var356;
                                            tr3_var360 = tr3_var471;
                                            if (tr3_var471 < 0) {
                                                tr3_var49 += tr3_var50;
                                                tr3_var360 += tr3_var353;
                                            }
                                        }
                                    } else {
                                        for (tr3_var478 in tr3_var127...(tr3_var30 + 1)) {
                                            if (tr3_rtOwner0._level == null) {
                                                tr3_var480 = null;
                                            } else {
                                                tr3_var480 = tr3_rtOwner0._level.map;
                                            }
                                            var tr3_var571: Bool;
                                            if (!(tr3_var478 >= 0 && tr3_var478 < tr3_var480.wid && tr3_var49 >= 0 && tr3_var49 < tr3_var480.hei) || (tr3_var478 >= 0 && tr3_var478 < tr3_var480.wid && tr3_var49 >= 0 && tr3_var49 < tr3_var480.hei ? tr3_var480.collisions[tr3_var478 + tr3_var49 * tr3_var480.wid] & 1 != 0 : true) && tr3_var480.collisions[tr3_var478 + tr3_var49 * tr3_var480.wid] & 4 == 0) {
                                                if (true) {
                                                    if (tr3_rtOwner0._level == null) {
                                                        tr3_var516 = null;
                                                    } else {
                                                        tr3_var516 = tr3_rtOwner0._level.map;
                                                    }
                                                    if (tr3_var478 >= 0 && tr3_var478 < tr3_var516.wid && tr3_var49 >= 0 && tr3_var49 < tr3_var516.hei) {
                                                        if (tr3_var516.collisions[tr3_var478 + tr3_var49 * tr3_var516.wid] & 8 != 0) {
                                                            if (tr3_var516.hasColl(tr3_var478, tr3_var49 + 1)) {
                                                                var tr3_rtIndex = tr3_var49 - 1;
                                                                tr3_var571 = tr3_var478 >= 0 && tr3_var478 < tr3_var516.wid && tr3_rtIndex >= 0 && tr3_rtIndex < tr3_var516.hei && tr3_var516.collisions[tr3_var478 + (tr3_rtIndex) * tr3_var516.wid] & 512 != 0;
                                                            } else {
                                                                tr3_var571 = true;
                                                            }
                                                        } else {
                                                            tr3_var571 = false;
                                                        }
                                                    } else {
                                                        tr3_var571 = false;
                                                    }
                                                } else {
                                                    tr3_var571 = false;
                                                }
                                            } else {
                                                tr3_var571 = true;
                                            }
                                            var tr3_var581: Bool;
                                            if (!tr3_var571) {
                                                if (tr3_rtOwner0._level == null) {
                                                    tr3_var573 = null;
                                                } else {
                                                    tr3_var573 = tr3_rtOwner0._level.map;
                                                }
                                                var tr3_var575: Int = cast(tr3_rtLimit0, Int);
                                                var tr3_var578: Int = tr3_var478 + tr3_var49 * tr3_var573.wid;
                                                if (tr3_var578 >= tr3_var573.fastSpots.length) {
                                                    tr3_var581 = false;
                                                } else {
                                                    tr3_var584 = tr3_var573.fastSpots[tr3_var578];
                                                    if (tr3_var584 != null && (tr3_var575 > 31 ? tr3_var584.high : tr3_var584.low) & 1 << tr3_var575 != 0) { tr3_var581 = true; } else { tr3_var581 = false; }
                                                }
                                            } else {
                                                tr3_var581 = true;
                                            }
                                            if (!tr3_var581) {
                                                tr3_var361 = false;
                                                break;
                                            }
                                            var tr3_var594: Int = tr3_var360 - tr3_var356;
                                            tr3_var360 = tr3_var594;
                                            if (tr3_var594 < 0) {
                                                tr3_var49 += tr3_var50;
                                                tr3_var360 += tr3_var353;
                                            }
                                        }
                                    }
                                    var3357 = tr3_var361;
                                }
                            } else {
                                var tr3_var598: Int = tr3_var95;
                                var tr3_var599: Int = tr3_var106;
                                var tr3_var600: Int = tr3_var115;
                                var tr3_var601: Int = tr3_var126;
                                var tr3_var61: ((Int, Int) -> Bool) = (true ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                                if (!(tr3_var61(tr3_var95, tr3_var106) && tr3_var61(tr3_var115, tr3_var126))) {
                                    var3357 = false;
                                } else {
                                    var tr3_var605: Int = tr3_var126 - tr3_var106;
                                    var tr3_var606: Int = tr3_var115 - tr3_var95;
                                    var tr3_var608: Int = (tr3_var605 < 0 ? -tr3_var605 : tr3_var605);
                                    var tr3_var610: Int = (tr3_var606 < 0 ? -tr3_var606 : tr3_var606);
                                    var tr3_var611: Bool = tr3_var608 > tr3_var610;
                                    if (tr3_var611) {
                                        tr3_var598 = tr3_var106;
                                        tr3_var599 = tr3_var95;
                                        tr3_var600 = tr3_var126;
                                        tr3_var601 = tr3_var115;
                                    }
                                    if (tr3_var600 < tr3_var598) {
                                        var tr3_var612: Int = tr3_var598;
                                        tr3_var598 = tr3_var600;
                                        tr3_var600 = tr3_var612;
                                        var tr3_var613: Int = tr3_var599;
                                        tr3_var599 = tr3_var601;
                                        tr3_var601 = tr3_var613;
                                    }
                                    var tr3_var614: Int = tr3_var600 - tr3_var598;
                                    var tr3_var615: Int = tr3_var601 - tr3_var599;
                                    var tr3_var619T: Int = (tr3_var615 < 0 ? -tr3_var615 : tr3_var615);
                                    var tr3_var619: Int = Math.floor(tr3_var619T);
                                    var tr3_var623: Int = Math.floor(tr3_var614 / 2.0);
                                    var tr3_var624: Int = tr3_var599;
                                    var tr3_var625: Int = (tr3_var599 < tr3_var601 ? 1 : -1);
                                    var tr3_var626: Bool = true;
                                    if (tr3_var611) {
                                        for (tr3_var630 in tr3_var598...(tr3_var600 + 1)) {
                                            if (!tr3_var61(tr3_var624, tr3_var630)) {
                                                tr3_var626 = false;
                                                break;
                                            }
                                            var tr3_var633: Int = tr3_var623 - tr3_var619;
                                            tr3_var623 = tr3_var633;
                                            if (tr3_var633 < 0) {
                                                tr3_var624 += tr3_var625;
                                                tr3_var623 += tr3_var614;
                                            }
                                        }
                                    } else {
                                        for (tr3_var640 in tr3_var598...(tr3_var600 + 1)) {
                                            if (!tr3_var61(tr3_var640, tr3_var624)) {
                                                tr3_var626 = false;
                                                break;
                                            }
                                            var tr3_var643: Int = tr3_var623 - tr3_var619;
                                            tr3_var623 = tr3_var643;
                                            if (tr3_var643 < 0) {
                                                tr3_var624 += tr3_var625;
                                                tr3_var623 += tr3_var614;
                                            }
                                        }
                                    }
                                    var3357 = tr3_var626;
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
            var var4: LevelMap = (this._level == null ? null : this._level.map);
            var2 = var4.getRoomAt(this.cx, this.cy);
        }
        if (var2 == null) {
            return null;
        }
        var var19: Room;
        if (this._level == null) {
            var19 = null;
        } else {
            var var21: LevelMap = (this._level == null ? null : this._level.map);
            var19 = var21.getRoomAt(this.cx, this.cy);
        }
        var x2: Int = var19.x;
        var var27: Room;
        if (this._level == null) {
            var27 = null;
        } else {
            var var29: LevelMap = (this._level == null ? null : this._level.map);
            var27 = var29.getRoomAt(this.cx, this.cy);
        }
        var cx: Int = x2 + 1 + Std.random(var27.wid - 1 - 1 + 1);
        var var40: Room;
        if (this._level == null) {
            var40 = null;
        } else {
            var var42: LevelMap = (this._level == null ? null : this._level.map);
            var40 = var42.getRoomAt(this.cx, this.cy);
        }
        var y2: Int = var40.y;
        var var48: Room;
        if (this._level == null) {
            var48 = null;
        } else {
            var var50: LevelMap = (this._level == null ? null : this._level.map);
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
                var var10: LevelMap = (this._level == null ? null : this._level.map);
                if (var10.hasColl(cx, cy)) {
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
            var d1:Int = 1;
            if (this.onDirChange != null && this.dir != d1) {
                this.onDirChange(d1);
            }
            this.dir = d1;
        } else {
            if (this.dx < 0.0) {
                var d2:Int = -1;
                if (this.onDirChange != null && this.dir != d2) {
                    this.onDirChange(d2);
                }
                this.dir = d2;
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
        var self = this;
        var var7: Int = this.cx;
        var var57: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
        var var12: Int = tx;
        var var13: Int = ty;
        var var14: LevelMap = (self._level == null ? null : self._level.map);
        var var18: LevelMap;
        var var25: Bool;
        if (!(var7 >= 0 && var7 < var14.wid && var57 >= 0 && var57 < var14.hei) || var14.hasColl(var7, var57) && var14.collisions[var7 + var57 * var14.wid] & 4 == 0) {
            if (ignoreOneWay) {
                var18 = (self._level == null ? null : self._level.map);
                var25 = var7 >= 0 && var7 < var18.wid && var57 >= 0 && var57 < var18.hei && (var18.collisions[var7 + var57 * var18.wid] & 8 != 0 && (!(var18.hasColl(var7, var57 + 1)) || ({ var probeY: Int = var57 - 1; var7 >= 0 && var7 < var18.wid && probeY >= 0 && probeY < var18.hei && var18.collisions[var7 + probeY * var18.wid] & 512 != 0; })));
            } else {
                var25 = false;
            }
        } else {
            var25 = true;
        }
        var var28: Bool;
        if (!var25) {
            if (ignoreSpotType != null) {
                var var140: LevelMap = (self._level == null ? null : self._level.map);
                var var142: Int;
                var142 = cast(ignoreSpotType, Int);
                var var145: Int;
                var145 = var7 + var57 * var140.wid;
                if (var145 >= var140.fastSpots.length) {
                    var28 = false;
                } else {
                    var var29: SpotFlags;
                    var29 = var140.fastSpots[var145];
                    if (var29 != null && (var142 > 31 ? var29.high : var29.low) & 1 << var142 != 0) { var28 = true; } else { var28 = false; }
                }
            } else {
                var28 = false;
            }
        } else {
            var28 = true;
        }
        var var266: Bool;
        if (var28) {
            var var156: LevelMap = (self._level == null ? null : self._level.map);
            var var23: LevelMap;
            var var32: Bool;
            if ((tx >= 0 && tx < var156.wid && ty >= 0 && ty < var156.hei) && (!(var156.hasColl(tx, ty) && var156.collisions[tx + ty * var156.wid] & 4 == 0))) {
                var32 = true;
            } else {
                if (ignoreOneWay) {
                    var23 = (self._level == null ? null : self._level.map);
                    var32 = tx >= 0 && tx < var23.wid && ty >= 0 && ty < var23.hei && (var23.collisions[tx + ty * var23.wid] & 8 != 0 && (!(var23.hasColl(tx, ty + 1)) || ({ var probeY: Int = ty - 1; tx >= 0 && tx < var23.wid && probeY >= 0 && probeY < var23.hei && var23.collisions[tx + probeY * var23.wid] & 512 != 0; })));
                } else {
                    var32 = false;
                }
            }
            var var33: Bool;
            if (!var32) {
                if (ignoreSpotType != null) {
                    var var247: LevelMap = (self._level == null ? null : self._level.map);
                    var var249: Int;
                    var249 = cast(ignoreSpotType, Int);
                    var var252: Int;
                    var252 = tx + ty * var247.wid;
                    if (var252 >= var247.fastSpots.length) {
                        var33 = false;
                    } else {
                        var var257: SpotFlags;
                        var257 = var247.fastSpots[var252];
                        if (var257 != null && (var249 > 31 ? var257.high : var257.low) & 1 << var249 != 0) { var33 = true; } else { var33 = false; }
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
        if (var275) {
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
        var var282: Int = Math.floor(((var13 - var57 < 0 ? -var280 : var280) : Int));
        var var286: Int = Math.floor(var279 / 2.0);
        var var37: Int = var57;
        var var38: Int = (var57 < var13 ? 1 : -1);
        var var287: Bool = true;
        if (var275) {
            for (var288 in var7...var12 + 1) {
                var var290: LevelMap = (self._level == null ? null : self._level.map);
                var var323: LevelMap;
                var var46: Bool;
                if ((var37 >= 0 && var37 < var290.wid && var288 >= 0 && var288 < var290.hei) && (!(var290.hasColl(var37, var288) && var290.collisions[var37 + var288 * var290.wid] & 4 == 0))) {
                    var46 = true;
                } else {
                    if (ignoreOneWay) {
                        var323 = (self._level == null ? null : self._level.map);
                        var46 = var37 >= 0 && var37 < var323.wid && var288 >= 0 && var288 < var323.hei && (var323.collisions[var37 + var288 * var323.wid] & 8 != 0 && (!(var323.hasColl(var37, var288 + 1)) || ({ var probeY: Int = var288 - 1; var37 >= 0 && var37 < var323.wid && probeY >= 0 && probeY < var323.hei && var323.collisions[var37 + probeY * var323.wid] & 512 != 0; })));
                    } else {
                        var46 = false;
                    }
                }
                var var48: Bool;
                if (!var46) {
                    if (ignoreSpotType != null) {
                        var var377: LevelMap = (self._level == null ? null : self._level.map);
                        var var379: Int;
                        var379 = cast(ignoreSpotType, Int);
                        var var382: Int;
                        var382 = var37 + var288 * var377.wid;
                        if (var382 >= var377.fastSpots.length) {
                            var48 = false;
                        } else {
                            var var387: SpotFlags;
                            var387 = var377.fastSpots[var382];
                            if (var387 != null && (var379 > 31 ? var387.high : var387.low) & 1 << var379 != 0) { var48 = true; } else { var48 = false; }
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
            for (var404 in var7...var12 + 1) {
                var var406: LevelMap = (self._level == null ? null : self._level.map);
                var var442: LevelMap;
                var var497: Bool;
                if ((var404 >= 0 && var404 < var406.wid && var37 >= 0 && var37 < var406.hei) && (!(var406.hasColl(var404, var37) && var406.collisions[var404 + var37 * var406.wid] & 4 == 0))) {
                    var497 = true;
                } else {
                    if (ignoreOneWay) {
                        var442 = (self._level == null ? null : self._level.map);
                        var497 = var404 >= 0 && var404 < var442.wid && var37 >= 0 && var37 < var442.hei && (var442.collisions[var404 + var37 * var442.wid] & 8 != 0 && (!(var442.hasColl(var404, var37 + 1)) || ({ var probeY: Int = var37 - 1; var404 >= 0 && var404 < var442.wid && probeY >= 0 && probeY < var442.hei && var442.collisions[var404 + probeY * var442.wid] & 512 != 0; })));
                    } else {
                        var497 = false;
                    }
                }
                var var507: Bool;
                if (!var497) {
                    if (ignoreSpotType != null) {
                        var var499: LevelMap = (self._level == null ? null : self._level.map);
                        var var501: Int;
                        var501 = cast(ignoreSpotType, Int);
                        var var504: Int;
                        var504 = var404 + var37 * var499.wid;
                        if (var504 >= var499.fastSpots.length) {
                            var507 = false;
                        } else {
                            var var510: SpotFlags;
                            var510 = var499.fastSpots[var504];
                            if (var510 != null && (var501 > 31 ? var510.high : var510.low) & 1 << var501 != 0) { var507 = true; } else { var507 = false; }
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
            if (var17.hasColl(pointX2, pointY2)) {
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
                var spotK: Int = 17;
                if (var28 != null && (spotK > 31 ? var28.high : var28.low) & 1 << spotK != 0) { var27 = true; } else { var27 = false; }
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
        (switch (inf) { case __ClosureCtx_12410.Ctx(_, __param, _, _): __param; }).playChargeSfx(null, null);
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
        var _tween: Tween = tw2.create_(function(): Dynamic { return (switch (inf) { case __ClosureCtx_12410.Ctx(_, _, _, __param): __param; }).animPositionY; }, function(atk: Dynamic): Void { (switch (inf) { case __ClosureCtx_12410.Ctx(_, _, _, __param): __param; }).animPositionY = cast(atk, Float); }, null, (switch (inf) { case __ClosureCtx_12410.Ctx(_, _, _, __param): __param; }).bodyChargePositionY, TType.TBurnOut, cd * 1000.0);
        (switch (inf) { case __ClosureCtx_12410.Ctx(_, _, _, __param): __param; }).bodyAnimatedY = true;
        (switch (inf) { case __ClosureCtx_12410.Ctx(_, _, _, __param): __param; }).hasCCTarget = false;
    }

    public static function __anon_27491(inf: __ClosureCtx_12410, atk: Float): Void {
        var var6: Bool = (switch (inf) { case __ClosureCtx_12410.Ctx(_, _, __param, _): __param; })[0];
        if (!var6) {
            var chargeF2: Float = (switch (inf) { case __ClosureCtx_12410.Ctx(_, __param, _, _): __param; }).chargeF;
            var var47: Float = (chargeF2 > 0.0 ? (switch (inf) { case __ClosureCtx_12410.Ctx(_, __param, _, _): __param; }).framesToSec((switch (inf) { case __ClosureCtx_12410.Ctx(_, __param, _, _): __param; }).chargeF) : 0.0);
            if (var47 <= 0.32) {
                var var49: Array<Dynamic>;
                var49 = (switch (inf) { case __ClosureCtx_12410.Ctx(_, _, __param, _): __param; });
                var49[0] = true;
                (switch (inf) { case __ClosureCtx_12410.Ctx(_, _, _, __param): __param; })._level.fx.attackAnnounceFree((switch (inf) { case __ClosureCtx_12410.Ctx(_, _, _, __param): __param; }).get_targetSprPosX(), (switch (inf) { case __ClosureCtx_12410.Ctx(_, _, _, __param): __param; }).get_targetSprPosY() - 10.0, null);
            }
        }
        var propsStayDuration: Float = cast((switch (inf) { case __ClosureCtx_12410.Ctx(__param, _, _, _): __param; }).props.stayDuration, Float);
        if (propsStayDuration < atk && !(switch (inf) { case __ClosureCtx_12410.Ctx(_, _, _, __param): __param; }).hasCCTarget) {
            var var21: LevelMap = ((switch (inf) { case __ClosureCtx_12410.Ctx(_, _, _, __param): __param; })._level == null ? null : (switch (inf) { case __ClosureCtx_12410.Ctx(_, _, _, __param): __param; })._level.map);
            var ceilY: Int = var21.getCeilY((switch (inf) { case __ClosureCtx_12410.Ctx(_, _, _, __param): __param; }).cx, (switch (inf) { case __ClosureCtx_12410.Ctx(_, _, _, __param): __param; }).cy, null, null);
            var targetSprPosY: Float = (switch (inf) { case __ClosureCtx_12410.Ctx(_, _, _, __param): __param; }).get_targetSprPosY();
            var var78: en.mob.BoilerRoom = (switch (inf) { case __ClosureCtx_12410.Ctx(_, _, _, __param): __param; });
            var var83: Float = cast((switch (inf) { case __ClosureCtx_12410.Ctx(__param, _, _, _): __param; }).props.height, Float) * 24.0;
            var78.bodyHitPositionY = Math.max((ceilY + 1) * 24, targetSprPosY - var83);
            var cd: Float = (switch (inf) { case __ClosureCtx_12410.Ctx(__param, _, _, _): __param; }).charge - (switch (inf) { case __ClosureCtx_12410.Ctx(__param, _, _, _): __param; }).charge * cast((switch (inf) { case __ClosureCtx_12410.Ctx(__param, _, _, _): __param; }).props.stayDuration, Float);
            var tw2: Tweenie = (switch (inf) { case __ClosureCtx_12410.Ctx(_, _, _, __param): __param; }).tw;
            var _tween: Tween = tw2.create_(function(): Dynamic { return (switch (inf) { case __ClosureCtx_12410.Ctx(_, _, _, __param): __param; }).animPositionY; }, function(atk: Dynamic): Void { (switch (inf) { case __ClosureCtx_12410.Ctx(_, _, _, __param): __param; }).animPositionY = cast(atk, Float); }, null, (switch (inf) { case __ClosureCtx_12410.Ctx(_, _, _, __param): __param; }).bodyHitPositionY, TType.TElasticBoth, cd * 1000.0);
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
        (switch (atk) { case __ClosureCtx_12415.Ctx(__param, _): __param; }).playReleaseSfx(null, null);
        (switch (atk) { case __ClosureCtx_12415.Ctx(_, __param): __param; })._level.viewport.shakeS(0.5, 0.3, 0.3);
        var tw2: Tweenie = (switch (atk) { case __ClosureCtx_12415.Ctx(_, __param): __param; }).tw;
        var _tween: Tween = tw2.create_(function(): Dynamic { return (switch (atk) { case __ClosureCtx_12415.Ctx(_, __param): __param; }).animPositionY; }, function(this_: Dynamic): Void { (switch (atk) { case __ClosureCtx_12415.Ctx(_, __param): __param; }).animPositionY = cast(this_, Float); }, null, ((switch (atk) { case __ClosureCtx_12415.Ctx(_, __param): __param; }).cy + (switch (atk) { case __ClosureCtx_12415.Ctx(_, __param): __param; }).yr) * 24.0 - (switch (atk) { case __ClosureCtx_12415.Ctx(_, __param): __param; }).hei * 0.5, TType.TElasticBoth, 300.0);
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
            (switch (inf) { case __ClosureCtx_12419.Ctx(_, __param): __param; })._level.lAudio.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/enm_staphy_break_wall.wav", hxd.res.Sound); }) : hxd.res.Sound), ((switch (inf) { case __ClosureCtx_12419.Ctx(_, __param): __param; }).cx + (switch (inf) { case __ClosureCtx_12419.Ctx(_, __param): __param; }).xr) * 24.0, ((switch (inf) { case __ClosureCtx_12419.Ctx(_, __param): __param; }).cy + (switch (inf) { case __ClosureCtx_12419.Ctx(_, __param): __param; }).yr) * 24.0 - (switch (inf) { case __ClosureCtx_12419.Ctx(_, __param): __param; }).hei * 0.5, null, null, null);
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
        (switch (arg0) { case __ClosureCtx_12423.Ctx(_, _, __param, _): __param; }).playChargeSfx(null, null);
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
        var _tween: Tween = tw2.create_(function(): Dynamic { return (switch (arg0) { case __ClosureCtx_12423.Ctx(__param, _, _, _): __param; }).animPositionY; }, function(inf: Dynamic): Void { (switch (arg0) { case __ClosureCtx_12423.Ctx(__param, _, _, _): __param; }).animPositionY = cast(inf, Float); }, null, (switch (arg0) { case __ClosureCtx_12423.Ctx(__param, _, _, _): __param; }).bodyChargePositionY, TType.TBurnOut, cd * 1000.0);
        (switch (arg0) { case __ClosureCtx_12423.Ctx(__param, _, _, _): __param; }).bodyAnimatedY = true;
        (switch (arg0) { case __ClosureCtx_12423.Ctx(__param, _, _, _): __param; }).hasCCTarget = false;
    }

    public static function __anon_27503(arg0: __ClosureCtx_12423, inf: Float): Void {
        var var6: Bool = (switch (arg0) { case __ClosureCtx_12423.Ctx(_, _, _, __param): __param; })[0];
        if (!var6) {
            var chargeF2: Float = (switch (arg0) { case __ClosureCtx_12423.Ctx(_, _, __param, _): __param; }).chargeF;
            var var46: Float = (chargeF2 > 0.0 ? (switch (arg0) { case __ClosureCtx_12423.Ctx(_, _, __param, _): __param; }).framesToSec((switch (arg0) { case __ClosureCtx_12423.Ctx(_, _, __param, _): __param; }).chargeF) : 0.0);
            if (var46 <= 0.32) {
                var var48: Array<Dynamic>;
                var48 = (switch (arg0) { case __ClosureCtx_12423.Ctx(_, _, _, __param): __param; });
                var48[0] = true;
                (switch (arg0) { case __ClosureCtx_12423.Ctx(__param, _, _, _): __param; })._level.fx.attackAnnounceFree((switch (arg0) { case __ClosureCtx_12423.Ctx(__param, _, _, _): __param; }).get_targetSprPosX(), (switch (arg0) { case __ClosureCtx_12423.Ctx(__param, _, _, _): __param; }).get_targetSprPosY() - 10.0, null);
            }
        }
        var propsStayDuration: Float = cast((switch (arg0) { case __ClosureCtx_12423.Ctx(_, __param, _, _): __param; }).props.stayDuration, Float);
        if (propsStayDuration < inf && !(switch (arg0) { case __ClosureCtx_12423.Ctx(__param, _, _, _): __param; }).hasCCTarget) {
            var var21: LevelMap = ((switch (arg0) { case __ClosureCtx_12423.Ctx(__param, _, _, _): __param; })._level == null ? null : (switch (arg0) { case __ClosureCtx_12423.Ctx(__param, _, _, _): __param; })._level.map);
            var groundY: Int = var21.getGroundY((switch (arg0) { case __ClosureCtx_12423.Ctx(__param, _, _, _): __param; }).cx, (switch (arg0) { case __ClosureCtx_12423.Ctx(__param, _, _, _): __param; }).cy);
            var targetSprPosY: Float = (switch (arg0) { case __ClosureCtx_12423.Ctx(__param, _, _, _): __param; }).get_targetSprPosY();
            var var75: en.mob.BoilerRoom = (switch (arg0) { case __ClosureCtx_12423.Ctx(__param, _, _, _): __param; });
            var var80: Float = cast((switch (arg0) { case __ClosureCtx_12423.Ctx(_, __param, _, _): __param; }).props.height, Float) * 24.0;
            var75.bodyHitPositionY = Math.min(groundY * 24, targetSprPosY + var80);
            var cd: Float = (switch (arg0) { case __ClosureCtx_12423.Ctx(_, __param, _, _): __param; }).charge - (switch (arg0) { case __ClosureCtx_12423.Ctx(_, __param, _, _): __param; }).charge * cast((switch (arg0) { case __ClosureCtx_12423.Ctx(_, __param, _, _): __param; }).props.stayDuration, Float);
            var tw2: Tweenie = (switch (arg0) { case __ClosureCtx_12423.Ctx(__param, _, _, _): __param; }).tw;
            var _tween: Tween = tw2.create_(function(): Dynamic { return (switch (arg0) { case __ClosureCtx_12423.Ctx(__param, _, _, _): __param; }).animPositionY; }, function(inf: Dynamic): Void { (switch (arg0) { case __ClosureCtx_12423.Ctx(__param, _, _, _): __param; }).animPositionY = cast(inf, Float); }, null, (switch (arg0) { case __ClosureCtx_12423.Ctx(__param, _, _, _): __param; }).bodyHitPositionY, TType.TElasticBoth, cd * 1000.0);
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
        (switch (arg0) { case __ClosureCtx_12428.Ctx(_, __param): __param; }).playReleaseSfx(null, null);
        (switch (arg0) { case __ClosureCtx_12428.Ctx(__param, _): __param; })._level.viewport.shakeS(0.5, 0.3, 0.3);
        var tw2: Tweenie = (switch (arg0) { case __ClosureCtx_12428.Ctx(__param, _): __param; }).tw;
        
        
        
        

        var _tween: Tween = tw2.create_(function(): Dynamic { return (switch (arg0) { case __ClosureCtx_12428.Ctx(__param, _): __param; }).animPositionY; }, function(atk: Dynamic): Void { (switch (arg0) { case __ClosureCtx_12428.Ctx(__param, _): __param; }).animPositionY = cast(atk, Float); }, null, ((switch (arg0) { case __ClosureCtx_12428.Ctx(__param, _): __param; }).cy + (switch (arg0) { case __ClosureCtx_12428.Ctx(__param, _): __param; }).yr) * 24.0 - (switch (arg0) { case __ClosureCtx_12428.Ctx(__param, _): __param; }).hei * 0.5, TType.TElasticBoth, 300.0);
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
            (switch (arg0) { case __ClosureCtx_12432.Ctx(__param, _): __param; })._level.lAudio.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/enm_staphy_break_wall.wav", hxd.res.Sound); }) : hxd.res.Sound), ((switch (arg0) { case __ClosureCtx_12432.Ctx(__param, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_12432.Ctx(__param, _): __param; }).xr) * 24.0, ((switch (arg0) { case __ClosureCtx_12432.Ctx(__param, _): __param; }).cy + (switch (arg0) { case __ClosureCtx_12432.Ctx(__param, _): __param; }).yr) * 24.0 - (switch (arg0) { case __ClosureCtx_12432.Ctx(__param, _): __param; }).hei * 0.5, null, null, null);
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
        (switch (arg0) { case __ClosureCtx_12436.Ctx(_, _, _, __param): __param; }).playChargeSfx(null, null);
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
        var _tween: Tween = tw2.create_(function(): Dynamic { return (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).animPositionX; }, function(inf: Dynamic): Void { (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).animPositionX = cast(inf, Float); }, null, (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).bodyChargePositionX, TType.TBurnOut, cd * 1000.0);
        (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).bodyAnimatedX = true;
        (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).bodyChargePositionY = ((switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).cy + (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).yr) * 24.0 - (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).hei * 0.5 - 24.0;
        (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).animPositionY = ((switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).cy + (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).yr) * 24.0 - (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).hei * 0.5;
        var tw3: Tweenie = (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).tw;
        _tween = tw3.create_(function(): Dynamic { return (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).animPositionY; }, function(inf: Dynamic): Void { (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).animPositionY = cast(inf, Float); }, null, (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).bodyChargePositionY, TType.TBurnOut, cd * 1000.0);
        (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).bodyAnimatedY = true;
        (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).hasCCTarget = false;
    }

    public static function __anon_27518(arg0: __ClosureCtx_12436, inf: Float): Void {
        var var6: Bool = (switch (arg0) { case __ClosureCtx_12436.Ctx(_, _, __param, _): __param; })[0];
        if (!var6) {
            var chargeF2: Float = (switch (arg0) { case __ClosureCtx_12436.Ctx(_, _, _, __param): __param; }).chargeF;
            var var45: Float = (chargeF2 > 0.0 ? (switch (arg0) { case __ClosureCtx_12436.Ctx(_, _, _, __param): __param; }).framesToSec((switch (arg0) { case __ClosureCtx_12436.Ctx(_, _, _, __param): __param; }).chargeF) : 0.0);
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
            var _tween: Tween = tw2.create_(function(): Dynamic { return (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).animPositionX; }, function(inf: Dynamic): Void { (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).animPositionX = cast(inf, Float); }, null, (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).bodyHitPositionX, TType.TElasticBoth, cd * 1000.0);
            var tweenie: Tween = _tween;
            (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).hasCCTarget = true;
            (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).bodyHitPositionY = ((switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).cy + (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).yr) * 24.0 - (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).hei * 0.5;
            var tw3: Tweenie = (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).tw;
            _tween = tw3.create_(function(): Dynamic { return (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).animPositionY; }, function(inf: Dynamic): Void { (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).animPositionY = cast(inf, Float); }, null, (switch (arg0) { case __ClosureCtx_12436.Ctx(__param, _, _, _): __param; }).bodyHitPositionY, TType.TElasticBoth, cd * 1000.0);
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
        (switch (arg0) { case __ClosureCtx_12441.Ctx(_, __param): __param; }).playReleaseSfx(null, null);
        (switch (arg0) { case __ClosureCtx_12441.Ctx(__param, _): __param; })._level.viewport.shakeS(0.5, 0.3, 0.3);
        var currentCX: Int = Std.int((switch (arg0) { case __ClosureCtx_12441.Ctx(__param, _): __param; }).get_targetSprPosX() * 0.041666666666666664);
        var currentCY: Int = Std.int((switch (arg0) { case __ClosureCtx_12441.Ctx(__param, _): __param; }).get_targetSprPosY() * 0.041666666666666664);
        var map2: LevelMap = (switch (arg0) { case __ClosureCtx_12441.Ctx(__param, _): __param; })._level.map;
        var var26: Bool;
        if (!(map2.hasColl(currentCX, currentCY))) {
            var map3: LevelMap = (switch (arg0) { case __ClosureCtx_12441.Ctx(__param, _): __param; })._level.map;
            var26 = map3.hasColl(currentCX, currentCY + 1);
        } else {
            var26 = true;
        }
        if (var26) {
            (switch (arg0) { case __ClosureCtx_12441.Ctx(__param, _): __param; })._level.fx.wood((switch (arg0) { case __ClosureCtx_12441.Ctx(__param, _): __param; }).get_targetSprPosX(), (switch (arg0) { case __ClosureCtx_12441.Ctx(__param, _): __param; }).get_targetSprPosY(), 100, null);
        }
        var tw2: Tweenie = (switch (arg0) { case __ClosureCtx_12441.Ctx(__param, _): __param; }).tw;
        
        
        
        

        var _tween: Tween = tw2.create_(function(): Dynamic { return (switch (arg0) { case __ClosureCtx_12441.Ctx(__param, _): __param; }).animPositionX; }, function(atk: Dynamic): Void { (switch (arg0) { case __ClosureCtx_12441.Ctx(__param, _): __param; }).animPositionX = cast(atk, Float); }, null, ((switch (arg0) { case __ClosureCtx_12441.Ctx(__param, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_12441.Ctx(__param, _): __param; }).xr) * 24.0, TType.TElasticBoth, 300.0);
        var tweenieX: Tween = _tween;
        _tween.onEnd = () -> (switch (arg0) { case __ClosureCtx_12441.Ctx(__param, _): __param; }).bodyAnimatedX = false;
        var tw3: Tweenie = (switch (arg0) { case __ClosureCtx_12441.Ctx(__param, _): __param; }).tw;
        
        
        
        

        _tween = tw3.create_(function(): Dynamic { return (switch (arg0) { case __ClosureCtx_12441.Ctx(__param, _): __param; }).animPositionY; }, function(atk: Dynamic): Void { (switch (arg0) { case __ClosureCtx_12441.Ctx(__param, _): __param; }).animPositionY = cast(atk, Float); }, null, ((switch (arg0) { case __ClosureCtx_12441.Ctx(__param, _): __param; }).cy + (switch (arg0) { case __ClosureCtx_12441.Ctx(__param, _): __param; }).yr) * 24.0 - (switch (arg0) { case __ClosureCtx_12441.Ctx(__param, _): __param; }).hei * 0.5, TType.TElasticBoth, 300.0);
        var tweenieY: Tween = _tween;
        _tween.onEnd = () -> (switch (arg0) { case __ClosureCtx_12441.Ctx(__param, _): __param; }).bodyAnimatedY = false;
    }
}
