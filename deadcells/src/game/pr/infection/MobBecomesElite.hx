// This file has been completely decompiled.
package pr.infection;

import libs.Cooldown;
import libs.Cooldown.CdInst;

class MobBecomesElite extends pr.InfectionRule {
    public var currentMobTransformed: en.Mob;
    public var infectionRange: Float;
    public var infectionDelay: Float;

    public function new(infection: pr.Infection, ruleId: String) {
        super(infection, ruleId);
        this.infectionRange = cast 7;
        this.infectionDelay = cast 4;
    }

    public override function checkData(): Void {
        if (this.infos.props.minEliteTransformationCD == null || this.infos.props.maxEliteTransformationCD == null) {
            throw "Cannot init a MobBecomesElite without the two props \"minEliteTransformationCD\" and \"maxEliteTransformationCD\" set.";
        }
    }

    public override function onActivate(): Void {
        this.currentMobTransformed = null;
    }

    public override function onDeactivate(): Void {
    }

    public override function onActiveUpdate(): Void {
        var flag: Bool;
        var reset: tool.Team.TeamMobIterator;
        var team: tool.Team;
        var mob: en.Mob;
        var value: Float;
        var value2: Float;
        var value3: Float;
        var value4: Float;
        var flag2: Bool;
        var mobCd: tool.Cooldown;
        var value5: Float;
        var get2: tool.Cooldown.ToolCdInst;
        var cdInst: tool.Cooldown.ToolCdInst;
        var cd2: Cooldown;
        var value6: Float;
        var onCompleteSpawnElite: (Void -> Void);
        var frames: Float;
        var getCdObject: CdInst;
        var getCdObject2: CdInst;
        if (!this.infection.isLessThanTenPrctMobsLeft && !this.infection.get_isInGracePeriod()) {
            var n: Null<Int> = 0;
            var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = super.get_game().curLevel.map.infos.flagsProps;
            if (null != null) {
                flag = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
            } else {
                if (null != null) {
                    flag = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (null != null) {
                        flag = infosFlagsProps.gameplayFlags & 1 << cast(null, Int) != 0;
                    } else {
                        if (n != null) {
                            flag = infosFlagsProps.metaFlags & 1 << cast(n, Int) != 0;
                        } else {
                            flag = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                        }
                    }
                }
            }
        } else {
            flag = true;
        }
        if (flag || super.get_game().curLevel.map.infos.group == 1 || this.cd.fastCheck.exists(738197504) || this.currentMobTransformed != null) {
            return;
        }
        var hero: en.Hero = super.get_game().hero;
        if (hero != null && hero.curseCounter <= 0) {
            if (hero._team == null) {
                reset = null;
            } else {
                team = hero._team;
                reset = team.opponentMobsIterator.reset(team);
            }
            while (reset.team.opposingTeams != null) {
                if (reset.teamIdx >= reset.team.opposingTeams.length) {
                    break;
                }
                if (reset.team.opposingTeams[reset.teamIdx] != null) {
                    if (reset.memberIdx >= reset.team.opposingTeams[reset.teamIdx].asMobs.length) {
                        break;
                    }
                    mob = reset.next();
                    if (hero == null) {
                        value = 99999.0;
                    } else {
                        if (hero == null) {
                            value2 = 99999.0;
                        } else {
                            value3 = mob.cx + mob.xr - (hero.cx + hero.xr);
                            value4 = mob.cy + mob.yr - 0.020833333333333332 * mob.hei - (hero.cy + hero.yr - 0.020833333333333332 * hero.hei);
                            value2 = value3 * value3 + value4 * value4;
                        }
                        value = Math.sqrt(value2);
                    }
                    if (value < this.infectionRange && !mob.elite && mob.canBeElite()) {
                        if (mob._infos == null) {
                            mob._infos = Data.mob.byId.get(mob.type);
                        }
                        flag2 = mob._infos.group != 4;
                    } else {
                        flag2 = false;
                    }
                    if (flag2 && mob.getLifeRatio() > 0.5 && !mob.cd.fastCheck.exists(322961408) && !mob.hidden) {
                        this.currentMobTransformed = mob;
                        mob.setAffectS(8, this.infectionDelay);
                        mobCd = mob.cd;
                        mobCd._setF(1134559232, this.infectionDelay * mob.cd.baseFps, false);
                        cd2 = this.cd;
                        value6 = this.infectionDelay * this.cd.baseFps;
                        onCompleteSpawnElite = this.onCompleteSpawnElite;
                        frames = Math.ffloor(value6 * 1000.0) / 1000.0;
                        getCdObject = cd2._getCdObject(742391808);
                        if (getCdObject != null && frames < getCdObject.frames && false) {
                        } else {
                            if (frames <= 0.0) {
                                if (getCdObject != null) {
                                    cd2.cdList.remove(getCdObject);
                                    getCdObject.frames = 0.0;
                                    getCdObject.cb = null;
                                    cd2.fastCheck.remove(getCdObject.k);
                                }
                            } else {
                                cd2.fastCheck.set(742391808, true);
                                if (getCdObject != null) {
                                    getCdObject.frames = frames;
                                } else {
                                    cd2.cdList.push(new CdInst(742391808, frames));
                                }
                            }
                            if (onCompleteSpawnElite != null) {
                                if (frames <= 0.0) {
                                    onCompleteSpawnElite();
                                } else {
                                    getCdObject2 = cd2._getCdObject(742391808);
                                    if (getCdObject2 == null) {
                                        throw 'cannot bind onComplete(${742391808}): cooldown ${742391808} isn\'t running';
                                    }
                                    getCdObject2.cb = onCompleteSpawnElite;
                                }
                            }
                        }
                        super.get_game().curLevel.fx.malaiseEliteSpawn((mob.cx + mob.xr) * 24.0, (mob.cy + mob.yr) * 24.0, 13132599, this.infectionDelay, mob);
                        break;
                    }
                } else {
                    break;
                }
            }
        }
    }

