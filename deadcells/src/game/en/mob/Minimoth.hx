// This file has been completely decompiled.
package en.mob;

import level.LevelMap;
import level.Platform;
import libs.Delayer;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;
import tool.Cooldown.__ClosureCtx_12071;

class Minimoth extends en.Mob {
    public static var __eclids: Array<Int> = [12519, 32068, 38538];

    public var rollInfo: Rows.MobSkillRow;
    public var roll: tool.skill.OldMobSkill;
    public var wave: tool.skill.OldMobSkill;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "Minimoth", dmgTier, lifeTier);
        this.hei = 48.0;
        this.radius = 16.32;
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Minimoth {
        var e: en.mob.Minimoth = new en.mob.Minimoth(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/Minimoth.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/Minimoth0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("roll", 12, cast 2, () -> this.cd.fastCheck.exists(595591168));
        this.spr.get_anim().registerStateAnim("fall", 11, 1.5, function(): Bool {
        var get2: LevelMap;
        var levelMap: LevelMap;
        var levelMap2: LevelMap;
        var levelMap3: LevelMap;
        var flag: Bool;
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
        var get2: LevelMap;
        var levelMap: LevelMap;
        var levelMap2: LevelMap;
        var levelMap3: LevelMap;
        var flag: Bool;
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
        this.spr.get_anim().registerStateAnim("walk", 1, 1.6, this.isWalking);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        this.spr.get_anim().registerTransition("land", "idle", "rise", cast 2, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", cast 2, null, null);
        this.spr.get_anim().registerTransition("idle", "atkLoad", "idleAtkLoad", null, null, null);
        this.spr.get_anim().registerTransition("atk", "idle", "atkIdle", null, null, null);
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("shockWave");
        this.wave = super.createOldMobSkill(inf);
        this.wave.addFrontRect(cast(inf.props.range, Int), 3.0, inf.props.distance, null, null);
        this.wave.canUse = () -> this.get_pf() != null && this.aTarget != null && this.get_pf() == this.aTarget.get_pf();
        this.wave.dynOnChargeStart = function() {
        this.wave.playChargeSfx(null, null);
        this.spr.get_anim().play("atkLoad", null, null).loop(null);
    };
        this.wave.dynOnAttackAnim = function(): Void {
            this.spr.get_anim().play("atk", null, null);
        };
        this.wave.dynOnAnnounce = function(): Void { this.lookAt(this.aTarget); };
        var shockDir: Int = 0;
        var shockWaveHit: ((Float, Float) -> Void) = (this_, x) -> {
        var e: tool.Team.TeamIterator;
        var value: Float;
        var value2: Float;
        var flag: Bool;
        var cdInst: tool.Cooldown.ToolCdInst;
        var flag2: Bool;
        this._level.fx.behemothAttack(this_, x, 0.3);
        if (this._team == null) {
            e = null;
        } else {
            var team: tool.Team = this._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e1: Entity = e.next();
            value = (e1.cx + e1.xr) * 24.0;
            value2 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
            if ((value - this_) * (value - this_) + (value2 - x) * (value2 - x) <= 2304.0) {
                var e1Cd: tool.Cooldown = e1.cd;
                var n3: Int = 1835008000 | (this.__uid & 2097151);
                var value3: Float = 0.5 * e1.cd.baseFps;
                if (e1Cd.fastCheck.exists(n3)) {
                    flag = true;
                } else {
                    e1Cd._setF(n3, value3, false);
                    flag = false;
                }
                flag2 = !flag;
            } else {
                flag2 = false;
            }
            if (flag2) {
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
                a.addTag(7);
                a.addTag(9);
                a.addTag(14);
                tool.atk.AttackUtils.hit(a, e1);
            }
        }
        return;
    };
        this.wave.dynOnChargeComplete = () -> {
        var cx: Int;
        var levelMap: LevelMap;
        var this2: en.mob.Minimoth;
        var cy2: Int;
        var n: Int;
        var levelMap2: LevelMap;
        var cy3: Int;
        var hasColl: Bool;
        var this3: en.mob.Minimoth;
        var wave2: tool.skill.OldMobSkill;
        var waveDelayer: Delayer;
        var team: ((Float, Float) -> Void);
        var cx2: Float;
        var minimoth: en.mob.Minimoth;
        var level2: pr.Level;
        var map2: LevelMap;
        var minimoth2: en.mob.Minimoth;
        var cy4: Int;
        var levelMap3: LevelMap;
        var this4: en.mob.Minimoth;
        var cy5: Int;
        var n2: Int;
        var levelMap4: LevelMap;
        var cy6: Int;
        var hasColl2: Bool;
        var this5: en.mob.Minimoth;
        var wave3: tool.skill.OldMobSkill;
        var waveDelayer2: Delayer;
        var shockWaveHit2: ((Float, Float) -> Void);
        var cx3: Float;
        var minimoth3: en.mob.Minimoth;
        var level3: pr.Level;
        var map3: LevelMap;
        var minimoth4: en.mob.Minimoth;
        var cy7: Int;
        this.wave.playReleaseSfx(null, null);
        shockDir = this.dir;
        this._level.fx.playEnmAnim("exportFxBehe/fxBeheAtkB", (this.cx + this.xr) * 24.0 + shockDir * 45, (this.cy + this.yr) * 24.0 - this.hei * 0.5 - 7.0, shockDir, null, null, null);
        this._level.fx.dispLine((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (shockDir == 1 ? 0.85 : 2.29), 96.0);
        for (d in 1...Std.int(cast(inf.props.range, Int) + cast(inf.props.distance, Float))) {
            cx = this.cx + d * shockDir;
            if (this._level == null) {
                levelMap = null;
            } else {
                levelMap = this._level.map;
            }
            this2 = this;
            n = this2.cy + 1;
            if (levelMap.hasColl(cx, n)) {
                if (this._level == null) {
                    levelMap2 = null;
                } else {
                    levelMap2 = this._level.map;
                }
                cy3 = this.cy;
                hasColl = levelMap2.hasColl(cx, cy3);
            } else {
                hasColl = true;
            }
            if (hasColl) {
                break;
            }
            this3 = this;
            waveDelayer = this3.wave.delayer;
            team = shockWaveHit;
            cx2 = cx;
            var rtHit = team;
            var rtHitX:Float = (cx2 + 0.5) * 24.0;
            var rtHitY:Float = (this._level.map.getGroundY(cx, this.cy) + 1) * 24;
            waveDelayer.addS(null, function():Void { rtHit(rtHitX,rtHitY); }, d * 0.05);
        }
        for (d in 1...Std.int(cast(inf.props.range, Int) + cast(inf.props.distance, Float))) {
            cx = this.cx - d * shockDir;
            if (this._level == null) {
                levelMap3 = null;
            } else {
                levelMap3 = this._level.map;
            }
            this4 = this;
            n2 = this4.cy + 1;
            if (levelMap3.hasColl(cx, n2)) {
                if (this._level == null) {
                    levelMap4 = null;
                } else {
                    levelMap4 = this._level.map;
                }
                cy6 = this.cy;
                hasColl2 = levelMap4.hasColl(cx, cy6);
            } else {
                hasColl2 = true;
            }
            if (hasColl2) {
                break;
            }
            this5 = this;
            waveDelayer2 = this5.wave.delayer;
            shockWaveHit2 = shockWaveHit;
            cx3 = cx;
            var rtHit = shockWaveHit2;
            var rtHitX:Float = (cx3 + 0.5) * 24.0;
            var rtHitY:Float = (this._level.map.getGroundY(cx, this.cy) + 1) * 24;
            waveDelayer2.addS(null, function():Void { rtHit(rtHitX,rtHitY); }, d * 0.05);
        }
        return;
    };
        this.rollInfo = super.getOldSkillInfos("roll");
        this.roll = super.createOldMobSkill(this.rollInfo);
        this.roll.dynOnExecute = function(_arg: Float) {
        var cdInst: tool.Cooldown.ToolCdInst;
        var arg0ATarget: Entity = this.aTarget;
        var dir: Int = (arg0ATarget == null ? this.dir : ((this.cx + this.xr) * 24.0 > (arg0ATarget.cx + arg0ATarget.xr) * 24.0 ? -1 : 1));
        var dir2: Int = (-dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir2) {
            this.onDirChange(dir2);
        }
        @:bypassAccessor this.dir = dir2;
        this._level.fx.dash(this, this.dir, 7628951);
        this.roll.playReleaseSfx(null, null);
        this.bump(this.dir * 0.2, -0.1, null);
        this.spr.get_anim().stopWithStateAnims();
        var arg0Cd: tool.Cooldown = this.cd;
        arg0Cd._setF(595591168, cast(this.rollInfo.props.duration, Float) * this.cd.baseFps, false);
        this.queueAttack(this.wave, false, null);
    };
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        if (k == "rolling") {
            this.stopRoll();
        }
    }

    public override function behaviourAi(): Void {
        if (this.cd.fastCheck.exists(595591168)) {
            var flag: Bool;
            if ((this._level != null) && (((this._level == null ? null : this._level.map)) != null)) {
                flag = ((this._level == null ? null : this._level.map)).hasColl(this.cx, (this.cy + 1)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({
                    var slopeMap: LevelMap = (this._level == null ? null : this._level.map);
                    var slopeX: Int = this.cx;
                    var slopeY: Int = this.cy;
                    slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0;
                });
            } else {
                flag = false;
            }
            if (flag || this.cd.fastCheck.exists(39845888)) {
                this.dx += this.dir * 0.3;
            }
            var flag2: Bool;
            if (super.get_pf() != null) {
                var pf: Platform = super.get_pf();
                if (this.dir == -1) {
                    if (!(pf.lMap.hasColl((pf.left - 1), pf.walkY))) {
                        flag2 = !(pf.lMap.hasColl((pf.left - 1), (pf.walkY + 1)));
                    } else {
                        flag2 = false;
                    }
                } else {
                    if (!(pf.lMap.hasColl((pf.left + pf.wid - 1 + 1), pf.walkY))) {
                        flag2 = !(pf.lMap.hasColl((pf.left + pf.wid - 1 + 1), (pf.walkY + 1)));
                    } else {
                        flag2 = false;
                    }
                }
            } else {
                flag2 = false;
            }
            var flag3: Bool;
            if (flag2) {
                var value: Float;
                var dir: Int = this.dir;
                if (super.get_pf() == null) {
                    value = 0.0;
                } else {
                    var value2: Float = this.cx + this.xr;
                    var left: Int;
                    if (dir == -1) {
                        left = super.get_pf().left;
                    } else {
                        var pf2: Platform = super.get_pf();
                        left = pf2.left + pf2.wid - 1 + 1;
                    }
                    var value3: Float = value2 - left;
                    value = (value3 < 0.0 ? -value3 : value3);
                }
                flag3 = value <= 2.0;
            } else {
                flag3 = false;
            }
            if (flag3) {
                this.stopRoll();
            }
            return;
        }
        var flag4: Bool;
        if ((this._level != null) && (((this._level == null ? null : this._level.map)) != null)) {
            var levelMap: LevelMap;
            var n: Int;
            var n2: Int;
            flag4 = ((this._level == null ? null : this._level.map)).hasColl(this.cx, (this.cy + 1)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({
                var slopeMap: LevelMap = (this._level == null ? null : this._level.map);
                var slopeX: Int = this.cx;
                var slopeY: Int = this.cy;
                slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0;
            });
        } else {
            flag4 = false;
        }
        if (!flag4 || super.get_pf() == null) return;
        {
            if (this.aTarget == null) {
                super.behaviour_platformPatrol();
                return;
            }
            var aTarget3: Entity = this.aTarget;
            var dirTo: Int = (aTarget3 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget3.cx + aTarget3.xr) * 24.0 ? -1 : 1));
            var aTarget2: Entity = this.aTarget;
            var distTo: Float;
            if (aTarget2 == null) {
                distTo = 99999.0;
            } else {
                var value4: Float;
                if (aTarget2 == null) {
                    value4 = 99999.0;
                } else {
                    var roundtripScale:Float = 0.020833333333333332;
                    var value5: Float = this.cx + this.xr - (aTarget2.cx + aTarget2.xr);
                    var value6: Float = this.cy + this.yr - roundtripScale * this.hei - (aTarget2.cy + aTarget2.yr - roundtripScale * aTarget2.hei);
                    value4 = value5 * value5 + value6 * value6;
                }
                distTo = Math.sqrt(value4);
            }
            if (this.aTarget.get_pf() == super.get_pf() && this.aTarget.canBeDetected()) {
                super.lookAtDelayed(this.aTarget);
                if (cast(this.rollInfo.props.range, Int) >= distTo) {
                    var dirToEnd: Float;
                    if (super.get_pf() == null) {
                        dirToEnd = 0.0;
                    } else {
                        var posX1: Float = this.cx + this.xr;
                        var left2: Int;
                        if (-dirTo == -1) {
                            left2 = super.get_pf().left;
                        } else {
                            var pf3: Platform = super.get_pf();
                            left2 = pf3.left + pf3.wid - 1 + 1;
                        }
                        var value7: Float = posX1 - left2;
                        dirToEnd = (value7 < 0.0 ? -value7 : value7);
                    }
                    if (!(this.roll.coolDownF > 0.0) && dirToEnd > 2.0) {
                        this.move.stop();
                        super.queueAttack(this.roll, false, null);
                    } else {
                        if (!(this.wave.coolDownF > 0.0)) {
                            super.queueAttack(this.wave, false, null);
                        }
                    }
                } else {
                    if ((cast 11) < distTo) {
                        this.move.goto(this.aTarget.cx - Std.int(cast 11) * dirTo, super.get_pf().walkY);
                    } else {
                        this.move.stop();
                    }
                }
            } else {
                if (distTo <= 4.0) {
                    this.move.stop();
                } else {
                    var value8: Float;
                    if (super.get_pf() == null) {
                        value8 = 0.0;
                    } else {
                        var posX2: Float = this.cx + this.xr;
                        var left3: Int;
                        if (dirTo == -1) {
                            left3 = super.get_pf().left;
                        } else {
                            var pf4: Platform = super.get_pf();
                            left3 = pf4.left + pf4.wid - 1 + 1;
                        }
                        var value9: Float = posX2 - left3;
                        value8 = (value9 < 0.0 ? -value9 : value9);
                    }
                    if (value8 <= 1.0) {
                        super.lookAtDelayed(this.aTarget);
                        super.reduceThreat(this.aTarget, (cast 3) * 2.0 / 30.0);
                    } else {
                        this.move.goto(({ var pf5: Platform = super.get_pf(); dirTo == -1 ? pf5.left : pf5.left + pf5.wid - 1; }), super.get_pf().walkY);
                    }
                }
            }
            return;
        }
    }

    public override function fixedUpdate(): Void {
        if (this.spr.groupName == "walk" && this.spr.frame >= 27 && this.spr.frame <= 38) {
            this.dx = 0.0;
        }
        super.fixedUpdate();
        if (this.cd.fastCheck.exists(595591168) && (super.moveBlocked() || super.isUnconscious())) {
            this.stopRoll();
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.spr.groupName == "walk" && (this.spr.frame < 27 || this.spr.frame > 38)) {
            this._level.fx.minimothGroundSparks(this, 16477444, 3, -this.dir * 28);
        }
    }

    public override function onTouchWall(wDir: Int): Void {
        super.onTouchWall(wDir);
        if (this.cd.fastCheck.exists(595591168)) {
            this.stopRoll();
            var audioTmp = this._level.lAudio;
            var loaderTmp = hxd.Res.get_loader();
            audioTmp.playEventOn((cast loaderTmp.loadCache("sfx/enm/enm_minimoth_wall_hit.wav", hxd.res.Sound) : hxd.res.Sound), this, cast 1, null, null);
        }
    }

    public function stopRoll(): Void {
        if (!this.cd.fastCheck.exists(595591168)) {
            return;
        }
        if (this.aTarget != null) {
            super.lookAt(this.aTarget);
        }
        var cd2: tool.Cooldown = this.cd;
        cd2._unsetK(595591168);
        super.lockAiS(0.4);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Minimoth.__eclids;
    }
}
