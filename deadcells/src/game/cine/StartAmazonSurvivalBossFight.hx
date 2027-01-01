// This file has been completely decompiled.
package cine;

import level.LevelTypes.Marker;
import level.Room;
import ui.HUD;
import level.disp.Lighthouse;
import libs.Process;
import libs.data.GetText;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.Text;

class StartAmazonSurvivalBossFight extends GameCinematic {
    public var manager: en.AmazonManager;
    public var servante: en.mob.AmazonSurvival;
    public var spellSound: hxd.res.Sound;
    public var tpSpellSound: hxd.res.Sound;

    public function new(hero: en.Hero) {
        this.tpSpellSound = hxd.Res.sfx.weapon.weapon_throwingspear_tp;
        this.spellSound = hxd.Res.sfx.enm.enm_amazon_s_release1;
        super();
        tool.log.LogUtils.logInformation("Begin Lighthouse Survival Boss Fight", cast { fileName: "src/cine/StartAmazonSurvivalBossFight.hx", lineNumber: 13, className: "cine.StartAmazonSurvivalBossFight", methodName: "new" });
        this.manager = hero._level.getEntities(en.AmazonManager)[0];
        var game: pr.Game = pr.Game.ME;
        var bossDoors: Array<en.inter.door.BossDoor> = hero._level.getEntities(en.inter.door.BossDoor);
        this.servante = hero._level.getEntities(en.mob.AmazonSurvival)[0];
        this.manager.onBossFightCinematicStarted();
        this.manager.initCurrentFireStopDuringnBossSpot();
        var flag: Bool;
        if (this.servante != null) {
            var servante7: en.mob.AmazonSurvival = this.servante;
            flag = !(servante7.life > 0 && !servante7.destroyed);
        } else {
            flag = true;
        }
        if (flag) {
            return;
        }
        var spot: Marker = hero.getRoom().getMarker("CustomSpot", "bossSpot");
        var tpSpot: Marker = hero.getRoom().getMarker("CustomSpot", "bossTPSpot");
        this.servante.cd.setF("deactivated", 99999.0 * this.servante.cd.baseFps, false);
        this.servante.interruptSkills();
        this.servante.setPosCase((hero.getRoom().x + spot.cx), hero.getRoom().y + spot.cy, null, null);
        pr.Game.ME.curLevel.fx.smokeBomb(this.servante.getFootX(), this.servante.getCenterY(), 72.0, 16777215, null, null);
        this.servante.cd.unset("tpAway");
        this.servante.cd.unset("tpAwayFromHero");
        this.servante.cd.unset("noChaseTpAway");
        this.servante.didIntroduce = true;
        var servante10: en.mob.AmazonSurvival = this.servante;
        var servante5: en.mob.AmazonSurvival = this.servante;
        servante10.dir = servante5.dirTo(hero);
        this.servante.cleanDOT();
        this.servante.setAffectS(27, 99999.0);
        this.servante.setAffectS(25, 99999.0);
        this.servante.setAffectS(5, 99999.0);
        this.servante.spr.get_anim().play("idle", null, null).loop(null);
        this.servante.spr.get_anim().stopWithStateAnims();
        var flag2: Bool;
        if (this.servante != null) {
            var servante11: en.mob.AmazonSurvival = this.servante;
            flag2 = servante11.life > 0 && !servante11.destroyed;
        } else {
            flag2 = false;
        }
        if (flag2) {
            for (e in this.servante._level.getEntities(en.Bullet)) {
                e.destroy();
            }
        }
        hero.cancelMainSkills(null);
        hero.cancelVelocities();
        var langT: GetText = Lang.t;
        var nameBossTxt: Text = Assets.makeMedievalText(langT.get(this.servante.infos.name, null), true, null, null);
        game.root.addChildAt(nameBossTxt, Const.ROOT_DP_CTX_UI);
        var moved5189: Float = (Std.int(((Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width())) - Std.int(nameBossTxt.get_textWidth() * nameBossTxt.scaleX)) >> 1);
        nameBossTxt.x = moved5189;
        var moved5432: Float = ((Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height())) * 0.18;
        nameBossTxt.y = moved5432;
        nameBossTxt.alpha = 0.0;
        nameBossTxt.set_visible(!ui.Console.ME.flags.exists(ui.Console.HIDE_UI));
        this.cm.create({});
        var servante13: en.mob.AmazonSurvival = this.servante;
        this.cm.chain({
            if (servante13.life <= 0 || servante13.destroyed) {
                this.destroyed = true;
            }
            HUD.ME.hide(null);
            600;
            this.servante._level.viewport.tweenZoom(1.3, 300.0);
            this.tw.createMs(nameBossTxt.alpha, 1.0, 400.0);
        });
        var servanteAlive: Bool;
        if (bossDoors.length > 0) {
            var servante6: en.mob.AmazonSurvival = this.servante;
            servanteAlive = servante6.life > 0 && !servante6.destroyed;
        } else {
            servanteAlive = false;
        }
        if (servanteAlive) {
            for (e in bossDoors) {
                var roomAt: Room = e.getRoom();
                var servante14: en.mob.AmazonSurvival = this.servante;
                this.cm.chain({
                    if (roomAt == servante14.getRoom()) {
                        e.closeAndLock(function() {
                            if (e.isMain) {
                                hero.lookAt(e);
                                pr.Game.ME.curLevel.fx.attackAnnounce(hero);
                            }
                        });
                    }
                });
            }
            this.cm.chain({
                this.servante.addAfterImage(((hero.getRoom().x + tpSpot.cx + 4 * this.servante.dir * -1) * 24), (hero.getRoom().y + tpSpot.cy - 4) * 24, this.servante.dir);
                pr.Game.ME.curLevel.fx.teleportArrival((hero.getRoom().x + tpSpot.cx), hero.getRoom().y + tpSpot.cy, 1.0, 15286550);
                pr.Game.ME.curLevel.fx.aggressiveTeleport((hero.getRoom().x + spot.cx : Float), (hero.getRoom().x + spot.cy : Float), (hero.getRoom().x + tpSpot.cx), hero.getRoom().y + tpSpot.cy, 15286550, 0.0, 0.3);
                this.servante.setPosCase((hero.getRoom().x + tpSpot.cx), hero.getRoom().y + tpSpot.cy, null, null);
                @:step {
                    var arg0Servante: en.mob.AmazonSurvival = this.servante;
                    var arg0Servante2: en.mob.AmazonSurvival = this.servante;
                    pr.Game.ME.curLevel.fx.dust_effect(arg0Servante.getFootX(), arg0Servante2.getCenterY() - 15.0, 1.0, 12299659);
                };
                @:step {
                    pr.Game.ME.curLevel.fx.entityTeleport((this.servante.getFootX() : Float), (this.servante.getCenterY() : Float), (hero.getRoom().x + tpSpot.cx * 24), (hero.getRoom().y + tpSpot.cy + 1) * 24 * 0.5, 16612096, false, true, true);
                };
                @:step {
                    var arg0Servante: en.mob.AmazonSurvival = this.servante;
                    var arg0Servante2: en.mob.AmazonSurvival = this.servante;
                    pr.Game.ME.curLevel.lAudio.playEventAt(this.tpSpellSound, arg0Servante.getFootX(), arg0Servante2.getCenterY(), null, null, null);
                };
                750;
            });
        } else {
            this.cm.chain({
                if (Std.downcast(hero._level.lDisp, Lighthouse) != null) {
                    Std.downcast(hero._level.lDisp, Lighthouse).manager.openedDoors = true;
                }
                hero._level.viewport.tweenZoom(1.0, 500.0);
                this.destroyed = true;
            });
        }
        this.cm.chain({
            1000;
            pr.Game.ME.curLevel.viewport.shakeS(1.0, 0.0, 0.5);
            pr.Game.ME.curLevel.viewport.track(this.servante, false);
            hero.lookAt(this.servante);
            pr.Game.ME.curLevel.fx.attackAnnounce(hero);
            this.servante.spr.get_anim().play("atkE", null, null);
            500;
            @:step {
                var arg0Servante: en.mob.AmazonSurvival = this.servante;
                var arg0Servante2: en.mob.AmazonSurvival = this.servante;
                pr.Game.ME.curLevel.lAudio.playEventAt(this.spellSound, arg0Servante.getFootX(), arg0Servante2.getCenterY(), null, null, null);
            };
            @:step {
                var arg0Servante: en.mob.AmazonSurvival = this.servante;
                var arg0Servante2: en.mob.AmazonSurvival = this.servante;
                pr.Game.ME.curLevel.fx.radiusExplosion(arg0Servante.getFootX() + 60.0 * this.servante.dir, arg0Servante2.getFootY(), 3.5, 16776960, 0.7);
            };
            @:step {
                var arg0Servante: en.mob.AmazonSurvival = this.servante;
                var arg0Servante2: en.mob.AmazonSurvival = this.servante;
                pr.Game.ME.curLevel.fx.dispLine(arg0Servante.getFootX(), arg0Servante2.getCenterY(), (this.servante.dir == 1 ? 0.85 : 2.29), 96.0);
            };
            pr.Game.ME.curLevel.viewport.shakeS(1.0, 1.0, 0.5);
            450;
            pr.Game.ME.curLevel.viewport.track(this.servante, false);
            500;
            @:step {
                (game.tw.createMs(nameBossTxt.alpha, 0.0, 600.0)).end(nameBossTxt.remove);
            };
            if (this.servante != null) {
                this.servante.cd.setF("tickAmazonSwitch", 2.5 * this.servante.cd.baseFps, false);
            }
            hero.lookAt(this.servante);
            pr.Game.ME.curLevel.viewport.track(hero, false);
            HUD.ME.show(null);
            this.servante.removeAllAffects(27);
            this.servante.removeAllAffects(25);
            this.servante.removeAllAffects(5);
            this.servante.setNemesisTarget(hero);
            this.servante.setDotsResistance(false);
            this.servante.inFirstBossFight = true;
            HUD.ME.initBossBar(this.servante, null);
            HUD.ME.showBossBar();
            this.servante.cd.unset("deactivated");
            hero._level.viewport.tweenZoom(1.0, 500.0);
            this.manager.resetBossFightData();
            this.manager.fightAmazonIndex = 0;
            this.destroyed = true;
        });
    }
}
