// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import level.Room;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import ui.LifeBar;

class TimeKeeperBot extends en.Mob {
    public static var __eclids: Array<Int> = [62306, 32068, 38538];

    public var prevSprX: Float = 0.0;
    public var dash: OldSkill;
    public var dashInf: Rows.MobSkillRow;
    public var isDashing: Bool;
    public var dashCount: Int = 0;
    public var dashArea: tool.Area;
    public var smokebomb: OldSkill;
    public var smokebombInf: Rows.MobSkillRow;
    public var smokebombDest: tool.CPoint;
    public var wasStunned: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "TimeKeeperBot", dmgTier, lifeTier);
        this.hei = 48.0;
        this.radius = 16.32;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        this.hide(cast(this._infos.props.delay, Float));
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.TimeKeeperBot {
        var e: en.mob.TimeKeeperBot = new en.mob.TimeKeeperBot(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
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
        var get2: SpriteLib = Assets.lib.get("atlas/TimeKeeperBot.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/TimeKeeperBot0_n.png", hxd.res.Image) : hxd.res.Image)));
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
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0);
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
            if (this.get_pf() == null || (this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)) == null) {
            this.dash.interrupt();
            return;
        }
        distance = 0.0;
                    var pf2: Platform;
                    pf2 = this.get_pf();
                    var roomAt: Room;
                    if (this._level == null) {
                        roomAt = null;
                    } else {
                        var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                        roomAt = levelMap.getRoomAt(this.cx, this.cy);
                    }
                    var id2: Int;
                    id2 = roomAt.id;
                    var lMap3: LevelMap;
                    lMap3 = pf2.lMap;
                    var left: Int;
                    left = pf2.left;
                    var walkY2: Int;
                    walkY2 = pf2.walkY;
                    var cellToRoom: Int = (left >= 0 && left < lMap3.wid && walkY2 >= 0 && walkY2 < lMap3.hei ? lMap3.cellToRoom[left + walkY2 * lMap3.wid] : -1);
                    var flag: Bool;
                    if (cellToRoom == id2) {
                        var lMap2: LevelMap;
                        lMap2 = pf2.lMap;
                        var n: Int;
                        n = pf2.left + pf2.wid - 1;
                        var walkY3: Int;
                        walkY3 = pf2.walkY;
                        var cellToRoom2: Int = (n >= 0 && n < lMap2.wid && walkY3 >= 0 && walkY3 < lMap2.hei ? lMap2.cellToRoom[n + walkY3 * lMap2.wid] : -1);
                        flag = cellToRoom2 == id2;
                    } else {
                        flag = false;
                    }
                    if (!flag) {
                        while (distance < cast(this.dashInf.props.distance, Float)) {
                            var pfRoom: Room;
                            pfRoom = this._level.map.getRoomAt(this.cx + this.dir * Std.int(distance + 1.0), this.get_pf().walkY);
                            if (pfRoom == null) break;
                    var pfRoomId: Int;
                                pfRoomId = pfRoom.id;
                                var roomAt2: Room;
                                if (this._level == null) {
                                    roomAt2 = null;
                                } else {
                                    var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                                    roomAt2 = levelMap2.getRoomAt(this.cx, this.cy);
                                }
                                if (pfRoomId != roomAt2.id) {
                                    break;
                                }
                    distance += 1.0;
                        }
                    } else {
                        var pf3: Platform;
                        pf3 = this.get_pf();
                        var cx2: Int;
                        cx2 = this.cx;
                        var dir2: Int;
                        dir2 = this.dir;
                        var n2: Int = (dir2 == -1 ? cx2 - pf3.left : pf3.left + pf3.wid - 1 - cx2);
                        var pf: Platform;
                        pf = this.get_pf();
                        var dir3: Int;
                        dir3 = this.dir;
                        var hasColl: Bool;
                        if (dir3 == -1) {
                            var lMap4: LevelMap;
                            lMap4 = pf.lMap;
                            var n3: Int;
                            n3 = pf.left - 1;
                            var walkY4: Int;
                            walkY4 = pf.walkY;
                            hasColl = lMap4.hasColl(n3, walkY4);
                        } else {
                            var lMap5: LevelMap;
                            lMap5 = pf.lMap;
                            var n4: Int;
                            n4 = pf.left + pf.wid - 1 + 1;
                            var walkY5: Int;
                            walkY5 = pf.walkY;
                            hasColl = lMap5.hasColl(n4, walkY5);
                        }
                        var n5: Int;
                        n5 = (hasColl ? 3 : 0);
                        var propsDistance: Float;
                        propsDistance = cast(this.dashInf.props.distance, Float);
                        var min: Float;
                        min = Math.min(n2 - n5, propsDistance);
                        distance = min;
                    }
                    var distance2: Float;
                    distance2 = distance;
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
        this.dash.dynOnCharging = (this_) -> {
        var lMap2: LevelMap;
        var n6: Int;
        var walkY2: Int;
        var hasColl2: Bool;
        var lMap3: LevelMap;
        var n7: Int;
        var walkY3: Int;
        var fx2: Fx = this._level.fx;
        var value: Float = (this.cx + this.xr) * 24.0;
        var value2: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        var distance3: Float = distance;
        if (this.get_pf() != null) {
            var pf: Platform = this.get_pf();
            var dir2: Int = this.dir;
            if (dir2 == -1) {
                hasColl2 = pf.lMap.hasColl(pf.left - 1, pf.walkY);
            } else {
                hasColl2 = pf.lMap.hasColl(pf.left + pf.wid - 1 + 1, pf.walkY);
            }
        } else {
            hasColl2 = false;
        }
        fx2.timeKeeperDash(value, value2, (distance3 + (hasColl2 ? 3 : 0)) * 24.0, this.dir, this_, 15637265);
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
        var str: String = (this.wasStunned ? "riseVanish" : "slashStartVanish");
        var play: AnimManager = this.spr.get_anim().play(str, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = 0.8;
        }
        play.stopOnLastFrame();
    };
        this.smokebomb.dynOnExecute = function(_arg: Float) {
        this._level.fx.smokeBombOpaque((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 96.0, 15132390, null);
        this._level.lAudio.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/enm_tkb_smoke.wav", hxd.res.Sound); }) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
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
                var map: LevelMap = this._level.map;
                var pf: Platform = map.platformGrid[x + y * map.wid];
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
            var value: Float = this.cy - element3.walkY;
            return value < 0.0 ? -value : value;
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
        var n: Int = pf.left - 1;
        var pfWalkY: Int = pf.walkY;
        if (pfLMap.hasColl(n, pfWalkY)) {
            return pf.left + 1;
        }
        var pfLMap2: LevelMap = pf.lMap;
        var n2: Int = pf.left + pf.wid - 1 + 1;
        var pfWalkY2: Int = pf.walkY;
        if (pfLMap2.hasColl(n2, pfWalkY2)) {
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
            var e1: Entity;
            e1 = e.next();
            if (e1.isDodgingWithoutParry()) {
                continue;
            }
            var dashArea: tool.Area = this.dashArea;
            var flag: Bool;
            if (e1.life > 0 && !e1.destroyed) {
                if (e1.useRectHitbox) {
                    if (dashArea.isCircle) {
                        var value: Float;
                        if (dashArea.relativeTo == null) {
                            value = dashArea.x;
                        } else {
                            var relativeTo2: Entity;
                            relativeTo2 = dashArea.relativeTo;
                            value = (relativeTo2.cx + relativeTo2.xr) * 24.0 + dashArea.x * dashArea.relativeTo.dir;
                        }
                        var flag2: Bool;
                        if (value >= (e1.cx + e1.xr) * 24.0 - e1.radius - dashArea.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            var value2: Float;
                            if (dashArea.relativeTo == null) {
                                value2 = dashArea.x;
                            } else {
                                var relativeTo3: Entity;
                                relativeTo3 = dashArea.relativeTo;
                                value2 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + dashArea.x * dashArea.relativeTo.dir;
                            }
                            flag2 = value2 < (e1.cx + e1.xr) * 24.0 + e1.radius + dashArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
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
                                    var relativeTo4: Entity;
                                    relativeTo4 = dashArea.relativeTo;
                                    value3 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - dashArea.relativeTo.hei * 0.5 + dashArea.y;
                                } else {
                                    var relativeTo5: Entity;
                                    relativeTo5 = dashArea.relativeTo;
                                    value3 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + dashArea.y;
                                }
                            }
                            flag3 = value3 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - dashArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag3 = false;
                        }
                        if (flag3) {
                            var value4: Float;
                            if (dashArea.relativeTo == null) {
                                value4 = dashArea.y;
                            } else {
                                if (dashArea.relativeTo.affects[0].length > 0) {
                                    var relativeTo6: Entity;
                                    relativeTo6 = dashArea.relativeTo;
                                    value4 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - dashArea.relativeTo.hei * 0.5 + dashArea.y;
                                } else {
                                    var relativeTo7: Entity;
                                    relativeTo7 = dashArea.relativeTo;
                                    value4 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + dashArea.y;
                                }
                            }
                            flag = value4 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + dashArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag = false;
                        }
                    } else {
                        var value5: Float;
                        if (dashArea.relativeTo == null) {
                            value5 = dashArea.x;
                        } else {
                            var relativeTo8: Entity;
                            relativeTo8 = dashArea.relativeTo;
                            value5 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + dashArea.x * dashArea.relativeTo.dir;
                        }
                        var flag4: Bool;
                        if (value5 >= (e1.cx + e1.xr) * 24.0 - e1.radius - dashArea.widPx * 0.5) {
                            var value6: Float;
                            if (dashArea.relativeTo == null) {
                                value6 = dashArea.x;
                            } else {
                                var relativeTo9: Entity;
                                relativeTo9 = dashArea.relativeTo;
                                value6 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + dashArea.x * dashArea.relativeTo.dir;
                            }
                            flag4 = value6 < (e1.cx + e1.xr) * 24.0 + e1.radius + dashArea.widPx * 0.5;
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
                                    var relativeTo10: Entity;
                                    relativeTo10 = dashArea.relativeTo;
                                    value7 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - dashArea.relativeTo.hei * 0.5 + dashArea.y;
                                } else {
                                    var relativeTo11: Entity;
                                    relativeTo11 = dashArea.relativeTo;
                                    value7 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + dashArea.y;
                                }
                            }
                            flag5 = value7 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - dashArea.heiPx * 0.5;
                        } else {
                            flag5 = false;
                        }
                        if (flag5) {
                            var value8: Float;
                            if (dashArea.relativeTo == null) {
                                value8 = dashArea.y;
                            } else {
                                if (dashArea.relativeTo.affects[0].length > 0) {
                                    var relativeTo12: Entity;
                                    relativeTo12 = dashArea.relativeTo;
                                    value8 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - dashArea.relativeTo.hei * 0.5 + dashArea.y;
                                } else {
                                    var relativeTo13: Entity;
                                    relativeTo13 = dashArea.relativeTo;
                                    value8 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + dashArea.y;
                                }
                            }
                            flag = value8 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + dashArea.heiPx * 0.5;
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
                            var relativeTo14: Entity;
                            relativeTo14 = dashArea.relativeTo;
                            value9 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + dashArea.x * dashArea.relativeTo.dir;
                        }
                        var value10: Float;
                        if (dashArea.relativeTo == null) {
                            value10 = dashArea.y;
                        } else {
                            if (dashArea.relativeTo.affects[0].length > 0) {
                                var relativeTo15: Entity;
                                relativeTo15 = dashArea.relativeTo;
                                value10 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - dashArea.relativeTo.hei * 0.5 + dashArea.y;
                            } else {
                                var relativeTo16: Entity;
                                relativeTo16 = dashArea.relativeTo;
                                value10 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + dashArea.y;
                            }
                        }
                        var value11: Float;
                        value11 = (e1.cx + e1.xr) * 24.0;
                        var value12: Float;
                        value12 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                        flag = (value9 - value11) * (value9 - value11) + (value10 - value12) * (value10 - value12) <= (dashArea.widPx / 24.0 * 24.0 * 0.5 + e1.radius) * (dashArea.widPx / 24.0 * 24.0 * 0.5 + e1.radius);
                    } else {
                        var value13: Float;
                        if (dashArea.relativeTo == null) {
                            value13 = dashArea.x;
                        } else {
                            var relativeTo17: Entity;
                            relativeTo17 = dashArea.relativeTo;
                            value13 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + dashArea.x * dashArea.relativeTo.dir;
                        }
                        var flag6: Bool;
                        if ((e1.cx + e1.xr) * 24.0 >= value13 - dashArea.widPx * 0.5 - e1.radius * 0.75) {
                            var value14: Float;
                            if (dashArea.relativeTo == null) {
                                value14 = dashArea.x;
                            } else {
                                var relativeTo18: Entity;
                                relativeTo18 = dashArea.relativeTo;
                                value14 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + dashArea.x * dashArea.relativeTo.dir;
                            }
                            flag6 = (e1.cx + e1.xr) * 24.0 < value14 + dashArea.widPx * 0.5 + e1.radius * 0.75;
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
                                    var relativeTo19: Entity;
                                    relativeTo19 = dashArea.relativeTo;
                                    value15 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - dashArea.relativeTo.hei * 0.5 + dashArea.y;
                                } else {
                                    var relativeTo20: Entity;
                                    relativeTo20 = dashArea.relativeTo;
                                    value15 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + dashArea.y;
                                }
                            }
                            flag7 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 >= value15 - dashArea.heiPx * 0.5 - e1.radius * 0.75;
                        } else {
                            flag7 = false;
                        }
                        if (flag7) {
                            var value16: Float;
                            if (dashArea.relativeTo == null) {
                                value16 = dashArea.y;
                            } else {
                                if (dashArea.relativeTo.affects[0].length > 0) {
                                    var relativeTo21: Entity;
                                    relativeTo21 = dashArea.relativeTo;
                                    value16 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - dashArea.relativeTo.hei * 0.5 + dashArea.y;
                                } else {
                                    var relativeTo22: Entity;
                                    relativeTo22 = dashArea.relativeTo;
                                    value16 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + dashArea.y;
                                }
                            }
                            flag = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 < value16 + dashArea.heiPx * 0.5 + e1.radius * 0.75;
                        } else {
                            flag = false;
                        }
                    }
                }
            } else {
                flag = false;
            }
            if (flag && !e1.cd.fastCheck.exists(1772093440 | (this.__uid & 2097151))) {
                var flag8: Bool;
                if (this.dir == 1) {
                    var value17: Float = (e1.spr != null ? e1.spr.x : (e1.cx + e1.xr) * 24.0);
                    var value18: Float = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
                    flag8 = value17 > value18 + this.dir * 5;
                } else {
                    var value19: Float = (e1.spr != null ? e1.spr.x : (e1.cx + e1.xr) * 24.0);
                    var value20: Float = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
                    flag8 = value19 < value20 + this.dir * 5;
                }
                if (flag8) {
                    var e1Cd: tool.Cooldown;
                    e1Cd = e1.cd;
                    var n: Int;
                    n = 1772093440 | (this.__uid & 2097151);
                    e1Cd._setF(n, 0.5 * e1.cd.baseFps, false);
                    e1.cancelVelocities();
                    var atk: tool.atk.AttackData;
                    atk = tool.atk.AttackUtils.createFromMob(this, super.getOldSkillInfos("dash").power, this.brutalityTier);
                    tool.atk.AttackUtils.hit(atk, e1);
                    if (atk.hitResult == HitResult.Block) {
                        super.get_mvWalk().cancelJump();
                        this.bdx = this.dx = 0.0;
                        this.endDash(true);
                        super.bump(-this.dir * 0.1, -0.2, null);
                        super.setPosCase(e1.cx + e1.dir * 2, e1.cy, null, null);
                    }
                }
            }
        }
    }

    public function prepareDashAttk(): Void {
        this.dashCount = 1 + Std.random(2);
        var nemesisTarget: Entity = this.nemesisTarget;
        var dir: Int = (nemesisTarget == null ? this.dir : ((nemesisTarget.cx + nemesisTarget.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
        var dir2: Int = (dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir2) {
            this.onDirChange(dir2);
        }
        @:bypassAccessor this.dir = dir2;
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
            var dir: Int = (-this.dir >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != dir) {
                this.onDirChange(dir);
            }
            @:bypassAccessor this.dir = dir;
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
            var n: Int = this.cx - pf2.left;
            var pf: Platform = super.get_pf();
            var dir: Int = ((pf.left + pf.wid - 1 - this.cx < n ? -1 : 1) >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != dir) {
                this.onDirChange(dir);
            }
            @:bypassAccessor this.dir = dir;
        }
        this.wasStunned = this.wasStunned || this.affects[8].length > 0;
        if (!this.isDashing) {
            return;
        }
        var flag: Bool;
        if (this.dx != 0.0) {
            if (super.get_pf() != null) {
                var pf3: Platform;
                pf3 = super.get_pf();
                var cx2: Int;
                cx2 = this.cx;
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
            if (!this.cd._hasSetF(1795162112, 0.01 * this.cd.baseFps, false)) {
                this._level.fx.timeKeeperDashSpark(this);
                var prevSprX: Float = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
                this.prevSprX = prevSprX;
            }
        }
        if (this.hidden) {
            if (!this.cd._hasSetF(211812352, 0.1 * this.cd.baseFps, false)) {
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
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            lAudio.playEventAt((cast loader.loadCache("sfx/active/active_grenade_flash.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, "enm_rise");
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
        var flag: Bool;
        var levelMap: LevelMap;
        var detected: Bool;
        var levelMap2: LevelMap;
        var levelMap3: LevelMap;
        var levelMap4: LevelMap;
        var fastSpot: SpotFlags;
        var n: Int;
        var levelMap5: LevelMap;
        var levelMap6: LevelMap;
        var levelMap7: LevelMap;
        var fastSpot2: SpotFlags;
        var n4: Int;
        var n6: Int;
        var n7: Int;
        var levelMap8: LevelMap;
        var wid2: Int;
        var flag2: Bool;
        var wid3: Int;
        var levelMap9: LevelMap;
        var levelMap10: LevelMap;
        var wid4: Int;
        var fastSpot3: SpotFlags;
        var n8: Int;
        var n9: Int;
        var levelMap11: LevelMap;
        var wid5: Int;
        var flag5: Bool;
        var wid6: Int;
        var levelMap12: LevelMap;
        var levelMap13: LevelMap;
        var wid7: Int;
        var fastSpot4: SpotFlags;
        var n11: Int;
        var n12: Int;
        var n13: Int;
        var n14: Int;
        var d: Float = (super.isFacing(e) ? this.dashInf.radius : 0.0);
        if (e.get_pf() == super.get_pf()) {
            var value: Float = e.cx + e.xr - (this.cx + this.xr);
            flag = (value < 0.0 ? -value : value) <= d;
        } else {
            flag = false;
        }
        if (flag) {
            var rtFlag:Bool = false;
            var rtLimit:Null<Int> = null;
            var rtOwner:Entity = this;
            var hasColl: Bool;
            if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
                if (this._level == null) {
                    levelMap = null;
                } else {
                    levelMap = this._level.map;
                }
                var eCx: Int = e.cx;
                var eCy: Int = e.cy;
                hasColl = levelMap.hasColl(eCx, eCy);
            } else {
                hasColl = false;
            }
            if (hasColl) {
                detected = super.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>)) || super.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
            } else {
                var n15: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var n16: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var n17: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                var n18: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
                if (rtLimit != null) {
                    var n19: Int = n15;
                    var n2: Int = n16;
                    var n3: Int = n17;
                    var n5: Int = n18;
                    if ((this : Entity)._level == null) {
                        levelMap2 = null;
                    } else {
                        levelMap2 = (this : Entity)._level.map;
                    }
                    var flag3: Bool;
                    if (!(n15 >= 0 && n15 < levelMap2.wid && n16 >= 0 && n16 < levelMap2.hei) || levelMap2.hasColl(n15, n16) && levelMap2.collisions[n15 + n16 * levelMap2.wid] & 4 == 0) {
                        if (rtFlag) {
                            if ((this : Entity)._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = (this : Entity)._level.map;
                            }
                            if (n15 >= 0 && n15 < levelMap3.wid && n16 >= 0 && n16 < levelMap3.hei) {
                                if (levelMap3.collisions[n15 + n16 * levelMap3.wid] & 8 != 0) {
                                    if (levelMap3.hasColl(n15, n16 + 1)) {
                                        var rtIndex = n16 - 1;
                                        flag3 = n15 >= 0 && n15 < levelMap3.wid && rtIndex >= 0 && rtIndex < levelMap3.hei && levelMap3.collisions[n15 + (rtIndex) * levelMap3.wid] & 512 != 0;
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
                    var flag8: Bool;
                    if (!flag3) {
                        if ((this : Entity)._level == null) {
                            levelMap4 = null;
                        } else {
                            levelMap4 = (this : Entity)._level.map;
                        }
                        var rtLimit2: Int = cast(rtLimit, Int);
                        var n20: Int = n15 + n16 * levelMap4.wid;
                        if (n20 >= levelMap4.fastSpots.length) {
                            flag8 = false;
                        } else {
                            fastSpot = levelMap4.fastSpots[n20];
                            if (fastSpot != null && (rtLimit2 > 31 ? fastSpot.high : fastSpot.low) & 1 << rtLimit2 != 0) { flag8 = true; } else { flag8 = false; }
                        }
                    } else {
                        flag8 = true;
                    }
                    var flag9: Bool;
                    if (flag8) {
                        if ((this : Entity)._level == null) {
                            levelMap5 = null;
                        } else {
                            levelMap5 = (this : Entity)._level.map;
                        }
                        var flag10: Bool;
                        if (!(n17 >= 0 && n17 < levelMap5.wid && n18 >= 0 && n18 < levelMap5.hei) || levelMap5.hasColl(n17, n18) && levelMap5.collisions[n17 + n18 * levelMap5.wid] & 4 == 0) {
                            if (rtFlag) {
                                if ((this : Entity)._level == null) {
                                    levelMap6 = null;
                                } else {
                                    levelMap6 = (this : Entity)._level.map;
                                }
                                if (n17 >= 0 && n17 < levelMap6.wid && n18 >= 0 && n18 < levelMap6.hei) {
                                    if (levelMap6.collisions[n17 + n18 * levelMap6.wid] & 8 != 0) {
                                        if (levelMap6.hasColl(n17, n18 + 1)) {
                                            var rtIndex = n18 - 1;
                                            flag10 = n17 >= 0 && n17 < levelMap6.wid && rtIndex >= 0 && rtIndex < levelMap6.hei && levelMap6.collisions[n17 + (rtIndex) * levelMap6.wid] & 512 != 0;
                                        } else {
                                            flag10 = true;
                                        }
                                    } else {
                                        flag10 = false;
                                    }
                                } else {
                                    flag10 = false;
                                }
                            } else {
                                flag10 = false;
                            }
                        } else {
                            flag10 = true;
                        }
                        var flag4: Bool;
                        if (!flag10) {
                            if ((this : Entity)._level == null) {
                                levelMap7 = null;
                            } else {
                                levelMap7 = (this : Entity)._level.map;
                            }
                            var rtLimit3: Int = cast(rtLimit, Int);
                            var n21: Int = n17 + n18 * levelMap7.wid;
                            if (n21 >= levelMap7.fastSpots.length) {
                                flag4 = false;
                            } else {
                                fastSpot2 = levelMap7.fastSpots[n21];
                                if (fastSpot2 != null && (rtLimit3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << rtLimit3 != 0) { flag4 = true; } else { flag4 = false; }
                            }
                        } else {
                            flag4 = true;
                        }
                        flag9 = !flag4;
                    } else {
                        flag9 = true;
                    }
                    if (flag9) {
                        detected = false;
                    } else {
                        var n22: Int = n18 - n16;
                        var n23: Int = n17 - n15;
                        var n24: Int = (n22 < 0 ? -n22 : n22);
                        var n25: Int = (n23 < 0 ? -n23 : n23);
                        var flag11: Bool = n24 > n25;
                        if (flag11) {
                            n19 = n16;
                            n2 = n15;
                            n3 = n18;
                            n5 = n17;
                        }
                        if (n3 < n19) {
                            var n26: Int = n19;
                            n19 = n3;
                            n3 = n26;
                            var n27: Int = n2;
                            n2 = n5;
                            n5 = n27;
                        }
                        var n28: Int = n3 - n19;
                        var n6: Int = n5 - n2;
                        var n29: Int = (n6 < 0 ? -n6 : n6);
                        var n30: Int = Math.floor(n29);
                        var n31: Int = Math.floor(n28 / 2.0);
                        var n10: Int = n2;
                        var n32: Int = (n2 < n5 ? 1 : -1);
                        var flag12: Bool = true;
                        if (flag11) {
                            for (i in n19...(n3 + 1)) {
                                if (rtOwner._level == null) {
                                    levelMap8 = null;
                                } else {
                                    levelMap8 = rtOwner._level.map;
                                }
                                var flag6: Bool;
                                if (!(n10 >= 0 && n10 < levelMap8.wid && i >= 0 && i < levelMap8.hei) || (n10 >= 0 && n10 < levelMap8.wid && i >= 0 && i < levelMap8.hei ? levelMap8.collisions[n10 + i * levelMap8.wid] & 1 != 0 : true) && levelMap8.collisions[n10 + i * levelMap8.wid] & 4 == 0) {
                                    if (rtFlag) {
                                        if (rtOwner._level == null) {
                                            levelMap9 = null;
                                        } else {
                                            levelMap9 = rtOwner._level.map;
                                        }
                                        if (n10 >= 0 && n10 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                            if (levelMap9.collisions[n10 + i * levelMap9.wid] & 8 != 0) {
                                                if (levelMap9.hasColl(n10, i + 1)) {
                                                    var rtIndex = i - 1;
                                                    flag6 = n10 >= 0 && n10 < levelMap9.wid && rtIndex >= 0 && rtIndex < levelMap9.hei && levelMap9.collisions[n10 + (rtIndex) * levelMap9.wid] & 512 != 0;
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
                                    if (rtOwner._level == null) {
                                        levelMap10 = null;
                                    } else {
                                        levelMap10 = rtOwner._level.map;
                                    }
                                    var rtLimit4: Int = cast(rtLimit, Int);
                                    var n33: Int = n10 + i * levelMap10.wid;
                                    if (n33 >= levelMap10.fastSpots.length) {
                                        flag7 = false;
                                    } else {
                                        fastSpot3 = levelMap10.fastSpots[n33];
                                        if (fastSpot3 != null && (rtLimit4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << rtLimit4 != 0) { flag7 = true; } else { flag7 = false; }
                                    }
                                } else {
                                    flag7 = true;
                                }
                                if (!flag7) {
                                    flag12 = false;
                                    break;
                                }
                                var n34: Int = n31 - n30;
                                n31 = n34;
                                if (n34 < 0) {
                                    n10 += n32;
                                    n31 += n28;
                                }
                            }
                        } else {
                            for (i2 in n19...(n3 + 1)) {
                                if (rtOwner._level == null) {
                                    levelMap11 = null;
                                } else {
                                    levelMap11 = rtOwner._level.map;
                                }
                                var flag13: Bool;
                                if (!(i2 >= 0 && i2 < levelMap11.wid && n10 >= 0 && n10 < levelMap11.hei) || (i2 >= 0 && i2 < levelMap11.wid && n10 >= 0 && n10 < levelMap11.hei ? levelMap11.collisions[i2 + n10 * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[i2 + n10 * levelMap11.wid] & 4 == 0) {
                                    if (rtFlag) {
                                        if (rtOwner._level == null) {
                                            levelMap12 = null;
                                        } else {
                                            levelMap12 = rtOwner._level.map;
                                        }
                                        if (i2 >= 0 && i2 < levelMap12.wid && n10 >= 0 && n10 < levelMap12.hei) {
                                            if (levelMap12.collisions[i2 + n10 * levelMap12.wid] & 8 != 0) {
                                                if (levelMap12.hasColl(i2, n10 + 1)) {
                                                    var rtIndex = n10 - 1;
                                                    flag13 = i2 >= 0 && i2 < levelMap12.wid && rtIndex >= 0 && rtIndex < levelMap12.hei && levelMap12.collisions[i2 + (rtIndex) * levelMap12.wid] & 512 != 0;
                                                } else {
                                                    flag13 = true;
                                                }
                                            } else {
                                                flag13 = false;
                                            }
                                        } else {
                                            flag13 = false;
                                        }
                                    } else {
                                        flag13 = false;
                                    }
                                } else {
                                    flag13 = true;
                                }
                                var flag14: Bool;
                                if (!flag13) {
                                    if (rtOwner._level == null) {
                                        levelMap13 = null;
                                    } else {
                                        levelMap13 = rtOwner._level.map;
                                    }
                                    var rtLimit5: Int = cast(rtLimit, Int);
                                    var n35: Int = i2 + n10 * levelMap13.wid;
                                    if (n35 >= levelMap13.fastSpots.length) {
                                        flag14 = false;
                                    } else {
                                        fastSpot4 = levelMap13.fastSpots[n35];
                                        if (fastSpot4 != null && (rtLimit5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << rtLimit5 != 0) { flag14 = true; } else { flag14 = false; }
                                    }
                                } else {
                                    flag14 = true;
                                }
                                if (!flag14) {
                                    flag12 = false;
                                    break;
                                }
                                var n36: Int = n31 - n30;
                                n31 = n36;
                                if (n36 < 0) {
                                    n10 += n32;
                                    n31 += n28;
                                }
                            }
                        }
                        detected = flag12;
                    }
                } else {
                    var n37: Int = n15;
                    var n38: Int = n16;
                    var n39: Int = n17;
                    var n40: Int = n18;
                    var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (rtFlag ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                    if (!(isPositionEmptyWithoutOneWay(n15, n16) && isPositionEmptyWithoutOneWay(n17, n18))) {
                        detected = false;
                    } else {
                        var n41: Int = n18 - n16;
                        var n42: Int = n17 - n15;
                        var n43: Int = (n41 < 0 ? -n41 : n41);
                        var n44: Int = (n42 < 0 ? -n42 : n42);
                        var flag15: Bool = n43 > n44;
                        if (flag15) {
                            n37 = n16;
                            n38 = n15;
                            n39 = n18;
                            n40 = n17;
                        }
                        if (n39 < n37) {
                            var n45: Int = n37;
                            n37 = n39;
                            n39 = n45;
                            var n46: Int = n38;
                            n38 = n40;
                            n40 = n46;
                        }
                        var n47: Int = n39 - n37;
                        var n12: Int = n40 - n38;
                        var n48: Int = (n12 < 0 ? -n12 : n12);
                        var n49: Int = Math.floor(n48);
                        var n50: Int = Math.floor(n47 / 2.0);
                        var n51: Int = n38;
                        var n52: Int = (n38 < n40 ? 1 : -1);
                        var flag16: Bool = true;
                        if (flag15) {
                            for (i3 in n37...(n39 + 1)) {
                                if (!isPositionEmptyWithoutOneWay(n51, i3)) {
                                    flag16 = false;
                                    break;
                                }
                                var n53: Int = n50 - n49;
                                n50 = n53;
                                if (n53 < 0) {
                                    n51 += n52;
                                    n50 += n47;
                                }
                            }
                        } else {
                            for (i4 in n37...(n39 + 1)) {
                                if (!isPositionEmptyWithoutOneWay(i4, n51)) {
                                    flag16 = false;
                                    break;
                                }
                                var n54: Int = n50 - n49;
                                n50 = n54;
                                if (n54 < 0) {
                                    n51 += n52;
                                    n50 += n47;
                                }
                            }
                        }
                        detected = flag16;
                    }
                }
            }
        } else {
            detected = false;
        }
        return detected;
    }

    public override function canBeRevealedBy(h: en.Hero): Bool {
        var value: Float;
        if (super.isFacing(h) && h.canBeDetected() && h.get_pf() == super.get_pf()) {
            var value2: Float = h.cx + h.xr - (this.cx + this.xr);
            value = (value2 < 0.0 ? -value2 : value2);
        } else {
            return false;
        }
        return value <= cast(this.dashInf.props.distance, Float);
    }

    public override function onDetectRevealer(h: en.Hero): Void {
        var dir: Int = (h == null ? this.dir : ((h.cx + h.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
        var dir2: Int = (dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir2) {
            this.onDirChange(dir2);
        }
        @:bypassAccessor this.dir = dir2;
        this.reveal();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.TimeKeeperBot.__eclids;
    }
}
