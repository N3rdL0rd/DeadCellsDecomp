// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import level.Room;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.SpriteLib;
import ui.LifeBar;

class TimeKeeperBot extends en.Mob {
    public static var __eclids: Array<Int> = [62306, 32068, 38538];

    public var prevSprX: Float = 0.0;
    public var dash: OldSkill;
    public var dashInf: Data.Mob_skill;
    public var isDashing: Bool;
    public var dashCount: Int = 0;
    public var dashArea: tool.Area;
    public var smokebomb: OldSkill;
    public var smokebombInf: Data.Mob_skill;
    public var smokebombDest: tool.CPoint;
    public var wasStunned: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "TimeKeeperBot", dmgTier, lifeTier);
        this.hei = 48.0;
        this.radius = 16.32;
        this.hide(cast(this.infos.props.delay, Float));
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.TimeKeeperBot {
        var e: en.mob.TimeKeeperBot = new en.mob.TimeKeeperBot(lvl, x, y, dmgTier, lifeTier);
        tool.EntityHelper.EntityInit.spawn(e);
    }

    public override function init(): Void {
        super.init();
        super.setAffectResist(90, 1.0);
        super.setAffectResist(89, 1.0);
        if (super.get_pf() != null) {
            super.setPosCase(this.getPFDestX(super.get_pf()), this.cy, null, null);
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        var lib: SpriteLib = Assets.lib.get("atlas/TimeKeeperBot.atlas");
        super.initSprite(lib, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap(hxd.Res.atlas.TimeKeeperBot0_n));
        this.spr.get_anim().registerStateAnim("fall", 11, null, function(): Bool {
        var cx: Int;
        var cy: Int;
        var flag: Bool = this._level != null && this.getLevelMap() != null && (this.getLevelMap().hasColl(this.cx, this.cy + 1) && this.yr >= this.getLevelMap().getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && { var value = this.getLevelMap(); var cx = this.cx; var cy = this.cy; cx >= 0 && cx < value.wid && cy >= 0 && cy < value.hei && value.collisions[cx + cy * value.wid] & 512 != 0; });
        if (flag) {
            return false;
        }
        return !(this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab);
    });
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0);
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
        var cx: Int;
        var cy: Int;
        var flag: Bool = this._level != null && this.getLevelMap() != null && (this.getLevelMap().hasColl(this.cx, this.cy + 1) && this.yr >= this.getLevelMap().getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && { var value = this.getLevelMap(); var cx = this.cx; var cy = this.cy; cx >= 0 && cx < value.wid && cy >= 0 && cy < value.hei && value.collisions[cx + cy * value.wid] & 512 != 0; });
        if (flag) {
            return this.cd.has("land");
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
    }

    public override function initSkills(): Void {
        super.initSkills();
        var distance = 0.0;
        this.dashInf = super.getOldSkillInfos("dash");
        this.dashArea = new tool.Area(this.radius * 4.0, this.hei);
        this.dashArea.setRelativePos(this, this.radius * 2.0, 0.0);
        this.dash = super.createOldSkill("dash", null);
        this.dash.setTimers(this.dashInf.charge, this.dashInf.coolDown, null);
        this.dash.useSoundsFromMob(this.dashInf);
        this.dash.hitFrame = this.dashInf.hitFrame;
        this.dash.dynOnChargeStart = function(): Void {
            if (this.get_pf() == null || this.getRoom() == null) {
            this.dash.interrupt();
            return;
        }
        distance = 0.0;
                    var pf2: Platform = this.get_pf();
                    var roomAt: Room;
                    if (this._level == null) {
                        roomAt = null;
                    } else {
                        var levelMap: LevelMap = this.getLevelMap();
                        roomAt = levelMap.getRoomAt(this.cx, this.cy);
                    }
                    var id2: Int = roomAt.id;
                    var lMap3: LevelMap = pf2.lMap;
                    var left: Int;
                    left = pf2.left;
                    var walkY2: Int = pf2.walkY;
                    var cellToRoom: Int = (left >= 0 && left < lMap3.wid && walkY2 >= 0 && walkY2 < lMap3.hei ? lMap3.cellToRoom[left + walkY2 * lMap3.wid] : -1);
                    var flag: Bool;
                    if (cellToRoom == id2) {
                        var lMap2: LevelMap = pf2.lMap;
                        var n: Int = pf2.left + pf2.wid - 1;
                        var walkY3: Int = pf2.walkY;
                        var cellToRoom2: Int = (n >= 0 && n < lMap2.wid && walkY3 >= 0 && walkY3 < lMap2.hei ? lMap2.cellToRoom[n + walkY3 * lMap2.wid] : -1);
                        flag = cellToRoom2 == id2;
                    } else {
                        flag = false;
                    }
                    if (!flag) {
                        while (distance < cast(this.dashInf.props.distance, Float)) {
                            var pfRoom: Room = this._level.map.getRoomAt(this.cx + this.dir * Std.int(distance + 1.0), this.get_pf().walkY);
                            if (pfRoom == null) break;
                    var pfRoomId: Int = pfRoom.id;
                                var roomAt2: Room;
                                if (this._level == null) {
                                    roomAt2 = null;
                                } else {
                                    var levelMap2: LevelMap = this.getLevelMap();
                                    roomAt2 = levelMap2.getRoomAt(this.cx, this.cy);
                                }
                                if (pfRoomId != roomAt2.id) {
                                    break;
                                }
                    distance += 1.0;
                        }
                    } else {
                        var pf3: Platform = this.get_pf();
                        var cx2: Int = this.cx;
                        var dir2: Int = this.dir;
                        var n2: Int = (dir2 == -1 ? cx2 - pf3.left : pf3.left + pf3.wid - 1 - cx2);
                        var pf: Platform = this.get_pf();
                        var dir3: Int = this.dir;
                        var hasColl: Bool;
                        if (dir3 == -1) {
                            var lMap4: LevelMap = pf.lMap;
                            var prevLeft: Int = pf.left - 1;
                            var walkY4: Int = pf.walkY;
                            hasColl = lMap4.hasColl(prevLeft, walkY4);
                        } else {
                            var lMap5: LevelMap = pf.lMap;
                            var cx: Int = pf.left + pf.wid - 1 + 1;
                            var walkY5: Int = pf.walkY;
                            hasColl = lMap5.hasColl(cx, walkY5);
                        }
                        var n5: Int = (hasColl ? 3 : 0);
                        var propsDistance: Float = cast(this.dashInf.props.distance, Float);
                        var min: Float;
                        min = Math.min(n2 - n5, propsDistance);
                        distance = min;
                    }
                    var distance2: Float = distance;
                    if (distance2 < 3.0) {
                        this.dash.interrupt();
                        return;
                    }
                    if (this.delayedVolte != null) {
                        this.onDelayedVolteCancel();
                        this.delayedVolte = null;
                    }
                    this.dash.playChargeSfx(null, null);
                    return;
    };
        this.dash.dynOnCharging = (r) -> {
        var fx2: Fx = this._level.fx;
        var xPx: Float = (this.cx + this.xr) * 24.0;
        var centerY: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        var distance3: Float = distance;
        var hasColl2: Bool;
        if (this.get_pf() != null) {
            var pf: Platform = this.get_pf();
            var dir2: Int = this.dir;
            hasColl2 = dir2 == -1 ? pf.lMap.hasColl(pf.left - 1, pf.walkY) : pf.lMap.hasColl(pf.left + pf.wid - 1 + 1, pf.walkY);
        } else {
            hasColl2 = false;
        }
        fx2.timeKeeperDash(xPx, centerY, (distance3 + (hasColl2 ? 3 : 0)) * 24.0, this.dir, r, 15637265);
        return;
    };
        this.dash.dynOnChargeComplete = function(): Void { this.dash.playReleaseSfx(null, null); };
        this.dash.dynOnExecute = function(rtLiftedArg: Float): Void {
            this.isDashing = true;
            this.get_mvWalk().hJump(this.dir * distance, 0.0, cast(this.dashInf.props.speed, Float), false);
            this.spr.get_anim().play("slash", null, null).loop(null);
            this._level.fx.playTimeKeeperAttack(this, "kingsBladeFxDash", 1, 16773535, 16530435);
        };
        this.dash.dynOnInterrupt = function(_arg): Void { this.endDash(true); };
        this.smokebombInf = super.getOldSkillInfos("smokeBomb");
        this.smokebomb = super.createOldSkill("smokeBomb", null);
        this.smokebomb.setTimers(this.smokebombInf.charge, this.smokebombInf.coolDown, null);
        this.smokebomb.useSoundsFromMob(this.smokebombInf);
        this.smokebomb.dynOnChargeStart = function() {
        var group: String = (this.wasStunned ? "riseVanish" : "slashStartVanish");
        this.spr.get_anim().play(group, null, null).setSpeed(0.8).stopOnLastFrame();
    };
        this.smokebomb.dynOnExecute = function(_arg: Float) {
        this._level.fx.smokeBombOpaque((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 96.0, 15132390, null);
        this._level.lAudio.playEventAt(hxd.Res.sfx.enm.enm_tkb_smoke, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        this.hide(this.revealDurationS);
        en.loot.Ammo.dropFromEntity(this, null, null);
        this.setPosCase(this.smokebombDest.cx, this.smokebombDest.cy, null, null);
    };
    }

    public function prepareSmokebomb(): Void {
        var radius: Int = Std.int(this.smokebombInf.radius);
        var pfs: Array<Platform> = ([] : Array<Platform>);
        for (y in this.cy - radius...(this.cy + radius)) {
            var x: Int = Std.int(this.cx - radius / 2.0);
            while (true) {
                if (!(x < this.cx + radius / 2.0)) {
                    break;
                }
                var levelMap: LevelMap = this._level.map;
                var pf: Platform = levelMap.platformGrid[x + y * levelMap.wid];
                if (pf != null) {
                    pfs.push(pf);
                    x += pf.wid;
                } else {
                    x++;
                }
            }
        }
        var dh: tool.DecisionHelper<Platform> = new tool.DecisionHelper<Platform>((cast pfs : Array<Platform>));
        dh.remove(function(element1) return element1.wid <= 6 || element1.wid > 20);
        dh.score(function(element2) return !element2.hasRoomType("Combat") ? -40.0 : 0.0);
        dh.score(function(element3) {
            var dy: Float = this.cy - element3.walkY;
            return dy < 0.0 ? -dy : dy;
        });
        dh.score(function(element4) return this.aTarget != null && this.aTarget.get_pf() != null && element4.walkY == this.aTarget.get_pf().walkY ? -20.0 : 0.0);
        dh.score(function(element5) return element5.wid - 10);
        dh.score(function(element6) {
            return ((this.aTarget != null ? (element6.walkY < this.aTarget.cy ? 5.0 : 0.0) : 0.0));
        });
        dh.score(function(element7) {
            element7;
            return Std.random(4);
        });
        var best: Platform = dh.getBest();
        if (best != null) {
            if (this.smokebombDest == null) {
                this.smokebombDest = new tool.CPoint(this.getPFDestX(best), best.walkY);
            } else {
                var smokebombDest: tool.CPoint = this.smokebombDest;
                smokebombDest.cx = this.getPFDestX(best);
                smokebombDest.cy = best.walkY;
            }
            this.smokebomb.prepare(null);
        }
    }

    public function getPFDestX(pf: Platform): Int {
        var pfLMap: LevelMap = pf.lMap;
        var prevLeft: Int = pf.left - 1;
        var pfWalkY: Int = pf.walkY;
        if (pfLMap.hasColl(prevLeft, pfWalkY)) {
            return pf.left + 1;
        }
        var pfLMap2: LevelMap = pf.lMap;
        var cx: Int = pf.left + pf.wid - 1 + 1;
        var pfWalkY2: Int = pf.walkY;
        if (pfLMap2.hasColl(cx, pfWalkY2)) {
            return pf.left + pf.wid - 1 - 1;
        }
        var randomDir: Int = 2 * Std.random(2) - 1;
        var left: Int;
        if (randomDir == -1) {
            left = pf.left;
        } else {
            left = pf.left + pf.wid - 1;
        }
        return left - randomDir;
    }

    public function onDashing(): Void {
        if (!this.isDashing) {
            return;
        }
        var e: tool.Team.TeamIterator;
        if (this._team == null) {
            e = null;
        } else {
            var team: tool.Team = this._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e2: Entity = e.next();
            if (e2.isDodgingWithoutParry()) {
                continue;
            }
            var dashArea: tool.Area = this.dashArea;
            var flag: Bool;
            if (e2.life > 0 && !e2.destroyed) {
                if (e2.useRectHitbox) {
                    if (dashArea.isCircle) {
                        var value: Float;
                        if (dashArea.relativeTo == null) {
                            value = dashArea.x;
                        } else {
                            var relativeTo2: Entity = dashArea.relativeTo;
                            value = (relativeTo2.cx + relativeTo2.xr) * 24.0 + dashArea.x * dashArea.relativeTo.dir;
                        }
                        var flag2: Bool;
                        if (value >= (e2.cx + e2.xr) * 24.0 - e2.radius - dashArea.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            var value2: Float;
                            if (dashArea.relativeTo == null) {
                                value2 = dashArea.x;
                            } else {
                                var relativeTo3: Entity = dashArea.relativeTo;
                                value2 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + dashArea.x * dashArea.relativeTo.dir;
                            }
                            flag2 = value2 < (e2.cx + e2.xr) * 24.0 + e2.radius + dashArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag2 = false;
                        }
                        var flag3: Bool;
                        if (flag2) {
                            var value3: Float;
                            if (dashArea.relativeTo == null) {
                                value3 = dashArea.y;
                            } else {
                                if (dashArea.relativeTo.affects[0].length > 0) {
                                    var relativeTo4: Entity = dashArea.relativeTo;
                                    value3 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - dashArea.relativeTo.hei * 0.5 + dashArea.y;
                                } else {
                                    var relativeTo5: Entity = dashArea.relativeTo;
                                    value3 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + dashArea.y;
                                }
                            }
                            flag3 = value3 >= (e2.cy + e2.yr) * 24.0 - e2.hei * 0.5 - e2.hei * 0.5 - dashArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag3 = false;
                        }
                        if (flag3) {
                            var value4: Float;
                            if (dashArea.relativeTo == null) {
                                value4 = dashArea.y;
                            } else {
                                if (dashArea.relativeTo.affects[0].length > 0) {
                                    var relativeTo6: Entity = dashArea.relativeTo;
                                    value4 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - dashArea.relativeTo.hei * 0.5 + dashArea.y;
                                } else {
                                    var relativeTo7: Entity = dashArea.relativeTo;
                                    value4 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + dashArea.y;
                                }
                            }
                            flag = value4 < (e2.cy + e2.yr) * 24.0 - e2.hei * 0.5 + e2.hei * 0.5 + dashArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag = false;
                        }
                    } else {
                        var value5: Float;
                        if (dashArea.relativeTo == null) {
                            value5 = dashArea.x;
                        } else {
                            var relativeTo8: Entity = dashArea.relativeTo;
                            value5 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + dashArea.x * dashArea.relativeTo.dir;
                        }
                        var flag4: Bool;
                        if (value5 >= (e2.cx + e2.xr) * 24.0 - e2.radius - dashArea.widPx * 0.5) {
                            var value6: Float;
                            if (dashArea.relativeTo == null) {
                                value6 = dashArea.x;
                            } else {
                                var relativeTo9: Entity = dashArea.relativeTo;
                                value6 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + dashArea.x * dashArea.relativeTo.dir;
                            }
                            flag4 = value6 < (e2.cx + e2.xr) * 24.0 + e2.radius + dashArea.widPx * 0.5;
                        } else {
                            flag4 = false;
                        }
                        var flag5: Bool;
                        if (flag4) {
                            var value7: Float;
                            if (dashArea.relativeTo == null) {
                                value7 = dashArea.y;
                            } else {
                                if (dashArea.relativeTo.affects[0].length > 0) {
                                    var relativeTo10: Entity = dashArea.relativeTo;
                                    value7 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - dashArea.relativeTo.hei * 0.5 + dashArea.y;
                                } else {
                                    var relativeTo11: Entity = dashArea.relativeTo;
                                    value7 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + dashArea.y;
                                }
                            }
                            flag5 = value7 >= (e2.cy + e2.yr) * 24.0 - e2.hei * 0.5 - e2.hei * 0.5 - dashArea.heiPx * 0.5;
                        } else {
                            flag5 = false;
                        }
                        if (flag5) {
                            var value8: Float;
                            if (dashArea.relativeTo == null) {
                                value8 = dashArea.y;
                            } else {
                                if (dashArea.relativeTo.affects[0].length > 0) {
                                    var relativeTo12: Entity = dashArea.relativeTo;
                                    value8 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - dashArea.relativeTo.hei * 0.5 + dashArea.y;
                                } else {
                                    var relativeTo13: Entity = dashArea.relativeTo;
                                    value8 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + dashArea.y;
                                }
                            }
                            flag = value8 < (e2.cy + e2.yr) * 24.0 - e2.hei * 0.5 + e2.hei * 0.5 + dashArea.heiPx * 0.5;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    if (dashArea.isCircle) {
                        var value9: Float;
                        if (dashArea.relativeTo == null) {
                            value9 = dashArea.x;
                        } else {
                            var relativeTo14: Entity = dashArea.relativeTo;
                            value9 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + dashArea.x * dashArea.relativeTo.dir;
                        }
                        var value10: Float;
                        if (dashArea.relativeTo == null) {
                            value10 = dashArea.y;
                        } else {
                            if (dashArea.relativeTo.affects[0].length > 0) {
                                var relativeTo15: Entity = dashArea.relativeTo;
                                value10 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - dashArea.relativeTo.hei * 0.5 + dashArea.y;
                            } else {
                                var relativeTo16: Entity = dashArea.relativeTo;
                                value10 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + dashArea.y;
                            }
                        }
                        var eX: Float = (e2.cx + e2.xr) * 24.0;
                        var eCenterY: Float = (e2.cy + e2.yr) * 24.0 - e2.hei * 0.5;
                        flag = (value9 - eX) * (value9 - eX) + (value10 - eCenterY) * (value10 - eCenterY) <= (dashArea.widPx / 24.0 * 24.0 * 0.5 + e2.radius) * (dashArea.widPx / 24.0 * 24.0 * 0.5 + e2.radius);
                    } else {
                        var value13: Float;
                        if (dashArea.relativeTo == null) {
                            value13 = dashArea.x;
                        } else {
                            var relativeTo17: Entity = dashArea.relativeTo;
                            value13 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + dashArea.x * dashArea.relativeTo.dir;
                        }
                        var flag6: Bool;
                        if ((e2.cx + e2.xr) * 24.0 >= value13 - dashArea.widPx * 0.5 - e2.radius * 0.75) {
                            var value14: Float;
                            if (dashArea.relativeTo == null) {
                                value14 = dashArea.x;
                            } else {
                                var relativeTo18: Entity = dashArea.relativeTo;
                                value14 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + dashArea.x * dashArea.relativeTo.dir;
                            }
                            flag6 = (e2.cx + e2.xr) * 24.0 < value14 + dashArea.widPx * 0.5 + e2.radius * 0.75;
                        } else {
                            flag6 = false;
                        }
                        var flag7: Bool;
                        if (flag6) {
                            var value15: Float;
                            if (dashArea.relativeTo == null) {
                                value15 = dashArea.y;
                            } else {
                                if (dashArea.relativeTo.affects[0].length > 0) {
                                    var relativeTo19: Entity = dashArea.relativeTo;
                                    value15 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - dashArea.relativeTo.hei * 0.5 + dashArea.y;
                                } else {
                                    var relativeTo20: Entity = dashArea.relativeTo;
                                    value15 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + dashArea.y;
                                }
                            }
                            flag7 = (e2.cy + e2.yr) * 24.0 - e2.hei * 0.5 >= value15 - dashArea.heiPx * 0.5 - e2.radius * 0.75;
                        } else {
                            flag7 = false;
                        }
                        if (flag7) {
                            var value16: Float;
                            if (dashArea.relativeTo == null) {
                                value16 = dashArea.y;
                            } else {
                                if (dashArea.relativeTo.affects[0].length > 0) {
                                    var relativeTo21: Entity = dashArea.relativeTo;
                                    value16 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - dashArea.relativeTo.hei * 0.5 + dashArea.y;
                                } else {
                                    var relativeTo22: Entity = dashArea.relativeTo;
                                    value16 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + dashArea.y;
                                }
                            }
                            flag = (e2.cy + e2.yr) * 24.0 - e2.hei * 0.5 < value16 + dashArea.heiPx * 0.5 + e2.radius * 0.75;
                        } else {
                            flag = false;
                        }
                    }
                }
            } else {
                flag = false;
            }
            if (flag && !e2.cd.has("recentContactBy" + this.__uid)) {
                var flag8: Bool;
                if (this.dir == 1) {
                    var value17: Float = (e2.spr != null ? e2.spr.x : (e2.cx + e2.xr) * 24.0);
                    var value18: Float = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
                    flag8 = value17 > value18 + this.dir * 5;
                } else {
                    var value19: Float = (e2.spr != null ? e2.spr.x : (e2.cx + e2.xr) * 24.0);
                    var value20: Float = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
                    flag8 = value19 < value20 + this.dir * 5;
                }
                if (flag8) {
                    var e1Cd: tool.Cooldown = e2.cd;
                    var n: Int = 1772093440 | (this.__uid & 2097151);
                    e1Cd._setF(n, 0.5 * e2.cd.baseFps, false);
                    e2.cancelVelocities();
                    var atk: tool.atk.AttackData;
                    atk = tool.atk.AttackUtils.createFromMob(this, super.getOldSkillInfos("dash").power, this.brutalityTier);
                    tool.atk.AttackUtils.hit(atk, e2);
                    if (atk.hitResult == HitResult.Block) {
                        super.get_mvWalk().cancelJump();
                        this.bdx = this.dx = 0.0;
                        this.endDash(true);
                        super.bump(-this.dir * 0.1, -0.2, null);
                        super.setPosCase(e2.cx + e2.dir * 2, e2.cy, null, null);
                    }
                }
            }
        }
    }

    public function prepareDashAttk(): Void {
        this.dashCount = 1 + Std.random(2);
        var nemesisTarget: Entity = this.nemesisTarget;
        var dir: Int = (nemesisTarget == null ? this.dir : ((nemesisTarget.cx + nemesisTarget.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
        this.dir = dir;
        this.dash.prepare(null);
    }

    public function endDash(forceEnd: Bool): Void {
        this.dashCount--;
        this.isDashing = false;
        if (this.delayedVolte != null) {
            super.onDelayedVolteCancel();
            this.delayedVolte = null;
        }
        if (!forceEnd && this.dashCount != 0) {
            this.dir = -this.dir;
            this.dash.prepare(null);
            this.spr.get_anim().play("slashStart", null, null).setPlayRatio(1.0).stopOnLastFrame();
        } else {
            super.unlockAi();
            this.move.stop();
            super.cancelVelocities();
        }
    }

    public override function preUpdate(): Void {
        super.preUpdate();
        if (this.aTarget != null && Std.is(this.aTarget, en.Hero) && this.nemesisTarget != this.aTarget) {
            super.setNemesisTarget(this.aTarget);
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.delayedVolte != null) {
            super.onDelayedVolteCancel();
            this.delayedVolte = null;
        }
        if (super.get_pf() != null && this.hidden) {
            var pf2: Platform = super.get_pf();
            var diff: Int = this.cx - pf2.left;
            var pf: Platform = super.get_pf();
            this.dir = pf.left + pf.wid - 1 - this.cx < diff ? -1 : 1;
        }
        this.wasStunned = this.wasStunned || this.affects[8].length > 0;
        if (!this.isDashing) {
            return;
        }
        var flag: Bool;
        if (this.dx != 0.0) {
            if (super.get_pf() != null) {
                var pf3: Platform = super.get_pf();
                var cx2: Int = this.cx;
                var n2: Int = (this.dir == -1 ? cx2 - pf3.left : pf3.left + pf3.wid - 1 - cx2);
                flag = n2 <= 1;
            } else {
                flag = false;
            }
        } else {
            flag = true;
        }
        if (flag || super.isUnconscious()) {
            this.dx *= 0.3;
            this.endDash(false);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.isDashing && this.dx != 0.0) {
            this._level.fx.tailLine(this, 15637265, 1.0, 4.0, 0.5);
            if (!this.cd.hasSetF("fxberserkDashSpark", 0.01 * this.cd.baseFps, false)) {
                this._level.fx.timeKeeperDashSpark(this);
                var prevSprX: Float = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
                this.prevSprX = prevSprX;
            }
        }
        if (this.hidden) {
            if (!this.cd.hasSetF("invisDisp", 0.1 * this.cd.baseFps, false)) {
                this._level.fx.invisibility(this);
            }
            if (this.lifeBar != null) {
                var lifeBar: LifeBar;
                lifeBar = this.lifeBar;
                lifeBar.visible = false;
                lifeBar.outline.visible = lifeBar.lastMax.visible = lifeBar.bar.visible = lifeBar.bg.visible = lifeBar.visible;
                for (line in lifeBar.lines) {
                    line.visible = lifeBar.visible;
                }
            }
        }
    }

    public override function onStep(): Void {
        super.onStep();
        this.onDashing();
    }

    public override function reveal(): Void {
        super.reveal();
        if (!super.isUnconscious()) {
            this.spr.get_anim().play("slashStart", null, null).stopOnLastFrame();
            this._level.fx.smokeBombOpaque((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 96.0, 15132390, null);
            var lAudio = this._level.lAudio;
            lAudio.playEventAt(hxd.Res.sfx.active.active_grenade_flash, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, "enm_rise");
        }
        this.wasStunned = false;
        this.prepareDashAttk();
    }

    public override function preRevealAnim(r: Float): Void {
    }

    public override function behaviourAi(): Void {
        if (!this.isDashing && !this.hidden) {
            this.prepareSmokebomb();
        }
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        super.onDamage(a);
        if (a.source != null && Std.is(a.source, en.Hero)) {
            super.setAffectS(8, 0.45 * super.getDiminishingFactor(57, 3, 10, null));
        }
        if (this.hidden) {
            this.reveal();
        }
    }

    public override function hide(revealDurationS: Float): Void {
        super.hide(revealDurationS);
        super.enableRepelling();
    }

    public override function canBeHitBy(by: Entity): Bool {
        var h: Bool = this.hidden;
        this.hidden = false;
        var ret: Bool = super.canBeHitBy(by);
        this.hidden = h;
        return ret;
    }

    public override function inDetectArea(e: Entity): Bool {
        var d: Float = (super.isFacing(e) ? this.dashInf.radius : 0.0);
        var flag: Bool;
        if (e.get_pf() == super.get_pf()) {
            var dx: Float = e.cx + e.xr - (this.cx + this.xr);
            flag = (dx < 0.0 ? -dx : dx) <= d;
        } else {
            flag = false;
        }
        var detected: Bool;
        if (flag) {
            detected = this.sightCheck(e);
        } else {
            detected = false;
        }
        return detected;
    }

    public override function canBeRevealedBy(h: en.Hero): Bool {
        var absDx: Float;
        if (super.isFacing(h) && h.canBeDetected() && h.get_pf() == super.get_pf()) {
            var dx: Float = h.cx + h.xr - (this.cx + this.xr);
            absDx = (dx < 0.0 ? -dx : dx);
        } else {
            return false;
        }
        return absDx <= cast(this.dashInf.props.distance, Float);
    }

    public override function onDetectRevealer(h: en.Hero): Void {
        var dir: Int = (h == null ? this.dir : ((h.cx + h.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
        this.dir = dir;
        this.reveal();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.TimeKeeperBot.__eclids;
    }
}