    public function onCompleteSpawnElite(): Void {
        var flag: Bool;
        if (this.currentMobTransformed != null) {
            var currentMobTransformed3: en.Mob = this.currentMobTransformed;
            flag = currentMobTransformed3.life > 0 && !currentMobTransformed3.destroyed;
        } else {
            flag = false;
        }
        if (flag && this.currentMobTransformed.canBeElite()) {
            var lifeRatio: Float = this.currentMobTransformed.getLifeRatio();
            var currentMobTransformed4: en.Mob = this.currentMobTransformed;
            if (currentMobTransformed4._infos == null) {
                currentMobTransformed4._infos = Data.mob.byId.get(currentMobTransformed4.type);
            }
            var currentMobTransformed2: en.Mob = this.currentMobTransformed;
            var elite: en.Mob = en.Mob.create(currentMobTransformed4._infos.id, this.currentMobTransformed._level, this.currentMobTransformed.cx, this.currentMobTransformed.cy, Std.int((currentMobTransformed2.brutalityTier + currentMobTransformed2.survivalTier + currentMobTransformed2.tacticTier) / 3.0));
            elite.setElite(true);
            var hero: en.Hero = super.get_game().hero;
            if (hero != null) {
                elite.eliteWakeUp(hero);
            }
            elite.lockAiS(2.0);
            if (this.currentMobTransformed.cd.fastCheck.exists(190840832)) {
                var eliteCd: tool.Cooldown;
                eliteCd = elite.cd;
                var value: Float;
                eliteCd._setF(190840832, 99999.0 * elite.cd.baseFps, false);
            }
            elite.initLife(elite.maxLife * lifeRatio, elite.maxLife);
            for (loot in this.currentMobTransformed.loots) {
                elite.addToLoot(loot);
            }
            var audioTmp = this.currentMobTransformed._level.lAudio;
            var loaderTmp = hxd.Res.get_loader();
            audioTmp.playEvent((cast loaderTmp.loadCache("sfx/enm/enm_elite_phase.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
            this.currentMobTransformed.destroy();
        }
        var cd2: Cooldown = this.cd;
        cd2._setCd(738197504, this.generateCDforMobBecomesEliteRule() * cd2.baseFps, false, null);
        this.currentMobTransformed = null;
    }

    public function generateCDforMobBecomesEliteRule(): Float {
        var propsMinEliteTransformationCD: Float = cast(this.infos.props.minEliteTransformationCD, Float);
        var propsMaxEliteTransformationCD: Float = cast(this.infos.props.maxEliteTransformationCD, Float);
        return propsMinEliteTransformationCD + Math.random() * (propsMaxEliteTransformationCD - propsMinEliteTransformationCD);
    }
}
