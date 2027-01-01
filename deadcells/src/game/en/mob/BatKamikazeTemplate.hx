// This file has been completely decompiled.
package en.mob;

import level.LevelMap;
import level.LevelTypes.SpotFlags;

class BatKamikazeTemplate extends en.mob.Bat {
    public static function explode(source: Entity, inf: Data.Mob_skill): Void {
        var pickLimit: Null<Int> = null;
        var e: tool.Team.TeamIterator;
        if (source._team == null) {
            e = null;
        } else {
            var team: tool.Team = source._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e: Entity = e.next();
            var dist: Float;
            if (e == null) {
                dist = 99999.0;
            } else {
                var distSq: Float;
                if (e == null) {
                    distSq = 99999.0;
                } else {
                    var sourceCx2: Int = source.cx;
                    var sourceCx: Float = source.cx;
                    var sourceXr: Float = source.xr;
                    var value3: Float = sourceCx + source.xr;
                    var e1Cx: Int = e.cx;
                    var e1Cx2: Float = e.cx;
                    var e1Xr: Float = e.xr;
                    var value4: Float = value3 - (e1Cx2 + e.xr);
                    var sourceCy: Int = source.cy;
                    var sourceCy2: Float = source.cy;
                    var sourceYr: Float = source.yr;
                    var value5: Float = sourceCy2 + source.yr;
                    var sourceHei: Float = source.hei;
                    var value6: Float = value5 - 0.020833333333333332 * source.hei;
                    var e1Cy2: Int = e.cy;
                    var e1Cy3: Float = e.cy;
                    var e1Yr: Float = e.yr;
                    var value7: Float = e1Cy3 + e.yr;
                    var e1Hei: Float = e.hei;
                    var value8: Float = value6 - (value7 - 0.020833333333333332 * e.hei);
                    distSq = value4 * value4 + value8 * value8;
                }
                dist = Math.sqrt(distSq);
            }
            var infProps: Data.Mob_skill_props = inf.props;
            var flag: Bool;
            if (cast(inf.props.distance, Float) >= dist) {
                flag = source.sightCheck(e);
            } else {
                flag = false;
            }
            if (flag) {
                var infPower: Dynamic = inf.power;
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(source, inf.power, null);
                a.addTag(9);
                tool.atk.AttackUtils.hit(a, e);
                var cx: Int = e.cx;
                var dir: Int;
                if (e == null) {
                    dir = source.dir;
                } else {
                    var sourceCx5: Int = source.cx;
                    var sourceCx6: Float = source.cx;
                    var sourceXr3: Float = source.xr;
                    var value11: Float = sourceCx6 + source.xr;
                    var e1Cx7: Int = e.cx;
                    var e1Cx8: Float = e.cx;
                    var e1Xr3: Float = e.xr;
                    if ((e1Cx8 + e.xr) * 24.0 < value11 * 24.0) {
                        dir = -1;
                    } else {
                        dir = 1;
                    }
                }
                var rand: Float = dir * (0.5 + Math.random() * 0.19999999999999996);
                var sourceCy5: Int = source.cy;
                var sourceCy6: Float = source.cy;
                var sourceYr3: Float = source.yr;
                var value13: Float = (sourceCy6 + source.yr) * 24.0;
                var sourceHei3: Float = source.hei;
                var value14: Float = value13 - source.hei * 0.5;
                var e1Cy7: Int = e.cy;
                var e1Cy8: Float = e.cy;
                var e1Yr3: Float = e.yr;
                var value15: Float = e1Cy8 + e.yr;
                var e1Hei3: Float = e.hei;
                var n52: Int = (value14 < value15 * 24.0 - e.hei * 0.5 ? 1 : -1);
                var value16: Float = n52;
                var random: Float = Math.random();
                e.bump(rand, value16 * (0.2 + random * 0.09999999999999998), null);
                if (a.isSuccess()) {
                    e.setAffectS(8, 1.0);
                }
            }
        }
        source._level.fx.deflagration((source.cx + source.xr) * 24.0, (source.cy + source.yr) * 24.0 - source.hei * 0.5, cast(inf.props.distance, Float) * 24.0, 16719904, 5687704);
    }

    @:s public var offAng: Float;
    @:s public var offAngDir: Int;
    @:s public var offDist: Float;

