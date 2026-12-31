// This file has been completely decompiled.
package en.mob;

import level.LevelMap;
import level.Platform;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import tool.Cooldown.__ClosureCtx_14185;
import tool.Cooldown.__ClosureCtx_14183;

class StompSkeleton extends en.Mob {
    public static var N_CONSECUTIVE_STOMPS: Int = 6;
    public static var STOMP_LEN: Float = 62.4;
    public static var __eclids: Array<Int> = [16423, 32068, 38538];

    @:s public var moveTargetX: Float;
    @:s public var moveTargetY: Float;
    @:s public var moveTargetTime: Float;
    @:s public var moveTargetReached: Bool;
    public var vx: tool.SmoothDamp.Ref = new tool.SmoothDamp.Ref(0.0);
    public var vy: tool.SmoothDamp.Ref = new tool.SmoothDamp.Ref(0.0);
    @:s public var consecutiveStompCount: Int;
    @:s public var stompGroundY: Int;
    public var stompGroundXMin: Int;
    public var stompGroundXMax: Int;
    @:s public var stompGroundXStart: Int;
    public var hellStompInf: Rows.MobSkillRow;
    public var hellStomp: tool.skill.OldMobSkill;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "StompSkeleton", dmgTier, lifeTier);
        this.hei = 48.0;
        this.radius = 16.32;
        super.setAffectResist(23, 1.0);
        super.setAffectResist(8, 1.0);
        super.setAffectResist(15, 1.0);
        super.setAffectResist(133, 1.0);
        this.moveTargetReached = true;
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.StompSkeleton {
        var e: en.mob.StompSkeleton = new en.mob.StompSkeleton(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function init(): Void {
        super.init();
        if (this.cd.fastCheck.exists(142606336)) {
            this.stopHellStomp();
            var map: LevelMap = this._level.map;
            var cx2: Int = this.cx;
            var groundY: Int = map.getGroundY(cx2, this.cy);
            var pf: Platform = map.platformGrid[cx2 + groundY * map.wid];
            super.setPosCase(this.cx, pf.walkY, null, null);
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/StompSkeleton.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/StompSkeleton0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("fall", 11, null, function(): Bool {
        var get2: LevelMap;
        var levelMap: LevelMap;
        var arg0Cx: Int;
        var n: Int;
        var arg0Yr: Float;
        var levelMap2: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var value: LevelMap;
        var cx: Int;
        var cy: Int;
        var flag2: Bool;
        flag = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && { var value = (this._level == null ? null : this._level.map); var cx = this.cx; var cy = this.cy; cx >= 0 && cx < value.wid && cy >= 0 && cy < value.hei && value.collisions[cx + cy * value.wid] & 512 != 0; });
        if (flag) {
            return false;
        }
        return !(this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab);
    });
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
        var get2: LevelMap;
        var levelMap: LevelMap;
        var arg0Cx: Int;
        var n: Int;
        var arg0Yr: Float;
        var levelMap2: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var value: LevelMap;
        var cx: Int;
        var cy: Int;
        flag = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && { var value = (this._level == null ? null : this._level.map); var cx = this.cx; var cy = this.cy; cx >= 0 && cx < value.wid && cy >= 0 && cy < value.hei && value.collisions[cx + cy * value.wid] & 512 != 0; });
        if (flag) {
            return this.cd.fastCheck.exists(65011712);
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("walk", 1, 1.1, this.isWalking);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
        this.spr.get_anim().registerTransition("idle", "atkPreLoad", "idleAtkLoad", null, null, null);
        this.spr.get_anim().registerTransition("atkLand", "idle", "atkLandIdle", null, null, null);
    }

    public override function initSkills(): Void {
        super.initSkills();
        this.hellStompInf = super.getOldSkillInfos("stompHell");
        this.hellStomp = super.createOldMobSkill(this.hellStompInf);
        this.hellStomp.addFrontRect(this.hellStompInf.radius, 3.0, null, null, null);
        this.hellStomp.dynOnChargeStart = function() {
        this.hellStomp.playChargeSfx(null, null);
        this.spr.get_anim().play("atkPreLoad", null, null).loop(null);
        this.stompGroundY = this.get_pf().walkY;
        this.stompGroundXMin = this.get_pf().left;
        var pf: Platform = this.get_pf();
        this.stompGroundXMax = pf.left + pf.wid - 1;
        this.stompGroundXStart = this.cx;
    };
        this.hellStomp.dynOnExecute = function(_arg: Float) {
        this.stopMove();
        this.consecutiveStompCount = en.mob.StompSkeleton.N_CONSECUTIVE_STOMPS;
        this.cd._setF(142606336, 99999.0 * this.cd.baseFps, false);
        var play: AnimManager = this.spr.get_anim().play("atkLoad", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = 0.5;
        }
        play.play("atk", 1, true);
        this.lockAiS(99999.0);
        this.hasGravity = false;
        this.setDepth(Const.DP_FOREGROUND);
        this.collisionMode = CollisionMode.None;
    };
        this.hellStomp.dynOnInterrupt = function(_arg): Void { this.stopHellStomp(); };
        this.hellStomp.canUse = () -> this.get_pf() != null;
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("jump");
        var a: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        a.addFrontRect(inf.radius, 3.0, null, null, null);
        a.dynOnExecute = function(value: Float): Void {
            a.playReleaseSfx(null, null);
            var mvWalk: tool.mv.MobWalk = this.get_mvWalk();
            var aTarget: Entity = this.aTarget;
            mvWalk.hJump(-(aTarget == null ? this.dir : ((this.cx + this.xr : Float) * 24.0 > (aTarget.cx + aTarget.xr) * 24.0 ? -1 : 1)) * cast(inf.props.distance, Float), 0.5, 1.2, false);
            this.cd._setF(562036736, 2.0 * this.cd.baseFps, false);
            this._level.fx.landSmoke((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null);
        };
    }

    public override function fixedUpdate(): Void {
        this.moveToStep();
        super.fixedUpdate();
        var dead: Bool;
        if (this.aTarget != null) {
            var aTarget: Entity = this.aTarget;
            dead = !(aTarget.life > 0 && !aTarget.destroyed);
        } else {
            dead = true;
        }
        if (dead) {
            if (this.cd.fastCheck.exists(142606336)) {
                this.stopHellStomp();
            }
            return;
        }
        if (this.cd.fastCheck.exists(142606336)) {
            if (this.cd.fastCheck.exists(144703488)) {
                this.dy += cast(this.hellStompInf.props.speed, Float);
                if ((this.cy + this.yr) * 24.0 >= this.stompGroundY * 24) {
                    var keepLeft: Bool = true;
                    var keepRight: Bool = true;
                    for (d in 0...(this.stompGroundXMax - this.stompGroundXMin)) {
                        var cxL: Int = this.cx + d * -1;
                        var cxR: Int = this.cx + d;
                        var hitL: Bool;
                        if (keepLeft) {
                            hitL = (this._level == null ? null : this._level.map).hasColl(cxL, this.stompGroundY + 1);
                        } else {
                            hitL = false;
                        }
                        var edgeL: Bool;
                        if (hitL) {
                            edgeL = !(this._level == null ? null : this._level.map).hasColl(cxL, this.stompGroundY);
                            keepLeft = edgeL;
                        } else {
                            edgeL = false;
                            keepLeft = edgeL;
                        }
                        if (edgeL) {
                            var fnL: (Float, Float, Dynamic) -> Void = this.shockWaveHit;
                            var xL: Float = (cxL + 0.5) * 24.0;
                            var yL: Float = (this.stompGroundY + 1) * 24;
                            var pL: Dynamic = this.hellStompInf.props.power2;
                            var waveL = () -> fnL(xL, yL, pL);
                            this.delayer.addS(null, waveL, d * 0.05);
                        }
                        var hitR: Bool;
                        if (keepRight) {
                            hitR = (this._level == null ? null : this._level.map).hasColl(cxR, this.stompGroundY + 1);
                        } else {
                            hitR = false;
                        }
                        var edgeR: Bool;
                        if (hitR) {
                            edgeR = !(this._level == null ? null : this._level.map).hasColl(cxR, this.stompGroundY);
                            keepRight = edgeR;
                        } else {
                            edgeR = false;
                            keepRight = edgeR;
                        }
                        if (edgeR) {
                            var fnR: (Float, Float, Dynamic) -> Void = this.shockWaveHit;
                            var xR: Float = (cxR + 0.5) * 24.0;
                            var yR: Float = (this.stompGroundY + 1) * 24;
                            var pR: Dynamic = this.hellStompInf.props.power2;
                            var waveR = () -> fnR(xR, yR, pR);
                            this.delayer.addS(null, waveR, d * 0.05);
                        }
                    }
                    this._level.viewport.shakeS(0.0, 1.5, 1.0);
                    this._level.viewport.bumpAng(1.57, 2.0);
                    this.hellStomp.playHitSfx(null, null);
                    this.cd._unsetK(144703488);
                    super.cancelVelocities();
                    this.consecutiveStompCount--;
                    var play: AnimManager = this.spr.get_anim().play("atkLand", null, null);
                    if (!play.destroyed && play.stack.length > 0) {
                        play.stack[play.stack.length - 1].speed = this.consecutiveStompCount == 0 ? 1.0 : 3.0;
                    }
                    if (this.consecutiveStompCount > 0) {
                        var anim: AnimManager = this.spr.get_anim();
                        anim.play("atkLoad", 1, true);
                        if (!anim.destroyed && anim.stack.length > 0) {
                            anim.stack[anim.stack.length - 1].speed = 0.5;
                        }
                        anim.play("atk", 99999, true);
                    }
                }
            } else {
                if (this.consecutiveStompCount > 0) {
                    var targetX: Float = this.stompGroundXStart * 24 + en.mob.StompSkeleton.STOMP_LEN * (en.mob.StompSkeleton.N_CONSECUTIVE_STOMPS - this.consecutiveStompCount + 1) * this.dir;
                    var chargeY: Float = (this.stompGroundY - cast(this.hellStompInf.props.height, Float)) * 24.0;
                    if (targetX < this.stompGroundXMin * 24 || this.stompGroundXMax * 24 < targetX) {
                        this.stopHellStomp();
                    } else {
                        this.moveTo(targetX, chargeY, 0.15);
                        var px: Float = (this.cx + this.xr) * 24.0;
                        var py: Float = (this.cy + this.yr) * 24.0;
                        if (Math.sqrt((px - targetX) * (px - targetX) + (py - chargeY) * (py - chargeY)) < 2.0) {
                            this.stopMove();
                            this.cd._setF(144703488, 99999.0 * this.cd.baseFps, false);
                            super.setAffectS(63, 99999.0);
                        }
                    }
                } else {
                    this.stopHellStomp();
                }
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.cd.fastCheck.exists(144703488) && !this.cd._hasSetF(597688320, 0.03 * this.cd.baseFps, false)) {
            tool.OnionSkin.fromEntity(this, null, 16737860, 0.4, 0.5);
        }
    }

    public override function onTouchWall(wDir: Int): Void {
        super.onTouchWall(wDir);
        if (this.cd.fastCheck.exists(142606336)) {
            this.stopHellStomp();
        }
    }

    public override function onTouchCeil(): Void {
        super.onTouchCeil();
        if (this.cd.fastCheck.exists(142606336)) {
            this.stopHellStomp();
        }
    }

    public function stopHellStomp(): Void {
        super.unlockAi();
        super.lockAiS(this.hellStompInf.lockAiAfter);
        var cd2: tool.Cooldown = this.cd;
        cd2._unsetK(142606336);
        var cd3: tool.Cooldown = this.cd;
        cd3._unsetK(144703488);
        this.hasGravity = true;
        this.stopMove();
        this.spr.get_anim().stopWithStateAnims();
        super.setDepth(Const.DP_ROOM_MAIN);
        this.collisionMode = CollisionMode.Normal;
        super.bump(0.0, -0.2, null);
    }

    public function shockWaveHit(x: Float, y: Float, power: Dynamic): Void {
        this._level.fx.behemothAttack(x, y);
        var e: tool.Team.TeamIterator;
        if (this._team == null) {
            e = null;
        } else {
            var team: tool.Team = this._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e1: Entity = e.next();
            var value: Float;
            value = (e1.cx + e1.xr) * 24.0;
            var value2: Float;
            value2 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
            var flag: Bool;
            if ((value - x) * (value - x) + (value2 - y) * (value2 - y) <= 2304.0) {
                var e1Cd: tool.Cooldown = e1.cd;
                var n: Int = 2084569088 | (this.__uid & 2097151);
                var value3: Float = 0.5 * e1.cd.baseFps;
                var flag2: Bool;
                if (e1Cd.fastCheck.exists(n)) {
                    flag2 = true;
                } else {
                    e1Cd._setF(n, value3, false);
                    flag2 = false;
                }
                flag = !flag2;
            } else {
                flag = false;
            }
            if (flag) {
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, power, null);
                a.addTag(7);
                a.addTag(9);
                a.addTag(14);
                tool.atk.AttackUtils.hit(a, e1);
            }
        }
    }

    public function moveTo(targetX: Float, targetY: Float, time: Float): Void {
        this.moveTargetX = targetX;
        this.moveTargetY = targetY;
        this.moveTargetTime = time;
        this.moveTargetReached = false;
    }

    public function moveToStep(): Void {
        var dt: Float = 0.03333333333333333;
        if (this.moveTargetReached) {
            return;
        }
        var value: Float = (this.cx + this.xr) * 24.0;
        var value2: Float = (this.cy + this.yr) * 24.0;
        var moveTargetX2: Float = this.moveTargetX;
        if (Math.sqrt((value - moveTargetX2) * (value - moveTargetX2) + (value2 - this.moveTargetY) * (value2 - this.moveTargetY)) < 2.0) {
            this.moveTargetReached = true;
            return;
        }
        tool.SmoothDamp.update((this.cx + this.xr) * 24.0 / 24.0, this.moveTargetX / 24.0, this.vx, this.moveTargetTime, Math.POSITIVE_INFINITY, dt);
        tool.SmoothDamp.update((this.cy + this.yr) * 24.0 / 24.0, this.moveTargetY / 24.0, this.vy, this.moveTargetTime, Math.POSITIVE_INFINITY, dt);
        this.dx = this.vx.value / 30.0;
        this.dy = this.vy.value / 30.0;
    }

    public function stopMove(): Void {
        this.vx.value = 0.0;
        this.vy.value = 0.0;
        this.moveTargetReached = true;
        super.cancelVelocities();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.StompSkeleton.__eclids;
    }
}
