// This file has been completely decompiled.
package cine;

import level.LevelMap;
import level.LevelTypes.Marker;
import level.Room;
import ui.HUD;
import level.disp.Lighthouse;
import libs.misc.Tweenie;

class StartAmazonTacticBossFight extends GameCinematic {
    public var manager: en.AmazonManager;
    public var servanteSurvival: en.mob.AmazonSurvival;
    public var spellSound: hxd.res.Sound;

    public function new(hero: en.Hero) {
        this.spellSound = hxd.Res.sfx.enm.enm_amazon_s_release1;
        super();
        tool.log.LogUtils.logInformation("Begin Lighthouse Tactic Boss Fight", cast { fileName: "src/cine/StartAmazonTacticBossFight.hx", lineNumber: 13, className: "cine.StartAmazonTacticBossFight", methodName: "new" });
        this.manager = hero._level.getEntities(en.AmazonManager)[0];
        var bossDoors: Array<en.inter.door.BossDoor> = hero._level.getEntities(en.inter.door.BossDoor);
        var tactic: en.mob.AmazonTactic = hero._level.getEntities(en.mob.AmazonTactic)[0];
        this.servanteSurvival = hero._level.getEntities(en.mob.AmazonSurvival)[0];
        var servante: en.mob.AmazonBase = tactic;
        var game = pr.Game.ME;
        this.manager.onBossFightCinematicStarted();
        this.manager.initCurrentFireStopDuringnBossSpot();
        var flag: Bool;
        if (!(tactic != null && tactic.life > 0 && !tactic.destroyed)) {
            var servanteSurvival3: en.mob.AmazonSurvival = this.servanteSurvival;
            flag = servanteSurvival3.life > 0 && !servanteSurvival3.destroyed;
        } else {
            flag = false;
        }
        if (flag) {
            servante = this.servanteSurvival;
        }
        var spot: Marker = hero.getRoom().getMarker("CustomSpot", "bossSpot");
        var spotTac: Marker = hero.getRoom().getMarker("CustomSpot", "airShootRight");
        var spotTacEnd: Marker = hero.getRoom().getMarker("CustomSpot", "airShootLeft");
        if (this.servanteSurvival != null) {
            this.servanteSurvival.setAffectS(27, 99999.0);
            this.servanteSurvival.setAffectS(25, 99999.0);
            this.servanteSurvival.setAffectS(5, 99999.0);
            this.servanteSurvival.didIntroduce = true;
            this.servanteSurvival.cd.setF("deactivated", 99999.0 * this.servanteSurvival.cd.baseFps, false);
            this.servanteSurvival.setPosCase(hero.getRoom().x + spot.cx, hero.getRoom().y + spot.cy, null, null);
            this.servanteSurvival.lookAt(hero);
            var servanteSurvival5: en.mob.AmazonSurvival = this.servanteSurvival;
            var servanteSurvival2: en.mob.AmazonSurvival = this.servanteSurvival;
            pr.Game.ME.curLevel.fx.smokeBomb((servanteSurvival5.cx + servanteSurvival5.xr) * 24.0, (servanteSurvival2.cy + servanteSurvival2.yr) * 24.0 - servanteSurvival2.hei * 0.5, 72.0, 16777215, null, null);
            this.servanteSurvival.interruptSkills();
            this.servanteSurvival.cleanDOT();
            this.servanteSurvival.cd.unset("noChaseTpAway");
            this.servanteSurvival.cd.unset("tpAway");
            this.servanteSurvival.cd.unset("tpAwayFromHero");
            this.manager.inFightAmazon = 0;
        }
        servante.setAffectS(27, 99999.0);
        servante.setAffectS(25, 99999.0);
        servante.setAffectS(5, 99999.0);
        servante.teleJump.interrupt();
        servante.setPosCase(hero.getRoom().x + spotTac.cx, hero.getRoom().y + spotTac.cy, null, null);
        pr.Game.ME.curLevel.fx.smokeBomb((servante.cx + servante.xr) * 24.0, (servante.cy + servante.yr) * 24.0 - servante.hei * 0.5, 72.0, 16777215, null, null);
        servante.interruptSkills();
        servante.cleanDOT();
        servante.cd.unset("noChaseTpAway");
        servante.cd.unset("tpAway");
        servante.cd.unset("tpAwayFromHero");
        servante.didIntroduce = true;
        servante.dir = servante.dirTo(hero);
        this.manager.inFightAmazon = 0;
        servante.spr.get_anim().play("idle", null, null).loop(null);
        servante.spr.get_anim().stopWithStateAnims();
        servante.hasGravity = false;
        servante.dir = 1;
        if (servante != null && servante.life > 0 && !servante.destroyed) {
            for (e in servante._level.getEntities(en.Bullet)) {
                e.destroy();
            }
        }
        hero.cancelMainSkills(null);
        hero.cancelVelocities();
        var m: Marker = hero.getRoom().getMarker("CustomEntity", "verticalGate");
        var curLevelMap: LevelMap = pr.Game.ME.curLevel.map;
        var cellX: Int = hero.getRoom().x + m.cx;
        var cellRoom: Room = hero.getRoom();
        var cdat: Int = curLevelMap.collisions[cellX + (cellRoom.y + m.cy) * curLevelMap.wid];
        cdat = cdat | 1;
        cdat = cdat & -129;
        cdat = cdat & -9;
        cdat = cdat & -17;
        cdat = cdat | 2;
        for (x in 0...m.width) {
            var me: pr.Game = pr.Game.ME;
            var curLevelMap2: LevelMap = me.curLevel.map;
            var setX: Int = hero.getRoom().x + m.cx + x;
            var setRoom: Room = hero.getRoom();
            curLevelMap2.collisions[setX + (setRoom.y + m.cy) * curLevelMap2.wid] = cdat;
            var me2: pr.Game = pr.Game.ME;
            me2.curLevel.map.removeSpot(0, ((hero.getRoom()).x + m.cx + x), (hero.getRoom()).y + m.cy);
            var me3: pr.Game = pr.Game.ME;
            me3.curLevel.map.removeSpot(1, ((hero.getRoom()).x + m.cx + x), (hero.getRoom()).y + m.cy);
            var me4: pr.Game = pr.Game.ME;
            me4.curLevel.map.removeSpot(2, ((hero.getRoom()).x + m.cx + x), (hero.getRoom()).y + m.cy);
            var me5: pr.Game = pr.Game.ME;
            me5.curLevel.map.removeSpot(0, ((hero.getRoom()).x + m.cx + x), (hero.getRoom()).y + m.cy - 1);
            var me6: pr.Game = pr.Game.ME;
            me6.curLevel.map.removeSpot(1, ((hero.getRoom()).x + m.cx + x), (hero.getRoom()).y + m.cy - 1);
            var me7: pr.Game = pr.Game.ME;
            me7.curLevel.map.removeSpot(2, ((hero.getRoom()).x + m.cx + x), (hero.getRoom()).y + m.cy - 1);
            var me8: pr.Game = pr.Game.ME;
            me8.curLevel.map.removeSpot(0, ((hero.getRoom()).x + m.cx + x), (hero.getRoom()).y + m.cy - 2);
            var me9: pr.Game = pr.Game.ME;
            me9.curLevel.map.removeSpot(1, ((hero.getRoom()).x + m.cx + x), (hero.getRoom()).y + m.cy - 2);
            var me10: pr.Game = pr.Game.ME;
            me10.curLevel.map.removeSpot(2, ((hero.getRoom()).x + m.cx + x), (hero.getRoom()).y + m.cy - 2);
        }
        hero.setPosCase(hero.getRoom().x + m.cx + 1, hero.getRoom().y + m.cy - 1, null, null);
        var jumpData: tool.skill.mobSkill.TeleJump.TeleJumpData = new tool.skill.mobSkill.TeleJump.TeleJumpData();
        this.cm.create({
            HUD.ME.hide(null);
            500;
            servante._level.viewport.tweenZoom(1.0, 300.0);
            if (bossDoors.length > 0 && servante.life > 0 && !servante.destroyed) {
                for (e in bossDoors) {
                    if (e.getRoom() == servante.getRoom()) {
                        e.closeAndLock(function() {
                            if (e.isMain) {
                                hero.lookAt(e);
                                pr.Game.ME.curLevel.fx.attackAnnounce(hero);
                            }
                        });
                    }
                }
                750;
                servante.teleJump.setTeleJumpData(jumpData);
                servante.teleJump.forceSetPoint(hero.getRoom().x + spotTacEnd.cx, hero.getRoom().y + spotTacEnd.cy);
                servante.teleJump.dynOnExecute(0.0);
                @:step {
                    var servanteCd: tool.Cooldown = servante.cd;
                    var frames: Float = 99999.0 * servante.cd.baseFps;
                    if (!servanteCd.has("forceTelejump")) {
                        servanteCd.setF("forceTelejump", frames, false);
                    }
                };
            } else {
                if (Std.downcast(hero._level.lDisp, Lighthouse) != null) {
                    Std.downcast(hero._level.lDisp, Lighthouse).manager.openedDoors = true;
                }
                hero._level.viewport.tweenZoom(1.0, 500.0);
                this.destroyed = true;
            }
            pr.Game.ME.curLevel.viewport.shakeS(1.0, 0.0, 0.5);
            pr.Game.ME.curLevel.viewport.track(servante, false);
            hero.lookAt(servante);
            pr.Game.ME.curLevel.fx.attackAnnounce(hero);
            750;
            if (this.servanteSurvival != null) {
                this.servanteSurvival.spr.get_anim().play("atkA", null, null);
            }
            pr.Game.ME.curLevel.viewport.track(servante, false);
            500;
            if (this.servanteSurvival != null) {
                @:step {
                    var arg0ServanteSurvival: en.mob.AmazonSurvival = this.servanteSurvival;
                    var arg0ServanteSurvival2: en.mob.AmazonSurvival = this.servanteSurvival;
                    pr.Game.ME.curLevel.lAudio.playEventAt(this.spellSound, (arg0ServanteSurvival.cx + arg0ServanteSurvival.xr) * 24.0, (arg0ServanteSurvival2.cy + arg0ServanteSurvival2.yr) * 24.0 - arg0ServanteSurvival2.hei * 0.5, null, null, null);
                };
                @:step {
                    var arg0ServanteSurvival: en.mob.AmazonSurvival = this.servanteSurvival;
                    var arg0ServanteSurvival2: en.mob.AmazonSurvival = this.servanteSurvival;
                    pr.Game.ME.curLevel.fx.radiusExplosion((arg0ServanteSurvival.cx + arg0ServanteSurvival.xr) * 24.0 + 60.0 * this.servanteSurvival.dir, (arg0ServanteSurvival2.cy + arg0ServanteSurvival2.yr) * 24.0, 3.5, 16776960, 0.7);
                };
                @:step {
                    var arg0ServanteSurvival: en.mob.AmazonSurvival = this.servanteSurvival;
                    var arg0ServanteSurvival2: en.mob.AmazonSurvival = this.servanteSurvival;
                    pr.Game.ME.curLevel.fx.dispLine((arg0ServanteSurvival.cx + arg0ServanteSurvival.xr) * 24.0, (arg0ServanteSurvival2.cy + arg0ServanteSurvival2.yr) * 24.0 - arg0ServanteSurvival2.hei * 0.5, (this.servanteSurvival.dir == 1 ? 0.85 : 2.29), 96.0);
                };
                pr.Game.ME.curLevel.viewport.shakeS(1.0, 1.0, 0.5);
            }
            500;
            hero.lookAt(servante);
            pr.Game.ME.curLevel.viewport.track(hero, false);
            HUD.ME.show(null);
            servante.setNemesisTarget(hero);
            servante.inSecondBossFight = true;
            servante.lockAiS(0.3);
            if (servante != null) {
                servante.removeAllAffects(27);
                servante.removeAllAffects(25);
                servante.removeAllAffects(5);
                servante.cd.unset("forceTelejump");
                servante.cd.unset("tickAmazonSwitchdeactivated");
                servante.setDotsResistance(false);
                @:step {
                    var cdRecv: tool.Cooldown = servante.cd;
                    var cdFps: tool.Cooldown = servante.cd;
                    cdRecv.setF("tickAmazonSwitch", (this.manager.get_currentTimeInBossRoom() + 0.3) * cdFps.baseFps, false);
                };
                servante.tpAwayFromHeroBool = false;
                servante.cd.unset("deactivated");
                servante.hasFight = true;
                servante.tpInsideBossRoom(0.1);
            }
            HUD.ME.initBossBar(servante, [this.servanteSurvival]);
            HUD.ME.showBossBar();
            if (this.servanteSurvival != null) {
                this.servanteSurvival.removeAllAffects(27);
                this.servanteSurvival.removeAllAffects(25);
                this.servanteSurvival.removeAllAffects(5);
                this.servanteSurvival.inSecondBossFight = true;
                this.servanteSurvival.setNemesisTarget(hero);
                this.servanteSurvival.lockAiS(0.3);
                if (servante != null && servante.life > 0 && !servante.destroyed) {
                    this.servanteSurvival.cd.setF("deactivated", 99999.0 * this.servanteSurvival.cd.baseFps, false);
                    this.servanteSurvival.cd.unset("tickAmazonSwitch");
                    this.servanteSurvival.tpAwayFromHero(0.3, true, false);
                }
            }
            this.manager.resetBossFightData();
            hero._level.viewport.tweenZoom(1.0, 500.0);
            this.destroyed = true;
        });
    }
}
