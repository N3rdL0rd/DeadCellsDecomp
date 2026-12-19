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
        var var15: Bool;
        var var24: tool.Team.TeamMobIterator;
        var var98: tool.Team;
        var mob: en.Mob;
        var var28: Float;
        var var121: Float;
        var var128: Float;
        var var141: Float;
        var var41: Bool;
        var mobCd: tool.Cooldown;
        var var170: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var cd2: Cooldown;
        var var191: Float;
        var onCompleteSpawnElite2: (Void -> Void);
        var var196: Float;
        var var50: CdInst;
        var var217: CdInst;
        if (!this.infection.isLessThanTenPrctMobsLeft && !this.infection.get_isInGracePeriod()) {
            var var8: Null<Int> = 0;
            var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = super.get_game().curLevel.map.infos.flagsProps;
            if (null != null) {
                var15 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
            } else {
                if (null != null) {
                    var15 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (null != null) {
                        var15 = infosFlagsProps.gameplayFlags & 1 << cast(null, Int) != 0;
                    } else {
                        if (var8 != null) {
                            var15 = infosFlagsProps.metaFlags & 1 << cast(var8, Int) != 0;
                        } else {
                            var15 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                        }
                    }
                }
            }
        } else {
            var15 = true;
        }
        if (var15 || super.get_game().curLevel.map.infos.group == 1 || this.cd.fastCheck.exists(738197504) || this.currentMobTransformed != null) {
            return;
        }
        var hero: en.Hero = super.get_game().hero;
        if (hero != null && hero.curseCounter <= 0) {
            if (hero._team == null) {
                var24 = null;
            } else {
                var98 = hero._team;
                var24 = var98.opponentMobsIterator.reset(var98);
            }
            while (var24.team.opposingTeams != null) {
                if (var24.teamIdx >= var24.team.opposingTeams.length) {
                    break;
                }
                if (var24.team.opposingTeams[var24.teamIdx] != null) {
                    if (var24.memberIdx >= var24.team.opposingTeams[var24.teamIdx].asMobs.length) {
                        break;
                    }
                    mob = var24.next();
                    if (hero == null) {
                        var28 = 99999.0;
                    } else {
                        if (hero == null) {
                            var121 = 99999.0;
                        } else {
                            var128 = mob.cx + mob.xr - (hero.cx + hero.xr);
                            var141 = mob.cy + mob.yr - 0.020833333333333332 * mob.hei - (hero.cy + hero.yr - 0.020833333333333332 * hero.hei);
                            var121 = var128 * var128 + var141 * var141;
                        }
                        var28 = Math.sqrt(var121);
                    }
                    if (var28 < this.infectionRange && !mob.elite && mob.canBeElite()) {
                        if (mob._infos == null) {
                            mob._infos = Data.mob.byId.get(mob.type);
                        }
                        var41 = mob._infos.group != 4;
                    } else {
                        var41 = false;
                    }
                    if (var41 && mob.getLifeRatio() > 0.5 && !mob.cd.fastCheck.exists(322961408) && !mob.hidden) {
                        this.currentMobTransformed = mob;
                        mob.setAffectS(8, this.infectionDelay);
                        mobCd = mob.cd;
                        var170 = Math.ffloor(this.infectionDelay * mob.cd.baseFps * 1000.0) / 1000.0;
                        get2 = mobCd.fastCheck.get(1134559232);
                        if (get2 != null && var170 < get2.frames && false) {
                        } else {
                            if (var170 <= 0.0 && get2 != null) {
                                if (get2 != null) {
                                    mobCd.cdList.remove(get2);
                                    get2.frames = 0.0;
                                    mobCd.fastCheck.remove(get2.k);
                                }
                            } else {
                                if (get2 != null) {
                                    get2.frames = var170;
                                } else {
                                    cdInst = new tool.Cooldown.CdInst(1134559232, var170);
                                    mobCd.fastCheck.set(1134559232, cdInst);
                                    mobCd.cdList.push(cdInst);
                                }
                            }
                        }
                        cd2 = this.cd;
                        var191 = this.infectionDelay * this.cd.baseFps;
                        onCompleteSpawnElite2 = this.onCompleteSpawnElite;
                        var196 = Math.ffloor(var191 * 1000.0) / 1000.0;
                        var50 = cd2._getCdObject(742391808);
                        if (var50 != null && var196 < var50.frames && false) {
                        } else {
                            if (var196 <= 0.0) {
                                if (var50 != null) {
                                    cd2.cdList.remove(var50);
                                    var50.frames = 0.0;
                                    var50.cb = null;
                                    cd2.fastCheck.remove(var50.k);
                                }
                            } else {
                                cd2.fastCheck.set(742391808, true);
                                if (var50 != null) {
                                    var50.frames = var196;
                                } else {
                                    cd2.cdList.push(new CdInst(742391808, var196));
                                }
                            }
                            if (onCompleteSpawnElite2 != null) {
                                if (var196 <= 0.0) {
                                    onCompleteSpawnElite2();
                                } else {
                                    var217 = cd2._getCdObject(742391808);
                                    if (var217 == null) {
                                        throw 'cannot bind onComplete(${742391808}): cooldown ${742391808} isn\'t running';
                                    }
                                    var217.cb = onCompleteSpawnElite2;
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
        var var52: Bool;
        if (this.currentMobTransformed != null) {
            var currentMobTransformed3: en.Mob = this.currentMobTransformed;
            var52 = currentMobTransformed3.life > 0 && !currentMobTransformed3.destroyed;
        } else {
            var52 = false;
        }
        if (var52 && this.currentMobTransformed.canBeElite()) {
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
                var var75: Float;
                var75 = Math.ffloor(99999.0 * elite.cd.baseFps * 1000.0) / 1000.0;
                var get2: tool.Cooldown.CdInst;
                get2 = eliteCd.fastCheck.get(190840832);
                if (get2 != null && var75 < get2.frames && false) {
                } else {
                    if (var75 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            eliteCd.cdList.remove(get2);
                            get2.frames = 0.0;
                            eliteCd.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var75;
                        } else {
                            var cdInst: tool.Cooldown.CdInst;
                            cdInst = new tool.Cooldown.CdInst(190840832, var75);
                            eliteCd.fastCheck.set(190840832, cdInst);
                            eliteCd.cdList.push(cdInst);
                        }
                    }
                }
            }
            elite.initLife(elite.maxLife * lifeRatio, elite.maxLife);
            for (loot in this.currentMobTransformed.loots) {
                elite.addToLoot(loot);
            }
            var audioTmp1 = this.currentMobTransformed._level.lAudio;
            var loaderTmp1 = hxd.Res.get_loader();
            audioTmp1.playEvent((cast loaderTmp1.loadCache("sfx/enm/enm_elite_phase.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
            this.currentMobTransformed.destroy();
        }
        var cd2: Cooldown = this.cd;
        var var105: Float = Math.ffloor(this.generateCDforMobBecomesEliteRule() * this.cd.baseFps * 1000.0) / 1000.0;
        var var46: CdInst = cd2._getCdObject(738197504);
        if (var46 != null && var105 < var46.frames && false) {
        } else {
            if (var105 <= 0.0) {
                if (var46 != null) {
                    cd2.cdList.remove(var46);
                    var46.frames = 0.0;
                    var46.cb = null;
                    cd2.fastCheck.remove(var46.k);
                }
            } else {
                cd2.fastCheck.set(738197504, true);
                if (var46 != null) {
                    var46.frames = var105;
                } else {
                    cd2.cdList.push(new CdInst(738197504, var105));
                }
            }
            if (null != null) {
                if (var105 <= 0.0) {
                    (null : () -> Dynamic)();
                } else {
                    var var120: CdInst;
                    var120 = cd2._getCdObject(738197504);
                    if (var120 == null) {
                        throw 'cannot bind onComplete(${738197504}): cooldown ${738197504} isn\'t running';
                    }
                    var120.cb = null;
                }
            }
        }
        this.currentMobTransformed = null;
    }

    public function generateCDforMobBecomesEliteRule(): Float {
        var propsMinEliteTransformationCD: Float = cast(this.infos.props.minEliteTransformationCD, Float);
        var propsMaxEliteTransformationCD: Float = cast(this.infos.props.maxEliteTransformationCD, Float);
        return propsMinEliteTransformationCD + Math.random() * (propsMaxEliteTransformationCD - propsMinEliteTransformationCD);
    }
}
