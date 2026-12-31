// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.Platform;
import libs.heaps.HParticle;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import tool.Cooldown.__ClosureCtx_13706;

class Rat extends en.Mob {
    public static var __eclids: Array<Int> = [18174, 32068, 38538];

    public var jumpHit: tool.Area;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "Rat", dmgTier, lifeTier);
        this.radius = 18.0;
        this.hei = 30.0;
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Rat {
        var e: en.mob.Rat = new en.mob.Rat(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function init(): Void {
        super.init();
        super.disableRepellingForS(99999.0, null);
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/Rat.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/Rat0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("fall", 11, null, function(): Bool {
        var flag: Bool;
        var get2: LevelMap;
        var levelMap: LevelMap;
        var levelMap2: LevelMap;
        var levelMap3: LevelMap;
        if (this._level != null) {
            get2 = this._level == null ? null : this._level.map;
            if (get2 != null) {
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
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
        var flag: Bool;
        var get2: LevelMap;
        var levelMap: LevelMap;
        var levelMap2: LevelMap;
        var levelMap3: LevelMap;
        if (this._level != null) {
            get2 = this._level == null ? null : this._level.map;
            if (get2 != null) {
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
            return this.cd.fastCheck.exists(65011712);
        }
        return false;
    });
        var anim: AnimManager = this.spr.get_anim();
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        anim.registerStateAnim("run", 1, this._infos.props.walkAnimSpeed, this.isWalking);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
        var anim2: AnimManager = this.spr.get_anim();
        var list: Array<String> = ["idle", "run"];
        var list2: Array<String> = ["loadAtk"];
        for (item in list) {
            for (item2 in list2) {
                anim2.registerTransition(item, item2, "idleLoadAtk", 1.0, false, null);
            }
        }
        anim2 = this.spr.get_anim();
        anim2.registerTransition("atk", "idle", "atkLoadIdle", null, null, null);
    }

    public function safeToDash(): Bool {
        if (this.aTarget == null || super.get_pf() == null) {
            return false;
        }
        var pf2: Platform = super.get_pf();
        var aTarget4: Entity = this.aTarget;
        var aTarget2: Entity = this.aTarget;
        var dir: Int = (aTarget4 == null ? this.dir : ((aTarget4.cx + aTarget4.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
        var left: Int = (dir == -1 ? pf2.left : pf2.left + pf2.wid - 1);
        var dir2: Int = (aTarget2 == null ? this.dir : ((aTarget2.cx + aTarget2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
        var cxEnd: Int = left + dir2;
        var pf: Platform = super.get_pf();
        var cx2: Int = this.cx;
        var aTarget3: Entity = this.aTarget;
        var dir3: Int = (aTarget3 == null ? this.dir : ((aTarget3.cx + aTarget3.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
        var n: Int = (dir3 == -1 ? cx2 - pf.left : pf.left + pf.wid - 1 - cx2);
        var levelMap: LevelMap;
        if (n <= 2) {
            if (this._level == null) {
                levelMap = null;
            } else {
                levelMap = this._level.map;
            }
        } else {
            return true;
        }
        var cy2: Int = this.cy;
        var collision: Int;
        if (cxEnd >= 0 && cxEnd < levelMap.wid && cy2 >= 0 && cy2 < levelMap.hei) {
            collision = levelMap.collisions[cxEnd + cy2 * levelMap.wid];
        } else {
            return true;
        }
        return collision & 1 != 0;
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("nibble");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addFrontRect(inf.radius, 3.0, null, null, null);
        atk.canUseOn = function(e: Entity): Bool {
        var oldSkill: OldSkill = this.getOldSkill("nibble");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "nibble";
        }
        return !(Std.downcast(oldSkill, tool.skill.OldMobSkill).coolDownF > 0.0) && this.get_pf() != null && e.get_pf() == this.get_pf();
    };
        atk.dynOnBeforePrepare = () -> {
        var count: Int = 0;
        for (e in this._team.asMobs) {
            var flag: Bool;
            if (e != this && e.type == this.type && e.life > 0) {
                var value: Float;
                if (e == null) {
                    value = 99999.0;
                } else {
                    var k: Float = 0.020833333333333332;
                    var value2: Float = this.cx + this.xr - (e.cx + e.xr);
                    var value3: Float = this.cy + this.yr - k * this.hei - (e.cy + e.yr - k * e.hei);
                    value = value2 * value2 + value3 * value3;
                }
                flag = value <= 25.0;
            } else {
                flag = false;
            }
            if (flag) {
                for (a in (cast e.oldSkills : Array<OldSkill>)) {
                    if (a.id == inf.id && !(a.chargeF > 0.0) && !(a.coolDownF > 0.0)) {
                        count++;
                        if (cast(inf.props.count, Int) < count) {
                            var t: Float = (a.chargeMaxF + a.coolDownMaxF) * 0.6;
                            a.coolDownF = t;
                        }
                    }
                }
            }
        }
        return;
    };
        atk.dynOnChargeStart = () -> {
        var loop: AnimManager = this.spr.get_anim().play(inf.chargeAnim, null, null).loop(null);
        if (!loop.destroyed && loop.stack.length > 0) {
            loop.stack[loop.stack.length - 1].speed = cast(inf.chargeAnimSpd, Float);
        }
        atk.playChargeSfx(null, null);
        this.setGlowColor(16735022, null, null, null);
        return;
    };
        atk.dynOnExecute = function(value4: Float): Void {
        var p: HParticle = this._level.fx.playEnmAnim("ratAtk/fxRatAtk", (this.cx + this.xr) * 24.0 + this.dir * cast(inf.props.x, Float), (this.cy + this.yr) * 24.0 + cast(inf.props.y, Float), this.dir, 1.0, atk.getCastSpeed(), null);
        p.rotation = Math.PI / 4.0 * -(this.dir);
        var play: AnimManager = this.spr.get_anim().play(inf.execAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
        }
        if (!this.moveBlocked()) {
            this.get_mvWalk().hJump(this.dir * inf.radius, 0.75, 1.0, false);
        }
        this.cd._setF(1226833920, this.cd.baseFps, false);
        atk.playReleaseSfx(null, null);
    };
        atk.dynOnInterrupt = function(r: Float) {
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var glowInnerColor: Null<Int> = this._infos.glowInnerColor;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        this.setGlowColor(cast(glowInnerColor, Int), this._infos.glowOuterColor, null, null);
        this.spr.get_anim().stopWithStateAnims();
        var oldSkill: OldSkill = this.getOldSkill("nibble");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "nibble";
        }
        var downcast: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
        var secToFrames: Float = downcast.secToFrames(3.0);
        downcast.coolDownF = secToFrames;
        downcast.onSetCooldown(secToFrames);
    };
        this.jumpHit = new tool.Area(24.0, null);
        this.jumpHit.setRelativePos(this, 0.0, 0.0);
    }

    public override function behaviourAi(): Void {
        var flag: Bool;
        if (this._level != null) {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            if (levelMap != null) {
                var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                var cx2: Int;
                cx2 = this.cx;
                var n: Int;
                n = this.cy + 1;
                var levelMap3: LevelMap;
                var cx: Int;
                var cy: Int;
                if ((cx2 >= 0 && cx2 < levelMap2.wid && n >= 0 && n < levelMap2.hei ? levelMap2.collisions[cx2 + n * levelMap2.wid] & 1 != 0 : true) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    flag = true;
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            levelMap3 = null;
                        } else {
                            levelMap3 = this._level.map;
                        }
                        cx = this.cx;
                        cy = this.cy;
                        flag = cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei && levelMap3.collisions[cx + cy * levelMap3.wid] & 512 != 0;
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
        var flag2: Bool;
        if (flag && super.get_pf() != null && super.get_pf().wid >= 6) {
            var oldSkill: OldSkill = super.getOldSkill("nibble");
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "nibble";
            }
            flag2 = Std.downcast(oldSkill, tool.skill.OldMobSkill).coolDownF > 0.0 || !this.safeToDash();
        } else {
            flag2 = false;
        }
        if (flag2) {
            var tooClose: Bool;
            if (this.aTarget != null) {
                var aTarget2: Entity;
                aTarget2 = this.aTarget;
                var value: Float;
                value = aTarget2.cx + aTarget2.xr - (this.cx + this.xr);
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                tooClose = (value < 0.0 ? -value : value) <= cast(this._infos.props.near, Float);
            } else {
                tooClose = false;
            }
            if (!this.move.hasTarget() || tooClose) {
                var dirTo: Int;
                if (this.aTarget != null && tooClose) {
                    var aTarget3: Entity;
                    aTarget3 = this.aTarget;
                    var dir: Int = (aTarget3 == null ? this.dir : ((aTarget3.cx + aTarget3.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
                    dirTo = -dir;
                } else {
                    dirTo = -this.dir;
                }
                var far: Float;
                if (tooClose) {
                    if (this._infos == null) {
                        this._infos = Data.mob.byId.get(this.type);
                    }
                    far = cast(this._infos.props.far, Float);
                } else {
                    if (this._infos == null) {
                        this._infos = Data.mob.byId.get(this.type);
                    }
                    var propsFar: Float;
                    propsFar = cast(this._infos.props.far, Float);
                    far = 3.0 + Math.random() * (propsFar - 3.0);
                }
                var pf: Platform;
                pf = super.get_pf();
                var cx3: Int;
                cx3 = this.cx;
                var n2: Int = (dirTo == -1 ? cx3 - pf.left : pf.left + pf.wid - 1 - cx3);
                var dist: Float;
                dist = Math.min(far, n2);
                if (dirTo != this.dir) {
                    super.setDirDelayed(dirTo);
                }
                this.move.goto(this.cx + dirTo * Std.int(dist), this.cy);
            }
        } else {
            super.behaviourAi();
        }
    }

    public override function behaviour_platformPatrol(): Void {
        super.behaviour_platformPatrol();
        var cd = this.cd;
        if (!cd._hasSetF(1935671296, (1.5 + Math.random()) * cd.baseFps, false)) {
            super.lockAiS(0.8 + Math.random() * 0.3999999999999999);
            this.move.stop();
        }
    }

    public override function bump(dx: Float, dy: Float, ignoreResist: Null<Bool> = false): Void {
        super.bump(dx, dy, ignoreResist);
    }

    public override function canHaveRepellingWith(e: Entity): Bool {
        if (this.cd.fastCheck.exists(1226833920)) {
            return false;
        }
        var value: Float;
        if (Std.is(e, en.mob.Rat) && this._team == e._team) {
            if (super.get_pf() == null) {
                value = 0.0;
            } else {
                var value2: Float;
                value2 = this.cx + this.xr - super.get_pf().left;
                value = (value2 < 0.0 ? -value2 : value2);
            }
        } else {
            return super.canHaveRepellingWith(e);
        }
        var flag: Bool;
        if (!(1.0 >= value)) {
            var value3: Float;
            if (super.get_pf() == null) {
                value3 = 0.0;
            } else {
                var value4: Float;
                value4 = this.cx + this.xr;
                var pf: Platform;
                pf = super.get_pf();
                var value5: Float;
                value5 = value4 - (pf.left + pf.wid - 1 + 1);
                value3 = (value5 < 0.0 ? -value5 : value5);
            }
            flag = value3 <= 1.0;
        } else {
            flag = true;
        }
        if (flag) {
            return false;
        }
        var e1: en.mob.Rat = (cast e : en.mob.Rat);
        if (this.dir == e1.dir && this.collisionMode != CollisionMode.Ladder && this.collisionMode != CollisionMode.WallGrab && e1.collisionMode != CollisionMode.Ladder && e1.collisionMode != CollisionMode.WallGrab && e1.move.hasTarget() == this.move.hasTarget() && e1.delayedVolte == null && this.delayedVolte == null && !super.hasSkillCharging() && !e1.hasSkillCharging()) {
            return true;
        }
        return false;
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (k == "jumping") {
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var glowInnerColor: Null<Int> = this._infos.glowInnerColor;
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            super.setGlowColor(cast(glowInnerColor, Int), this._infos.glowOuterColor, null, null);
        }
    }

    public override function onLand(floors: Float): Void {
        super.onLand(floors);
        if (this.cd.fastCheck.exists(1226833920)) {
            this.applyJumpHit();
            var cd2: tool.Cooldown = this.cd;
            cd2._unsetK(1226833920);
            var get3: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(65011712);
            var frames: Float = (get3 == null ? 0.0 : get3.frames);
            super.lockAiS(frames / this.cd.baseFps + 0.5);
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.cd.fastCheck.exists(1226833920)) {
            var lastStablePt: tool.CPoint = this.lastStablePt;
            var cx2: Int = this.cx;
            var levelMap: LevelMap;
            if (this._level == null) {
                levelMap = null;
            } else {
                levelMap = this._level.map;
            }
            var groundY: Int = levelMap.getGroundY(this.cx, this.cy);
            lastStablePt.cx = cx2;
            lastStablePt.cy = groundY;
            this._level.fx.tailLine(this, 16735022, 0.5, 2.0, null);
            if (super.isUnconscious() || super.moveBlocked()) {
                var cd2: tool.Cooldown;
                cd2 = this.cd;
                cd2._unsetK(1226833920);
            }
            this.applyJumpHit();
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var glowInnerColor: Null<Int> = this._infos.glowInnerColor;
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            super.setGlowColor(cast(glowInnerColor, Int), this._infos.glowOuterColor, null, null);
        }
    }

    public function applyJumpHit(): Void {
        var e: tool.Team.TeamIterator;
        if (this._team == null) {
            e = null;
        } else {
            var team: tool.Team = this._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e1: Entity = e.next();
            var flag: Bool;
            if (e1.life > 0 && !e1.destroyed) {
                var jumpHit: tool.Area = this.jumpHit;
                if (e1.life > 0 && !e1.destroyed) {
                    if (e1.useRectHitbox) {
                        if (jumpHit.isCircle) {
                            var value: Float;
                            if (jumpHit.relativeTo == null) {
                                value = jumpHit.x;
                            } else {
                                var relativeTo2: Entity;
                                relativeTo2 = jumpHit.relativeTo;
                                value = (relativeTo2.cx + relativeTo2.xr) * 24.0 + jumpHit.x * jumpHit.relativeTo.dir;
                            }
                            var flag2: Bool;
                            if (value >= (e1.cx + e1.xr) * 24.0 - e1.radius - jumpHit.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var value2: Float;
                                if (jumpHit.relativeTo == null) {
                                    value2 = jumpHit.x;
                                } else {
                                    var relativeTo3: Entity;
                                    relativeTo3 = jumpHit.relativeTo;
                                    value2 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + jumpHit.x * jumpHit.relativeTo.dir;
                                }
                                flag2 = value2 < (e1.cx + e1.xr) * 24.0 + e1.radius + jumpHit.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag2 = false;
                            }
                            var flag3: Bool;
                            if (flag2) {
                                var value3: Float;
                                if (jumpHit.relativeTo == null) {
                                    value3 = jumpHit.y;
                                } else {
                                    if (jumpHit.relativeTo.affects[0].length > 0) {
                                        var relativeTo4: Entity;
                                        relativeTo4 = jumpHit.relativeTo;
                                        value3 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - jumpHit.relativeTo.hei * 0.5 + jumpHit.y;
                                    } else {
                                        var relativeTo5: Entity;
                                        relativeTo5 = jumpHit.relativeTo;
                                        value3 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + jumpHit.y;
                                    }
                                }
                                flag3 = value3 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - jumpHit.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag3 = false;
                            }
                            if (flag3) {
                                var value4: Float;
                                if (jumpHit.relativeTo == null) {
                                    value4 = jumpHit.y;
                                } else {
                                    if (jumpHit.relativeTo.affects[0].length > 0) {
                                        var relativeTo6: Entity;
                                        relativeTo6 = jumpHit.relativeTo;
                                        value4 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - jumpHit.relativeTo.hei * 0.5 + jumpHit.y;
                                    } else {
                                        var relativeTo7: Entity;
                                        relativeTo7 = jumpHit.relativeTo;
                                        value4 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + jumpHit.y;
                                    }
                                }
                                flag = value4 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + jumpHit.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag = false;
                            }
                        } else {
                            var value5: Float;
                            if (jumpHit.relativeTo == null) {
                                value5 = jumpHit.x;
                            } else {
                                var relativeTo8: Entity;
                                relativeTo8 = jumpHit.relativeTo;
                                value5 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + jumpHit.x * jumpHit.relativeTo.dir;
                            }
                            var flag4: Bool;
                            if (value5 >= (e1.cx + e1.xr) * 24.0 - e1.radius - jumpHit.widPx * 0.5) {
                                var value6: Float;
                                if (jumpHit.relativeTo == null) {
                                    value6 = jumpHit.x;
                                } else {
                                    var relativeTo9: Entity;
                                    relativeTo9 = jumpHit.relativeTo;
                                    value6 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + jumpHit.x * jumpHit.relativeTo.dir;
                                }
                                flag4 = value6 < (e1.cx + e1.xr) * 24.0 + e1.radius + jumpHit.widPx * 0.5;
                            } else {
                                flag4 = false;
                            }
                            var flag5: Bool;
                            if (flag4) {
                                var value7: Float;
                                if (jumpHit.relativeTo == null) {
                                    value7 = jumpHit.y;
                                } else {
                                    if (jumpHit.relativeTo.affects[0].length > 0) {
                                        var relativeTo10: Entity;
                                        relativeTo10 = jumpHit.relativeTo;
                                        value7 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - jumpHit.relativeTo.hei * 0.5 + jumpHit.y;
                                    } else {
                                        var relativeTo11: Entity;
                                        relativeTo11 = jumpHit.relativeTo;
                                        value7 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + jumpHit.y;
                                    }
                                }
                                flag5 = value7 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - jumpHit.heiPx * 0.5;
                            } else {
                                flag5 = false;
                            }
                            if (flag5) {
                                var value8: Float;
                                if (jumpHit.relativeTo == null) {
                                    value8 = jumpHit.y;
                                } else {
                                    if (jumpHit.relativeTo.affects[0].length > 0) {
                                        var relativeTo12: Entity;
                                        relativeTo12 = jumpHit.relativeTo;
                                        value8 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - jumpHit.relativeTo.hei * 0.5 + jumpHit.y;
                                    } else {
                                        var relativeTo13: Entity;
                                        relativeTo13 = jumpHit.relativeTo;
                                        value8 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + jumpHit.y;
                                    }
                                }
                                flag = value8 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + jumpHit.heiPx * 0.5;
                            } else {
                                flag = false;
                            }
                        }
                    } else {
                        if (jumpHit.isCircle) {
                            var value9: Float;
                            if (jumpHit.relativeTo == null) {
                                value9 = jumpHit.x;
                            } else {
                                var relativeTo14: Entity;
                                relativeTo14 = jumpHit.relativeTo;
                                value9 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + jumpHit.x * jumpHit.relativeTo.dir;
                            }
                            var value10: Float;
                            if (jumpHit.relativeTo == null) {
                                value10 = jumpHit.y;
                            } else {
                                if (jumpHit.relativeTo.affects[0].length > 0) {
                                    var relativeTo15: Entity;
                                    relativeTo15 = jumpHit.relativeTo;
                                    value10 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - jumpHit.relativeTo.hei * 0.5 + jumpHit.y;
                                } else {
                                    var relativeTo16: Entity;
                                    relativeTo16 = jumpHit.relativeTo;
                                    value10 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + jumpHit.y;
                                }
                            }
                            var value11: Float;
                            value11 = (e1.cx + e1.xr) * 24.0;
                            var value12: Float;
                            value12 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                            flag = (value9 - value11) * (value9 - value11) + (value10 - value12) * (value10 - value12) <= (jumpHit.widPx / 24.0 * 24.0 * 0.5 + e1.radius) * (jumpHit.widPx / 24.0 * 24.0 * 0.5 + e1.radius);
                        } else {
                            var value13: Float;
                            if (jumpHit.relativeTo == null) {
                                value13 = jumpHit.x;
                            } else {
                                var relativeTo17: Entity;
                                relativeTo17 = jumpHit.relativeTo;
                                value13 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + jumpHit.x * jumpHit.relativeTo.dir;
                            }
                            var flag6: Bool;
                            if ((e1.cx + e1.xr) * 24.0 >= value13 - jumpHit.widPx * 0.5 - e1.radius * 0.75) {
                                var value14: Float;
                                if (jumpHit.relativeTo == null) {
                                    value14 = jumpHit.x;
                                } else {
                                    var relativeTo18: Entity;
                                    relativeTo18 = jumpHit.relativeTo;
                                    value14 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + jumpHit.x * jumpHit.relativeTo.dir;
                                }
                                flag6 = (e1.cx + e1.xr) * 24.0 < value14 + jumpHit.widPx * 0.5 + e1.radius * 0.75;
                            } else {
                                flag6 = false;
                            }
                            var flag7: Bool;
                            if (flag6) {
                                var value15: Float;
                                if (jumpHit.relativeTo == null) {
                                    value15 = jumpHit.y;
                                } else {
                                    if (jumpHit.relativeTo.affects[0].length > 0) {
                                        var relativeTo19: Entity;
                                        relativeTo19 = jumpHit.relativeTo;
                                        value15 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - jumpHit.relativeTo.hei * 0.5 + jumpHit.y;
                                    } else {
                                        var relativeTo20: Entity;
                                        relativeTo20 = jumpHit.relativeTo;
                                        value15 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + jumpHit.y;
                                    }
                                }
                                flag7 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 >= value15 - jumpHit.heiPx * 0.5 - e1.radius * 0.75;
                            } else {
                                flag7 = false;
                            }
                            if (flag7) {
                                var value16: Float;
                                if (jumpHit.relativeTo == null) {
                                    value16 = jumpHit.y;
                                } else {
                                    if (jumpHit.relativeTo.affects[0].length > 0) {
                                        var relativeTo21: Entity;
                                        relativeTo21 = jumpHit.relativeTo;
                                        value16 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - jumpHit.relativeTo.hei * 0.5 + jumpHit.y;
                                    } else {
                                        var relativeTo22: Entity;
                                        relativeTo22 = jumpHit.relativeTo;
                                        value16 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + jumpHit.y;
                                    }
                                }
                                flag = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 < value16 + jumpHit.heiPx * 0.5 + e1.radius * 0.75;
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
                var cd2: tool.Cooldown = this.cd;
                var n: Int = 1728053248 | (e1.__uid & 2097151);
                var cdBaseFps: Float = this.cd.baseFps;
                var flag9: Bool;
                if (cd2.fastCheck.exists(n)) {
                    flag9 = true;
                } else {
                    cd2._setF(n, cdBaseFps, false);
                    flag9 = false;
                }
                flag8 = !flag9;
            } else {
                flag8 = false;
            }
            if (flag8 && !super.moveBlocked()) {
                var dir: Int = this.dir;
                var dir3: Int = (e1 == null ? this.dir : ((e1.cx + e1.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
                if (dir == dir3) {
                    var a: tool.atk.AttackData;
                    a = tool.atk.AttackUtils.createFromMobAndHit(this, super.getOldSkillInfos("nibble").power, null, e1);
                    if (a.isSuccess()) {
                        if (Std.is(e1, en.Hero)) {
                            var cd3: tool.Cooldown;
                            cd3 = this.cd;
                            cd3._unsetK(1226833920);
                        }
                        e1.bump(this.dir * 0.3, -0.04, null);
                    } else {
                        if (a.hitResult == HitResult.Block) {
                            var cd4: tool.Cooldown;
                            cd4 = this.cd;
                            cd4._unsetK(1226833920);
                            super.get_mvWalk().cancelJump();
                            e1.bump(this.dir * 0.03, 0.0, null);
                        }
                    }
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Rat.__eclids;
    }
}
