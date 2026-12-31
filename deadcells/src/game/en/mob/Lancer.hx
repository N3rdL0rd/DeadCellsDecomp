// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.Platform;
import level.Room;
import libs.heaps.HParticle;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;

class Lancer extends en.Mob {
    public static var __eclids: Array<Int> = [11727, 32068, 38538];

    public var areaHor: tool.Area;
    public var areaVertUp: tool.Area;
    public var areaVertBot: tool.Area;
    public var rangeVert: Float;
    public var bumpCCHor: Float = 0.3;
    public var atkFx: HParticle;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, this.getKind(), dmgTier, lifeTier);
        this.hei = 60.0;
        this.radius = 19.200000000000003;
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Lancer {
        var e: en.mob.Lancer = new en.mob.Lancer(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public function getKind(): String {
        return "Lancer";
    }

    public function getLib(): SpriteLib {
        return Assets.lib.get("atlas/lancer.atlas");
    }

    public function getNormalMap(): h3d.mat.Texture {
        return ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/lancer_n.png", hxd.res.Image); }) : hxd.res.Image));
    }

    public override function init(): Void {
        super.init();
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(this.getLib(), null, 0.5, 0.5, null, true, null, this.getNormalMap());
        var spr: HSprite = this.spr;
        var scaleX: Float = 0.9 + Math.random() * 0.09999999999999998;
        spr.scaleX = scaleX;
        spr.scaleY = scaleX;
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("fall", 10, null, function(): Bool {
            var flag: Bool;
            if (this._level != null) {
                var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                if (levelMap != null) {
                    var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                    var cx2: Int = this.cx;
                    var n: Int = this.cy + 1;
                    if (levelMap2.hasColl(cx2, n) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        flag = true;
                    } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        var levelMap3: LevelMap = (this._level == null ? null : this._level.map);
                        var cx: Int = this.cx;
                        var cy: Int = this.cy;
                        flag = cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei && levelMap3.collisions[cx + cy * levelMap3.wid] & 512 != 0;
                    } else {
                        flag = false;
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
        this.spr.get_anim().registerStateAnim("walk", 1, null, function(): Bool {
            var flag: Bool;
            if (this._level != null) {
                var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                if (levelMap != null) {
                    var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                    var cx2: Int = this.cx;
                    var n: Int = this.cy + 1;
                    if (levelMap2.hasColl(cx2, n) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        flag = true;
                    } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        var levelMap3: LevelMap = (this._level == null ? null : this._level.map);
                        var cx: Int = this.cx;
                        var cy: Int = this.cy;
                        flag = cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei && levelMap3.collisions[cx + cy * levelMap3.wid] & 512 != 0;
                    } else {
                        flag = false;
                    }
                } else {
                    flag = false;
                }
            } else {
                flag = false;
            }
            var flag2: Bool;
            if (flag) {
                flag2 = (this.dx < 0.0 ? -this.dx : this.dx) >= 0.03;
            } else {
                flag2 = false;
            }
            if (flag2 && !this.isUnconscious() && !this.moveBlocked()) {
                return !this.aiLocked();
            }
            return false;
        });
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        this.spr.get_anim().registerTransition("idle", "atkLoad", "idleAtkLoad", null, null, null);
        this.spr.get_anim().registerTransition("idle", "atkUpLoad", "idleAtkUpLoad", null, null, null);
        this.spr.get_anim().registerTransition("idle", "atkBotLoad", "idleAtkBotLoad", null, null, null);
        this.spr.get_anim().registerTransition("atk", "idle", "atkIdle", null, null, null);
        this.spr.get_anim().registerTransition("atkUp", "idle", "atkUpIdle", null, null, null);
        this.spr.get_anim().registerTransition("atkBot", "idle", "atkBotIdle", null, null, null);
        this.spr.get_anim().registerTransition("walk", "atkLoad", "idleAtkLoad", null, null, null);
        this.spr.get_anim().registerTransition("walk", "atkUpLoad", "idleAtkUpLoad", null, null, null);
        this.spr.get_anim().registerTransition("walk", "atkBotLoad", "idleAtkBotLoad", null, null, null);
        this.spr.get_anim().registerTransition("atk", "walk", "atkIdle", null, null, null);
        this.spr.get_anim().registerTransition("atkUp", "walk", "atkUpIdle", null, null, null);
        this.spr.get_anim().registerTransition("atkBot", "walk", "atkBotIdle", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
    }

    public override function setElite(disableEliteSkill: Bool): Void {
        super.setElite(disableEliteSkill);
        this.spr.get_anim().setStateAnimSpeed("walk", 2.0);
    }

    public override function initSkills(): Void {
        super.initSkills();
        if (this.areaHor == null) {
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            this.areaHor = new tool.Area(cast(this._infos.props.range, Float) * 24.0, 18.0);
            this.areaHor.setRelativePos(this, this.areaHor.widPx * 0.5, -10.0);
        }
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        this.rangeVert = cast(this._infos.props.range, Float);
        this.atkFx = null;
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("cc1");
        var announced=false;
        var atk: OldSkill = super.createOldSkill("cc1", null);
        atk.setTimers(inf.charge, inf.coolDown, null);
        atk.hitFrame = inf.hitFrame * 2;
        atk.useSoundsFromMob(inf);
        atk.dynOnChargeStart = () -> {
        this.spr.get_anim().play("atkLoad", null, null).loop(null);
        atk.playChargeSfx(null, null);
        announced = false;
        return;
    };
        atk.dynOnCharging = function(value: Float): Void {
            var announced3: Bool = announced;
            if (!announced3) {
                var chargeF2: Float = atk.chargeF;
                var framesToSec: Float = (chargeF2 > 0.0 ? atk.framesToSec(atk.chargeF) : 0.0);
                if (framesToSec <= 0.32) {
                    announced = true;
                    this._level.fx.attackAnnounce(this);
                }
            }
        };
        atk.dynOnAttackAnim = function(): Void {
            this.spr.get_anim().play("atk", null, null);
            var fx2: Fx = this._level.fx;
            var value2: Float = this.cx + this.xr;
            var value3: Float = this.cy + this.yr;
            var dir: Int = this.dir;
            var castSpeed: Float = atk.getCastSpeed();
            this.atkFx = fx2.playEnmAnimTop("lancerFxAtk", value2 * 24.0, value3 * 24.0, dir, cast 1, castSpeed, null);
        };
        atk.dynOnExecute = function(value: Float): Void {
            atk.playReleaseSfx(null, null);
            var value4: Float = this.dir * this.bumpCCHor;
            var life: Int = this.life;
            if (life > 0 && !this.destroyed) {
                var n: Int = (value4 > 0.0 ? 1 : -1);
                var value5: Float = 0.5 + (this.dx + this.bdx + (value4 < 0.0 ? -value4 : value4)) * 5.0;
                var value6: Float;
                if (this.get_pf() == null) {
                    value6 = 0.0;
                } else {
                    var value7: Float = this.cx + this.xr;
                    var left: Int;
                    if (n == -1) {
                        left = this.get_pf().left;
                    } else {
                        var pf: Platform = this.get_pf();
                        left = pf.left + pf.wid - 1 + 1;
                    }
                    var value8: Float = value7 - left;
                    value6 = (value8 < 0.0 ? -value8 : value8);
                }
                if (value5 < value6) {
                    this.bump(value4, 0.0, true);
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
                var areaHor2: tool.Area = this.areaHor;
                var flag: Bool;
                if (o1.life <= 0 || o1.destroyed) {
                    flag = false;
                } else {
                    if (o1.useRectHitbox) {
                        if (areaHor2.isCircle) {
                            var value9: Float;
                            if (areaHor2.relativeTo == null) {
                                value9 = areaHor2.x;
                            } else {
                                var relativeTo2: Entity = areaHor2.relativeTo;
                                value9 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                            }
                            var flag2: Bool;
                            if (value9 >= (o1.cx + o1.xr) * 24.0 - o1.radius - areaHor2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var value10: Float;
                                if (areaHor2.relativeTo == null) {
                                    value10 = areaHor2.x;
                                } else {
                                    var relativeTo3: Entity = areaHor2.relativeTo;
                                    value10 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                                }
                                flag2 = value10 < (o1.cx + o1.xr) * 24.0 + o1.radius + areaHor2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag2 = false;
                            }
                            var flag3: Bool;
                            if (flag2) {
                                var value11: Float;
                                if (areaHor2.relativeTo == null) {
                                    value11 = areaHor2.y;
                                } else {
                                    if (areaHor2.relativeTo.affects[0].length > 0) {
                                        var relativeTo4: Entity = areaHor2.relativeTo;
                                        value11 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - areaHor2.relativeTo.hei * 0.5 + areaHor2.y;
                                    } else {
                                        var relativeTo5: Entity = areaHor2.relativeTo;
                                        value11 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + areaHor2.y;
                                    }
                                }
                                flag3 = value11 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - areaHor2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag3 = false;
                            }
                            if (flag3) {
                                var value12: Float;
                                if (areaHor2.relativeTo == null) {
                                    value12 = areaHor2.y;
                                } else {
                                    if (areaHor2.relativeTo.affects[0].length > 0) {
                                        var relativeTo6: Entity = areaHor2.relativeTo;
                                        value12 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - areaHor2.relativeTo.hei * 0.5 + areaHor2.y;
                                    } else {
                                        var relativeTo7: Entity = areaHor2.relativeTo;
                                        value12 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + areaHor2.y;
                                    }
                                }
                                flag = value12 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + areaHor2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag = false;
                            }
                        } else {
                            var value14: Float;
                            if (areaHor2.relativeTo == null) {
                                value14 = areaHor2.x;
                            } else {
                                var relativeTo8: Entity = areaHor2.relativeTo;
                                value14 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                            }
                            var flag4: Bool;
                            if (value14 >= (o1.cx + o1.xr) * 24.0 - o1.radius - areaHor2.widPx * 0.5) {
                                var value15: Float;
                                if (areaHor2.relativeTo == null) {
                                    value15 = areaHor2.x;
                                } else {
                                    var relativeTo9: Entity = areaHor2.relativeTo;
                                    value15 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                                }
                                flag4 = value15 < (o1.cx + o1.xr) * 24.0 + o1.radius + areaHor2.widPx * 0.5;
                            } else {
                                flag4 = false;
                            }
                            var flag5: Bool;
                            if (flag4) {
                                var value16: Float;
                                if (areaHor2.relativeTo == null) {
                                    value16 = areaHor2.y;
                                } else {
                                    if (areaHor2.relativeTo.affects[0].length > 0) {
                                        var relativeTo10: Entity = areaHor2.relativeTo;
                                        value16 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - areaHor2.relativeTo.hei * 0.5 + areaHor2.y;
                                    } else {
                                        var relativeTo11: Entity = areaHor2.relativeTo;
                                        value16 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + areaHor2.y;
                                    }
                                }
                                flag5 = value16 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - areaHor2.heiPx * 0.5;
                            } else {
                                flag5 = false;
                            }
                            if (flag5) {
                                var value17: Float;
                                if (areaHor2.relativeTo == null) {
                                    value17 = areaHor2.y;
                                } else {
                                    if (areaHor2.relativeTo.affects[0].length > 0) {
                                        var relativeTo12: Entity = areaHor2.relativeTo;
                                        value17 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - areaHor2.relativeTo.hei * 0.5 + areaHor2.y;
                                    } else {
                                        var relativeTo13: Entity = areaHor2.relativeTo;
                                        value17 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + areaHor2.y;
                                    }
                                }
                                flag = value17 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + areaHor2.heiPx * 0.5;
                            } else {
                                flag = false;
                            }
                        }
                    } else {
                        if (areaHor2.isCircle) {
                            var value18: Float;
                            if (areaHor2.relativeTo == null) {
                                value18 = areaHor2.x;
                            } else {
                                var relativeTo14: Entity = areaHor2.relativeTo;
                                value18 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                            }
                            var value19: Float;
                            if (areaHor2.relativeTo == null) {
                                value19 = areaHor2.y;
                            } else {
                                if (areaHor2.relativeTo.affects[0].length > 0) {
                                    var relativeTo15: Entity = areaHor2.relativeTo;
                                    value19 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - areaHor2.relativeTo.hei * 0.5 + areaHor2.y;
                                } else {
                                    var relativeTo16: Entity = areaHor2.relativeTo;
                                    value19 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + areaHor2.y;
                                }
                            }
                            var value20: Float = (o1.cx + o1.xr) * 24.0;
                            var value21: Float = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5;
                            flag = (value18 - value20) * (value18 - value20) + (value19 - value21) * (value19 - value21) <= (areaHor2.widPx / 24.0 * 24.0 * 0.5 + o1.radius) * (areaHor2.widPx / 24.0 * 24.0 * 0.5 + o1.radius);
                        } else {
                            var value22: Float;
                            if (areaHor2.relativeTo == null) {
                                value22 = areaHor2.x;
                            } else {
                                var relativeTo17: Entity = areaHor2.relativeTo;
                                value22 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                            }
                            var flag6: Bool;
                            if ((o1.cx + o1.xr) * 24.0 >= value22 - areaHor2.widPx * 0.5 - o1.radius * 0.75) {
                                var value23: Float;
                                if (areaHor2.relativeTo == null) {
                                    value23 = areaHor2.x;
                                } else {
                                    var relativeTo18: Entity = areaHor2.relativeTo;
                                    value23 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                                }
                                flag6 = (o1.cx + o1.xr) * 24.0 < value23 + areaHor2.widPx * 0.5 + o1.radius * 0.75;
                            } else {
                                flag6 = false;
                            }
                            var flag7: Bool;
                            if (flag6) {
                                var value24: Float;
                                if (areaHor2.relativeTo == null) {
                                    value24 = areaHor2.y;
                                } else {
                                    if (areaHor2.relativeTo.affects[0].length > 0) {
                                        var relativeTo19: Entity = areaHor2.relativeTo;
                                        value24 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - areaHor2.relativeTo.hei * 0.5 + areaHor2.y;
                                    } else {
                                        var relativeTo20: Entity = areaHor2.relativeTo;
                                        value24 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + areaHor2.y;
                                    }
                                }
                                flag7 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 >= value24 - areaHor2.heiPx * 0.5 - o1.radius * 0.75;
                            } else {
                                flag7 = false;
                            }
                            if (flag7) {
                                var value25: Float;
                                if (areaHor2.relativeTo == null) {
                                    value25 = areaHor2.y;
                                } else {
                                    if (areaHor2.relativeTo.affects[0].length > 0) {
                                        var relativeTo21: Entity = areaHor2.relativeTo;
                                        value25 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - areaHor2.relativeTo.hei * 0.5 + areaHor2.y;
                                    } else {
                                        var relativeTo22: Entity = areaHor2.relativeTo;
                                        value25 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + areaHor2.y;
                                    }
                                }
                                flag = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 < value25 + areaHor2.heiPx * 0.5 + o1.radius * 0.75;
                            } else {
                                flag = false;
                            }
                        }
                    }
                }
                if (flag) {
                    tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, o1);
                }
            }
            var list: Array<{ var e: Int; var s: Int; }> = ([] : Array<{ var e: Int; var s: Int; }>);
            var info: { var e: Int; var s: Int; } = null;
            var areaHor5: tool.Area = this.areaHor;
            var value26: Float;
            if (areaHor5.relativeTo == null) {
                value26 = areaHor5.x;
            } else {
                var relativeTo23: Entity = areaHor5.relativeTo;
                value26 = (relativeTo23.cx + relativeTo23.xr) * 24.0 + areaHor5.x * areaHor5.relativeTo.dir;
            }
            var rpStart = Std.int(value26 - areaHor5.widPx * 0.5);
                    var areaHor3: tool.Area = this.areaHor;
            var value28: Float;
            if (areaHor3.relativeTo == null) {
                value28 = areaHor3.x;
            } else {
                var relativeTo24: Entity = areaHor3.relativeTo;
                value28 = (relativeTo24.cx + relativeTo24.xr) * 24.0 + areaHor3.x * areaHor3.relativeTo.dir;
            }
            var n4: Int = Std.int(value28 + areaHor3.widPx * 0.5);
            for (e2 in rpStart...n4) {
                var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                var n5: Int = Std.int(e2 / 24);
                var areaHor4: tool.Area = this.areaHor;
                var value30: Float;
                if (areaHor4.relativeTo == null) {
                    value30 = areaHor4.y;
                } else {
                    if (areaHor4.relativeTo.affects[0].length > 0) {
                        var relativeTo25: Entity = areaHor4.relativeTo;
                        value30 = (relativeTo25.cy + relativeTo25.yr) * 24.0 - areaHor4.relativeTo.hei * 0.5 + areaHor4.y;
                    } else {
                        var relativeTo26: Entity = areaHor4.relativeTo;
                        value30 = (relativeTo26.cy + relativeTo26.yr) * 24.0 - relativeTo26.hei * 0.5 + areaHor4.y;
                    }
                }
                var n6: Int = Std.int(value30 / 24.0);
                if (levelMap.hasCollEq(n5, n6, 225, 1)) {
                    if (info == null) {
                        var info2: { var e: Int; var s: Int; };
                        info2 = { s: e2, e: 0 };
                        info = info2;
                        list.push(info2);
                    } else {
                        info.e = e2;
                    }
                } else {
                    info = null;
                }
            }
            for (item in list) {
                var areaHor6: tool.Area = this.areaHor;
                var value31: Float;
                if (areaHor6.relativeTo == null) {
                    value31 = areaHor6.y;
                } else {
                    if (areaHor6.relativeTo.affects[0].length > 0) {
                        var relativeTo27: Entity = areaHor6.relativeTo;
                        value31 = (relativeTo27.cy + relativeTo27.yr) * 24.0 - areaHor6.relativeTo.hei * 0.5 + areaHor6.y;
                    } else {
                        var relativeTo28: Entity = areaHor6.relativeTo;
                        value31 = (relativeTo28.cy + relativeTo28.yr) * 24.0 - relativeTo28.hei * 0.5 + areaHor6.y;
                    }
                }
                var this2: en.mob.Lancer = this;
                var level2: pr.Level = this2._level;
                var fx2: Fx = this2._level.fx;
                var value32: Float = item.s - 4;
                var value33: Float = item.e + 4;
                var this3: en.mob.Lancer = this;
                var areaHor7: tool.Area = this3.areaHor;
                fx2.lancerGoThroughWall(value32, value33, value31, this3.areaHor.heiPx * 0.25, this.dir);
            }
            this.getOldSkill("cc2").prepare(null);
        };
        atk.dynOnInterrupt = function(r: Float) {
        if (this.atkFx != null) {
            this.atkFx.kill();
            this.atkFx = null;
        }
    };
        var inf1: Rows.MobSkillRow = super.getOldSkillInfos("cc2");
        var atk1: OldSkill = super.createOldSkill("cc2", null);
        atk1.setTimers(inf1.charge, inf1.coolDown, null);
        atk1.hitFrame = inf1.hitFrame * 2;
        atk1.useSoundsFromMob(inf1);
        atk1.dynOnChargeStart = () -> {
        this.spr.get_anim().play("atkLoad", null, null).loop(null);
        atk1.playChargeSfx(null, null);
        return;
    };
        atk1.dynOnCharging = (r) -> {};
        atk1.dynOnAttackAnim = function() {
        var play: AnimManager = this.spr.get_anim().play("atk", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = 2.0;
        }
        this.atkFx = this._level.fx.playEnmAnimTop("lancerFxAtk", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, cast 1, cast 2, null);
    };
        atk1.dynOnExecute = (inf) -> {
        var pf: Platform;
        var o: tool.Team.TeamIterator;

        var relativeTo2: Entity;
        var relativeTo3: Entity;
        var team2: Bool;
        var relativeTo4: Entity;
        var relativeTo5: Entity;
        var flag8: Bool;
        var relativeTo6: Entity;
        var relativeTo7: Entity;
        var relativeTo8: Entity;
        var relativeTo9: Entity;
        var relativeTo10: Entity;
        var relativeTo11: Entity;
        var relativeTo12: Entity;
        var relativeTo13: Entity;
        var relativeTo14: Entity;
        var relativeTo15: Entity;
        var relativeTo16: Entity;
        var relativeTo17: Entity;
        var relativeTo18: Entity;
        var relativeTo19: Entity;
        var relativeTo20: Entity;
        var relativeTo21: Entity;
        var relativeTo22: Entity;
        atk1.playReleaseSfx(null, null);
        var info: Float = this.dir * this.bumpCCHor;
        var life: Int = this.life;
        if (life > 0 && !this.destroyed) {
            var n2: Int = (info > 0.0 ? 1 : -1);
            var value34: Float = 0.5 + (this.dx + this.bdx + (info < 0.0 ? -info : info)) * 5.0;
            var value35: Float;
            if (this.get_pf() == null) {
                value35 = 0.0;
            } else {
                var value36: Float = this.cx + this.xr;
                var left2: Int;
                if (n2 == -1) {
                    left2 = this.get_pf().left;
                } else {
                    pf = this.get_pf();
                    left2 = pf.left + pf.wid - 1 + 1;
                }
                var value29: Float = value36 - left2;
                value35 = (value29 < 0.0 ? -value29 : value29);
            }
            if (value34 < value35) {
                this.bump(info, 0.0, true);
            }
        }
        this.lockAiS(inf1.lockAiAfter);
        if (this._team == null) {
            o = null;
        } else {
            var team3: tool.Team = this._team;
            o = team3.opponentsIterator.reset(team3);
        }
        while (o.hasNext()) {
            var o1: Entity = o.next();
            var areaHor2: tool.Area = this.areaHor;
            var flag: Bool;
            if (o1.life <= 0 || o1.destroyed) {
                flag = false;
            } else {
                if (o1.useRectHitbox) {
                    if (areaHor2.isCircle) {
                        var value9: Float;
                        if (areaHor2.relativeTo == null) {
                            value9 = areaHor2.x;
                        } else {
                            var relativeTo2: Entity = areaHor2.relativeTo;
                            value9 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                        }
                        var flag2: Bool;
                        if (value9 >= (o1.cx + o1.xr) * 24.0 - o1.radius - areaHor2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            var value10: Float;
                            if (areaHor2.relativeTo == null) {
                                value10 = areaHor2.x;
                            } else {
                                var relativeTo3: Entity = areaHor2.relativeTo;
                                value10 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                            }
                            flag2 = value10 < (o1.cx + o1.xr) * 24.0 + o1.radius + areaHor2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag2 = false;
                        }
                        var flag3: Bool;
                        if (flag2) {
                            var value11: Float;
                            if (areaHor2.relativeTo == null) {
                                value11 = areaHor2.y;
                            } else {
                                if (areaHor2.relativeTo.affects[0].length > 0) {
                                    var relativeTo4: Entity = areaHor2.relativeTo;
                                    value11 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - areaHor2.relativeTo.hei * 0.5 + areaHor2.y;
                                } else {
                                    var relativeTo5: Entity = areaHor2.relativeTo;
                                    value11 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + areaHor2.y;
                                }
                            }
                            flag3 = value11 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - areaHor2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag3 = false;
                        }
                        if (flag3) {
                            var value12: Float;
                            if (areaHor2.relativeTo == null) {
                                value12 = areaHor2.y;
                            } else {
                                if (areaHor2.relativeTo.affects[0].length > 0) {
                                    var relativeTo6: Entity = areaHor2.relativeTo;
                                    value12 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - areaHor2.relativeTo.hei * 0.5 + areaHor2.y;
                                } else {
                                    var relativeTo7: Entity = areaHor2.relativeTo;
                                    value12 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + areaHor2.y;
                                }
                            }
                            flag = value12 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + areaHor2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag = false;
                        }
                    } else {
                        var value14: Float;
                        if (areaHor2.relativeTo == null) {
                            value14 = areaHor2.x;
                        } else {
                            var relativeTo8: Entity = areaHor2.relativeTo;
                            value14 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                        }
                        var flag4: Bool;
                        if (value14 >= (o1.cx + o1.xr) * 24.0 - o1.radius - areaHor2.widPx * 0.5) {
                            var value15: Float;
                            if (areaHor2.relativeTo == null) {
                                value15 = areaHor2.x;
                            } else {
                                var relativeTo9: Entity = areaHor2.relativeTo;
                                value15 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                            }
                            flag4 = value15 < (o1.cx + o1.xr) * 24.0 + o1.radius + areaHor2.widPx * 0.5;
                        } else {
                            flag4 = false;
                        }
                        var flag5: Bool;
                        if (flag4) {
                            var value16: Float;
                            if (areaHor2.relativeTo == null) {
                                value16 = areaHor2.y;
                            } else {
                                if (areaHor2.relativeTo.affects[0].length > 0) {
                                    var relativeTo10: Entity = areaHor2.relativeTo;
                                    value16 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - areaHor2.relativeTo.hei * 0.5 + areaHor2.y;
                                } else {
                                    var relativeTo11: Entity = areaHor2.relativeTo;
                                    value16 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + areaHor2.y;
                                }
                            }
                            flag5 = value16 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - areaHor2.heiPx * 0.5;
                        } else {
                            flag5 = false;
                        }
                        if (flag5) {
                            var value17: Float;
                            if (areaHor2.relativeTo == null) {
                                value17 = areaHor2.y;
                            } else {
                                if (areaHor2.relativeTo.affects[0].length > 0) {
                                    var relativeTo12: Entity = areaHor2.relativeTo;
                                    value17 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - areaHor2.relativeTo.hei * 0.5 + areaHor2.y;
                                } else {
                                    var relativeTo13: Entity = areaHor2.relativeTo;
                                    value17 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + areaHor2.y;
                                }
                            }
                            flag = value17 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + areaHor2.heiPx * 0.5;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    if (areaHor2.isCircle) {
                        var value18: Float;
                        if (areaHor2.relativeTo == null) {
                            value18 = areaHor2.x;
                        } else {
                            var relativeTo14: Entity = areaHor2.relativeTo;
                            value18 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                        }
                        var value19: Float;
                        if (areaHor2.relativeTo == null) {
                            value19 = areaHor2.y;
                        } else {
                            if (areaHor2.relativeTo.affects[0].length > 0) {
                                var relativeTo15: Entity = areaHor2.relativeTo;
                                value19 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - areaHor2.relativeTo.hei * 0.5 + areaHor2.y;
                            } else {
                                var relativeTo16: Entity = areaHor2.relativeTo;
                                value19 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + areaHor2.y;
                            }
                        }
                        var value20: Float = (o1.cx + o1.xr) * 24.0;
                        var value21: Float = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5;
                        flag = (value18 - value20) * (value18 - value20) + (value19 - value21) * (value19 - value21) <= (areaHor2.widPx / 24.0 * 24.0 * 0.5 + o1.radius) * (areaHor2.widPx / 24.0 * 24.0 * 0.5 + o1.radius);
                    } else {
                        var value22: Float;
                        if (areaHor2.relativeTo == null) {
                            value22 = areaHor2.x;
                        } else {
                            var relativeTo17: Entity = areaHor2.relativeTo;
                            value22 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                        }
                        var flag6: Bool;
                        if ((o1.cx + o1.xr) * 24.0 >= value22 - areaHor2.widPx * 0.5 - o1.radius * 0.75) {
                            var value23: Float;
                            if (areaHor2.relativeTo == null) {
                                value23 = areaHor2.x;
                            } else {
                                var relativeTo18: Entity = areaHor2.relativeTo;
                                value23 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                            }
                            flag6 = (o1.cx + o1.xr) * 24.0 < value23 + areaHor2.widPx * 0.5 + o1.radius * 0.75;
                        } else {
                            flag6 = false;
                        }
                        var flag7: Bool;
                        if (flag6) {
                            var value24: Float;
                            if (areaHor2.relativeTo == null) {
                                value24 = areaHor2.y;
                            } else {
                                if (areaHor2.relativeTo.affects[0].length > 0) {
                                    var relativeTo19: Entity = areaHor2.relativeTo;
                                    value24 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - areaHor2.relativeTo.hei * 0.5 + areaHor2.y;
                                } else {
                                    var relativeTo20: Entity = areaHor2.relativeTo;
                                    value24 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + areaHor2.y;
                                }
                            }
                            flag7 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 >= value24 - areaHor2.heiPx * 0.5 - o1.radius * 0.75;
                        } else {
                            flag7 = false;
                        }
                        if (flag7) {
                            var value25: Float;
                            if (areaHor2.relativeTo == null) {
                                value25 = areaHor2.y;
                            } else {
                                if (areaHor2.relativeTo.affects[0].length > 0) {
                                    var relativeTo21: Entity = areaHor2.relativeTo;
                                    value25 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - areaHor2.relativeTo.hei * 0.5 + areaHor2.y;
                                } else {
                                    var relativeTo22: Entity = areaHor2.relativeTo;
                                    value25 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + areaHor2.y;
                                }
                            }
                            flag = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 < value25 + areaHor2.heiPx * 0.5 + o1.radius * 0.75;
                        } else {
                            flag = false;
                        }
                    }
                }
            }
            if (flag) {
                tool.atk.AttackUtils.createFromMobAndHit(this, inf1.power, null, o1);
            }
        }
        this.getOldSkill("cc3").prepare(null);
        return;
    };
        atk1.dynOnInterrupt = function(r: Float) {
        if (this.atkFx != null) {
            this.atkFx.kill();
            this.atkFx = null;
        }
    };
        var inf2: Rows.MobSkillRow = super.getOldSkillInfos("cc3");
        var atk2: OldSkill = super.createOldSkill("cc3", null);
        atk2.setTimers(inf2.charge, inf2.coolDown, null);
        atk2.hitFrame = inf2.hitFrame * 2;
        atk2.useSoundsFromMob(inf2);
        atk2.dynOnChargeStart = () -> {
        this.spr.get_anim().play("atkLoad", null, null).loop(null);
        atk2.playChargeSfx(null, null);
        if (this.aTarget != null) {
            this.lookAt(this.aTarget);
        }
        return;
    };
        atk2.dynOnCharging = (r) -> {};
        atk2.dynOnAttackAnim = () -> {
        this.spr.get_anim().play("atk", null, null);
        var fx2: Fx = this._level.fx;
        var value2: Float = this.cx + this.xr;
        var value3: Float = this.cy + this.yr;
        var dir: Int = this.dir;
        var castSpeed: Float = atk2.getCastSpeed();
        this.atkFx = fx2.playEnmAnimTop("lancerFxAtk", value2 * 24.0, value3 * 24.0, dir, cast 1, castSpeed, null);
        return;
    };
        atk2.dynOnExecute = (inf) -> {
        var pf: Platform;
        var o: tool.Team.TeamIterator;

        var flag: Float;
        var relativeTo2: Entity;
        var relativeTo3: Entity;
        var team2: Bool;
        var relativeTo4: Entity;
        var relativeTo5: Entity;
        var flag8: Bool;
        var relativeTo6: Entity;
        var relativeTo7: Entity;
        var relativeTo8: Entity;
        var relativeTo9: Entity;
        var relativeTo10: Entity;
        var relativeTo11: Entity;
        var relativeTo12: Entity;
        var relativeTo13: Entity;
        var relativeTo14: Entity;
        var relativeTo15: Entity;
        var relativeTo16: Entity;
        var relativeTo17: Entity;
        var relativeTo18: Entity;
        var flag6: Float;
        var relativeTo19: Entity;
        var relativeTo20: Entity;
        var flag7: Float;
        var relativeTo21: Entity;
        var relativeTo22: Entity;
        var levelMap: LevelMap;

        var areaHor4: tool.Area;
        var relativeTo25: Entity;
        var relativeTo26: Entity;
        var info2: { var e: Int; var s: Int; };
        var areaHor6: tool.Area;
        var relativeTo27: Entity;
        var relativeTo28: Entity;
        var fx2: Fx;

        var areaHor7: tool.Area;
        atk2.playReleaseSfx(null, null);
        var value34: Float = this.dir * this.bumpCCHor;
        var life: Int = this.life;
        if (life > 0 && !this.destroyed) {
            var n3: Int = (value34 > 0.0 ? 1 : -1);
            var value37: Float = 0.5 + (this.dx + this.bdx + (value34 < 0.0 ? -value34 : value34)) * 5.0;
            var value27: Float;
            if (this.get_pf() == null) {
                value27 = 0.0;
            } else {
                var value38: Float = this.cx + this.xr;
                var left3: Int;
                if (n3 == -1) {
                    left3 = this.get_pf().left;
                } else {
                    pf = this.get_pf();
                    left3 = pf.left + pf.wid - 1 + 1;
                }
                var value39: Float = value38 - left3;
                value27 = (value39 < 0.0 ? -value39 : value39);
            }
            if (value37 < value27) {
                this.bump(value34, 0.0, true);
            }
        }
        if (this._team == null) {
            o = null;
        } else {
            var team4: tool.Team = this._team;
            o = team4.opponentsIterator.reset(team4);
        }
        while (o.hasNext()) {
            var o1: Entity = o.next();
            var areaHor2: tool.Area = this.areaHor;
            var flag: Bool;
            if (o1.life <= 0 || o1.destroyed) {
                flag = false;
            } else {
                if (o1.useRectHitbox) {
                    if (areaHor2.isCircle) {
                        var value9: Float;
                        if (areaHor2.relativeTo == null) {
                            value9 = areaHor2.x;
                        } else {
                            var relativeTo2: Entity = areaHor2.relativeTo;
                            value9 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                        }
                        var flag2: Bool;
                        if (value9 >= (o1.cx + o1.xr) * 24.0 - o1.radius - areaHor2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            var value10: Float;
                            if (areaHor2.relativeTo == null) {
                                value10 = areaHor2.x;
                            } else {
                                var relativeTo3: Entity = areaHor2.relativeTo;
                                value10 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                            }
                            flag2 = value10 < (o1.cx + o1.xr) * 24.0 + o1.radius + areaHor2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag2 = false;
                        }
                        var flag3: Bool;
                        if (flag2) {
                            var value11: Float;
                            if (areaHor2.relativeTo == null) {
                                value11 = areaHor2.y;
                            } else {
                                if (areaHor2.relativeTo.affects[0].length > 0) {
                                    var relativeTo4: Entity = areaHor2.relativeTo;
                                    value11 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - areaHor2.relativeTo.hei * 0.5 + areaHor2.y;
                                } else {
                                    var relativeTo5: Entity = areaHor2.relativeTo;
                                    value11 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + areaHor2.y;
                                }
                            }
                            flag3 = value11 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - areaHor2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag3 = false;
                        }
                        if (flag3) {
                            var value12: Float;
                            if (areaHor2.relativeTo == null) {
                                value12 = areaHor2.y;
                            } else {
                                if (areaHor2.relativeTo.affects[0].length > 0) {
                                    var relativeTo6: Entity = areaHor2.relativeTo;
                                    value12 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - areaHor2.relativeTo.hei * 0.5 + areaHor2.y;
                                } else {
                                    var relativeTo7: Entity = areaHor2.relativeTo;
                                    value12 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + areaHor2.y;
                                }
                            }
                            flag = value12 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + areaHor2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag = false;
                        }
                    } else {
                        var value14: Float;
                        if (areaHor2.relativeTo == null) {
                            value14 = areaHor2.x;
                        } else {
                            var relativeTo8: Entity = areaHor2.relativeTo;
                            value14 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                        }
                        var flag4: Bool;
                        if (value14 >= (o1.cx + o1.xr) * 24.0 - o1.radius - areaHor2.widPx * 0.5) {
                            var value15: Float;
                            if (areaHor2.relativeTo == null) {
                                value15 = areaHor2.x;
                            } else {
                                var relativeTo9: Entity = areaHor2.relativeTo;
                                value15 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                            }
                            flag4 = value15 < (o1.cx + o1.xr) * 24.0 + o1.radius + areaHor2.widPx * 0.5;
                        } else {
                            flag4 = false;
                        }
                        var flag5: Bool;
                        if (flag4) {
                            var value16: Float;
                            if (areaHor2.relativeTo == null) {
                                value16 = areaHor2.y;
                            } else {
                                if (areaHor2.relativeTo.affects[0].length > 0) {
                                    var relativeTo10: Entity = areaHor2.relativeTo;
                                    value16 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - areaHor2.relativeTo.hei * 0.5 + areaHor2.y;
                                } else {
                                    var relativeTo11: Entity = areaHor2.relativeTo;
                                    value16 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + areaHor2.y;
                                }
                            }
                            flag5 = value16 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - areaHor2.heiPx * 0.5;
                        } else {
                            flag5 = false;
                        }
                        if (flag5) {
                            var value17: Float;
                            if (areaHor2.relativeTo == null) {
                                value17 = areaHor2.y;
                            } else {
                                if (areaHor2.relativeTo.affects[0].length > 0) {
                                    var relativeTo12: Entity = areaHor2.relativeTo;
                                    value17 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - areaHor2.relativeTo.hei * 0.5 + areaHor2.y;
                                } else {
                                    var relativeTo13: Entity = areaHor2.relativeTo;
                                    value17 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + areaHor2.y;
                                }
                            }
                            flag = value17 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + areaHor2.heiPx * 0.5;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    if (areaHor2.isCircle) {
                        var value18: Float;
                        if (areaHor2.relativeTo == null) {
                            value18 = areaHor2.x;
                        } else {
                            var relativeTo14: Entity = areaHor2.relativeTo;
                            value18 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                        }
                        var value19: Float;
                        if (areaHor2.relativeTo == null) {
                            value19 = areaHor2.y;
                        } else {
                            if (areaHor2.relativeTo.affects[0].length > 0) {
                                var relativeTo15: Entity = areaHor2.relativeTo;
                                value19 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - areaHor2.relativeTo.hei * 0.5 + areaHor2.y;
                            } else {
                                var relativeTo16: Entity = areaHor2.relativeTo;
                                value19 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + areaHor2.y;
                            }
                        }
                        var value20: Float = (o1.cx + o1.xr) * 24.0;
                        var value21: Float = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5;
                        flag = (value18 - value20) * (value18 - value20) + (value19 - value21) * (value19 - value21) <= (areaHor2.widPx / 24.0 * 24.0 * 0.5 + o1.radius) * (areaHor2.widPx / 24.0 * 24.0 * 0.5 + o1.radius);
                    } else {
                        var value22: Float;
                        if (areaHor2.relativeTo == null) {
                            value22 = areaHor2.x;
                        } else {
                            var relativeTo17: Entity = areaHor2.relativeTo;
                            value22 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                        }
                        var flag6: Bool;
                        if ((o1.cx + o1.xr) * 24.0 >= value22 - areaHor2.widPx * 0.5 - o1.radius * 0.75) {
                            var value23: Float;
                            if (areaHor2.relativeTo == null) {
                                value23 = areaHor2.x;
                            } else {
                                var relativeTo18: Entity = areaHor2.relativeTo;
                                value23 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                            }
                            flag6 = (o1.cx + o1.xr) * 24.0 < value23 + areaHor2.widPx * 0.5 + o1.radius * 0.75;
                        } else {
                            flag6 = false;
                        }
                        var flag7: Bool;
                        if (flag6) {
                            var value24: Float;
                            if (areaHor2.relativeTo == null) {
                                value24 = areaHor2.y;
                            } else {
                                if (areaHor2.relativeTo.affects[0].length > 0) {
                                    var relativeTo19: Entity = areaHor2.relativeTo;
                                    value24 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - areaHor2.relativeTo.hei * 0.5 + areaHor2.y;
                                } else {
                                    var relativeTo20: Entity = areaHor2.relativeTo;
                                    value24 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + areaHor2.y;
                                }
                            }
                            flag7 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 >= value24 - areaHor2.heiPx * 0.5 - o1.radius * 0.75;
                        } else {
                            flag7 = false;
                        }
                        if (flag7) {
                            var value25: Float;
                            if (areaHor2.relativeTo == null) {
                                value25 = areaHor2.y;
                            } else {
                                if (areaHor2.relativeTo.affects[0].length > 0) {
                                    var relativeTo21: Entity = areaHor2.relativeTo;
                                    value25 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - areaHor2.relativeTo.hei * 0.5 + areaHor2.y;
                                } else {
                                    var relativeTo22: Entity = areaHor2.relativeTo;
                                    value25 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + areaHor2.y;
                                }
                            }
                            flag = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 < value25 + areaHor2.heiPx * 0.5 + o1.radius * 0.75;
                        } else {
                            flag = false;
                        }
                    }
                }
            }
            if (flag) {
                tool.atk.AttackUtils.createFromMobAndHit(this, inf2.power, null, o1);
            }
        }
        var list2: Array<{ var e: Int; var s: Int; }> = ([] : Array<{ var e: Int; var s: Int; }>);
        var info: { var e: Int; var s: Int; } = null;
        var areaHor5: tool.Area = this.areaHor;
        var value40: Float;
        if (areaHor5.relativeTo == null) {
            value40 = areaHor5.x;
        } else {
            var relativeTo23: Entity = areaHor5.relativeTo;
            value40 = (relativeTo23.cx + relativeTo23.xr) * 24.0 + areaHor5.x * areaHor5.relativeTo.dir;
        }
        var rpStart = Std.int(value40 - areaHor5.widPx * 0.5);
                    var areaHor3: tool.Area = this.areaHor;
        var value41: Float;
        if (areaHor3.relativeTo == null) {
            value41 = areaHor3.x;
        } else {
            var relativeTo24: Entity = areaHor3.relativeTo;
            value41 = (relativeTo24.cx + relativeTo24.xr) * 24.0 + areaHor3.x * areaHor3.relativeTo.dir;
        }
        var n7: Int = Std.int(value41 + areaHor3.widPx * 0.5);
        for (i in rpStart...n7) {
            if (this._level == null) {
                levelMap = null;
            } else {
                levelMap = this._level.map;
            }
            var e2 = Std.int(i / 24);
            areaHor4 = this.areaHor;
            var value42: Float;
            if (areaHor4.relativeTo == null) {
                value42 = areaHor4.y;
            } else {
                if (areaHor4.relativeTo.affects[0].length > 0) {
                    relativeTo25 = areaHor4.relativeTo;
                    value42 = (relativeTo25.cy + relativeTo25.yr) * 24.0 - areaHor4.relativeTo.hei * 0.5 + areaHor4.y;
                } else {
                    relativeTo26 = areaHor4.relativeTo;
                    value42 = (relativeTo26.cy + relativeTo26.yr) * 24.0 - relativeTo26.hei * 0.5 + areaHor4.y;
                }
            }
            var n8: Int = Std.int(value42 / 24.0);
            if (levelMap.hasCollEq(e2, n8, 225, 1)) {
                if (info == null) {
                    info2 = { s: i, e: 0 };
                    info = info2;
                    list2.push(info2);
                } else {
                    info.e = i;
                }
            } else {
                info = null;
            }
        }
        for (item2 in list2) {
            areaHor6 = this.areaHor;
            var value43: Float;
            if (areaHor6.relativeTo == null) {
                value43 = areaHor6.y;
            } else {
                if (areaHor6.relativeTo.affects[0].length > 0) {
                    relativeTo27 = areaHor6.relativeTo;
                    value43 = (relativeTo27.cy + relativeTo27.yr) * 24.0 - areaHor6.relativeTo.hei * 0.5 + areaHor6.y;
                } else {
                    relativeTo28 = areaHor6.relativeTo;
                    value43 = (relativeTo28.cy + relativeTo28.yr) * 24.0 - relativeTo28.hei * 0.5 + areaHor6.y;
                }
            }
            var this4: en.mob.Lancer = this;
            var level3: pr.Level = this4._level;
            fx2 = this4._level.fx;
            var level2 = item2.s - 4;
            var value32 = item2.e + 4;
            var this5: en.mob.Lancer = this;
            areaHor7 = this5.areaHor;
            fx2.lancerGoThroughWall(level2, value32, value43, this5.areaHor.heiPx * 0.25, this.dir);
        }
        return;
    };
        atk2.dynOnInterrupt = function(r: Float) {
        if (this.atkFx != null) {
            this.atkFx.kill();
            this.atkFx = null;
        }
    };
        if (this.areaVertUp == null) {
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            this.areaVertUp = new tool.Area(18.0, cast(this._infos.props.range, Float) * 24.0);
            this.areaVertUp.setRelativePos(this, 15.0, -this.areaVertUp.heiPx * 0.5);
        }
        var inf3: Rows.MobSkillRow = super.getOldSkillInfos("ccTop");
        var atk3: OldSkill = super.createOldSkill("ccTop", null);
        var announced1=false;
        atk3.setTimers(inf3.charge, inf3.coolDown, null);
        atk3.hitFrame = inf3.hitFrame * 2;
        atk3.useSoundsFromMob(inf3);
        atk3.dynOnChargeStart = () -> {
        this.spr.get_anim().play("atkUpLoad", null, null).loop(null);
        atk3.playChargeSfx(null, null);
        announced1 = false;
        return;
    };
        atk3.dynOnCharging = (atk) -> {
        var framesToSec2: Float;
        var value44: Array<Dynamic>;
        var value45: Float;
        var value46: Float;
        var relativeTo3: Entity;
        var relativeTo4: Entity;
        var announced3: Bool = announced1;
        if (!announced3) {
            var chargeF2: Float = atk3.chargeF;
            if (chargeF2 > 0.0) {
                framesToSec2 = atk3.framesToSec(atk3.chargeF);
            } else {
                framesToSec2 = 0.0;
            }
            if (framesToSec2 <= 0.32) {
                announced1 = true;
                this._level.fx.attackAnnounce(this);
            }
        }
        var areaVertUp2: tool.Area = this.areaVertUp;
        if (areaVertUp2.relativeTo == null) {
            value45 = areaVertUp2.x;
        } else {
            var relativeTo2: Entity = areaVertUp2.relativeTo;
            value45 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
        }
        var areaVertUp3: tool.Area = this.areaVertUp;
        if (areaVertUp3.relativeTo == null) {
            value46 = areaVertUp3.y;
        } else {
            if (areaVertUp3.relativeTo.affects[0].length > 0) {
                relativeTo3 = areaVertUp3.relativeTo;
                value46 = (relativeTo3.cy + relativeTo3.yr) * 24.0 - areaVertUp3.relativeTo.hei * 0.5 + areaVertUp3.y;
            } else {
                relativeTo4 = areaVertUp3.relativeTo;
                value46 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - relativeTo4.hei * 0.5 + areaVertUp3.y;
            }
        }
        this._level.fx.warningLancer(this, value45, value46 - this.areaVertUp.heiPx * 0.5, false, atk, 11408113);
        return;
    };
        atk3.dynOnAttackAnim = () -> {
        var fx2: Fx = this._level.fx;
        var value13: Float = this.cx + this.xr;
        var value44: Float = this.cy + this.yr;
        var dir: Int = this.dir;
        var castSpeed: Float = atk3.getCastSpeed();
        this.atkFx = fx2.playEnmAnim("lancerFxAtkUp", value13 * 24.0, value44 * 24.0, dir, cast 1, castSpeed, null);
        this.spr.get_anim().play("atkUp", null, null);
        return;
    };
        atk3.dynOnChargeComplete = function(): Void { atk3.playReleaseSfx(null, null); };
        atk3.dynOnExecute = (inf) -> {
        var o: tool.Team.TeamIterator;

        var value47: Float;
        var relativeTo2: Entity;
        var value48: Float;
        var relativeTo3: Entity;
        var flag9: Bool;
        var value49: Float;
        var relativeTo4: Entity;
        var relativeTo5: Entity;
        var flag10: Bool;
        var value50: Float;
        var relativeTo6: Entity;
        var relativeTo7: Entity;
        var flag3: Bool;
        var value51: Float;
        var relativeTo8: Entity;
        var value52: Float;
        var relativeTo9: Entity;
        var flag11: Bool;
        var value53: Float;
        var relativeTo10: Entity;
        var relativeTo11: Entity;
        var flag12: Bool;
        var value54: Float;
        var relativeTo12: Entity;
        var relativeTo13: Entity;
        var value55: Float;
        var relativeTo14: Entity;
        var flag5: Float;
        var relativeTo15: Entity;
        var relativeTo16: Entity;

        var value56: Float;
        var relativeTo17: Entity;
        var value57: Float;
        var relativeTo18: Entity;
        var flag13: Bool;
        var value58: Float;
        var relativeTo19: Entity;
        var relativeTo20: Entity;
        var flag14: Bool;
        var value59: Float;
        var relativeTo21: Entity;
        var relativeTo22: Entity;
        this.lockAiS(inf3.lockAiAfter);
        if (this._team == null) {
            o = null;
        } else {
            var team2: tool.Team = this._team;
            o = team2.opponentsIterator.reset(team2);
        }
        while (o.hasNext()) {
            var o1: Entity = o.next();
            var areaVertUp2: tool.Area = this.areaVertUp;
            var flag: Bool;
            if (o1.life <= 0 || o1.destroyed) {
                flag = false;
            } else {
                if (o1.useRectHitbox) {
                    if (areaVertUp2.isCircle) {
                        var value9: Float;
                        if (areaVertUp2.relativeTo == null) {
                            value9 = areaVertUp2.x;
                        } else {
                            var relativeTo2: Entity = areaVertUp2.relativeTo;
                            value9 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                        }
                        var flag2: Bool;
                        if (value9 >= (o1.cx + o1.xr) * 24.0 - o1.radius - areaVertUp2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            var value10: Float;
                            if (areaVertUp2.relativeTo == null) {
                                value10 = areaVertUp2.x;
                            } else {
                                var relativeTo3: Entity = areaVertUp2.relativeTo;
                                value10 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                            }
                            flag2 = value10 < (o1.cx + o1.xr) * 24.0 + o1.radius + areaVertUp2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag2 = false;
                        }
                        var flag3: Bool;
                        if (flag2) {
                            var value11: Float;
                            if (areaVertUp2.relativeTo == null) {
                                value11 = areaVertUp2.y;
                            } else {
                                if (areaVertUp2.relativeTo.affects[0].length > 0) {
                                    var relativeTo4: Entity = areaVertUp2.relativeTo;
                                    value11 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - areaVertUp2.relativeTo.hei * 0.5 + areaVertUp2.y;
                                } else {
                                    var relativeTo5: Entity = areaVertUp2.relativeTo;
                                    value11 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + areaVertUp2.y;
                                }
                            }
                            flag3 = value11 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - areaVertUp2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag3 = false;
                        }
                        if (flag3) {
                            var value12: Float;
                            if (areaVertUp2.relativeTo == null) {
                                value12 = areaVertUp2.y;
                            } else {
                                if (areaVertUp2.relativeTo.affects[0].length > 0) {
                                    var relativeTo6: Entity = areaVertUp2.relativeTo;
                                    value12 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - areaVertUp2.relativeTo.hei * 0.5 + areaVertUp2.y;
                                } else {
                                    var relativeTo7: Entity = areaVertUp2.relativeTo;
                                    value12 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + areaVertUp2.y;
                                }
                            }
                            flag = value12 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + areaVertUp2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag = false;
                        }
                    } else {
                        var value14: Float;
                        if (areaVertUp2.relativeTo == null) {
                            value14 = areaVertUp2.x;
                        } else {
                            var relativeTo8: Entity = areaVertUp2.relativeTo;
                            value14 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                        }
                        var flag4: Bool;
                        if (value14 >= (o1.cx + o1.xr) * 24.0 - o1.radius - areaVertUp2.widPx * 0.5) {
                            var value15: Float;
                            if (areaVertUp2.relativeTo == null) {
                                value15 = areaVertUp2.x;
                            } else {
                                var relativeTo9: Entity = areaVertUp2.relativeTo;
                                value15 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                            }
                            flag4 = value15 < (o1.cx + o1.xr) * 24.0 + o1.radius + areaVertUp2.widPx * 0.5;
                        } else {
                            flag4 = false;
                        }
                        var flag5: Bool;
                        if (flag4) {
                            var value16: Float;
                            if (areaVertUp2.relativeTo == null) {
                                value16 = areaVertUp2.y;
                            } else {
                                if (areaVertUp2.relativeTo.affects[0].length > 0) {
                                    var relativeTo10: Entity = areaVertUp2.relativeTo;
                                    value16 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - areaVertUp2.relativeTo.hei * 0.5 + areaVertUp2.y;
                                } else {
                                    var relativeTo11: Entity = areaVertUp2.relativeTo;
                                    value16 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + areaVertUp2.y;
                                }
                            }
                            flag5 = value16 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - areaVertUp2.heiPx * 0.5;
                        } else {
                            flag5 = false;
                        }
                        if (flag5) {
                            var value17: Float;
                            if (areaVertUp2.relativeTo == null) {
                                value17 = areaVertUp2.y;
                            } else {
                                if (areaVertUp2.relativeTo.affects[0].length > 0) {
                                    var relativeTo12: Entity = areaVertUp2.relativeTo;
                                    value17 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - areaVertUp2.relativeTo.hei * 0.5 + areaVertUp2.y;
                                } else {
                                    var relativeTo13: Entity = areaVertUp2.relativeTo;
                                    value17 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + areaVertUp2.y;
                                }
                            }
                            flag = value17 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + areaVertUp2.heiPx * 0.5;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    if (areaVertUp2.isCircle) {
                        var value18: Float;
                        if (areaVertUp2.relativeTo == null) {
                            value18 = areaVertUp2.x;
                        } else {
                            var relativeTo14: Entity = areaVertUp2.relativeTo;
                            value18 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                        }
                        var value19: Float;
                        if (areaVertUp2.relativeTo == null) {
                            value19 = areaVertUp2.y;
                        } else {
                            if (areaVertUp2.relativeTo.affects[0].length > 0) {
                                var relativeTo15: Entity = areaVertUp2.relativeTo;
                                value19 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - areaVertUp2.relativeTo.hei * 0.5 + areaVertUp2.y;
                            } else {
                                var relativeTo16: Entity = areaVertUp2.relativeTo;
                                value19 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + areaVertUp2.y;
                            }
                        }
                        var value20: Float = (o1.cx + o1.xr) * 24.0;
                        var value21: Float = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5;
                        flag = (value18 - value20) * (value18 - value20) + (value19 - value21) * (value19 - value21) <= (areaVertUp2.widPx / 24.0 * 24.0 * 0.5 + o1.radius) * (areaVertUp2.widPx / 24.0 * 24.0 * 0.5 + o1.radius);
                    } else {
                        var value22: Float;
                        if (areaVertUp2.relativeTo == null) {
                            value22 = areaVertUp2.x;
                        } else {
                            var relativeTo17: Entity = areaVertUp2.relativeTo;
                            value22 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                        }
                        var flag6: Bool;
                        if ((o1.cx + o1.xr) * 24.0 >= value22 - areaVertUp2.widPx * 0.5 - o1.radius * 0.75) {
                            var value23: Float;
                            if (areaVertUp2.relativeTo == null) {
                                value23 = areaVertUp2.x;
                            } else {
                                var relativeTo18: Entity = areaVertUp2.relativeTo;
                                value23 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                            }
                            flag6 = (o1.cx + o1.xr) * 24.0 < value23 + areaVertUp2.widPx * 0.5 + o1.radius * 0.75;
                        } else {
                            flag6 = false;
                        }
                        var flag7: Bool;
                        if (flag6) {
                            var value24: Float;
                            if (areaVertUp2.relativeTo == null) {
                                value24 = areaVertUp2.y;
                            } else {
                                if (areaVertUp2.relativeTo.affects[0].length > 0) {
                                    var relativeTo19: Entity = areaVertUp2.relativeTo;
                                    value24 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - areaVertUp2.relativeTo.hei * 0.5 + areaVertUp2.y;
                                } else {
                                    var relativeTo20: Entity = areaVertUp2.relativeTo;
                                    value24 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + areaVertUp2.y;
                                }
                            }
                            flag7 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 >= value24 - areaVertUp2.heiPx * 0.5 - o1.radius * 0.75;
                        } else {
                            flag7 = false;
                        }
                        if (flag7) {
                            var value25: Float;
                            if (areaVertUp2.relativeTo == null) {
                                value25 = areaVertUp2.y;
                            } else {
                                if (areaVertUp2.relativeTo.affects[0].length > 0) {
                                    var relativeTo21: Entity = areaVertUp2.relativeTo;
                                    value25 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - areaVertUp2.relativeTo.hei * 0.5 + areaVertUp2.y;
                                } else {
                                    var relativeTo22: Entity = areaVertUp2.relativeTo;
                                    value25 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + areaVertUp2.y;
                                }
                            }
                            flag = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 < value25 + areaVertUp2.heiPx * 0.5 + o1.radius * 0.75;
                        } else {
                            flag = false;
                        }
                    }
                }
            }
            if (flag) {
                var ad: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf3.power, null);
                ad.addTag(7);
                tool.atk.AttackUtils.hit(ad, o1);
            }
        }
        return;
    };
        atk3.dynOnInterrupt = function(r: Float) {
        if (this.atkFx != null) {
            this.atkFx.kill();
            this.atkFx = null;
        }
    };
        if (this.areaVertBot == null) {
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            this.areaVertBot = new tool.Area(18.0, cast(this._infos.props.range, Float) * 24.0);
            this.areaVertBot.setRelativePos(this, 15.0, this.areaVertUp.heiPx * 0.5);
        }
        var inf4: Rows.MobSkillRow = super.getOldSkillInfos("ccBot");
        var atk4: OldSkill = super.createOldSkill("ccBot", null);
        var announced2=false;
        atk4.setTimers(inf4.charge, inf4.coolDown, null);
        atk4.hitFrame = inf4.hitFrame * 2;
        atk4.useSoundsFromMob(inf4);
        atk4.dynOnChargeStart = () -> {
        this.spr.get_anim().play("atkBotLoad", null, null).loop(null);
        atk4.playChargeSfx(null, null);
        announced2 = false;
        return;
    };
        atk4.dynOnCharging = (atk) -> {
        var framesToSec2: Float;
        var value44: Array<Dynamic>;
        var value45: Float;
        var value46: Float;
        var relativeTo3: Entity;
        var relativeTo4: Entity;
        var announced3: Bool = announced2;
        if (!announced3) {
            var chargeF2: Float = atk4.chargeF;
            if (chargeF2 > 0.0) {
                framesToSec2 = atk4.framesToSec(atk4.chargeF);
            } else {
                framesToSec2 = 0.0;
            }
            if (framesToSec2 <= 0.32) {
                announced2 = true;
                this._level.fx.attackAnnounce(this);
            }
        }
        var areaVertBot2: tool.Area = this.areaVertBot;
        if (areaVertBot2.relativeTo == null) {
            value45 = areaVertBot2.x;
        } else {
            var relativeTo2: Entity = areaVertBot2.relativeTo;
            value45 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + areaVertBot2.x * areaVertBot2.relativeTo.dir;
        }
        var areaVertBot3: tool.Area = this.areaVertBot;
        if (areaVertBot3.relativeTo == null) {
            value46 = areaVertBot3.y;
        } else {
            if (areaVertBot3.relativeTo.affects[0].length > 0) {
                relativeTo3 = areaVertBot3.relativeTo;
                value46 = (relativeTo3.cy + relativeTo3.yr) * 24.0 - areaVertBot3.relativeTo.hei * 0.5 + areaVertBot3.y;
            } else {
                relativeTo4 = areaVertBot3.relativeTo;
                value46 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - relativeTo4.hei * 0.5 + areaVertBot3.y;
            }
        }
        this._level.fx.warningLancer(this, value45, value46 + this.areaVertBot.heiPx * 0.5, false, atk, 11408113);
        return;
    };
        atk4.dynOnAttackAnim = () -> {
        var fx2: Fx = this._level.fx;
        var value13: Float = this.cx + this.xr;
        var value44: Float = this.cy + this.yr;
        var dir: Int = this.dir;
        var castSpeed: Float = atk4.getCastSpeed();
        this.atkFx = fx2.playEnmAnim("lancerFxAtkBot", value13 * 24.0, value44 * 24.0, dir, cast 1, castSpeed, null);
        this.spr.get_anim().play("atkBot", null, null);
        return;
    };
        atk4.dynOnChargeComplete = function(): Void { atk4.playReleaseSfx(null, null); };
        atk4.dynOnExecute = (inf) -> {
        var o: tool.Team.TeamIterator;

        var value47: Float;
        var relativeTo2: Entity;
        var value48: Float;
        var relativeTo3: Entity;
        var flag9: Bool;
        var value49: Float;
        var relativeTo4: Entity;
        var relativeTo5: Entity;
        var flag10: Bool;
        var value50: Float;
        var relativeTo6: Entity;
        var relativeTo7: Entity;
        var flag3: Bool;
        var value51: Float;
        var relativeTo8: Entity;
        var value52: Float;
        var relativeTo9: Entity;
        var flag11: Bool;
        var value53: Float;
        var relativeTo10: Entity;
        var relativeTo11: Entity;
        var flag12: Bool;
        var value54: Float;
        var relativeTo12: Entity;
        var relativeTo13: Entity;
        var value55: Float;
        var relativeTo14: Entity;
        var flag5: Float;
        var relativeTo15: Entity;
        var relativeTo16: Entity;

        var value56: Float;
        var relativeTo17: Entity;
        var value57: Float;
        var relativeTo18: Entity;
        var flag13: Bool;
        var value58: Float;
        var relativeTo19: Entity;
        var relativeTo20: Entity;
        var flag14: Bool;
        var value59: Float;
        var relativeTo21: Entity;
        var relativeTo22: Entity;
        this.lockAiS(inf4.lockAiAfter);
        if (this._team == null) {
            o = null;
        } else {
            var team2: tool.Team = this._team;
            o = team2.opponentsIterator.reset(team2);
        }
        while (o.hasNext()) {
            var o1: Entity = o.next();
            var areaVertBot2: tool.Area = this.areaVertBot;
            var flag: Bool;
            if (o1.life <= 0 || o1.destroyed) {
                flag = false;
            } else {
                if (o1.useRectHitbox) {
                    if (areaVertBot2.isCircle) {
                        var value9: Float;
                        if (areaVertBot2.relativeTo == null) {
                            value9 = areaVertBot2.x;
                        } else {
                            var relativeTo2: Entity = areaVertBot2.relativeTo;
                            value9 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + areaVertBot2.x * areaVertBot2.relativeTo.dir;
                        }
                        var flag2: Bool;
                        if (value9 >= (o1.cx + o1.xr) * 24.0 - o1.radius - areaVertBot2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            var value10: Float;
                            if (areaVertBot2.relativeTo == null) {
                                value10 = areaVertBot2.x;
                            } else {
                                var relativeTo3: Entity = areaVertBot2.relativeTo;
                                value10 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + areaVertBot2.x * areaVertBot2.relativeTo.dir;
                            }
                            flag2 = value10 < (o1.cx + o1.xr) * 24.0 + o1.radius + areaVertBot2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag2 = false;
                        }
                        var flag3: Bool;
                        if (flag2) {
                            var value11: Float;
                            if (areaVertBot2.relativeTo == null) {
                                value11 = areaVertBot2.y;
                            } else {
                                if (areaVertBot2.relativeTo.affects[0].length > 0) {
                                    var relativeTo4: Entity = areaVertBot2.relativeTo;
                                    value11 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - areaVertBot2.relativeTo.hei * 0.5 + areaVertBot2.y;
                                } else {
                                    var relativeTo5: Entity = areaVertBot2.relativeTo;
                                    value11 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + areaVertBot2.y;
                                }
                            }
                            flag3 = value11 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - areaVertBot2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag3 = false;
                        }
                        if (flag3) {
                            var value12: Float;
                            if (areaVertBot2.relativeTo == null) {
                                value12 = areaVertBot2.y;
                            } else {
                                if (areaVertBot2.relativeTo.affects[0].length > 0) {
                                    var relativeTo6: Entity = areaVertBot2.relativeTo;
                                    value12 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - areaVertBot2.relativeTo.hei * 0.5 + areaVertBot2.y;
                                } else {
                                    var relativeTo7: Entity = areaVertBot2.relativeTo;
                                    value12 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + areaVertBot2.y;
                                }
                            }
                            flag = value12 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + areaVertBot2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag = false;
                        }
                    } else {
                        var value14: Float;
                        if (areaVertBot2.relativeTo == null) {
                            value14 = areaVertBot2.x;
                        } else {
                            var relativeTo8: Entity = areaVertBot2.relativeTo;
                            value14 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + areaVertBot2.x * areaVertBot2.relativeTo.dir;
                        }
                        var flag4: Bool;
                        if (value14 >= (o1.cx + o1.xr) * 24.0 - o1.radius - areaVertBot2.widPx * 0.5) {
                            var value15: Float;
                            if (areaVertBot2.relativeTo == null) {
                                value15 = areaVertBot2.x;
                            } else {
                                var relativeTo9: Entity = areaVertBot2.relativeTo;
                                value15 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + areaVertBot2.x * areaVertBot2.relativeTo.dir;
                            }
                            flag4 = value15 < (o1.cx + o1.xr) * 24.0 + o1.radius + areaVertBot2.widPx * 0.5;
                        } else {
                            flag4 = false;
                        }
                        var flag5: Bool;
                        if (flag4) {
                            var value16: Float;
                            if (areaVertBot2.relativeTo == null) {
                                value16 = areaVertBot2.y;
                            } else {
                                if (areaVertBot2.relativeTo.affects[0].length > 0) {
                                    var relativeTo10: Entity = areaVertBot2.relativeTo;
                                    value16 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - areaVertBot2.relativeTo.hei * 0.5 + areaVertBot2.y;
                                } else {
                                    var relativeTo11: Entity = areaVertBot2.relativeTo;
                                    value16 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + areaVertBot2.y;
                                }
                            }
                            flag5 = value16 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - areaVertBot2.heiPx * 0.5;
                        } else {
                            flag5 = false;
                        }
                        if (flag5) {
                            var value17: Float;
                            if (areaVertBot2.relativeTo == null) {
                                value17 = areaVertBot2.y;
                            } else {
                                if (areaVertBot2.relativeTo.affects[0].length > 0) {
                                    var relativeTo12: Entity = areaVertBot2.relativeTo;
                                    value17 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - areaVertBot2.relativeTo.hei * 0.5 + areaVertBot2.y;
                                } else {
                                    var relativeTo13: Entity = areaVertBot2.relativeTo;
                                    value17 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + areaVertBot2.y;
                                }
                            }
                            flag = value17 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + areaVertBot2.heiPx * 0.5;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    if (areaVertBot2.isCircle) {
                        var value18: Float;
                        if (areaVertBot2.relativeTo == null) {
                            value18 = areaVertBot2.x;
                        } else {
                            var relativeTo14: Entity = areaVertBot2.relativeTo;
                            value18 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + areaVertBot2.x * areaVertBot2.relativeTo.dir;
                        }
                        var value19: Float;
                        if (areaVertBot2.relativeTo == null) {
                            value19 = areaVertBot2.y;
                        } else {
                            if (areaVertBot2.relativeTo.affects[0].length > 0) {
                                var relativeTo15: Entity = areaVertBot2.relativeTo;
                                value19 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - areaVertBot2.relativeTo.hei * 0.5 + areaVertBot2.y;
                            } else {
                                var relativeTo16: Entity = areaVertBot2.relativeTo;
                                value19 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + areaVertBot2.y;
                            }
                        }
                        var value20: Float = (o1.cx + o1.xr) * 24.0;
                        var value21: Float = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5;
                        flag = (value18 - value20) * (value18 - value20) + (value19 - value21) * (value19 - value21) <= (areaVertBot2.widPx / 24.0 * 24.0 * 0.5 + o1.radius) * (areaVertBot2.widPx / 24.0 * 24.0 * 0.5 + o1.radius);
                    } else {
                        var value22: Float;
                        if (areaVertBot2.relativeTo == null) {
                            value22 = areaVertBot2.x;
                        } else {
                            var relativeTo17: Entity = areaVertBot2.relativeTo;
                            value22 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + areaVertBot2.x * areaVertBot2.relativeTo.dir;
                        }
                        var flag6: Bool;
                        if ((o1.cx + o1.xr) * 24.0 >= value22 - areaVertBot2.widPx * 0.5 - o1.radius * 0.75) {
                            var value23: Float;
                            if (areaVertBot2.relativeTo == null) {
                                value23 = areaVertBot2.x;
                            } else {
                                var relativeTo18: Entity = areaVertBot2.relativeTo;
                                value23 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + areaVertBot2.x * areaVertBot2.relativeTo.dir;
                            }
                            flag6 = (o1.cx + o1.xr) * 24.0 < value23 + areaVertBot2.widPx * 0.5 + o1.radius * 0.75;
                        } else {
                            flag6 = false;
                        }
                        var flag7: Bool;
                        if (flag6) {
                            var value24: Float;
                            if (areaVertBot2.relativeTo == null) {
                                value24 = areaVertBot2.y;
                            } else {
                                if (areaVertBot2.relativeTo.affects[0].length > 0) {
                                    var relativeTo19: Entity = areaVertBot2.relativeTo;
                                    value24 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - areaVertBot2.relativeTo.hei * 0.5 + areaVertBot2.y;
                                } else {
                                    var relativeTo20: Entity = areaVertBot2.relativeTo;
                                    value24 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + areaVertBot2.y;
                                }
                            }
                            flag7 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 >= value24 - areaVertBot2.heiPx * 0.5 - o1.radius * 0.75;
                        } else {
                            flag7 = false;
                        }
                        if (flag7) {
                            var value25: Float;
                            if (areaVertBot2.relativeTo == null) {
                                value25 = areaVertBot2.y;
                            } else {
                                if (areaVertBot2.relativeTo.affects[0].length > 0) {
                                    var relativeTo21: Entity = areaVertBot2.relativeTo;
                                    value25 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - areaVertBot2.relativeTo.hei * 0.5 + areaVertBot2.y;
                                } else {
                                    var relativeTo22: Entity = areaVertBot2.relativeTo;
                                    value25 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + areaVertBot2.y;
                                }
                            }
                            flag = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 < value25 + areaVertBot2.heiPx * 0.5 + o1.radius * 0.75;
                        } else {
                            flag = false;
                        }
                    }
                }
            }
            if (flag) {
                var ad: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf4.power, null);
                ad.addTag(7);
                tool.atk.AttackUtils.hit(ad, o1);
            }
        }
        return;
    };
        atk4.dynOnInterrupt = function(r: Float) {
        if (this.atkFx != null) {
            this.atkFx.kill();
            this.atkFx = null;
        }
    };
    }

    public override function onAffectChange(x: Int, isActive: Bool): Void {
        super.onAffectChange(x, isActive);
        if (x == 23 && isActive && this.atkFx != null) {
            this.atkFx.kill();
            this.atkFx = null;
        }
    }

    public override function behaviourAi(): Void {
        super.behaviourAi();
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
                if (o1.affects[76].length > 0) {
                    continue;
                }
                var oldSkill: OldSkill;
                oldSkill = super.getOldSkill("cc1");
                var isReady2: Bool;
                isReady2 = oldSkill.isReady();
                var flag: Bool;
                if (isReady2) {
                    var areaHor: tool.Area;
                    areaHor = this.areaHor;
                    if (o1.life > 0 && !o1.destroyed) {
                        if (o1.useRectHitbox) {
                            if (areaHor.isCircle) {
                                var value: Float;
                                if (areaHor.relativeTo == null) {
                                    value = areaHor.x;
                                } else {
                                    var relativeTo3: Entity;
                                    relativeTo3 = areaHor.relativeTo;
                                    var cx2: Int;
                                    cx2 = relativeTo3.cx;
                                    var cx3: Float;
                                    cx3 = relativeTo3.cx;
                                    var xr2: Float;
                                    xr2 = relativeTo3.xr;
                                    var value2: Float;
                                    value2 = (cx3 + relativeTo3.xr) * 24.0;
                                    var relativeTo2: Entity;
                                    relativeTo2 = areaHor.relativeTo;
                                    value = value2 + areaHor.x * areaHor.relativeTo.dir;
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
                                widPx2 = areaHor.widPx;
                                var flag2: Bool;
                                if (value >= value4 - areaHor.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var value5: Float;
                                    if (areaHor.relativeTo == null) {
                                        value5 = areaHor.x;
                                    } else {
                                        var relativeTo4: Entity;
                                        relativeTo4 = areaHor.relativeTo;
                                        var cx4: Int;
                                        cx4 = relativeTo4.cx;
                                        var cx5: Float;
                                        cx5 = relativeTo4.cx;
                                        var xr3: Float;
                                        xr3 = relativeTo4.xr;
                                        var value6: Float;
                                        value6 = (cx5 + relativeTo4.xr) * 24.0;
                                        var relativeTo5: Entity;
                                        relativeTo5 = areaHor.relativeTo;
                                        value5 = value6 + areaHor.x * areaHor.relativeTo.dir;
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
                                    widPx3 = areaHor.widPx;
                                    flag2 = value5 < value8 + areaHor.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag2 = false;
                                }
                                var flag3: Bool;
                                if (flag2) {
                                    var value9: Float;
                                    if (areaHor.relativeTo == null) {
                                        value9 = areaHor.y;
                                    } else {
                                        var relativeTo6: Entity;
                                        relativeTo6 = areaHor.relativeTo;
                                        if (areaHor.relativeTo.affects[0].length > 0) {
                                            var relativeTo7: Entity;
                                            relativeTo7 = areaHor.relativeTo;
                                            var cy2: Int;
                                            cy2 = relativeTo7.cy;
                                            var cy3: Float;
                                            cy3 = relativeTo7.cy;
                                            var yr2: Float;
                                            yr2 = relativeTo7.yr;
                                            var value10: Float;
                                            value10 = (cy3 + relativeTo7.yr) * 24.0;
                                            var relativeTo8: Entity;
                                            relativeTo8 = areaHor.relativeTo;
                                            value9 = value10 - areaHor.relativeTo.hei * 0.5 + areaHor.y;
                                        } else {
                                            var relativeTo9: Entity;
                                            relativeTo9 = areaHor.relativeTo;
                                            var cy4: Int;
                                            cy4 = relativeTo9.cy;
                                            var cy5: Float;
                                            cy5 = relativeTo9.cy;
                                            var yr3: Float;
                                            yr3 = relativeTo9.yr;
                                            var value11: Float;
                                            value11 = (cy5 + relativeTo9.yr) * 24.0;
                                            var hei2: Float;
                                            hei2 = relativeTo9.hei;
                                            value9 = value11 - relativeTo9.hei * 0.5 + areaHor.y;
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
                                    widPx4 = areaHor.widPx;
                                    flag3 = value9 >= value14 - areaHor.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag3 = false;
                                }
                                if (flag3) {
                                    var value15: Float;
                                    if (areaHor.relativeTo == null) {
                                        value15 = areaHor.y;
                                    } else {
                                        var relativeTo10: Entity;
                                        relativeTo10 = areaHor.relativeTo;
                                        if (areaHor.relativeTo.affects[0].length > 0) {
                                            var relativeTo11: Entity;
                                            relativeTo11 = areaHor.relativeTo;
                                            var cy6: Int;
                                            cy6 = relativeTo11.cy;
                                            var cy7: Float;
                                            cy7 = relativeTo11.cy;
                                            var yr4: Float;
                                            yr4 = relativeTo11.yr;
                                            var value16: Float;
                                            value16 = (cy7 + relativeTo11.yr) * 24.0;
                                            var relativeTo12: Entity;
                                            relativeTo12 = areaHor.relativeTo;
                                            value15 = value16 - areaHor.relativeTo.hei * 0.5 + areaHor.y;
                                        } else {
                                            var relativeTo13: Entity;
                                            relativeTo13 = areaHor.relativeTo;
                                            var cy8: Int;
                                            cy8 = relativeTo13.cy;
                                            var cy9: Float;
                                            cy9 = relativeTo13.cy;
                                            var yr5: Float;
                                            yr5 = relativeTo13.yr;
                                            var value17: Float;
                                            value17 = (cy9 + relativeTo13.yr) * 24.0;
                                            var hei3: Float;
                                            hei3 = relativeTo13.hei;
                                            value15 = value17 - relativeTo13.hei * 0.5 + areaHor.y;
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
                                    var value20: Float;
                                    value20 = value18 - o1.hei * 0.5;
                                    var o1Hei4: Float;
                                    o1Hei4 = o1.hei;
                                    var value21: Float;
                                    value21 = value20 + o1.hei * 0.5;
                                    var widPx5: Float;
                                    widPx5 = areaHor.widPx;
                                    flag = value15 < value21 + areaHor.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag = false;
                                }
                            } else {
                                var value22: Float;
                                if (areaHor.relativeTo == null) {
                                    value22 = areaHor.x;
                                } else {
                                    var relativeTo14: Entity;
                                    relativeTo14 = areaHor.relativeTo;
                                    var cx6: Int;
                                    cx6 = relativeTo14.cx;
                                    var cx7: Float;
                                    cx7 = relativeTo14.cx;
                                    var xr4: Float;
                                    xr4 = relativeTo14.xr;
                                    var value23: Float;
                                    value23 = (cx7 + relativeTo14.xr) * 24.0;
                                    var relativeTo15: Entity;
                                    relativeTo15 = areaHor.relativeTo;
                                    value22 = value23 + areaHor.x * areaHor.relativeTo.dir;
                                }
                                var o1Cx5: Int;
                                o1Cx5 = o1.cx;
                                var o1Cx6: Float;
                                o1Cx6 = o1.cx;
                                var o1Xr3: Float;
                                o1Xr3 = o1.xr;
                                var value24: Float;
                                value24 = (o1Cx6 + o1.xr) * 24.0;
                                var o1Radius3: Float;
                                o1Radius3 = o1.radius;
                                var value25: Float;
                                value25 = value24 - o1.radius;
                                var widPx6: Float;
                                widPx6 = areaHor.widPx;
                                var flag4: Bool;
                                if (value22 >= value25 - areaHor.widPx * 0.5) {
                                    var value26: Float;
                                    if (areaHor.relativeTo == null) {
                                        value26 = areaHor.x;
                                    } else {
                                        var relativeTo16: Entity;
                                        relativeTo16 = areaHor.relativeTo;
                                        var cx8: Int;
                                        cx8 = relativeTo16.cx;
                                        var cx9: Float;
                                        cx9 = relativeTo16.cx;
                                        var xr5: Float;
                                        xr5 = relativeTo16.xr;
                                        var value27: Float;
                                        value27 = (cx9 + relativeTo16.xr) * 24.0;
                                        var relativeTo17: Entity;
                                        relativeTo17 = areaHor.relativeTo;
                                        value26 = value27 + areaHor.x * areaHor.relativeTo.dir;
                                    }
                                    var o1Cx7: Int;
                                    o1Cx7 = o1.cx;
                                    var o1Cx8: Float;
                                    o1Cx8 = o1.cx;
                                    var o1Xr4: Float;
                                    o1Xr4 = o1.xr;
                                    var value28: Float;
                                    value28 = (o1Cx8 + o1.xr) * 24.0;
                                    var o1Radius4: Float;
                                    o1Radius4 = o1.radius;
                                    var value29: Float;
                                    value29 = value28 + o1.radius;
                                    var widPx7: Float;
                                    widPx7 = areaHor.widPx;
                                    flag4 = value26 < value29 + areaHor.widPx * 0.5;
                                } else {
                                    flag4 = false;
                                }
                                var flag5: Bool;
                                if (flag4) {
                                    var value30: Float;
                                    if (areaHor.relativeTo == null) {
                                        value30 = areaHor.y;
                                    } else {
                                        var relativeTo18: Entity;
                                        relativeTo18 = areaHor.relativeTo;
                                        if (areaHor.relativeTo.affects[0].length > 0) {
                                            var relativeTo19: Entity;
                                            relativeTo19 = areaHor.relativeTo;
                                            var cy10: Int;
                                            cy10 = relativeTo19.cy;
                                            var cy11: Float;
                                            cy11 = relativeTo19.cy;
                                            var yr6: Float;
                                            yr6 = relativeTo19.yr;
                                            var value31: Float;
                                            value31 = (cy11 + relativeTo19.yr) * 24.0;
                                            var relativeTo20: Entity;
                                            relativeTo20 = areaHor.relativeTo;
                                            value30 = value31 - areaHor.relativeTo.hei * 0.5 + areaHor.y;
                                        } else {
                                            var relativeTo21: Entity;
                                            relativeTo21 = areaHor.relativeTo;
                                            var cy12: Int;
                                            cy12 = relativeTo21.cy;
                                            var cy13: Float;
                                            cy13 = relativeTo21.cy;
                                            var yr7: Float;
                                            yr7 = relativeTo21.yr;
                                            var value32: Float;
                                            value32 = (cy13 + relativeTo21.yr) * 24.0;
                                            var hei4: Float;
                                            hei4 = relativeTo21.hei;
                                            value30 = value32 - relativeTo21.hei * 0.5 + areaHor.y;
                                        }
                                    }
                                    var o1Cy5: Int;
                                    o1Cy5 = o1.cy;
                                    var o1Cy6: Float;
                                    o1Cy6 = o1.cy;
                                    var o1Yr3: Float;
                                    o1Yr3 = o1.yr;
                                    var value33: Float;
                                    value33 = (o1Cy6 + o1.yr) * 24.0;
                                    var o1Hei5: Float;
                                    o1Hei5 = o1.hei;
                                    var value34: Float;
                                    value34 = value33 - o1.hei * 0.5;
                                    var o1Hei6: Float;
                                    o1Hei6 = o1.hei;
                                    var value35: Float;
                                    value35 = value34 - o1.hei * 0.5;
                                    var heiPx2: Float;
                                    heiPx2 = areaHor.heiPx;
                                    flag5 = value30 >= value35 - areaHor.heiPx * 0.5;
                                } else {
                                    flag5 = false;
                                }
                                if (flag5) {
                                    var value36: Float;
                                    if (areaHor.relativeTo == null) {
                                        value36 = areaHor.y;
                                    } else {
                                        var relativeTo22: Entity;
                                        relativeTo22 = areaHor.relativeTo;
                                        if (areaHor.relativeTo.affects[0].length > 0) {
                                            var relativeTo23: Entity;
                                            relativeTo23 = areaHor.relativeTo;
                                            var cy14: Int;
                                            cy14 = relativeTo23.cy;
                                            var cy15: Float;
                                            cy15 = relativeTo23.cy;
                                            var yr8: Float;
                                            yr8 = relativeTo23.yr;
                                            var value37: Float;
                                            value37 = (cy15 + relativeTo23.yr) * 24.0;
                                            var relativeTo24: Entity;
                                            relativeTo24 = areaHor.relativeTo;
                                            value36 = value37 - areaHor.relativeTo.hei * 0.5 + areaHor.y;
                                        } else {
                                            var relativeTo25: Entity;
                                            relativeTo25 = areaHor.relativeTo;
                                            var cy16: Int;
                                            cy16 = relativeTo25.cy;
                                            var cy17: Float;
                                            cy17 = relativeTo25.cy;
                                            var yr9: Float;
                                            yr9 = relativeTo25.yr;
                                            var value38: Float;
                                            value38 = (cy17 + relativeTo25.yr) * 24.0;
                                            var hei5: Float;
                                            hei5 = relativeTo25.hei;
                                            value36 = value38 - relativeTo25.hei * 0.5 + areaHor.y;
                                        }
                                    }
                                    var o1Cy7: Int;
                                    o1Cy7 = o1.cy;
                                    var o1Cy8: Float;
                                    o1Cy8 = o1.cy;
                                    var o1Yr4: Float;
                                    o1Yr4 = o1.yr;
                                    var value39: Float;
                                    value39 = (o1Cy8 + o1.yr) * 24.0;
                                    var o1Hei7: Float;
                                    o1Hei7 = o1.hei;
                                    var value40: Float;
                                    value40 = value39 - o1.hei * 0.5;
                                    var o1Hei8: Float;
                                    o1Hei8 = o1.hei;
                                    var value41: Float;
                                    value41 = value40 + o1.hei * 0.5;
                                    var heiPx3: Float;
                                    heiPx3 = areaHor.heiPx;
                                    flag = value36 < value41 + areaHor.heiPx * 0.5;
                                } else {
                                    flag = false;
                                }
                            }
                        } else {
                            if (areaHor.isCircle) {
                                var value19: Float;
                                if (areaHor.relativeTo == null) {
                                    value19 = areaHor.x;
                                } else {
                                    var relativeTo26: Entity;
                                    relativeTo26 = areaHor.relativeTo;
                                    var cx10: Int;
                                    cx10 = relativeTo26.cx;
                                    var cx11: Float;
                                    cx11 = relativeTo26.cx;
                                    var xr6: Float;
                                    xr6 = relativeTo26.xr;
                                    var value42: Float;
                                    value42 = cx11 + relativeTo26.xr;
                                    var relativeTo27: Entity;
                                    relativeTo27 = areaHor.relativeTo;
                                    value19 = value42 * 24.0 + areaHor.x * areaHor.relativeTo.dir;
                                }
                                var value43: Float;
                                if (areaHor.relativeTo == null) {
                                    value43 = areaHor.y;
                                } else {
                                    var relativeTo28: Entity;
                                    relativeTo28 = areaHor.relativeTo;
                                    if (areaHor.relativeTo.affects[0].length > 0) {
                                        var relativeTo29: Entity;
                                        relativeTo29 = areaHor.relativeTo;
                                        var cy18: Int;
                                        cy18 = relativeTo29.cy;
                                        var cy19: Float;
                                        cy19 = relativeTo29.cy;
                                        var yr10: Float;
                                        yr10 = relativeTo29.yr;
                                        var value44: Float;
                                        value44 = cy19 + relativeTo29.yr;
                                        var relativeTo30: Entity;
                                        relativeTo30 = areaHor.relativeTo;
                                        value43 = value44 * 24.0 - areaHor.relativeTo.hei * 0.5 + areaHor.y;
                                    } else {
                                        var relativeTo31: Entity;
                                        relativeTo31 = areaHor.relativeTo;
                                        var cy20: Int;
                                        cy20 = relativeTo31.cy;
                                        var cy21: Float;
                                        cy21 = relativeTo31.cy;
                                        var yr11: Float;
                                        yr11 = relativeTo31.yr;
                                        var value45: Float;
                                        value45 = cy21 + relativeTo31.yr;
                                        var hei6: Float;
                                        hei6 = relativeTo31.hei;
                                        value43 = value45 * 24.0 - relativeTo31.hei * 0.5 + areaHor.y;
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
                                widPx8 = areaHor.widPx;
                                var value49: Float;
                                value49 = areaHor.widPx / 24.0 * 24.0 * 0.5;
                                var o1Radius5: Float;
                                o1Radius5 = o1.radius;
                                var value50: Float;
                                value50 = value49 + o1.radius;
                                var widPx9: Float;
                                widPx9 = areaHor.widPx;
                                var value51: Float;
                                value51 = areaHor.widPx / 24.0;
                                var o1Radius6: Float;
                                o1Radius6 = o1.radius;
                                flag = (value19 - value46) * (value19 - value46) + (value43 - value48) * (value43 - value48) <= value50 * (value51 * 24.0 * 0.5 + o1.radius);
                            } else {
                                var value52: Float;
                                if (areaHor.relativeTo == null) {
                                    value52 = areaHor.x;
                                } else {
                                    var relativeTo32: Entity;
                                    relativeTo32 = areaHor.relativeTo;
                                    var cx12: Int;
                                    cx12 = relativeTo32.cx;
                                    var cx13: Float;
                                    cx13 = relativeTo32.cx;
                                    var xr7: Float;
                                    xr7 = relativeTo32.xr;
                                    var value53: Float;
                                    value53 = cx13 + relativeTo32.xr;
                                    var relativeTo33: Entity;
                                    relativeTo33 = areaHor.relativeTo;
                                    value52 = value53 * 24.0 + areaHor.x * areaHor.relativeTo.dir;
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
                                widPx10 = areaHor.widPx;
                                var value55: Float;
                                value55 = value52 - areaHor.widPx * 0.5;
                                var o1Radius7: Float;
                                o1Radius7 = o1.radius;
                                var flag7: Bool;
                                if (value54 >= value55 - o1.radius * 0.75) {
                                    var value56: Float;
                                    if (areaHor.relativeTo == null) {
                                        value56 = areaHor.x;
                                    } else {
                                        var relativeTo34: Entity;
                                        relativeTo34 = areaHor.relativeTo;
                                        var cx14: Int;
                                        cx14 = relativeTo34.cx;
                                        var cx15: Float;
                                        cx15 = relativeTo34.cx;
                                        var xr8: Float;
                                        xr8 = relativeTo34.xr;
                                        var value57: Float;
                                        value57 = cx15 + relativeTo34.xr;
                                        var relativeTo35: Entity;
                                        relativeTo35 = areaHor.relativeTo;
                                        value56 = value57 * 24.0 + areaHor.x * areaHor.relativeTo.dir;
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
                                    widPx11 = areaHor.widPx;
                                    var value59: Float;
                                    value59 = value56 + areaHor.widPx * 0.5;
                                    var o1Radius8: Float;
                                    o1Radius8 = o1.radius;
                                    flag7 = value58 * 24.0 < value59 + o1.radius * 0.75;
                                } else {
                                    flag7 = false;
                                }
                                var flag8: Bool;
                                if (flag7) {
                                    var value60: Float;
                                    if (areaHor.relativeTo == null) {
                                        value60 = areaHor.y;
                                    } else {
                                        var relativeTo36: Entity;
                                        relativeTo36 = areaHor.relativeTo;
                                        if (areaHor.relativeTo.affects[0].length > 0) {
                                            var relativeTo37: Entity;
                                            relativeTo37 = areaHor.relativeTo;
                                            var cy22: Int;
                                            cy22 = relativeTo37.cy;
                                            var cy23: Float;
                                            cy23 = relativeTo37.cy;
                                            var yr12: Float;
                                            yr12 = relativeTo37.yr;
                                            var value61: Float;
                                            value61 = cy23 + relativeTo37.yr;
                                            var relativeTo38: Entity;
                                            relativeTo38 = areaHor.relativeTo;
                                            value60 = value61 * 24.0 - areaHor.relativeTo.hei * 0.5 + areaHor.y;
                                        } else {
                                            var relativeTo39: Entity;
                                            relativeTo39 = areaHor.relativeTo;
                                            var cy24: Int;
                                            cy24 = relativeTo39.cy;
                                            var cy25: Float;
                                            cy25 = relativeTo39.cy;
                                            var yr13: Float;
                                            yr13 = relativeTo39.yr;
                                            var value62: Float;
                                            value62 = cy25 + relativeTo39.yr;
                                            var hei7: Float;
                                            hei7 = relativeTo39.hei;
                                            value60 = value62 * 24.0 - relativeTo39.hei * 0.5 + areaHor.y;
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
                                    heiPx4 = areaHor.heiPx;
                                    var value65: Float;
                                    value65 = value60 - areaHor.heiPx * 0.5;
                                    var o1Radius9: Float;
                                    o1Radius9 = o1.radius;
                                    flag8 = value64 >= value65 - o1.radius * 0.75;
                                } else {
                                    flag8 = false;
                                }
                                if (flag8) {
                                    var value66: Float;
                                    if (areaHor.relativeTo == null) {
                                        value66 = areaHor.y;
                                    } else {
                                        var relativeTo40: Entity;
                                        relativeTo40 = areaHor.relativeTo;
                                        if (areaHor.relativeTo.affects[0].length > 0) {
                                            var relativeTo41: Entity;
                                            relativeTo41 = areaHor.relativeTo;
                                            var cy26: Int;
                                            cy26 = relativeTo41.cy;
                                            var cy27: Float;
                                            cy27 = relativeTo41.cy;
                                            var yr14: Float;
                                            yr14 = relativeTo41.yr;
                                            var value67: Float;
                                            value67 = cy27 + relativeTo41.yr;
                                            var relativeTo42: Entity;
                                            relativeTo42 = areaHor.relativeTo;
                                            value66 = value67 * 24.0 - areaHor.relativeTo.hei * 0.5 + areaHor.y;
                                        } else {
                                            var relativeTo43: Entity;
                                            relativeTo43 = areaHor.relativeTo;
                                            var cy28: Int;
                                            cy28 = relativeTo43.cy;
                                            var cy29: Float;
                                            cy29 = relativeTo43.cy;
                                            var yr15: Float;
                                            yr15 = relativeTo43.yr;
                                            var value68: Float;
                                            value68 = cy29 + relativeTo43.yr;
                                            var hei8: Float;
                                            hei8 = relativeTo43.hei;
                                            value66 = value68 * 24.0 - relativeTo43.hei * 0.5 + areaHor.y;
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
                                    heiPx5 = areaHor.heiPx;
                                    var value71: Float;
                                    value71 = value66 + areaHor.heiPx * 0.5;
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
                if (flag && o1.canBeHitBy(this) && o1.canBeDetected()) {
                    var oldSkill2: OldSkill;
                    oldSkill2 = super.getOldSkill("cc1");
                    oldSkill2.prepare(null);
                    break;
                }
                var oldSkill3: OldSkill;
                oldSkill3 = super.getOldSkill("ccTop");
                var isReady3: Bool;
                isReady3 = oldSkill3.isReady();
                var flag9: Bool;
                if (isReady3) {
                    var areaVertUp: tool.Area;
                    areaVertUp = this.areaVertUp;
                    if (o1.life > 0 && !o1.destroyed) {
                        if (o1.useRectHitbox) {
                            if (areaVertUp.isCircle) {
                                var value72: Float;
                                if (areaVertUp.relativeTo == null) {
                                    value72 = areaVertUp.x;
                                } else {
                                    var relativeTo44: Entity;
                                    relativeTo44 = areaVertUp.relativeTo;
                                    var cx16: Int;
                                    cx16 = relativeTo44.cx;
                                    var cx17: Float;
                                    cx17 = relativeTo44.cx;
                                    var xr9: Float;
                                    xr9 = relativeTo44.xr;
                                    var value73: Float;
                                    value73 = (cx17 + relativeTo44.xr) * 24.0;
                                    var relativeTo45: Entity;
                                    relativeTo45 = areaVertUp.relativeTo;
                                    value72 = value73 + areaVertUp.x * areaVertUp.relativeTo.dir;
                                }
                                var o1Cx15: Int;
                                o1Cx15 = o1.cx;
                                var o1Cx16: Float;
                                o1Cx16 = o1.cx;
                                var o1Xr8: Float;
                                o1Xr8 = o1.xr;
                                var value74: Float;
                                value74 = (o1Cx16 + o1.xr) * 24.0;
                                var o1Radius11: Float;
                                o1Radius11 = o1.radius;
                                var value75: Float;
                                value75 = value74 - o1.radius;
                                var widPx12: Float;
                                widPx12 = areaVertUp.widPx;
                                var flag10: Bool;
                                if (value72 >= value75 - areaVertUp.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var value76: Float;
                                    if (areaVertUp.relativeTo == null) {
                                        value76 = areaVertUp.x;
                                    } else {
                                        var relativeTo46: Entity;
                                        relativeTo46 = areaVertUp.relativeTo;
                                        var cx18: Int;
                                        cx18 = relativeTo46.cx;
                                        var cx19: Float;
                                        cx19 = relativeTo46.cx;
                                        var xr10: Float;
                                        xr10 = relativeTo46.xr;
                                        var value77: Float;
                                        value77 = (cx19 + relativeTo46.xr) * 24.0;
                                        var relativeTo47: Entity;
                                        relativeTo47 = areaVertUp.relativeTo;
                                        value76 = value77 + areaVertUp.x * areaVertUp.relativeTo.dir;
                                    }
                                    var o1Cx17: Int;
                                    o1Cx17 = o1.cx;
                                    var o1Cx18: Float;
                                    o1Cx18 = o1.cx;
                                    var o1Xr9: Float;
                                    o1Xr9 = o1.xr;
                                    var value78: Float;
                                    value78 = (o1Cx18 + o1.xr) * 24.0;
                                    var o1Radius12: Float;
                                    o1Radius12 = o1.radius;
                                    var value79: Float;
                                    value79 = value78 + o1.radius;
                                    var widPx13: Float;
                                    widPx13 = areaVertUp.widPx;
                                    flag10 = value76 < value79 + areaVertUp.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag10 = false;
                                }
                                var flag6: Bool;
                                if (flag10) {
                                    var value80: Float;
                                    if (areaVertUp.relativeTo == null) {
                                        value80 = areaVertUp.y;
                                    } else {
                                        var relativeTo48: Entity;
                                        relativeTo48 = areaVertUp.relativeTo;
                                        if (areaVertUp.relativeTo.affects[0].length > 0) {
                                            var relativeTo49: Entity;
                                            relativeTo49 = areaVertUp.relativeTo;
                                            var cy30: Int;
                                            cy30 = relativeTo49.cy;
                                            var cy31: Float;
                                            cy31 = relativeTo49.cy;
                                            var yr16: Float;
                                            yr16 = relativeTo49.yr;
                                            var value81: Float;
                                            value81 = (cy31 + relativeTo49.yr) * 24.0;
                                            var relativeTo50: Entity;
                                            relativeTo50 = areaVertUp.relativeTo;
                                            value80 = value81 - areaVertUp.relativeTo.hei * 0.5 + areaVertUp.y;
                                        } else {
                                            var relativeTo51: Entity;
                                            relativeTo51 = areaVertUp.relativeTo;
                                            var cy32: Int;
                                            cy32 = relativeTo51.cy;
                                            var cy33: Float;
                                            cy33 = relativeTo51.cy;
                                            var yr17: Float;
                                            yr17 = relativeTo51.yr;
                                            var value82: Float;
                                            value82 = (cy33 + relativeTo51.yr) * 24.0;
                                            var hei9: Float;
                                            hei9 = relativeTo51.hei;
                                            value80 = value82 - relativeTo51.hei * 0.5 + areaVertUp.y;
                                        }
                                    }
                                    var o1Cy15: Int;
                                    o1Cy15 = o1.cy;
                                    var o1Cy16: Float;
                                    o1Cy16 = o1.cy;
                                    var o1Yr8: Float;
                                    o1Yr8 = o1.yr;
                                    var value83: Float;
                                    value83 = (o1Cy16 + o1.yr) * 24.0;
                                    var o1Hei12: Float;
                                    o1Hei12 = o1.hei;
                                    var value84: Float;
                                    value84 = value83 - o1.hei * 0.5;
                                    var o1Hei13: Float;
                                    o1Hei13 = o1.hei;
                                    var value85: Float;
                                    value85 = value84 - o1.hei * 0.5;
                                    var widPx14: Float;
                                    widPx14 = areaVertUp.widPx;
                                    flag6 = value80 >= value85 - areaVertUp.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag6 = false;
                                }
                                if (flag6) {
                                    var value86: Float;
                                    if (areaVertUp.relativeTo == null) {
                                        value86 = areaVertUp.y;
                                    } else {
                                        var relativeTo52: Entity;
                                        relativeTo52 = areaVertUp.relativeTo;
                                        if (areaVertUp.relativeTo.affects[0].length > 0) {
                                            var relativeTo53: Entity;
                                            relativeTo53 = areaVertUp.relativeTo;
                                            var cy34: Int;
                                            cy34 = relativeTo53.cy;
                                            var cy35: Float;
                                            cy35 = relativeTo53.cy;
                                            var yr18: Float;
                                            yr18 = relativeTo53.yr;
                                            var value87: Float;
                                            value87 = (cy35 + relativeTo53.yr) * 24.0;
                                            var relativeTo54: Entity;
                                            relativeTo54 = areaVertUp.relativeTo;
                                            value86 = value87 - areaVertUp.relativeTo.hei * 0.5 + areaVertUp.y;
                                        } else {
                                            var relativeTo55: Entity;
                                            relativeTo55 = areaVertUp.relativeTo;
                                            var cy36: Int;
                                            cy36 = relativeTo55.cy;
                                            var cy37: Float;
                                            cy37 = relativeTo55.cy;
                                            var yr19: Float;
                                            yr19 = relativeTo55.yr;
                                            var value88: Float;
                                            value88 = (cy37 + relativeTo55.yr) * 24.0;
                                            var hei10: Float;
                                            hei10 = relativeTo55.hei;
                                            value86 = value88 - relativeTo55.hei * 0.5 + areaVertUp.y;
                                        }
                                    }
                                    var o1Cy17: Int;
                                    o1Cy17 = o1.cy;
                                    var o1Cy18: Float;
                                    o1Cy18 = o1.cy;
                                    var o1Yr9: Float;
                                    o1Yr9 = o1.yr;
                                    var value89: Float;
                                    value89 = (o1Cy18 + o1.yr) * 24.0;
                                    var o1Hei14: Float;
                                    o1Hei14 = o1.hei;
                                    var value90: Float;
                                    value90 = value89 - o1.hei * 0.5;
                                    var o1Hei15: Float;
                                    o1Hei15 = o1.hei;
                                    var value91: Float;
                                    value91 = value90 + o1.hei * 0.5;
                                    var widPx15: Float;
                                    widPx15 = areaVertUp.widPx;
                                    flag9 = value86 < value91 + areaVertUp.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag9 = false;
                                }
                            } else {
                                var value92: Float;
                                if (areaVertUp.relativeTo == null) {
                                    value92 = areaVertUp.x;
                                } else {
                                    var relativeTo56: Entity;
                                    relativeTo56 = areaVertUp.relativeTo;
                                    var cx20: Int;
                                    cx20 = relativeTo56.cx;
                                    var cx21: Float;
                                    cx21 = relativeTo56.cx;
                                    var xr11: Float;
                                    xr11 = relativeTo56.xr;
                                    var value93: Float;
                                    value93 = (cx21 + relativeTo56.xr) * 24.0;
                                    var relativeTo57: Entity;
                                    relativeTo57 = areaVertUp.relativeTo;
                                    value92 = value93 + areaVertUp.x * areaVertUp.relativeTo.dir;
                                }
                                var o1Cx19: Int;
                                o1Cx19 = o1.cx;
                                var o1Cx20: Float;
                                o1Cx20 = o1.cx;
                                var o1Xr10: Float;
                                o1Xr10 = o1.xr;
                                var value94: Float;
                                value94 = (o1Cx20 + o1.xr) * 24.0;
                                var o1Radius13: Float;
                                o1Radius13 = o1.radius;
                                var value95: Float;
                                value95 = value94 - o1.radius;
                                var widPx16: Float;
                                widPx16 = areaVertUp.widPx;
                                var flag11: Bool;
                                if (value92 >= value95 - areaVertUp.widPx * 0.5) {
                                    var value96: Float;
                                    if (areaVertUp.relativeTo == null) {
                                        value96 = areaVertUp.x;
                                    } else {
                                        var relativeTo58: Entity;
                                        relativeTo58 = areaVertUp.relativeTo;
                                        var cx22: Int;
                                        cx22 = relativeTo58.cx;
                                        var cx23: Float;
                                        cx23 = relativeTo58.cx;
                                        var xr12: Float;
                                        xr12 = relativeTo58.xr;
                                        var value97: Float;
                                        value97 = (cx23 + relativeTo58.xr) * 24.0;
                                        var relativeTo59: Entity;
                                        relativeTo59 = areaVertUp.relativeTo;
                                        value96 = value97 + areaVertUp.x * areaVertUp.relativeTo.dir;
                                    }
                                    var o1Cx21: Int;
                                    o1Cx21 = o1.cx;
                                    var o1Cx22: Float;
                                    o1Cx22 = o1.cx;
                                    var o1Xr11: Float;
                                    o1Xr11 = o1.xr;
                                    var value98: Float;
                                    value98 = (o1Cx22 + o1.xr) * 24.0;
                                    var o1Radius14: Float;
                                    o1Radius14 = o1.radius;
                                    var value99: Float;
                                    value99 = value98 + o1.radius;
                                    var widPx17: Float;
                                    widPx17 = areaVertUp.widPx;
                                    flag11 = value96 < value99 + areaVertUp.widPx * 0.5;
                                } else {
                                    flag11 = false;
                                }
                                var flag12: Bool;
                                if (flag11) {
                                    var value100: Float;
                                    if (areaVertUp.relativeTo == null) {
                                        value100 = areaVertUp.y;
                                    } else {
                                        var relativeTo60: Entity;
                                        relativeTo60 = areaVertUp.relativeTo;
                                        if (areaVertUp.relativeTo.affects[0].length > 0) {
                                            var relativeTo61: Entity;
                                            relativeTo61 = areaVertUp.relativeTo;
                                            var cy38: Int;
                                            cy38 = relativeTo61.cy;
                                            var cy39: Float;
                                            cy39 = relativeTo61.cy;
                                            var yr20: Float;
                                            yr20 = relativeTo61.yr;
                                            var value101: Float;
                                            value101 = (cy39 + relativeTo61.yr) * 24.0;
                                            var relativeTo62: Entity;
                                            relativeTo62 = areaVertUp.relativeTo;
                                            value100 = value101 - areaVertUp.relativeTo.hei * 0.5 + areaVertUp.y;
                                        } else {
                                            var relativeTo63: Entity;
                                            relativeTo63 = areaVertUp.relativeTo;
                                            var cy40: Int;
                                            cy40 = relativeTo63.cy;
                                            var cy41: Float;
                                            cy41 = relativeTo63.cy;
                                            var yr21: Float;
                                            yr21 = relativeTo63.yr;
                                            var value102: Float;
                                            value102 = (cy41 + relativeTo63.yr) * 24.0;
                                            var hei11: Float;
                                            hei11 = relativeTo63.hei;
                                            value100 = value102 - relativeTo63.hei * 0.5 + areaVertUp.y;
                                        }
                                    }
                                    var o1Cy19: Int;
                                    o1Cy19 = o1.cy;
                                    var o1Cy20: Float;
                                    o1Cy20 = o1.cy;
                                    var o1Yr10: Float;
                                    o1Yr10 = o1.yr;
                                    var value103: Float;
                                    value103 = (o1Cy20 + o1.yr) * 24.0;
                                    var o1Hei16: Float;
                                    o1Hei16 = o1.hei;
                                    var value104: Float;
                                    value104 = value103 - o1.hei * 0.5;
                                    var o1Hei17: Float;
                                    o1Hei17 = o1.hei;
                                    var value105: Float;
                                    value105 = value104 - o1.hei * 0.5;
                                    var heiPx6: Float;
                                    heiPx6 = areaVertUp.heiPx;
                                    flag12 = value100 >= value105 - areaVertUp.heiPx * 0.5;
                                } else {
                                    flag12 = false;
                                }
                                if (flag12) {
                                    var value106: Float;
                                    if (areaVertUp.relativeTo == null) {
                                        value106 = areaVertUp.y;
                                    } else {
                                        var relativeTo64: Entity;
                                        relativeTo64 = areaVertUp.relativeTo;
                                        if (areaVertUp.relativeTo.affects[0].length > 0) {
                                            var relativeTo65: Entity;
                                            relativeTo65 = areaVertUp.relativeTo;
                                            var cy42: Int;
                                            cy42 = relativeTo65.cy;
                                            var cy43: Float;
                                            cy43 = relativeTo65.cy;
                                            var yr22: Float;
                                            yr22 = relativeTo65.yr;
                                            var value107: Float;
                                            value107 = (cy43 + relativeTo65.yr) * 24.0;
                                            var relativeTo66: Entity;
                                            relativeTo66 = areaVertUp.relativeTo;
                                            value106 = value107 - areaVertUp.relativeTo.hei * 0.5 + areaVertUp.y;
                                        } else {
                                            var relativeTo67: Entity;
                                            relativeTo67 = areaVertUp.relativeTo;
                                            var cy44: Int;
                                            cy44 = relativeTo67.cy;
                                            var cy45: Float;
                                            cy45 = relativeTo67.cy;
                                            var yr23: Float;
                                            yr23 = relativeTo67.yr;
                                            var value108: Float;
                                            value108 = (cy45 + relativeTo67.yr) * 24.0;
                                            var hei12: Float;
                                            hei12 = relativeTo67.hei;
                                            value106 = value108 - relativeTo67.hei * 0.5 + areaVertUp.y;
                                        }
                                    }
                                    var o1Cy21: Int;
                                    o1Cy21 = o1.cy;
                                    var o1Cy22: Float;
                                    o1Cy22 = o1.cy;
                                    var o1Yr11: Float;
                                    o1Yr11 = o1.yr;
                                    var value109: Float;
                                    value109 = (o1Cy22 + o1.yr) * 24.0;
                                    var o1Hei18: Float;
                                    o1Hei18 = o1.hei;
                                    var value110: Float;
                                    value110 = value109 - o1.hei * 0.5;
                                    var o1Hei19: Float;
                                    o1Hei19 = o1.hei;
                                    var value111: Float;
                                    value111 = value110 + o1.hei * 0.5;
                                    var heiPx7: Float;
                                    heiPx7 = areaVertUp.heiPx;
                                    flag9 = value106 < value111 + areaVertUp.heiPx * 0.5;
                                } else {
                                    flag9 = false;
                                }
                            }
                        } else {
                            if (areaVertUp.isCircle) {
                                var value112: Float;
                                if (areaVertUp.relativeTo == null) {
                                    value112 = areaVertUp.x;
                                } else {
                                    var relativeTo68: Entity;
                                    relativeTo68 = areaVertUp.relativeTo;
                                    var cx24: Int;
                                    cx24 = relativeTo68.cx;
                                    var cx25: Float;
                                    cx25 = relativeTo68.cx;
                                    var xr13: Float;
                                    xr13 = relativeTo68.xr;
                                    var value113: Float;
                                    value113 = cx25 + relativeTo68.xr;
                                    var relativeTo69: Entity;
                                    relativeTo69 = areaVertUp.relativeTo;
                                    value112 = value113 * 24.0 + areaVertUp.x * areaVertUp.relativeTo.dir;
                                }
                                var value114: Float;
                                if (areaVertUp.relativeTo == null) {
                                    value114 = areaVertUp.y;
                                } else {
                                    var relativeTo70: Entity;
                                    relativeTo70 = areaVertUp.relativeTo;
                                    if (areaVertUp.relativeTo.affects[0].length > 0) {
                                        var relativeTo71: Entity;
                                        relativeTo71 = areaVertUp.relativeTo;
                                        var cy46: Int;
                                        cy46 = relativeTo71.cy;
                                        var cy47: Float;
                                        cy47 = relativeTo71.cy;
                                        var yr24: Float;
                                        yr24 = relativeTo71.yr;
                                        var value115: Float;
                                        value115 = cy47 + relativeTo71.yr;
                                        var relativeTo72: Entity;
                                        relativeTo72 = areaVertUp.relativeTo;
                                        value114 = value115 * 24.0 - areaVertUp.relativeTo.hei * 0.5 + areaVertUp.y;
                                    } else {
                                        var relativeTo73: Entity;
                                        relativeTo73 = areaVertUp.relativeTo;
                                        var cy48: Int;
                                        cy48 = relativeTo73.cy;
                                        var cy49: Float;
                                        cy49 = relativeTo73.cy;
                                        var yr25: Float;
                                        yr25 = relativeTo73.yr;
                                        var value116: Float;
                                        value116 = cy49 + relativeTo73.yr;
                                        var hei13: Float;
                                        hei13 = relativeTo73.hei;
                                        value114 = value116 * 24.0 - relativeTo73.hei * 0.5 + areaVertUp.y;
                                    }
                                }
                                var o1Cx23: Int;
                                o1Cx23 = o1.cx;
                                var o1Cx24: Float;
                                o1Cx24 = o1.cx;
                                var o1Xr12: Float;
                                o1Xr12 = o1.xr;
                                var value117: Float;
                                value117 = (o1Cx24 + o1.xr) * 24.0;
                                var o1Cy23: Int;
                                o1Cy23 = o1.cy;
                                var o1Cy24: Float;
                                o1Cy24 = o1.cy;
                                var o1Yr12: Float;
                                o1Yr12 = o1.yr;
                                var value118: Float;
                                value118 = (o1Cy24 + o1.yr) * 24.0;
                                var o1Hei20: Float;
                                o1Hei20 = o1.hei;
                                var value119: Float;
                                value119 = value118 - o1.hei * 0.5;
                                var widPx18: Float;
                                widPx18 = areaVertUp.widPx;
                                var value120: Float;
                                value120 = areaVertUp.widPx / 24.0 * 24.0 * 0.5;
                                var o1Radius15: Float;
                                o1Radius15 = o1.radius;
                                var value121: Float;
                                value121 = value120 + o1.radius;
                                var widPx19: Float;
                                widPx19 = areaVertUp.widPx;
                                var value122: Float;
                                value122 = areaVertUp.widPx / 24.0;
                                var o1Radius16: Float;
                                o1Radius16 = o1.radius;
                                flag9 = (value112 - value117) * (value112 - value117) + (value114 - value119) * (value114 - value119) <= value121 * (value122 * 24.0 * 0.5 + o1.radius);
                            } else {
                                var value123: Float;
                                if (areaVertUp.relativeTo == null) {
                                    value123 = areaVertUp.x;
                                } else {
                                    var relativeTo74: Entity;
                                    relativeTo74 = areaVertUp.relativeTo;
                                    var cx26: Int;
                                    cx26 = relativeTo74.cx;
                                    var cx27: Float;
                                    cx27 = relativeTo74.cx;
                                    var xr14: Float;
                                    xr14 = relativeTo74.xr;
                                    var value124: Float;
                                    value124 = cx27 + relativeTo74.xr;
                                    var relativeTo75: Entity;
                                    relativeTo75 = areaVertUp.relativeTo;
                                    value123 = value124 * 24.0 + areaVertUp.x * areaVertUp.relativeTo.dir;
                                }
                                var o1Cx25: Int;
                                o1Cx25 = o1.cx;
                                var o1Cx26: Float;
                                o1Cx26 = o1.cx;
                                var o1Xr13: Float;
                                o1Xr13 = o1.xr;
                                var value125: Float;
                                value125 = (o1Cx26 + o1.xr) * 24.0;
                                var widPx20: Float;
                                widPx20 = areaVertUp.widPx;
                                var value126: Float;
                                value126 = value123 - areaVertUp.widPx * 0.5;
                                var o1Radius17: Float;
                                o1Radius17 = o1.radius;
                                var flag13: Bool;
                                if (value125 >= value126 - o1.radius * 0.75) {
                                    var value127: Float;
                                    if (areaVertUp.relativeTo == null) {
                                        value127 = areaVertUp.x;
                                    } else {
                                        var relativeTo76: Entity;
                                        relativeTo76 = areaVertUp.relativeTo;
                                        var cx28: Int;
                                        cx28 = relativeTo76.cx;
                                        var cx29: Float;
                                        cx29 = relativeTo76.cx;
                                        var xr15: Float;
                                        xr15 = relativeTo76.xr;
                                        var value128: Float;
                                        value128 = cx29 + relativeTo76.xr;
                                        var relativeTo77: Entity;
                                        relativeTo77 = areaVertUp.relativeTo;
                                        value127 = value128 * 24.0 + areaVertUp.x * areaVertUp.relativeTo.dir;
                                    }
                                    var o1Cx27: Int;
                                    o1Cx27 = o1.cx;
                                    var o1Cx28: Float;
                                    o1Cx28 = o1.cx;
                                    var o1Xr14: Float;
                                    o1Xr14 = o1.xr;
                                    var value129: Float;
                                    value129 = o1Cx28 + o1.xr;
                                    var widPx21: Float;
                                    widPx21 = areaVertUp.widPx;
                                    var value130: Float;
                                    value130 = value127 + areaVertUp.widPx * 0.5;
                                    var o1Radius18: Float;
                                    o1Radius18 = o1.radius;
                                    flag13 = value129 * 24.0 < value130 + o1.radius * 0.75;
                                } else {
                                    flag13 = false;
                                }
                                var flag14: Bool;
                                if (flag13) {
                                    var value131: Float;
                                    if (areaVertUp.relativeTo == null) {
                                        value131 = areaVertUp.y;
                                    } else {
                                        var relativeTo78: Entity;
                                        relativeTo78 = areaVertUp.relativeTo;
                                        if (areaVertUp.relativeTo.affects[0].length > 0) {
                                            var relativeTo79: Entity;
                                            relativeTo79 = areaVertUp.relativeTo;
                                            var cy50: Int;
                                            cy50 = relativeTo79.cy;
                                            var cy51: Float;
                                            cy51 = relativeTo79.cy;
                                            var yr26: Float;
                                            yr26 = relativeTo79.yr;
                                            var value132: Float;
                                            value132 = cy51 + relativeTo79.yr;
                                            var relativeTo80: Entity;
                                            relativeTo80 = areaVertUp.relativeTo;
                                            value131 = value132 * 24.0 - areaVertUp.relativeTo.hei * 0.5 + areaVertUp.y;
                                        } else {
                                            var relativeTo81: Entity;
                                            relativeTo81 = areaVertUp.relativeTo;
                                            var cy52: Int;
                                            cy52 = relativeTo81.cy;
                                            var cy53: Float;
                                            cy53 = relativeTo81.cy;
                                            var yr27: Float;
                                            yr27 = relativeTo81.yr;
                                            var value133: Float;
                                            value133 = cy53 + relativeTo81.yr;
                                            var hei14: Float;
                                            hei14 = relativeTo81.hei;
                                            value131 = value133 * 24.0 - relativeTo81.hei * 0.5 + areaVertUp.y;
                                        }
                                    }
                                    var o1Cy25: Int;
                                    o1Cy25 = o1.cy;
                                    var o1Cy26: Float;
                                    o1Cy26 = o1.cy;
                                    var o1Yr13: Float;
                                    o1Yr13 = o1.yr;
                                    var value134: Float;
                                    value134 = (o1Cy26 + o1.yr) * 24.0;
                                    var o1Hei21: Float;
                                    o1Hei21 = o1.hei;
                                    var value135: Float;
                                    value135 = value134 - o1.hei * 0.5;
                                    var heiPx8: Float;
                                    heiPx8 = areaVertUp.heiPx;
                                    var value136: Float;
                                    value136 = value131 - areaVertUp.heiPx * 0.5;
                                    var o1Radius19: Float;
                                    o1Radius19 = o1.radius;
                                    flag14 = value135 >= value136 - o1.radius * 0.75;
                                } else {
                                    flag14 = false;
                                }
                                if (flag14) {
                                    var value137: Float;
                                    if (areaVertUp.relativeTo == null) {
                                        value137 = areaVertUp.y;
                                    } else {
                                        var relativeTo82: Entity;
                                        relativeTo82 = areaVertUp.relativeTo;
                                        if (areaVertUp.relativeTo.affects[0].length > 0) {
                                            var relativeTo83: Entity;
                                            relativeTo83 = areaVertUp.relativeTo;
                                            var cy54: Int;
                                            cy54 = relativeTo83.cy;
                                            var cy55: Float;
                                            cy55 = relativeTo83.cy;
                                            var yr28: Float;
                                            yr28 = relativeTo83.yr;
                                            var value138: Float;
                                            value138 = cy55 + relativeTo83.yr;
                                            var relativeTo84: Entity;
                                            relativeTo84 = areaVertUp.relativeTo;
                                            value137 = value138 * 24.0 - areaVertUp.relativeTo.hei * 0.5 + areaVertUp.y;
                                        } else {
                                            var relativeTo85: Entity;
                                            relativeTo85 = areaVertUp.relativeTo;
                                            var cy56: Int;
                                            cy56 = relativeTo85.cy;
                                            var cy57: Float;
                                            cy57 = relativeTo85.cy;
                                            var yr29: Float;
                                            yr29 = relativeTo85.yr;
                                            var value139: Float;
                                            value139 = cy57 + relativeTo85.yr;
                                            var hei15: Float;
                                            hei15 = relativeTo85.hei;
                                            value137 = value139 * 24.0 - relativeTo85.hei * 0.5 + areaVertUp.y;
                                        }
                                    }
                                    var o1Cy27: Int;
                                    o1Cy27 = o1.cy;
                                    var o1Cy28: Float;
                                    o1Cy28 = o1.cy;
                                    var o1Yr14: Float;
                                    o1Yr14 = o1.yr;
                                    var value140: Float;
                                    value140 = (o1Cy28 + o1.yr) * 24.0;
                                    var o1Hei22: Float;
                                    o1Hei22 = o1.hei;
                                    var value141: Float;
                                    value141 = value140 - o1.hei * 0.5;
                                    var heiPx9: Float;
                                    heiPx9 = areaVertUp.heiPx;
                                    var value142: Float;
                                    value142 = value137 + areaVertUp.heiPx * 0.5;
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
                if (flag9 && o1.canBeHitBy(this) && o1.canBeDetected() && o1.get_pf() != null && o1.get_pf() != super.get_pf()) {
                    var oldSkill4: OldSkill;
                    oldSkill4 = super.getOldSkill("ccTop");
                    oldSkill4.prepare(null);
                    break;
                }
                var oldSkill5: OldSkill;
                oldSkill5 = super.getOldSkill("ccBot");
                var isReady4: Bool;
                isReady4 = oldSkill5.isReady();
                var flag15: Bool;
                if (isReady4) {
                    var areaVertBot: tool.Area;
                    areaVertBot = this.areaVertBot;
                    if (o1.life > 0 && !o1.destroyed) {
                        if (o1.useRectHitbox) {
                            if (areaVertBot.isCircle) {
                                var value143: Float;
                                if (areaVertBot.relativeTo == null) {
                                    value143 = areaVertBot.x;
                                } else {
                                    var relativeTo86: Entity;
                                    relativeTo86 = areaVertBot.relativeTo;
                                    var cx30: Int;
                                    cx30 = relativeTo86.cx;
                                    var cx31: Float;
                                    cx31 = relativeTo86.cx;
                                    var xr16: Float;
                                    xr16 = relativeTo86.xr;
                                    var value144: Float;
                                    value144 = (cx31 + relativeTo86.xr) * 24.0;
                                    var relativeTo87: Entity;
                                    relativeTo87 = areaVertBot.relativeTo;
                                    value143 = value144 + areaVertBot.x * areaVertBot.relativeTo.dir;
                                }
                                var o1Cx29: Int;
                                o1Cx29 = o1.cx;
                                var o1Cx30: Float;
                                o1Cx30 = o1.cx;
                                var o1Xr15: Float;
                                o1Xr15 = o1.xr;
                                var value145: Float;
                                value145 = (o1Cx30 + o1.xr) * 24.0;
                                var o1Radius21: Float;
                                o1Radius21 = o1.radius;
                                var value146: Float;
                                value146 = value145 - o1.radius;
                                var widPx22: Float;
                                widPx22 = areaVertBot.widPx;
                                var flag16: Bool;
                                if (value143 >= value146 - areaVertBot.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var value147: Float;
                                    if (areaVertBot.relativeTo == null) {
                                        value147 = areaVertBot.x;
                                    } else {
                                        var relativeTo88: Entity;
                                        relativeTo88 = areaVertBot.relativeTo;
                                        var cx32: Int;
                                        cx32 = relativeTo88.cx;
                                        var cx33: Float;
                                        cx33 = relativeTo88.cx;
                                        var xr17: Float;
                                        xr17 = relativeTo88.xr;
                                        var value148: Float;
                                        value148 = (cx33 + relativeTo88.xr) * 24.0;
                                        var relativeTo89: Entity;
                                        relativeTo89 = areaVertBot.relativeTo;
                                        value147 = value148 + areaVertBot.x * areaVertBot.relativeTo.dir;
                                    }
                                    var o1Cx31: Int;
                                    o1Cx31 = o1.cx;
                                    var o1Cx32: Float;
                                    o1Cx32 = o1.cx;
                                    var o1Xr16: Float;
                                    o1Xr16 = o1.xr;
                                    var value149: Float;
                                    value149 = (o1Cx32 + o1.xr) * 24.0;
                                    var o1Radius22: Float;
                                    o1Radius22 = o1.radius;
                                    var value150: Float;
                                    value150 = value149 + o1.radius;
                                    var widPx23: Float;
                                    widPx23 = areaVertBot.widPx;
                                    flag16 = value147 < value150 + areaVertBot.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag16 = false;
                                }
                                var flag17: Bool;
                                if (flag16) {
                                    var value151: Float;
                                    if (areaVertBot.relativeTo == null) {
                                        value151 = areaVertBot.y;
                                    } else {
                                        var relativeTo90: Entity;
                                        relativeTo90 = areaVertBot.relativeTo;
                                        if (areaVertBot.relativeTo.affects[0].length > 0) {
                                            var relativeTo91: Entity;
                                            relativeTo91 = areaVertBot.relativeTo;
                                            var cy58: Int;
                                            cy58 = relativeTo91.cy;
                                            var cy59: Float;
                                            cy59 = relativeTo91.cy;
                                            var yr30: Float;
                                            yr30 = relativeTo91.yr;
                                            var value152: Float;
                                            value152 = (cy59 + relativeTo91.yr) * 24.0;
                                            var relativeTo92: Entity;
                                            relativeTo92 = areaVertBot.relativeTo;
                                            value151 = value152 - areaVertBot.relativeTo.hei * 0.5 + areaVertBot.y;
                                        } else {
                                            var relativeTo93: Entity;
                                            relativeTo93 = areaVertBot.relativeTo;
                                            var cy60: Int;
                                            cy60 = relativeTo93.cy;
                                            var cy61: Float;
                                            cy61 = relativeTo93.cy;
                                            var yr31: Float;
                                            yr31 = relativeTo93.yr;
                                            var value153: Float;
                                            value153 = (cy61 + relativeTo93.yr) * 24.0;
                                            var hei16: Float;
                                            hei16 = relativeTo93.hei;
                                            value151 = value153 - relativeTo93.hei * 0.5 + areaVertBot.y;
                                        }
                                    }
                                    var o1Cy29: Int;
                                    o1Cy29 = o1.cy;
                                    var o1Cy30: Float;
                                    o1Cy30 = o1.cy;
                                    var o1Yr15: Float;
                                    o1Yr15 = o1.yr;
                                    var value154: Float;
                                    value154 = (o1Cy30 + o1.yr) * 24.0;
                                    var o1Hei23: Float;
                                    o1Hei23 = o1.hei;
                                    var value155: Float;
                                    value155 = value154 - o1.hei * 0.5;
                                    var o1Hei24: Float;
                                    o1Hei24 = o1.hei;
                                    var value156: Float;
                                    value156 = value155 - o1.hei * 0.5;
                                    var widPx24: Float;
                                    widPx24 = areaVertBot.widPx;
                                    flag17 = value151 >= value156 - areaVertBot.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag17 = false;
                                }
                                if (flag17) {
                                    var value157: Float;
                                    if (areaVertBot.relativeTo == null) {
                                        value157 = areaVertBot.y;
                                    } else {
                                        var relativeTo94: Entity;
                                        relativeTo94 = areaVertBot.relativeTo;
                                        if (areaVertBot.relativeTo.affects[0].length > 0) {
                                            var relativeTo95: Entity;
                                            relativeTo95 = areaVertBot.relativeTo;
                                            var cy62: Int;
                                            cy62 = relativeTo95.cy;
                                            var cy63: Float;
                                            cy63 = relativeTo95.cy;
                                            var yr32: Float;
                                            yr32 = relativeTo95.yr;
                                            var value158: Float;
                                            value158 = (cy63 + relativeTo95.yr) * 24.0;
                                            var relativeTo96: Entity;
                                            relativeTo96 = areaVertBot.relativeTo;
                                            value157 = value158 - areaVertBot.relativeTo.hei * 0.5 + areaVertBot.y;
                                        } else {
                                            var relativeTo97: Entity;
                                            relativeTo97 = areaVertBot.relativeTo;
                                            var cy64: Int;
                                            cy64 = relativeTo97.cy;
                                            var cy65: Float;
                                            cy65 = relativeTo97.cy;
                                            var yr33: Float;
                                            yr33 = relativeTo97.yr;
                                            var value159: Float;
                                            value159 = (cy65 + relativeTo97.yr) * 24.0;
                                            var hei17: Float;
                                            hei17 = relativeTo97.hei;
                                            value157 = value159 - relativeTo97.hei * 0.5 + areaVertBot.y;
                                        }
                                    }
                                    var o1Cy31: Int;
                                    o1Cy31 = o1.cy;
                                    var o1Cy32: Float;
                                    o1Cy32 = o1.cy;
                                    var o1Yr16: Float;
                                    o1Yr16 = o1.yr;
                                    var value160: Float;
                                    value160 = (o1Cy32 + o1.yr) * 24.0;
                                    var o1Hei25: Float;
                                    o1Hei25 = o1.hei;
                                    var value161: Float;
                                    value161 = value160 - o1.hei * 0.5;
                                    var o1Hei26: Float;
                                    o1Hei26 = o1.hei;
                                    var value162: Float;
                                    value162 = value161 + o1.hei * 0.5;
                                    var widPx25: Float;
                                    widPx25 = areaVertBot.widPx;
                                    flag15 = value157 < value162 + areaVertBot.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag15 = false;
                                }
                            } else {
                                var value163: Float;
                                if (areaVertBot.relativeTo == null) {
                                    value163 = areaVertBot.x;
                                } else {
                                    var relativeTo98: Entity;
                                    relativeTo98 = areaVertBot.relativeTo;
                                    var cx34: Int;
                                    cx34 = relativeTo98.cx;
                                    var cx35: Float;
                                    cx35 = relativeTo98.cx;
                                    var xr18: Float;
                                    xr18 = relativeTo98.xr;
                                    var value164: Float;
                                    value164 = (cx35 + relativeTo98.xr) * 24.0;
                                    var relativeTo99: Entity;
                                    relativeTo99 = areaVertBot.relativeTo;
                                    value163 = value164 + areaVertBot.x * areaVertBot.relativeTo.dir;
                                }
                                var o1Cx33: Int;
                                o1Cx33 = o1.cx;
                                var o1Cx34: Float;
                                o1Cx34 = o1.cx;
                                var o1Xr17: Float;
                                o1Xr17 = o1.xr;
                                var value165: Float;
                                value165 = (o1Cx34 + o1.xr) * 24.0;
                                var o1Radius23: Float;
                                o1Radius23 = o1.radius;
                                var value166: Float;
                                value166 = value165 - o1.radius;
                                var widPx26: Float;
                                widPx26 = areaVertBot.widPx;
                                var flag18: Bool;
                                if (value163 >= value166 - areaVertBot.widPx * 0.5) {
                                    var value167: Float;
                                    if (areaVertBot.relativeTo == null) {
                                        value167 = areaVertBot.x;
                                    } else {
                                        var relativeTo100: Entity;
                                        relativeTo100 = areaVertBot.relativeTo;
                                        var cx36: Int;
                                        cx36 = relativeTo100.cx;
                                        var cx37: Float;
                                        cx37 = relativeTo100.cx;
                                        var xr19: Float;
                                        xr19 = relativeTo100.xr;
                                        var value168: Float;
                                        value168 = (cx37 + relativeTo100.xr) * 24.0;
                                        var relativeTo101: Entity;
                                        relativeTo101 = areaVertBot.relativeTo;
                                        value167 = value168 + areaVertBot.x * areaVertBot.relativeTo.dir;
                                    }
                                    var o1Cx35: Int;
                                    o1Cx35 = o1.cx;
                                    var o1Cx36: Float;
                                    o1Cx36 = o1.cx;
                                    var o1Xr18: Float;
                                    o1Xr18 = o1.xr;
                                    var value169: Float;
                                    value169 = (o1Cx36 + o1.xr) * 24.0;
                                    var o1Radius24: Float;
                                    o1Radius24 = o1.radius;
                                    var value170: Float;
                                    value170 = value169 + o1.radius;
                                    var widPx27: Float;
                                    widPx27 = areaVertBot.widPx;
                                    flag18 = value167 < value170 + areaVertBot.widPx * 0.5;
                                } else {
                                    flag18 = false;
                                }
                                var flag19: Bool;
                                if (flag18) {
                                    var value171: Float;
                                    if (areaVertBot.relativeTo == null) {
                                        value171 = areaVertBot.y;
                                    } else {
                                        var relativeTo102: Entity;
                                        relativeTo102 = areaVertBot.relativeTo;
                                        if (areaVertBot.relativeTo.affects[0].length > 0) {
                                            var relativeTo103: Entity;
                                            relativeTo103 = areaVertBot.relativeTo;
                                            var cy66: Int;
                                            cy66 = relativeTo103.cy;
                                            var cy67: Float;
                                            cy67 = relativeTo103.cy;
                                            var yr34: Float;
                                            yr34 = relativeTo103.yr;
                                            var value172: Float;
                                            value172 = (cy67 + relativeTo103.yr) * 24.0;
                                            var relativeTo104: Entity;
                                            relativeTo104 = areaVertBot.relativeTo;
                                            value171 = value172 - areaVertBot.relativeTo.hei * 0.5 + areaVertBot.y;
                                        } else {
                                            var relativeTo105: Entity;
                                            relativeTo105 = areaVertBot.relativeTo;
                                            var cy68: Int;
                                            cy68 = relativeTo105.cy;
                                            var cy69: Float;
                                            cy69 = relativeTo105.cy;
                                            var yr35: Float;
                                            yr35 = relativeTo105.yr;
                                            var value173: Float;
                                            value173 = (cy69 + relativeTo105.yr) * 24.0;
                                            var hei18: Float;
                                            hei18 = relativeTo105.hei;
                                            value171 = value173 - relativeTo105.hei * 0.5 + areaVertBot.y;
                                        }
                                    }
                                    var o1Cy33: Int;
                                    o1Cy33 = o1.cy;
                                    var o1Cy34: Float;
                                    o1Cy34 = o1.cy;
                                    var o1Yr17: Float;
                                    o1Yr17 = o1.yr;
                                    var value174: Float;
                                    value174 = (o1Cy34 + o1.yr) * 24.0;
                                    var o1Hei27: Float;
                                    o1Hei27 = o1.hei;
                                    var value175: Float;
                                    value175 = value174 - o1.hei * 0.5;
                                    var o1Hei28: Float;
                                    o1Hei28 = o1.hei;
                                    var value176: Float;
                                    value176 = value175 - o1.hei * 0.5;
                                    var heiPx10: Float;
                                    heiPx10 = areaVertBot.heiPx;
                                    flag19 = value171 >= value176 - areaVertBot.heiPx * 0.5;
                                } else {
                                    flag19 = false;
                                }
                                if (flag19) {
                                    var value177: Float;
                                    if (areaVertBot.relativeTo == null) {
                                        value177 = areaVertBot.y;
                                    } else {
                                        var relativeTo106: Entity;
                                        relativeTo106 = areaVertBot.relativeTo;
                                        if (areaVertBot.relativeTo.affects[0].length > 0) {
                                            var relativeTo107: Entity;
                                            relativeTo107 = areaVertBot.relativeTo;
                                            var cy70: Int;
                                            cy70 = relativeTo107.cy;
                                            var cy71: Float;
                                            cy71 = relativeTo107.cy;
                                            var yr36: Float;
                                            yr36 = relativeTo107.yr;
                                            var value178: Float;
                                            value178 = (cy71 + relativeTo107.yr) * 24.0;
                                            var relativeTo108: Entity;
                                            relativeTo108 = areaVertBot.relativeTo;
                                            value177 = value178 - areaVertBot.relativeTo.hei * 0.5 + areaVertBot.y;
                                        } else {
                                            var relativeTo109: Entity;
                                            relativeTo109 = areaVertBot.relativeTo;
                                            var cy72: Int;
                                            cy72 = relativeTo109.cy;
                                            var cy73: Float;
                                            cy73 = relativeTo109.cy;
                                            var yr37: Float;
                                            yr37 = relativeTo109.yr;
                                            var value179: Float;
                                            value179 = (cy73 + relativeTo109.yr) * 24.0;
                                            var hei19: Float;
                                            hei19 = relativeTo109.hei;
                                            value177 = value179 - relativeTo109.hei * 0.5 + areaVertBot.y;
                                        }
                                    }
                                    var o1Cy35: Int;
                                    o1Cy35 = o1.cy;
                                    var o1Cy36: Float;
                                    o1Cy36 = o1.cy;
                                    var o1Yr18: Float;
                                    o1Yr18 = o1.yr;
                                    var value180: Float;
                                    value180 = (o1Cy36 + o1.yr) * 24.0;
                                    var o1Hei29: Float;
                                    o1Hei29 = o1.hei;
                                    var value181: Float;
                                    value181 = value180 - o1.hei * 0.5;
                                    var o1Hei30: Float;
                                    o1Hei30 = o1.hei;
                                    var value182: Float;
                                    value182 = value181 + o1.hei * 0.5;
                                    var heiPx11: Float;
                                    heiPx11 = areaVertBot.heiPx;
                                    flag15 = value177 < value182 + areaVertBot.heiPx * 0.5;
                                } else {
                                    flag15 = false;
                                }
                            }
                        } else {
                            if (areaVertBot.isCircle) {
                                var value183: Float;
                                if (areaVertBot.relativeTo == null) {
                                    value183 = areaVertBot.x;
                                } else {
                                    var relativeTo110: Entity;
                                    relativeTo110 = areaVertBot.relativeTo;
                                    var cx38: Int;
                                    cx38 = relativeTo110.cx;
                                    var cx39: Float;
                                    cx39 = relativeTo110.cx;
                                    var xr20: Float;
                                    xr20 = relativeTo110.xr;
                                    var value184: Float;
                                    value184 = cx39 + relativeTo110.xr;
                                    var relativeTo111: Entity;
                                    relativeTo111 = areaVertBot.relativeTo;
                                    value183 = value184 * 24.0 + areaVertBot.x * areaVertBot.relativeTo.dir;
                                }
                                var value185: Float;
                                if (areaVertBot.relativeTo == null) {
                                    value185 = areaVertBot.y;
                                } else {
                                    var relativeTo112: Entity;
                                    relativeTo112 = areaVertBot.relativeTo;
                                    if (areaVertBot.relativeTo.affects[0].length > 0) {
                                        var relativeTo113: Entity;
                                        relativeTo113 = areaVertBot.relativeTo;
                                        var cy74: Int;
                                        cy74 = relativeTo113.cy;
                                        var cy75: Float;
                                        cy75 = relativeTo113.cy;
                                        var yr38: Float;
                                        yr38 = relativeTo113.yr;
                                        var value186: Float;
                                        value186 = cy75 + relativeTo113.yr;
                                        var relativeTo114: Entity;
                                        relativeTo114 = areaVertBot.relativeTo;
                                        value185 = value186 * 24.0 - areaVertBot.relativeTo.hei * 0.5 + areaVertBot.y;
                                    } else {
                                        var relativeTo115: Entity;
                                        relativeTo115 = areaVertBot.relativeTo;
                                        var cy76: Int;
                                        cy76 = relativeTo115.cy;
                                        var cy77: Float;
                                        cy77 = relativeTo115.cy;
                                        var yr39: Float;
                                        yr39 = relativeTo115.yr;
                                        var value187: Float;
                                        value187 = cy77 + relativeTo115.yr;
                                        var hei20: Float;
                                        hei20 = relativeTo115.hei;
                                        value185 = value187 * 24.0 - relativeTo115.hei * 0.5 + areaVertBot.y;
                                    }
                                }
                                var o1Cx37: Int;
                                o1Cx37 = o1.cx;
                                var o1Cx38: Float;
                                o1Cx38 = o1.cx;
                                var o1Xr19: Float;
                                o1Xr19 = o1.xr;
                                var value188: Float;
                                value188 = (o1Cx38 + o1.xr) * 24.0;
                                var o1Cy37: Int;
                                o1Cy37 = o1.cy;
                                var o1Cy38: Float;
                                o1Cy38 = o1.cy;
                                var o1Yr19: Float;
                                o1Yr19 = o1.yr;
                                var value189: Float;
                                value189 = (o1Cy38 + o1.yr) * 24.0;
                                var o1Hei31: Float;
                                o1Hei31 = o1.hei;
                                var value190: Float;
                                value190 = value189 - o1.hei * 0.5;
                                var widPx28: Float;
                                widPx28 = areaVertBot.widPx;
                                var value191: Float;
                                value191 = areaVertBot.widPx / 24.0 * 24.0 * 0.5;
                                var o1Radius25: Float;
                                o1Radius25 = o1.radius;
                                var value192: Float;
                                value192 = value191 + o1.radius;
                                var widPx29: Float;
                                widPx29 = areaVertBot.widPx;
                                var value193: Float;
                                value193 = areaVertBot.widPx / 24.0;
                                var o1Radius26: Float;
                                o1Radius26 = o1.radius;
                                flag15 = (value183 - value188) * (value183 - value188) + (value185 - value190) * (value185 - value190) <= value192 * (value193 * 24.0 * 0.5 + o1.radius);
                            } else {
                                var value194: Float;
                                if (areaVertBot.relativeTo == null) {
                                    value194 = areaVertBot.x;
                                } else {
                                    var relativeTo116: Entity;
                                    relativeTo116 = areaVertBot.relativeTo;
                                    var cx40: Int;
                                    cx40 = relativeTo116.cx;
                                    var cx41: Float;
                                    cx41 = relativeTo116.cx;
                                    var xr21: Float;
                                    xr21 = relativeTo116.xr;
                                    var value195: Float;
                                    value195 = cx41 + relativeTo116.xr;
                                    var relativeTo117: Entity;
                                    relativeTo117 = areaVertBot.relativeTo;
                                    value194 = value195 * 24.0 + areaVertBot.x * areaVertBot.relativeTo.dir;
                                }
                                var o1Cx39: Int;
                                o1Cx39 = o1.cx;
                                var o1Cx40: Float;
                                o1Cx40 = o1.cx;
                                var o1Xr20: Float;
                                o1Xr20 = o1.xr;
                                var value196: Float;
                                value196 = (o1Cx40 + o1.xr) * 24.0;
                                var widPx30: Float;
                                widPx30 = areaVertBot.widPx;
                                var value197: Float;
                                value197 = value194 - areaVertBot.widPx * 0.5;
                                var o1Radius27: Float;
                                o1Radius27 = o1.radius;
                                var flag20: Bool;
                                if (value196 >= value197 - o1.radius * 0.75) {
                                    var value198: Float;
                                    if (areaVertBot.relativeTo == null) {
                                        value198 = areaVertBot.x;
                                    } else {
                                        var relativeTo118: Entity;
                                        relativeTo118 = areaVertBot.relativeTo;
                                        var cx42: Int;
                                        cx42 = relativeTo118.cx;
                                        var cx43: Float;
                                        cx43 = relativeTo118.cx;
                                        var xr22: Float;
                                        xr22 = relativeTo118.xr;
                                        var value199: Float;
                                        value199 = cx43 + relativeTo118.xr;
                                        var relativeTo119: Entity;
                                        relativeTo119 = areaVertBot.relativeTo;
                                        value198 = value199 * 24.0 + areaVertBot.x * areaVertBot.relativeTo.dir;
                                    }
                                    var o1Cx41: Int;
                                    o1Cx41 = o1.cx;
                                    var o1Cx42: Float;
                                    o1Cx42 = o1.cx;
                                    var o1Xr21: Float;
                                    o1Xr21 = o1.xr;
                                    var value200: Float;
                                    value200 = o1Cx42 + o1.xr;
                                    var widPx31: Float;
                                    widPx31 = areaVertBot.widPx;
                                    var value201: Float;
                                    value201 = value198 + areaVertBot.widPx * 0.5;
                                    var o1Radius28: Float;
                                    o1Radius28 = o1.radius;
                                    flag20 = value200 * 24.0 < value201 + o1.radius * 0.75;
                                } else {
                                    flag20 = false;
                                }
                                var flag21: Bool;
                                if (flag20) {
                                    var value202: Float;
                                    if (areaVertBot.relativeTo == null) {
                                        value202 = areaVertBot.y;
                                    } else {
                                        var relativeTo120: Entity;
                                        relativeTo120 = areaVertBot.relativeTo;
                                        if (areaVertBot.relativeTo.affects[0].length > 0) {
                                            var relativeTo121: Entity;
                                            relativeTo121 = areaVertBot.relativeTo;
                                            var cy78: Int;
                                            cy78 = relativeTo121.cy;
                                            var cy79: Float;
                                            cy79 = relativeTo121.cy;
                                            var yr40: Float;
                                            yr40 = relativeTo121.yr;
                                            var value203: Float;
                                            value203 = cy79 + relativeTo121.yr;
                                            var relativeTo122: Entity;
                                            relativeTo122 = areaVertBot.relativeTo;
                                            value202 = value203 * 24.0 - areaVertBot.relativeTo.hei * 0.5 + areaVertBot.y;
                                        } else {
                                            var relativeTo123: Entity;
                                            relativeTo123 = areaVertBot.relativeTo;
                                            var cy80: Int;
                                            cy80 = relativeTo123.cy;
                                            var cy81: Float;
                                            cy81 = relativeTo123.cy;
                                            var yr41: Float;
                                            yr41 = relativeTo123.yr;
                                            var value204: Float;
                                            value204 = cy81 + relativeTo123.yr;
                                            var hei21: Float;
                                            hei21 = relativeTo123.hei;
                                            value202 = value204 * 24.0 - relativeTo123.hei * 0.5 + areaVertBot.y;
                                        }
                                    }
                                    var o1Cy39: Int;
                                    o1Cy39 = o1.cy;
                                    var o1Cy40: Float;
                                    o1Cy40 = o1.cy;
                                    var o1Yr20: Float;
                                    o1Yr20 = o1.yr;
                                    var value205: Float;
                                    value205 = (o1Cy40 + o1.yr) * 24.0;
                                    var o1Hei32: Float;
                                    o1Hei32 = o1.hei;
                                    var value206: Float;
                                    value206 = value205 - o1.hei * 0.5;
                                    var heiPx12: Float;
                                    heiPx12 = areaVertBot.heiPx;
                                    var value207: Float;
                                    value207 = value202 - areaVertBot.heiPx * 0.5;
                                    var o1Radius29: Float;
                                    o1Radius29 = o1.radius;
                                    flag21 = value206 >= value207 - o1.radius * 0.75;
                                } else {
                                    flag21 = false;
                                }
                                if (flag21) {
                                    var value208: Float;
                                    if (areaVertBot.relativeTo == null) {
                                        value208 = areaVertBot.y;
                                    } else {
                                        var relativeTo124: Entity;
                                        relativeTo124 = areaVertBot.relativeTo;
                                        if (areaVertBot.relativeTo.affects[0].length > 0) {
                                            var relativeTo125: Entity;
                                            relativeTo125 = areaVertBot.relativeTo;
                                            var cy82: Int;
                                            cy82 = relativeTo125.cy;
                                            var cy83: Float;
                                            cy83 = relativeTo125.cy;
                                            var yr42: Float;
                                            yr42 = relativeTo125.yr;
                                            var value209: Float;
                                            value209 = cy83 + relativeTo125.yr;
                                            var relativeTo126: Entity;
                                            relativeTo126 = areaVertBot.relativeTo;
                                            value208 = value209 * 24.0 - areaVertBot.relativeTo.hei * 0.5 + areaVertBot.y;
                                        } else {
                                            var relativeTo127: Entity;
                                            relativeTo127 = areaVertBot.relativeTo;
                                            var cy84: Int;
                                            cy84 = relativeTo127.cy;
                                            var cy85: Float;
                                            cy85 = relativeTo127.cy;
                                            var yr43: Float;
                                            yr43 = relativeTo127.yr;
                                            var value210: Float;
                                            value210 = cy85 + relativeTo127.yr;
                                            var hei22: Float;
                                            hei22 = relativeTo127.hei;
                                            value208 = value210 * 24.0 - relativeTo127.hei * 0.5 + areaVertBot.y;
                                        }
                                    }
                                    var o1Cy41: Int;
                                    o1Cy41 = o1.cy;
                                    var o1Cy42: Float;
                                    o1Cy42 = o1.cy;
                                    var o1Yr21: Float;
                                    o1Yr21 = o1.yr;
                                    var value211: Float;
                                    value211 = (o1Cy42 + o1.yr) * 24.0;
                                    var o1Hei33: Float;
                                    o1Hei33 = o1.hei;
                                    var value212: Float;
                                    value212 = value211 - o1.hei * 0.5;
                                    var heiPx13: Float;
                                    heiPx13 = areaVertBot.heiPx;
                                    var value213: Float;
                                    value213 = value208 + areaVertBot.heiPx * 0.5;
                                    var o1Radius30: Float;
                                    o1Radius30 = o1.radius;
                                    flag15 = value212 < value213 + o1.radius * 0.75;
                                } else {
                                    flag15 = false;
                                }
                            }
                        }
                    } else {
                        flag15 = false;
                    }
                } else {
                    flag15 = false;
                }
                if (flag15 && o1.canBeHitBy(this) && o1.canBeDetected() && o1.get_pf() != null && o1.get_pf() != super.get_pf()) {
                    var oldSkill6: OldSkill;
                    oldSkill6 = super.getOldSkill("ccBot");
                    oldSkill6.prepare(null);
                    break;
                }
            }
        }
    }

    public override function disposeGfx(): Void {
        super.disposeGfx();
        if (this.atkFx != null) {
            this.atkFx.kill();
            this.atkFx = null;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Lancer.__eclids;
    }
}
