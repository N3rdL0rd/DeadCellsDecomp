// This file has been completely decompiled.
package tool.weap.sh;

import level.LevelMap;
import level.LevelTypes.SpotFlags;

class AreaShield extends tool.weap.BaseShield {
    public var hasTriggeredBonusAreaThisFrame: Bool;

    public function new(o: en.Hero, i: tool.InventItem) {
        this.hasTriggeredBonusAreaThisFrame = false;
        super(o, i);
        this.holdAnimId = "blockPunishementShield";
        this.parryAnimId = "blockEndPunishementShield";
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.hasTriggeredBonusAreaThisFrame) {
            this.hasTriggeredBonusAreaThisFrame = false;
        }
    }

    public function areaEffect(excluded: Entity, crit: Bool): Void {
        var pickLimit: Null<Int> = null;
        var owner2: en.Hero = this.owner;
        var owner3: en.Hero = this.owner;
        this.owner._level.fx.radiusExplosion((owner2.cx + owner2.xr) * 24.0, (owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5, cast(super.get_curSkillInf().props.range, Float), 33023);
        var areaEffectHasKilled: Bool = false;
        var owner4: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner4._team == null) {
            e = null;
        } else {
            var team: tool.Team = owner4._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e: Entity = e.next();
            if (!Std.is(e, en.Mob)) {
                continue;
            }
            var inRange: Bool;
            if (e != excluded && e.canBeHitBy(this.owner)) {
                var owner5: en.Hero = this.owner;
                var dist: Float;
                if (e == null) {
                    dist = 99999.0;
                } else {
                    var distSq: Float;
                    if (e == null) {
                        distSq = 99999.0;
                    } else {
                        var cx2: Int = owner5.cx;
                        var cx3: Float = owner5.cx;
                        var xr2: Float = owner5.xr;
                        var value3: Float = cx3 + owner5.xr;
                        var e1Cx: Int = e.cx;
                        var e1Cx2: Float = e.cx;
                        var e1Xr: Float = e.xr;
                        var value4: Float = value3 - (e1Cx2 + e.xr);
                        var cy2: Int = owner5.cy;
                        var cy3: Float = owner5.cy;
                        var yr2: Float = owner5.yr;
                        var value5: Float = cy3 + owner5.yr;
                        var hei2: Float = owner5.hei;
                        var value6: Float = value5 - 0.020833333333333332 * owner5.hei;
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
                var curSkillInf: Data.Weapon_strikeChain = super.get_curSkillInf();
                var props2: Data.Weapon_strikeChain_props = curSkillInf.props;
                inRange = dist <= cast(curSkillInf.props.range, Float);
            } else {
                inRange = false;
            }
            var flag2: Bool;
            if (inRange) {
                flag2 = this.owner.sightCheck(e);
            } else {
                flag2 = false;
            }
            if (flag2) {
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
                a.dmgType = DamageType.Electricity;
                a.addTag(14);
                a.setTag(2, crit);
                a.addTag(7);
                a.addTag(12);
                tool.atk.AttackUtils.hit(a, e);
                var d: Float = e.distToCeilCase(null);
                if (d <= 16.0) {
                    var owner7: en.Hero = this.owner;
                    var fx2: Fx = this.owner._level.fx;
                    var e1Cx7: Int = e.cx;
                    var e1Cx8: Float = e.cx;
                    var e1Xr3: Float = e.xr;
                    var value11: Float = e1Cx8 + e.xr;
                    var e1Cy7: Int = e.cy;
                    var e1Cy8: Float = e.cy;
                    var e1Yr3: Float = e.yr;
                    var value12: Float = e1Cy8 + e.yr;
                    var e1Cx9: Int = e.cx;
                    var e1Cx10: Float = e.cx;
                    var e1Xr4: Float = e.xr;
                    var value13: Float = e1Cx10 + e.xr;
                    var e1Cy9: Int = e.cy;
                    var e1Cy10: Float = e.cy;
                    var e1Yr4: Float = e.yr;
                    fx2.ceilLightningBolt(value11 * 24.0, value12 * 24.0 - d * 24.0, value13 * 24.0, (e1Cy10 + e.yr) * 24.0, 0.5 + Math.random() * 0.5, 33023, 8214950, 0.66, true, null);
                }
                if (a.isSuccess()) {
                    var owner8: en.Hero = this.owner;
                    var cx: Int = e.cx;
                    var dir: Int;
                    if (e == null) {
                        dir = owner8.dir;
                    } else {
                        var cx6: Int = owner8.cx;
                        var cx7: Float = owner8.cx;
                        var xr4: Float = owner8.xr;
                        var value14: Float = cx7 + owner8.xr;
                        var e1Cx11: Int = e.cx;
                        var e1Cx12: Float = e.cx;
                        var e1Xr5: Float = e.xr;
                        if ((e1Cx12 + e.xr) * 24.0 < value14 * 24.0) {
                            dir = -1;
                        } else {
                            dir = 1;
                        }
                    }
                    var curSkillInf2: Data.Weapon_strikeChain = super.get_curSkillInf();
                    var props3: Data.Weapon_strikeChain_props = curSkillInf2.props;
                    var rand: Float = dir * cast(curSkillInf2.props.bump, Float) * (0.8 + Math.random() * 0.3999999999999999);
                    var random: Float;
                    random = Math.random();
                    e.bump(rand, -(0.2 + random * 0.09999999999999998), null);
                    var f: Float = e.getDiminishingFactor(44, 5, 15, null);
                    if (f > 0.0) {
                        var curSkillInf3: Data.Weapon_strikeChain = super.get_curSkillInf();
                        var props4: Data.Weapon_strikeChain_props = curSkillInf3.props;
                        e.setAffectS(8, f * cast(curSkillInf3.props.duration2, Float));
                    }
                    if (e.life <= 0) {
                        areaEffectHasKilled = true;
                    }
                }
            }
        }
        if (areaEffectHasKilled) {
            this.tryTriggerBonusAreaEffect(crit);
        }
    }

    public override function counterGrenade(source: en.Grenade): Void {
        super.counterGrenade(source);
        this.areaEffect(null, true);
    }

    public override function onShieldBlock(sourceAtk: tool.atk.AttackData, fullParry: Bool): Void {
        super.onShieldBlock(sourceAtk, fullParry);
        if (sourceAtk != null && (sourceAtk.hasTag(18) || sourceAtk.source != null && sourceAtk.carrier == null && !sourceAtk.hasTag(14) && !sourceAtk.hasTag(29))) {
            var e: Entity = sourceAtk.source;
            var d: Float = e.distToCeilCase(null);
            if (d <= 16.0) {
                this.owner._level.fx.ceilLightningBolt((e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0 - d * 24.0, (e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0, 0.5 + Math.random() * 0.5, 33023, 8214950, 0.66, true, null);
            }
        }
        var source: Entity = (sourceAtk != null && (sourceAtk.hasTag(18) || sourceAtk.source != null && sourceAtk.carrier == null && !sourceAtk.hasTag(14) && !sourceAtk.hasTag(29)) ? sourceAtk.source : null);
        this.areaEffect(source, fullParry);
    }

    public override function onShieldCounterSuccessful(sourceAtk: tool.atk.AttackData, fullParry: Bool): Void {
        if (sourceAtk.source.life <= 0) {
            this.tryTriggerBonusAreaEffect(fullParry);
        }
    }

    public function tryTriggerBonusAreaEffect(crit: Bool): Void {
        if (this.item.hasAffix("PunishCombo") && !this.hasTriggeredBonusAreaThisFrame) {
            this.owner.delayer.addS(null, () -> this.areaEffect(null, crit), 0.1);
            this.hasTriggeredBonusAreaThisFrame = true;
        }
    }
}
