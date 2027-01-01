// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;

class Comboter extends en.Mob {
    public static var __eclids: Array<Int> = [42697, 32068, 38538];

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "Comboter", dmgTier, lifeTier);
        this.hei = 72.0;
        this.radius = 28.799999999999997;
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Comboter {
        var e: en.mob.Comboter = new en.mob.Comboter(lvl, x, y, dmgTier, lifeTier);
        tool.EntityHelper.EntityInit.spawn(e);
    }

    public override function initGfx(): Void {
        super.initGfx();
        var lib: SpriteLib = Assets.lib.get("atlas/comboter.atlas");
        super.initSprite(lib, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap(hxd.Res.atlas.comboter_n));
        var spr: HSprite = this.spr;
        var scaleX: Float = 0.9 + Math.random() * 0.09999999999999998;
        spr.scaleX = scaleX;
        spr.scaleY = scaleX;
        this.spr.get_anim().registerStateAnim("stun", 10, null, function(): Bool {
        if (this.cd != null && this.cd.has("tempDeath")) {
            return true;
        }
        return this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15;
    });
        this.spr.get_anim().registerStateAnim("fall", 10, null, function(): Bool {
        var levelMap4: LevelMap;
        var levelMap: LevelMap;
        var arg0Cx: Int;
        var belowCy: Int;
        var levelMap3: LevelMap;
        var cx: Int;
        var cy: Int;
        var flag: Bool;
        if (this._level != null) {
            levelMap4 = this.getLevelMap();
            if (levelMap4 != null) {
                levelMap = this.getLevelMap();
                arg0Cx = this.cx;
                belowCy = this.cy + 1;
                if ((levelMap.hasColl(arg0Cx, belowCy)) && this.yr >= this.getLevelMap().getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    flag = true;
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        levelMap3 = this.getLevelMap();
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
        if (!flag) {
            flag2 = this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab;
        } else {
            return false;
        }
        return !flag2;
    });
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
        var levelMap4: LevelMap;
        var levelMap: LevelMap;
        var arg0Cx: Int;
        var belowCy: Int;
        var levelMap3: LevelMap;
        var cx: Int;
        var cy: Int;
        var flag: Bool;
        if (this._level != null) {
            levelMap4 = this.getLevelMap();
            if (levelMap4 != null) {
                levelMap = this.getLevelMap();
                arg0Cx = this.cx;
                belowCy = this.cy + 1;
                if ((levelMap.hasColl(arg0Cx, belowCy)) && this.yr >= this.getLevelMap().getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    flag = true;
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        levelMap3 = this.getLevelMap();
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
        if (flag) {
            return this.cd.has("land");
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("walk", 1, null, function(): Bool {
        var levelMap4: LevelMap;
        var levelMap: LevelMap;
        var arg0Cx: Int;
        var belowCy: Int;
        var levelMap3: LevelMap;
        var cx: Int;
        var cy: Int;
        var flag: Bool;
        if (this._level != null) {
            levelMap4 = this.getLevelMap();
            if (levelMap4 != null) {
                levelMap = this.getLevelMap();
                arg0Cx = this.cx;
                belowCy = this.cy + 1;
                if ((levelMap.hasColl(arg0Cx, belowCy)) && this.yr >= this.getLevelMap().getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    flag = true;
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        levelMap3 = this.getLevelMap();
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
        var flag3: Bool;
        if (flag) {
            var arg0Dx: Float = this.dx;
            flag3 = (arg0Dx < 0.0 ? -arg0Dx : arg0Dx) >= 0.03;
        } else {
            flag3 = false;
        }
        if (flag3 && !this.isUnconscious() && !this.moveBlocked()) {
            return !this.aiLocked();
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
        this.spr.get_anim().onEnterFrame = function(f: Int) {
        var anim: AnimManager = this.spr.get_anim();
        if (!anim.destroyed && anim.stack.length > 0) {
            if (anim.stack[0].group == "atk") {
                if (f == 5) {
                    this._level.fx.playMobAttackAnim(this, "bigZombieFxA", 16711680, null, null);
                }
                if (f == 10) {
                    this._level.fx.playMobAttackAnim(this, "bigZombieFxB", 16711680, null, null);
                }
            }
        }
    };
    }

    public override function getMoveSpeedMul(): Float {
        return super.getMoveSpeedMul() * (this.aTarget != null ? 1.8 : 1.0);
    }

    public override function setElite(disableEliteSkill: Bool): Void {
        super.setElite(disableEliteSkill);
        this.spr.get_anim().setStateAnimSpeed("walk", 2.0);
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: Data.Mob_skill = super.getOldSkillInfos("slash0");
        var slash0: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        slash0.addFrontCircle(inf.radius, null, null);
        slash0.dynOnChargeStart = () -> {
            this.spr.get_anim().play("atkLoad", null, null).loop(null);
            slash0.playChargeSfx(null, null);
            return;
        };
        slash0.dynOnAttackAnim = function(): Void { this.spr.get_anim().playCustomSequence("atk", 6, 12, null).stopOnLastFrame(); };
        slash0.dynOnChargeComplete = () -> {
            var value: Float;
            var cellX: Float;
            var left: Int;
            var pf: Platform;
            var diff: Float;
            var dx: Float = this.dir * 0.15;
            var life: Int = this.life;
            if (life > 0 && !this.destroyed) {
                var signDx: Int = (dx > 0.0 ? 1 : -1);
                var value5: Float = 0.5 + (this.dx + this.bdx + (dx < 0.0 ? -dx : dx)) * 5.0;
                if (this.get_pf() == null) {
                    value = 0.0;
                } else {
                    cellX = this.cx + this.xr;
                    if (signDx == -1) {
                        left = this.get_pf().left;
                    } else {
                        pf = this.get_pf();
                        left = pf.left + pf.wid - 1 + 1;
                    }
                    diff = cellX - left;
                    value = {var rpTmp: Float = diff; rpTmp < 0.0 ? -rpTmp : rpTmp;};
                }
                if (value5 < value) {
                    this.bump(dx, 0.0, true);
                }
            }
            slash0.playReleaseSfx(null, null);
            var oldSkill: OldSkill = this.getOldSkill("slash1");
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "slash1";
            }
            var downcast: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
            this.queueAttack(downcast, false, null);
            return;
        };
        slash0.dynOnTouchEntity = (e) -> {
            var value2: ((Int, Int) -> Bool);
            var dir: Int;
            var tr0_var361_2: Bool;
            tr0_var361_2 = this.sightCheck(e);
            if (tr0_var361_2) {
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, e);
                if (a.isSuccess()) {
                    e.setAffectS(8, cast(inf.props.duration, Float));
                    if (e == null) {
                        dir = this.dir;
                    } else {
                        var rpPosX = (this.cx + this.xr) * 24.0;
                        dir = ((e.cx + e.xr) * 24.0 < rpPosX ? -1 : 1);
                    }
                    e.bump(dir * 0.1, 0.2, null);
                }
            }
            return;
        };
        var inf4: Data.Mob_skill = super.getOldSkillInfos("slash1");
        var slash1: tool.skill.OldMobSkill = super.createOldMobSkill(inf4);
        slash1.addFrontCircle(inf4.radius, false, null);
        slash1.dynOnBeforePrepare = function() {
            if (!this.moveBlocked()) {
                this.lookAt(this.aTarget);
            }
        };
        slash1.dynOnChargeStart = function(): Void { slash1.playChargeSfx(null, null); };
        slash1.dynOnAttackAnim = function(): Void { this.spr.get_anim().playCustomSequence("atk", 0, 6, null).stopOnLastFrame(); };
        slash1.dynOnChargeComplete = () -> {
            var value: Float;
            var cellX: Float;
            var left: Int;
            var pf: Platform;
            var diff: Float;
            var dx: Float = this.dir * 0.2;
            var life: Int = this.life;
            if (life > 0 && !this.destroyed) {
                var signDx: Int = (dx > 0.0 ? 1 : -1);
                var value5: Float = 0.5 + (this.dx + this.bdx + (dx < 0.0 ? -dx : dx)) * 5.0;
                if (this.get_pf() == null) {
                    value = 0.0;
                } else {
                    cellX = this.cx + this.xr;
                    if (signDx == -1) {
                        left = this.get_pf().left;
                    } else {
                        pf = this.get_pf();
                        left = pf.left + pf.wid - 1 + 1;
                    }
                    diff = cellX - left;
                    value = {var rpTmp: Float = diff; rpTmp < 0.0 ? -rpTmp : rpTmp;};
                }
                if (value5 < value) {
                    this.bump(dx, 0.0, true);
                }
            }
            slash1.playReleaseSfx(null, null);
            var oldSkill: OldSkill = this.getOldSkill("slash2");
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "slash2";
            }
            var downcast: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
            this.queueAttack(downcast, false, null);
            return;
        };
        slash1.dynOnTouchEntity = (inf) -> {
            var value2: ((Int, Int) -> Bool);
            var dir: Int;
            var tr0_var361_2: Bool;
            tr0_var361_2 = this.sightCheck(inf);
            if (tr0_var361_2) {
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, inf4.power, null, inf);
                if (a.isSuccess()) {
                    inf.setAffectS(8, cast(inf4.props.duration, Float));
                    if (inf == null) {
                        dir = this.dir;
                    } else {
                        var rpPosX = (this.cx + this.xr) * 24.0;
                        dir = ((inf.cx + inf.xr) * 24.0 < rpPosX ? -1 : 1);
                    }
                    inf.bump(dir * 0.5, -0.2, null);
                }
            }
            return;
        };
        var inf2: Data.Mob_skill = super.getOldSkillInfos("slash2");
        var slash2: tool.skill.OldMobSkill = super.createOldMobSkill(inf2);
        slash2.addFrontCircle(inf2.radius, false, null);
        slash2.dynOnBeforePrepare = function() {
            if (!this.moveBlocked()) {
                this.lookAt(this.aTarget);
            }
        };
        slash2.dynOnChargeStart = () -> {
            this.spr.get_anim().stopWithoutStateAnims("atk", 6);
            slash2.playChargeSfx(null, null);
            this._level.fx.chargeStarFree((this.cx + this.xr) * 24.0 - this.dir * 24 * 0.6, (this.cy + this.yr) * 24.0 - 72.0, inf2.charge, 10862801);
            return;
        };
        slash2.dynOnAttackAnim = function(): Void { this.spr.get_anim().playCustomSequence("atk", 6, 12, null).stopOnLastFrame(); };
        var shockWaveHit: ((Float, Float) -> Void) = (inf, y) -> {
            this._level.fx.groundExplosion(inf, y, 13117457, cast 0);
            var e: tool.Team.TeamIterator;
            if (this._team == null) {
                e = null;
            } else {
                var team: tool.Team = this._team;
                e = team.opponentsIterator.reset(team);
            }
            while (e.hasNext()) {
                var e: Entity = e.next();
                var value19: Float = (e.cx + e.xr) * 24.0 - inf;
                if ((value19 < 0.0 ? -value19 : value19) <= 14.399999999999999 && y >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - 24.0 && y - ((e.cy + e.yr) * 24.0 - e.hei * 0.5 - 24.0) <= 72.0 && !e.cd.has("slash2Hit" + this.__uid)) {
                    var e1Cd: tool.Cooldown = e.cd;
                    var n58: Int = -2084569088 | (this.__uid & 2097151);
                    e1Cd._setF(n58, 0.5 * e.cd.baseFps, false);
                    var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, inf2.power, null, e);
                    if (a.isSuccess()) {
                        e.setAffectS(8, cast(inf2.props.duration, Float), true);
                        var dir5: Int;
                        if (e == null) {
                            dir5 = this.dir;
                        } else {
                            var rpPosX = (this.cx + this.xr) * 24.0;
                            dir5 = ((e.cx + e.xr) * 24.0 < rpPosX ? -1 : 1);
                        }
                        e.bump(dir5 * 0.2, 0.3, null);
                    }
                }
            }
            return;
        };
        slash2.dynOnChargeComplete = () -> {
            var cellX: Float;
            var downcast: Int;
            var pf: Platform;
            var levelMap: LevelMap;
            var wave2: (Void -> Void);
            this._level.viewport.shakeS(0.0, 0.5, 0.8);
            var dx: Float = this.dir * 0.35;
            var life: Int = this.life;
            if (life > 0 && !this.destroyed) {
                var signDx: Int = (dx > 0.0 ? 1 : -1);
                var value7: Float = 0.5 + (this.dx + this.bdx + (dx < 0.0 ? -dx : dx)) * 5.0;
                var value8: Float;
                if (this.get_pf() == null) {
                    value8 = 0.0;
                } else {
                    cellX = this.cx + this.xr;
                    if (signDx == -1) {
                        downcast = this.get_pf().left;
                    } else {
                        pf = this.get_pf();
                        downcast = pf.left + pf.wid - 1 + 1;
                    }
                    value8 = {var rpTmp: Float = ((cellX - downcast) : Float); rpTmp < 0.0 ? -rpTmp : rpTmp;};
                }
                if (value7 < value8) {
                    this.bump(dx, 0.0, true);
                }
            }
            slash2.playReleaseSfx(null, null);
            for(o in 1...({var value11:Float = cast(inf2.props.distance, Float) + 2.0;Std.int(value11 > 0.0 ? value11+0.5 : value11 < 0.0 ? value11-0.5 : 0.0);})) {
                var levelMap13: LevelMap = this.getLevelMap();
                var cx = this.cx + this.dir * o; var belowCy = this.cy + 1;
                var flag14: Bool;
                if (levelMap13.hasColl(cx, belowCy)) {
                    levelMap = this.getLevelMap();
                    var cx: Int = this.cx + this.dir * o;
                    var cy3: Int = this.cy;
                    flag14 = !(levelMap.hasColl(cx, cy3));
                } else {
                    flag14 = false;
                }
                if(flag14) {
                    var f = shockWaveHit; var x = (this.cx + o*this.dir + 0.5)*24.0; var y = (this.cy+this.yr)*24.0;
                    wave2 = () -> f(x,y);
                    slash2.delayer.addS(null, wave2, 0.1 * o / (cast(inf2.props.distance, Float) + 1.0));} else break;
            }
            return;
        };
        slash2.dynOnTouchEntity = (inf) -> {
            var value2: ((Int, Int) -> Bool);
            var tr2_var361_2: Bool;
            tr2_var361_2 = this.sightCheck(inf);
            if (!tr2_var361_2 || inf.cd.has("slash2Hit" + this.__uid)) {
                return;
            }
            var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, inf2.power, null, inf);
            if (a.isSuccess()) {
                inf.setAffectS(8, cast(inf2.props.duration, Float), true);
                var dir2: Int;
                if (inf == null) {
                    dir2 = this.dir;
                } else {
                    var rpPosX = (this.cx + this.xr) * 24.0;
                    dir2 = ((inf.cx + inf.xr) * 24.0 < rpPosX ? -1 : 1);
                }
                inf.bump(dir2 * 0.2, 0.3, null);
                var infCd: tool.Cooldown = inf.cd;
                infCd._setF(((-2084569088 | (this.__uid & 2097151)) : Int), 0.5 * inf.cd.baseFps, false);
            }
            return;
        };
        var inf3: Data.Mob_skill = super.getOldSkillInfos("blink");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf3);
        var maxDist: Null<Float> = inf3.props.distance;
        atk.addFrontRect(cast(maxDist, Float) - 8.0, 2.0, cast 8, null, null);
        var target:tool.CPoint=null;
        atk.dynOnChargeStart = () -> {
            var dh: tool.DecisionHelper<tool.CPoint> = new tool.DecisionHelper<tool.CPoint>((cast this.aTarget.get_pf().getPoints() : Array<tool.CPoint>));
            for (levelMap in 0...dh.elementsCount) {
                var value14: Bool;
                if (!dh.all[levelMap].out) {
                    var dx: Float = this.cx - (dh.all[levelMap].item : tool.CPoint).cx;
                    value14 = (dx < 0.0 ? -dx : dx) > cast(maxDist, Float);
                } else {
                    value14 = false;
                }
                if (value14) {
                    dh.all[levelMap].out = true;
                }
            }
            for (i in 0...dh.elementsCount) {
                var flag16: Bool;
                if (!dh.all[i].out) {
                    var dx:Float = this.cx - (dh.all[i].item : tool.CPoint).cx;
                    flag16 = (dx < 0.0 ? -dx : dx) <= 5.0;
                } else {
                    flag16 = false;
                }
                if (flag16) {
                    dh.all[i].out = true;
                }
            }
            for (i in 0...dh.elementsCount) {
                var comboter: Bool;
                if (!dh.all[i].out) {
                    var dx: Float = this.aTarget.cx - (dh.all[i].item : tool.CPoint).cx;
                    comboter = (dx < 0.0 ? -dx : dx) <= 1.0;
                } else {
                    comboter = false;
                }
                if (comboter) {
                    dh.all[i].out = true;
                }
            }
            dh.remove(function(element1) return !this.sightCheckCase(element1.cx, element1.cy, (null:Null<Int>)));
            dh.score(function(element2) {
                var dx: Float = this.aTarget.cx - element2.cx;
                return -(dx < 0.0 ? -dx : dx);
            });
            dh.score(function(element3) {
                var aTarget: Entity = this.aTarget;
                var dir3: Int;
                if (aTarget == null) {
                    dir3 = this.dir;
                } else {
                    var rpPosX = (this.cx + this.xr) * 24.0;
                    dir3 = ((aTarget.cx + aTarget.xr) * 24.0 < rpPosX ? -1 : 1);
                }
                var aTarget4: Entity;
                var dir4: Int;
                var flag13: Bool = dir3 == -1 && element3.cx > this.aTarget.cx || {aTarget4=this.aTarget;
                    if (aTarget4==null) dir4=this.dir; else {
                        var rpPosX = (this.cx + this.xr)*24.0;
                        dir4 = ((aTarget4.cx + aTarget4.xr)*24.0 < rpPosX ? -1:1);
                    }
                    dir4==1 && element3.cx < this.aTarget.cx;};
                return flag13 ? 3.0 : 0.0;
            });
            var best: tool.CPoint = dh.getBest();
            target = best;
            var target2: tool.CPoint = target;
            if (target2 != null) {
                atk.playChargeSfx(null, null);
            } else {
                atk.interrupt();
                atk.resetCoolDown();
            }
            return;
        };
        atk.canUseOn = function(e: Entity): Bool {
            var distSq: Float;
            if (e.get_pf() != null) {
                if (e == null) {
                    distSq = 99999.0;
                } else {
                    var scale = 0.020833333333333332;
                    var dx: Float = this.cx + this.xr - (e.cx + e.xr);
                    var team: Float = this.cy + this.yr - scale * this.hei - (e.cy + e.yr - scale * e.hei);
                    distSq = dx * dx + team * team;
                }
                return distSq <= cast(maxDist, Float) * cast(maxDist, Float);
            } else {
                return false;
            }
        };
        atk.dynOnChargeComplete = () -> {
            var aTarget2: Entity;
            var distSq: Float;
            if (!atk.canUse() || this.aTarget == null || target == null) return;
            atk.playReleaseSfx(null, null);
            this._level.fx.entityHorizontalTeleport(this, (this.cx+this.xr)*24.0, (this.cy+this.yr)*24.0-this.hei*0.5, (target.cx+0.5)*24.0, (target.cy+1)*24-this.hei*0.5, 3250126);
            this.get_mvWalk().hJump(target.cx - this.cx, 0.0, 3.0, true);
            this.lockAiS(0.5);
            if (this.delayedVolte != null) {
                this.onDelayedVolteCancel();
                this.delayedVolte = null;
            }
            this.lookAt(this.aTarget);
            var n57: Bool;
            if (this.aTarget != null) {
                aTarget2 = this.aTarget;
                var dist: Float;
                if (aTarget2 == null) {
                    dist = 99999.0;
                } else {
                    if (aTarget2 == null) {
                        distSq = 99999.0;
                    } else {
                        var scale = 0.020833333333333332;
                        var dx: Float = this.cx + this.xr - (aTarget2.cx + aTarget2.xr);
                        var centerY: Float = this.cy + this.yr - scale * this.hei - (aTarget2.cy + aTarget2.yr - scale * aTarget2.hei);
                        distSq = dx * dx + centerY * centerY;
                    }
                    dist = Math.sqrt(distSq);
                }
                n57 = dist <= 3.5;
            } else {
                n57 = false;
            }
            if (n57) {
                this._level.fx.customMask(13540416, 0.35, 0.04, 0.1, 0.15000000000000002, null);
            }
            return;
            return;
        };
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var spd: Float = (this.aTarget != null ? 1.8 : 1.0);
        this.spr.get_anim().setStateAnimSpeed("walk", spd);
    }

    public override function behaviourAi(): Void {
        super.behaviourAi();
        var flag: Bool;
        if (this.aTarget != null) {
            var aTarget2: Entity = this.aTarget;
            var dir: Int = this.dir;
            var dir3: Int = (aTarget2 == null ? this.dir : ((aTarget2.cx + aTarget2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
            flag = dir == dir3;
        } else {
            flag = false;
        }
        var inRange: Bool;
        if (flag && super.get_pf() == this.aTarget.get_pf()) {
            var aTarget3: Entity = this.aTarget;
            var dist: Float;
            if (aTarget3 == null) {
                dist = 99999.0;
            } else {
                var distSq: Float;
                if (aTarget3 == null) {
                    distSq = 99999.0;
                } else {
                    var dx: Float = this.cx + this.xr - (aTarget3.cx + aTarget3.xr);
                    var centerY: Float = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget3.cy + aTarget3.yr - 0.020833333333333332 * aTarget3.hei);
                    distSq = dx * dx + centerY * centerY;
                }
                dist = Math.sqrt(distSq);
            }
            inRange = dist <= 3.0;
        } else {
            inRange = false;
        }
        if (inRange) {
            this.move.stop();
        }
    }

    public override function getSkillSpeedMul(): Float {
        return (this.elite ? 1.4 : 1.0);
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (!super.aiLocked() && !super.hasSkillCharging() && (this.spr.groupName == "atk" || this.spr.groupName == "hit" || this.spr.groupName == "atkLoad")) {
            this.spr.get_anim().stopWithStateAnims();
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Comboter.__eclids;
    }
}