    public function new(lvl: pr.Level, x: Int, y: Int, kind: String, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, kind, dmgTier, lifeTier);
        this.offAng = 0.0;
        this.offAngDir = 0;
        this.offDist = 0.0;
        super.disableRepellingForS(99999.0, true);
    }

    @:generated public static var __eclids: Array<Int> = [12619, 7586, 32068, 38538];

    public function get_tx(): Float {
        var aTargetX: Float;
        var dir: Int;
        if (this.aTarget != null) {
            var aTarget3: Entity = this.aTarget;
            var aTarget2: Entity = this.aTarget;
            aTargetX = (aTarget3.cx + aTarget3.xr) * 24.0;
            if (aTarget2 == null) {
                dir = this.dir;
            } else {
                dir = ((aTarget2.cx + aTarget2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
        } else {
            return (this.cx + this.xr) * 24.0;
        }
        return aTargetX - dir * 45;
    }

    public function get_ty(): Float {
        if (this.aTarget != null) {
            var aTarget: Entity = this.aTarget;
            return (aTarget.cy + aTarget.yr) * 24.0 - aTarget.hei * 0.5 - 15.0;
        }
        return (this.cy + this.yr) * 24.0 - this.hei * 0.5;
    }

    public override function get_shootX(): Float {
        return (this.cx + this.xr) * 24.0;
    }

    public override function get_shootY(): Float {
        return (this.cy + this.yr) * 24.0 - this.hei * 0.5;
    }

    public override function canWakeUp(): Bool {
        if (super.canWakeUp()) {
            return !this.cd.has("wakeLock");
        }
        return false;
    }

    public override function wakeUp(): Void {
    super.wakeUp();
    for (e in this._level.getEntities(en.mob.BatKamikazeTemplate)) {
        var inRange: Bool;
        if (e != this && !e.awake) {
            var dist: Float;
            if (e == null) {
                dist = 99999.0;
            } else {
                var distSq: Float;
                if (e == null) {
                    distSq = 99999.0;
                } else {
                    var dx: Float = this.cx + this.xr - (e.cx + e.xr);
                    var centerY: Float = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                    distSq = dx * dx + centerY * centerY;
                }
                dist = Math.sqrt(distSq);
            }
            inRange = dist <= 4.0;
        } else {
            inRange = false;
        }
        if (inRange) {
            var eCd: tool.Cooldown = e.cd;
            eCd.setS("wakeLock", 0.7 + Math.random() * 0.20000000000000007, false);
        }
    }
}

    public override function behaviourAi(): Void {
        this.offAng += 0.25 * this.offAngDir;
        if (!this.cd.has("offDir")) {
            var cd2: tool.Cooldown = this.cd;
            cd2.setS("offDir", (1.0 + Math.random() * 0.5), false);
            this.offAngDir = Std.random(2) * 2 - 1;
        }
        if (this.aTarget != null && this.awake) {
            this.move.gotoPixel(this.get_tx(), this.get_ty());
            this.dx += Math.cos(this.offAng) * 0.008;
            this.dy += Math.sin(this.offAng) * 0.008;
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (!this.awake) {
            this.dx *= 0.5;
            this.dy *= 0.5;
        }
        if (!this.awake && !this.cd.hasSetF("deinterlaceBat", 0.1 * this.cd.baseFps, false)) {
            for (e in this._level.getEntities(en.mob.BatKamikazeTemplate)) {
                var flag: Bool;
                if (e != this && e.life > 0 && !e.destroyed && !e.awake) {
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
                    flag = dist <= 6.0;
                } else {
                    flag = false;
                }
                if (flag) {
                    var a: Float = (e == null ? 0.0 : Math.atan2((e.cy + e.yr) * 24.0 - e.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (e.cx + e.xr) * 24.0 - (this.cx + this.xr) * 24.0));
                    var levelMap: LevelMap = this.getLevelMap();
                    var leftCx: Int = this.cx - 1;
                    var cy2: Int = this.cy;
                    if (!(levelMap.hasColl(leftCx, cy2))) {
                        this.dx -= Math.cos(a) * 0.1;
                    }
                    var levelMap2: LevelMap = this.getLevelMap();
                    var rightECx: Int = e.cx + 1;
                    var eCy: Int = e.cy;
                    if (!(levelMap2.hasColl(rightECx, eCy))) {
                        e.dx += Math.cos(a) * 0.1;
                    }
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.BatKamikazeTemplate.__eclids;
    }
}
