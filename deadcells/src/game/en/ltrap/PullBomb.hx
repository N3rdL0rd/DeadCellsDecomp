// This file has been completely decompiled.
package en.ltrap;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.slib.HSprite;

class PullBomb extends en.LevelTrap {
    public static var __eclids: Array<Int> = [49418, 41441, 38538];

    public var skill: OldSkill;
    @:s public var warnLevel: Float = 0.0;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        super(lvl, x, y);
        this.xr = this.yr = 0.5;
        this.radius = 24.0 * (cast Const.value0("PullBombRadius"));
        this.hei = 24.0;
        super.disableAllPhysics();
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "trapRound", 0.5, 0.5, Const.DP_FOREGROUND, null, null, null);
        super.setGlowColor(9236735, null, null, null);
    }

    public override function init(): Void {
        super.init();
        this.skill = new OldSkill("shoot", this, null);
        this.skill.setTimers(Const.value0("PullBombTiming"), cast Const.value1("PullBombTiming"), null);
        this.skill.dynOnChargeStart = function() {
        this._level.fx.pullTrapTrigger((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.radius, 4308567);
        this._level.lAudio.playEventAt(hxd.Res.sfx.env.trap_pull_charge, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
    };
        this.skill.dynOnCharging = function(r): Void { this._level.fx.pullTrapCharge((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.radius, r, 4308567); };
        this.skill.dynOnExecute = function(_arg: Float) {
        var truelleData: Data.Truelle;
        var values: Array<Float>;
        var a: tool.atk.AttackData;
        this._level.lAudio.playEventAt(hxd.Res.sfx.env.trap_pull_explode, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        var value: Null<Float> = 0.2;
        var value2: Null<Float> = 0.5;
        if (value2 == null) {
            value2 = 0.1;
        }
        if (value == null) {
            value = 0.35;
        }
        this._level.fx.customMask(16763904, cast(value, Float), 0.04, cast(value2, Float), cast(value2, Float) * 1.5, null);
        this._level.fx.pullTrapDeflagration((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.radius, 16757504);
        for (e in this._level.getEntities(Entity)) {
            if (this.tryToApplyForce(e, -0.85)) {
                if (this.isOpponent(e)) {
                    if (Data.truelle == null) {
                        truelleData = null;
                    } else {
                        truelleData = Data.truelle.byId.get("PullBombHeroDmg");
                    }
                    if (truelleData == null) {
                        values = null;
                    } else {
                        values = truelleData.value0;
                    }
                    a = tool.atk.AttackUtils.createFromMob(this, values, null);
                } else {
                    if (Data.truelle == null) {
                        truelleData = null;
                    } else {
                        truelleData = Data.truelle.byId.get("PullBombMobDmg");
                    }
                    if (truelleData == null) {
                        values = null;
                    } else {
                        values = truelleData.value0;
                    }
                    a = tool.atk.AttackUtils.createFromMob(this, values, null);
                }
                a.addTag(19);
                a.dmgMultiplier *= 0.1 + 0.9 * this.getDistIntensity(e);
                a.addTag(7);
                a.addTag(9);
                a.dmgType = DamageType.Electricity;
                tool.atk.AttackUtils.hit(a, e);
                if (a.isSuccess()) {
                    e.setAffectS(8, this.isOpponent(e) ? Const.value1("PullBombHeroDmg") : Const.value1("PullBombMobDmg"));
                }
            }
        }
    };
    }

    public function tryToApplyForce(e: Entity, pow: Float): Bool {
        if (!Std.is(e, en.Mob) && (!e._targetable || !super.isOpponent(e))) {
            return false;
        }
        if (e.life <= 0 || e.destroyed || this.getDistIntensity(e) <= 0.0 || !e.canBeHitBy(this)) {
            return false;
        }
        var dr: Float = 0.4 + 0.6 * this.getDistIntensity(e);
        if (e.affects[3].length > 0) {
            dr *= 0.2;
        }
        if (e.affects[11].length > 0) {
            dr *= 0.1;
        }
        var a: Float = Math.atan2((this.cy + this.yr) * 24.0 - this.hei * 0.5 - ((e.cy + e.yr) * 24.0 - e.hei * 0.5), (this.cx + this.xr) * 24.0 - (e.cx + e.xr) * 24.0);
        var py: Float = Math.sin(a) * pow * dr;
        if (!e.cd.hasSetS("pullBombInitialGrab", 3.0, false)) {
            var f: Float = 0.2;
            e.dx *= f;
            e.dy *= f;
            e.bdx *= f;
            e.bdy *= f;
        }
        var value: Float = Math.cos(a) * pow * dr;
        var flag: Bool;
        if (e._level != null) {
            if (e.getLevelMap() != null) {
                if (e.getLevelMap().hasColl(e.cx, e.cy + 1) && e.yr >= e.getLevelMap().getGroundYr(e.cx, e.cy, e.xr, e.yr) && e.dy == 0.0) {
                    flag = true;
                } else {
                    if (!e.ignoreSlopes && Math.abs(e.dy) < 0.1) {
                        var levelMap: LevelMap = e.getLevelMap();
                        var cx: Int = e.cx;
                        var cy: Int = e.cy;
                        flag = cx >= 0 && cx < levelMap.wid && cy >= 0 && cy < levelMap.hei && levelMap.collisions[cx + cy * levelMap.wid] & 512 != 0;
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
        e.bump(value, (flag ? ((py < 0.0 ? -py : py) <= 0.05 ? 0.0 : py) : py), null);
        e.setAffectS(68, 0.1);
        if (!e.cd.hasSetS("PullBombBlink", 0.06, false)) {
            var n: Int = (this.getDistIntensity(e) >= 0.5 ? 16754176 : 3057105);
            e.colorBlink(n, dr, 0.15);
        }
        return true;
    }

    public override function get_shootX(): Float {
        return (this.cx + this.xr) * 24.0;
    }

    public override function get_shootY(): Float {
        return (this.cy + this.yr) * 24.0 - this.hei * 0.5;
    }

    public override function dispose(): Void {
        super.dispose();
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var spr: HSprite = this.spr;
        spr.y -= this.hei * 0.5;
        if (this.warnLevel > 0.0 && !this.cd.hasSetF("warnFx", 0.03 * this.cd.baseFps, false)) {
            this._level.fx.pullTrapRadius((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.radius, this.warnLevel, 16711680);
        }
        var cd3: tool.Cooldown = this.cd;
        var frames: Float = 0.03 * this.cd.baseFps;
        var flag: Bool;
        if (cd3.has("readyFx")) {
            flag = true;
        } else {
            cd3.setF("readyFx", frames, false);
            flag = false;
        }
        if (!flag && this.skill.isReady()) {
            this._level.fx.pullTrapReady((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 4308567);
        }
    }

    public function getDistIntensity(e: Entity): Float {
        var r: Float = (Std.is(e, en.Mob) ? this.radius + 72.0 : this.radius);
        var dist: Float;
        if (e == null) {
            dist = 99999.0;
        } else {
            var xPx: Float = (this.cx + this.xr) * 24.0;
            var centerY: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            var eX: Float = (e.cx + e.xr) * 24.0;
            var eCenterY: Float = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
            dist = Math.sqrt((xPx - eX) * (xPx - eX) + (centerY - eCenterY) * (centerY - eCenterY));
        }
        var value6: Float = 1.0 - dist / (r + e.radius);
        if (value6 < 0.0) {
            return 0.0;
        }
        return (value6 > 1.0 ? 1.0 : value6);
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        this.warnLevel = 0.0;
        var e2: Entity;
        if (this.skill.isReady()) {
            var e: tool.Team.TeamIterator;
            if (this._team == null) {
                e = null;
            } else {
                var team: tool.Team = this._team;
                e = team.opponentsIterator.reset(team);
            }
            while (e.hasNext()) {
                e2 = e.next();
                var flag: Bool;
                if (e2.life > 0 && !e2.destroyed && e2.canBeHitBy(this)) {
                    if (e2.affects[48].length <= 0) {
                        var ray0Var397_2: Bool;
                        ray0Var397_2 = this.sightCheck(e2);
                        flag = !ray0Var397_2;
                    } else {
                        flag = true;
                    }
                } else {
                    flag = true;
                }
                if (flag) {
                    continue;
                }
                if (this.getDistIntensity(e2) > 0.0) {
                    var skill: OldSkill;
                    skill = this.skill;
                    this.skill.prepare(null);
                    break;
                }
                var dist: Float;
                if (e2 == null) {
                    dist = 99999.0;
                } else {
                    var cx4: Int = this.cx;
                    var cx5: Float = this.cx;
                    var xr3: Float = this.xr;
                    var value2: Float = (cx5 + this.xr) * 24.0;
                    var cy4: Int = this.cy;
                    var cy5: Float = this.cy;
                    var yr3: Float = this.yr;
                    var value3: Float = (cy5 + this.yr) * 24.0;
                    var hei4: Float = this.hei;
                    var value4: Float = value3 - this.hei * 0.5;
                    var e1Cx5: Int = e2.cx;
                    var e1Cx6: Float = e2.cx;
                    var e1Xr2: Float = e2.xr;
                    var value5: Float = (e1Cx6 + e2.xr) * 24.0;
                    var e1Cy5: Int = e2.cy;
                    var e1Cy6: Float = e2.cy;
                    var e1Yr2: Float = e2.yr;
                    var value6: Float = (e1Cy6 + e2.yr) * 24.0;
                    var e1Hei3: Float = e2.hei;
                    var value7: Float = value6 - e2.hei * 0.5;
                    dist = Math.sqrt((value2 - value5) * (value2 - value5) + (value4 - value7) * (value4 - value7));
                }
                if (24.0 * (cast Const.value1("PullBombRadius")) + e2.radius >= dist) {
                    var warnLevel: Float;
                    warnLevel = this.warnLevel;
                    var dist: Float;
                    if (e2 == null) {
                        dist = 99999.0;
                    } else {
                        var distSq: Float;
                        if (e2 == null) {
                            distSq = 99999.0;
                        } else {
                            var cx6: Int = this.cx;
                            var cx7: Float = this.cx;
                            var xr4: Float = this.xr;
                            var value10: Float = cx7 + this.xr;
                            var e1Cx7: Int = e2.cx;
                            var e1Cx8: Float = e2.cx;
                            var e1Xr3: Float = e2.xr;
                            var value11: Float = value10 - (e1Cx8 + e2.xr);
                            var cy6: Int = this.cy;
                            var cy7: Float = this.cy;
                            var yr4: Float = this.yr;
                            var value12: Float = cy7 + this.yr;
                            var hei2: Float = this.hei;
                            var value13: Float = value12 - 0.020833333333333332 * this.hei;
                            var e1Cy7: Int = e2.cy;
                            var e1Cy8: Float = e2.cy;
                            var e1Yr3: Float = e2.yr;
                            var value14: Float = e1Cy8 + e2.yr;
                            var e1Hei: Float = e2.hei;
                            var value15: Float = value13 - (value14 - 0.020833333333333332 * e2.hei);
                            distSq = value11 * value11 + value15 * value15;
                        }
                        dist = Math.sqrt(distSq);
                    }
                    var value16: Float = 1.0 - (dist - (cast Const.value0("PullBombRadius"))) / ((cast Const.value1("PullBombRadius")) - (cast Const.value0("PullBombRadius")));
                    var warnLevel3: Float = (value16 < warnLevel ? warnLevel : value16);
                    this.warnLevel = warnLevel3;
                }
            }
        }
        if (this.skill.chargeF > 0.0) {
            for (e2 in this._level.getEntities(Entity)) {
                this.tryToApplyForce(e2, Const.value0("PullBombPhysics"));
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.ltrap.PullBomb.__eclids;
    }
}
