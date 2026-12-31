// This file has been completely decompiled.
package en.mob;

import level.LevelMap;
import level.Platform;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import tool.Cooldown.__ClosureCtx_14171;

class Spinner extends en.Mob {
    public static var __eclids: Array<Int> = [52410, 32068, 38538];

    public var hitArea: tool.Area;
    @:s public var spin: Float;
    public var spinning: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "Spinner", dmgTier, lifeTier);
        this.hei = 96.0;
        this.radius = 31.200000000000003;
        this.spin = 0.0;
        if (Main.GAME_VERSION < 2) {
            throw 'Resource error #${Std.string(Main.GAME_VERSION)}${Std.string(Std.random(9999))}';
        }
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Spinner {
        var e: en.mob.Spinner = new en.mob.Spinner(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/spinner.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/spinner_n.png", hxd.res.Image) : hxd.res.Image)));
        var spr: HSprite = this.spr;
        var scaleX: Float = 0.9 + Math.random() * 0.09999999999999998;
        spr.scaleX = scaleX;
        spr.scaleY = scaleX;
        this.spr.get_anim().registerStateAnim("stun", 10, null, function(): Bool {
        if (this.cd != null && this.cd.fastCheck.exists(46137344)) {
            return true;
        }
        return this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15;
    });
        this.spr.get_anim().registerStateAnim("fall", 10, null, function(): Bool {
        var get2: LevelMap;
        var levelMap: LevelMap;
        var arg0Yr: Float;
        var levelMap2: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap3: LevelMap;
        var flag2: Bool;
        if (this._level != null) {
            if (this._level == null) {
                get2 = null;
            } else {
                get2 = this._level.map;
            }
            if (get2 != null) {
                if (this._level == null) {
                    levelMap = null;
                } else {
                    levelMap = this._level.map;
                }
                if (levelMap.hasColl(this.cx, this.cy + 1)) {
                    arg0Yr = this.yr;
                    if (this._level == null) {
                        levelMap2 = null;
                    } else {
                        levelMap2 = this._level.map;
                    }
                    groundYr = levelMap2.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = this._level.map;
                            }
                            flag = this.cx >= 0 && this.cx < levelMap3.wid && this.cy >= 0 && this.cy < levelMap3.hei && levelMap3.collisions[this.cx + this.cy * levelMap3.wid] & 512 != 0;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            levelMap3 = null;
                        } else {
                            levelMap3 = this._level.map;
                        }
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
        if (!flag) {
            flag2 = this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab;
        } else {
            return false;
        }
        return !flag2;
    });
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
        var loader: LevelMap;
        var levelMap4: LevelMap;
        var arg0Yr: Float;
        var levelMap5: LevelMap;
        var levelMap6: LevelMap;
        var collision: Int;
        if (this.cd.fastCheck.exists(65011712)) {
            if (this._level != null) {
                if (this._level == null) {
                    loader = null;
                } else {
                    loader = this._level.map;
                }
                if (loader != null) {
                    if (this._level == null) {
                        levelMap4 = null;
                    } else {
                        levelMap4 = this._level.map;
                    }
                    if (levelMap4.hasColl(this.cx, this.cy + 1)) {
                        arg0Yr = this.yr;
                        if (this._level == null) {
                            levelMap5 = null;
                        } else {
                            levelMap5 = this._level.map;
                        }
                        if (arg0Yr >= levelMap5.getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                            return true;
                        }
                    }
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            levelMap6 = null;
                        } else {
                            levelMap6 = this._level.map;
                        }
                    } else {
                        return false;
                    }
                    if (this.cx >= 0 && this.cx < levelMap6.wid && this.cy >= 0 && this.cy < levelMap6.hei) {
                        collision = levelMap6.collisions[this.cx + this.cy * levelMap6.wid];
                    } else {
                        return false;
                    }
                    return collision & 512 != 0;
                }
            }
            return false;
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("walk", 1, null, function(): Bool {
        var get2: LevelMap;
        var levelMap: LevelMap;
        var arg0Yr: Float;
        var levelMap2: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap3: LevelMap;
        var flag3: Bool;
        if (this._level != null) {
            if (this._level == null) {
                get2 = null;
            } else {
                get2 = this._level.map;
            }
            if (get2 != null) {
                if (this._level == null) {
                    levelMap = null;
                } else {
                    levelMap = this._level.map;
                }
                if (levelMap.hasColl(this.cx, this.cy + 1)) {
                    arg0Yr = this.yr;
                    if (this._level == null) {
                        levelMap2 = null;
                    } else {
                        levelMap2 = this._level.map;
                    }
                    groundYr = levelMap2.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = this._level.map;
                            }
                            flag = this.cx >= 0 && this.cx < levelMap3.wid && this.cy >= 0 && this.cy < levelMap3.hei && levelMap3.collisions[this.cx + this.cy * levelMap3.wid] & 512 != 0;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            levelMap3 = null;
                        } else {
                            levelMap3 = this._level.map;
                        }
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
    }

    public override function setElite(disableEliteSkill: Bool): Void {
        var old: Float = this.bumpResistance;
        super.setElite(disableEliteSkill);
        this.bumpResistance = old;
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("spin");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addFrontRect(9.0, 2.0, null, null, null);
        atk.dynOnChargeStart = () -> {
        this.spr.get_anim().play("atkLoad", null, null).stopOnLastFrame();
        atk.playChargeSfx(null, null);
        this.lookAt(this.aTarget);
        return;
    };
        atk.dynOnExecute = function(value: Float): Void {
            this.cd._setF(-2088763392, (cast(inf.props.duration, Float) + 0.01) * this.cd.baseFps, false);
            var get2: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(-2088763392);
            this.setAffectS(6, (get2 == null ? 0.0 : get2.frames) / this.cd.baseFps);
            this.spr.get_anim().play("atk", null, null).loop(null);
            var get3: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(-2088763392);
            this.lockAiS((get3 == null ? 0.0 : get3.frames) / this.cd.baseFps + 0.2);
            this.spinning = true;
            atk.playReleaseSfx(1.0, this.isSpinning, false, 0.5, null);
        };
        this.hitArea = new tool.Area(inf.radius * 2.0 * 24.0, cast 48);
        this.hitArea.setRelativePos(this, 0.0, 0.0);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.cd.fastCheck.exists(-2088763392)) {
            var spr: HSprite = this.spr;
            var scaleX: Float = Math.sin(this.spin * 0.6) * this.sprScaleX;
            spr.scaleX = scaleX;
            this.spin += super.get_tmod();
            if (!this.cd._hasSetF(1375731712, 0.06 * this.cd.baseFps, false)) {
                this._level.fx.spinner(this, super.getOldSkillInfos("spin").radius * 24.0);
            }
        } else {
            this.spin = 0.0;
        }
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        if (k == "attacking") {
            this.stopSpin();
        }
    }

    public function stopSpin(): Void {
        this.spinning = false;
        var cd2: tool.Cooldown = this.cd;
        cd2._unsetK(-2088763392);
        super.setAffectS(8, cast(super.getOldSkillInfos("spin").props.stunTime, Float));
        this._level.fx.spinnerEnd(this);
        super.removeAllAffects(6);
        this.diminishingReturns[2] = 0;
        this.diminishingReturnsTimers[2] = 0.0;
    }

    public function isSpinning(): Bool {
        if (this.life > 0 && !this.destroyed) {
            return this.cd.fastCheck.exists(-2088763392);
        }
        return false;
    }

    public override function getSkillSpeedMul(): Float {
        return (this.elite ? 1.3 : 1.0);
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var self: en.mob.Spinner = this;
        if (this.cd.fastCheck.exists(-2088763392) && !this.cd.fastCheck.exists(-2086666240) && !super.isUnconscious()) {
            if (this.affects[23].length <= 0) {
                var inf: Rows.MobSkillRow;
                inf = super.getOldSkillInfos("spin");
                var cd2: tool.Cooldown;
                cd2 = this.cd;
                cd2._setF(-2086666240, cast(inf.props.tick, Float) * this.cd.baseFps, false);
                var dir: Int;
                dir = this.dir;
                var value: Float;
                if (super.get_pf() == null) {
                    value = 0.0;
                } else {
                    var value2: Float;
                    value2 = this.cx + this.xr;
                    var left: Int;
                    if (dir == -1) {
                        left = super.get_pf().left;
                    } else {
                        var pf: Platform;
                        pf = super.get_pf();
                        left = pf.left + pf.wid - 1 + 1;
                    }
                    var value3: Float;
                    value3 = value2 - left;
                    value = (value3 < 0.0 ? -value3 : value3);
                }
                if (value <= 2.0) {
                    var dir3: Int;
                    dir3 = (self.dir * -1 >= 0 ? 1 : -1);
                    if (self.onDirChange != null && self.dir != dir3) {
                        self.onDirChange(dir3);
                    }
                    @:bypassAccessor self.dir = dir3;
                }
                var value4: Float;
                value4 = this.dir * cast(inf.props.bump, Float) * super.getMoveSpeedMul();
                if (this.life > 0 && !this.destroyed) {
                    var n: Int;
                    n = (value4 > 0.0 ? 1 : -1);
                    var value5: Float;
                    value5 = 0.5 + (this.dx + this.bdx + (value4 < 0.0 ? -value4 : value4)) * 5.0;
                    var value6: Float;
                    if (super.get_pf() == null) {
                        value6 = 0.0;
                    } else {
                        var value7: Float;
                        value7 = this.cx + this.xr;
                        var left2: Int;
                        if (n == -1) {
                            left2 = super.get_pf().left;
                        } else {
                            var pf2: Platform;
                            pf2 = super.get_pf();
                            left2 = pf2.left + pf2.wid - 1 + 1;
                        }
                        var value8: Float;
                        value8 = value7 - left2;
                        value6 = (value8 < 0.0 ? -value8 : value8);
                    }
                    if (value5 < value6) {
                        super.bump(value4, 0.0, true);
                    }
                }
                if (ui.Console.ME.flags.exists("area")) {
                    this._level.fx.debugArea(this.hitArea, null);
                }
                var atk: tool.atk.AttackData;
                atk = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
                var e: tool.Team.TeamIterator;
                if (this._team == null) {
                    e = null;
                } else {
                    var team: tool.Team;
                    team = this._team;
                    e = team.opponentsIterator.reset(team);
                }
                while (e.hasNext()) {
                    var e1: Entity;
                    e1 = e.next();
                    var hitArea: tool.Area;
                    hitArea = this.hitArea;
                    var flag: Bool;
                    if (e1.life > 0 && !e1.destroyed) {
                        if (e1.useRectHitbox) {
                            if (hitArea.isCircle) {
                                var value9: Float;
                                if (hitArea.relativeTo == null) {
                                    value9 = hitArea.x;
                                } else {
                                    var relativeTo2: Entity;
                                    relativeTo2 = hitArea.relativeTo;
                                    value9 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + hitArea.x * hitArea.relativeTo.dir;
                                }
                                var flag2: Bool;
                                if (value9 >= (e1.cx + e1.xr) * 24.0 - e1.radius - hitArea.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var value10: Float;
                                    if (hitArea.relativeTo == null) {
                                        value10 = hitArea.x;
                                    } else {
                                        var relativeTo3: Entity;
                                        relativeTo3 = hitArea.relativeTo;
                                        value10 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + hitArea.x * hitArea.relativeTo.dir;
                                    }
                                    flag2 = value10 < (e1.cx + e1.xr) * 24.0 + e1.radius + hitArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag2 = false;
                                }
                                var flag3: Bool;
                                if (flag2) {
                                    var value11: Float;
                                    if (hitArea.relativeTo == null) {
                                        value11 = hitArea.y;
                                    } else {
                                        if (hitArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo4: Entity;
                                            relativeTo4 = hitArea.relativeTo;
                                            value11 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                        } else {
                                            var relativeTo5: Entity;
                                            relativeTo5 = hitArea.relativeTo;
                                            value11 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + hitArea.y;
                                        }
                                    }
                                    flag3 = value11 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - hitArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag3 = false;
                                }
                                if (flag3) {
                                    var value12: Float;
                                    if (hitArea.relativeTo == null) {
                                        value12 = hitArea.y;
                                    } else {
                                        if (hitArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo6: Entity;
                                            relativeTo6 = hitArea.relativeTo;
                                            value12 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                        } else {
                                            var relativeTo7: Entity;
                                            relativeTo7 = hitArea.relativeTo;
                                            value12 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + hitArea.y;
                                        }
                                    }
                                    flag = value12 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + hitArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag = false;
                                }
                            } else {
                                var value13: Float;
                                if (hitArea.relativeTo == null) {
                                    value13 = hitArea.x;
                                } else {
                                    var relativeTo8: Entity;
                                    relativeTo8 = hitArea.relativeTo;
                                    value13 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + hitArea.x * hitArea.relativeTo.dir;
                                }
                                var flag4: Bool;
                                if (value13 >= (e1.cx + e1.xr) * 24.0 - e1.radius - hitArea.widPx * 0.5) {
                                    var value14: Float;
                                    if (hitArea.relativeTo == null) {
                                        value14 = hitArea.x;
                                    } else {
                                        var relativeTo9: Entity;
                                        relativeTo9 = hitArea.relativeTo;
                                        value14 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + hitArea.x * hitArea.relativeTo.dir;
                                    }
                                    flag4 = value14 < (e1.cx + e1.xr) * 24.0 + e1.radius + hitArea.widPx * 0.5;
                                } else {
                                    flag4 = false;
                                }
                                var flag5: Bool;
                                if (flag4) {
                                    var value15: Float;
                                    if (hitArea.relativeTo == null) {
                                        value15 = hitArea.y;
                                    } else {
                                        if (hitArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo10: Entity;
                                            relativeTo10 = hitArea.relativeTo;
                                            value15 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                        } else {
                                            var relativeTo11: Entity;
                                            relativeTo11 = hitArea.relativeTo;
                                            value15 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + hitArea.y;
                                        }
                                    }
                                    flag5 = value15 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - hitArea.heiPx * 0.5;
                                } else {
                                    flag5 = false;
                                }
                                if (flag5) {
                                    var value16: Float;
                                    if (hitArea.relativeTo == null) {
                                        value16 = hitArea.y;
                                    } else {
                                        if (hitArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo12: Entity;
                                            relativeTo12 = hitArea.relativeTo;
                                            value16 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                        } else {
                                            var relativeTo13: Entity;
                                            relativeTo13 = hitArea.relativeTo;
                                            value16 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + hitArea.y;
                                        }
                                    }
                                    flag = value16 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + hitArea.heiPx * 0.5;
                                } else {
                                    flag = false;
                                }
                            }
                        } else {
                            if (hitArea.isCircle) {
                                var value17: Float;
                                if (hitArea.relativeTo == null) {
                                    value17 = hitArea.x;
                                } else {
                                    var relativeTo14: Entity;
                                    relativeTo14 = hitArea.relativeTo;
                                    value17 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + hitArea.x * hitArea.relativeTo.dir;
                                }
                                var value18: Float;
                                if (hitArea.relativeTo == null) {
                                    value18 = hitArea.y;
                                } else {
                                    if (hitArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo15: Entity;
                                        relativeTo15 = hitArea.relativeTo;
                                        value18 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                    } else {
                                        var relativeTo16: Entity;
                                        relativeTo16 = hitArea.relativeTo;
                                        value18 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + hitArea.y;
                                    }
                                }
                                var value19: Float;
                                value19 = (e1.cx + e1.xr) * 24.0;
                                var value20: Float;
                                value20 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                                flag = (value17 - value19) * (value17 - value19) + (value18 - value20) * (value18 - value20) <= (hitArea.widPx / 24.0 * 24.0 * 0.5 + e1.radius) * (hitArea.widPx / 24.0 * 24.0 * 0.5 + e1.radius);
                            } else {
                                var value21: Float;
                                if (hitArea.relativeTo == null) {
                                    value21 = hitArea.x;
                                } else {
                                    var relativeTo17: Entity;
                                    relativeTo17 = hitArea.relativeTo;
                                    value21 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + hitArea.x * hitArea.relativeTo.dir;
                                }
                                var flag6: Bool;
                                if ((e1.cx + e1.xr) * 24.0 >= value21 - hitArea.widPx * 0.5 - e1.radius * 0.75) {
                                    var value22: Float;
                                    if (hitArea.relativeTo == null) {
                                        value22 = hitArea.x;
                                    } else {
                                        var relativeTo18: Entity;
                                        relativeTo18 = hitArea.relativeTo;
                                        value22 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + hitArea.x * hitArea.relativeTo.dir;
                                    }
                                    flag6 = (e1.cx + e1.xr) * 24.0 < value22 + hitArea.widPx * 0.5 + e1.radius * 0.75;
                                } else {
                                    flag6 = false;
                                }
                                var flag7: Bool;
                                if (flag6) {
                                    var value23: Float;
                                    if (hitArea.relativeTo == null) {
                                        value23 = hitArea.y;
                                    } else {
                                        if (hitArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo19: Entity;
                                            relativeTo19 = hitArea.relativeTo;
                                            value23 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                        } else {
                                            var relativeTo20: Entity;
                                            relativeTo20 = hitArea.relativeTo;
                                            value23 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + hitArea.y;
                                        }
                                    }
                                    flag7 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 >= value23 - hitArea.heiPx * 0.5 - e1.radius * 0.75;
                                } else {
                                    flag7 = false;
                                }
                                if (flag7) {
                                    var value24: Float;
                                    if (hitArea.relativeTo == null) {
                                        value24 = hitArea.y;
                                    } else {
                                        if (hitArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo21: Entity;
                                            relativeTo21 = hitArea.relativeTo;
                                            value24 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                        } else {
                                            var relativeTo22: Entity;
                                            relativeTo22 = hitArea.relativeTo;
                                            value24 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + hitArea.y;
                                        }
                                    }
                                    flag = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 < value24 + hitArea.heiPx * 0.5 + e1.radius * 0.75;
                                } else {
                                    flag = false;
                                }
                            }
                        }
                    } else {
                        flag = false;
                    }
                    if (flag) {
                        tool.atk.AttackUtils.hit(atk, e1);
                        if (atk.isSuccess()) {
                            var value25: Float;
                            value25 = cast(inf.props.stunTime, Float) * e1.getDiminishingFactor(2, 1, 6, null);
                            e1.setAffectS(8, value25);
                            e1.bump(this.dir * 0.03, 0.0, null);
                        }
                    }
                }
            }
        }
        if (!super.aiLocked() && !super.hasSkillCharging() && this.spr.groupName == "atkLoad") {
            this.spr.get_anim().stopWithStateAnims();
        }
        if (this.cd.fastCheck.exists(-2088763392)) {
            if (super.isUnconscious() || this.affects[23].length > 0) {
                this.stopSpin();
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Spinner.__eclids;
    }
}
