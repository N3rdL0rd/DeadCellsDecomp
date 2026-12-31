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

    public var areaVertUp: tool.Area;
    public var areaVertBot: tool.Area;
    public var tentacles: Array<en.mob.AnimatedPaw>;
    public var tentacleCount: Int = 10;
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
    public var inCeiling: Bool = false;
    public var t: Float;
    @:s public var black: Bool;
    public var moveSounds: Array<hxd.res.Sound>;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int, _black: Bool) {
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

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int, _black: Bool): en.mob.BoilerRoom {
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
            var value: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var propsBounceMagnitude: Null<Float> = this._infos.props.bounceMagnitude;
            var t2: Float = this.t;
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            return value + cast(propsBounceMagnitude, Float) * Math.cos(t2 * cast(this._infos.props.bounceFrequence, Float) * 2.0);
        }
        var value2: Float;
        if (!super.hasSkillCharging() && !super.aiLocked() && !this.isCrawling()) {
            value2 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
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
        return value2 + cast(propsBounceMagnitude2, Float) * Math.cos(t3 * cast(this._infos.props.bounceFrequence, Float));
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
        var n: Int = -16777216 | cast(this._infos.props.color, Int);
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        super.setGlowColor(n, -16777216 | cast(this._infos.props.color2, Int), null, null);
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
        var hasColl: Bool;
        var map2: LevelMap = this._level.map;
        var cx2: Int = this.cx;
        var n: Int = this.cy + 1;
        if (map2.hasColl(cx2, n)) {
            var map3: LevelMap = this._level.map;
            var cx3: Int = this.cx;
            var n2: Int = this.cy - 1;
            hasColl = map3.hasColl(cx3, n2);
        } else {
            hasColl = false;
        }
        if (hasColl) {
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
        var n: Null<Int> = 0;
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 0.5;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        if (n == null) {
            n = 0;
        }
        var hSprite: HSprite = new HSprite(get2, "fxEyeGlow", n);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot: SpritePivot = hSprite.pivot;
        pivot.centerFactorX = cast(centerFactorX, Float);
        pivot.centerFactorY = cast(centerFactorY, Float);
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.eye = hSprite;
        var eye2: HSprite = this.eye;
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
        var levelMap: LevelMap = (this._level == null ? null : this._level.map);
        var collision: Int;
        if (x >= 0 && x < levelMap.wid && y >= 0 && y < levelMap.hei) {
            collision = levelMap.collisions[x + y * levelMap.wid];
        } else {
            return false;
        }
        return collision & 64 != 0;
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
        var tentacleCount: Int = this.tentacleCount;
        for (i in 0...tentacleCount) {
            if (this.tentacles[i] != null) {
                this.tentacles[i].dispose();
            }
            this.tentacles[i] = null;
        }
        var path: Array<tool.CPoint> = cast this.path;
        path.splice(0, path.length);
        var eye: HSprite = this.eye;
        if (eye != null && eye.parent != null) {
            eye.parent.removeChild(eye);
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
        var spr: HSprite = this.spr;
        var scaleX: Float = 0.9 + Math.random() * 0.09999999999999998;
        spr.scaleX = scaleX;
        spr.scaleY = scaleX;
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
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("ccTop");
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
                var loop: AnimManager = this.spr.get_anim().play(inf.chargeAnim, null, null).loop(null);
                if (!loop.destroyed && loop.stack.length > 0) {
                    loop.stack[loop.stack.length - 1].speed = cast(inf.chargeAnimSpd, Float);
                }
            }
            atk.playChargeSfx(null, null);
            announced= false;
            var oneWayToDestroyCandidates: Array<en.inter.BreakableOneWay> = this.oneWayToDestroyCandidates;
            oneWayToDestroyCandidates.splice(0, oneWayToDestroyCandidates.length);
            for (entity in this._level.listCurrentQuadElements) {
                var areaVertUp: tool.Area;
                areaVertUp = this.areaVertUp;
                var flag: Bool;
                if(entity.life<=0 || entity.destroyed){flag=false;} else {
                    if (entity.useRectHitbox) {
                        if (areaVertUp.isCircle) {
                            var value: Float;
                            if (areaVertUp.relativeTo == null) {
                                value = areaVertUp.x;
                            } else {
                                var relativeTo2: Entity;
                                relativeTo2 = areaVertUp.relativeTo;
                                value = (relativeTo2.cx + relativeTo2.xr) * 24.0 + areaVertUp.x * areaVertUp.relativeTo.dir;
                            }
                            var flag2: Bool;
                            if (value >= (entity.cx + entity.xr) * 24.0 - entity.radius - areaVertUp.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var value2: Float;
                                if (areaVertUp.relativeTo == null) {
                                    value2 = areaVertUp.x;
                                } else {
                                    var relativeTo3: Entity;
                                    relativeTo3 = areaVertUp.relativeTo;
                                    value2 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + areaVertUp.x * areaVertUp.relativeTo.dir;
                                }
                                flag2 = value2 < (entity.cx + entity.xr) * 24.0 + entity.radius + areaVertUp.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag2 = false;
                            }
                            var flag3: Bool;
                            if (flag2) {
                                var value3: Float;
                                if (areaVertUp.relativeTo == null) {
                                    value3 = areaVertUp.y;
                                } else {
                                    if (areaVertUp.relativeTo.affects[0].length > 0) {
                                        var relativeTo4: Entity;
                                        relativeTo4 = areaVertUp.relativeTo;
                                        value3 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - areaVertUp.relativeTo.hei * 0.5 + areaVertUp.y;
                                    } else {
                                        var relativeTo5: Entity;
                                        relativeTo5 = areaVertUp.relativeTo;
                                        value3 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + areaVertUp.y;
                                    }
                                }
                                flag3 = value3 >= (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5 - entity.hei * 0.5 - areaVertUp.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag3 = false;
                            }
                            if (flag3) {
                                var value4: Float;
                                if (areaVertUp.relativeTo == null) {
                                    value4 = areaVertUp.y;
                                } else {
                                    if (areaVertUp.relativeTo.affects[0].length > 0) {
                                        var relativeTo6: Entity;
                                        relativeTo6 = areaVertUp.relativeTo;
                                        value4 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - areaVertUp.relativeTo.hei * 0.5 + areaVertUp.y;
                                    } else {
                                        var relativeTo7: Entity;
                                        relativeTo7 = areaVertUp.relativeTo;
                                        value4 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + areaVertUp.y;
                                    }
                                }
                                flag = value4 < (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5 + entity.hei * 0.5 + areaVertUp.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag = false;
                            }
                        } else {
                            var value5: Float;
                            if (areaVertUp.relativeTo == null) {
                                value5 = areaVertUp.x;
                            } else {
                                var relativeTo8: Entity;
                                relativeTo8 = areaVertUp.relativeTo;
                                value5 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + areaVertUp.x * areaVertUp.relativeTo.dir;
                            }
                            var flag4: Bool;
                            if (value5 >= (entity.cx + entity.xr) * 24.0 - entity.radius - areaVertUp.widPx * 0.5) {
                                var value7: Float;
                                if (areaVertUp.relativeTo == null) {
                                    value7 = areaVertUp.x;
                                } else {
                                    var relativeTo9: Entity;
                                    relativeTo9 = areaVertUp.relativeTo;
                                    value7 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + areaVertUp.x * areaVertUp.relativeTo.dir;
                                }
                                flag4 = value7 < (entity.cx + entity.xr) * 24.0 + entity.radius + areaVertUp.widPx * 0.5;
                            } else {
                                flag4 = false;
                            }
                            var flag6: Bool;
                            if (flag4) {
                                var value8: Float;
                                if (areaVertUp.relativeTo == null) {
                                    value8 = areaVertUp.y;
                                } else {
                                    if (areaVertUp.relativeTo.affects[0].length > 0) {
                                        var relativeTo10: Entity;
                                        relativeTo10 = areaVertUp.relativeTo;
                                        value8 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - areaVertUp.relativeTo.hei * 0.5 + areaVertUp.y;
                                    } else {
                                        var relativeTo11: Entity;
                                        relativeTo11 = areaVertUp.relativeTo;
                                        value8 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + areaVertUp.y;
                                    }
                                }
                                flag6 = value8 >= (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5 - entity.hei * 0.5 - areaVertUp.heiPx * 0.5;
                            } else {
                                flag6 = false;
                            }
                            if (flag6) {
                                var value9: Float;
                                if (areaVertUp.relativeTo == null) {
                                    value9 = areaVertUp.y;
                                } else {
                                    if (areaVertUp.relativeTo.affects[0].length > 0) {
                                        var relativeTo12: Entity;
                                        relativeTo12 = areaVertUp.relativeTo;
                                        value9 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - areaVertUp.relativeTo.hei * 0.5 + areaVertUp.y;
                                    } else {
                                        var relativeTo13: Entity;
                                        relativeTo13 = areaVertUp.relativeTo;
                                        value9 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + areaVertUp.y;
                                    }
                                }
                                flag = value9 < (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5 + entity.hei * 0.5 + areaVertUp.heiPx * 0.5;
                            } else {
                                flag = false;
                            }
                        }
                    } else {
                        if (areaVertUp.isCircle) {
                            var value10: Float;
                            if (areaVertUp.relativeTo == null) {
                                value10 = areaVertUp.x;
                            } else {
                                var relativeTo14: Entity;
                                relativeTo14 = areaVertUp.relativeTo;
                                value10 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + areaVertUp.x * areaVertUp.relativeTo.dir;
                            }
                            var value11: Float;
                            if (areaVertUp.relativeTo == null) {
                                value11 = areaVertUp.y;
                            } else {
                                if (areaVertUp.relativeTo.affects[0].length > 0) {
                                    var relativeTo15: Entity;
                                    relativeTo15 = areaVertUp.relativeTo;
                                    value11 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - areaVertUp.relativeTo.hei * 0.5 + areaVertUp.y;
                                } else {
                                    var relativeTo16: Entity;
                                    relativeTo16 = areaVertUp.relativeTo;
                                    value11 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + areaVertUp.y;
                                }
                            }
                            var value12: Float;
                            value12 = (entity.cx + entity.xr) * 24.0;
                            var value13: Float;
                            value13 = (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5;
                            flag = (value10 - value12) * (value10 - value12) + (value11 - value13) * (value11 - value13) <= (areaVertUp.widPx / 24.0 * 24.0 * 0.5 + entity.radius) * (areaVertUp.widPx / 24.0 * 24.0 * 0.5 + entity.radius);
                        } else {
                            var value14: Float;
                            if (areaVertUp.relativeTo == null) {
                                value14 = areaVertUp.x;
                            } else {
                                var relativeTo17: Entity;
                                relativeTo17 = areaVertUp.relativeTo;
                                value14 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + areaVertUp.x * areaVertUp.relativeTo.dir;
                            }
                            var flag7: Bool;
                            if ((entity.cx + entity.xr) * 24.0 >= value14 - areaVertUp.widPx * 0.5 - entity.radius * 0.75) {
                                var value15: Float;
                                if (areaVertUp.relativeTo == null) {
                                    value15 = areaVertUp.x;
                                } else {
                                    var relativeTo18: Entity;
                                    relativeTo18 = areaVertUp.relativeTo;
                                    value15 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + areaVertUp.x * areaVertUp.relativeTo.dir;
                                }
                                flag7 = (entity.cx + entity.xr) * 24.0 < value15 + areaVertUp.widPx * 0.5 + entity.radius * 0.75;
                            } else {
                                flag7 = false;
                            }
                            var flag8: Bool;
                            if (flag7) {
                                var value16: Float;
                                if (areaVertUp.relativeTo == null) {
                                    value16 = areaVertUp.y;
                                } else {
                                    if (areaVertUp.relativeTo.affects[0].length > 0) {
                                        var relativeTo19: Entity;
                                        relativeTo19 = areaVertUp.relativeTo;
                                        value16 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - areaVertUp.relativeTo.hei * 0.5 + areaVertUp.y;
                                    } else {
                                        var relativeTo20: Entity;
                                        relativeTo20 = areaVertUp.relativeTo;
                                        value16 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + areaVertUp.y;
                                    }
                                }
                                flag8 = (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5 >= value16 - areaVertUp.heiPx * 0.5 - entity.radius * 0.75;
                            } else {
                                flag8 = false;
                            }
                            if (flag8) {
                                var value17: Float;
                                if (areaVertUp.relativeTo == null) {
                                    value17 = areaVertUp.y;
                                } else {
                                    if (areaVertUp.relativeTo.affects[0].length > 0) {
                                        var relativeTo21: Entity;
                                        relativeTo21 = areaVertUp.relativeTo;
                                        value17 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - areaVertUp.relativeTo.hei * 0.5 + areaVertUp.y;
                                    } else {
                                        var relativeTo22: Entity;
                                        relativeTo22 = areaVertUp.relativeTo;
                                        value17 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + areaVertUp.y;
                                    }
                                }
                                flag = (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5 < value17 + areaVertUp.heiPx * 0.5 + entity.radius * 0.75;
                            } else {
                                flag = false;
                            }
                        }
                    }
                }
                if (flag && Std.is(entity, en.inter.BreakableOneWay)) {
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
        atk.dynOnCharging = function(animPositionY: Float): Void {
            var announced3: Bool = announced;
            if (!announced3) {
                var chargeF2: Float = atk.chargeF;
                var framesToSec2: Float = (chargeF2 > 0.0 ? atk.framesToSec(atk.chargeF) : 0.0);
                if (framesToSec2 <= 0.32) {
                    announced= true;
                    this._level.fx.attackAnnounceFree(this.get_targetSprPosX(), this.get_targetSprPosY() - 10.0, null);
                }
            }
            var propsStayDuration: Float = cast(inf.props.stayDuration, Float);
            if (propsStayDuration < animPositionY && !this.hasCCTarget) {
                var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                var ceilY: Int = levelMap.getCeilY(this.cx, this.cy, null, null);
                var extraY = (ceilY+1)*24; var targetSprPosY: Float = this.get_targetSprPosY();
                var this2: en.mob.BoilerRoom = this;
                this2.bodyHitPositionY = Math.max(extraY, targetSprPosY - cast(inf.props.height,Float)*24.0);
                var cd: Float = inf.charge - inf.charge * cast(inf.props.stayDuration, Float);
                var tw2: Tweenie = this.tw;
                var _tween: Tween = tw2.create_(function(): Dynamic { return this.animPositionY; }, function(animPositionY: Dynamic): Void { this.animPositionY = cast(animPositionY, Float); }, null, this.bodyHitPositionY, TType.TElasticBoth, cd * 1000.0);
                this.hasCCTarget = true;
                this._level.fx.boilerRoomAttackTail(this.get_targetSprPosX(), this.animPositionY, this.get_targetSprPosX(), this.bodyHitPositionY, 9109564);
                if (inf.chargeAnim != null && inf.chargeAnimSpd != null) {
                    var loop: AnimManager;
                    loop = this.spr.get_anim().play(inf.execAnim, null, null).loop(null);
                    if (!loop.destroyed && loop.stack.length > 0) {
                        loop.stack[loop.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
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
                var play: AnimManager = this.spr.get_anim().play(inf.execAnim, null, null);
                if (!play.destroyed && play.stack.length > 0) {
                    play.stack[play.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
                }
            }
            this.lockAiS(inf.lockAiAfter);
            var o: tool.Team.TeamIterator;
            if (this._team == null) {
                o = null;
            } else {
                var team: tool.Team = this._team;
                o = team.opponentsIterator.reset(team);
            }
            while (o.hasNext()) {
                var o1: Entity = o.next();
                var areaVertUp: tool.Area = this.areaVertUp;
                var flag9: Bool;
                if (o1.life > 0 && !o1.destroyed) {
                    if (o1.useRectHitbox) {
                        if (areaVertUp.isCircle) {
                            var value6: Float;
                            if (areaVertUp.relativeTo == null) {
                                value6 = areaVertUp.x;
                            } else {
                                var relativeTo2: Entity = areaVertUp.relativeTo;
                                value6 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + areaVertUp.x * areaVertUp.relativeTo.dir;
                            }
                            var flag5: Bool;
                            if (value6 >= (o1.cx + o1.xr) * 24.0 - o1.radius - areaVertUp.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var value18: Float;
                                if (areaVertUp.relativeTo == null) {
                                    value18 = areaVertUp.x;
                                } else {
                                    var relativeTo3: Entity = areaVertUp.relativeTo;
                                    value18 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + areaVertUp.x * areaVertUp.relativeTo.dir;
                                }
                                flag5 = value18 < (o1.cx + o1.xr) * 24.0 + o1.radius + areaVertUp.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag5 = false;
                            }
                            var flag10: Bool;
                            if (flag5) {
                                var value19: Float;
                                if (areaVertUp.relativeTo == null) {
                                    value19 = areaVertUp.y;
                                } else {
                                    if (areaVertUp.relativeTo.affects[0].length > 0) {
                                        var relativeTo4: Entity = areaVertUp.relativeTo;
                                        value19 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - areaVertUp.relativeTo.hei * 0.5 + areaVertUp.y;
                                    } else {
                                        var relativeTo5: Entity = areaVertUp.relativeTo;
                                        value19 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + areaVertUp.y;
                                    }
                                }
                                flag10 = value19 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - areaVertUp.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag10 = false;
                            }
                            if (flag10) {
                                var value20: Float;
                                if (areaVertUp.relativeTo == null) {
                                    value20 = areaVertUp.y;
                                } else {
                                    if (areaVertUp.relativeTo.affects[0].length > 0) {
                                        var relativeTo6: Entity = areaVertUp.relativeTo;
                                        value20 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - areaVertUp.relativeTo.hei * 0.5 + areaVertUp.y;
                                    } else {
                                        var relativeTo7: Entity = areaVertUp.relativeTo;
                                        value20 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + areaVertUp.y;
                                    }
                                }
                                flag9 = value20 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + areaVertUp.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag9 = false;
                            }
                        } else {
                            var value21: Float;
                            if (areaVertUp.relativeTo == null) {
                                value21 = areaVertUp.x;
                            } else {
                                var relativeTo8: Entity = areaVertUp.relativeTo;
                                value21 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + areaVertUp.x * areaVertUp.relativeTo.dir;
                            }
                            var flag11: Bool;
                            if (value21 >= (o1.cx + o1.xr) * 24.0 - o1.radius - areaVertUp.widPx * 0.5) {
                                var value22: Float;
                                if (areaVertUp.relativeTo == null) {
                                    value22 = areaVertUp.x;
                                } else {
                                    var relativeTo9: Entity = areaVertUp.relativeTo;
                                    value22 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + areaVertUp.x * areaVertUp.relativeTo.dir;
                                }
                                flag11 = value22 < (o1.cx + o1.xr) * 24.0 + o1.radius + areaVertUp.widPx * 0.5;
                            } else {
                                flag11 = false;
                            }
                            var flag12: Bool;
                            if (flag11) {
                                var value23: Float;
                                if (areaVertUp.relativeTo == null) {
                                    value23 = areaVertUp.y;
                                } else {
                                    if (areaVertUp.relativeTo.affects[0].length > 0) {
                                        var relativeTo10: Entity = areaVertUp.relativeTo;
                                        value23 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - areaVertUp.relativeTo.hei * 0.5 + areaVertUp.y;
                                    } else {
                                        var relativeTo11: Entity = areaVertUp.relativeTo;
                                        value23 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + areaVertUp.y;
                                    }
                                }
                                flag12 = value23 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - areaVertUp.heiPx * 0.5;
                            } else {
                                flag12 = false;
                            }
                            if (flag12) {
                                var value24: Float;
                                if (areaVertUp.relativeTo == null) {
                                    value24 = areaVertUp.y;
                                } else {
                                    if (areaVertUp.relativeTo.affects[0].length > 0) {
                                        var relativeTo12: Entity = areaVertUp.relativeTo;
                                        value24 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - areaVertUp.relativeTo.hei * 0.5 + areaVertUp.y;
                                    } else {
                                        var relativeTo13: Entity = areaVertUp.relativeTo;
                                        value24 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + areaVertUp.y;
                                    }
                                }
                                flag9 = value24 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + areaVertUp.heiPx * 0.5;
                            } else {
                                flag9 = false;
                            }
                        }
                    } else {
                        if (areaVertUp.isCircle) {
                            var value25: Float;
                            if (areaVertUp.relativeTo == null) {
                                value25 = areaVertUp.x;
                            } else {
                                var relativeTo14: Entity = areaVertUp.relativeTo;
                                value25 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + areaVertUp.x * areaVertUp.relativeTo.dir;
                            }
                            var value26: Float;
                            if (areaVertUp.relativeTo == null) {
                                value26 = areaVertUp.y;
                            } else {
                                if (areaVertUp.relativeTo.affects[0].length > 0) {
                                    var relativeTo15: Entity = areaVertUp.relativeTo;
                                    value26 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - areaVertUp.relativeTo.hei * 0.5 + areaVertUp.y;
                                } else {
                                    var relativeTo16: Entity = areaVertUp.relativeTo;
                                    value26 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + areaVertUp.y;
                                }
                            }
                            var value27: Float = (o1.cx + o1.xr) * 24.0;
                            var value28: Float = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5;
                            flag9 = (value25 - value27) * (value25 - value27) + (value26 - value28) * (value26 - value28) <= (areaVertUp.widPx / 24.0 * 24.0 * 0.5 + o1.radius) * (areaVertUp.widPx / 24.0 * 24.0 * 0.5 + o1.radius);
                        } else {
                            var value29: Float;
                            if (areaVertUp.relativeTo == null) {
                                value29 = areaVertUp.x;
                            } else {
                                var relativeTo17: Entity = areaVertUp.relativeTo;
                                value29 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + areaVertUp.x * areaVertUp.relativeTo.dir;
                            }
                            var flag13: Bool;
                            if ((o1.cx + o1.xr) * 24.0 >= value29 - areaVertUp.widPx * 0.5 - o1.radius * 0.75) {
                                var value30: Float;
                                if (areaVertUp.relativeTo == null) {
                                    value30 = areaVertUp.x;
                                } else {
                                    var relativeTo18: Entity = areaVertUp.relativeTo;
                                    value30 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + areaVertUp.x * areaVertUp.relativeTo.dir;
                                }
                                flag13 = (o1.cx + o1.xr) * 24.0 < value30 + areaVertUp.widPx * 0.5 + o1.radius * 0.75;
                            } else {
                                flag13 = false;
                            }
                            var flag14: Bool;
                            if (flag13) {
                                var value31: Float;
                                if (areaVertUp.relativeTo == null) {
                                    value31 = areaVertUp.y;
                                } else {
                                    if (areaVertUp.relativeTo.affects[0].length > 0) {
                                        var relativeTo19: Entity = areaVertUp.relativeTo;
                                        value31 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - areaVertUp.relativeTo.hei * 0.5 + areaVertUp.y;
                                    } else {
                                        var relativeTo20: Entity = areaVertUp.relativeTo;
                                        value31 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + areaVertUp.y;
                                    }
                                }
                                flag14 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 >= value31 - areaVertUp.heiPx * 0.5 - o1.radius * 0.75;
                            } else {
                                flag14 = false;
                            }
                            if (flag14) {
                                var value32: Float;
                                if (areaVertUp.relativeTo == null) {
                                    value32 = areaVertUp.y;
                                } else {
                                    if (areaVertUp.relativeTo.affects[0].length > 0) {
                                        var relativeTo21: Entity = areaVertUp.relativeTo;
                                        value32 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - areaVertUp.relativeTo.hei * 0.5 + areaVertUp.y;
                                    } else {
                                        var relativeTo22: Entity = areaVertUp.relativeTo;
                                        value32 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + areaVertUp.y;
                                    }
                                }
                                flag9 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 < value32 + areaVertUp.heiPx * 0.5 + o1.radius * 0.75;
                            } else {
                                flag9 = false;
                            }
                        }
                    }
                } else {
                    flag9 = false;
                }
                if (flag9) {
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
                var oneWayToDestroyCandidates: Array<en.inter.BreakableOneWay> = this.oneWayToDestroyCandidates;
                oneWayToDestroyCandidates.splice(0, oneWayToDestroyCandidates.length);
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
                var loop: AnimManager = this.spr.get_anim().play(inf.chargeAnim, null, null).loop(null);
                if (!loop.destroyed && loop.stack.length > 0) {
                    loop.stack[loop.stack.length - 1].speed = cast(inf.chargeAnimSpd, Float);
                }
            }
            atk2.playChargeSfx(null, null);
            announced1= false;
            var oneWayToDestroyCandidates: Array<en.inter.BreakableOneWay> = this.oneWayToDestroyCandidates;
            oneWayToDestroyCandidates.splice(0, oneWayToDestroyCandidates.length);
            for (entity in this._level.listCurrentQuadElements) {
                var areaVertBot: tool.Area;
                areaVertBot = this.areaVertBot;
                var flag: Bool;
                if(entity.life<=0 || entity.destroyed){flag=false;} else {
                    if (entity.useRectHitbox) {
                        if (areaVertBot.isCircle) {
                            var value: Float;
                            if (areaVertBot.relativeTo == null) {
                                value = areaVertBot.x;
                            } else {
                                var relativeTo2: Entity;
                                relativeTo2 = areaVertBot.relativeTo;
                                value = (relativeTo2.cx + relativeTo2.xr) * 24.0 + areaVertBot.x * areaVertBot.relativeTo.dir;
                            }
                            var flag2: Bool;
                            if (value >= (entity.cx + entity.xr) * 24.0 - entity.radius - areaVertBot.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var value2: Float;
                                if (areaVertBot.relativeTo == null) {
                                    value2 = areaVertBot.x;
                                } else {
                                    var relativeTo3: Entity;
                                    relativeTo3 = areaVertBot.relativeTo;
                                    value2 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + areaVertBot.x * areaVertBot.relativeTo.dir;
                                }
                                flag2 = value2 < (entity.cx + entity.xr) * 24.0 + entity.radius + areaVertBot.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag2 = false;
                            }
                            var flag3: Bool;
                            if (flag2) {
                                var value3: Float;
                                if (areaVertBot.relativeTo == null) {
                                    value3 = areaVertBot.y;
                                } else {
                                    if (areaVertBot.relativeTo.affects[0].length > 0) {
                                        var relativeTo4: Entity;
                                        relativeTo4 = areaVertBot.relativeTo;
                                        value3 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - areaVertBot.relativeTo.hei * 0.5 + areaVertBot.y;
                                    } else {
                                        var relativeTo5: Entity;
                                        relativeTo5 = areaVertBot.relativeTo;
                                        value3 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + areaVertBot.y;
                                    }
                                }
                                flag3 = value3 >= (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5 - entity.hei * 0.5 - areaVertBot.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag3 = false;
                            }
                            if (flag3) {
                                var value4: Float;
                                if (areaVertBot.relativeTo == null) {
                                    value4 = areaVertBot.y;
                                } else {
                                    if (areaVertBot.relativeTo.affects[0].length > 0) {
                                        var relativeTo6: Entity;
                                        relativeTo6 = areaVertBot.relativeTo;
                                        value4 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - areaVertBot.relativeTo.hei * 0.5 + areaVertBot.y;
                                    } else {
                                        var relativeTo7: Entity;
                                        relativeTo7 = areaVertBot.relativeTo;
                                        value4 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + areaVertBot.y;
                                    }
                                }
                                flag = value4 < (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5 + entity.hei * 0.5 + areaVertBot.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag = false;
                            }
                        } else {
                            var value5: Float;
                            if (areaVertBot.relativeTo == null) {
                                value5 = areaVertBot.x;
                            } else {
                                var relativeTo8: Entity;
                                relativeTo8 = areaVertBot.relativeTo;
                                value5 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + areaVertBot.x * areaVertBot.relativeTo.dir;
                            }
                            var flag4: Bool;
                            if (value5 >= (entity.cx + entity.xr) * 24.0 - entity.radius - areaVertBot.widPx * 0.5) {
                                var value7: Float;
                                if (areaVertBot.relativeTo == null) {
                                    value7 = areaVertBot.x;
                                } else {
                                    var relativeTo9: Entity;
                                    relativeTo9 = areaVertBot.relativeTo;
                                    value7 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + areaVertBot.x * areaVertBot.relativeTo.dir;
                                }
                                flag4 = value7 < (entity.cx + entity.xr) * 24.0 + entity.radius + areaVertBot.widPx * 0.5;
                            } else {
                                flag4 = false;
                            }
                            var flag6: Bool;
                            if (flag4) {
                                var value8: Float;
                                if (areaVertBot.relativeTo == null) {
                                    value8 = areaVertBot.y;
                                } else {
                                    if (areaVertBot.relativeTo.affects[0].length > 0) {
                                        var relativeTo10: Entity;
                                        relativeTo10 = areaVertBot.relativeTo;
                                        value8 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - areaVertBot.relativeTo.hei * 0.5 + areaVertBot.y;
                                    } else {
                                        var relativeTo11: Entity;
                                        relativeTo11 = areaVertBot.relativeTo;
                                        value8 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + areaVertBot.y;
                                    }
                                }
                                flag6 = value8 >= (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5 - entity.hei * 0.5 - areaVertBot.heiPx * 0.5;
                            } else {
                                flag6 = false;
                            }
                            if (flag6) {
                                var value9: Float;
                                if (areaVertBot.relativeTo == null) {
                                    value9 = areaVertBot.y;
                                } else {
                                    if (areaVertBot.relativeTo.affects[0].length > 0) {
                                        var relativeTo12: Entity;
                                        relativeTo12 = areaVertBot.relativeTo;
                                        value9 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - areaVertBot.relativeTo.hei * 0.5 + areaVertBot.y;
                                    } else {
                                        var relativeTo13: Entity;
                                        relativeTo13 = areaVertBot.relativeTo;
                                        value9 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + areaVertBot.y;
                                    }
                                }
                                flag = value9 < (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5 + entity.hei * 0.5 + areaVertBot.heiPx * 0.5;
                            } else {
                                flag = false;
                            }
                        }
                    } else {
                        if (areaVertBot.isCircle) {
                            var value10: Float;
                            if (areaVertBot.relativeTo == null) {
                                value10 = areaVertBot.x;
                            } else {
                                var relativeTo14: Entity;
                                relativeTo14 = areaVertBot.relativeTo;
                                value10 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + areaVertBot.x * areaVertBot.relativeTo.dir;
                            }
                            var value11: Float;
                            if (areaVertBot.relativeTo == null) {
                                value11 = areaVertBot.y;
                            } else {
                                if (areaVertBot.relativeTo.affects[0].length > 0) {
                                    var relativeTo15: Entity;
                                    relativeTo15 = areaVertBot.relativeTo;
                                    value11 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - areaVertBot.relativeTo.hei * 0.5 + areaVertBot.y;
                                } else {
                                    var relativeTo16: Entity;
                                    relativeTo16 = areaVertBot.relativeTo;
                                    value11 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + areaVertBot.y;
                                }
                            }
                            var value12: Float;
                            value12 = (entity.cx + entity.xr) * 24.0;
                            var value13: Float;
                            value13 = (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5;
                            flag = (value10 - value12) * (value10 - value12) + (value11 - value13) * (value11 - value13) <= (areaVertBot.widPx / 24.0 * 24.0 * 0.5 + entity.radius) * (areaVertBot.widPx / 24.0 * 24.0 * 0.5 + entity.radius);
                        } else {
                            var value14: Float;
                            if (areaVertBot.relativeTo == null) {
                                value14 = areaVertBot.x;
                            } else {
                                var relativeTo17: Entity;
                                relativeTo17 = areaVertBot.relativeTo;
                                value14 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + areaVertBot.x * areaVertBot.relativeTo.dir;
                            }
                            var flag7: Bool;
                            if ((entity.cx + entity.xr) * 24.0 >= value14 - areaVertBot.widPx * 0.5 - entity.radius * 0.75) {
                                var value15: Float;
                                if (areaVertBot.relativeTo == null) {
                                    value15 = areaVertBot.x;
                                } else {
                                    var relativeTo18: Entity;
                                    relativeTo18 = areaVertBot.relativeTo;
                                    value15 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + areaVertBot.x * areaVertBot.relativeTo.dir;
                                }
                                flag7 = (entity.cx + entity.xr) * 24.0 < value15 + areaVertBot.widPx * 0.5 + entity.radius * 0.75;
                            } else {
                                flag7 = false;
                            }
                            var flag8: Bool;
                            if (flag7) {
                                var value16: Float;
                                if (areaVertBot.relativeTo == null) {
                                    value16 = areaVertBot.y;
                                } else {
                                    if (areaVertBot.relativeTo.affects[0].length > 0) {
                                        var relativeTo19: Entity;
                                        relativeTo19 = areaVertBot.relativeTo;
                                        value16 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - areaVertBot.relativeTo.hei * 0.5 + areaVertBot.y;
                                    } else {
                                        var relativeTo20: Entity;
                                        relativeTo20 = areaVertBot.relativeTo;
                                        value16 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + areaVertBot.y;
                                    }
                                }
                                flag8 = (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5 >= value16 - areaVertBot.heiPx * 0.5 - entity.radius * 0.75;
                            } else {
                                flag8 = false;
                            }
                            if (flag8) {
                                var value17: Float;
                                if (areaVertBot.relativeTo == null) {
                                    value17 = areaVertBot.y;
                                } else {
                                    if (areaVertBot.relativeTo.affects[0].length > 0) {
                                        var relativeTo21: Entity;
                                        relativeTo21 = areaVertBot.relativeTo;
                                        value17 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - areaVertBot.relativeTo.hei * 0.5 + areaVertBot.y;
                                    } else {
                                        var relativeTo22: Entity;
                                        relativeTo22 = areaVertBot.relativeTo;
                                        value17 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + areaVertBot.y;
                                    }
                                }
                                flag = (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5 < value17 + areaVertBot.heiPx * 0.5 + entity.radius * 0.75;
                            } else {
                                flag = false;
                            }
                        }
                    }
                }
                if (flag && Std.is(entity, en.inter.BreakableOneWay)) {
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
        atk2.dynOnCharging = function(animPositionY: Float): Void {
            var announced3: Bool = announced1;
            if (!announced3) {
                var chargeF2: Float = atk2.chargeF;
                var framesToSec3: Float = (chargeF2 > 0.0 ? atk2.framesToSec(atk2.chargeF) : 0.0);
                if (framesToSec3 <= 0.32) {
                    announced1= true;
                    this._level.fx.attackAnnounceFree(this.get_targetSprPosX(), this.get_targetSprPosY() - 10.0, null);
                }
            }
            var propsStayDuration: Float = cast(inf.props.stayDuration, Float);
            if (propsStayDuration < animPositionY && !this.hasCCTarget) {
                var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                var groundY: Int = levelMap.getGroundY(this.cx, this.cy);
                var targetSprPosY: Float = this.get_targetSprPosY();
                var this3: en.mob.BoilerRoom = this;
                var value33: Float = cast(inf.props.height, Float) * 24.0;
                this3.bodyHitPositionY = Math.min(groundY * 24, targetSprPosY + value33);
                var cd: Float = inf.charge - inf.charge * cast(inf.props.stayDuration, Float);
                var tw2: Tweenie = this.tw;
                var _tween: Tween = tw2.create_(function(): Dynamic { return this.animPositionY; }, function(animPositionY: Dynamic): Void { this.animPositionY = cast(animPositionY, Float); }, null, this.bodyHitPositionY, TType.TElasticBoth, cd * 1000.0);
                this.hasCCTarget = true;
                this._level.fx.boilerRoomAttackTail(this.get_targetSprPosX(), this.animPositionY, this.get_targetSprPosX(), this.bodyHitPositionY, 9109564);
                if (inf.chargeAnim != null && inf.chargeAnimSpd != null) {
                    var loop: AnimManager;
                    loop = this.spr.get_anim().play(inf.execAnim, null, null).loop(null);
                    if (!loop.destroyed && loop.stack.length > 0) {
                        loop.stack[loop.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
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
        atk2.dynOnExecute = function(rtLiftedArg: Float): Void {
            if (inf.chargeAnim != null && inf.chargeAnimSpd != null) {
                var play: AnimManager = this.spr.get_anim().play(inf.execAnim, null, null);
                if (!play.destroyed && play.stack.length > 0) {
                    play.stack[play.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
                }
            }
            this.lockAiS(inf.lockAiAfter);
            var oneWayToDestroyCandidatesLength: Int = this.oneWayToDestroyCandidates.length;
            if (oneWayToDestroyCandidatesLength != 0) {
                this._level.lAudio.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/enm_staphy_break_wall.wav", hxd.res.Sound); }) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
                for (e in this.oneWayToDestroyCandidates) {
                    e.kill();
                }
                var oneWayToDestroyCandidates: Array<en.inter.BreakableOneWay> = this.oneWayToDestroyCandidates;
                oneWayToDestroyCandidates.splice(0, oneWayToDestroyCandidates.length);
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
        var inf1: Rows.MobSkillRow = super.getOldSkillInfos("ccBody");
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
                var loop: AnimManager = this.spr.get_anim().play(inf1.chargeAnim, null, null).loop(null);
                if (!loop.destroyed && loop.stack.length > 0) {
                    loop.stack[loop.stack.length - 1].speed = cast(inf1.chargeAnimSpd, Float);
                }
            }
            atk1.playChargeSfx(null, null);
            announced2= false;
            var oneWayToDestroyCandidates: Array<en.inter.BreakableOneWay> = this.oneWayToDestroyCandidates;
            oneWayToDestroyCandidates.splice(0, oneWayToDestroyCandidates.length);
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
            var announced3: Bool = announced2;
            if (!announced3) {
                var chargeF2: Float = atk1.chargeF;
                var framesToSec: Float = (chargeF2 > 0.0 ? atk1.framesToSec(atk1.chargeF) : 0.0);
                if (framesToSec <= 0.32) {
                    announced2= true;
                    this._level.fx.attackAnnounceFree(this.get_targetSprPosX(), this.get_targetSprPosY() - 10.0, null);
                }
            }
            var propsStayDuration: Float = cast(inf1.props.stayDuration, Float);
            if (inf < propsStayDuration) {
                var charge: Float = inf1.charge;
                var propsDelay: Float = cast(inf1.props.delay, Float);
                if (charge * propsDelay < inf) {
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
                    var loop: AnimManager = this.spr.get_anim().play(inf1.execAnim, null, null).loop(null);
                    if (!loop.destroyed && loop.stack.length > 0) {
                        loop.stack[loop.stack.length - 1].speed = cast(inf1.execAnimSpd, Float);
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
            var hasColl: Bool;
            if (!(map2.hasColl(currentCX, currentCY))) {
                var map3: LevelMap = this._level.map;
                hasColl = map3.hasColl(currentCX, currentCY + 1);
            } else {
                hasColl = true;
            }
            if (hasColl) {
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
                var audioTmp = this._level.lAudio;
                var loaderTmp = hxd.Res.get_loader();
                audioTmp.playEventAt((cast loaderTmp.loadCache("sfx/enm/enm_staphy_break_wall.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
                for (e in this.oneWayToDestroyCandidates) {
                    e.kill();
                }
                var oneWayToDestroyCandidates: Array<en.inter.BreakableOneWay> = this.oneWayToDestroyCandidates;
                oneWayToDestroyCandidates.splice(0, oneWayToDestroyCandidates.length);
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
        var runFactor: Null<Float>;
        if (this.aTarget != null) {
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            runFactor = this._infos.props.runFactor;
        } else {
            runFactor = cast 1;
        }
        var runFactor2: Null<Float>;
        if (this.isCrawling()) {
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            runFactor2 = this._infos.props.runFactor;
        } else {
            runFactor2 = cast 1;
        }
        return moveSpeedMul * cast(runFactor, Float) * cast(runFactor2, Float);
    }

    public function isCrawling(): Bool {
        var levelMap: LevelMap = (this._level == null ? null : this._level.map);
        var cx2: Int = this.cx;
        var cy2: Int = this.cy;
        var collision: Int;
        if (cx2 >= 0 && cx2 < levelMap.wid && cy2 >= 0 && cy2 < levelMap.hei) {
            collision = levelMap.collisions[cx2 + cy2 * levelMap.wid];
        } else {
            return false;
        }
        return collision & 64 != 0;
    }

    public override function inDetectArea(e: Entity): Bool {
        var flag: Bool;
        if (!this.black) {
            var roomAt: Room;
            if (this._level == null) {
                roomAt = null;
            } else {
                var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                roomAt = levelMap.getRoomAt(this.cx, this.cy);
            }
            if (roomAt != null) {
                var roomAt2: Room;
                if (e._level == null) {
                    roomAt2 = null;
                } else {
                    var levelMap2: LevelMap = (e._level == null ? null : e._level.map);
                    roomAt2 = levelMap2.getRoomAt(e.cx, e.cy);
                }
                if (roomAt2 != null) {
                    var n: Int;
                    if (this._level == null) {
                        n = -1;
                    } else {
                        var levelMap3: LevelMap = (this._level == null ? null : this._level.map);
                        var cx2: Int;
                        cx2 = this.cx;
                        var cy2: Int;
                        cy2 = this.cy;
                        var cellToRoom: Int = (cx2 >= 0 && cx2 < levelMap3.wid && cy2 >= 0 && cy2 < levelMap3.hei ? levelMap3.cellToRoom[cx2 + cy2 * levelMap3.wid] : -1);
                        n = cellToRoom;
                    }
                    var n2: Int;
                    if (e._level == null) {
                        n2 = -1;
                    } else {
                        var levelMap4: LevelMap = (e._level == null ? null : e._level.map);
                        var eCx: Int;
                        eCx = e.cx;
                        var eCy: Int;
                        eCy = e.cy;
                        var cellToRoom2: Int = (eCx >= 0 && eCx < levelMap4.wid && eCy >= 0 && eCy < levelMap4.hei ? levelMap4.cellToRoom[eCx + eCy * levelMap4.wid] : -1);
                        n2 = cellToRoom2;
                    }
                    flag = n == n2 || (this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)).isConnected((e._level == null ? null : (e._level == null ? null : e._level.map).getRoomAt(e.cx, e.cy)));
                } else {
                    flag = false;
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        var value: Float;
        if (flag) {
            if (e == null) {
                value = 99999.0;
            } else {
                var value2: Float;
                if (e == null) {
                    value2 = 99999.0;
                } else {
                    var roundtripScale:Float = 0.020833333333333332;
                    var value3: Float;
                    value3 = this.cx + this.xr - (e.cx + e.xr);
                    var value4: Float;
                    value4 = this.cy + this.yr - roundtripScale * this.hei - (e.cy + e.yr - roundtripScale * e.hei);
                    value2 = value3 * value3 + value4 * value4;
                }
                value = Math.sqrt(value2);
            }

        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        return value <= (cast 15) * cast(this._infos.props.range, Float);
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
            var n: Int = Std.int(Math.abs(this.cx - this.aTarget.cx));
            var n2: Int = Std.int(Math.abs(cy2 - aTargetCy));
            var n3: Int = (n != 0 && n2 != 0 ? Std.int(10.0 * Math.sqrt(n * n + n2 * n2)) : 10 * (n + n2));
            if (n3 > 250) {
                tool.BoilerRoomNavigation.instance.cancelPathRequest(this);
                var path: Array<tool.CPoint>;
                path = cast this.path;
                path.splice(0, path.length);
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
                var team: tool.Team;
                team = this._team;
                o = team.opponentsIterator.reset(team);
            }
            while (o.hasNext()) {
                var o1: Entity;
                o1 = o.next();
                var inSanctuaryRoom: Bool;
                inSanctuaryRoom = o1.inSanctuaryRoom(this);
                if (inSanctuaryRoom) {
                    var roomAt: Room;
                    if (this._level == null) {
                        roomAt = null;
                    } else {
                        var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                        roomAt = levelMap.getRoomAt(this.cx, this.cy);
                    }
                    var roomAt2: Room;
                    if (o1._level == null) {
                        roomAt2 = null;
                    } else {
                        var levelMap2: LevelMap = (o1._level == null ? null : o1._level.map);
                        roomAt2 = levelMap2.getRoomAt(o1.cx, o1.cy);
                    }
                    if (roomAt != roomAt2) {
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
                    var flag: Bool;
                    if (isReady2) {
                        var areaVertUp: tool.Area;
                        areaVertUp = this.areaVertUp;
                        if (o1.life > 0 && !o1.destroyed) {
                            if (o1.useRectHitbox) {
                                if (areaVertUp.isCircle) {
                                    var value: Float;
                                    if (areaVertUp.relativeTo == null) {
                                        value = areaVertUp.x;
                                    } else {
                                        var relativeTo3: Entity;
                                        relativeTo3 = areaVertUp.relativeTo;
                                        var cx2: Int;
                                        cx2 = relativeTo3.cx;
                                        var cx3: Float;
                                        cx3 = relativeTo3.cx;
                                        var xr2: Float;
                                        xr2 = relativeTo3.xr;
                                        var value2: Float;
                                        value2 = (cx3 + relativeTo3.xr) * 24.0;
                                        var relativeTo2: Entity;
                                        relativeTo2 = areaVertUp.relativeTo;
                                        value = value2 + areaVertUp.x * areaVertUp.relativeTo.dir;
                                    }
                                    var o1Cx: Int;
                                    o1Cx = o1.cx;
                                    var o1Cx2: Float;
                                    o1Cx2 = o1.cx;
                                    var o1Xr: Float;
                                    o1Xr = o1.xr;
                                    var value3: Float;
                                    value3 = (o1Cx2 + o1.xr) * 24.0;
                                    var o1Radius: Float;
                                    o1Radius = o1.radius;
                                    var value4: Float;
                                    value4 = value3 - o1.radius;
                                    var widPx2: Float;
                                    widPx2 = areaVertUp.widPx;
                                    var flag2: Bool;
                                    if (value >= value4 - areaVertUp.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                        var value5: Float;
                                        if (areaVertUp.relativeTo == null) {
                                            value5 = areaVertUp.x;
                                        } else {
                                            var relativeTo4: Entity;
                                            relativeTo4 = areaVertUp.relativeTo;
                                            var cx4: Int;
                                            cx4 = relativeTo4.cx;
                                            var cx5: Float;
                                            cx5 = relativeTo4.cx;
                                            var xr3: Float;
                                            xr3 = relativeTo4.xr;
                                            var value6: Float;
                                            value6 = (cx5 + relativeTo4.xr) * 24.0;
                                            var relativeTo5: Entity;
                                            relativeTo5 = areaVertUp.relativeTo;
                                            value5 = value6 + areaVertUp.x * areaVertUp.relativeTo.dir;
                                        }
                                        var o1Cx3: Int;
                                        o1Cx3 = o1.cx;
                                        var o1Cx4: Float;
                                        o1Cx4 = o1.cx;
                                        var o1Xr2: Float;
                                        o1Xr2 = o1.xr;
                                        var value7: Float;
                                        value7 = (o1Cx4 + o1.xr) * 24.0;
                                        var o1Radius2: Float;
                                        o1Radius2 = o1.radius;
                                        var value8: Float;
                                        value8 = value7 + o1.radius;
                                        var widPx3: Float;
                                        widPx3 = areaVertUp.widPx;
                                        flag2 = value5 < value8 + areaVertUp.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                    } else {
                                        flag2 = false;
                                    }
                                    var flag3: Bool;
                                    if (flag2) {
                                        var value9: Float;
                                        if (areaVertUp.relativeTo == null) {
                                            value9 = areaVertUp.y;
                                        } else {
                                            var relativeTo6: Entity;
                                            relativeTo6 = areaVertUp.relativeTo;
                                            if (areaVertUp.relativeTo.affects[0].length > 0) {
                                                var relativeTo7: Entity;
                                                relativeTo7 = areaVertUp.relativeTo;
                                                var cy3: Int;
                                                cy3 = relativeTo7.cy;
                                                var cy4: Float;
                                                cy4 = relativeTo7.cy;
                                                var yr2: Float;
                                                yr2 = relativeTo7.yr;
                                                var value10: Float;
                                                value10 = (cy4 + relativeTo7.yr) * 24.0;
                                                var relativeTo8: Entity;
                                                relativeTo8 = areaVertUp.relativeTo;
                                                value9 = value10 - areaVertUp.relativeTo.hei * 0.5 + areaVertUp.y;
                                            } else {
                                                var relativeTo9: Entity;
                                                relativeTo9 = areaVertUp.relativeTo;
                                                var cy5: Int;
                                                cy5 = relativeTo9.cy;
                                                var cy6: Float;
                                                cy6 = relativeTo9.cy;
                                                var yr3: Float;
                                                yr3 = relativeTo9.yr;
                                                var value11: Float;
                                                value11 = (cy6 + relativeTo9.yr) * 24.0;
                                                var hei2: Float;
                                                hei2 = relativeTo9.hei;
                                                value9 = value11 - relativeTo9.hei * 0.5 + areaVertUp.y;
                                            }
                                        }
                                        var o1Cy: Int;
                                        o1Cy = o1.cy;
                                        var o1Cy2: Float;
                                        o1Cy2 = o1.cy;
                                        var o1Yr: Float;
                                        o1Yr = o1.yr;
                                        var value12: Float;
                                        value12 = (o1Cy2 + o1.yr) * 24.0;
                                        var o1Hei: Float;
                                        o1Hei = o1.hei;
                                        var value13: Float;
                                        value13 = value12 - o1.hei * 0.5;
                                        var o1Hei2: Float;
                                        o1Hei2 = o1.hei;
                                        var value14: Float;
                                        value14 = value13 - o1.hei * 0.5;
                                        var widPx4: Float;
                                        widPx4 = areaVertUp.widPx;
                                        flag3 = value9 >= value14 - areaVertUp.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                    } else {
                                        flag3 = false;
                                    }
                                    if (flag3) {
                                        var value15: Float;
                                        if (areaVertUp.relativeTo == null) {
                                            value15 = areaVertUp.y;
                                        } else {
                                            var relativeTo10: Entity;
                                            relativeTo10 = areaVertUp.relativeTo;
                                            if (areaVertUp.relativeTo.affects[0].length > 0) {
                                                var relativeTo11: Entity;
                                                relativeTo11 = areaVertUp.relativeTo;
                                                var cy7: Int;
                                                cy7 = relativeTo11.cy;
                                                var cy8: Float;
                                                cy8 = relativeTo11.cy;
                                                var yr4: Float;
                                                yr4 = relativeTo11.yr;
                                                var value16: Float;
                                                value16 = (cy8 + relativeTo11.yr) * 24.0;
                                                var relativeTo12: Entity;
                                                relativeTo12 = areaVertUp.relativeTo;
                                                value15 = value16 - areaVertUp.relativeTo.hei * 0.5 + areaVertUp.y;
                                            } else {
                                                var relativeTo13: Entity;
                                                relativeTo13 = areaVertUp.relativeTo;
                                                var cy9: Int;
                                                cy9 = relativeTo13.cy;
                                                var cy10: Float;
                                                cy10 = relativeTo13.cy;
                                                var yr5: Float;
                                                yr5 = relativeTo13.yr;
                                                var value17: Float;
                                                value17 = (cy10 + relativeTo13.yr) * 24.0;
                                                var hei3: Float;
                                                hei3 = relativeTo13.hei;
                                                value15 = value17 - relativeTo13.hei * 0.5 + areaVertUp.y;
                                            }
                                        }
                                        var o1Cy3: Int;
                                        o1Cy3 = o1.cy;
                                        var o1Cy4: Float;
                                        o1Cy4 = o1.cy;
                                        var o1Yr2: Float;
                                        o1Yr2 = o1.yr;
                                        var value18: Float;
                                        value18 = (o1Cy4 + o1.yr) * 24.0;
                                        var o1Hei3: Float;
                                        o1Hei3 = o1.hei;
                                        var value19: Float;
                                        value19 = value18 - o1.hei * 0.5;
                                        var o1Hei4: Float;
                                        o1Hei4 = o1.hei;
                                        var value20: Float;
                                        value20 = value19 + o1.hei * 0.5;
                                        var widPx5: Float;
                                        widPx5 = areaVertUp.widPx;
                                        flag = value15 < value20 + areaVertUp.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                    } else {
                                        flag = false;
                                    }
                                } else {
                                    var value21: Float;
                                    if (areaVertUp.relativeTo == null) {
                                        value21 = areaVertUp.x;
                                    } else {
                                        var relativeTo14: Entity;
                                        relativeTo14 = areaVertUp.relativeTo;
                                        var cx6: Int;
                                        cx6 = relativeTo14.cx;
                                        var cx7: Float;
                                        cx7 = relativeTo14.cx;
                                        var xr4: Float;
                                        xr4 = relativeTo14.xr;
                                        var value22: Float;
                                        value22 = (cx7 + relativeTo14.xr) * 24.0;
                                        var relativeTo15: Entity;
                                        relativeTo15 = areaVertUp.relativeTo;
                                        value21 = value22 + areaVertUp.x * areaVertUp.relativeTo.dir;
                                    }
                                    var o1Cx5: Int;
                                    o1Cx5 = o1.cx;
                                    var o1Cx6: Float;
                                    o1Cx6 = o1.cx;
                                    var o1Xr3: Float;
                                    o1Xr3 = o1.xr;
                                    var value23: Float;
                                    value23 = (o1Cx6 + o1.xr) * 24.0;
                                    var o1Radius3: Float;
                                    o1Radius3 = o1.radius;
                                    var value24: Float;
                                    value24 = value23 - o1.radius;
                                    var widPx6: Float;
                                    widPx6 = areaVertUp.widPx;
                                    var flag4: Bool;
                                    if (value21 >= value24 - areaVertUp.widPx * 0.5) {
                                        var value25: Float;
                                        if (areaVertUp.relativeTo == null) {
                                            value25 = areaVertUp.x;
                                        } else {
                                            var relativeTo16: Entity;
                                            relativeTo16 = areaVertUp.relativeTo;
                                            var cx8: Int;
                                            cx8 = relativeTo16.cx;
                                            var cx9: Float;
                                            cx9 = relativeTo16.cx;
                                            var xr5: Float;
                                            xr5 = relativeTo16.xr;
                                            var value26: Float;
                                            value26 = (cx9 + relativeTo16.xr) * 24.0;
                                            var relativeTo17: Entity;
                                            relativeTo17 = areaVertUp.relativeTo;
                                            value25 = value26 + areaVertUp.x * areaVertUp.relativeTo.dir;
                                        }
                                        var o1Cx7: Int;
                                        o1Cx7 = o1.cx;
                                        var o1Cx8: Float;
                                        o1Cx8 = o1.cx;
                                        var o1Xr4: Float;
                                        o1Xr4 = o1.xr;
                                        var value27: Float;
                                        value27 = (o1Cx8 + o1.xr) * 24.0;
                                        var o1Radius4: Float;
                                        o1Radius4 = o1.radius;
                                        var value28: Float;
                                        value28 = value27 + o1.radius;
                                        var widPx7: Float;
                                        widPx7 = areaVertUp.widPx;
                                        flag4 = value25 < value28 + areaVertUp.widPx * 0.5;
                                    } else {
                                        flag4 = false;
                                    }
                                    var flag5: Bool;
                                    if (flag4) {
                                        var value29: Float;
                                        if (areaVertUp.relativeTo == null) {
                                            value29 = areaVertUp.y;
                                        } else {
                                            var relativeTo18: Entity;
                                            relativeTo18 = areaVertUp.relativeTo;
                                            if (areaVertUp.relativeTo.affects[0].length > 0) {
                                                var relativeTo19: Entity;
                                                relativeTo19 = areaVertUp.relativeTo;
                                                var cy11: Int;
                                                cy11 = relativeTo19.cy;
                                                var cy12: Float;
                                                cy12 = relativeTo19.cy;
                                                var yr6: Float;
                                                yr6 = relativeTo19.yr;
                                                var value30: Float;
                                                value30 = (cy12 + relativeTo19.yr) * 24.0;
                                                var relativeTo20: Entity;
                                                relativeTo20 = areaVertUp.relativeTo;
                                                value29 = value30 - areaVertUp.relativeTo.hei * 0.5 + areaVertUp.y;
                                            } else {
                                                var relativeTo21: Entity;
                                                relativeTo21 = areaVertUp.relativeTo;
                                                var cy13: Int;
                                                cy13 = relativeTo21.cy;
                                                var cy14: Float;
                                                cy14 = relativeTo21.cy;
                                                var yr7: Float;
                                                yr7 = relativeTo21.yr;
                                                var value31: Float;
                                                value31 = (cy14 + relativeTo21.yr) * 24.0;
                                                var hei4: Float;
                                                hei4 = relativeTo21.hei;
                                                value29 = value31 - relativeTo21.hei * 0.5 + areaVertUp.y;
                                            }
                                        }
                                        var o1Cy5: Int;
                                        o1Cy5 = o1.cy;
                                        var o1Cy6: Float;
                                        o1Cy6 = o1.cy;
                                        var o1Yr3: Float;
                                        o1Yr3 = o1.yr;
                                        var value32: Float;
                                        value32 = (o1Cy6 + o1.yr) * 24.0;
                                        var o1Hei5: Float;
                                        o1Hei5 = o1.hei;
                                        var value33: Float;
                                        value33 = value32 - o1.hei * 0.5;
                                        var o1Hei6: Float;
                                        o1Hei6 = o1.hei;
                                        var value34: Float;
                                        value34 = value33 - o1.hei * 0.5;
                                        var heiPx2: Float;
                                        heiPx2 = areaVertUp.heiPx;
                                        flag5 = value29 >= value34 - areaVertUp.heiPx * 0.5;
                                    } else {
                                        flag5 = false;
                                    }
                                    if (flag5) {
                                        var value35: Float;
                                        if (areaVertUp.relativeTo == null) {
                                            value35 = areaVertUp.y;
                                        } else {
                                            var relativeTo22: Entity;
                                            relativeTo22 = areaVertUp.relativeTo;
                                            if (areaVertUp.relativeTo.affects[0].length > 0) {
                                                var relativeTo23: Entity;
                                                relativeTo23 = areaVertUp.relativeTo;
                                                var cy15: Int;
                                                cy15 = relativeTo23.cy;
                                                var cy16: Float;
                                                cy16 = relativeTo23.cy;
                                                var yr8: Float;
                                                yr8 = relativeTo23.yr;
                                                var value36: Float;
                                                value36 = (cy16 + relativeTo23.yr) * 24.0;
                                                var relativeTo24: Entity;
                                                relativeTo24 = areaVertUp.relativeTo;
                                                value35 = value36 - areaVertUp.relativeTo.hei * 0.5 + areaVertUp.y;
                                            } else {
                                                var relativeTo25: Entity;
                                                relativeTo25 = areaVertUp.relativeTo;
                                                var cy17: Int;
                                                cy17 = relativeTo25.cy;
                                                var cy18: Float;
                                                cy18 = relativeTo25.cy;
                                                var yr9: Float;
                                                yr9 = relativeTo25.yr;
                                                var value37: Float;
                                                value37 = (cy18 + relativeTo25.yr) * 24.0;
                                                var hei5: Float;
                                                hei5 = relativeTo25.hei;
                                                value35 = value37 - relativeTo25.hei * 0.5 + areaVertUp.y;
                                            }
                                        }
                                        var o1Cy7: Int;
                                        o1Cy7 = o1.cy;
                                        var o1Cy8: Float;
                                        o1Cy8 = o1.cy;
                                        var o1Yr4: Float;
                                        o1Yr4 = o1.yr;
                                        var value38: Float;
                                        value38 = (o1Cy8 + o1.yr) * 24.0;
                                        var o1Hei7: Float;
                                        o1Hei7 = o1.hei;
                                        var value39: Float;
                                        value39 = value38 - o1.hei * 0.5;
                                        var o1Hei8: Float;
                                        o1Hei8 = o1.hei;
                                        var value40: Float;
                                        value40 = value39 + o1.hei * 0.5;
                                        var heiPx3: Float;
                                        heiPx3 = areaVertUp.heiPx;
                                        flag = value35 < value40 + areaVertUp.heiPx * 0.5;
                                    } else {
                                        flag = false;
                                    }
                                }
                            } else {
                                if (areaVertUp.isCircle) {
                                    var value41: Float;
                                    if (areaVertUp.relativeTo == null) {
                                        value41 = areaVertUp.x;
                                    } else {
                                        var relativeTo26: Entity;
                                        relativeTo26 = areaVertUp.relativeTo;
                                        var cx10: Int;
                                        cx10 = relativeTo26.cx;
                                        var cx11: Float;
                                        cx11 = relativeTo26.cx;
                                        var xr6: Float;
                                        xr6 = relativeTo26.xr;
                                        var value42: Float;
                                        value42 = cx11 + relativeTo26.xr;
                                        var relativeTo27: Entity;
                                        relativeTo27 = areaVertUp.relativeTo;
                                        value41 = value42 * 24.0 + areaVertUp.x * areaVertUp.relativeTo.dir;
                                    }
                                    var value43: Float;
                                    if (areaVertUp.relativeTo == null) {
                                        value43 = areaVertUp.y;
                                    } else {
                                        var relativeTo28: Entity;
                                        relativeTo28 = areaVertUp.relativeTo;
                                        if (areaVertUp.relativeTo.affects[0].length > 0) {
                                            var relativeTo29: Entity;
                                            relativeTo29 = areaVertUp.relativeTo;
                                            var cy19: Int;
                                            cy19 = relativeTo29.cy;
                                            var cy20: Float;
                                            cy20 = relativeTo29.cy;
                                            var yr10: Float;
                                            yr10 = relativeTo29.yr;
                                            var value44: Float;
                                            value44 = cy20 + relativeTo29.yr;
                                            var relativeTo30: Entity;
                                            relativeTo30 = areaVertUp.relativeTo;
                                            value43 = value44 * 24.0 - areaVertUp.relativeTo.hei * 0.5 + areaVertUp.y;
                                        } else {
                                            var relativeTo31: Entity;
                                            relativeTo31 = areaVertUp.relativeTo;
                                            var cy21: Int;
                                            cy21 = relativeTo31.cy;
                                            var cy22: Float;
                                            cy22 = relativeTo31.cy;
                                            var yr11: Float;
                                            yr11 = relativeTo31.yr;
                                            var value45: Float;
                                            value45 = cy22 + relativeTo31.yr;
                                            var hei6: Float;
                                            hei6 = relativeTo31.hei;
                                            value43 = value45 * 24.0 - relativeTo31.hei * 0.5 + areaVertUp.y;
                                        }
                                    }
                                    var o1Cx9: Int;
                                    o1Cx9 = o1.cx;
                                    var o1Cx10: Float;
                                    o1Cx10 = o1.cx;
                                    var o1Xr5: Float;
                                    o1Xr5 = o1.xr;
                                    var value46: Float;
                                    value46 = (o1Cx10 + o1.xr) * 24.0;
                                    var o1Cy9: Int;
                                    o1Cy9 = o1.cy;
                                    var o1Cy10: Float;
                                    o1Cy10 = o1.cy;
                                    var o1Yr5: Float;
                                    o1Yr5 = o1.yr;
                                    var value47: Float;
                                    value47 = (o1Cy10 + o1.yr) * 24.0;
                                    var o1Hei9: Float;
                                    o1Hei9 = o1.hei;
                                    var value48: Float;
                                    value48 = value47 - o1.hei * 0.5;
                                    var widPx8: Float;
                                    widPx8 = areaVertUp.widPx;
                                    var value49: Float;
                                    value49 = areaVertUp.widPx / 24.0 * 24.0 * 0.5;
                                    var o1Radius5: Float;
                                    o1Radius5 = o1.radius;
                                    var value50: Float;
                                    value50 = value49 + o1.radius;
                                    var widPx9: Float;
                                    widPx9 = areaVertUp.widPx;
                                    var value51: Float;
                                    value51 = areaVertUp.widPx / 24.0;
                                    var o1Radius6: Float;
                                    o1Radius6 = o1.radius;
                                    flag = (value41 - value46) * (value41 - value46) + (value43 - value48) * (value43 - value48) <= value50 * (value51 * 24.0 * 0.5 + o1.radius);
                                } else {
                                    var value52: Float;
                                    if (areaVertUp.relativeTo == null) {
                                        value52 = areaVertUp.x;
                                    } else {
                                        var relativeTo32: Entity;
                                        relativeTo32 = areaVertUp.relativeTo;
                                        var cx12: Int;
                                        cx12 = relativeTo32.cx;
                                        var cx13: Float;
                                        cx13 = relativeTo32.cx;
                                        var xr7: Float;
                                        xr7 = relativeTo32.xr;
                                        var value53: Float;
                                        value53 = cx13 + relativeTo32.xr;
                                        var relativeTo33: Entity;
                                        relativeTo33 = areaVertUp.relativeTo;
                                        value52 = value53 * 24.0 + areaVertUp.x * areaVertUp.relativeTo.dir;
                                    }
                                    var o1Cx11: Int;
                                    o1Cx11 = o1.cx;
                                    var o1Cx12: Float;
                                    o1Cx12 = o1.cx;
                                    var o1Xr6: Float;
                                    o1Xr6 = o1.xr;
                                    var value54: Float;
                                    value54 = (o1Cx12 + o1.xr) * 24.0;
                                    var widPx10: Float;
                                    widPx10 = areaVertUp.widPx;
                                    var value55: Float;
                                    value55 = value52 - areaVertUp.widPx * 0.5;
                                    var o1Radius7: Float;
                                    o1Radius7 = o1.radius;
                                    var flag6: Bool;
                                    if (value54 >= value55 - o1.radius * 0.75) {
                                        var value56: Float;
                                        if (areaVertUp.relativeTo == null) {
                                            value56 = areaVertUp.x;
                                        } else {
                                            var relativeTo34: Entity;
                                            relativeTo34 = areaVertUp.relativeTo;
                                            var cx14: Int;
                                            cx14 = relativeTo34.cx;
                                            var cx15: Float;
                                            cx15 = relativeTo34.cx;
                                            var xr8: Float;
                                            xr8 = relativeTo34.xr;
                                            var value57: Float;
                                            value57 = cx15 + relativeTo34.xr;
                                            var relativeTo35: Entity;
                                            relativeTo35 = areaVertUp.relativeTo;
                                            value56 = value57 * 24.0 + areaVertUp.x * areaVertUp.relativeTo.dir;
                                        }
                                        var o1Cx13: Int;
                                        o1Cx13 = o1.cx;
                                        var o1Cx14: Float;
                                        o1Cx14 = o1.cx;
                                        var o1Xr7: Float;
                                        o1Xr7 = o1.xr;
                                        var value58: Float;
                                        value58 = o1Cx14 + o1.xr;
                                        var widPx11: Float;
                                        widPx11 = areaVertUp.widPx;
                                        var value59: Float;
                                        value59 = value56 + areaVertUp.widPx * 0.5;
                                        var o1Radius8: Float;
                                        o1Radius8 = o1.radius;
                                        flag6 = value58 * 24.0 < value59 + o1.radius * 0.75;
                                    } else {
                                        flag6 = false;
                                    }
                                    var flag7: Bool;
                                    if (flag6) {
                                        var value60: Float;
                                        if (areaVertUp.relativeTo == null) {
                                            value60 = areaVertUp.y;
                                        } else {
                                            var relativeTo36: Entity;
                                            relativeTo36 = areaVertUp.relativeTo;
                                            if (areaVertUp.relativeTo.affects[0].length > 0) {
                                                var relativeTo37: Entity;
                                                relativeTo37 = areaVertUp.relativeTo;
                                                var cy23: Int;
                                                cy23 = relativeTo37.cy;
                                                var cy24: Float;
                                                cy24 = relativeTo37.cy;
                                                var yr12: Float;
                                                yr12 = relativeTo37.yr;
                                                var value61: Float;
                                                value61 = cy24 + relativeTo37.yr;
                                                var relativeTo38: Entity;
                                                relativeTo38 = areaVertUp.relativeTo;
                                                value60 = value61 * 24.0 - areaVertUp.relativeTo.hei * 0.5 + areaVertUp.y;
                                            } else {
                                                var relativeTo39: Entity;
                                                relativeTo39 = areaVertUp.relativeTo;
                                                var cy25: Int;
                                                cy25 = relativeTo39.cy;
                                                var cy26: Float;
                                                cy26 = relativeTo39.cy;
                                                var yr13: Float;
                                                yr13 = relativeTo39.yr;
                                                var value62: Float;
                                                value62 = cy26 + relativeTo39.yr;
                                                var hei7: Float;
                                                hei7 = relativeTo39.hei;
                                                value60 = value62 * 24.0 - relativeTo39.hei * 0.5 + areaVertUp.y;
                                            }
                                        }
                                        var o1Cy11: Int;
                                        o1Cy11 = o1.cy;
                                        var o1Cy12: Float;
                                        o1Cy12 = o1.cy;
                                        var o1Yr6: Float;
                                        o1Yr6 = o1.yr;
                                        var value63: Float;
                                        value63 = (o1Cy12 + o1.yr) * 24.0;
                                        var o1Hei10: Float;
                                        o1Hei10 = o1.hei;
                                        var value64: Float;
                                        value64 = value63 - o1.hei * 0.5;
                                        var heiPx4: Float;
                                        heiPx4 = areaVertUp.heiPx;
                                        var value65: Float;
                                        value65 = value60 - areaVertUp.heiPx * 0.5;
                                        var o1Radius9: Float;
                                        o1Radius9 = o1.radius;
                                        flag7 = value64 >= value65 - o1.radius * 0.75;
                                    } else {
                                        flag7 = false;
                                    }
                                    if (flag7) {
                                        var value66: Float;
                                        if (areaVertUp.relativeTo == null) {
                                            value66 = areaVertUp.y;
                                        } else {
                                            var relativeTo40: Entity;
                                            relativeTo40 = areaVertUp.relativeTo;
                                            if (areaVertUp.relativeTo.affects[0].length > 0) {
                                                var relativeTo41: Entity;
                                                relativeTo41 = areaVertUp.relativeTo;
                                                var cy27: Int;
                                                cy27 = relativeTo41.cy;
                                                var cy28: Float;
                                                cy28 = relativeTo41.cy;
                                                var yr14: Float;
                                                yr14 = relativeTo41.yr;
                                                var value67: Float;
                                                value67 = cy28 + relativeTo41.yr;
                                                var relativeTo42: Entity;
                                                relativeTo42 = areaVertUp.relativeTo;
                                                value66 = value67 * 24.0 - areaVertUp.relativeTo.hei * 0.5 + areaVertUp.y;
                                            } else {
                                                var relativeTo43: Entity;
                                                relativeTo43 = areaVertUp.relativeTo;
                                                var cy29: Int;
                                                cy29 = relativeTo43.cy;
                                                var cy30: Float;
                                                cy30 = relativeTo43.cy;
                                                var yr15: Float;
                                                yr15 = relativeTo43.yr;
                                                var value68: Float;
                                                value68 = cy30 + relativeTo43.yr;
                                                var hei8: Float;
                                                hei8 = relativeTo43.hei;
                                                value66 = value68 * 24.0 - relativeTo43.hei * 0.5 + areaVertUp.y;
                                            }
                                        }
                                        var o1Cy13: Int;
                                        o1Cy13 = o1.cy;
                                        var o1Cy14: Float;
                                        o1Cy14 = o1.cy;
                                        var o1Yr7: Float;
                                        o1Yr7 = o1.yr;
                                        var value69: Float;
                                        value69 = (o1Cy14 + o1.yr) * 24.0;
                                        var o1Hei11: Float;
                                        o1Hei11 = o1.hei;
                                        var value70: Float;
                                        value70 = value69 - o1.hei * 0.5;
                                        var heiPx5: Float;
                                        heiPx5 = areaVertUp.heiPx;
                                        var value71: Float;
                                        value71 = value66 + areaVertUp.heiPx * 0.5;
                                        var o1Radius10: Float;
                                        o1Radius10 = o1.radius;
                                        flag = value70 < value71 + o1.radius * 0.75;
                                    } else {
                                        flag = false;
                                    }
                                }
                            }
                        } else {
                            flag = false;
                        }
                    } else {
                        flag = false;
                    }
                    var flag8: Bool;
                    if (flag) {
                        var is2: Bool;
                        var tr0_var361_2: Bool;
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
                            tr0_var361_2 = this.sightCheckCase(o1.cx - 1, o1.cy, (null : Null<Int>)) || this.sightCheckCase(o1.cx + 1, o1.cy, (null : Null<Int>));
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
                                    tr0_var361_2 = false;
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
                                    tr0_var361_2 = tr0_var361;
                                }
                            } else {
                                var tr0_var598: Int = tr0_var95;
                                var tr0_var599: Int = tr0_var106;
                                var tr0_var600: Int = tr0_var115;
                                var tr0_var601: Int = tr0_var126;
                                var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                                if (!(tr0_var61(tr0_var95, tr0_var106) && tr0_var61(tr0_var115, tr0_var126))) {
                                    tr0_var361_2 = false;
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
                                    tr0_var361_2 = tr0_var626;
                                }
                            }
                        }
                        flag8 = !tr0_var361_2;
                    } else {
                        flag8 = false;
                    }
                    var tr1_var361_2: Bool;
                    if (flag8) {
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
                            tr1_var361_2 = this.sightCheckCase(o1.cx - 1, o1.cy, (null : Null<Int>)) || this.sightCheckCase(o1.cx + 1, o1.cy, (null : Null<Int>));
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
                                    tr1_var361_2 = false;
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
                                    tr1_var361_2 = tr1_var361;
                                }
                            } else {
                                var tr1_var598: Int = tr1_var95;
                                var tr1_var599: Int = tr1_var106;
                                var tr1_var600: Int = tr1_var115;
                                var tr1_var601: Int = tr1_var126;
                                var tr1_var61: ((Int, Int) -> Bool) = (true ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                                if (!(tr1_var61(tr1_var95, tr1_var106) && tr1_var61(tr1_var115, tr1_var126))) {
                                    tr1_var361_2 = false;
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
                                    tr1_var361_2 = tr1_var626;
                                }
                            }
                        }
                    } else {
                        tr1_var361_2 = false;
                    }
                    if (tr1_var361_2 && o1.canBeHitBy(this) && o1.canBeDetected() && o1.get_pf() != null && this.checkSkillNearby("ccTop")) {
                        var oldSkill: OldSkill;
                        oldSkill = super.getOldSkill("ccTop");
                        oldSkill.prepare(null);
                        break;
                    }
                    var isReady3: Bool;
                    isReady3 = ccBotSkill.isReady();
                    var flag9: Bool;
                    if (isReady3) {
                        var areaVertBot: tool.Area;
                        areaVertBot = this.areaVertBot;
                        if (o1.life > 0 && !o1.destroyed) {
                            if (o1.useRectHitbox) {
                                if (areaVertBot.isCircle) {
                                    var value72: Float;
                                    if (areaVertBot.relativeTo == null) {
                                        value72 = areaVertBot.x;
                                    } else {
                                        var relativeTo44: Entity;
                                        relativeTo44 = areaVertBot.relativeTo;
                                        var cx20: Int;
                                        cx20 = relativeTo44.cx;
                                        var cx21: Float;
                                        cx21 = relativeTo44.cx;
                                        var xr11: Float;
                                        xr11 = relativeTo44.xr;
                                        var value73: Float;
                                        value73 = (cx21 + relativeTo44.xr) * 24.0;
                                        var relativeTo45: Entity;
                                        relativeTo45 = areaVertBot.relativeTo;
                                        value72 = value73 + areaVertBot.x * areaVertBot.relativeTo.dir;
                                    }
                                    var o1Cx23: Int;
                                    o1Cx23 = o1.cx;
                                    var o1Cx24: Float;
                                    o1Cx24 = o1.cx;
                                    var o1Xr10: Float;
                                    o1Xr10 = o1.xr;
                                    var value74: Float;
                                    value74 = (o1Cx24 + o1.xr) * 24.0;
                                    var o1Radius11: Float;
                                    o1Radius11 = o1.radius;
                                    var value75: Float;
                                    value75 = value74 - o1.radius;
                                    var widPx12: Float;
                                    widPx12 = areaVertBot.widPx;
                                    var flag10: Bool;
                                    if (value72 >= value75 - areaVertBot.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                        var value76: Float;
                                        if (areaVertBot.relativeTo == null) {
                                            value76 = areaVertBot.x;
                                        } else {
                                            var relativeTo46: Entity;
                                            relativeTo46 = areaVertBot.relativeTo;
                                            var cx22: Int;
                                            cx22 = relativeTo46.cx;
                                            var cx23: Float;
                                            cx23 = relativeTo46.cx;
                                            var xr12: Float;
                                            xr12 = relativeTo46.xr;
                                            var value77: Float;
                                            value77 = (cx23 + relativeTo46.xr) * 24.0;
                                            var relativeTo47: Entity;
                                            relativeTo47 = areaVertBot.relativeTo;
                                            value76 = value77 + areaVertBot.x * areaVertBot.relativeTo.dir;
                                        }
                                        var o1Cx25: Int;
                                        o1Cx25 = o1.cx;
                                        var o1Cx26: Float;
                                        o1Cx26 = o1.cx;
                                        var o1Xr11: Float;
                                        o1Xr11 = o1.xr;
                                        var value78: Float;
                                        value78 = (o1Cx26 + o1.xr) * 24.0;
                                        var o1Radius12: Float;
                                        o1Radius12 = o1.radius;
                                        var value79: Float;
                                        value79 = value78 + o1.radius;
                                        var widPx13: Float;
                                        widPx13 = areaVertBot.widPx;
                                        flag10 = value76 < value79 + areaVertBot.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                    } else {
                                        flag10 = false;
                                    }
                                    var flag11: Bool;
                                    if (flag10) {
                                        var value80: Float;
                                        if (areaVertBot.relativeTo == null) {
                                            value80 = areaVertBot.y;
                                        } else {
                                            var relativeTo48: Entity;
                                            relativeTo48 = areaVertBot.relativeTo;
                                            if (areaVertBot.relativeTo.affects[0].length > 0) {
                                                var relativeTo49: Entity;
                                                relativeTo49 = areaVertBot.relativeTo;
                                                var cy35: Int;
                                                cy35 = relativeTo49.cy;
                                                var cy36: Float;
                                                cy36 = relativeTo49.cy;
                                                var yr18: Float;
                                                yr18 = relativeTo49.yr;
                                                var value81: Float;
                                                value81 = (cy36 + relativeTo49.yr) * 24.0;
                                                var relativeTo50: Entity;
                                                relativeTo50 = areaVertBot.relativeTo;
                                                value80 = value81 - areaVertBot.relativeTo.hei * 0.5 + areaVertBot.y;
                                            } else {
                                                var relativeTo51: Entity;
                                                relativeTo51 = areaVertBot.relativeTo;
                                                var cy37: Int;
                                                cy37 = relativeTo51.cy;
                                                var cy38: Float;
                                                cy38 = relativeTo51.cy;
                                                var yr19: Float;
                                                yr19 = relativeTo51.yr;
                                                var value82: Float;
                                                value82 = (cy38 + relativeTo51.yr) * 24.0;
                                                var hei11: Float;
                                                hei11 = relativeTo51.hei;
                                                value80 = value82 - relativeTo51.hei * 0.5 + areaVertBot.y;
                                            }
                                        }
                                        var o1Cy23: Int;
                                        o1Cy23 = o1.cy;
                                        var o1Cy24: Float;
                                        o1Cy24 = o1.cy;
                                        var o1Yr10: Float;
                                        o1Yr10 = o1.yr;
                                        var value83: Float;
                                        value83 = (o1Cy24 + o1.yr) * 24.0;
                                        var o1Hei14: Float;
                                        o1Hei14 = o1.hei;
                                        var value84: Float;
                                        value84 = value83 - o1.hei * 0.5;
                                        var o1Hei15: Float;
                                        o1Hei15 = o1.hei;
                                        var value85: Float;
                                        value85 = value84 - o1.hei * 0.5;
                                        var widPx14: Float;
                                        widPx14 = areaVertBot.widPx;
                                        flag11 = value80 >= value85 - areaVertBot.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                    } else {
                                        flag11 = false;
                                    }
                                    if (flag11) {
                                        var value86: Float;
                                        if (areaVertBot.relativeTo == null) {
                                            value86 = areaVertBot.y;
                                        } else {
                                            var relativeTo52: Entity;
                                            relativeTo52 = areaVertBot.relativeTo;
                                            if (areaVertBot.relativeTo.affects[0].length > 0) {
                                                var relativeTo53: Entity;
                                                relativeTo53 = areaVertBot.relativeTo;
                                                var cy39: Int;
                                                cy39 = relativeTo53.cy;
                                                var cy40: Float;
                                                cy40 = relativeTo53.cy;
                                                var yr20: Float;
                                                yr20 = relativeTo53.yr;
                                                var value87: Float;
                                                value87 = (cy40 + relativeTo53.yr) * 24.0;
                                                var relativeTo54: Entity;
                                                relativeTo54 = areaVertBot.relativeTo;
                                                value86 = value87 - areaVertBot.relativeTo.hei * 0.5 + areaVertBot.y;
                                            } else {
                                                var relativeTo55: Entity;
                                                relativeTo55 = areaVertBot.relativeTo;
                                                var cy41: Int;
                                                cy41 = relativeTo55.cy;
                                                var cy42: Float;
                                                cy42 = relativeTo55.cy;
                                                var yr21: Float;
                                                yr21 = relativeTo55.yr;
                                                var value88: Float;
                                                value88 = (cy42 + relativeTo55.yr) * 24.0;
                                                var hei12: Float;
                                                hei12 = relativeTo55.hei;
                                                value86 = value88 - relativeTo55.hei * 0.5 + areaVertBot.y;
                                            }
                                        }
                                        var o1Cy25: Int;
                                        o1Cy25 = o1.cy;
                                        var o1Cy26: Float;
                                        o1Cy26 = o1.cy;
                                        var o1Yr11: Float;
                                        o1Yr11 = o1.yr;
                                        var value89: Float;
                                        value89 = (o1Cy26 + o1.yr) * 24.0;
                                        var o1Hei16: Float;
                                        o1Hei16 = o1.hei;
                                        var value90: Float;
                                        value90 = value89 - o1.hei * 0.5;
                                        var o1Hei17: Float;
                                        o1Hei17 = o1.hei;
                                        var value91: Float;
                                        value91 = value90 + o1.hei * 0.5;
                                        var widPx15: Float;
                                        widPx15 = areaVertBot.widPx;
                                        flag9 = value86 < value91 + areaVertBot.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                    } else {
                                        flag9 = false;
                                    }
                                } else {
                                    var value92: Float;
                                    if (areaVertBot.relativeTo == null) {
                                        value92 = areaVertBot.x;
                                    } else {
                                        var relativeTo56: Entity;
                                        relativeTo56 = areaVertBot.relativeTo;
                                        var cx24: Int;
                                        cx24 = relativeTo56.cx;
                                        var cx25: Float;
                                        cx25 = relativeTo56.cx;
                                        var xr13: Float;
                                        xr13 = relativeTo56.xr;
                                        var value93: Float;
                                        value93 = (cx25 + relativeTo56.xr) * 24.0;
                                        var relativeTo57: Entity;
                                        relativeTo57 = areaVertBot.relativeTo;
                                        value92 = value93 + areaVertBot.x * areaVertBot.relativeTo.dir;
                                    }
                                    var o1Cx27: Int;
                                    o1Cx27 = o1.cx;
                                    var o1Cx28: Float;
                                    o1Cx28 = o1.cx;
                                    var o1Xr12: Float;
                                    o1Xr12 = o1.xr;
                                    var value94: Float;
                                    value94 = (o1Cx28 + o1.xr) * 24.0;
                                    var o1Radius13: Float;
                                    o1Radius13 = o1.radius;
                                    var value95: Float;
                                    value95 = value94 - o1.radius;
                                    var widPx16: Float;
                                    widPx16 = areaVertBot.widPx;
                                    var flag12: Bool;
                                    if (value92 >= value95 - areaVertBot.widPx * 0.5) {
                                        var value96: Float;
                                        if (areaVertBot.relativeTo == null) {
                                            value96 = areaVertBot.x;
                                        } else {
                                            var relativeTo58: Entity;
                                            relativeTo58 = areaVertBot.relativeTo;
                                            var cx26: Int;
                                            cx26 = relativeTo58.cx;
                                            var cx27: Float;
                                            cx27 = relativeTo58.cx;
                                            var xr14: Float;
                                            xr14 = relativeTo58.xr;
                                            var value97: Float;
                                            value97 = (cx27 + relativeTo58.xr) * 24.0;
                                            var relativeTo59: Entity;
                                            relativeTo59 = areaVertBot.relativeTo;
                                            value96 = value97 + areaVertBot.x * areaVertBot.relativeTo.dir;
                                        }
                                        var o1Cx29: Int;
                                        o1Cx29 = o1.cx;
                                        var o1Cx30: Float;
                                        o1Cx30 = o1.cx;
                                        var o1Xr13: Float;
                                        o1Xr13 = o1.xr;
                                        var value98: Float;
                                        value98 = (o1Cx30 + o1.xr) * 24.0;
                                        var o1Radius14: Float;
                                        o1Radius14 = o1.radius;
                                        var value99: Float;
                                        value99 = value98 + o1.radius;
                                        var widPx17: Float;
                                        widPx17 = areaVertBot.widPx;
                                        flag12 = value96 < value99 + areaVertBot.widPx * 0.5;
                                    } else {
                                        flag12 = false;
                                    }
                                    var flag13: Bool;
                                    if (flag12) {
                                        var value100: Float;
                                        if (areaVertBot.relativeTo == null) {
                                            value100 = areaVertBot.y;
                                        } else {
                                            var relativeTo60: Entity;
                                            relativeTo60 = areaVertBot.relativeTo;
                                            if (areaVertBot.relativeTo.affects[0].length > 0) {
                                                var relativeTo61: Entity;
                                                relativeTo61 = areaVertBot.relativeTo;
                                                var cy43: Int;
                                                cy43 = relativeTo61.cy;
                                                var cy44: Float;
                                                cy44 = relativeTo61.cy;
                                                var yr22: Float;
                                                yr22 = relativeTo61.yr;
                                                var value101: Float;
                                                value101 = (cy44 + relativeTo61.yr) * 24.0;
                                                var relativeTo62: Entity;
                                                relativeTo62 = areaVertBot.relativeTo;
                                                value100 = value101 - areaVertBot.relativeTo.hei * 0.5 + areaVertBot.y;
                                            } else {
                                                var relativeTo63: Entity;
                                                relativeTo63 = areaVertBot.relativeTo;
                                                var cy45: Int;
                                                cy45 = relativeTo63.cy;
                                                var cy46: Float;
                                                cy46 = relativeTo63.cy;
                                                var yr23: Float;
                                                yr23 = relativeTo63.yr;
                                                var value102: Float;
                                                value102 = (cy46 + relativeTo63.yr) * 24.0;
                                                var hei13: Float;
                                                hei13 = relativeTo63.hei;
                                                value100 = value102 - relativeTo63.hei * 0.5 + areaVertBot.y;
                                            }
                                        }
                                        var o1Cy27: Int;
                                        o1Cy27 = o1.cy;
                                        var o1Cy28: Float;
                                        o1Cy28 = o1.cy;
                                        var o1Yr12: Float;
                                        o1Yr12 = o1.yr;
                                        var value103: Float;
                                        value103 = (o1Cy28 + o1.yr) * 24.0;
                                        var o1Hei18: Float;
                                        o1Hei18 = o1.hei;
                                        var value104: Float;
                                        value104 = value103 - o1.hei * 0.5;
                                        var o1Hei19: Float;
                                        o1Hei19 = o1.hei;
                                        var value105: Float;
                                        value105 = value104 - o1.hei * 0.5;
                                        var heiPx6: Float;
                                        heiPx6 = areaVertBot.heiPx;
                                        flag13 = value100 >= value105 - areaVertBot.heiPx * 0.5;
                                    } else {
                                        flag13 = false;
                                    }
                                    if (flag13) {
                                        var value106: Float;
                                        if (areaVertBot.relativeTo == null) {
                                            value106 = areaVertBot.y;
                                        } else {
                                            var relativeTo64: Entity;
                                            relativeTo64 = areaVertBot.relativeTo;
                                            if (areaVertBot.relativeTo.affects[0].length > 0) {
                                                var relativeTo65: Entity;
                                                relativeTo65 = areaVertBot.relativeTo;
                                                var cy47: Int;
                                                cy47 = relativeTo65.cy;
                                                var cy48: Float;
                                                cy48 = relativeTo65.cy;
                                                var yr24: Float;
                                                yr24 = relativeTo65.yr;
                                                var value107: Float;
                                                value107 = (cy48 + relativeTo65.yr) * 24.0;
                                                var relativeTo66: Entity;
                                                relativeTo66 = areaVertBot.relativeTo;
                                                value106 = value107 - areaVertBot.relativeTo.hei * 0.5 + areaVertBot.y;
                                            } else {
                                                var relativeTo67: Entity;
                                                relativeTo67 = areaVertBot.relativeTo;
                                                var cy49: Int;
                                                cy49 = relativeTo67.cy;
                                                var cy50: Float;
                                                cy50 = relativeTo67.cy;
                                                var yr25: Float;
                                                yr25 = relativeTo67.yr;
                                                var value108: Float;
                                                value108 = (cy50 + relativeTo67.yr) * 24.0;
                                                var hei14: Float;
                                                hei14 = relativeTo67.hei;
                                                value106 = value108 - relativeTo67.hei * 0.5 + areaVertBot.y;
                                            }
                                        }
                                        var o1Cy29: Int;
                                        o1Cy29 = o1.cy;
                                        var o1Cy30: Float;
                                        o1Cy30 = o1.cy;
                                        var o1Yr13: Float;
                                        o1Yr13 = o1.yr;
                                        var value109: Float;
                                        value109 = (o1Cy30 + o1.yr) * 24.0;
                                        var o1Hei20: Float;
                                        o1Hei20 = o1.hei;
                                        var value110: Float;
                                        value110 = value109 - o1.hei * 0.5;
                                        var o1Hei21: Float;
                                        o1Hei21 = o1.hei;
                                        var value111: Float;
                                        value111 = value110 + o1.hei * 0.5;
                                        var heiPx7: Float;
                                        heiPx7 = areaVertBot.heiPx;
                                        flag9 = value106 < value111 + areaVertBot.heiPx * 0.5;
                                    } else {
                                        flag9 = false;
                                    }
                                }
                            } else {
                                if (areaVertBot.isCircle) {
                                    var value112: Float;
                                    if (areaVertBot.relativeTo == null) {
                                        value112 = areaVertBot.x;
                                    } else {
                                        var relativeTo68: Entity;
                                        relativeTo68 = areaVertBot.relativeTo;
                                        var cx28: Int;
                                        cx28 = relativeTo68.cx;
                                        var cx29: Float;
                                        cx29 = relativeTo68.cx;
                                        var xr15: Float;
                                        xr15 = relativeTo68.xr;
                                        var value113: Float;
                                        value113 = cx29 + relativeTo68.xr;
                                        var relativeTo69: Entity;
                                        relativeTo69 = areaVertBot.relativeTo;
                                        value112 = value113 * 24.0 + areaVertBot.x * areaVertBot.relativeTo.dir;
                                    }
                                    var value114: Float;
                                    if (areaVertBot.relativeTo == null) {
                                        value114 = areaVertBot.y;
                                    } else {
                                        var relativeTo70: Entity;
                                        relativeTo70 = areaVertBot.relativeTo;
                                        if (areaVertBot.relativeTo.affects[0].length > 0) {
                                            var relativeTo71: Entity;
                                            relativeTo71 = areaVertBot.relativeTo;
                                            var cy51: Int;
                                            cy51 = relativeTo71.cy;
                                            var cy52: Float;
                                            cy52 = relativeTo71.cy;
                                            var yr26: Float;
                                            yr26 = relativeTo71.yr;
                                            var value115: Float;
                                            value115 = cy52 + relativeTo71.yr;
                                            var relativeTo72: Entity;
                                            relativeTo72 = areaVertBot.relativeTo;
                                            value114 = value115 * 24.0 - areaVertBot.relativeTo.hei * 0.5 + areaVertBot.y;
                                        } else {
                                            var relativeTo73: Entity;
                                            relativeTo73 = areaVertBot.relativeTo;
                                            var cy53: Int;
                                            cy53 = relativeTo73.cy;
                                            var cy54: Float;
                                            cy54 = relativeTo73.cy;
                                            var yr27: Float;
                                            yr27 = relativeTo73.yr;
                                            var value116: Float;
                                            value116 = cy54 + relativeTo73.yr;
                                            var hei15: Float;
                                            hei15 = relativeTo73.hei;
                                            value114 = value116 * 24.0 - relativeTo73.hei * 0.5 + areaVertBot.y;
                                        }
                                    }
                                    var o1Cx31: Int;
                                    o1Cx31 = o1.cx;
                                    var o1Cx32: Float;
                                    o1Cx32 = o1.cx;
                                    var o1Xr14: Float;
                                    o1Xr14 = o1.xr;
                                    var value117: Float;
                                    value117 = (o1Cx32 + o1.xr) * 24.0;
                                    var o1Cy31: Int;
                                    o1Cy31 = o1.cy;
                                    var o1Cy32: Float;
                                    o1Cy32 = o1.cy;
                                    var o1Yr14: Float;
                                    o1Yr14 = o1.yr;
                                    var value118: Float;
                                    value118 = (o1Cy32 + o1.yr) * 24.0;
                                    var o1Hei22: Float;
                                    o1Hei22 = o1.hei;
                                    var value119: Float;
                                    value119 = value118 - o1.hei * 0.5;
                                    var widPx18: Float;
                                    widPx18 = areaVertBot.widPx;
                                    var value120: Float;
                                    value120 = areaVertBot.widPx / 24.0 * 24.0 * 0.5;
                                    var o1Radius15: Float;
                                    o1Radius15 = o1.radius;
                                    var value121: Float;
                                    value121 = value120 + o1.radius;
                                    var widPx19: Float;
                                    widPx19 = areaVertBot.widPx;
                                    var value122: Float;
                                    value122 = areaVertBot.widPx / 24.0;
                                    var o1Radius16: Float;
                                    o1Radius16 = o1.radius;
                                    flag9 = (value112 - value117) * (value112 - value117) + (value114 - value119) * (value114 - value119) <= value121 * (value122 * 24.0 * 0.5 + o1.radius);
                                } else {
                                    var value123: Float;
                                    if (areaVertBot.relativeTo == null) {
                                        value123 = areaVertBot.x;
                                    } else {
                                        var relativeTo74: Entity;
                                        relativeTo74 = areaVertBot.relativeTo;
                                        var cx30: Int;
                                        cx30 = relativeTo74.cx;
                                        var cx31: Float;
                                        cx31 = relativeTo74.cx;
                                        var xr16: Float;
                                        xr16 = relativeTo74.xr;
                                        var value124: Float;
                                        value124 = cx31 + relativeTo74.xr;
                                        var relativeTo75: Entity;
                                        relativeTo75 = areaVertBot.relativeTo;
                                        value123 = value124 * 24.0 + areaVertBot.x * areaVertBot.relativeTo.dir;
                                    }
                                    var o1Cx33: Int;
                                    o1Cx33 = o1.cx;
                                    var o1Cx34: Float;
                                    o1Cx34 = o1.cx;
                                    var o1Xr15: Float;
                                    o1Xr15 = o1.xr;
                                    var value125: Float;
                                    value125 = (o1Cx34 + o1.xr) * 24.0;
                                    var widPx20: Float;
                                    widPx20 = areaVertBot.widPx;
                                    var value126: Float;
                                    value126 = value123 - areaVertBot.widPx * 0.5;
                                    var o1Radius17: Float;
                                    o1Radius17 = o1.radius;
                                    var flag14: Bool;
                                    if (value125 >= value126 - o1.radius * 0.75) {
                                        var value127: Float;
                                        if (areaVertBot.relativeTo == null) {
                                            value127 = areaVertBot.x;
                                        } else {
                                            var relativeTo76: Entity;
                                            relativeTo76 = areaVertBot.relativeTo;
                                            var cx32: Int;
                                            cx32 = relativeTo76.cx;
                                            var cx33: Float;
                                            cx33 = relativeTo76.cx;
                                            var xr17: Float;
                                            xr17 = relativeTo76.xr;
                                            var value128: Float;
                                            value128 = cx33 + relativeTo76.xr;
                                            var relativeTo77: Entity;
                                            relativeTo77 = areaVertBot.relativeTo;
                                            value127 = value128 * 24.0 + areaVertBot.x * areaVertBot.relativeTo.dir;
                                        }
                                        var o1Cx35: Int;
                                        o1Cx35 = o1.cx;
                                        var o1Cx36: Float;
                                        o1Cx36 = o1.cx;
                                        var o1Xr16: Float;
                                        o1Xr16 = o1.xr;
                                        var value129: Float;
                                        value129 = o1Cx36 + o1.xr;
                                        var widPx21: Float;
                                        widPx21 = areaVertBot.widPx;
                                        var value130: Float;
                                        value130 = value127 + areaVertBot.widPx * 0.5;
                                        var o1Radius18: Float;
                                        o1Radius18 = o1.radius;
                                        flag14 = value129 * 24.0 < value130 + o1.radius * 0.75;
                                    } else {
                                        flag14 = false;
                                    }
                                    var flag15: Bool;
                                    if (flag14) {
                                        var value131: Float;
                                        if (areaVertBot.relativeTo == null) {
                                            value131 = areaVertBot.y;
                                        } else {
                                            var relativeTo78: Entity;
                                            relativeTo78 = areaVertBot.relativeTo;
                                            if (areaVertBot.relativeTo.affects[0].length > 0) {
                                                var relativeTo79: Entity;
                                                relativeTo79 = areaVertBot.relativeTo;
                                                var cy55: Int;
                                                cy55 = relativeTo79.cy;
                                                var cy56: Float;
                                                cy56 = relativeTo79.cy;
                                                var yr28: Float;
                                                yr28 = relativeTo79.yr;
                                                var value132: Float;
                                                value132 = cy56 + relativeTo79.yr;
                                                var relativeTo80: Entity;
                                                relativeTo80 = areaVertBot.relativeTo;
                                                value131 = value132 * 24.0 - areaVertBot.relativeTo.hei * 0.5 + areaVertBot.y;
                                            } else {
                                                var relativeTo81: Entity;
                                                relativeTo81 = areaVertBot.relativeTo;
                                                var cy57: Int;
                                                cy57 = relativeTo81.cy;
                                                var cy58: Float;
                                                cy58 = relativeTo81.cy;
                                                var yr29: Float;
                                                yr29 = relativeTo81.yr;
                                                var value133: Float;
                                                value133 = cy58 + relativeTo81.yr;
                                                var hei16: Float;
                                                hei16 = relativeTo81.hei;
                                                value131 = value133 * 24.0 - relativeTo81.hei * 0.5 + areaVertBot.y;
                                            }
                                        }
                                        var o1Cy33: Int;
                                        o1Cy33 = o1.cy;
                                        var o1Cy34: Float;
                                        o1Cy34 = o1.cy;
                                        var o1Yr15: Float;
                                        o1Yr15 = o1.yr;
                                        var value134: Float;
                                        value134 = (o1Cy34 + o1.yr) * 24.0;
                                        var o1Hei23: Float;
                                        o1Hei23 = o1.hei;
                                        var value135: Float;
                                        value135 = value134 - o1.hei * 0.5;
                                        var heiPx8: Float;
                                        heiPx8 = areaVertBot.heiPx;
                                        var value136: Float;
                                        value136 = value131 - areaVertBot.heiPx * 0.5;
                                        var o1Radius19: Float;
                                        o1Radius19 = o1.radius;
                                        flag15 = value135 >= value136 - o1.radius * 0.75;
                                    } else {
                                        flag15 = false;
                                    }
                                    if (flag15) {
                                        var value137: Float;
                                        if (areaVertBot.relativeTo == null) {
                                            value137 = areaVertBot.y;
                                        } else {
                                            var relativeTo82: Entity;
                                            relativeTo82 = areaVertBot.relativeTo;
                                            if (areaVertBot.relativeTo.affects[0].length > 0) {
                                                var relativeTo83: Entity;
                                                relativeTo83 = areaVertBot.relativeTo;
                                                var cy59: Int;
                                                cy59 = relativeTo83.cy;
                                                var cy60: Float;
                                                cy60 = relativeTo83.cy;
                                                var yr30: Float;
                                                yr30 = relativeTo83.yr;
                                                var value138: Float;
                                                value138 = cy60 + relativeTo83.yr;
                                                var relativeTo84: Entity;
                                                relativeTo84 = areaVertBot.relativeTo;
                                                value137 = value138 * 24.0 - areaVertBot.relativeTo.hei * 0.5 + areaVertBot.y;
                                            } else {
                                                var relativeTo85: Entity;
                                                relativeTo85 = areaVertBot.relativeTo;
                                                var cy61: Int;
                                                cy61 = relativeTo85.cy;
                                                var cy62: Float;
                                                cy62 = relativeTo85.cy;
                                                var yr31: Float;
                                                yr31 = relativeTo85.yr;
                                                var value139: Float;
                                                value139 = cy62 + relativeTo85.yr;
                                                var hei17: Float;
                                                hei17 = relativeTo85.hei;
                                                value137 = value139 * 24.0 - relativeTo85.hei * 0.5 + areaVertBot.y;
                                            }
                                        }
                                        var o1Cy35: Int;
                                        o1Cy35 = o1.cy;
                                        var o1Cy36: Float;
                                        o1Cy36 = o1.cy;
                                        var o1Yr16: Float;
                                        o1Yr16 = o1.yr;
                                        var value140: Float;
                                        value140 = (o1Cy36 + o1.yr) * 24.0;
                                        var o1Hei24: Float;
                                        o1Hei24 = o1.hei;
                                        var value141: Float;
                                        value141 = value140 - o1.hei * 0.5;
                                        var heiPx9: Float;
                                        heiPx9 = areaVertBot.heiPx;
                                        var value142: Float;
                                        value142 = value137 + areaVertBot.heiPx * 0.5;
                                        var o1Radius20: Float;
                                        o1Radius20 = o1.radius;
                                        flag9 = value141 < value142 + o1.radius * 0.75;
                                    } else {
                                        flag9 = false;
                                    }
                                }
                            }
                        } else {
                            flag9 = false;
                        }
                    } else {
                        flag9 = false;
                    }
                    var flag16: Bool;
                    if (flag9) {
                        var is4: Bool;
                        var tr2_var361_2: Bool;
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
                            tr2_var361_2 = this.sightCheckCase(o1.cx - 1, o1.cy, (null : Null<Int>)) || this.sightCheckCase(o1.cx + 1, o1.cy, (null : Null<Int>));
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
                                    tr2_var361_2 = false;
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
                                    tr2_var361_2 = tr2_var361;
                                }
                            } else {
                                var tr2_var598: Int = tr2_var95;
                                var tr2_var599: Int = tr2_var106;
                                var tr2_var600: Int = tr2_var115;
                                var tr2_var601: Int = tr2_var126;
                                var tr2_var61: ((Int, Int) -> Bool) = (tr2_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                                if (!(tr2_var61(tr2_var95, tr2_var106) && tr2_var61(tr2_var115, tr2_var126))) {
                                    tr2_var361_2 = false;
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
                                    tr2_var361_2 = tr2_var626;
                                }
                            }
                        }
                        flag16 = !tr2_var361_2;
                    } else {
                        flag16 = false;
                    }
                    var flag17: Bool;
                    if (flag16) {
                        var is5: Bool;
                        var tr3_var361_2: Bool;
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
                            tr3_var361_2 = this.sightCheckCase(o1.cx - 1, o1.cy, (null : Null<Int>)) || this.sightCheckCase(o1.cx + 1, o1.cy, (null : Null<Int>));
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
                                    tr3_var361_2 = false;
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
                                    tr3_var361_2 = tr3_var361;
                                }
                            } else {
                                var tr3_var598: Int = tr3_var95;
                                var tr3_var599: Int = tr3_var106;
                                var tr3_var600: Int = tr3_var115;
                                var tr3_var601: Int = tr3_var126;
                                var tr3_var61: ((Int, Int) -> Bool) = (true ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                                if (!(tr3_var61(tr3_var95, tr3_var106) && tr3_var61(tr3_var115, tr3_var126))) {
                                    tr3_var361_2 = false;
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
                                    tr3_var361_2 = tr3_var626;
                                }
                            }
                        }
                        flag17 = tr3_var361_2 || this.inCeiling;
                    } else {
                        flag17 = false;
                    }
                    if (flag17 && o1.canBeHitBy(this) && o1.canBeDetected() && o1.get_pf() != null && this.checkSkillNearby("ccBot")) {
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
                var value: Float;
                value = this.cx + this.xr;
                var value2: Float;
                value2 = this.cy + this.yr - this.hei * 0.020833333333333332;
                var value3: Float;
                value3 = this.aTarget.cx + 0.5;
                var value4: Float;
                value4 = this.aTarget.cy + 0.5;
                if ((value - value3) * (value - value3) + (value2 - value4) * (value2 - value4) >= 3.0) {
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
            var flag: Bool;
            if (e != this && e.type == this.type && e.life > 0) {
                var value: Float;
                if (e == null) {
                    value = 99999.0;
                } else {
                    var value2: Float;
                    value2 = this.cx + this.xr - (e.cx + e.xr);
                    var value3: Float;
                    value3 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                    value = value2 * value2 + value3 * value3;
                }
                flag = value <= 25.0;
            } else {
                flag = false;
            }
            if (flag) {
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
        var roomAt: Room;
        if (this._level == null) {
            roomAt = null;
        } else {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            roomAt = levelMap.getRoomAt(this.cx, this.cy);
        }
        if (roomAt == null) {
            return null;
        }
        var roomAt2: Room;
        if (this._level == null) {
            roomAt2 = null;
        } else {
            var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
            roomAt2 = levelMap2.getRoomAt(this.cx, this.cy);
        }
        var x2: Int = roomAt2.x;
        var roomAt3: Room;
        if (this._level == null) {
            roomAt3 = null;
        } else {
            var levelMap3: LevelMap = (this._level == null ? null : this._level.map);
            roomAt3 = levelMap3.getRoomAt(this.cx, this.cy);
        }
        var cx: Int = x2 + 1 + Std.random(roomAt3.wid - 1 - 1 + 1);
        var roomAt4: Room;
        if (this._level == null) {
            roomAt4 = null;
        } else {
            var levelMap4: LevelMap = (this._level == null ? null : this._level.map);
            roomAt4 = levelMap4.getRoomAt(this.cx, this.cy);
        }
        var y2: Int = roomAt4.y;
        var roomAt5: Room;
        if (this._level == null) {
            roomAt5 = null;
        } else {
            var levelMap5: LevelMap = (this._level == null ? null : this._level.map);
            roomAt5 = levelMap5.getRoomAt(this.cx, this.cy);
        }
        var cy: Int = y2 + 1 + Std.random(roomAt5.hei - 1 - 1 + 1);
        if (!this.forbiddenPosition(cx, cy)) {
            return new tool.CPoint(cx, cy);
        }
        return null;
    }

    public function forbiddenPosition(x: Int, y: Int): Bool {
        var n: Int = x + 2;
        for (cx in x - 1...n) {
            var n2: Int;
            n2 = y + 2;
            for (cy in y - 1...n2) {
                var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                if (levelMap.hasColl(cx, cy)) {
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
            @:bypassAccessor this.dir = d1;
        } else {
            if (this.dx < 0.0) {
                var d2:Int = -1;
                if (this.onDirChange != null && this.dir != d2) {
                    this.onDirChange(d2);
                }
                @:bypassAccessor this.dir = d2;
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
        eye2.x = eyePosX;
        var eye3: HSprite = this.eye;
        var eyePosY: Float = this.get_eyePosY();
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
            var nativeArray: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
            nativeArray[0] = cast { inner: propsColor, outer: this._infos.props.color2 };
            colorsData = cast hl.types.ArrayObj.alloc(nativeArray);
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
                var tentacle: en.mob.AnimatedPaw;
                tentacle = this.tentacles[i];
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                var propsColor3: Null<Int>;
                propsColor3 = this._infos.props.color;
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                var propsColor4: Int;
                propsColor4 = cast(propsColor3, Int);
                var props: Rows.MobRowProps;
                props = this._infos.props;
                var color: Null<Int>;
                color = props.color2;
                tentacle.setGlowColor(propsColor4, cast(props.color2, Int));
            }
        } else {
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var glowInnerColor2: Int = cast(this._infos.glowInnerColor, Int);
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var nativeArray2: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
            nativeArray2[0] = cast { inner: glowInnerColor2, outer: this._infos.glowOuterColor };
            colorsData = cast hl.types.ArrayObj.alloc(nativeArray2);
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
                var tentacle2: en.mob.AnimatedPaw;
                tentacle2 = this.tentacles[i];
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                var glowInnerColor4: Null<Int>;
                glowInnerColor4 = this._infos.glowInnerColor;
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                tentacle2.setGlowColor(cast(glowInnerColor4, Int), cast(this._infos.glowOuterColor, Int));
            }
        }
    }

    public override function disposeGfx(): Void {
        super.disposeGfx();
    }

    public override function sightCheckCase(tx: Int, ty: Int, ignoreOneWay: Bool = false, ignoreSpotType: Null<Int>): Bool {
        var self = this;
        var cx: Int = this.cx;
        var n: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
        var tx2: Int = tx;
        var ty2: Int = ty;
        var levelMap: LevelMap = (self._level == null ? null : self._level.map);
        var levelMap2: LevelMap;
        var flag: Bool;
        if (!(cx >= 0 && cx < levelMap.wid && n >= 0 && n < levelMap.hei) || levelMap.hasColl(cx, n) && levelMap.collisions[cx + n * levelMap.wid] & 4 == 0) {
            if (ignoreOneWay) {
                levelMap2 = (self._level == null ? null : self._level.map);
                flag = cx >= 0 && cx < levelMap2.wid && n >= 0 && n < levelMap2.hei && (levelMap2.collisions[cx + n * levelMap2.wid] & 8 != 0 && (!(levelMap2.hasColl(cx, n + 1)) || ({ var probeY: Int = n - 1; cx >= 0 && cx < levelMap2.wid && probeY >= 0 && probeY < levelMap2.hei && levelMap2.collisions[cx + probeY * levelMap2.wid] & 512 != 0; })));
            } else {
                flag = false;
            }
        } else {
            flag = true;
        }
        var flag2: Bool;
        if (!flag) {
            if (ignoreSpotType != null) {
                var levelMap3: LevelMap = (self._level == null ? null : self._level.map);
                var ignoreSpotType2: Int;
                ignoreSpotType2 = cast(ignoreSpotType, Int);
                var n2: Int;
                n2 = cx + n * levelMap3.wid;
                if (n2 >= levelMap3.fastSpots.length) {
                    flag2 = false;
                } else {
                    var fastSpot: SpotFlags;
                    fastSpot = levelMap3.fastSpots[n2];
                    if (fastSpot != null && (ignoreSpotType2 > 31 ? fastSpot.high : fastSpot.low) & 1 << ignoreSpotType2 != 0) { flag2 = true; } else { flag2 = false; }
                }
            } else {
                flag2 = false;
            }
        } else {
            flag2 = true;
        }
        var flag3: Bool;
        if (flag2) {
            var levelMap4: LevelMap = (self._level == null ? null : self._level.map);
            var levelMap5: LevelMap;
            var flag4: Bool;
            if ((tx >= 0 && tx < levelMap4.wid && ty >= 0 && ty < levelMap4.hei) && (!(levelMap4.hasColl(tx, ty) && levelMap4.collisions[tx + ty * levelMap4.wid] & 4 == 0))) {
                flag4 = true;
            } else {
                if (ignoreOneWay) {
                    levelMap5 = (self._level == null ? null : self._level.map);
                    flag4 = tx >= 0 && tx < levelMap5.wid && ty >= 0 && ty < levelMap5.hei && (levelMap5.collisions[tx + ty * levelMap5.wid] & 8 != 0 && (!(levelMap5.hasColl(tx, ty + 1)) || ({ var probeY: Int = ty - 1; tx >= 0 && tx < levelMap5.wid && probeY >= 0 && probeY < levelMap5.hei && levelMap5.collisions[tx + probeY * levelMap5.wid] & 512 != 0; })));
                } else {
                    flag4 = false;
                }
            }
            var flag5: Bool;
            if (!flag4) {
                if (ignoreSpotType != null) {
                    var levelMap6: LevelMap = (self._level == null ? null : self._level.map);
                    var ignoreSpotType3: Int;
                    ignoreSpotType3 = cast(ignoreSpotType, Int);
                    var n3: Int;
                    n3 = tx + ty * levelMap6.wid;
                    if (n3 >= levelMap6.fastSpots.length) {
                        flag5 = false;
                    } else {
                        var fastSpot2: SpotFlags;
                        fastSpot2 = levelMap6.fastSpots[n3];
                        if (fastSpot2 != null && (ignoreSpotType3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << ignoreSpotType3 != 0) { flag5 = true; } else { flag5 = false; }
                    }
                } else {
                    flag5 = false;
                }
            } else {
                flag5 = true;
            }
            flag3 = !flag5;
        } else {
            flag3 = true;
        }
        if (flag3) {
            return false;
        }
        var n4: Int = ty - n;
        var n5: Int = tx - cx;
        var n6: Int = (n4 < 0 ? -n4 : n4);
        var n7: Int = (n5 < 0 ? -n5 : n5);
        var flag6: Bool = n6 > n7;
        if (flag6) {
            var cx2: Int = cx;
            cx = n;
            n = cx2;
            tx2 = ty;
            ty2 = tx;
        }
        if (tx2 < cx) {
            var cx3: Int = cx;
            cx = tx2;
            tx2 = cx3;
            var n8: Int = n;
            n = ty2;
            ty2 = n8;
        }
        var n9: Int = tx2 - cx;
        var n10: Int = ty2 - n;
        var n11: Int = Math.floor(((ty2 - n < 0 ? -n10 : n10) : Int));
        var n12: Int = Math.floor(n9 / 2.0);
        var n13: Int = n;
        var n14: Int = (n < ty2 ? 1 : -1);
        var result: Bool = true;
        if (flag6) {
            for (i in cx...tx2 + 1) {
                var levelMap7: LevelMap = (self._level == null ? null : self._level.map);
                var levelMap8: LevelMap;
                var flag7: Bool;
                if ((n13 >= 0 && n13 < levelMap7.wid && i >= 0 && i < levelMap7.hei) && (!(levelMap7.hasColl(n13, i) && levelMap7.collisions[n13 + i * levelMap7.wid] & 4 == 0))) {
                    flag7 = true;
                } else {
                    if (ignoreOneWay) {
                        levelMap8 = (self._level == null ? null : self._level.map);
                        flag7 = n13 >= 0 && n13 < levelMap8.wid && i >= 0 && i < levelMap8.hei && (levelMap8.collisions[n13 + i * levelMap8.wid] & 8 != 0 && (!(levelMap8.hasColl(n13, i + 1)) || ({ var probeY: Int = i - 1; n13 >= 0 && n13 < levelMap8.wid && probeY >= 0 && probeY < levelMap8.hei && levelMap8.collisions[n13 + probeY * levelMap8.wid] & 512 != 0; })));
                    } else {
                        flag7 = false;
                    }
                }
                var flag8: Bool;
                if (!flag7) {
                    if (ignoreSpotType != null) {
                        var levelMap9: LevelMap = (self._level == null ? null : self._level.map);
                        var ignoreSpotType4: Int;
                        ignoreSpotType4 = cast(ignoreSpotType, Int);
                        var n15: Int;
                        n15 = n13 + i * levelMap9.wid;
                        if (n15 >= levelMap9.fastSpots.length) {
                            flag8 = false;
                        } else {
                            var fastSpot3: SpotFlags;
                            fastSpot3 = levelMap9.fastSpots[n15];
                            if (fastSpot3 != null && (ignoreSpotType4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << ignoreSpotType4 != 0) { flag8 = true; } else { flag8 = false; }
                        }
                    } else {
                        flag8 = false;
                    }
                } else {
                    flag8 = true;
                }
                if (!flag8) {
                    result = false;
                    break;
                }
                var n16: Int;
                n16 = n12 - n11;
                n12 = n16;
                if (n16 < 0) {
                    n13 += n14;
                    n12 += n9;
                }
            }
        } else {
            for (i2 in cx...tx2 + 1) {
                var levelMap10: LevelMap = (self._level == null ? null : self._level.map);
                var levelMap11: LevelMap;
                var flag9: Bool;
                if ((i2 >= 0 && i2 < levelMap10.wid && n13 >= 0 && n13 < levelMap10.hei) && (!(levelMap10.hasColl(i2, n13) && levelMap10.collisions[i2 + n13 * levelMap10.wid] & 4 == 0))) {
                    flag9 = true;
                } else {
                    if (ignoreOneWay) {
                        levelMap11 = (self._level == null ? null : self._level.map);
                        flag9 = i2 >= 0 && i2 < levelMap11.wid && n13 >= 0 && n13 < levelMap11.hei && (levelMap11.collisions[i2 + n13 * levelMap11.wid] & 8 != 0 && (!(levelMap11.hasColl(i2, n13 + 1)) || ({ var probeY: Int = n13 - 1; i2 >= 0 && i2 < levelMap11.wid && probeY >= 0 && probeY < levelMap11.hei && levelMap11.collisions[i2 + probeY * levelMap11.wid] & 512 != 0; })));
                    } else {
                        flag9 = false;
                    }
                }
                var flag10: Bool;
                if (!flag9) {
                    if (ignoreSpotType != null) {
                        var levelMap12: LevelMap = (self._level == null ? null : self._level.map);
                        var ignoreSpotType5: Int;
                        ignoreSpotType5 = cast(ignoreSpotType, Int);
                        var n17: Int;
                        n17 = i2 + n13 * levelMap12.wid;
                        if (n17 >= levelMap12.fastSpots.length) {
                            flag10 = false;
                        } else {
                            var fastSpot4: SpotFlags;
                            fastSpot4 = levelMap12.fastSpots[n17];
                            if (fastSpot4 != null && (ignoreSpotType5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << ignoreSpotType5 != 0) { flag10 = true; } else { flag10 = false; }
                        }
                    } else {
                        flag10 = false;
                    }
                } else {
                    flag10 = true;
                }
                if (!flag10) {
                    result = false;
                    break;
                }
                var n18: Int;
                n18 = n12 - n11;
                n12 = n18;
                if (n18 < 0) {
                    n13 += n14;
                    n12 += n9;
                }
            }
        }
        return result;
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
        var levelMap: LevelMap;
        var pointX2: Int;
        var pointY2: Int;
        var levelMap2: LevelMap;
        var groundY: Int;
        var levelMap3: LevelMap;
        var n: Int;
        var flag: Bool;
        var fastSpot: SpotFlags;
        var n2: Int;
        var levelMap4: LevelMap;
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
                levelMap = null;
            } else {
                levelMap = this._level.map;
            }
            pointX2 = point.x;
            pointY2 = point.y;
            if (levelMap.hasColl(pointX2, pointY2)) {
                continue;
            }
            if (this._level == null) {
                levelMap2 = null;
            } else {
                levelMap2 = this._level.map;
            }
            groundY = levelMap2.getGroundY(point.x, point.y);
            if (this._level == null) {
                levelMap3 = null;
            } else {
                levelMap3 = this._level.map;
            }
            n = point.x + groundY * levelMap3.wid;
            if (n >= levelMap3.fastSpots.length) {
                flag = false;
            } else {
                fastSpot = levelMap3.fastSpots[n];
                var spotK: Int = 17;
                if (fastSpot != null && (spotK > 31 ? fastSpot.high : fastSpot.low) & 1 << spotK != 0) { flag = true; } else { flag = false; }
            }
            if (flag) {
                continue;
            }
            if (this._level == null) {
                levelMap4 = null;
            } else {
                levelMap4 = this._level.map;
            }
            if (levelMap4.hasMarker("SecretBlackWall", point.x, point.y)) {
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
}
