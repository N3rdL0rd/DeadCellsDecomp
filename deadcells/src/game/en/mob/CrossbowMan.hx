// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import libs.heaps.HParticle;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class CrossbowMan extends en.Mob {
    public static var __eclids: Array<Int> = [27370, 32068, 38538];

    public var swap: OldSkill;
    public var dodge: OldSkill;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "CrossbowMan", dmgTier, lifeTier);
        this.hei = 57.599999999999994;
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.CrossbowMan {
        var e: en.mob.CrossbowMan = new en.mob.CrossbowMan(lvl, x, y, dmgTier, lifeTier);
        tool.EntityHelper.EntityInit.spawn(e);
    }

    public function get_arrowTipTracks(): Array<Int> {
        if (this.animationTracks != null) {
            return (this.animationTracks.get(this.spr.groupName) : haxe.ds.StringMap<Dynamic>).get("Bip001 Prop1");
        }
        return null;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var lib: SpriteLib = Assets.lib.get("atlas/CrossbowMan.atlas");
        super.initSprite(lib, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap(hxd.Res.atlas.CrossbowMan0_n));
        super.setGlowColor(16744448, 16711680, null, null);
        this.animationTracks = Assets.getAnimationTracks(hxd.Res.atlas.CrossbowMan_tracks);
        this.spr.get_anim().registerStateAnim("land", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("fall", 11, null, function(): Bool {
        var flag: Bool;
        var levelMap4: LevelMap;
        var levelMap: LevelMap;
        var levelMap2: LevelMap;
        var levelMap3: LevelMap;
        if (this._level != null) {
            levelMap4 = this._level == null ? null : this._level.map;
            if (levelMap4 != null) {
                levelMap = this._level == null ? null : this._level.map;
                if (levelMap.hasColl(this.cx, this.cy + 1)) {
                    levelMap2 = this._level == null ? null : this._level.map;
                    if (this.yr >= levelMap2.getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            levelMap3 = this._level == null ? null : this._level.map;
                            flag = this.cx >= 0 && this.cx < levelMap3.wid && this.cy >= 0 && this.cy < levelMap3.hei && levelMap3.collisions[this.cx + this.cy * levelMap3.wid] & 512 != 0;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        levelMap3 = this._level == null ? null : this._level.map;
                        flag = this.cx >= 0 && this.cx < levelMap3.wid && this.cy >= 0 && this.cy < levelMap3.hei && levelMap3.collisions[this.cx + this.cy * levelMap3.wid] & 512 != 0;
                    } else {
                        flag = false;
                    }
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        if (flag) {
            return false;
        }
        return !(this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab);
    });
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
        var flag: Bool;
        var levelMap4: LevelMap;
        var levelMap: LevelMap;
        var levelMap2: LevelMap;
        var levelMap3: LevelMap;
        if (this._level != null) {
            levelMap4 = this._level == null ? null : this._level.map;
            if (levelMap4 != null) {
                levelMap = this._level == null ? null : this._level.map;
                if (levelMap.hasColl(this.cx, this.cy + 1)) {
                    levelMap2 = this._level == null ? null : this._level.map;
                    if (this.yr >= levelMap2.getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            levelMap3 = this._level == null ? null : this._level.map;
                            flag = this.cx >= 0 && this.cx < levelMap3.wid && this.cy >= 0 && this.cy < levelMap3.hei && levelMap3.collisions[this.cx + this.cy * levelMap3.wid] & 512 != 0;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        levelMap3 = this._level == null ? null : this._level.map;
                        flag = this.cx >= 0 && this.cx < levelMap3.wid && this.cy >= 0 && this.cy < levelMap3.hei && levelMap3.collisions[this.cx + this.cy * levelMap3.wid] & 512 != 0;
                    } else {
                        flag = false;
                    }
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        if (flag) {
            return this.cd.has("land");
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("walk", 1, 1.75, function(): Bool {
        var flag: Bool;
        var tooFar: Bool;
        var levelMap4: LevelMap;
        var levelMap: LevelMap;
        var levelMap2: LevelMap;
        var levelMap3: LevelMap;
        if (this._level != null) {
            levelMap4 = this._level == null ? null : this._level.map;
            if (levelMap4 != null) {
                levelMap = this._level == null ? null : this._level.map;
                if (levelMap.hasColl(this.cx, this.cy + 1)) {
                    levelMap2 = this._level == null ? null : this._level.map;
                    if (this.yr >= levelMap2.getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            levelMap3 = this._level == null ? null : this._level.map;
                            flag = this.cx >= 0 && this.cx < levelMap3.wid && this.cy >= 0 && this.cy < levelMap3.hei && levelMap3.collisions[this.cx + this.cy * levelMap3.wid] & 512 != 0;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        levelMap3 = this._level == null ? null : this._level.map;
                        flag = this.cx >= 0 && this.cx < levelMap3.wid && this.cy >= 0 && this.cy < levelMap3.hei && levelMap3.collisions[this.cx + this.cy * levelMap3.wid] & 512 != 0;
                    } else {
                        flag = false;
                    }
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        if (flag) {
            tooFar = (this.dx < 0.0 ? -this.dx : this.dx) >= 0.03;
        } else {
            tooFar = false;
        }
        if (tooFar && !this.isUnconscious() && !this.moveBlocked()) {
            return !this.aiLocked();
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "rise", null, null, null);
    }

    public override function get_shootY(): Float {
        return (this.cy + this.yr) * 24.0 - 48.0;
    }

    public override function getSkillSpeedMul(): Float {
        return super.getSkillSpeedMul() * (this.elite ? 1.5 : 1.0);
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("shoot");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.canUse = () -> !this.cd.has("melee");
        atk.addFrontRect((11:Float) * (this.elite ? 2 : 1), 3.0, null, null, null);
        atk.dynOnChargeStart = () -> {
        var dir3: Int;
        var flag: Bool;
        if (this.moveBlocked()) {
            var aTarget: Entity = this.aTarget;
            var dir: Int = this.dir;
            if (aTarget == null) {
                dir3 = this.dir;
            } else {
                if ((aTarget.cx + aTarget.xr) * 24.0 < (this.cx + this.xr : Float) * 24.0) {
                    dir3 = -1;
                } else {
                    dir3 = 1;
                }
            }
            flag = dir != dir3;
        } else {
            flag = false;
        }
        if (flag) {
            return;
        }
        atk.playChargeSfx(null, null);
        var play: AnimManager = this.spr.get_anim().play(inf.chargeAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf.chargeAnimSpd, Float);
        }
        play.stopOnLastFrame();
        this.lookAt(this.aTarget);
        return;
    };
        atk.dynOnAttackAnim = () -> {
        var play: AnimManager = this.spr.get_anim().play(inf.execAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
        }
        return;
    };
        atk.dynOnExecute = function(value: Float): Void {
            atk.playReleaseSfx(null, null);
            var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
            var nbArrows: Int = this.elite ? 2 : 1;
            this.throwArrows(nbArrows, a);
            var oldSkill: OldSkill = this.getOldSkill("ark2");
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "ark2";
            }
            this.queueAttack(Std.downcast(oldSkill, tool.skill.OldMobSkill), false, null);
        };
        var inf4: Rows.MobSkillRow = super.getOldSkillInfos("ark2");
        var atk3: tool.skill.OldMobSkill = super.createOldMobSkill(inf4);
        atk3.addFrontRect((11:Float) * (this.elite ? 2 : 1), 3.0, null, null, null);
        atk3.dynOnChargeStart = () -> {
        var flag: Bool;
        if (this.moveBlocked()) {
            var aTarget: Entity = this.aTarget;
            flag = this.dir != (aTarget == null ? this.dir : ((aTarget.cx + aTarget.xr) * 24.0 < (this.cx + this.xr : Float) * 24.0 ? -1 : 1));
        } else {
            flag = false;
        }
        if (flag) {
            return;
        }
        atk3.playChargeSfx(null, null);
        var play: AnimManager = this.spr.get_anim().play(inf4.chargeAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf4.chargeAnimSpd, Float);
        }
        play.stopOnLastFrame();
        this.lookAt(this.aTarget);
        return;
    };
        atk3.dynOnAttackAnim = () -> {
        var play: AnimManager = this.spr.get_anim().play(inf4.execAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf4.execAnimSpd, Float);
        }
        return;
    };
        atk3.dynOnExecute = (inf) -> {
        atk3.playReleaseSfx(null, null);
        this.throwArrows(2, tool.atk.AttackUtils.createFromMob(this, inf4.power, null), true);
        return;
    };
        var inf2: Rows.MobSkillRow = super.getOldSkillInfos("atkMelee");
        var atk2: tool.skill.OldMobSkill = super.createOldMobSkill(inf2);
        atk2.addFrontCircle(inf2.radius, null, null);
        atk2.dynOnChargeStart = () -> {
        var flag: Bool;
        if (this.moveBlocked()) {
            var aTarget: Entity = this.aTarget;
            flag = this.dir != (aTarget == null ? this.dir : ((aTarget.cx + aTarget.xr) * 24.0 < (this.cx + this.xr : Float) * 24.0 ? -1 : 1));
        } else {
            flag = false;
        }
        if (flag) {
            return;
        }
        this.cd.setF("melee", 3.0 * this.cd.baseFps, false);
        var play: AnimManager = this.spr.get_anim().play(inf2.chargeAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf2.chargeAnimSpd, Float);
        }
        play.stopOnLastFrame();
        atk2.playChargeSfx(null, null);
        this.lookAt(this.aTarget);
        return;
    };
        atk2.dynOnAttackAnim = () -> {
        var play: AnimManager = this.spr.get_anim().play(inf2.execAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf2.execAnimSpd, Float);
        }
        return;
    };
        atk2.dynOnExecute = (atk) -> {
        var p: HParticle = this._level.fx.playEnmAnimTop("FXCrossbowManAtkMelee", ((this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0) : Float), ((this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0) : Float), this.dir, 1.0, atk2.getCastSpeed(), null);
        this._level.fx.stoneExplosion((this.cx + this.xr) * 24.0 + this.dir * 2 * 24, (this.cy + this.yr) * 24.0, 19.200000000000003, 4940167, null, null);
        this._level.fx.meleeAtkBlow((this.cx + this.xr) * 24.0 + this.dir * 2 * 24, (this.cy + this.yr) * 24.0, 72.0, 16701503, 9717936);
        this._level.viewport.shakeS(0.3, 0.5, 0.3);
        atk2.playReleaseSfx(null, null);
        return;
    };
        atk2.dynOnTouchEntity = (inf) -> {
        if (tool.atk.AttackUtils.createFromMobAndHit(this, inf2.power, null, inf).isSuccess()) {
            inf.bump((inf == null ? this.dir : ((inf.cx + inf.xr) * 24.0 < (this.cx + this.xr : Float) * 24.0 ? -1 : 1)) * (0.4 + (Math.random() * 0.19999999999999996 : Float)) * cast(inf2.props.bump, Float), -(0.1 + Math.random() * 0.1 : Float) * cast(inf2.props.bump, Float), null);
        }
        return;
    };
        var inf3: Rows.MobSkillRow = super.getOldSkillInfos("swap");
        this.swap = new OldSkill(inf3.id, this, function(_arg: Float) {
        this._level.fx.dash(this, cast(this.swap.data, Int), 7628951);
        this._level.fx.smokeBomb((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 48.0, 7628951, null, null);
        this.setPosCase(this.cx + (cast(this.swap.data, Int) : Int) * 3, this.cy, null, null);
        this.bump(cast(this.swap.data, Int) * 0.4, 0.0, null);
        this.swap.playReleaseSfx(null, null);
    });
        this.swap.useSoundsFromMob(inf3);
        this.swap.setTimers(inf3.charge, inf3.coolDown, null);
        this.swap.dynOnCharging = function(r): Void { this._level.fx.chargeCaster(this, r, 7628951); };
        inf3 = super.getOldSkillInfos("dodge");
        this.dodge = new OldSkill(inf3.id, this, function(_arg: Float) {
        this._level.fx.dash(this, cast(this.dodge.data, Int), 7628951);
        this.get_mvWalk().hJump((cast(this.dodge.data, Int) : Int) * 3, 0.5, 2.0, false);
        this.dodge.playReleaseSfx(null, null);
    });
        this.dodge.useSoundsFromMob(inf3);
        this.dodge.setTimers(inf3.charge, inf3.coolDown, null);
    }

    public function throwArrows(nbArrows: Int, a: tool.atk.AttackData, isCritical: Bool = false): Void {
        var speed: Null<Float>;
        var b: en.Bullet;
        var diffHeight: Float;
        var value: Null<Float>;
        var ang: Float = (this.dir == 1 ? 0.0 : 3.14);
        for (i in 0...nbArrows) {
            if (isCritical) {
                speed = super.getOldSkillInfos("ark2").props.speed;
            } else {
                speed = super.getOldSkillInfos("shoot").props.speed;
            }
            if (speed == null) {
                speed = 1.0;
            }
            b = new en.Bullet(this, a, ang, speed, "smallArrow");
            b.init();
            diffHeight = i * 22 - (nbArrows == 2 ? 8.0 * (1.0 + (this.sprScaleY - 1.0) * 4.0) : 0.0);
            b.setPosPixel((b.cx + b.xr) * 24.0, (b.cy + b.yr) * 24.0 - b.hei * 0.5 + diffHeight);
            b.noCounterBullet = true;
            this._level.fx.playAnimOld("shot", (b.cx + b.xr) * 24.0, (b.cy + b.yr) * 24.0 - b.hei * 0.5, this.dir, null, null, null);
            b.enableHeroFalling(null);
            b.maxDist = (cast 11) * 24.0;
            b.tail = en.BulletTail.Line(16711680, 1.0, null);
            b.spr.set(null, "explosiveArrow");
            b.ammoSkin = "brokenExplosiveArrow";
            value = cast 2;
            b.removeAllLights(true);
            b.createLight(16711680, 1.2 * cast(value, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
            b.onFixedUpdate = () -> this._level.fx.candleFire(b.spr != null ? b.spr.x : (b.cx + b.xr) * 24.0, b.spr != null ? b.spr.y : (b.cy + b.yr) * 24.0);
            b.beforeHit = function(e: Entity, a: tool.atk.AttackData) {
                if (e.life > 0 && !e.destroyed && Std.is(e, en.Hero) && e.affects[124].length > 0 && this.life > 0 && !this.destroyed && this.cd != null) {
                    this.cd.setF("noDamageFromOtherArrow", 0.3 * this.cd.baseFps, false);
                }
            };
            b.onBulletHit = (e: Entity, a: tool.atk.AttackData) -> {
                if (!e.dontStopBullets) {
                    this.explode(b, a, e, isCritical);
                }
            };
            b.onBlock = (byEnt: Bool) -> {
                this.explode(b, a, null, null);
                if (this.life > 0 && !this.destroyed && this.cd != null) {
                    this.cd.setF("noDamageFromOtherArrow", 0.3 * this.cd.baseFps, false);
                }
            };
            this._level.fx.shoot(super.get_shootX(), this.get_shootY(), Math.atan2(b.dy + b.bdy, b.dx + b.bdx), 16711680);
        }
    }

    public function explode(b: en.Bullet, ta: tool.atk.AttackData, te: Entity, isCritical: Null<Bool> = false): Void {
        var pickFlag: Bool = false;
        var pickLimit: Null<Int> = null;
        var range: Null<Int>;
        this._level.fx.deflagration((b.cx + b.xr) * 24.0, (b.cy + b.yr) * 24.0 - b.hei * 0.5, 24 * (cast(super.getOldSkillInfos("shoot").props.range, Int) : Int), 16701503, 9717936);
        this._level.viewport.shakeS(0.6, 0.2, 0.5);
        if (this.life > 0 && !this.destroyed && this.cd != null && this.cd.has("noDamageFromOtherArrow")) {
            return;
        }
        var oldSkill: OldSkill = super.getOldSkill("shoot");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "shoot";
        }
        Std.downcast(oldSkill, tool.skill.OldMobSkill).playHitSfx(null, null);
        var e: tool.Team.TeamIterator;
        if (this._team == null) {
            e = null;
        } else {
            var team: tool.Team = this._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e2: Entity;
            e2 = e.next();
            var distCase: Float;
            if (e2 == null) {
                distCase = 99999.0;
            } else {
                var distSq: Float;
                if (e2 == null) {
                    distSq = 99999.0;
                } else {
                    var bCx: Int;
                    bCx = b.cx;
                    var bCx2: Float;
                    bCx2 = b.cx;
                    var bXr: Float;
                    bXr = b.xr;
                    var value2: Float;
                    value2 = bCx2 + b.xr;
                    var e1Cx: Int;
                    e1Cx = e2.cx;
                    var e1Cx2: Float;
                    e1Cx2 = e2.cx;
                    var e1Xr: Float;
                    e1Xr = e2.xr;
                    var value3: Float;
                    value3 = value2 - (e1Cx2 + e2.xr);
                    var bCy: Int;
                    bCy = b.cy;
                    var bCy2: Float;
                    bCy2 = b.cy;
                    var bYr: Float;
                    bYr = b.yr;
                    var value4: Float;
                    value4 = bCy2 + b.yr;
                    var bHei: Float;
                    bHei = b.hei;
                    var value5: Float;
                    value5 = value4 - 0.020833333333333332 * b.hei;
                    var e1Cy: Int;
                    e1Cy = e2.cy;
                    var e1Cy2: Float;
                    e1Cy2 = e2.cy;
                    var e1Yr: Float;
                    e1Yr = e2.yr;
                    var value6: Float;
                    value6 = e1Cy2 + e2.yr;
                    var e1Hei: Float;
                    e1Hei = e2.hei;
                    var value7: Float;
                    value7 = value5 - (value6 - 0.020833333333333332 * e2.hei);
                    distSq = value3 * value3 + value7 * value7;
                }
                distCase = Math.sqrt(distSq);
            }
            var canBeHitByThis: Bool;
            canBeHitByThis = e2.canBeHitBy(this);
            var oldSkillInfos: Rows.MobSkillRow = super.getOldSkillInfos("shoot");
            var props2: Rows.MobSkillRowProps = oldSkillInfos.props;
            range = oldSkillInfos.props.range;
            var flag: Bool;
            if (e2.life > 0 && !e2.destroyed && canBeHitByThis && cast(range, Int) >= distCase) {
                var flag2: Bool;
                if (!Std.is(e2, en.inter.Door) && !Std.is(e2, en.active.EtheralDoorSocle)) {
                    flag2 = false;
                } else {
                    var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                    var e1Cx3: Int;
                    e1Cx3 = e2.cx;
                    var e1Cy3: Int;
                    e1Cy3 = e2.cy;
                    if (e1Cx3 >= 0 && e1Cx3 < levelMap.wid && e1Cy3 >= 0 && e1Cy3 < levelMap.hei) {
                        var wid2: Int;
                        wid2 = levelMap.wid;
                        flag2 = levelMap.collisions[e1Cx3 + e1Cy3 * levelMap.wid] & 1 != 0;
                    } else {
                        flag2 = true;
                    }
                }
                if (flag2) {
                    var e1Cx4: Int;
                    e1Cx4 = e2.cx;
                    var leftECx: Int;
                    leftECx = e2.cx - 1;
                    var e1Cy4: Int;
                    e1Cy4 = e2.cy;
                    flag = super.sightCheckCase(leftECx, e2.cy, (null : Null<Int>)) || super.sightCheckCase(e2.cx + 1, e2.cy, (null : Null<Int>));
                } else {
                    var cx2: Int;
                    cx2 = this.cx;
                    var cx3: Float;
                    cx3 = this.cx;
                    var xr2: Float;
                    xr2 = this.xr;
                    var n2: Int;
                    n2 = Std.int((cx3 + this.xr) * 24.0 / 24.0);
                    var cy2: Int;
                    cy2 = this.cy;
                    var cy3: Float;
                    cy3 = this.cy;
                    var yr2: Float;
                    yr2 = this.yr;
                    var value8: Float;
                    value8 = (cy3 + this.yr) * 24.0;
                    var hei: Float;
                    hei = this.hei;
                    var y: Int;
                    y = Std.int((value8 - this.hei * 0.5) / 24.0);
                    var e1Cx5: Int;
                    e1Cx5 = e2.cx;
                    var e1Cx6: Float;
                    e1Cx6 = e2.cx;
                    var e1Xr2: Float;
                    e1Xr2 = e2.xr;
                    var n4: Int;
                    n4 = Std.int((e1Cx6 + e2.xr) * 24.0 / 24.0);
                    var e1Cy5: Int;
                    e1Cy5 = e2.cy;
                    var e1Cy6: Float;
                    e1Cy6 = e2.cy;
                    var e1Yr2: Float;
                    e1Yr2 = e2.yr;
                    var value9: Float;
                    value9 = (e1Cy6 + e2.yr) * 24.0;
                    var e1Hei2: Float;
                    e1Hei2 = e2.hei;
                    var y2: Int;
                    y2 = Std.int((value9 - e2.hei * 0.5) / 24.0);
                    if (pickLimit != null) {
                        var n6: Int;
                        n6 = n2;
                        var n7: Int;
                        n7 = y;
                        var n8: Int;
                        n8 = n4;
                        var n9: Int;
                        n9 = y2;
                        var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                        var levelMap3: LevelMap;
                        var flag3: Bool;
                        if (n2 >= 0 && n2 < levelMap2.wid && y >= 0 && y < levelMap2.hei) {
                            var flag4: Bool;
                            if (n2 >= 0 && n2 < levelMap2.wid && y >= 0 && y < levelMap2.hei) {
                                var wid3: Int;
                                wid3 = levelMap2.wid;
                                flag4 = levelMap2.collisions[n2 + y * levelMap2.wid] & 1 != 0;
                            } else {
                                flag4 = true;
                            }
                            if (flag4) {
                                var wid5: Int;
                                wid5 = levelMap2.wid;
                                if (levelMap2.collisions[n2 + y * levelMap2.wid] & 4 == 0) {
                                    if (pickFlag) {
                                        if (this._level == null) {
                                            levelMap3 = null;
                                        } else {
                                            levelMap3 = this._level.map;
                                        }
                                        if ((n2 >= 0 && n2 < levelMap3.wid && y >= 0 && y < levelMap3.hei) && (levelMap3.collisions[n2 + y * levelMap3.wid] & 8 != 0)) {
                                            if (levelMap3.hasColl(n2, y + 1)) {
                                                flag3 = ({ var probeY: Int = y - 1; n2 >= 0 && n2 < levelMap3.wid && probeY >= 0 && probeY < levelMap3.hei && levelMap3.collisions[n2 + probeY * levelMap3.wid] & 512 != 0; });
                                            } else {
                                                flag3 = true;
                                            }
                                        } else {
                                            flag3 = false;
                                        }
                                    } else {
                                        flag3 = false;
                                    }
                                } else {
                                    flag3 = true;
                                }
                            } else {
                                flag3 = true;
                            }
                        } else {
                            if (pickFlag) {
                                if (this._level == null) {
                                    levelMap3 = null;
                                } else {
                                    levelMap3 = this._level.map;
                                }
                                if ((n2 >= 0 && n2 < levelMap3.wid && y >= 0 && y < levelMap3.hei) && (levelMap3.collisions[n2 + y * levelMap3.wid] & 8 != 0)) {
                                    if (levelMap3.hasColl(n2, y + 1)) {
                                        flag3 = ({ var probeY: Int = y - 1; n2 >= 0 && n2 < levelMap3.wid && probeY >= 0 && probeY < levelMap3.hei && levelMap3.collisions[n2 + probeY * levelMap3.wid] & 512 != 0; });
                                    } else {
                                        flag3 = true;
                                    }
                                } else {
                                    flag3 = false;
                                }
                            } else {
                                flag3 = false;
                            }
                        }
                        var flag5: Bool;
                        if (!flag3) {
                            var levelMap4: LevelMap = (this._level == null ? null : this._level.map);
                            var pickLimit2: Int;
                            pickLimit2 = cast(pickLimit, Int);
                            var wid6: Int;
                            wid6 = levelMap4.wid;
                            var cellIdx: Int;
                            cellIdx = n2 + y * levelMap4.wid;
                            if (cellIdx >= levelMap4.fastSpots.length) {
                                flag5 = false;
                            } else {
                                var fastSpot: SpotFlags;
                                fastSpot = levelMap4.fastSpots[cellIdx];
                                if (fastSpot != null && (pickLimit2 > 31 ? fastSpot.high : fastSpot.low) & 1 << pickLimit2 != 0) { flag5 = true; } else { flag5 = false; }
                            }
                        } else {
                            flag5 = true;
                        }
                        var flag6: Bool;
                        if (flag5) {
                            var levelMap5: LevelMap = (this._level == null ? null : this._level.map);
                            var levelMap6: LevelMap;
                            var flag7: Bool;
                            if (n4 >= 0 && n4 < levelMap5.wid && y2 >= 0 && y2 < levelMap5.hei) {
                                var flag8: Bool;
                                if (n4 >= 0 && n4 < levelMap5.wid && y2 >= 0 && y2 < levelMap5.hei) {
                                    var wid7: Int;
                                    wid7 = levelMap5.wid;
                                    flag8 = levelMap5.collisions[n4 + y2 * levelMap5.wid] & 1 != 0;
                                } else {
                                    flag8 = true;
                                }
                                if (flag8) {
                                    var wid8: Int;
                                    wid8 = levelMap5.wid;
                                    if (levelMap5.collisions[n4 + y2 * levelMap5.wid] & 4 == 0) {
                                        if (pickFlag) {
                                            if (this._level == null) {
                                                levelMap6 = null;
                                            } else {
                                                levelMap6 = this._level.map;
                                            }
                                            if ((n4 >= 0 && n4 < levelMap6.wid && y2 >= 0 && y2 < levelMap6.hei) && (levelMap6.collisions[n4 + y2 * levelMap6.wid] & 8 != 0)) {
                                                if (levelMap6.hasColl(n4, y2 + 1)) {
                                                    flag7 = ({ var probeY: Int = y2 - 1; n4 >= 0 && n4 < levelMap6.wid && probeY >= 0 && probeY < levelMap6.hei && levelMap6.collisions[n4 + probeY * levelMap6.wid] & 512 != 0; });
                                                } else {
                                                    flag7 = true;
                                                }
                                            } else {
                                                flag7 = false;
                                            }
                                        } else {
                                            flag7 = false;
                                        }
                                    } else {
                                        flag7 = true;
                                    }
                                } else {
                                    flag7 = true;
                                }
                            } else {
                                if (pickFlag) {
                                    if (this._level == null) {
                                        levelMap6 = null;
                                    } else {
                                        levelMap6 = this._level.map;
                                    }
                                    if ((n4 >= 0 && n4 < levelMap6.wid && y2 >= 0 && y2 < levelMap6.hei) && (levelMap6.collisions[n4 + y2 * levelMap6.wid] & 8 != 0)) {
                                        if (levelMap6.hasColl(n4, y2 + 1)) {
                                            flag7 = ({ var probeY: Int = y2 - 1; n4 >= 0 && n4 < levelMap6.wid && probeY >= 0 && probeY < levelMap6.hei && levelMap6.collisions[n4 + probeY * levelMap6.wid] & 512 != 0; });
                                        } else {
                                            flag7 = true;
                                        }
                                    } else {
                                        flag7 = false;
                                    }
                                } else {
                                    flag7 = false;
                                }
                            }
                            var flag9: Bool;
                            if (!flag7) {
                                var levelMap7: LevelMap = (this._level == null ? null : this._level.map);
                                var pickLimit3: Int;
                                pickLimit3 = cast(pickLimit, Int);
                                var wid9: Int;
                                wid9 = levelMap7.wid;
                                var cellIdx: Int;
                                cellIdx = n4 + y2 * levelMap7.wid;
                                if (cellIdx >= levelMap7.fastSpots.length) {
                                    flag9 = false;
                                } else {
                                    var fastSpot2: SpotFlags;
                                    fastSpot2 = levelMap7.fastSpots[cellIdx];
                                    if (fastSpot2 != null && (pickLimit3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << pickLimit3 != 0) { flag9 = true; } else { flag9 = false; }
                                }
                            } else {
                                flag9 = true;
                            }
                            flag6 = !flag9;
                        } else {
                            flag6 = true;
                        }
                        if (flag6) {
                            flag = false;
                        } else {
                            var dy: Int;
                            dy = y2 - y;
                            var diff: Int;
                            diff = n4 - n2;
                            var absDy: Int;
                            absDy = (dy < 0 ? -dy : dy);
                            var absDiff: Int;
                            absDiff = (diff < 0 ? -diff : diff);
                            var flag10: Bool;
                            flag10 = absDy > absDiff;
                            if (flag10) {
                                n6 = y;
                                n7 = n2;
                                n8 = y2;
                                n9 = n4;
                            }
                            if (n8 < n6) {
                                var n16: Int;
                                n16 = n6;
                                n6 = n8;
                                n8 = n16;
                                var n17: Int;
                                n17 = n7;
                                n7 = n9;
                                n9 = n17;
                            }
                            var diff2: Int;
                            diff2 = n8 - n6;
                            var diff3: Int;
                            diff3 = n9 - n7;
                            var absDiff3: Int;
                            var absDiff2: Int = (diff3 < 0 ? -diff3 : diff3);
                            absDiff3 = Math.floor(absDiff2);
                            var n22: Int;
                            n22 = Math.floor(diff2 / 2.0);
                            var n23: Int;
                            n23 = n7;
                            var n24: Int;
                            n24 = (n7 < n9 ? 1 : -1);
                            var flag11: Bool;
                            flag11 = true;
                            if (flag10) {
                                var n25: Int;
                                n25 = n8 + 1;
                                for (i in n6...n25) {
                                    var levelMap8: LevelMap = (this._level == null ? null : this._level.map);
                                    var levelMap9: LevelMap;
                                    var flag12: Bool;
                                    if (n23 >= 0 && n23 < levelMap8.wid && i >= 0 && i < levelMap8.hei) {
                                        var flag13: Bool;
                                        if (n23 >= 0 && n23 < levelMap8.wid && i >= 0 && i < levelMap8.hei) {
                                            var wid4: Int;
                                            wid4 = levelMap8.wid;
                                            flag13 = levelMap8.collisions[n23 + i * levelMap8.wid] & 1 != 0;
                                        } else {
                                            flag13 = true;
                                        }
                                        if (flag13) {
                                            var wid10: Int;
                                            wid10 = levelMap8.wid;
                                            if (levelMap8.collisions[n23 + i * levelMap8.wid] & 4 == 0) {
                                                if (pickFlag) {
                                                    if (this._level == null) {
                                                        levelMap9 = null;
                                                    } else {
                                                        levelMap9 = this._level.map;
                                                    }
                                                    if ((n23 >= 0 && n23 < levelMap9.wid && i >= 0 && i < levelMap9.hei) && (levelMap9.collisions[n23 + i * levelMap9.wid] & 8 != 0)) {
                                                        if (levelMap9.hasColl(n23, i + 1)) {
                                                            flag12 = ({ var probeY: Int = i - 1; n23 >= 0 && n23 < levelMap9.wid && probeY >= 0 && probeY < levelMap9.hei && levelMap9.collisions[n23 + probeY * levelMap9.wid] & 512 != 0; });
                                                        } else {
                                                            flag12 = true;
                                                        }
                                                    } else {
                                                        flag12 = false;
                                                    }
                                                } else {
                                                    flag12 = false;
                                                }
                                            } else {
                                                flag12 = true;
                                            }
                                        } else {
                                            flag12 = true;
                                        }
                                    } else {
                                        if (pickFlag) {
                                            if (this._level == null) {
                                                levelMap9 = null;
                                            } else {
                                                levelMap9 = this._level.map;
                                            }
                                            if ((n23 >= 0 && n23 < levelMap9.wid && i >= 0 && i < levelMap9.hei) && (levelMap9.collisions[n23 + i * levelMap9.wid] & 8 != 0)) {
                                                if (levelMap9.hasColl(n23, i + 1)) {
                                                    flag12 = ({ var probeY: Int = i - 1; n23 >= 0 && n23 < levelMap9.wid && probeY >= 0 && probeY < levelMap9.hei && levelMap9.collisions[n23 + probeY * levelMap9.wid] & 512 != 0; });
                                                } else {
                                                    flag12 = true;
                                                }
                                            } else {
                                                flag12 = false;
                                            }
                                        } else {
                                            flag12 = false;
                                        }
                                    }
                                    var flag14: Bool;
                                    if (!flag12) {
                                        var levelMap10: LevelMap = (this._level == null ? null : this._level.map);
                                        var pickLimit4: Int;
                                        pickLimit4 = cast(pickLimit, Int);
                                        var wid11: Int;
                                        wid11 = levelMap10.wid;
                                        var cellIdx: Int;
                                        cellIdx = n23 + i * levelMap10.wid;
                                        if (cellIdx >= levelMap10.fastSpots.length) {
                                            flag14 = false;
                                        } else {
                                            var fastSpot3: SpotFlags;
                                            fastSpot3 = levelMap10.fastSpots[cellIdx];
                                            if (fastSpot3 != null && (pickLimit4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << pickLimit4 != 0) { flag14 = true; } else { flag14 = false; }
                                        }
                                    } else {
                                        flag14 = true;
                                    }
                                    if (!flag14) {
                                        flag11 = false;
                                        break;
                                    }
                                    var diff: Int;
                                    diff = n22 - absDiff3;
                                    n22 = diff;
                                    if (diff < 0) {
                                        n23 += n24;
                                        n22 += diff2;
                                    }
                                }
                            } else {
                                var n28: Int;
                                n28 = n8 + 1;
                                for (i2 in n6...n28) {
                                    var levelMap11: LevelMap = (this._level == null ? null : this._level.map);
                                    var levelMap12: LevelMap;
                                    var flag15: Bool;
                                    if (i2 >= 0 && i2 < levelMap11.wid && n23 >= 0 && n23 < levelMap11.hei) {
                                        var flag16: Bool;
                                        if (i2 >= 0 && i2 < levelMap11.wid && n23 >= 0 && n23 < levelMap11.hei) {
                                            var wid12: Int;
                                            wid12 = levelMap11.wid;
                                            flag16 = levelMap11.collisions[i2 + n23 * levelMap11.wid] & 1 != 0;
                                        } else {
                                            flag16 = true;
                                        }
                                        if (flag16) {
                                            var wid13: Int;
                                            wid13 = levelMap11.wid;
                                            if (levelMap11.collisions[i2 + n23 * levelMap11.wid] & 4 == 0) {
                                                if (pickFlag) {
                                                    if (this._level == null) {
                                                        levelMap12 = null;
                                                    } else {
                                                        levelMap12 = this._level.map;
                                                    }
                                                    if ((i2 >= 0 && i2 < levelMap12.wid && n23 >= 0 && n23 < levelMap12.hei) && (levelMap12.collisions[i2 + n23 * levelMap12.wid] & 8 != 0)) {
                                                        if (levelMap12.hasColl(i2, n23 + 1)) {
                                                            flag15 = ({ var probeY: Int = n23 - 1; i2 >= 0 && i2 < levelMap12.wid && probeY >= 0 && probeY < levelMap12.hei && levelMap12.collisions[i2 + probeY * levelMap12.wid] & 512 != 0; });
                                                        } else {
                                                            flag15 = true;
                                                        }
                                                    } else {
                                                        flag15 = false;
                                                    }
                                                } else {
                                                    flag15 = false;
                                                }
                                            } else {
                                                flag15 = true;
                                            }
                                        } else {
                                            flag15 = true;
                                        }
                                    } else {
                                        if (pickFlag) {
                                            if (this._level == null) {
                                                levelMap12 = null;
                                            } else {
                                                levelMap12 = this._level.map;
                                            }
                                            if ((i2 >= 0 && i2 < levelMap12.wid && n23 >= 0 && n23 < levelMap12.hei) && (levelMap12.collisions[i2 + n23 * levelMap12.wid] & 8 != 0)) {
                                                if (levelMap12.hasColl(i2, n23 + 1)) {
                                                    flag15 = ({ var probeY: Int = n23 - 1; i2 >= 0 && i2 < levelMap12.wid && probeY >= 0 && probeY < levelMap12.hei && levelMap12.collisions[i2 + probeY * levelMap12.wid] & 512 != 0; });
                                                } else {
                                                    flag15 = true;
                                                }
                                            } else {
                                                flag15 = false;
                                            }
                                        } else {
                                            flag15 = false;
                                        }
                                    }
                                    var flag17: Bool;
                                    if (!flag15) {
                                        var levelMap13: LevelMap = (this._level == null ? null : this._level.map);
                                        var pickLimit5: Int;
                                        pickLimit5 = cast(pickLimit, Int);
                                        var wid14: Int;
                                        wid14 = levelMap13.wid;
                                        var cellIdx: Int;
                                        cellIdx = i2 + n23 * levelMap13.wid;
                                        if (cellIdx >= levelMap13.fastSpots.length) {
                                            flag17 = false;
                                        } else {
                                            var fastSpot4: SpotFlags;
                                            fastSpot4 = levelMap13.fastSpots[cellIdx];
                                            if (fastSpot4 != null && (pickLimit5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << pickLimit5 != 0) { flag17 = true; } else { flag17 = false; }
                                        }
                                    } else {
                                        flag17 = true;
                                    }
                                    if (!flag17) {
                                        flag11 = false;
                                        break;
                                    }
                                    var diff: Int;
                                    diff = n22 - absDiff3;
                                    n22 = diff;
                                    if (diff < 0) {
                                        n23 += n24;
                                        n22 += diff2;
                                    }
                                }
                            }
                            flag = flag11;
                        }
                    } else {
                        var n31: Int;
                        n31 = n2;
                        var n32: Int;
                        n32 = y;
                        var n33: Int;
                        n33 = n4;
                        var n34: Int;
                        n34 = y2;
                        var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (pickFlag ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                        if (isPositionEmptyWithoutOneWay(n2, y) && isPositionEmptyWithoutOneWay(n4, y2)) {
                            var dy: Int;
                            dy = y2 - y;
                            var diff: Int;
                            diff = n4 - n2;
                            var absDy: Int;
                            absDy = (dy < 0 ? -dy : dy);
                            var absDiff: Int;
                            absDiff = (diff < 0 ? -diff : diff);
                            var flag18: Bool;
                            flag18 = absDy > absDiff;
                            if (flag18) {
                                n31 = y;
                                n32 = n2;
                                n33 = y2;
                                n34 = n4;
                            }
                            if (n33 < n31) {
                                var n39: Int;
                                n39 = n31;
                                n31 = n33;
                                n33 = n39;
                                var n40: Int;
                                n40 = n32;
                                n32 = n34;
                                n34 = n40;
                            }
                            var diff2: Int;
                            diff2 = n33 - n31;
                            var diff3: Int;
                            diff3 = n34 - n32;
                            var absDiff3: Int;
                            var absDiff2: Int = (diff3 < 0 ? -diff3 : diff3);
                            absDiff3 = Math.floor(absDiff2);
                            var n45: Int;
                            n45 = Math.floor(diff2 / 2.0);
                            var n46: Int;
                            n46 = n32;
                            var n47: Int;
                            n47 = (n32 < n34 ? 1 : -1);
                            var flag19: Bool;
                            flag19 = true;
                            if (flag18) {
                                var n48: Int;
                                n48 = n33 + 1;
                                for (i3 in n31...n48) {
                                    if (!isPositionEmptyWithoutOneWay(n46, i3)) {
                                        flag19 = false;
                                        break;
                                    }
                                    var diff: Int;
                                    diff = n45 - absDiff3;
                                    n45 = diff;
                                    if (diff < 0) {
                                        n46 += n47;
                                        n45 += diff2;
                                    }
                                }
                            } else {
                                var n50: Int;
                                n50 = n33 + 1;
                                for (i4 in n31...n50) {
                                    if (!isPositionEmptyWithoutOneWay(i4, n46)) {
                                        flag19 = false;
                                        break;
                                    }
                                    var diff: Int;
                                    diff = n45 - absDiff3;
                                    n45 = diff;
                                    if (diff < 0) {
                                        n46 += n47;
                                        n45 += diff2;
                                    }
                                }
                            }
                            flag = flag19;
                        } else {
                            flag = false;
                        }
                    }
                }
            } else {
                flag = false;
            }
            if (flag) {
                ta.carrier = b;
                var dps: Null<Int> = (cast(isCritical, Bool) ? super.getOldSkillInfos("ark2").props.dps : super.getOldSkillInfos("shoot").props.dps);
                ta.overrideBaseDamage(dps);
                tool.atk.AttackUtils.hit(ta, e2);
                var oldSkill2: OldSkill = super.getOldSkill("shoot");
                if (!Std.is(oldSkill2, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "shoot";
                }
                Std.downcast(oldSkill2, tool.skill.OldMobSkill).playHitSfx(null, null);
                if (!Std.is(e2, en.Mob)) {
                    var cx: Int = e2.cx;
                    var dir: Int;
                    if (e2 == null) {
                        dir = b.dir;
                    } else {
                        var bCx3: Int;
                        bCx3 = b.cx;
                        var bCx4: Float;
                        bCx4 = b.cx;
                        var bXr2: Float;
                        bXr2 = b.xr;
                        var value10: Float;
                        value10 = bCx4 + b.xr;
                        var e1Cx7: Int;
                        e1Cx7 = e2.cx;
                        var e1Cx8: Float;
                        e1Cx8 = e2.cx;
                        var e1Xr3: Float;
                        e1Xr3 = e2.xr;
                        if ((e1Cx8 + e2.xr) * 24.0 < value10 * 24.0) {
                            dir = -1;
                        } else {
                            dir = 1;
                        }
                    }
                    var rand: Float;
                    rand = dir * (0.4 + Math.random() * 0.19999999999999996);
                    var oldSkillInfos2: Rows.MobSkillRow;
                    oldSkillInfos2 = super.getOldSkillInfos("shoot");
                    var props3: Rows.MobSkillRowProps;
                    props3 = oldSkillInfos2.props;
                    var value12: Float;
                    value12 = rand * cast(oldSkillInfos2.props.bump, Float);
                    var negRand: Float;
                    negRand = -(0.1 + Math.random() * 0.1);
                    var oldSkillInfos3: Rows.MobSkillRow;
                    oldSkillInfos3 = super.getOldSkillInfos("shoot");
                    var props4: Rows.MobSkillRowProps;
                    props4 = oldSkillInfos3.props;
                    e2.bump(value12, negRand * cast(oldSkillInfos3.props.bump, Float), null);
                }
                if (ta.isSuccess()) {
                    e2.setAffectS(8, super.getOldSkillInfos("shoot").lockAiAfter * e2.getDiminishingFactor(26, 1, 3, null));
                }
            }
        }
    }

    public override function inDetectArea(e: Entity): Bool {
        var dist: Float;
        if (e == null) {
            dist = 99999.0;
        } else {
            var distSq: Float;
            if (e == null) {
                distSq = 99999.0;
            } else {
                var roundtripScale:Float = 0.020833333333333332;
                var dx: Float;
                dx = this.cx + this.xr - (e.cx + e.xr);
                var centerY: Float;
                centerY = this.cy + this.yr - roundtripScale * this.hei - (e.cy + e.yr - roundtripScale * e.hei);
                distSq = dx * dx + centerY * centerY;
            }
            dist = Math.sqrt(distSq);
        }
        var noColl: Bool;
        if ((cast 15) * (this.affects[33].length > 0 ? 0.5 : 1.0) >= dist) {
            var levelMap: LevelMap;
            if (this._level == null) {
                levelMap = null;
            } else {
                levelMap = this._level.map;
            }
            var eCx: Int = e.cx;
            var eCy: Int = e.cy;
            noColl = !(levelMap.hasColl(eCx, eCy));
        } else {
            noColl = false;
        }
        var hasColl: Bool;
        if (noColl) {
            var flag2: Bool = false;
            var n: Null<Int> = null;
            var entity: Entity = this;
            if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
                var levelMap2: LevelMap;
                if (this._level == null) {
                    levelMap2 = null;
                } else {
                    levelMap2 = this._level.map;
                }
                var eCx2: Int;
                eCx2 = e.cx;
                var eCy2: Int;
                eCy2 = e.cy;
                hasColl = levelMap2.hasColl(eCx2, eCy2);
            } else {
                hasColl = false;
            }
        if (hasColl) {
            if (!super.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>))) {
                return super.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
            }
            return true;
        }
        var cx: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
        var centerCy: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
        var eCx: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
        var eCenterCy: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
        if (n != null) {
            var n6: Int = cx;
            var n7: Int = centerCy;
            var n8: Int = eCx;
            var n9: Int = eCenterCy;
            var levelMap3: LevelMap;
            if ((this : Entity)._level == null) {
                levelMap3 = null;
            } else {
                levelMap3 = (this : Entity)._level.map;
            }
            var levelMap4: LevelMap;
            var flag3: Bool;
            if (!(cx >= 0 && cx < levelMap3.wid && centerCy >= 0 && centerCy < levelMap3.hei) || levelMap3.hasColl(cx, centerCy) && levelMap3.collisions[cx + centerCy * levelMap3.wid] & 4 == 0) {
                if (flag2) {
                    if ((this : Entity)._level == null) {
                        levelMap4 = null;
                    } else {
                        levelMap4 = (this : Entity)._level.map;
                    }
                    if (cx >= 0 && cx < levelMap4.wid && centerCy >= 0 && centerCy < levelMap4.hei) {
                        if (levelMap4.collisions[cx + centerCy * levelMap4.wid] & 8 != 0) {
                            if (levelMap4.hasColl(cx, centerCy + 1)) {
                                var rtIndex = centerCy - 1;
                                flag3 = cx >= 0 && cx < levelMap4.wid && rtIndex >= 0 && rtIndex < levelMap4.hei && levelMap4.collisions[cx + (rtIndex) * levelMap4.wid] & 512 != 0;
                            } else {
                                flag3 = true;
                            }
                        } else {
                            flag3 = false;
                        }
                    } else {
                        flag3 = false;
                    }
                } else {
                    flag3 = false;
                }
            } else {
                flag3 = true;
            }
            var flag4: Bool;
            if (!flag3) {
                var levelMap5: LevelMap;
                if ((this : Entity)._level == null) {
                    levelMap5 = null;
                } else {
                    levelMap5 = (this : Entity)._level.map;
                }
                var n10: Int;
                n10 = cast(n, Int);
                var cellIdx: Int;
                cellIdx = cx + centerCy * levelMap5.wid;
                if (cellIdx >= levelMap5.fastSpots.length) {
                    flag4 = false;
                } else {
                    var fastSpot: SpotFlags;
                    fastSpot = levelMap5.fastSpots[cellIdx];
                    if (fastSpot != null && (n10 > 31 ? fastSpot.high : fastSpot.low) & 1 << n10 != 0) { flag4 = true; } else { flag4 = false; }
                }
            } else {
                flag4 = true;
            }
            var flag5: Bool;
            if (flag4) {
                var levelMap6: LevelMap;
                if ((this : Entity)._level == null) {
                    levelMap6 = null;
                } else {
                    levelMap6 = (this : Entity)._level.map;
                }
                var levelMap7: LevelMap;
                var flag6: Bool;
                if (!(eCx >= 0 && eCx < levelMap6.wid && eCenterCy >= 0 && eCenterCy < levelMap6.hei) || levelMap6.hasColl(eCx, eCenterCy) && levelMap6.collisions[eCx + eCenterCy * levelMap6.wid] & 4 == 0) {
                    if (flag2) {
                        if ((this : Entity)._level == null) {
                            levelMap7 = null;
                        } else {
                            levelMap7 = (this : Entity)._level.map;
                        }
                        if (eCx >= 0 && eCx < levelMap7.wid && eCenterCy >= 0 && eCenterCy < levelMap7.hei) {
                            if (levelMap7.collisions[eCx + eCenterCy * levelMap7.wid] & 8 != 0) {
                                if (levelMap7.hasColl(eCx, eCenterCy + 1)) {
                                    var rtIndex = eCenterCy - 1;
                                    flag6 = eCx >= 0 && eCx < levelMap7.wid && rtIndex >= 0 && rtIndex < levelMap7.hei && levelMap7.collisions[eCx + (rtIndex) * levelMap7.wid] & 512 != 0;
                                } else {
                                    flag6 = true;
                                }
                            } else {
                                flag6 = false;
                            }
                        } else {
                            flag6 = false;
                        }
                    } else {
                        flag6 = false;
                    }
                } else {
                    flag6 = true;
                }
                var flag7: Bool;
                if (!flag6) {
                    var levelMap8: LevelMap;
                    if ((this : Entity)._level == null) {
                        levelMap8 = null;
                    } else {
                        levelMap8 = (this : Entity)._level.map;
                    }
                    var n12: Int;
                    n12 = cast(n, Int);
                    var cellIdx: Int;
                    cellIdx = eCx + eCenterCy * levelMap8.wid;
                    if (cellIdx >= levelMap8.fastSpots.length) {
                        flag7 = false;
                    } else {
                        var fastSpot2: SpotFlags;
                        fastSpot2 = levelMap8.fastSpots[cellIdx];
                        if (fastSpot2 != null && (n12 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << n12 != 0) { flag7 = true; } else { flag7 = false; }
                    }
                } else {
                    flag7 = true;
                }
                flag5 = !flag7;
            } else {
                flag5 = true;
            }
            if (flag5) {
                return false;
            }
            var diff: Int = eCenterCy - centerCy;
            var diff2: Int = eCx - cx;
            var absDiff: Int = (diff < 0 ? -diff : diff);
            var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
            var flag8: Bool = absDiff > absDiff2;
            if (flag8) {
                n6 = centerCy;
                n7 = cx;
                n8 = eCenterCy;
                n9 = eCx;
            }
            if (n8 < n6) {
                var n18: Int;
                n18 = n6;
                n6 = n8;
                n8 = n18;
                var n19: Int;
                n19 = n7;
                n7 = n9;
                n9 = n19;
            }
            var diff3: Int = n8 - n6;
            var diff4: Int = n9 - n7;
            var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
            var absDiff4: Int = Math.floor(absDiff3);
            var n24: Int = Math.floor(diff3 / 2.0);
            var n25: Int = n7;
            var n26: Int = (n7 < n9 ? 1 : -1);
            var result: Bool = true;
            if (flag8) {
                var n27: Int;
                for (i in n6...(n8 + 1)) {
                    var levelMap9: LevelMap;
                    if (entity._level == null) {
                        levelMap9 = null;
                    } else {
                        levelMap9 = entity._level.map;
                    }
                    var levelMap10: LevelMap;
                    var flag9: Bool;
                    if (!(n25 >= 0 && n25 < levelMap9.wid && i >= 0 && i < levelMap9.hei) || (n25 >= 0 && n25 < levelMap9.wid && i >= 0 && i < levelMap9.hei ? levelMap9.collisions[n25 + i * levelMap9.wid] & 1 != 0 : true) && levelMap9.collisions[n25 + i * levelMap9.wid] & 4 == 0) {
                        if (flag2) {
                            if (entity._level == null) {
                                levelMap10 = null;
                            } else {
                                levelMap10 = entity._level.map;
                            }
                            if (n25 >= 0 && n25 < levelMap10.wid && i >= 0 && i < levelMap10.hei) {
                                if (levelMap10.collisions[n25 + i * levelMap10.wid] & 8 != 0) {
                                    if (levelMap10.hasColl(n25, i + 1)) {
                                        var rtIndex = i - 1;
                                        flag9 = n25 >= 0 && n25 < levelMap10.wid && rtIndex >= 0 && rtIndex < levelMap10.hei && levelMap10.collisions[n25 + (rtIndex) * levelMap10.wid] & 512 != 0;
                                    } else {
                                        flag9 = true;
                                    }
                                } else {
                                    flag9 = false;
                                }
                            } else {
                                flag9 = false;
                            }
                        } else {
                            flag9 = false;
                        }
                    } else {
                        flag9 = true;
                    }
                    var flag10: Bool;
                    if (!flag9) {
                        var levelMap11: LevelMap;
                        if (entity._level == null) {
                            levelMap11 = null;
                        } else {
                            levelMap11 = entity._level.map;
                        }
                        var n28: Int;
                        n28 = cast(n, Int);
                        var wid4: Int;
                        var cellIdx: Int;
                        cellIdx = n25 + i * levelMap11.wid;
                        if (cellIdx >= levelMap11.fastSpots.length) {
                            flag10 = false;
                        } else {
                            var fastSpot3: SpotFlags;
                            fastSpot3 = levelMap11.fastSpots[cellIdx];
                            if (fastSpot3 != null && (n28 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << n28 != 0) { flag10 = true; } else { flag10 = false; }
                        }
                    } else {
                        flag10 = true;
                    }
                    if (!flag10) {
                        result = false;
                        break;
                    }
                    var diff: Int;
                    diff = n24 - absDiff4;
                    n24 = diff;
                    if (diff < 0) {
                        n25 += n26;
                        n24 += diff3;
                    }
                }
            } else {
                var n31: Int;
                for (i2 in n6...(n8 + 1)) {
                    var levelMap12: LevelMap;
                    if (entity._level == null) {
                        levelMap12 = null;
                    } else {
                        levelMap12 = entity._level.map;
                    }
                    var levelMap13: LevelMap;
                    var flag11: Bool;
                    if (!(i2 >= 0 && i2 < levelMap12.wid && n25 >= 0 && n25 < levelMap12.hei) || (i2 >= 0 && i2 < levelMap12.wid && n25 >= 0 && n25 < levelMap12.hei ? levelMap12.collisions[i2 + n25 * levelMap12.wid] & 1 != 0 : true) && levelMap12.collisions[i2 + n25 * levelMap12.wid] & 4 == 0) {
                        if (flag2) {
                            if (entity._level == null) {
                                levelMap13 = null;
                            } else {
                                levelMap13 = entity._level.map;
                            }
                            if (i2 >= 0 && i2 < levelMap13.wid && n25 >= 0 && n25 < levelMap13.hei) {
                                if (levelMap13.collisions[i2 + n25 * levelMap13.wid] & 8 != 0) {
                                    if (levelMap13.hasColl(i2, n25 + 1)) {
                                        var rtIndex = n25 - 1;
                                        flag11 = i2 >= 0 && i2 < levelMap13.wid && rtIndex >= 0 && rtIndex < levelMap13.hei && levelMap13.collisions[i2 + (rtIndex) * levelMap13.wid] & 512 != 0;
                                    } else {
                                        flag11 = true;
                                    }
                                } else {
                                    flag11 = false;
                                }
                            } else {
                                flag11 = false;
                            }
                        } else {
                            flag11 = false;
                        }
                    } else {
                        flag11 = true;
                    }
                    var flag12: Bool;
                    if (!flag11) {
                        var levelMap14: LevelMap;
                        if (entity._level == null) {
                            levelMap14 = null;
                        } else {
                            levelMap14 = entity._level.map;
                        }
                        var n32: Int;
                        n32 = cast(n, Int);
                        var wid7: Int;
                        var cellIdx: Int;
                        cellIdx = i2 + n25 * levelMap14.wid;
                        if (cellIdx >= levelMap14.fastSpots.length) {
                            flag12 = false;
                        } else {
                            var fastSpot4: SpotFlags;
                            fastSpot4 = levelMap14.fastSpots[cellIdx];
                            if (fastSpot4 != null && (n32 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << n32 != 0) { flag12 = true; } else { flag12 = false; }
                        }
                    } else {
                        flag12 = true;
                    }
                    if (!flag12) {
                        result = false;
                        break;
                    }
                    var diff: Int;
                    diff = n24 - absDiff4;
                    n24 = diff;
                    if (diff < 0) {
                        n25 += n26;
                        n24 += diff3;
                    }
                }
            }
            return result;
        }
        var n35: Int = cx;
        var n36: Int = centerCy;
        var n37: Int = eCx;
        var n38: Int = eCenterCy;
        var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool);
        if (flag2) {
            isPositionEmptyWithoutOneWay = this.isPositionEmptyWithoutOneWay;
        } else {
            isPositionEmptyWithoutOneWay = this.isPositionEmpty;
        }
        var diff: Int;
        var absDiff4: Int;
        if (!(isPositionEmptyWithoutOneWay(cx, centerCy) && isPositionEmptyWithoutOneWay(eCx, eCenterCy))) {
            return false;
        } else {
            var diff2: Int = eCenterCy - centerCy;
            diff = eCx - cx;
            absDiff4 = (diff2 < 0 ? -diff2 : diff2);
        }
        var absDiff: Int = (diff < 0 ? -diff : diff);
        var flag13: Bool = absDiff4 > absDiff;
        if (flag13) {
            n35 = centerCy;
            n36 = cx;
            n37 = eCenterCy;
            n38 = eCx;
        }
        if (n37 < n35) {
            var n43: Int = n35;
            n35 = n37;
            n37 = n43;
            var n44: Int = n36;
            n36 = n38;
            n38 = n44;
        }
        var diff2: Int = n37 - n35;
        var diff3: Int = n38 - n36;
        var absDiff2: Int = (diff3 < 0 ? -diff3 : diff3);
        var absDiff3: Int = Math.floor(absDiff2);
        var n49: Int = Math.floor(diff2 / 2.0);
        var n50: Int = n36;
        var n51: Int = (n36 < n38 ? 1 : -1);
        var result2: Bool = true;
        if (flag13) {
            for (i3 in n35...(n37 + 1)) {
                if (!isPositionEmptyWithoutOneWay(n50, i3)) {
                    result2 = false;
                    break;
                }
                var diff: Int;
                diff = n49 - absDiff3;
                n49 = diff;
                if (diff < 0) {
                    n50 += n51;
                    n49 += diff2;
                }
            }
        } else {
            for (i4 in n35...(n37 + 1)) {
                if (!isPositionEmptyWithoutOneWay(i4, n50)) {
                    result2 = false;
                    break;
                }
                var diff: Int;
                diff = n49 - absDiff3;
                n49 = diff;
                if (diff < 0) {
                    n50 += n51;
                    n49 += diff2;
                }
            }
        }
        return result2;
        }
        return false;
    }

    public function arrowX(): Float {
        var pivotXToGlobal: Float = this.spr.x - this.spr.frameData.realWid * this.spr.pivot.centerFactorX * this.dir;
        return pivotXToGlobal + (this.get_arrowTipTracks() : tool.AnimationTrack.AnimationTrack).x(this.spr.frame) * this.dir;
    }

    public function arrowY(): Float {
        var pivotYToGlobal: Float = this.spr.y - this.spr.frameData.realHei * this.spr.pivot.centerFactorY;
        return pivotYToGlobal + (this.get_arrowTipTracks() : tool.AnimationTrack.AnimationTrack).y(this.spr.frame);
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.get_arrowTipTracks() == null) {
            return;
        }
        this._level.fx.candleFire(this.arrowX(), this.arrowY());
    }

    public override function behaviourAi(): Void {
        var flag: Bool;
        if (this._level != null && (this._level == null ? null : this._level.map) != null) {
            var groundMap: LevelMap = (this._level == null ? null : this._level.map);
            var groundX: Int = this.cx;
            var groundY: Int = this.cy + 1;
            if (!(groundMap.hasColl(groundX, groundY) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0)) {
                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    var slopeMap: LevelMap = (this._level == null ? null : this._level.map);
                    var slopeX: Int = this.cx;
                    var slopeY: Int = this.cy;
                    flag = slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0;
                } else {
                    flag = false;
                }
            } else {
                flag = true;
            }
        } else {
            flag = false;
        }
        if (!flag) {
            return;
        }
        if (this.aTarget == null) {
            super.behaviour_platformPatrol();
        } else {
            var flag2: Bool;
            if (super.moveBlocked()) {
                var aTarget3: Entity;
                aTarget3 = this.aTarget;
                var dir: Int;
                dir = this.dir;
                var dir3: Int = (aTarget3 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget3.cx + aTarget3.xr) * 24.0 ? -1 : 1));
                flag2 = dir != dir3;
            } else {
                flag2 = false;
            }
            if (flag2) {
                return;
            }
            var d: Float = (cast 11) * 0.75;
            var aTarget4: Entity = this.aTarget;
            var dist: Float;
            if (aTarget4 == null) {
                dist = 99999.0;
            } else {
                var distSq: Float;
                if (aTarget4 == null) {
                    distSq = 99999.0;
                } else {
                    var roundtripScale:Float = 0.020833333333333332;
                    var dx: Float;
                    dx = this.cx + this.xr - (aTarget4.cx + aTarget4.xr);
                    var centerY: Float;
                    centerY = this.cy + this.yr - roundtripScale * this.hei - (aTarget4.cy + aTarget4.yr - roundtripScale * aTarget4.hei);
                    distSq = dx * dx + centerY * centerY;
                }
                dist = Math.sqrt(distSq);
            }
            if (d / 2.0 >= dist && super.get_pf() == this.aTarget.get_pf() && this.aTarget.canBeDetected() && !super.hasSkillCharging()) {
                if (!super.moveBlocked()) {
                    super.lookAt(this.aTarget);
                }
                var oldSkill: OldSkill;
                oldSkill = super.getOldSkill("atkMelee");
                if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "atkMelee";
                }
                Std.downcast(oldSkill, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
            } else {
                var aTarget5: Entity;
                aTarget5 = this.aTarget;
                var dist: Float;
                if (aTarget5 == null) {
                    dist = 99999.0;
                } else {
                    var distSq: Float;
                    if (aTarget5 == null) {
                        distSq = 99999.0;
                    } else {
                        var roundtripScale:Float = 0.020833333333333332;
                        var dx: Float;
                        dx = this.cx + this.xr - (aTarget5.cx + aTarget5.xr);
                        var centerY: Float;
                        centerY = this.cy + this.yr - roundtripScale * this.hei - (aTarget5.cy + aTarget5.yr - roundtripScale * aTarget5.hei);
                        distSq = dx * dx + centerY * centerY;
                    }
                    dist = Math.sqrt(distSq);
                }
                if ((cast 11) * 0.75 >= dist && !super.hasSkillCharging()) {
                    if (super.lookAtDelayed(this.aTarget) && !super.moveBlocked()) {
                        var aTarget6: Entity;
                        aTarget6 = this.aTarget;
                        var dir4: Int = (aTarget6 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget6.cx + aTarget6.xr) * 24.0 ? -1 : 1));
                        var absDiff: Float;
                        if (super.get_pf() == null) {
                            absDiff = 0.0;
                        } else {
                            var cellX: Float;
                            cellX = this.cx + this.xr;
                            var left: Int;
                            if (-dir4 == -1) {
                                left = super.get_pf().left;
                            } else {
                                var pf: Platform;
                                pf = super.get_pf();
                                left = pf.left + pf.wid - 1 + 1;
                            }
                            var diff: Float;
                            diff = cellX - left;
                            absDiff = (diff < 0.0 ? -diff : diff);
                        }
                        if (absDiff >= 2.0 && !this.cd.hasSetS("flee", 0.6, false)) {
                            var aTarget2: Entity;
                            aTarget2 = this.aTarget;
                            var dodge: OldSkill;
                            dodge = this.dodge;
                            dodge.prepare(-(aTarget2 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget2.cx + aTarget2.xr) * 24.0 ? -1 : 1)));
                        } else {
                            var inRange: Bool;
                            if (this.swap.isReady() && super.get_pf() != null && super.get_pf().wid >= 6) {
                                var aTarget7: Entity;
                                aTarget7 = this.aTarget;
                                var dir5: Int = (aTarget7 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget7.cx + aTarget7.xr) * 24.0 ? -1 : 1));
                                var absDiff: Float;
                                if (super.get_pf() == null) {
                                    absDiff = 0.0;
                                } else {
                                    var cellX: Float;
                                    cellX = this.cx + this.xr;
                                    var left2: Int;
                                    if (-dir5 == -1) {
                                        left2 = super.get_pf().left;
                                    } else {
                                        var pf2: Platform;
                                        pf2 = super.get_pf();
                                        left2 = pf2.left + pf2.wid - 1 + 1;
                                    }
                                    var diff: Float;
                                    diff = cellX - left2;
                                    absDiff = (diff < 0.0 ? -diff : diff);
                                }
                                inRange = absDiff < 2.0;
                            } else {
                                inRange = false;
                            }
                            var inRange2: Bool;
                            if (inRange) {
                                var aTarget8: Entity;
                                aTarget8 = this.aTarget;
                                var dist: Float;
                                if (aTarget8 == null) {
                                    dist = 99999.0;
                                } else {
                                    var distSq: Float;
                                    if (aTarget8 == null) {
                                        distSq = 99999.0;
                                    } else {
                                        var roundtripScale:Float = 0.020833333333333332;
                                        var dx: Float;
                                        dx = this.cx + this.xr - (aTarget8.cx + aTarget8.xr);
                                        var centerY: Float;
                                        centerY = this.cy + this.yr - roundtripScale * this.hei - (aTarget8.cy + aTarget8.yr - roundtripScale * aTarget8.hei);
                                        distSq = dx * dx + centerY * centerY;
                                    }
                                    dist = Math.sqrt(distSq);
                                }
                                inRange2 = dist <= 3.0;
                            } else {
                                inRange2 = false;
                            }
                            if (inRange2 && !this.cd.hasSetS("swap", 3.5, false) && !super.moveBlocked()) {
                                var aTarget9: Entity;
                                aTarget9 = this.aTarget;
                                var swap: OldSkill;
                                swap = this.swap;
                                swap.prepare(((aTarget9 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget9.cx + aTarget9.xr) * 24.0 ? -1 : 1)) : Int));
                            } else {
                                this.move.stop();
                            }
                        }
                    }
                } else {
                    var aTarget10: Entity;
                    aTarget10 = this.aTarget;
                    var dist: Float;
                    if (aTarget10 == null) {
                        dist = 99999.0;
                    } else {
                        var distSq: Float;
                        if (aTarget10 == null) {
                            distSq = 99999.0;
                        } else {
                            var roundtripScale:Float = 0.020833333333333332;
                            var dx: Float;
                            dx = this.cx + this.xr - (aTarget10.cx + aTarget10.xr);
                            var centerY: Float;
                            centerY = this.cy + this.yr - roundtripScale * this.hei - (aTarget10.cy + aTarget10.yr - roundtripScale * aTarget10.hei);
                            distSq = dx * dx + centerY * centerY;
                        }
                        dist = Math.sqrt(distSq);
                    }
                    if ((cast 11) < dist && !super.hasSkillCharging()) {
                        var aTarget11: Entity;
                        aTarget11 = this.aTarget;
                        var dir6: Int = (aTarget11 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget11.cx + aTarget11.xr) * 24.0 ? -1 : 1));
                        var absDiff: Float;
                        if (super.get_pf() == null) {
                            absDiff = 0.0;
                        } else {
                            var cellX: Float;
                            cellX = this.cx + this.xr;
                            var left3: Int;
                            if (dir6 == -1) {
                                left3 = super.get_pf().left;
                            } else {
                                var pf3: Platform;
                                pf3 = super.get_pf();
                                left3 = pf3.left + pf3.wid - 1 + 1;
                            }
                            var diff: Float;
                            diff = cellX - left3;
                            absDiff = (diff < 0.0 ? -diff : diff);
                        }
                        if (absDiff <= 1.0) {
                            if (!super.moveBlocked()) {
                                super.lookAtDelayed(this.aTarget);
                            }
                            super.reduceThreat(this.aTarget, (cast 3) * 2.0 / 30.0);
                        } else {
                            var move: tool.AutoMove;
                            move = this.move;
                            var pf4: Platform;
                            pf4 = super.get_pf();
                            var aTarget12: Entity;
                            aTarget12 = this.aTarget;
                            move.goto(((aTarget12 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget12.cx + aTarget12.xr) * 24.0 ? -1 : 1)) == -1 ? pf4.left : pf4.left + pf4.wid - 1), super.get_pf().walkY);
                        }
                    }
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.CrossbowMan.__eclids;
    }
}
