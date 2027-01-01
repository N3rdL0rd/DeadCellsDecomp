// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.Platform;
import level.Room;
import libs.heaps.HParticle;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.SpriteLib;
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
        tool.EntityHelper.EntityInit.spawn(e);
    }

    public function getKind(): String {
        return "Lancer";
    }

    public function getLib(): SpriteLib {
        return Assets.lib.get("atlas/lancer.atlas");
    }

    public function getNormalMap(): h3d.mat.Texture {
        return ImageExtender.toNormalMap(hxd.Res.atlas.lancer_n);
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
                    var belowCy: Int = this.cy + 1;
                    if (levelMap2.hasColl(cx2, belowCy) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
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
                    var belowCy: Int = this.cy + 1;
                    if (levelMap2.hasColl(cx2, belowCy) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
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
            var tooFar: Bool = flag && (this.dx < 0.0 ? -this.dx : this.dx) >= 0.03;
            if (tooFar && !this.isUnconscious() && !this.moveBlocked()) {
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
        var r: Data.Mob_skill = super.getOldSkillInfos("cc1");
        var announced=false;
        var atk: OldSkill = super.createOldSkill("cc1", null);
        atk.setTimers(r.charge, r.coolDown, null);
        atk.hitFrame = r.hitFrame * 2;
        atk.useSoundsFromMob(r);
        atk.dynOnChargeStart = () -> {
        this.spr.get_anim().play("atkLoad", null, null).loop(null);
        atk.playChargeSfx(null, null);
        announced = false;
        return;
    };
        atk.dynOnCharging = function(r2: Float): Void {
            var announced3: Bool = announced;
            if (!announced3) {
                var chargeF2: Float = atk.chargeF;
                var framesToSec: Float = (chargeF2 > 0.0 ? atk.framesToSec(atk.chargeF) : 0.0);
                if (framesToSec <= Const.value0("MobAttackAnnounce")) {
                    announced = true;
                    this._level.fx.attackAnnounce(this);
                }
            }
        };
        atk.dynOnAttackAnim = function(): Void {
            this.spr.get_anim().play("atk", null, null);
            var fx2: Fx = this._level.fx;
            var cellX: Float = this.cx + this.xr;
            var cellY: Float = this.cy + this.yr;
            var dir: Int = this.dir;
            var castSpeed: Float = atk.getCastSpeed();
            this.atkFx = fx2.playEnmAnimTop("lancerFxAtk", cellX * 24.0, cellY * 24.0, dir, cast 1, castSpeed, null);
        };
        atk.dynOnExecute = function(r2: Float): Void {
            atk.playReleaseSfx(null, null);
            var bumpCCHor: Float = this.dir * this.bumpCCHor;
            var life: Int = this.life;
            if (life > 0 && !this.destroyed) {
                var signBumpCCHor: Int = (bumpCCHor > 0.0 ? 1 : -1);
                var value5: Float = 0.5 + (this.dx + this.bdx + (bumpCCHor < 0.0 ? -bumpCCHor : bumpCCHor)) * 5.0;
                var absDiff: Float;
                if (this.get_pf() == null) {
                    absDiff = 0.0;
                } else {
                    var cellX: Float = this.cx + this.xr;
                    var left: Int;
                    if (signBumpCCHor == -1) {
                        left = this.get_pf().left;
                    } else {
                        var pf: Platform = this.get_pf();
                        left = pf.left + pf.wid - 1 + 1;
                    }
                    var diff: Float = cellX - left;
                    absDiff = (diff < 0.0 ? -diff : diff);
                }
                if (value5 < absDiff) {
                    this.bump(bumpCCHor, 0.0, true);
                }
            }
            this.lockAiS(r.lockAiAfter);
            var o: tool.Team.TeamIterator;
            if (this._team == null) {
                o = null;
            } else {
                var team: tool.Team = this._team;
                o = team.opponentsIterator.reset(team);
            }
            while (o.hasNext()) {
                var o: Entity = o.next();
                var areaHor2: tool.Area = this.areaHor;
                var flag: Bool;
                if (o.life <= 0 || o.destroyed) {
                    flag = false;
                } else {
                    if (o.useRectHitbox) {
                        if (areaHor2.isCircle) {
                            var value9: Float;
                            if (areaHor2.relativeTo == null) {
                                value9 = areaHor2.x;
                            } else {
                                var relativeTo2: Entity = areaHor2.relativeTo;
                                value9 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                            }
                            var flag2: Bool;
                            if (value9 >= (o.cx + o.xr) * 24.0 - o.radius - areaHor2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var value10: Float;
                                if (areaHor2.relativeTo == null) {
                                    value10 = areaHor2.x;
                                } else {
                                    var relativeTo3: Entity = areaHor2.relativeTo;
                                    value10 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                                }
                                flag2 = value10 < (o.cx + o.xr) * 24.0 + o.radius + areaHor2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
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
                                flag3 = value11 >= (o.cy + o.yr) * 24.0 - o.hei * 0.5 - o.hei * 0.5 - areaHor2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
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
                                flag = value12 < (o.cy + o.yr) * 24.0 - o.hei * 0.5 + o.hei * 0.5 + areaHor2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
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
                            if (value14 >= (o.cx + o.xr) * 24.0 - o.radius - areaHor2.widPx * 0.5) {
                                var value15: Float;
                                if (areaHor2.relativeTo == null) {
                                    value15 = areaHor2.x;
                                } else {
                                    var relativeTo9: Entity = areaHor2.relativeTo;
                                    value15 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                                }
                                flag4 = value15 < (o.cx + o.xr) * 24.0 + o.radius + areaHor2.widPx * 0.5;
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
                                flag5 = value16 >= (o.cy + o.yr) * 24.0 - o.hei * 0.5 - o.hei * 0.5 - areaHor2.heiPx * 0.5;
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
                                flag = value17 < (o.cy + o.yr) * 24.0 - o.hei * 0.5 + o.hei * 0.5 + areaHor2.heiPx * 0.5;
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
                            var oX: Float = (o.cx + o.xr) * 24.0;
                            var oCenterY: Float = (o.cy + o.yr) * 24.0 - o.hei * 0.5;
                            flag = (value18 - oX) * (value18 - oX) + (value19 - oCenterY) * (value19 - oCenterY) <= (areaHor2.widPx / 24.0 * 24.0 * 0.5 + o.radius) * (areaHor2.widPx / 24.0 * 24.0 * 0.5 + o.radius);
                        } else {
                            var value22: Float;
                            if (areaHor2.relativeTo == null) {
                                value22 = areaHor2.x;
                            } else {
                                var relativeTo17: Entity = areaHor2.relativeTo;
                                value22 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                            }
                            var flag6: Bool;
                            if ((o.cx + o.xr) * 24.0 >= value22 - areaHor2.widPx * 0.5 - o.radius * 0.75) {
                                var value23: Float;
                                if (areaHor2.relativeTo == null) {
                                    value23 = areaHor2.x;
                                } else {
                                    var relativeTo18: Entity = areaHor2.relativeTo;
                                    value23 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                                }
                                flag6 = (o.cx + o.xr) * 24.0 < value23 + areaHor2.widPx * 0.5 + o.radius * 0.75;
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
                                flag7 = (o.cy + o.yr) * 24.0 - o.hei * 0.5 >= value24 - areaHor2.heiPx * 0.5 - o.radius * 0.75;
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
                                flag = (o.cy + o.yr) * 24.0 - o.hei * 0.5 < value25 + areaHor2.heiPx * 0.5 + o.radius * 0.75;
                            } else {
                                flag = false;
                            }
                        }
                    }
                }
                if (flag) {
                    tool.atk.AttackUtils.createFromMobAndHit(this, r.power, null, o);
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
                var cx: Int = Std.int(e2 / 24);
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
                var cy: Int = Std.int(value30 / 24.0);
                if (levelMap.hasCollEq(cx, cy, 225, 1)) {
                    if (info == null) {
                        var info2: { var e: Int; var s: Int; } = { s: e2, e: 0 };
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
                var fx: Float = item.s - 4;
                var tx: Float = item.e + 4;
                var this3: en.mob.Lancer = this;
                var areaHor7: tool.Area = this3.areaHor;
                fx2.lancerGoThroughWall(fx, tx, value31, this3.areaHor.heiPx * 0.25, this.dir);
            }
            this.getOldSkill("cc2").prepare(null);
        };
        atk.dynOnInterrupt = function(r: Float) {
        if (this.atkFx != null) {
            this.atkFx.kill();
            this.atkFx = null;
        }
    };
        var inf: Data.Mob_skill = super.getOldSkillInfos("cc2");
        var atk1: OldSkill = super.createOldSkill("cc2", null);
        atk1.setTimers(inf.charge, inf.coolDown, null);
        atk1.hitFrame = inf.hitFrame * 2;
        atk1.useSoundsFromMob(inf);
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
        atk1.dynOnExecute = (r) -> {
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
        var bumpCCHor: Float = this.dir * this.bumpCCHor;
        var life: Int = this.life;
        if (life > 0 && !this.destroyed) {
            var signBumpCCHor: Int = (bumpCCHor > 0.0 ? 1 : -1);
            var value34: Float = 0.5 + (this.dx + this.bdx + (bumpCCHor < 0.0 ? -bumpCCHor : bumpCCHor)) * 5.0;
            var absDiff: Float;
            if (this.get_pf() == null) {
                absDiff = 0.0;
            } else {
                var cellX: Float = this.cx + this.xr;
                var left2: Int;
                if (signBumpCCHor == -1) {
                    left2 = this.get_pf().left;
                } else {
                    pf = this.get_pf();
                    left2 = pf.left + pf.wid - 1 + 1;
                }
                var diff: Float = cellX - left2;
                absDiff = (diff < 0.0 ? -diff : diff);
            }
            if (value34 < absDiff) {
                this.bump(bumpCCHor, 0.0, true);
            }
        }
        this.lockAiS(inf.lockAiAfter);
        if (this._team == null) {
            o = null;
        } else {
            var team3: tool.Team = this._team;
            o = team3.opponentsIterator.reset(team3);
        }
        while (o.hasNext()) {
            var o: Entity = o.next();
            var areaHor2: tool.Area = this.areaHor;
            var flag: Bool;
            if (o.life <= 0 || o.destroyed) {
                flag = false;
            } else {
                if (o.useRectHitbox) {
                    if (areaHor2.isCircle) {
                        var value9: Float;
                        if (areaHor2.relativeTo == null) {
                            value9 = areaHor2.x;
                        } else {
                            var relativeTo2: Entity = areaHor2.relativeTo;
                            value9 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                        }
                        var flag2: Bool;
                        if (value9 >= (o.cx + o.xr) * 24.0 - o.radius - areaHor2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            var value10: Float;
                            if (areaHor2.relativeTo == null) {
                                value10 = areaHor2.x;
                            } else {
                                var relativeTo3: Entity = areaHor2.relativeTo;
                                value10 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                            }
                            flag2 = value10 < (o.cx + o.xr) * 24.0 + o.radius + areaHor2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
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
                            flag3 = value11 >= (o.cy + o.yr) * 24.0 - o.hei * 0.5 - o.hei * 0.5 - areaHor2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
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
                            flag = value12 < (o.cy + o.yr) * 24.0 - o.hei * 0.5 + o.hei * 0.5 + areaHor2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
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
                        if (value14 >= (o.cx + o.xr) * 24.0 - o.radius - areaHor2.widPx * 0.5) {
                            var value15: Float;
                            if (areaHor2.relativeTo == null) {
                                value15 = areaHor2.x;
                            } else {
                                var relativeTo9: Entity = areaHor2.relativeTo;
                                value15 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                            }
                            flag4 = value15 < (o.cx + o.xr) * 24.0 + o.radius + areaHor2.widPx * 0.5;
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
                            flag5 = value16 >= (o.cy + o.yr) * 24.0 - o.hei * 0.5 - o.hei * 0.5 - areaHor2.heiPx * 0.5;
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
                            flag = value17 < (o.cy + o.yr) * 24.0 - o.hei * 0.5 + o.hei * 0.5 + areaHor2.heiPx * 0.5;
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
                        var oX: Float = (o.cx + o.xr) * 24.0;
                        var oCenterY: Float = (o.cy + o.yr) * 24.0 - o.hei * 0.5;
                        flag = (value18 - oX) * (value18 - oX) + (value19 - oCenterY) * (value19 - oCenterY) <= (areaHor2.widPx / 24.0 * 24.0 * 0.5 + o.radius) * (areaHor2.widPx / 24.0 * 24.0 * 0.5 + o.radius);
                    } else {
                        var value22: Float;
                        if (areaHor2.relativeTo == null) {
                            value22 = areaHor2.x;
                        } else {
                            var relativeTo17: Entity = areaHor2.relativeTo;
                            value22 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                        }
                        var flag6: Bool;
                        if ((o.cx + o.xr) * 24.0 >= value22 - areaHor2.widPx * 0.5 - o.radius * 0.75) {
                            var value23: Float;
                            if (areaHor2.relativeTo == null) {
                                value23 = areaHor2.x;
                            } else {
                                var relativeTo18: Entity = areaHor2.relativeTo;
                                value23 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                            }
                            flag6 = (o.cx + o.xr) * 24.0 < value23 + areaHor2.widPx * 0.5 + o.radius * 0.75;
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
                            flag7 = (o.cy + o.yr) * 24.0 - o.hei * 0.5 >= value24 - areaHor2.heiPx * 0.5 - o.radius * 0.75;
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
                            flag = (o.cy + o.yr) * 24.0 - o.hei * 0.5 < value25 + areaHor2.heiPx * 0.5 + o.radius * 0.75;
                        } else {
                            flag = false;
                        }
                    }
                }
            }
            if (flag) {
                tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, o);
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
        var inf2: Data.Mob_skill = super.getOldSkillInfos("cc3");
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
        var cellX: Float = this.cx + this.xr;
        var cellY: Float = this.cy + this.yr;
        var dir: Int = this.dir;
        var castSpeed: Float = atk2.getCastSpeed();
        this.atkFx = fx2.playEnmAnimTop("lancerFxAtk", cellX * 24.0, cellY * 24.0, dir, cast 1, castSpeed, null);
        return;
    };
        atk2.dynOnExecute = (r) -> {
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
        var bumpCCHor: Float = this.dir * this.bumpCCHor;
        var life: Int = this.life;
        if (life > 0 && !this.destroyed) {
            var signBumpCCHor: Int = (bumpCCHor > 0.0 ? 1 : -1);
            var value37: Float = 0.5 + (this.dx + this.bdx + (bumpCCHor < 0.0 ? -bumpCCHor : bumpCCHor)) * 5.0;
            var absDiff: Float;
            if (this.get_pf() == null) {
                absDiff = 0.0;
            } else {
                var cellX: Float = this.cx + this.xr;
                var left3: Int;
                if (signBumpCCHor == -1) {
                    left3 = this.get_pf().left;
                } else {
                    pf = this.get_pf();
                    left3 = pf.left + pf.wid - 1 + 1;
                }
                var diff: Float = cellX - left3;
                absDiff = (diff < 0.0 ? -diff : diff);
            }
            if (value37 < absDiff) {
                this.bump(bumpCCHor, 0.0, true);
            }
        }
        if (this._team == null) {
            o = null;
        } else {
            var team4: tool.Team = this._team;
            o = team4.opponentsIterator.reset(team4);
        }
        while (o.hasNext()) {
            var o: Entity = o.next();
            var areaHor2: tool.Area = this.areaHor;
            var flag: Bool;
            if (o.life <= 0 || o.destroyed) {
                flag = false;
            } else {
                if (o.useRectHitbox) {
                    if (areaHor2.isCircle) {
                        var value9: Float;
                        if (areaHor2.relativeTo == null) {
                            value9 = areaHor2.x;
                        } else {
                            var relativeTo2: Entity = areaHor2.relativeTo;
                            value9 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                        }
                        var flag2: Bool;
                        if (value9 >= (o.cx + o.xr) * 24.0 - o.radius - areaHor2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            var value10: Float;
                            if (areaHor2.relativeTo == null) {
                                value10 = areaHor2.x;
                            } else {
                                var relativeTo3: Entity = areaHor2.relativeTo;
                                value10 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                            }
                            flag2 = value10 < (o.cx + o.xr) * 24.0 + o.radius + areaHor2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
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
                            flag3 = value11 >= (o.cy + o.yr) * 24.0 - o.hei * 0.5 - o.hei * 0.5 - areaHor2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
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
                            flag = value12 < (o.cy + o.yr) * 24.0 - o.hei * 0.5 + o.hei * 0.5 + areaHor2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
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
                        if (value14 >= (o.cx + o.xr) * 24.0 - o.radius - areaHor2.widPx * 0.5) {
                            var value15: Float;
                            if (areaHor2.relativeTo == null) {
                                value15 = areaHor2.x;
                            } else {
                                var relativeTo9: Entity = areaHor2.relativeTo;
                                value15 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                            }
                            flag4 = value15 < (o.cx + o.xr) * 24.0 + o.radius + areaHor2.widPx * 0.5;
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
                            flag5 = value16 >= (o.cy + o.yr) * 24.0 - o.hei * 0.5 - o.hei * 0.5 - areaHor2.heiPx * 0.5;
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
                            flag = value17 < (o.cy + o.yr) * 24.0 - o.hei * 0.5 + o.hei * 0.5 + areaHor2.heiPx * 0.5;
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
                        var oX: Float = (o.cx + o.xr) * 24.0;
                        var oCenterY: Float = (o.cy + o.yr) * 24.0 - o.hei * 0.5;
                        flag = (value18 - oX) * (value18 - oX) + (value19 - oCenterY) * (value19 - oCenterY) <= (areaHor2.widPx / 24.0 * 24.0 * 0.5 + o.radius) * (areaHor2.widPx / 24.0 * 24.0 * 0.5 + o.radius);
                    } else {
                        var value22: Float;
                        if (areaHor2.relativeTo == null) {
                            value22 = areaHor2.x;
                        } else {
                            var relativeTo17: Entity = areaHor2.relativeTo;
                            value22 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                        }
                        var flag6: Bool;
                        if ((o.cx + o.xr) * 24.0 >= value22 - areaHor2.widPx * 0.5 - o.radius * 0.75) {
                            var value23: Float;
                            if (areaHor2.relativeTo == null) {
                                value23 = areaHor2.x;
                            } else {
                                var relativeTo18: Entity = areaHor2.relativeTo;
                                value23 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                            }
                            flag6 = (o.cx + o.xr) * 24.0 < value23 + areaHor2.widPx * 0.5 + o.radius * 0.75;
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
                            flag7 = (o.cy + o.yr) * 24.0 - o.hei * 0.5 >= value24 - areaHor2.heiPx * 0.5 - o.radius * 0.75;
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
                            flag = (o.cy + o.yr) * 24.0 - o.hei * 0.5 < value25 + areaHor2.heiPx * 0.5 + o.radius * 0.75;
                        } else {
                            flag = false;
                        }
                    }
                }
            }
            if (flag) {
                tool.atk.AttackUtils.createFromMobAndHit(this, inf2.power, null, o);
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
            var cy: Int = Std.int(value42 / 24.0);
            if (levelMap.hasCollEq(e2, cy, 225, 1)) {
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
            var tx = item2.e + 4;
            var this5: en.mob.Lancer = this;
            areaHor7 = this5.areaHor;
            fx2.lancerGoThroughWall(level2, tx, value43, this5.areaHor.heiPx * 0.25, this.dir);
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
        var inf3: Data.Mob_skill = super.getOldSkillInfos("ccTop");
        var atk3: OldSkill = super.createOldSkill("ccTop", null);
        var announced4=false;
        atk3.setTimers(inf3.charge, inf3.coolDown, null);
        atk3.hitFrame = inf3.hitFrame * 2;
        atk3.useSoundsFromMob(inf3);
        atk3.dynOnChargeStart = () -> {
        this.spr.get_anim().play("atkUpLoad", null, null).loop(null);
        atk3.playChargeSfx(null, null);
        announced4 = false;
        return;
    };
        atk3.dynOnCharging = (atk) -> {
        var framesToSec2: Float;
        var value44: Array<Dynamic>;
        var value45: Float;
        var value46: Float;
        var relativeTo3: Entity;
        var relativeTo4: Entity;
        var announced3: Bool = announced4;
        if (!announced3) {
            var chargeF2: Float = atk3.chargeF;
            if (chargeF2 > 0.0) {
                framesToSec2 = atk3.framesToSec(atk3.chargeF);
            } else {
                framesToSec2 = 0.0;
            }
            if (framesToSec2 <= Const.value0("MobAttackAnnounce")) {
                announced4 = true;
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
        var cellX: Float = this.cx + this.xr;
        var cellY: Float = this.cy + this.yr;
        var dir: Int = this.dir;
        var castSpeed: Float = atk3.getCastSpeed();
        this.atkFx = fx2.playEnmAnim("lancerFxAtkUp", cellX * 24.0, cellY * 24.0, dir, cast 1, castSpeed, null);
        this.spr.get_anim().play("atkUp", null, null);
        return;
    };
        atk3.dynOnChargeComplete = function(): Void { atk3.playReleaseSfx(null, null); };
        atk3.dynOnExecute = (r) -> {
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
            var o: Entity = o.next();
            var areaVertUp2: tool.Area = this.areaVertUp;
            var flag: Bool;
            if (o.life <= 0 || o.destroyed) {
                flag = false;
            } else {
                if (o.useRectHitbox) {
                    if (areaVertUp2.isCircle) {
                        var value9: Float;
                        if (areaVertUp2.relativeTo == null) {
                            value9 = areaVertUp2.x;
                        } else {
                            var relativeTo2: Entity = areaVertUp2.relativeTo;
                            value9 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                        }
                        var flag2: Bool;
                        if (value9 >= (o.cx + o.xr) * 24.0 - o.radius - areaVertUp2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            var value10: Float;
                            if (areaVertUp2.relativeTo == null) {
                                value10 = areaVertUp2.x;
                            } else {
                                var relativeTo3: Entity = areaVertUp2.relativeTo;
                                value10 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                            }
                            flag2 = value10 < (o.cx + o.xr) * 24.0 + o.radius + areaVertUp2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag2 = false;
                        }
                        var flag3: Bool;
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
                            flag3 = value11 >= (o.cy + o.yr) * 24.0 - o.hei * 0.5 - o.hei * 0.5 - areaVertUp2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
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
                            flag = value12 < (o.cy + o.yr) * 24.0 - o.hei * 0.5 + o.hei * 0.5 + areaVertUp2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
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
                        if (value14 >= (o.cx + o.xr) * 24.0 - o.radius - areaVertUp2.widPx * 0.5) {
                            var value15: Float;
                            if (areaVertUp2.relativeTo == null) {
                                value15 = areaVertUp2.x;
                            } else {
                                var relativeTo9: Entity = areaVertUp2.relativeTo;
                                value15 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                            }
                            flag4 = value15 < (o.cx + o.xr) * 24.0 + o.radius + areaVertUp2.widPx * 0.5;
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
                            flag5 = value16 >= (o.cy + o.yr) * 24.0 - o.hei * 0.5 - o.hei * 0.5 - areaVertUp2.heiPx * 0.5;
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
                            flag = value17 < (o.cy + o.yr) * 24.0 - o.hei * 0.5 + o.hei * 0.5 + areaVertUp2.heiPx * 0.5;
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
                        var oX: Float = (o.cx + o.xr) * 24.0;
                        var oCenterY: Float = (o.cy + o.yr) * 24.0 - o.hei * 0.5;
                        flag = (value18 - oX) * (value18 - oX) + (value19 - oCenterY) * (value19 - oCenterY) <= (areaVertUp2.widPx / 24.0 * 24.0 * 0.5 + o.radius) * (areaVertUp2.widPx / 24.0 * 24.0 * 0.5 + o.radius);
                    } else {
                        var value22: Float;
                        if (areaVertUp2.relativeTo == null) {
                            value22 = areaVertUp2.x;
                        } else {
                            var relativeTo17: Entity = areaVertUp2.relativeTo;
                            value22 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                        }
                        var flag6: Bool;
                        if ((o.cx + o.xr) * 24.0 >= value22 - areaVertUp2.widPx * 0.5 - o.radius * 0.75) {
                            var value23: Float;
                            if (areaVertUp2.relativeTo == null) {
                                value23 = areaVertUp2.x;
                            } else {
                                var relativeTo18: Entity = areaVertUp2.relativeTo;
                                value23 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                            }
                            flag6 = (o.cx + o.xr) * 24.0 < value23 + areaVertUp2.widPx * 0.5 + o.radius * 0.75;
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
                            flag7 = (o.cy + o.yr) * 24.0 - o.hei * 0.5 >= value24 - areaVertUp2.heiPx * 0.5 - o.radius * 0.75;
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
                            flag = (o.cy + o.yr) * 24.0 - o.hei * 0.5 < value25 + areaVertUp2.heiPx * 0.5 + o.radius * 0.75;
                        } else {
                            flag = false;
                        }
                    }
                }
            }
            if (flag) {
                var ad: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf3.power, null);
                ad.addTag(7);
                tool.atk.AttackUtils.hit(ad, o);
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
        var inf4: Data.Mob_skill = super.getOldSkillInfos("ccBot");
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
            if (framesToSec2 <= Const.value0("MobAttackAnnounce")) {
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
        var cellX: Float = this.cx + this.xr;
        var cellY: Float = this.cy + this.yr;
        var dir: Int = this.dir;
        var castSpeed: Float = atk4.getCastSpeed();
        this.atkFx = fx2.playEnmAnim("lancerFxAtkBot", cellX * 24.0, cellY * 24.0, dir, cast 1, castSpeed, null);
        this.spr.get_anim().play("atkBot", null, null);
        return;
    };
        atk4.dynOnChargeComplete = function(): Void { atk4.playReleaseSfx(null, null); };
        atk4.dynOnExecute = (r) -> {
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
            var o: Entity = o.next();
            var areaVertBot2: tool.Area = this.areaVertBot;
            var flag: Bool;
            if (o.life <= 0 || o.destroyed) {
                flag = false;
            } else {
                if (o.useRectHitbox) {
                    if (areaVertBot2.isCircle) {
                        var value9: Float;
                        if (areaVertBot2.relativeTo == null) {
                            value9 = areaVertBot2.x;
                        } else {
                            var relativeTo2: Entity = areaVertBot2.relativeTo;
                            value9 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + areaVertBot2.x * areaVertBot2.relativeTo.dir;
                        }
                        var flag2: Bool;
                        if (value9 >= (o.cx + o.xr) * 24.0 - o.radius - areaVertBot2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            var value10: Float;
                            if (areaVertBot2.relativeTo == null) {
                                value10 = areaVertBot2.x;
                            } else {
                                var relativeTo3: Entity = areaVertBot2.relativeTo;
                                value10 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + areaVertBot2.x * areaVertBot2.relativeTo.dir;
                            }
                            flag2 = value10 < (o.cx + o.xr) * 24.0 + o.radius + areaVertBot2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag2 = false;
                        }
                        var flag3: Bool;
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
                            flag3 = value11 >= (o.cy + o.yr) * 24.0 - o.hei * 0.5 - o.hei * 0.5 - areaVertBot2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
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
                            flag = value12 < (o.cy + o.yr) * 24.0 - o.hei * 0.5 + o.hei * 0.5 + areaVertBot2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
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
                        if (value14 >= (o.cx + o.xr) * 24.0 - o.radius - areaVertBot2.widPx * 0.5) {
                            var value15: Float;
                            if (areaVertBot2.relativeTo == null) {
                                value15 = areaVertBot2.x;
                            } else {
                                var relativeTo9: Entity = areaVertBot2.relativeTo;
                                value15 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + areaVertBot2.x * areaVertBot2.relativeTo.dir;
                            }
                            flag4 = value15 < (o.cx + o.xr) * 24.0 + o.radius + areaVertBot2.widPx * 0.5;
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
                            flag5 = value16 >= (o.cy + o.yr) * 24.0 - o.hei * 0.5 - o.hei * 0.5 - areaVertBot2.heiPx * 0.5;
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
                            flag = value17 < (o.cy + o.yr) * 24.0 - o.hei * 0.5 + o.hei * 0.5 + areaVertBot2.heiPx * 0.5;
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
                        var oX: Float = (o.cx + o.xr) * 24.0;
                        var oCenterY: Float = (o.cy + o.yr) * 24.0 - o.hei * 0.5;
                        flag = (value18 - oX) * (value18 - oX) + (value19 - oCenterY) * (value19 - oCenterY) <= (areaVertBot2.widPx / 24.0 * 24.0 * 0.5 + o.radius) * (areaVertBot2.widPx / 24.0 * 24.0 * 0.5 + o.radius);
                    } else {
                        var value22: Float;
                        if (areaVertBot2.relativeTo == null) {
                            value22 = areaVertBot2.x;
                        } else {
                            var relativeTo17: Entity = areaVertBot2.relativeTo;
                            value22 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + areaVertBot2.x * areaVertBot2.relativeTo.dir;
                        }
                        var flag6: Bool;
                        if ((o.cx + o.xr) * 24.0 >= value22 - areaVertBot2.widPx * 0.5 - o.radius * 0.75) {
                            var value23: Float;
                            if (areaVertBot2.relativeTo == null) {
                                value23 = areaVertBot2.x;
                            } else {
                                var relativeTo18: Entity = areaVertBot2.relativeTo;
                                value23 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + areaVertBot2.x * areaVertBot2.relativeTo.dir;
                            }
                            flag6 = (o.cx + o.xr) * 24.0 < value23 + areaVertBot2.widPx * 0.5 + o.radius * 0.75;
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
                            flag7 = (o.cy + o.yr) * 24.0 - o.hei * 0.5 >= value24 - areaVertBot2.heiPx * 0.5 - o.radius * 0.75;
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
                            flag = (o.cy + o.yr) * 24.0 - o.hei * 0.5 < value25 + areaVertBot2.heiPx * 0.5 + o.radius * 0.75;
                        } else {
                            flag = false;
                        }
                    }
                }
            }
            if (flag) {
                var ad: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf4.power, null);
                ad.addTag(7);
                tool.atk.AttackUtils.hit(ad, o);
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
                var team: tool.Team = this._team;
                o = team.opponentsIterator.reset(team);
            }
            while (o.hasNext()) {
                var o2: Entity = o.next();
                var inSanctuaryRoom: Bool;
                inSanctuaryRoom = o2.inSanctuaryRoom(this);
                if (inSanctuaryRoom) {
                    var roomAt: Room;
                    if (this._level == null) {
                        roomAt = null;
                    } else {
                        var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                        roomAt = levelMap.getRoomAt(this.cx, this.cy);
                    }
                    var roomAt2: Room;
                    if (o2._level == null) {
                        roomAt2 = null;
                    } else {
                        var levelMap2: LevelMap = (o2._level == null ? null : o2._level.map);
                        roomAt2 = levelMap2.getRoomAt(o2.cx, o2.cy);
                    }
                    if (roomAt != roomAt2) {
                        continue;
                    }
                }
                if (o2.affects[76].length > 0) {
                    continue;
                }
                var oldSkill: OldSkill = super.getOldSkill("cc1");
                var isReady2: Bool = oldSkill.isReady();
                var flag: Bool;
                if (isReady2) {
                    var areaHor: tool.Area;
                    areaHor = this.areaHor;
                    if (o2.life > 0 && !o2.destroyed) {
                        if (o2.useRectHitbox) {
                            if (areaHor.isCircle) {
                                var value: Float;
                                if (areaHor.relativeTo == null) {
                                    value = areaHor.x;
                                } else {
                                    var relativeTo3: Entity = areaHor.relativeTo;
                                    var cx2: Int = relativeTo3.cx;
                                    var cx3: Float = relativeTo3.cx;
                                    var xr2: Float = relativeTo3.xr;
                                    var value2: Float = (cx3 + relativeTo3.xr) * 24.0;
                                    var relativeTo2: Entity = areaHor.relativeTo;
                                    value = value2 + areaHor.x * areaHor.relativeTo.dir;
                                }
                                var o1Cx: Int = o2.cx;
                                var o1Cx2: Float = o2.cx;
                                var o1Xr: Float = o2.xr;
                                var value3: Float = (o1Cx2 + o2.xr) * 24.0;
                                var o1Radius: Float = o2.radius;
                                var diff: Float = value3 - o2.radius;
                                var widPx2: Float = areaHor.widPx;
                                var flag2: Bool;
                                if (value >= diff - areaHor.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var value5: Float;
                                    if (areaHor.relativeTo == null) {
                                        value5 = areaHor.x;
                                    } else {
                                        var relativeTo4: Entity = areaHor.relativeTo;
                                        var cx4: Int = relativeTo4.cx;
                                        var cx5: Float = relativeTo4.cx;
                                        var xr3: Float = relativeTo4.xr;
                                        var value6: Float = (cx5 + relativeTo4.xr) * 24.0;
                                        var relativeTo5: Entity = areaHor.relativeTo;
                                        value5 = value6 + areaHor.x * areaHor.relativeTo.dir;
                                    }
                                    var o1Cx3: Int = o2.cx;
                                    var o1Cx4: Float = o2.cx;
                                    var o1Xr2: Float = o2.xr;
                                    var value7: Float = (o1Cx4 + o2.xr) * 24.0;
                                    var o1Radius2: Float = o2.radius;
                                    var value8: Float = value7 + o2.radius;
                                    var widPx3: Float = areaHor.widPx;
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
                                        var relativeTo6: Entity = areaHor.relativeTo;
                                        if (areaHor.relativeTo.affects[0].length > 0) {
                                            var relativeTo7: Entity = areaHor.relativeTo;
                                            var cy2: Int = relativeTo7.cy;
                                            var cy3: Float = relativeTo7.cy;
                                            var yr2: Float = relativeTo7.yr;
                                            var value10: Float = (cy3 + relativeTo7.yr) * 24.0;
                                            var relativeTo8: Entity = areaHor.relativeTo;
                                            value9 = value10 - areaHor.relativeTo.hei * 0.5 + areaHor.y;
                                        } else {
                                            var relativeTo9: Entity = areaHor.relativeTo;
                                            var cy4: Int = relativeTo9.cy;
                                            var cy5: Float = relativeTo9.cy;
                                            var yr3: Float = relativeTo9.yr;
                                            var value11: Float = (cy5 + relativeTo9.yr) * 24.0;
                                            var hei2: Float = relativeTo9.hei;
                                            value9 = value11 - relativeTo9.hei * 0.5 + areaHor.y;
                                        }
                                    }
                                    var o1Cy: Int = o2.cy;
                                    var o1Cy2: Float = o2.cy;
                                    var o1Yr: Float = o2.yr;
                                    var value12: Float = (o1Cy2 + o2.yr) * 24.0;
                                    var o1Hei: Float = o2.hei;
                                    var value13: Float = value12 - o2.hei * 0.5;
                                    var o1Hei2: Float = o2.hei;
                                    var value14: Float = value13 - o2.hei * 0.5;
                                    var widPx4: Float = areaHor.widPx;
                                    flag3 = value9 >= value14 - areaHor.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag3 = false;
                                }
                                if (flag3) {
                                    var value15: Float;
                                    if (areaHor.relativeTo == null) {
                                        value15 = areaHor.y;
                                    } else {
                                        var relativeTo10: Entity = areaHor.relativeTo;
                                        if (areaHor.relativeTo.affects[0].length > 0) {
                                            var relativeTo11: Entity = areaHor.relativeTo;
                                            var cy6: Int = relativeTo11.cy;
                                            var cy7: Float = relativeTo11.cy;
                                            var yr4: Float = relativeTo11.yr;
                                            var value16: Float = (cy7 + relativeTo11.yr) * 24.0;
                                            var relativeTo12: Entity = areaHor.relativeTo;
                                            value15 = value16 - areaHor.relativeTo.hei * 0.5 + areaHor.y;
                                        } else {
                                            var relativeTo13: Entity = areaHor.relativeTo;
                                            var cy8: Int = relativeTo13.cy;
                                            var cy9: Float = relativeTo13.cy;
                                            var yr5: Float = relativeTo13.yr;
                                            var value17: Float = (cy9 + relativeTo13.yr) * 24.0;
                                            var hei3: Float = relativeTo13.hei;
                                            value15 = value17 - relativeTo13.hei * 0.5 + areaHor.y;
                                        }
                                    }
                                    var o1Cy3: Int = o2.cy;
                                    var o1Cy4: Float = o2.cy;
                                    var o1Yr2: Float = o2.yr;
                                    var value18: Float = (o1Cy4 + o2.yr) * 24.0;
                                    var o1Hei3: Float = o2.hei;
                                    var value20: Float = value18 - o2.hei * 0.5;
                                    var o1Hei4: Float = o2.hei;
                                    var value21: Float = value20 + o2.hei * 0.5;
                                    var widPx5: Float = areaHor.widPx;
                                    flag = value15 < value21 + areaHor.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag = false;
                                }
                            } else {
                                var value22: Float;
                                if (areaHor.relativeTo == null) {
                                    value22 = areaHor.x;
                                } else {
                                    var relativeTo14: Entity = areaHor.relativeTo;
                                    var cx6: Int = relativeTo14.cx;
                                    var cx7: Float = relativeTo14.cx;
                                    var xr4: Float = relativeTo14.xr;
                                    var value23: Float = (cx7 + relativeTo14.xr) * 24.0;
                                    var relativeTo15: Entity = areaHor.relativeTo;
                                    value22 = value23 + areaHor.x * areaHor.relativeTo.dir;
                                }
                                var o1Cx5: Int = o2.cx;
                                var o1Cx6: Float = o2.cx;
                                var o1Xr3: Float = o2.xr;
                                var value24: Float = (o1Cx6 + o2.xr) * 24.0;
                                var o1Radius3: Float = o2.radius;
                                var diff: Float = value24 - o2.radius;
                                var widPx6: Float = areaHor.widPx;
                                var flag4: Bool;
                                if (value22 >= diff - areaHor.widPx * 0.5) {
                                    var value26: Float;
                                    if (areaHor.relativeTo == null) {
                                        value26 = areaHor.x;
                                    } else {
                                        var relativeTo16: Entity = areaHor.relativeTo;
                                        var cx8: Int = relativeTo16.cx;
                                        var cx9: Float = relativeTo16.cx;
                                        var xr5: Float = relativeTo16.xr;
                                        var value27: Float = (cx9 + relativeTo16.xr) * 24.0;
                                        var relativeTo17: Entity = areaHor.relativeTo;
                                        value26 = value27 + areaHor.x * areaHor.relativeTo.dir;
                                    }
                                    var o1Cx7: Int = o2.cx;
                                    var o1Cx8: Float = o2.cx;
                                    var o1Xr4: Float = o2.xr;
                                    var value28: Float = (o1Cx8 + o2.xr) * 24.0;
                                    var o1Radius4: Float = o2.radius;
                                    var value29: Float = value28 + o2.radius;
                                    var widPx7: Float = areaHor.widPx;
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
                                        var relativeTo18: Entity = areaHor.relativeTo;
                                        if (areaHor.relativeTo.affects[0].length > 0) {
                                            var relativeTo19: Entity = areaHor.relativeTo;
                                            var cy10: Int = relativeTo19.cy;
                                            var cy11: Float = relativeTo19.cy;
                                            var yr6: Float = relativeTo19.yr;
                                            var value31: Float = (cy11 + relativeTo19.yr) * 24.0;
                                            var relativeTo20: Entity = areaHor.relativeTo;
                                            value30 = value31 - areaHor.relativeTo.hei * 0.5 + areaHor.y;
                                        } else {
                                            var relativeTo21: Entity = areaHor.relativeTo;
                                            var cy12: Int = relativeTo21.cy;
                                            var cy13: Float = relativeTo21.cy;
                                            var yr7: Float = relativeTo21.yr;
                                            var value32: Float = (cy13 + relativeTo21.yr) * 24.0;
                                            var hei4: Float = relativeTo21.hei;
                                            value30 = value32 - relativeTo21.hei * 0.5 + areaHor.y;
                                        }
                                    }
                                    var o1Cy5: Int = o2.cy;
                                    var o1Cy6: Float = o2.cy;
                                    var o1Yr3: Float = o2.yr;
                                    var value33: Float = (o1Cy6 + o2.yr) * 24.0;
                                    var o1Hei5: Float = o2.hei;
                                    var value34: Float = value33 - o2.hei * 0.5;
                                    var o1Hei6: Float = o2.hei;
                                    var value35: Float = value34 - o2.hei * 0.5;
                                    var heiPx2: Float = areaHor.heiPx;
                                    flag5 = value30 >= value35 - areaHor.heiPx * 0.5;
                                } else {
                                    flag5 = false;
                                }
                                if (flag5) {
                                    var value36: Float;
                                    if (areaHor.relativeTo == null) {
                                        value36 = areaHor.y;
                                    } else {
                                        var relativeTo22: Entity = areaHor.relativeTo;
                                        if (areaHor.relativeTo.affects[0].length > 0) {
                                            var relativeTo23: Entity = areaHor.relativeTo;
                                            var cy14: Int = relativeTo23.cy;
                                            var cy15: Float = relativeTo23.cy;
                                            var yr8: Float = relativeTo23.yr;
                                            var value37: Float = (cy15 + relativeTo23.yr) * 24.0;
                                            var relativeTo24: Entity = areaHor.relativeTo;
                                            value36 = value37 - areaHor.relativeTo.hei * 0.5 + areaHor.y;
                                        } else {
                                            var relativeTo25: Entity = areaHor.relativeTo;
                                            var cy16: Int = relativeTo25.cy;
                                            var cy17: Float = relativeTo25.cy;
                                            var yr9: Float = relativeTo25.yr;
                                            var value38: Float = (cy17 + relativeTo25.yr) * 24.0;
                                            var hei5: Float = relativeTo25.hei;
                                            value36 = value38 - relativeTo25.hei * 0.5 + areaHor.y;
                                        }
                                    }
                                    var o1Cy7: Int = o2.cy;
                                    var o1Cy8: Float = o2.cy;
                                    var o1Yr4: Float = o2.yr;
                                    var value39: Float = (o1Cy8 + o2.yr) * 24.0;
                                    var o1Hei7: Float = o2.hei;
                                    var value40: Float = value39 - o2.hei * 0.5;
                                    var o1Hei8: Float = o2.hei;
                                    var value41: Float = value40 + o2.hei * 0.5;
                                    var heiPx3: Float = areaHor.heiPx;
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
                                    var relativeTo26: Entity = areaHor.relativeTo;
                                    var cx10: Int = relativeTo26.cx;
                                    var cx11: Float = relativeTo26.cx;
                                    var xr6: Float = relativeTo26.xr;
                                    var value42: Float = cx11 + relativeTo26.xr;
                                    var relativeTo27: Entity = areaHor.relativeTo;
                                    value19 = value42 * 24.0 + areaHor.x * areaHor.relativeTo.dir;
                                }
                                var value43: Float;
                                if (areaHor.relativeTo == null) {
                                    value43 = areaHor.y;
                                } else {
                                    var relativeTo28: Entity = areaHor.relativeTo;
                                    if (areaHor.relativeTo.affects[0].length > 0) {
                                        var relativeTo29: Entity = areaHor.relativeTo;
                                        var cy18: Int = relativeTo29.cy;
                                        var cy19: Float = relativeTo29.cy;
                                        var yr10: Float = relativeTo29.yr;
                                        var value44: Float = cy19 + relativeTo29.yr;
                                        var relativeTo30: Entity = areaHor.relativeTo;
                                        value43 = value44 * 24.0 - areaHor.relativeTo.hei * 0.5 + areaHor.y;
                                    } else {
                                        var relativeTo31: Entity = areaHor.relativeTo;
                                        var cy20: Int = relativeTo31.cy;
                                        var cy21: Float = relativeTo31.cy;
                                        var yr11: Float = relativeTo31.yr;
                                        var value45: Float = cy21 + relativeTo31.yr;
                                        var hei6: Float = relativeTo31.hei;
                                        value43 = value45 * 24.0 - relativeTo31.hei * 0.5 + areaHor.y;
                                    }
                                }
                                var o1Cx9: Int = o2.cx;
                                var o1Cx10: Float = o2.cx;
                                var o1Xr5: Float = o2.xr;
                                var value46: Float = (o1Cx10 + o2.xr) * 24.0;
                                var o1Cy9: Int = o2.cy;
                                var o1Cy10: Float = o2.cy;
                                var o1Yr5: Float = o2.yr;
                                var value47: Float = (o1Cy10 + o2.yr) * 24.0;
                                var o1Hei9: Float = o2.hei;
                                var value48: Float = value47 - o2.hei * 0.5;
                                var widPx8: Float = areaHor.widPx;
                                var value49: Float = areaHor.widPx / 24.0 * 24.0 * 0.5;
                                var o1Radius5: Float = o2.radius;
                                var value50: Float = value49 + o2.radius;
                                var widPx9: Float = areaHor.widPx;
                                var wid: Float = areaHor.widPx / 24.0;
                                var o1Radius6: Float = o2.radius;
                                flag = (value19 - value46) * (value19 - value46) + (value43 - value48) * (value43 - value48) <= value50 * (wid * 24.0 * 0.5 + o2.radius);
                            } else {
                                var value52: Float;
                                if (areaHor.relativeTo == null) {
                                    value52 = areaHor.x;
                                } else {
                                    var relativeTo32: Entity = areaHor.relativeTo;
                                    var cx12: Int = relativeTo32.cx;
                                    var cx13: Float = relativeTo32.cx;
                                    var xr7: Float = relativeTo32.xr;
                                    var value53: Float = cx13 + relativeTo32.xr;
                                    var relativeTo33: Entity = areaHor.relativeTo;
                                    value52 = value53 * 24.0 + areaHor.x * areaHor.relativeTo.dir;
                                }
                                var o1Cx11: Int = o2.cx;
                                var o1Cx12: Float = o2.cx;
                                var o1Xr6: Float = o2.xr;
                                var value54: Float = (o1Cx12 + o2.xr) * 24.0;
                                var widPx10: Float = areaHor.widPx;
                                var value55: Float = value52 - areaHor.widPx * 0.5;
                                var o1Radius7: Float = o2.radius;
                                var flag7: Bool;
                                if (value54 >= value55 - o2.radius * 0.75) {
                                    var value56: Float;
                                    if (areaHor.relativeTo == null) {
                                        value56 = areaHor.x;
                                    } else {
                                        var relativeTo34: Entity = areaHor.relativeTo;
                                        var cx14: Int = relativeTo34.cx;
                                        var cx15: Float = relativeTo34.cx;
                                        var xr8: Float = relativeTo34.xr;
                                        var value57: Float = cx15 + relativeTo34.xr;
                                        var relativeTo35: Entity = areaHor.relativeTo;
                                        value56 = value57 * 24.0 + areaHor.x * areaHor.relativeTo.dir;
                                    }
                                    var o1Cx13: Int = o2.cx;
                                    var o1Cx14: Float = o2.cx;
                                    var o1Xr7: Float = o2.xr;
                                    var value58: Float = o1Cx14 + o2.xr;
                                    var widPx11: Float = areaHor.widPx;
                                    var value59: Float = value56 + areaHor.widPx * 0.5;
                                    var o1Radius8: Float = o2.radius;
                                    flag7 = value58 * 24.0 < value59 + o2.radius * 0.75;
                                } else {
                                    flag7 = false;
                                }
                                var flag8: Bool;
                                if (flag7) {
                                    var value60: Float;
                                    if (areaHor.relativeTo == null) {
                                        value60 = areaHor.y;
                                    } else {
                                        var relativeTo36: Entity = areaHor.relativeTo;
                                        if (areaHor.relativeTo.affects[0].length > 0) {
                                            var relativeTo37: Entity = areaHor.relativeTo;
                                            var cy22: Int = relativeTo37.cy;
                                            var cy23: Float = relativeTo37.cy;
                                            var yr12: Float = relativeTo37.yr;
                                            var value61: Float = cy23 + relativeTo37.yr;
                                            var relativeTo38: Entity = areaHor.relativeTo;
                                            value60 = value61 * 24.0 - areaHor.relativeTo.hei * 0.5 + areaHor.y;
                                        } else {
                                            var relativeTo39: Entity = areaHor.relativeTo;
                                            var cy24: Int = relativeTo39.cy;
                                            var cy25: Float = relativeTo39.cy;
                                            var yr13: Float = relativeTo39.yr;
                                            var value62: Float = cy25 + relativeTo39.yr;
                                            var hei7: Float = relativeTo39.hei;
                                            value60 = value62 * 24.0 - relativeTo39.hei * 0.5 + areaHor.y;
                                        }
                                    }
                                    var o1Cy11: Int = o2.cy;
                                    var o1Cy12: Float = o2.cy;
                                    var o1Yr6: Float = o2.yr;
                                    var value63: Float = (o1Cy12 + o2.yr) * 24.0;
                                    var o1Hei10: Float = o2.hei;
                                    var value64: Float = value63 - o2.hei * 0.5;
                                    var heiPx4: Float = areaHor.heiPx;
                                    var value65: Float = value60 - areaHor.heiPx * 0.5;
                                    var o1Radius9: Float = o2.radius;
                                    flag8 = value64 >= value65 - o2.radius * 0.75;
                                } else {
                                    flag8 = false;
                                }
                                if (flag8) {
                                    var value66: Float;
                                    if (areaHor.relativeTo == null) {
                                        value66 = areaHor.y;
                                    } else {
                                        var relativeTo40: Entity = areaHor.relativeTo;
                                        if (areaHor.relativeTo.affects[0].length > 0) {
                                            var relativeTo41: Entity = areaHor.relativeTo;
                                            var cy26: Int = relativeTo41.cy;
                                            var cy27: Float = relativeTo41.cy;
                                            var yr14: Float = relativeTo41.yr;
                                            var value67: Float = cy27 + relativeTo41.yr;
                                            var relativeTo42: Entity = areaHor.relativeTo;
                                            value66 = value67 * 24.0 - areaHor.relativeTo.hei * 0.5 + areaHor.y;
                                        } else {
                                            var relativeTo43: Entity = areaHor.relativeTo;
                                            var cy28: Int = relativeTo43.cy;
                                            var cy29: Float = relativeTo43.cy;
                                            var yr15: Float = relativeTo43.yr;
                                            var value68: Float = cy29 + relativeTo43.yr;
                                            var hei8: Float = relativeTo43.hei;
                                            value66 = value68 * 24.0 - relativeTo43.hei * 0.5 + areaHor.y;
                                        }
                                    }
                                    var o1Cy13: Int = o2.cy;
                                    var o1Cy14: Float = o2.cy;
                                    var o1Yr7: Float = o2.yr;
                                    var value69: Float = (o1Cy14 + o2.yr) * 24.0;
                                    var o1Hei11: Float = o2.hei;
                                    var value70: Float = value69 - o2.hei * 0.5;
                                    var heiPx5: Float = areaHor.heiPx;
                                    var value71: Float = value66 + areaHor.heiPx * 0.5;
                                    var o1Radius10: Float = o2.radius;
                                    flag = value70 < value71 + o2.radius * 0.75;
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
                if (flag && o2.canBeHitBy(this) && o2.canBeDetected()) {
                    var oldSkill2: OldSkill = super.getOldSkill("cc1");
                    oldSkill2.prepare(null);
                    break;
                }
                var oldSkill3: OldSkill = super.getOldSkill("ccTop");
                var isReady3: Bool = oldSkill3.isReady();
                var flag9: Bool;
                if (isReady3) {
                    var areaVertUp: tool.Area;
                    areaVertUp = this.areaVertUp;
                    if (o2.life > 0 && !o2.destroyed) {
                        if (o2.useRectHitbox) {
                            if (areaVertUp.isCircle) {
                                var value72: Float;
                                if (areaVertUp.relativeTo == null) {
                                    value72 = areaVertUp.x;
                                } else {
                                    var relativeTo44: Entity = areaVertUp.relativeTo;
                                    var cx16: Int = relativeTo44.cx;
                                    var cx17: Float = relativeTo44.cx;
                                    var xr9: Float = relativeTo44.xr;
                                    var value73: Float = (cx17 + relativeTo44.xr) * 24.0;
                                    var relativeTo45: Entity = areaVertUp.relativeTo;
                                    value72 = value73 + areaVertUp.x * areaVertUp.relativeTo.dir;
                                }
                                var o1Cx15: Int = o2.cx;
                                var o1Cx16: Float = o2.cx;
                                var o1Xr8: Float = o2.xr;
                                var value74: Float = (o1Cx16 + o2.xr) * 24.0;
                                var o1Radius11: Float = o2.radius;
                                var diff: Float = value74 - o2.radius;
                                var widPx12: Float = areaVertUp.widPx;
                                var flag10: Bool;
                                if (value72 >= diff - areaVertUp.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var value76: Float;
                                    if (areaVertUp.relativeTo == null) {
                                        value76 = areaVertUp.x;
                                    } else {
                                        var relativeTo46: Entity = areaVertUp.relativeTo;
                                        var cx18: Int = relativeTo46.cx;
                                        var cx19: Float = relativeTo46.cx;
                                        var xr10: Float = relativeTo46.xr;
                                        var value77: Float = (cx19 + relativeTo46.xr) * 24.0;
                                        var relativeTo47: Entity = areaVertUp.relativeTo;
                                        value76 = value77 + areaVertUp.x * areaVertUp.relativeTo.dir;
                                    }
                                    var o1Cx17: Int = o2.cx;
                                    var o1Cx18: Float = o2.cx;
                                    var o1Xr9: Float = o2.xr;
                                    var value78: Float = (o1Cx18 + o2.xr) * 24.0;
                                    var o1Radius12: Float = o2.radius;
                                    var value79: Float = value78 + o2.radius;
                                    var widPx13: Float = areaVertUp.widPx;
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
                                        var relativeTo48: Entity = areaVertUp.relativeTo;
                                        if (areaVertUp.relativeTo.affects[0].length > 0) {
                                            var relativeTo49: Entity = areaVertUp.relativeTo;
                                            var cy30: Int = relativeTo49.cy;
                                            var cy31: Float = relativeTo49.cy;
                                            var yr16: Float = relativeTo49.yr;
                                            var value81: Float = (cy31 + relativeTo49.yr) * 24.0;
                                            var relativeTo50: Entity = areaVertUp.relativeTo;
                                            value80 = value81 - areaVertUp.relativeTo.hei * 0.5 + areaVertUp.y;
                                        } else {
                                            var relativeTo51: Entity = areaVertUp.relativeTo;
                                            var cy32: Int = relativeTo51.cy;
                                            var cy33: Float = relativeTo51.cy;
                                            var yr17: Float = relativeTo51.yr;
                                            var value82: Float = (cy33 + relativeTo51.yr) * 24.0;
                                            var hei9: Float = relativeTo51.hei;
                                            value80 = value82 - relativeTo51.hei * 0.5 + areaVertUp.y;
                                        }
                                    }
                                    var o1Cy15: Int = o2.cy;
                                    var o1Cy16: Float = o2.cy;
                                    var o1Yr8: Float = o2.yr;
                                    var value83: Float = (o1Cy16 + o2.yr) * 24.0;
                                    var o1Hei12: Float = o2.hei;
                                    var value84: Float = value83 - o2.hei * 0.5;
                                    var o1Hei13: Float = o2.hei;
                                    var value85: Float = value84 - o2.hei * 0.5;
                                    var widPx14: Float = areaVertUp.widPx;
                                    flag6 = value80 >= value85 - areaVertUp.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag6 = false;
                                }
                                if (flag6) {
                                    var value86: Float;
                                    if (areaVertUp.relativeTo == null) {
                                        value86 = areaVertUp.y;
                                    } else {
                                        var relativeTo52: Entity = areaVertUp.relativeTo;
                                        if (areaVertUp.relativeTo.affects[0].length > 0) {
                                            var relativeTo53: Entity = areaVertUp.relativeTo;
                                            var cy34: Int = relativeTo53.cy;
                                            var cy35: Float = relativeTo53.cy;
                                            var yr18: Float = relativeTo53.yr;
                                            var value87: Float = (cy35 + relativeTo53.yr) * 24.0;
                                            var relativeTo54: Entity = areaVertUp.relativeTo;
                                            value86 = value87 - areaVertUp.relativeTo.hei * 0.5 + areaVertUp.y;
                                        } else {
                                            var relativeTo55: Entity = areaVertUp.relativeTo;
                                            var cy36: Int = relativeTo55.cy;
                                            var cy37: Float = relativeTo55.cy;
                                            var yr19: Float = relativeTo55.yr;
                                            var value88: Float = (cy37 + relativeTo55.yr) * 24.0;
                                            var hei10: Float = relativeTo55.hei;
                                            value86 = value88 - relativeTo55.hei * 0.5 + areaVertUp.y;
                                        }
                                    }
                                    var o1Cy17: Int = o2.cy;
                                    var o1Cy18: Float = o2.cy;
                                    var o1Yr9: Float = o2.yr;
                                    var value89: Float = (o1Cy18 + o2.yr) * 24.0;
                                    var o1Hei14: Float = o2.hei;
                                    var value90: Float = value89 - o2.hei * 0.5;
                                    var o1Hei15: Float = o2.hei;
                                    var value91: Float = value90 + o2.hei * 0.5;
                                    var widPx15: Float = areaVertUp.widPx;
                                    flag9 = value86 < value91 + areaVertUp.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag9 = false;
                                }
                            } else {
                                var value92: Float;
                                if (areaVertUp.relativeTo == null) {
                                    value92 = areaVertUp.x;
                                } else {
                                    var relativeTo56: Entity = areaVertUp.relativeTo;
                                    var cx20: Int = relativeTo56.cx;
                                    var cx21: Float = relativeTo56.cx;
                                    var xr11: Float = relativeTo56.xr;
                                    var value93: Float = (cx21 + relativeTo56.xr) * 24.0;
                                    var relativeTo57: Entity = areaVertUp.relativeTo;
                                    value92 = value93 + areaVertUp.x * areaVertUp.relativeTo.dir;
                                }
                                var o1Cx19: Int = o2.cx;
                                var o1Cx20: Float = o2.cx;
                                var o1Xr10: Float = o2.xr;
                                var value94: Float = (o1Cx20 + o2.xr) * 24.0;
                                var o1Radius13: Float = o2.radius;
                                var diff: Float = value94 - o2.radius;
                                var widPx16: Float = areaVertUp.widPx;
                                var flag11: Bool;
                                if (value92 >= diff - areaVertUp.widPx * 0.5) {
                                    var value96: Float;
                                    if (areaVertUp.relativeTo == null) {
                                        value96 = areaVertUp.x;
                                    } else {
                                        var relativeTo58: Entity = areaVertUp.relativeTo;
                                        var cx22: Int = relativeTo58.cx;
                                        var cx23: Float = relativeTo58.cx;
                                        var xr12: Float = relativeTo58.xr;
                                        var value97: Float = (cx23 + relativeTo58.xr) * 24.0;
                                        var relativeTo59: Entity = areaVertUp.relativeTo;
                                        value96 = value97 + areaVertUp.x * areaVertUp.relativeTo.dir;
                                    }
                                    var o1Cx21: Int = o2.cx;
                                    var o1Cx22: Float = o2.cx;
                                    var o1Xr11: Float = o2.xr;
                                    var value98: Float = (o1Cx22 + o2.xr) * 24.0;
                                    var o1Radius14: Float = o2.radius;
                                    var value99: Float = value98 + o2.radius;
                                    var widPx17: Float = areaVertUp.widPx;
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
                                        var relativeTo60: Entity = areaVertUp.relativeTo;
                                        if (areaVertUp.relativeTo.affects[0].length > 0) {
                                            var relativeTo61: Entity = areaVertUp.relativeTo;
                                            var cy38: Int = relativeTo61.cy;
                                            var cy39: Float = relativeTo61.cy;
                                            var yr20: Float = relativeTo61.yr;
                                            var value101: Float = (cy39 + relativeTo61.yr) * 24.0;
                                            var relativeTo62: Entity = areaVertUp.relativeTo;
                                            value100 = value101 - areaVertUp.relativeTo.hei * 0.5 + areaVertUp.y;
                                        } else {
                                            var relativeTo63: Entity = areaVertUp.relativeTo;
                                            var cy40: Int = relativeTo63.cy;
                                            var cy41: Float = relativeTo63.cy;
                                            var yr21: Float = relativeTo63.yr;
                                            var value102: Float = (cy41 + relativeTo63.yr) * 24.0;
                                            var hei11: Float = relativeTo63.hei;
                                            value100 = value102 - relativeTo63.hei * 0.5 + areaVertUp.y;
                                        }
                                    }
                                    var o1Cy19: Int = o2.cy;
                                    var o1Cy20: Float = o2.cy;
                                    var o1Yr10: Float = o2.yr;
                                    var value103: Float = (o1Cy20 + o2.yr) * 24.0;
                                    var o1Hei16: Float = o2.hei;
                                    var value104: Float = value103 - o2.hei * 0.5;
                                    var o1Hei17: Float = o2.hei;
                                    var value105: Float = value104 - o2.hei * 0.5;
                                    var heiPx6: Float = areaVertUp.heiPx;
                                    flag12 = value100 >= value105 - areaVertUp.heiPx * 0.5;
                                } else {
                                    flag12 = false;
                                }
                                if (flag12) {
                                    var value106: Float;
                                    if (areaVertUp.relativeTo == null) {
                                        value106 = areaVertUp.y;
                                    } else {
                                        var relativeTo64: Entity = areaVertUp.relativeTo;
                                        if (areaVertUp.relativeTo.affects[0].length > 0) {
                                            var relativeTo65: Entity = areaVertUp.relativeTo;
                                            var cy42: Int = relativeTo65.cy;
                                            var cy43: Float = relativeTo65.cy;
                                            var yr22: Float = relativeTo65.yr;
                                            var value107: Float = (cy43 + relativeTo65.yr) * 24.0;
                                            var relativeTo66: Entity = areaVertUp.relativeTo;
                                            value106 = value107 - areaVertUp.relativeTo.hei * 0.5 + areaVertUp.y;
                                        } else {
                                            var relativeTo67: Entity = areaVertUp.relativeTo;
                                            var cy44: Int = relativeTo67.cy;
                                            var cy45: Float = relativeTo67.cy;
                                            var yr23: Float = relativeTo67.yr;
                                            var value108: Float = (cy45 + relativeTo67.yr) * 24.0;
                                            var hei12: Float = relativeTo67.hei;
                                            value106 = value108 - relativeTo67.hei * 0.5 + areaVertUp.y;
                                        }
                                    }
                                    var o1Cy21: Int = o2.cy;
                                    var o1Cy22: Float = o2.cy;
                                    var o1Yr11: Float = o2.yr;
                                    var value109: Float = (o1Cy22 + o2.yr) * 24.0;
                                    var o1Hei18: Float = o2.hei;
                                    var value110: Float = value109 - o2.hei * 0.5;
                                    var o1Hei19: Float = o2.hei;
                                    var value111: Float = value110 + o2.hei * 0.5;
                                    var heiPx7: Float = areaVertUp.heiPx;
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
                                    var relativeTo68: Entity = areaVertUp.relativeTo;
                                    var cx24: Int = relativeTo68.cx;
                                    var cx25: Float = relativeTo68.cx;
                                    var xr13: Float = relativeTo68.xr;
                                    var value113: Float = cx25 + relativeTo68.xr;
                                    var relativeTo69: Entity = areaVertUp.relativeTo;
                                    value112 = value113 * 24.0 + areaVertUp.x * areaVertUp.relativeTo.dir;
                                }
                                var value114: Float;
                                if (areaVertUp.relativeTo == null) {
                                    value114 = areaVertUp.y;
                                } else {
                                    var relativeTo70: Entity = areaVertUp.relativeTo;
                                    if (areaVertUp.relativeTo.affects[0].length > 0) {
                                        var relativeTo71: Entity = areaVertUp.relativeTo;
                                        var cy46: Int = relativeTo71.cy;
                                        var cy47: Float = relativeTo71.cy;
                                        var yr24: Float = relativeTo71.yr;
                                        var value115: Float = cy47 + relativeTo71.yr;
                                        var relativeTo72: Entity = areaVertUp.relativeTo;
                                        value114 = value115 * 24.0 - areaVertUp.relativeTo.hei * 0.5 + areaVertUp.y;
                                    } else {
                                        var relativeTo73: Entity = areaVertUp.relativeTo;
                                        var cy48: Int = relativeTo73.cy;
                                        var cy49: Float = relativeTo73.cy;
                                        var yr25: Float = relativeTo73.yr;
                                        var value116: Float = cy49 + relativeTo73.yr;
                                        var hei13: Float = relativeTo73.hei;
                                        value114 = value116 * 24.0 - relativeTo73.hei * 0.5 + areaVertUp.y;
                                    }
                                }
                                var o1Cx23: Int = o2.cx;
                                var o1Cx24: Float = o2.cx;
                                var o1Xr12: Float = o2.xr;
                                var value117: Float = (o1Cx24 + o2.xr) * 24.0;
                                var o1Cy23: Int = o2.cy;
                                var o1Cy24: Float = o2.cy;
                                var o1Yr12: Float = o2.yr;
                                var value118: Float = (o1Cy24 + o2.yr) * 24.0;
                                var o1Hei20: Float = o2.hei;
                                var value119: Float = value118 - o2.hei * 0.5;
                                var widPx18: Float = areaVertUp.widPx;
                                var value120: Float = areaVertUp.widPx / 24.0 * 24.0 * 0.5;
                                var o1Radius15: Float = o2.radius;
                                var value121: Float = value120 + o2.radius;
                                var widPx19: Float = areaVertUp.widPx;
                                var wid: Float = areaVertUp.widPx / 24.0;
                                var o1Radius16: Float = o2.radius;
                                flag9 = (value112 - value117) * (value112 - value117) + (value114 - value119) * (value114 - value119) <= value121 * (wid * 24.0 * 0.5 + o2.radius);
                            } else {
                                var value123: Float;
                                if (areaVertUp.relativeTo == null) {
                                    value123 = areaVertUp.x;
                                } else {
                                    var relativeTo74: Entity = areaVertUp.relativeTo;
                                    var cx26: Int = relativeTo74.cx;
                                    var cx27: Float = relativeTo74.cx;
                                    var xr14: Float = relativeTo74.xr;
                                    var value124: Float = cx27 + relativeTo74.xr;
                                    var relativeTo75: Entity = areaVertUp.relativeTo;
                                    value123 = value124 * 24.0 + areaVertUp.x * areaVertUp.relativeTo.dir;
                                }
                                var o1Cx25: Int = o2.cx;
                                var o1Cx26: Float = o2.cx;
                                var o1Xr13: Float = o2.xr;
                                var value125: Float = (o1Cx26 + o2.xr) * 24.0;
                                var widPx20: Float = areaVertUp.widPx;
                                var value126: Float = value123 - areaVertUp.widPx * 0.5;
                                var o1Radius17: Float = o2.radius;
                                var flag13: Bool;
                                if (value125 >= value126 - o2.radius * 0.75) {
                                    var value127: Float;
                                    if (areaVertUp.relativeTo == null) {
                                        value127 = areaVertUp.x;
                                    } else {
                                        var relativeTo76: Entity = areaVertUp.relativeTo;
                                        var cx28: Int = relativeTo76.cx;
                                        var cx29: Float = relativeTo76.cx;
                                        var xr15: Float = relativeTo76.xr;
                                        var value128: Float = cx29 + relativeTo76.xr;
                                        var relativeTo77: Entity = areaVertUp.relativeTo;
                                        value127 = value128 * 24.0 + areaVertUp.x * areaVertUp.relativeTo.dir;
                                    }
                                    var o1Cx27: Int = o2.cx;
                                    var o1Cx28: Float = o2.cx;
                                    var o1Xr14: Float = o2.xr;
                                    var value129: Float = o1Cx28 + o2.xr;
                                    var widPx21: Float = areaVertUp.widPx;
                                    var value130: Float = value127 + areaVertUp.widPx * 0.5;
                                    var o1Radius18: Float = o2.radius;
                                    flag13 = value129 * 24.0 < value130 + o2.radius * 0.75;
                                } else {
                                    flag13 = false;
                                }
                                var flag14: Bool;
                                if (flag13) {
                                    var value131: Float;
                                    if (areaVertUp.relativeTo == null) {
                                        value131 = areaVertUp.y;
                                    } else {
                                        var relativeTo78: Entity = areaVertUp.relativeTo;
                                        if (areaVertUp.relativeTo.affects[0].length > 0) {
                                            var relativeTo79: Entity = areaVertUp.relativeTo;
                                            var cy50: Int = relativeTo79.cy;
                                            var cy51: Float = relativeTo79.cy;
                                            var yr26: Float = relativeTo79.yr;
                                            var value132: Float = cy51 + relativeTo79.yr;
                                            var relativeTo80: Entity = areaVertUp.relativeTo;
                                            value131 = value132 * 24.0 - areaVertUp.relativeTo.hei * 0.5 + areaVertUp.y;
                                        } else {
                                            var relativeTo81: Entity = areaVertUp.relativeTo;
                                            var cy52: Int = relativeTo81.cy;
                                            var cy53: Float = relativeTo81.cy;
                                            var yr27: Float = relativeTo81.yr;
                                            var value133: Float = cy53 + relativeTo81.yr;
                                            var hei14: Float = relativeTo81.hei;
                                            value131 = value133 * 24.0 - relativeTo81.hei * 0.5 + areaVertUp.y;
                                        }
                                    }
                                    var o1Cy25: Int = o2.cy;
                                    var o1Cy26: Float = o2.cy;
                                    var o1Yr13: Float = o2.yr;
                                    var value134: Float = (o1Cy26 + o2.yr) * 24.0;
                                    var o1Hei21: Float = o2.hei;
                                    var value135: Float = value134 - o2.hei * 0.5;
                                    var heiPx8: Float = areaVertUp.heiPx;
                                    var value136: Float = value131 - areaVertUp.heiPx * 0.5;
                                    var o1Radius19: Float = o2.radius;
                                    flag14 = value135 >= value136 - o2.radius * 0.75;
                                } else {
                                    flag14 = false;
                                }
                                if (flag14) {
                                    var value137: Float;
                                    if (areaVertUp.relativeTo == null) {
                                        value137 = areaVertUp.y;
                                    } else {
                                        var relativeTo82: Entity = areaVertUp.relativeTo;
                                        if (areaVertUp.relativeTo.affects[0].length > 0) {
                                            var relativeTo83: Entity = areaVertUp.relativeTo;
                                            var cy54: Int = relativeTo83.cy;
                                            var cy55: Float = relativeTo83.cy;
                                            var yr28: Float = relativeTo83.yr;
                                            var value138: Float = cy55 + relativeTo83.yr;
                                            var relativeTo84: Entity = areaVertUp.relativeTo;
                                            value137 = value138 * 24.0 - areaVertUp.relativeTo.hei * 0.5 + areaVertUp.y;
                                        } else {
                                            var relativeTo85: Entity = areaVertUp.relativeTo;
                                            var cy56: Int = relativeTo85.cy;
                                            var cy57: Float = relativeTo85.cy;
                                            var yr29: Float = relativeTo85.yr;
                                            var value139: Float = cy57 + relativeTo85.yr;
                                            var hei15: Float = relativeTo85.hei;
                                            value137 = value139 * 24.0 - relativeTo85.hei * 0.5 + areaVertUp.y;
                                        }
                                    }
                                    var o1Cy27: Int = o2.cy;
                                    var o1Cy28: Float = o2.cy;
                                    var o1Yr14: Float = o2.yr;
                                    var value140: Float = (o1Cy28 + o2.yr) * 24.0;
                                    var o1Hei22: Float = o2.hei;
                                    var value141: Float = value140 - o2.hei * 0.5;
                                    var heiPx9: Float = areaVertUp.heiPx;
                                    var value142: Float = value137 + areaVertUp.heiPx * 0.5;
                                    var o1Radius20: Float = o2.radius;
                                    flag9 = value141 < value142 + o2.radius * 0.75;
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
                if (flag9 && o2.canBeHitBy(this) && o2.canBeDetected() && o2.get_pf() != null && o2.get_pf() != super.get_pf()) {
                    var oldSkill4: OldSkill = super.getOldSkill("ccTop");
                    oldSkill4.prepare(null);
                    break;
                }
                var oldSkill5: OldSkill = super.getOldSkill("ccBot");
                var isReady4: Bool = oldSkill5.isReady();
                var flag15: Bool;
                if (isReady4) {
                    var areaVertBot: tool.Area;
                    areaVertBot = this.areaVertBot;
                    if (o2.life > 0 && !o2.destroyed) {
                        if (o2.useRectHitbox) {
                            if (areaVertBot.isCircle) {
                                var value143: Float;
                                if (areaVertBot.relativeTo == null) {
                                    value143 = areaVertBot.x;
                                } else {
                                    var relativeTo86: Entity = areaVertBot.relativeTo;
                                    var cx30: Int = relativeTo86.cx;
                                    var cx31: Float = relativeTo86.cx;
                                    var xr16: Float = relativeTo86.xr;
                                    var value144: Float = (cx31 + relativeTo86.xr) * 24.0;
                                    var relativeTo87: Entity = areaVertBot.relativeTo;
                                    value143 = value144 + areaVertBot.x * areaVertBot.relativeTo.dir;
                                }
                                var o1Cx29: Int = o2.cx;
                                var o1Cx30: Float = o2.cx;
                                var o1Xr15: Float = o2.xr;
                                var value145: Float = (o1Cx30 + o2.xr) * 24.0;
                                var o1Radius21: Float = o2.radius;
                                var diff: Float = value145 - o2.radius;
                                var widPx22: Float = areaVertBot.widPx;
                                var flag16: Bool;
                                if (value143 >= diff - areaVertBot.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var value147: Float;
                                    if (areaVertBot.relativeTo == null) {
                                        value147 = areaVertBot.x;
                                    } else {
                                        var relativeTo88: Entity = areaVertBot.relativeTo;
                                        var cx32: Int = relativeTo88.cx;
                                        var cx33: Float = relativeTo88.cx;
                                        var xr17: Float = relativeTo88.xr;
                                        var value148: Float = (cx33 + relativeTo88.xr) * 24.0;
                                        var relativeTo89: Entity = areaVertBot.relativeTo;
                                        value147 = value148 + areaVertBot.x * areaVertBot.relativeTo.dir;
                                    }
                                    var o1Cx31: Int = o2.cx;
                                    var o1Cx32: Float = o2.cx;
                                    var o1Xr16: Float = o2.xr;
                                    var value149: Float = (o1Cx32 + o2.xr) * 24.0;
                                    var o1Radius22: Float = o2.radius;
                                    var value150: Float = value149 + o2.radius;
                                    var widPx23: Float = areaVertBot.widPx;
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
                                        var relativeTo90: Entity = areaVertBot.relativeTo;
                                        if (areaVertBot.relativeTo.affects[0].length > 0) {
                                            var relativeTo91: Entity = areaVertBot.relativeTo;
                                            var cy58: Int = relativeTo91.cy;
                                            var cy59: Float = relativeTo91.cy;
                                            var yr30: Float = relativeTo91.yr;
                                            var value152: Float = (cy59 + relativeTo91.yr) * 24.0;
                                            var relativeTo92: Entity = areaVertBot.relativeTo;
                                            value151 = value152 - areaVertBot.relativeTo.hei * 0.5 + areaVertBot.y;
                                        } else {
                                            var relativeTo93: Entity = areaVertBot.relativeTo;
                                            var cy60: Int = relativeTo93.cy;
                                            var cy61: Float = relativeTo93.cy;
                                            var yr31: Float = relativeTo93.yr;
                                            var value153: Float = (cy61 + relativeTo93.yr) * 24.0;
                                            var hei16: Float = relativeTo93.hei;
                                            value151 = value153 - relativeTo93.hei * 0.5 + areaVertBot.y;
                                        }
                                    }
                                    var o1Cy29: Int = o2.cy;
                                    var o1Cy30: Float = o2.cy;
                                    var o1Yr15: Float = o2.yr;
                                    var value154: Float = (o1Cy30 + o2.yr) * 24.0;
                                    var o1Hei23: Float = o2.hei;
                                    var value155: Float = value154 - o2.hei * 0.5;
                                    var o1Hei24: Float = o2.hei;
                                    var value156: Float = value155 - o2.hei * 0.5;
                                    var widPx24: Float = areaVertBot.widPx;
                                    flag17 = value151 >= value156 - areaVertBot.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag17 = false;
                                }
                                if (flag17) {
                                    var value157: Float;
                                    if (areaVertBot.relativeTo == null) {
                                        value157 = areaVertBot.y;
                                    } else {
                                        var relativeTo94: Entity = areaVertBot.relativeTo;
                                        if (areaVertBot.relativeTo.affects[0].length > 0) {
                                            var relativeTo95: Entity = areaVertBot.relativeTo;
                                            var cy62: Int = relativeTo95.cy;
                                            var cy63: Float = relativeTo95.cy;
                                            var yr32: Float = relativeTo95.yr;
                                            var value158: Float = (cy63 + relativeTo95.yr) * 24.0;
                                            var relativeTo96: Entity = areaVertBot.relativeTo;
                                            value157 = value158 - areaVertBot.relativeTo.hei * 0.5 + areaVertBot.y;
                                        } else {
                                            var relativeTo97: Entity = areaVertBot.relativeTo;
                                            var cy64: Int = relativeTo97.cy;
                                            var cy65: Float = relativeTo97.cy;
                                            var yr33: Float = relativeTo97.yr;
                                            var value159: Float = (cy65 + relativeTo97.yr) * 24.0;
                                            var hei17: Float = relativeTo97.hei;
                                            value157 = value159 - relativeTo97.hei * 0.5 + areaVertBot.y;
                                        }
                                    }
                                    var o1Cy31: Int = o2.cy;
                                    var o1Cy32: Float = o2.cy;
                                    var o1Yr16: Float = o2.yr;
                                    var value160: Float = (o1Cy32 + o2.yr) * 24.0;
                                    var o1Hei25: Float = o2.hei;
                                    var value161: Float = value160 - o2.hei * 0.5;
                                    var o1Hei26: Float = o2.hei;
                                    var value162: Float = value161 + o2.hei * 0.5;
                                    var widPx25: Float = areaVertBot.widPx;
                                    flag15 = value157 < value162 + areaVertBot.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag15 = false;
                                }
                            } else {
                                var value163: Float;
                                if (areaVertBot.relativeTo == null) {
                                    value163 = areaVertBot.x;
                                } else {
                                    var relativeTo98: Entity = areaVertBot.relativeTo;
                                    var cx34: Int = relativeTo98.cx;
                                    var cx35: Float = relativeTo98.cx;
                                    var xr18: Float = relativeTo98.xr;
                                    var value164: Float = (cx35 + relativeTo98.xr) * 24.0;
                                    var relativeTo99: Entity = areaVertBot.relativeTo;
                                    value163 = value164 + areaVertBot.x * areaVertBot.relativeTo.dir;
                                }
                                var o1Cx33: Int = o2.cx;
                                var o1Cx34: Float = o2.cx;
                                var o1Xr17: Float = o2.xr;
                                var value165: Float = (o1Cx34 + o2.xr) * 24.0;
                                var o1Radius23: Float = o2.radius;
                                var diff: Float = value165 - o2.radius;
                                var widPx26: Float = areaVertBot.widPx;
                                var flag18: Bool;
                                if (value163 >= diff - areaVertBot.widPx * 0.5) {
                                    var value167: Float;
                                    if (areaVertBot.relativeTo == null) {
                                        value167 = areaVertBot.x;
                                    } else {
                                        var relativeTo100: Entity = areaVertBot.relativeTo;
                                        var cx36: Int = relativeTo100.cx;
                                        var cx37: Float = relativeTo100.cx;
                                        var xr19: Float = relativeTo100.xr;
                                        var value168: Float = (cx37 + relativeTo100.xr) * 24.0;
                                        var relativeTo101: Entity = areaVertBot.relativeTo;
                                        value167 = value168 + areaVertBot.x * areaVertBot.relativeTo.dir;
                                    }
                                    var o1Cx35: Int = o2.cx;
                                    var o1Cx36: Float = o2.cx;
                                    var o1Xr18: Float = o2.xr;
                                    var value169: Float = (o1Cx36 + o2.xr) * 24.0;
                                    var o1Radius24: Float = o2.radius;
                                    var value170: Float = value169 + o2.radius;
                                    var widPx27: Float = areaVertBot.widPx;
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
                                        var relativeTo102: Entity = areaVertBot.relativeTo;
                                        if (areaVertBot.relativeTo.affects[0].length > 0) {
                                            var relativeTo103: Entity = areaVertBot.relativeTo;
                                            var cy66: Int = relativeTo103.cy;
                                            var cy67: Float = relativeTo103.cy;
                                            var yr34: Float = relativeTo103.yr;
                                            var value172: Float = (cy67 + relativeTo103.yr) * 24.0;
                                            var relativeTo104: Entity = areaVertBot.relativeTo;
                                            value171 = value172 - areaVertBot.relativeTo.hei * 0.5 + areaVertBot.y;
                                        } else {
                                            var relativeTo105: Entity = areaVertBot.relativeTo;
                                            var cy68: Int = relativeTo105.cy;
                                            var cy69: Float = relativeTo105.cy;
                                            var yr35: Float = relativeTo105.yr;
                                            var value173: Float = (cy69 + relativeTo105.yr) * 24.0;
                                            var hei18: Float = relativeTo105.hei;
                                            value171 = value173 - relativeTo105.hei * 0.5 + areaVertBot.y;
                                        }
                                    }
                                    var o1Cy33: Int = o2.cy;
                                    var o1Cy34: Float = o2.cy;
                                    var o1Yr17: Float = o2.yr;
                                    var value174: Float = (o1Cy34 + o2.yr) * 24.0;
                                    var o1Hei27: Float = o2.hei;
                                    var value175: Float = value174 - o2.hei * 0.5;
                                    var o1Hei28: Float = o2.hei;
                                    var value176: Float = value175 - o2.hei * 0.5;
                                    var heiPx10: Float = areaVertBot.heiPx;
                                    flag19 = value171 >= value176 - areaVertBot.heiPx * 0.5;
                                } else {
                                    flag19 = false;
                                }
                                if (flag19) {
                                    var value177: Float;
                                    if (areaVertBot.relativeTo == null) {
                                        value177 = areaVertBot.y;
                                    } else {
                                        var relativeTo106: Entity = areaVertBot.relativeTo;
                                        if (areaVertBot.relativeTo.affects[0].length > 0) {
                                            var relativeTo107: Entity = areaVertBot.relativeTo;
                                            var cy70: Int = relativeTo107.cy;
                                            var cy71: Float = relativeTo107.cy;
                                            var yr36: Float = relativeTo107.yr;
                                            var value178: Float = (cy71 + relativeTo107.yr) * 24.0;
                                            var relativeTo108: Entity = areaVertBot.relativeTo;
                                            value177 = value178 - areaVertBot.relativeTo.hei * 0.5 + areaVertBot.y;
                                        } else {
                                            var relativeTo109: Entity = areaVertBot.relativeTo;
                                            var cy72: Int = relativeTo109.cy;
                                            var cy73: Float = relativeTo109.cy;
                                            var yr37: Float = relativeTo109.yr;
                                            var value179: Float = (cy73 + relativeTo109.yr) * 24.0;
                                            var hei19: Float = relativeTo109.hei;
                                            value177 = value179 - relativeTo109.hei * 0.5 + areaVertBot.y;
                                        }
                                    }
                                    var o1Cy35: Int = o2.cy;
                                    var o1Cy36: Float = o2.cy;
                                    var o1Yr18: Float = o2.yr;
                                    var value180: Float = (o1Cy36 + o2.yr) * 24.0;
                                    var o1Hei29: Float = o2.hei;
                                    var value181: Float = value180 - o2.hei * 0.5;
                                    var o1Hei30: Float = o2.hei;
                                    var value182: Float = value181 + o2.hei * 0.5;
                                    var heiPx11: Float = areaVertBot.heiPx;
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
                                    var relativeTo110: Entity = areaVertBot.relativeTo;
                                    var cx38: Int = relativeTo110.cx;
                                    var cx39: Float = relativeTo110.cx;
                                    var xr20: Float = relativeTo110.xr;
                                    var value184: Float = cx39 + relativeTo110.xr;
                                    var relativeTo111: Entity = areaVertBot.relativeTo;
                                    value183 = value184 * 24.0 + areaVertBot.x * areaVertBot.relativeTo.dir;
                                }
                                var value185: Float;
                                if (areaVertBot.relativeTo == null) {
                                    value185 = areaVertBot.y;
                                } else {
                                    var relativeTo112: Entity = areaVertBot.relativeTo;
                                    if (areaVertBot.relativeTo.affects[0].length > 0) {
                                        var relativeTo113: Entity = areaVertBot.relativeTo;
                                        var cy74: Int = relativeTo113.cy;
                                        var cy75: Float = relativeTo113.cy;
                                        var yr38: Float = relativeTo113.yr;
                                        var value186: Float = cy75 + relativeTo113.yr;
                                        var relativeTo114: Entity = areaVertBot.relativeTo;
                                        value185 = value186 * 24.0 - areaVertBot.relativeTo.hei * 0.5 + areaVertBot.y;
                                    } else {
                                        var relativeTo115: Entity = areaVertBot.relativeTo;
                                        var cy76: Int = relativeTo115.cy;
                                        var cy77: Float = relativeTo115.cy;
                                        var yr39: Float = relativeTo115.yr;
                                        var value187: Float = cy77 + relativeTo115.yr;
                                        var hei20: Float = relativeTo115.hei;
                                        value185 = value187 * 24.0 - relativeTo115.hei * 0.5 + areaVertBot.y;
                                    }
                                }
                                var o1Cx37: Int = o2.cx;
                                var o1Cx38: Float = o2.cx;
                                var o1Xr19: Float = o2.xr;
                                var value188: Float = (o1Cx38 + o2.xr) * 24.0;
                                var o1Cy37: Int = o2.cy;
                                var o1Cy38: Float = o2.cy;
                                var o1Yr19: Float = o2.yr;
                                var value189: Float = (o1Cy38 + o2.yr) * 24.0;
                                var o1Hei31: Float = o2.hei;
                                var value190: Float = value189 - o2.hei * 0.5;
                                var widPx28: Float = areaVertBot.widPx;
                                var value191: Float = areaVertBot.widPx / 24.0 * 24.0 * 0.5;
                                var o1Radius25: Float = o2.radius;
                                var value192: Float = value191 + o2.radius;
                                var widPx29: Float = areaVertBot.widPx;
                                var wid: Float = areaVertBot.widPx / 24.0;
                                var o1Radius26: Float = o2.radius;
                                flag15 = (value183 - value188) * (value183 - value188) + (value185 - value190) * (value185 - value190) <= value192 * (wid * 24.0 * 0.5 + o2.radius);
                            } else {
                                var value194: Float;
                                if (areaVertBot.relativeTo == null) {
                                    value194 = areaVertBot.x;
                                } else {
                                    var relativeTo116: Entity = areaVertBot.relativeTo;
                                    var cx40: Int = relativeTo116.cx;
                                    var cx41: Float = relativeTo116.cx;
                                    var xr21: Float = relativeTo116.xr;
                                    var value195: Float = cx41 + relativeTo116.xr;
                                    var relativeTo117: Entity = areaVertBot.relativeTo;
                                    value194 = value195 * 24.0 + areaVertBot.x * areaVertBot.relativeTo.dir;
                                }
                                var o1Cx39: Int = o2.cx;
                                var o1Cx40: Float = o2.cx;
                                var o1Xr20: Float = o2.xr;
                                var value196: Float = (o1Cx40 + o2.xr) * 24.0;
                                var widPx30: Float = areaVertBot.widPx;
                                var value197: Float = value194 - areaVertBot.widPx * 0.5;
                                var o1Radius27: Float = o2.radius;
                                var flag20: Bool;
                                if (value196 >= value197 - o2.radius * 0.75) {
                                    var value198: Float;
                                    if (areaVertBot.relativeTo == null) {
                                        value198 = areaVertBot.x;
                                    } else {
                                        var relativeTo118: Entity = areaVertBot.relativeTo;
                                        var cx42: Int = relativeTo118.cx;
                                        var cx43: Float = relativeTo118.cx;
                                        var xr22: Float = relativeTo118.xr;
                                        var value199: Float = cx43 + relativeTo118.xr;
                                        var relativeTo119: Entity = areaVertBot.relativeTo;
                                        value198 = value199 * 24.0 + areaVertBot.x * areaVertBot.relativeTo.dir;
                                    }
                                    var o1Cx41: Int = o2.cx;
                                    var o1Cx42: Float = o2.cx;
                                    var o1Xr21: Float = o2.xr;
                                    var value200: Float = o1Cx42 + o2.xr;
                                    var widPx31: Float = areaVertBot.widPx;
                                    var value201: Float = value198 + areaVertBot.widPx * 0.5;
                                    var o1Radius28: Float = o2.radius;
                                    flag20 = value200 * 24.0 < value201 + o2.radius * 0.75;
                                } else {
                                    flag20 = false;
                                }
                                var flag21: Bool;
                                if (flag20) {
                                    var value202: Float;
                                    if (areaVertBot.relativeTo == null) {
                                        value202 = areaVertBot.y;
                                    } else {
                                        var relativeTo120: Entity = areaVertBot.relativeTo;
                                        if (areaVertBot.relativeTo.affects[0].length > 0) {
                                            var relativeTo121: Entity = areaVertBot.relativeTo;
                                            var cy78: Int = relativeTo121.cy;
                                            var cy79: Float = relativeTo121.cy;
                                            var yr40: Float = relativeTo121.yr;
                                            var value203: Float = cy79 + relativeTo121.yr;
                                            var relativeTo122: Entity = areaVertBot.relativeTo;
                                            value202 = value203 * 24.0 - areaVertBot.relativeTo.hei * 0.5 + areaVertBot.y;
                                        } else {
                                            var relativeTo123: Entity = areaVertBot.relativeTo;
                                            var cy80: Int = relativeTo123.cy;
                                            var cy81: Float = relativeTo123.cy;
                                            var yr41: Float = relativeTo123.yr;
                                            var value204: Float = cy81 + relativeTo123.yr;
                                            var hei21: Float = relativeTo123.hei;
                                            value202 = value204 * 24.0 - relativeTo123.hei * 0.5 + areaVertBot.y;
                                        }
                                    }
                                    var o1Cy39: Int = o2.cy;
                                    var o1Cy40: Float = o2.cy;
                                    var o1Yr20: Float = o2.yr;
                                    var value205: Float = (o1Cy40 + o2.yr) * 24.0;
                                    var o1Hei32: Float = o2.hei;
                                    var value206: Float = value205 - o2.hei * 0.5;
                                    var heiPx12: Float = areaVertBot.heiPx;
                                    var value207: Float = value202 - areaVertBot.heiPx * 0.5;
                                    var o1Radius29: Float = o2.radius;
                                    flag21 = value206 >= value207 - o2.radius * 0.75;
                                } else {
                                    flag21 = false;
                                }
                                if (flag21) {
                                    var value208: Float;
                                    if (areaVertBot.relativeTo == null) {
                                        value208 = areaVertBot.y;
                                    } else {
                                        var relativeTo124: Entity = areaVertBot.relativeTo;
                                        if (areaVertBot.relativeTo.affects[0].length > 0) {
                                            var relativeTo125: Entity = areaVertBot.relativeTo;
                                            var cy82: Int = relativeTo125.cy;
                                            var cy83: Float = relativeTo125.cy;
                                            var yr42: Float = relativeTo125.yr;
                                            var value209: Float = cy83 + relativeTo125.yr;
                                            var relativeTo126: Entity = areaVertBot.relativeTo;
                                            value208 = value209 * 24.0 - areaVertBot.relativeTo.hei * 0.5 + areaVertBot.y;
                                        } else {
                                            var relativeTo127: Entity = areaVertBot.relativeTo;
                                            var cy84: Int = relativeTo127.cy;
                                            var cy85: Float = relativeTo127.cy;
                                            var yr43: Float = relativeTo127.yr;
                                            var value210: Float = cy85 + relativeTo127.yr;
                                            var hei22: Float = relativeTo127.hei;
                                            value208 = value210 * 24.0 - relativeTo127.hei * 0.5 + areaVertBot.y;
                                        }
                                    }
                                    var o1Cy41: Int = o2.cy;
                                    var o1Cy42: Float = o2.cy;
                                    var o1Yr21: Float = o2.yr;
                                    var value211: Float = (o1Cy42 + o2.yr) * 24.0;
                                    var o1Hei33: Float = o2.hei;
                                    var value212: Float = value211 - o2.hei * 0.5;
                                    var heiPx13: Float = areaVertBot.heiPx;
                                    var value213: Float = value208 + areaVertBot.heiPx * 0.5;
                                    var o1Radius30: Float = o2.radius;
                                    flag15 = value212 < value213 + o2.radius * 0.75;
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
                if (flag15 && o2.canBeHitBy(this) && o2.canBeDetected() && o2.get_pf() != null && o2.get_pf() != super.get_pf()) {
                    var oldSkill6: OldSkill = super.getOldSkill("ccBot");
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
