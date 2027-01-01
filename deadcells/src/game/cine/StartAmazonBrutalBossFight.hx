// This file has been completely decompiled.
package cine;

import level.LevelTypes.Marker;
import level.Room;
import ui.HUD;
import libs.misc.Tweenie;

class StartAmazonBrutalBossFight extends GameCinematic {
    public var manager: en.AmazonManager;
    public var servante: en.mob.AmazonBase;
    public var servanteBrutal: en.mob.AmazonBrutal;
    public var servanteSurvival: en.mob.AmazonSurvival;
    public var servanteTactic: en.mob.AmazonTactic;
    public var tpSpellSound: hxd.res.Sound;

    public function new(hero: en.Hero) {
        this.tpSpellSound = hxd.Res.sfx.weapon.weapon_throwingspear_tp;
        super();
        tool.log.LogUtils.logInformation("Begin Lighthouse Brutal Boss Fight", cast { fileName: "src/cine/StartAmazonBrutalBossFight.hx", lineNumber: 16, className: "cine.StartAmazonBrutalBossFight", methodName: "new" });
        this.manager = hero._level.getEntities(en.AmazonManager)[0];
        var game: pr.Game = pr.Game.ME;
        var bossDoors: Array<en.inter.door.BossDoor> = hero._level.getEntities(en.inter.door.BossDoor);
        this.servante = hero._level.getEntities(en.mob.AmazonBrutal)[0];
        this.servanteSurvival = hero._level.getEntities(en.mob.AmazonSurvival)[0];
        this.servanteTactic = hero._level.getEntities(en.mob.AmazonTactic)[0];
        this.servanteBrutal = hero._level.getEntities(en.mob.AmazonBrutal)[0];
        this.manager.onBossFightCinematicStarted();
        this.manager.initCurrentFireStopDuringnBossSpot();
        var spot: Marker = hero.getRoom().getMarker("CustomSpot", "bossSpot");
        var spotTacEnd: Marker = hero.getRoom().getMarker("CustomSpot", "airShootLeft");
        var spotBrutalStart: Marker = hero.getRoom().getMarker("CustomSpot", "brutalSpawnPoint");
        var spotSurvivalStart: Marker = hero.getRoom().getMarker("CustomSpot", "SurvivalSpawnPoint");
        var flag: Bool;
        if (this.servanteSurvival != null) {
            var servanteSurvival5: en.mob.AmazonSurvival = this.servanteSurvival;
            flag = servanteSurvival5.life > 0 && !servanteSurvival5.destroyed;
        } else {
            flag = false;
        }
        var cdInst2: tool.Cooldown.ToolCdInst;
        if (flag) {
            this.servanteSurvival.setAffectS(27, 99999.0);
            this.servanteSurvival.setAffectS(25, 99999.0);
            this.servanteSurvival.setAffectS(5, 99999.0);
            this.servanteSurvival.lookAt(hero);
            this.servanteSurvival.didIntroduce = true;
            this.servanteSurvival.cd.setF("deactivated", 99999.0 * this.servanteSurvival.cd.baseFps, false);
            this.servanteSurvival.setPosCase(hero.getRoom().x + spotSurvivalStart.cx, hero.getRoom().y + spotSurvivalStart.cy, null, null);
            var servanteSurvival7: en.mob.AmazonSurvival = this.servanteSurvival;
            var servanteSurvival4: en.mob.AmazonSurvival = this.servanteSurvival;
            pr.Game.ME.curLevel.fx.smokeBomb((servanteSurvival7.cx + servanteSurvival7.xr) * 24.0, (servanteSurvival4.cy + servanteSurvival4.yr) * 24.0 - servanteSurvival4.hei * 0.5, 72.0, 16777215, null, null);
            this.servanteSurvival.cd.unset("noChaseTpAway");
            this.servanteSurvival.cd.unset("tpAwayFromHero");
            this.servanteSurvival.cd.unset("tpAway");
            this.servanteSurvival.interruptSkills();
            this.servanteSurvival.cleanDOT();
            this.servanteSurvival.setNemesisTarget(hero);
            this.servanteSurvival.inSecondBossFight = false;
            this.servanteSurvival.inFirstBossFight = false;
            this.servanteSurvival.inThirdBossFight = true;
            this.manager.inFightAmazon = 0;
        }
        var flag2: Bool;
        if (this.servanteTactic != null) {
            var servanteTactic3: en.mob.AmazonTactic = this.servanteTactic;
            flag2 = servanteTactic3.life > 0 && !servanteTactic3.destroyed;
        } else {
            flag2 = false;
        }
        if (flag2) {
            this.servanteTactic.setAffectS(27, 99999.0);
            this.servanteTactic.setAffectS(25, 99999.0);
            this.servanteTactic.setAffectS(5, 99999.0);
            this.servanteTactic.didIntroduce = true;
            this.servanteTactic.cd.setF("deactivated", 99999.0 * this.servanteTactic.cd.baseFps, false);
            this.servanteTactic.setPosCase(hero.getRoom().x + spot.cx - 3, hero.getRoom().y + spot.cy, null, null);
            var servanteTactic5: en.mob.AmazonTactic = this.servanteTactic;
            var servanteTactic2: en.mob.AmazonTactic = this.servanteTactic;
            pr.Game.ME.curLevel.fx.smokeBomb((servanteTactic5.cx + servanteTactic5.xr) * 24.0, (servanteTactic2.cy + servanteTactic2.yr) * 24.0 - servanteTactic2.hei * 0.5, 72.0, 16777215, null, null);
            this.servanteTactic.cd.unset("noChaseTpAway");
            this.servanteTactic.cd.unset("tpAwayFromHero");
            this.servanteTactic.cd.unset("tpAway");
            this.servanteTactic.interruptSkills();
            this.servanteTactic.cleanDOT();
            this.servanteTactic.setNemesisTarget(hero);
            this.servanteTactic.inFirstBossFight = false;
            this.servanteTactic.inSecondBossFight = false;
            this.servanteTactic.inThirdBossFight = true;
            this.manager.inFightAmazon = 0;
        }
        var flag3: Bool;
        if (this.servante != null) {
            var servante4: en.mob.AmazonBase = this.servante;
            flag3 = servante4.life > 0 && !servante4.destroyed;
        } else {
            flag3 = false;
        }
        if (flag3) {
            this.servante.setAffectS(27, 99999.0);
            this.servante.setAffectS(25, 99999.0);
            this.servante.setAffectS(5, 99999.0);
            this.servante.hasGravity = false;
            this.servante.setPosCase(hero.getRoom().x + spotBrutalStart.cx, hero.getRoom().y + spotBrutalStart.cy, null, null);
            var servante6: en.mob.AmazonBase = this.servante;
            var servante2: en.mob.AmazonBase = this.servante;
            pr.Game.ME.curLevel.fx.smokeBomb((servante6.cx + servante6.xr) * 24.0, (servante2.cy + servante2.yr) * 24.0 - servante2.hei * 0.5, 72.0, 16777215, null, null);
            this.servante.cd.unset("noChaseTpAway");
            this.servante.cd.unset("tpAwayFromHero");
            this.servante.cd.unset("tpAway");
            this.servante.interruptSkills();
            this.servante.cleanDOT();
            this.servante.didIntroduce = true;
            var servante7: en.mob.AmazonBase = this.servante;
            var servante3: en.mob.AmazonBase = this.servante;
            servante7.dir = servante3.dirTo(hero);
            this.manager.inFightAmazon = 0;
            this.servante.spr.get_anim().play("wallLand", null, null).stopOnLastFrame();
            for (e in this.servante._level.getEntities(en.Bullet)) {
                e.destroy();
            }
        } else {
            var flag4: Bool;
            if (this.servanteSurvival != null) {
                var servanteSurvival8: en.mob.AmazonSurvival = this.servanteSurvival;
                flag4 = servanteSurvival8.life > 0 && !servanteSurvival8.destroyed;
            } else {
                flag4 = false;
            }
            if (flag4) {
                this.servante = this.servanteSurvival;
            } else {
                var flag5: Bool;
                if (this.servanteTactic != null) {
                    var servanteTactic6: en.mob.AmazonTactic = this.servanteTactic;
                    flag5 = servanteTactic6.life > 0 && !servanteTactic6.destroyed;
                } else {
                    flag5 = false;
                }
                if (flag5) {
                    this.servante = this.servanteTactic;
                }
            }
        }
        this.servante.nextIsTPBool = false;
        hero.cancelMainSkills(null);
        hero.cancelVelocities();
        var jumpDataSurvival: tool.skill.mobSkill.TeleJump.TeleJumpData = new tool.skill.mobSkill.TeleJump.TeleJumpData();
        var jumpDataTac: tool.skill.mobSkill.TeleJump.TeleJumpData = new tool.skill.mobSkill.TeleJump.TeleJumpData();
        this.cm.create({
            HUD.ME.hide(null);
            500;
            if (pr.Game.ME != null && pr.Game.ME.isTraining() || pr.Game.ME.isBossRush()) {
                this.manager.startFightMusic(true);
            }
            pr.Game.ME.curLevel.viewport.track(this.servante, false);
            500;
            if (bossDoors.length > 0) {
                for (e in bossDoors) {
                    if (e.getRoom() == this.servante.getRoom()) {
                        e.closeAndLock(function() {
                            if (e.isMain) {
                                hero.lookAt(e);
                                pr.Game.ME.curLevel.fx.attackAnnounce(hero);
                            }
                        });
                    }
                }
                750;
            }
            pr.Game.ME.curLevel.viewport.shakeS(1.0, 0.0, 0.5);
            pr.Game.ME.curLevel.viewport.track(this.servante, false);
            hero.lookAt(this.servante);
            pr.Game.ME.curLevel.fx.attackAnnounce(hero);
            if (this.servanteBrutal != null) {
                this.servanteBrutal.cineTargetWallPos = { x: (hero.getRoom().x + spot.cx) + 5, y: hero.getRoom().y + spot.cy };
                this.servanteBrutal.move = new tool.mv.MvFly(this.servanteBrutal);
                this.servanteBrutal.move.speed = 0.8;
                this.servanteBrutal.spr.get_anim().play("wallJump", null, null);
                100;
                this.servanteBrutal.spr.get_anim().play("spinAtk", null, null).loop(null);
                this.servanteBrutal.cd.hasSetF("forceTelejump", 99999.0 * this.servanteBrutal.cd.baseFps, false);
                750;
                this.servanteBrutal.spr.get_anim().play("idle", null, null).loop(null);
            }
            pr.Game.ME.curLevel.viewport.shakeS(1.0, 0.0, 0.5);
            pr.Game.ME.curLevel.viewport.track(this.servante, false);
            500;
            if (this.servanteBrutal != null) {
                this.servanteBrutal.move.stop();
                this.servanteBrutal.dx = 0.0;
                this.servanteBrutal.dy = 0.0;
            }
            if (this.servanteSurvival != null) {
                this.servanteSurvival.addAfterImage(((hero.getRoom().x + spot.cx + 4 * this.servanteSurvival.dir * -1) * 24 : Float), (hero.getRoom().y + spot.cy - 4) * 24, this.servante.dir);
                pr.Game.ME.curLevel.fx.teleportArrival((hero.getRoom().x + spot.cx : Float), hero.getRoom().y + spot.cy, 1.0, 15286550);
                @:step {
                    var servanteSurvival2: en.mob.AmazonSurvival = this.servanteSurvival;
                    var servanteSurvival3: en.mob.AmazonSurvival = this.servanteSurvival;
                    pr.Game.ME.curLevel.fx.aggressiveTeleport((servanteSurvival2.cx + servanteSurvival2.xr : Float) * 24.0, ((servanteSurvival3.cy + servanteSurvival3.yr) * 24.0 - servanteSurvival3.hei * 0.5 : Float), (hero.getRoom().x + spot.cx : Float), hero.getRoom().y + spot.cy, 15286550, 0.0, 0.3);
                };
                this.servanteSurvival.setPosCase(hero.getRoom().x + spot.cx, hero.getRoom().y + spot.cy, null, null);
                @:step {
                    var arg0ServanteSurvival: en.mob.AmazonSurvival = this.servanteSurvival;
                    var arg0ServanteSurvival2: en.mob.AmazonSurvival = this.servanteSurvival;
                    pr.Game.ME.curLevel.fx.dust_effect((arg0ServanteSurvival.cx + arg0ServanteSurvival.xr) * 24.0, (arg0ServanteSurvival2.cy + arg0ServanteSurvival2.yr) * 24.0 - arg0ServanteSurvival2.hei * 0.5 - 15.0, 1.0, 12299659);
                };
                @:step {
                    var servanteSurvival2: en.mob.AmazonSurvival = this.servanteSurvival;
                    var servanteSurvival3: en.mob.AmazonSurvival = this.servanteSurvival;
                    pr.Game.ME.curLevel.fx.entityTeleport((servanteSurvival2.cx + servanteSurvival2.xr : Float) * 24.0, ((servanteSurvival3.cy + servanteSurvival3.yr) * 24.0 - servanteSurvival3.hei * 0.5 : Float), (hero.getRoom().x + spot.cx * 24 : Float), (hero.getRoom().y + spot.cy + 1) * 24 * 0.5, 16612096, false, true, true);
                };
                @:step {
                    var arg0ServanteSurvival: en.mob.AmazonSurvival = this.servanteSurvival;
                    var arg0ServanteSurvival2: en.mob.AmazonSurvival = this.servanteSurvival;
                    pr.Game.ME.curLevel.lAudio.playEventAt(this.tpSpellSound, (arg0ServanteSurvival.cx + arg0ServanteSurvival.xr) * 24.0, (arg0ServanteSurvival2.cy + arg0ServanteSurvival2.yr) * 24.0 - arg0ServanteSurvival2.hei * 0.5, null, null, null);
                };
                this.servanteSurvival.spr.get_anim().play("idle", null, null).loop(null);
                pr.Game.ME.curLevel.viewport.shakeS(1.0, 0.0, 0.5);
            }
            if (this.servanteBrutal != null) {
                this.servanteBrutal.spr.get_anim().stopWithStateAnims();
                this.servanteBrutal.spr.get_anim().play("idle", null, null).loop(null);
            }
            if (this.servanteTactic != null) {
                500;
                this.servanteTactic.teleJump.setTeleJumpData(jumpDataTac);
                this.servanteTactic.teleJump.forceSetPoint(hero.getRoom().x + spotTacEnd.cx, hero.getRoom().y + spotTacEnd.cy);
                this.servanteTactic.teleJump.dynOnExecute(0.0);
                this.servanteTactic.cd.hasSetF("forceTelejump", 99999.0 * this.servanteTactic.cd.baseFps, false);
                450;
            }
            750;
            hero.lookAt(this.servante);
            pr.Game.ME.curLevel.viewport.track(hero, false);
            HUD.ME.show(null);
            this.servante.setNemesisTarget(hero);
            this.servante.inSecondBossFight = false;
            this.servante.inThirdBossFight = true;
            this.servante.lockAiS(0.3);
            HUD.ME.initBossBar(this.servante, [this.servanteSurvival, this.servanteTactic]);
            HUD.ME.showBossBar();
            if (this.servante != null) {
                this.servante.removeAllAffects(27);
                this.servante.removeAllAffects(25);
                this.servante.removeAllAffects(5);
                this.servante.setDotsResistance(false);
                @:step {
                    var cdRecv = this.servante.cd;
                    var cdFps = this.servante.cd;
                    cdRecv.setF("tickAmazonSwitch", this.manager.get_currentTimeInBossRoom() * cdFps.baseFps, false);
                };
                this.servante.tpAwayFromHeroBool = false;
                this.servante.cd.unset("deactivated");
                this.servante.hasFight = true;
                this.servante.tpInsideBossRoom(0.1);
            }
            if (this.servanteBrutal != null) {
                this.servanteBrutal.move.stop();
                this.servanteBrutal.dx = 0.0;
                this.servanteBrutal.dy = 0.0;
                this.servanteBrutal.currentSkill = this.servanteBrutal.skillsPattern.length - 1;
                this.servanteBrutal.cd.setF("wait", 0.6 * this.servanteBrutal.cd.baseFps, false);
            }
        });
        if (this.servanteSurvival != null) {
            this.cm.chain({
                this.servanteSurvival.removeAllAffects(27);
                this.servanteSurvival.removeAllAffects(25);
                this.servanteSurvival.removeAllAffects(5);
                this.servanteSurvival.inSecondBossFight = false;
                this.servanteSurvival.inThirdBossFight = true;
                this.servanteSurvival.lockAiS(0.3);
            });
            var flag6: Bool;
            if (this.servanteTactic != null) {
                var servanteTactic7: en.mob.AmazonTactic = this.servanteTactic;
                flag6 = servanteTactic7.life > 0 && !servanteTactic7.destroyed;
            } else {
                flag6 = false;
            }
            var flag7: Bool;
            if (!flag6) {
                if (this.servante != null) {
                    var servante9: en.mob.AmazonBase = this.servante;
                    flag7 = servante9.life > 0 && !servante9.destroyed;
                } else {
                    flag7 = false;
                }
            } else {
                flag7 = true;
            }
            this.cm.chain({
                if (flag7) {
                    this.servanteSurvival.cd.setF("deactivated", 99999.0 * this.servanteSurvival.cd.baseFps, false);
                    this.servanteSurvival.cd.unset("tickAmazonSwitch");
                    this.servanteSurvival.hasFight = false;
                    this.servanteSurvival.nextIsTp();
                    this.servanteSurvival.tpAwayFromHeroBool = true;
                    this.servanteSurvival.tpAwayFromHero(0.3, true, false);
                }
            });
        }
        if (this.servanteTactic != null) {
            this.cm.chain({
                this.servanteTactic.removeAllAffects(27);
                this.servanteTactic.removeAllAffects(25);
                this.servanteTactic.removeAllAffects(5);
                this.servanteTactic.inSecondBossFight = false;
                this.servanteTactic.inThirdBossFight = true;
                this.servanteTactic.lockAiS(0.3);
            });
            var flag8: Bool;
            if (this.servanteSurvival != null) {
                var servanteSurvival9: en.mob.AmazonSurvival = this.servanteSurvival;
                flag8 = servanteSurvival9.life > 0 && !servanteSurvival9.destroyed;
            } else {
                flag8 = false;
            }
            var flag9: Bool;
            if (!flag8) {
                if (this.servante != null) {
                    var servante10: en.mob.AmazonBase = this.servante;
                    flag9 = servante10.life > 0 && !servante10.destroyed;
                } else {
                    flag9 = false;
                }
            } else {
                flag9 = true;
            }
            this.cm.chain({
                if (flag9) {
                    this.servanteTactic.cd.setF("deactivated", 99999.0 * this.servanteTactic.cd.baseFps, false);
                    this.servanteTactic.cd.unset("tickAmazonSwitch");
                    this.servanteTactic.hasFight = false;
                    this.servanteTactic.nextIsTp();
                    this.servanteTactic.tpAwayFromHeroBool = true;
                    this.servanteTactic.tpAwayFromHero(0.3, true, false);
                }
            });
        }
        this.cm.chain({
            this.manager.resetBossFightData();
            hero._level.viewport.tweenZoom(1.0, 500.0);
            this.destroyed = true;
        });
    }
}
