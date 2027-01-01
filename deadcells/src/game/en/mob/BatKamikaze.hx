// This file has been completely decompiled.
package en.mob;

import level.LevelMap;
import level.LevelTypes.SpotFlags;

class BatKamikaze extends en.mob.BatKamikazeTemplate {
    public static var __eclids: Array<Int> = [63499, 12619, 7586, 32068, 38538];

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "BatKamikaze", dmgTier, lifeTier);
        this.offAng = Math.random() * 6.28;
        this.offAngDir = Std.random(2) * 2 - 1;
        this.offDist = 20.0;
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.BatKamikaze {
        var e: en.mob.BatKamikaze = new en.mob.BatKamikaze(lvl, x, y, dmgTier, lifeTier);
        tool.EntityHelper.EntityInit.spawn(e);
    }

    @:generated public static function explode(source: Entity, inf: Data.Mob_skill): Void {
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
                    var value8: Float = value7 - 0.020833333333333332 * e.hei;
                    distSq = value4 * value4 + (value6 - value8) * (value6 - value8);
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
        for (entity in source._level.listCurrentQuadElements) {
            var dist: Float;
            if (entity == null) {
                dist = 99999.0;
            } else {
                var distSq: Float;
                if (entity == null) {
                    distSq = 99999.0;
                } else {
                    var sourceCx7: Int = source.cx;
                    var sourceCx8: Float = source.cx;
                    var sourceXr4: Float = source.xr;
                    var value19: Float = sourceCx8 + source.xr;
                    var entityCx: Int = entity.cx;
                    var entityCx2: Float = entity.cx;
                    var entityXr: Float = entity.xr;
                    var value20: Float = value19 - (entityCx2 + entity.xr);
                    var sourceCy7: Int = source.cy;
                    var sourceCy8: Float = source.cy;
                    var sourceYr4: Float = source.yr;
                    var value21: Float = sourceCy8 + source.yr;
                    var sourceHei4: Float = source.hei;
                    var value22: Float = value21 - 0.020833333333333332 * source.hei;
                    var entityCy: Int = entity.cy;
                    var entityCy2: Float = entity.cy;
                    var entityYr: Float = entity.yr;
                    var value23: Float = entityCy2 + entity.yr;
                    var entityHei: Float = entity.hei;
                    var value24: Float = value23 - 0.020833333333333332 * entity.hei;
                    distSq = value20 * value20 + (value22 - value24) * (value22 - value24);
                }
                dist = Math.sqrt(distSq);
            }
            var infProps2: Data.Mob_skill_props = inf.props;
            if (dist < cast(inf.props.distance, Float)) {
                tool.atk.AttackUtils.createFromMobAndHit(source, inf.power, null, entity);
            }
        }
        source._level.fx.deflagration((source.cx + source.xr) * 24.0, (source.cy + source.yr) * 24.0 - source.hei * 0.5, cast(inf.props.distance, Float) * 24.0, 16719904, 5687704);
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "doorBreaker", 0.5, 0.5, Const.DP_FOREGROUND, true, null, null);
        this.spr.get_anim().registerStateAnim("doorBreakerSleep", 1, null, () -> !this.awake);
        this.spr.get_anim().registerStateAnim("doorBreaker", 0, 0.5, null);
    }

    public override function dropLoot(): Void {
        if (!this.cd.has("suicided")) {
            super.dropLoot();
        }
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: Data.Mob_skill = super.getOldSkillInfos("core");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addSurroundingCircle(inf.radius);
        atk.canUse = function(): Bool {
        var tx: Float = this.get_tx();
        var ty: Float = this.get_ty();
        var xPx: Float = (this.cx + this.xr) * 24.0;
        var centerY: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        return Math.sqrt((xPx - tx) * (xPx - tx) + (centerY - ty) * (centerY - ty)) <= 36.0;
    };
        atk.dynOnChargeStart = () -> {
        this.move.stop();
        atk.playChargeSfx(null, null);
        this.dx *= 0.5;
        this.dy *= 0.5;
        return;
    };
        atk.dynOnCharging = function(r: Float) {
        if (!this.cd.hasSetF("batBlink", (0.1 * this.cd.baseFps : Float), false)) {
            this.colorBlink(16711680, cast 1, 0.1);
        }
    };
        atk.dynOnExecute = function(value3: Float): Void {
            atk.playReleaseSfx(null, null);
            this._level.viewport.shakeS(1.0, 1.0, 0.5);
            en.mob.BatKamikazeTemplate.explode(this, inf);
            if (this.diffLayer >= 1) {
                var inf2: Data.Mob_skill = this.getOldSkillInfos("sub");
                var n: Null<Int> = inf2.props.count;
                var base: Float = 6.28 / cast(n, Int);
                var s: Null<Float> = inf2.props.speed;
                for (i in 0...n) {
                    var a: Float = base + 6.28 * i / cast(n, Int);
                    var e: en.gr.EnemyFloatingGrenade = new en.gr.EnemyFloatingGrenade(this);
                    e.init();
                    e.cd.setF("gTimer", (inf2.charge + 0.3 * i / (cast(n, Int) - 1) : Float) * e.cd.baseFps, false);
                    e.throwFree(Math.cos(a) * cast(s, Float), Math.sin(a) * cast(s, Float));
                    e.frict = 0.9;
                    e.onTrigger = () -> en.mob.BatKamikazeTemplate.explode(e, inf2);
                }
            }
            this.markAsSuicided();
            this.kill();
        };
        var inf2: Data.Mob_skill = super.getOldSkillInfos("turbo");
        var atk2: tool.skill.OldMobSkill = super.createOldMobSkill(inf2);
        atk2.addSurroundingCircle(inf2.radius);
        atk2.dynOnExecute = (inf) -> {
        this.cd.setF("turbo", cast(inf2.props.duration, Float) * this.cd.baseFps, false);
        return;
    };
    }

    public override function get_shootX(): Float {
        return (this.cx + this.xr) * 24.0;
    }

    public override function get_shootY(): Float {
        return (this.cy + this.yr) * 24.0 - this.hei * 0.5;
    }

    public override function behaviourAi(): Void {
        var value: Float = (this.cd.has("turbo") ? 1.5 : 0.5);
        var moveSpeedMul: Float = super.getMoveSpeedMul();
        super.get_mvFly().speed = value * moveSpeedMul;
        super.behaviourAi();
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.awake) {
            if (this.cd.has("turbo")) {
                this._level.fx.tailLine(this, 14867741, 1.0, 2.0, null);
            } else {
                this._level.fx.tailLine(this, 2676591, 0.6, 1.0, null);
            }
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var chargeF2: Float = super.getOldSkill("core").chargeF;
        if (chargeF2 > 0.0) {
            this.dx *= 0.6;
            this.dy *= 0.6;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.BatKamikaze.__eclids;
    }
}
