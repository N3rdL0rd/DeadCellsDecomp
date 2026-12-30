// This file has been completely decompiled.
package cine;

import level.LevelDisp;
import level.LevelMap;
import level.LevelTypes.Marker;
import level.Room;
import ui.HUD;
import level.disp.Lighthouse;
import libs.misc.Tweenie;
import tool.Cooldown.__ClosureCtx_6328;
import tool.Cooldown.__ClosureCtx_6931;
import tool.Cooldown.__ClosureCtx_6937;
class StartAmazonTacticBossFight extends GameCinematic {
    public var manager: en.AmazonManager;
    public var servanteSurvival: en.mob.AmazonSurvival;
    public var spellSound: hxd.res.Sound;

    public function new(hero: en.Hero) {
        this.spellSound = (cast hxd.Res.get_loader().loadCache("sfx/enm/enm_amazon_s_release1.wav", hxd.res.Sound) : hxd.res.Sound);
        super();
        tool.log.LogUtils.logInformation("Begin Lighthouse Tactic Boss Fight", cast { fileName: "src/cine/StartAmazonTacticBossFight.hx", lineNumber: 13, className: "cine.StartAmazonTacticBossFight", methodName: "new" });
        this.manager = (pr.Level.inlineL41(hero._level.entitiesByClass, 26020) : Array<en.AmazonManager>)[0];
        var bossDoors: Array<en.inter.door.BossDoor> = pr.Level.inlineL41(hero._level.entitiesByClass, 30847);
        var tactic: en.mob.AmazonTactic = (pr.Level.inlineL41(hero._level.entitiesByClass, 52880) : Array<en.mob.AmazonTactic>)[0];
        this.servanteSurvival = (pr.Level.inlineL41(hero._level.entitiesByClass, 17814) : Array<en.mob.AmazonSurvival>)[0];
        var servante: en.mob.AmazonBase = tactic;
        var game = pr.Game.ME;
        this.manager.onBossFightCinematicStarted();
        this.manager.initCurrentFireStopDuringnBossSpot();
        var var121: Bool;
        if (!(tactic != null && tactic.life > 0 && !tactic.destroyed)) {
            var servanteSurvival3: en.mob.AmazonSurvival = this.servanteSurvival;
            var121 = servanteSurvival3.life > 0 && !servanteSurvival3.destroyed;
        } else {
            var121 = false;
        }
        if (var121) {
            servante = this.servanteSurvival;
        }
        var spot: Marker = (hero._level == null ? null : (hero._level == null ? null : hero._level.map).getRoomAt(hero.cx, hero.cy)).getMarker("CustomSpot", "bossSpot");
        var spotTac: Marker = (hero._level == null ? null : (hero._level == null ? null : hero._level.map).getRoomAt(hero.cx, hero.cy)).getMarker("CustomSpot", "airShootRight");
        var spotTacEnd: Marker = (hero._level == null ? null : (hero._level == null ? null : hero._level.map).getRoomAt(hero.cx, hero.cy)).getMarker("CustomSpot", "airShootLeft");
        if (this.servanteSurvival != null) {
            this.servanteSurvival.setAffectS(27, 99999.0);
            this.servanteSurvival.setAffectS(25, 99999.0);
            this.servanteSurvival.setAffectS(5, 99999.0);
            this.servanteSurvival.didIntroduce = true;
            this.servanteSurvival.cd._setF(1042284544, 99999.0 * this.servanteSurvival.cd.baseFps, false);
            this.servanteSurvival.setPosCase((hero._level == null ? null : (hero._level == null ? null : hero._level.map).getRoomAt(hero.cx, hero.cy)).x + spot.cx, (hero._level == null ? null : (hero._level == null ? null : hero._level.map).getRoomAt(hero.cx, hero.cy)).y + spot.cy, null, null);
            this.servanteSurvival.lookAt(hero);
            var servanteSurvival5: en.mob.AmazonSurvival = this.servanteSurvival;
            var servanteSurvival2: en.mob.AmazonSurvival = this.servanteSurvival;
            pr.Game.ME.curLevel.fx.smokeBomb((servanteSurvival5.cx + servanteSurvival5.xr) * 24.0, (servanteSurvival2.cy + servanteSurvival2.yr) * 24.0 - servanteSurvival2.hei * 0.5, 72.0, 16777215, null, null);
            this.servanteSurvival.interruptSkills();
            this.servanteSurvival.cleanDOT();
            this.servanteSurvival.cd._unsetK(1048576000);
            this.servanteSurvival.cd._unsetK(1044381696);
            this.servanteSurvival.cd._unsetK(1046478848);
            this.manager.inFightAmazon = 0;
        }
        servante.setAffectS(27, 99999.0);
        servante.setAffectS(25, 99999.0);
        servante.setAffectS(5, 99999.0);
        servante.teleJump.interrupt();
        servante.setPosCase((hero._level == null ? null : (hero._level == null ? null : hero._level.map).getRoomAt(hero.cx, hero.cy)).x + spotTac.cx, (hero._level == null ? null : (hero._level == null ? null : hero._level.map).getRoomAt(hero.cx, hero.cy)).y + spotTac.cy, null, null);
        pr.Game.ME.curLevel.fx.smokeBomb((servante.cx + servante.xr) * 24.0, (servante.cy + servante.yr) * 24.0 - servante.hei * 0.5, 72.0, 16777215, null, null);
        servante.interruptSkills();
        servante.cleanDOT();
        servante.cd._unsetK(1048576000);
        servante.cd._unsetK(1044381696);
        servante.cd._unsetK(1046478848);
        servante.didIntroduce = true;
        var var376: Int = ((hero == null ? servante.dir : ((servante.cx + servante.xr) * 24.0 > (hero.cx + hero.xr) * 24.0 ? -1 : 1)) >= 0 ? 1 : -1);
        if (servante.onDirChange != null && servante.dir != var376) {
            servante.onDirChange(var376);
        }
        @:bypassAccessor servante.dir = var376;
        this.manager.inFightAmazon = 0;
        servante.spr.get_anim().play("idle", null, null).loop(null);
        servante.spr.get_anim().stopWithStateAnims();
        servante.hasGravity = false;
        var faceDir: Int = 1;
        if (servante.onDirChange != null && servante.dir != faceDir) {
            servante.onDirChange(faceDir);
        }
        @:bypassAccessor servante.dir = faceDir;
        if (servante != null && servante.life > 0 && !servante.destroyed) {
            for (e in (cast pr.Level.inlineL41(servante._level.entitiesByClass, 1428) : Array<en.Bullet>)) {
                e.destroy();
            }
        }
        hero.cancelMainSkills(null);
        hero.cancelVelocities();
        var m: Marker = (hero._level == null ? null : (hero._level == null ? null : hero._level.map).getRoomAt(hero.cx, hero.cy)).getMarker("CustomEntity", "verticalGate");
        var curLevelMap: LevelMap = pr.Game.ME.curLevel.map;
        var cellX: Int = (hero._level == null ? null : (hero._level == null ? null : hero._level.map).getRoomAt(hero.cx, hero.cy)).x + m.cx;
        var cellRoom: Room = (hero._level == null ? null : (hero._level == null ? null : hero._level.map).getRoomAt(hero.cx, hero.cy));
        var cdat: Int = curLevelMap.collisions[cellX + (cellRoom.y + m.cy) * curLevelMap.wid];
        cdat = cdat | 1;
        cdat = cdat & -129;
        cdat = cdat & -9;
        cdat = cdat & -17;
        cdat = cdat | 2;
        for (x in 0...m.width) {
            var var452: pr.Game;
            var452 = pr.Game.ME;
            var curLevelMap2: LevelMap;
            curLevelMap2 = var452.curLevel.map;
            var setX: Int = (hero._level == null ? null : (hero._level == null ? null : hero._level.map).getRoomAt(hero.cx, hero.cy)).x + m.cx + x;
            var setRoom: Room = (hero._level == null ? null : (hero._level == null ? null : hero._level.map).getRoomAt(hero.cx, hero.cy));
            curLevelMap2.collisions[setX + (setRoom.y + m.cy) * curLevelMap2.wid] = cdat;
            var var479: pr.Game;
            var479 = pr.Game.ME;
            var479.curLevel.map.removeSpot(0, (((hero._level == null ? null : (hero._level == null ? null : hero._level.map).getRoomAt(hero.cx, hero.cy))).x + m.cx + x), ((hero._level == null ? null : (hero._level == null ? null : hero._level.map).getRoomAt(hero.cx, hero.cy))).y + m.cy);
            var var505: pr.Game;
            var505 = pr.Game.ME;
            var505.curLevel.map.removeSpot(1, (((hero._level == null ? null : (hero._level == null ? null : hero._level.map).getRoomAt(hero.cx, hero.cy))).x + m.cx + x), ((hero._level == null ? null : (hero._level == null ? null : hero._level.map).getRoomAt(hero.cx, hero.cy))).y + m.cy);
            var var531: pr.Game;
            var531 = pr.Game.ME;
            var531.curLevel.map.removeSpot(2, (((hero._level == null ? null : (hero._level == null ? null : hero._level.map).getRoomAt(hero.cx, hero.cy))).x + m.cx + x), ((hero._level == null ? null : (hero._level == null ? null : hero._level.map).getRoomAt(hero.cx, hero.cy))).y + m.cy);
            var var557: pr.Game;
            var557 = pr.Game.ME;
            var557.curLevel.map.removeSpot(0, (((hero._level == null ? null : (hero._level == null ? null : hero._level.map).getRoomAt(hero.cx, hero.cy))).x + m.cx + x), ((hero._level == null ? null : (hero._level == null ? null : hero._level.map).getRoomAt(hero.cx, hero.cy))).y + m.cy - 1);
            var var585: pr.Game;
            var585 = pr.Game.ME;
            var585.curLevel.map.removeSpot(1, (((hero._level == null ? null : (hero._level == null ? null : hero._level.map).getRoomAt(hero.cx, hero.cy))).x + m.cx + x), ((hero._level == null ? null : (hero._level == null ? null : hero._level.map).getRoomAt(hero.cx, hero.cy))).y + m.cy - 1);
            var var613: pr.Game;
            var613 = pr.Game.ME;
            var613.curLevel.map.removeSpot(2, (((hero._level == null ? null : (hero._level == null ? null : hero._level.map).getRoomAt(hero.cx, hero.cy))).x + m.cx + x), ((hero._level == null ? null : (hero._level == null ? null : hero._level.map).getRoomAt(hero.cx, hero.cy))).y + m.cy - 1);
            var var641: pr.Game;
            var641 = pr.Game.ME;
            var641.curLevel.map.removeSpot(0, (((hero._level == null ? null : (hero._level == null ? null : hero._level.map).getRoomAt(hero.cx, hero.cy))).x + m.cx + x), ((hero._level == null ? null : (hero._level == null ? null : hero._level.map).getRoomAt(hero.cx, hero.cy))).y + m.cy - 2);
            var var669: pr.Game;
            var669 = pr.Game.ME;
            var669.curLevel.map.removeSpot(1, (((hero._level == null ? null : (hero._level == null ? null : hero._level.map).getRoomAt(hero.cx, hero.cy))).x + m.cx + x), ((hero._level == null ? null : (hero._level == null ? null : hero._level.map).getRoomAt(hero.cx, hero.cy))).y + m.cy - 2);
            var var697: pr.Game;
            var697 = pr.Game.ME;
            var697.curLevel.map.removeSpot(2, (((hero._level == null ? null : (hero._level == null ? null : hero._level.map).getRoomAt(hero.cx, hero.cy))).x + m.cx + x), ((hero._level == null ? null : (hero._level == null ? null : hero._level.map).getRoomAt(hero.cx, hero.cy))).y + m.cy - 2);
        }
        hero.setPosCase((hero._level == null ? null : (hero._level == null ? null : hero._level.map).getRoomAt(hero.cx, hero.cy)).x + m.cx + 1, (hero._level == null ? null : (hero._level == null ? null : hero._level.map).getRoomAt(hero.cx, hero.cy)).y + m.cy - 1, null, null);
        var jumpData: tool.skill.mobSkill.TeleJump.TeleJumpData = new tool.skill.mobSkill.TeleJump.TeleJumpData();
        this.cm.__beginNewQueue();
        this.cm.__add(function(): Void {
        HUD.ME.hide(null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 500, null);
        this.cm.__add(function() {
        var viewport2: Viewport = servante._level.viewport;
        viewport2.tw.create_(function(): Dynamic { return viewport2.zoom; }, function(var1: Dynamic): Void {

        (viewport2).set_zoom(cast(var1, Float));
    
        }, null, 1.0, null, 300.0).update(viewport2.updateSizes);
    }, 0, null);
        if (bossDoors.length > 0 && servante.life > 0 && !servante.destroyed) {
            for (e1 in bossDoors) {
                if ((e1._level == null ? null : (e1._level == null ? null : e1._level.map).getRoomAt(e1.cx, e1.cy)) == (servante._level == null ? null : (servante._level == null ? null : servante._level.map).getRoomAt(servante.cx, servante.cy))) {
                    this.cm.__add(function(): Void {

        e1.closeAndLock(function() {
        if (e1.isMain) {
            hero.lookAt(e1);
            pr.Game.ME.curLevel.fx.attackAnnounce(hero);
        }
    });
    
        }, 0, null);
                }
            }
            this.cm.__add(function(): Void {

    
        }, 750, null);
            this.cm.__add(function(): Void { servante.teleJump.setTeleJumpData(jumpData); }, 0, null);
            this.cm.__add(function(): Void {

        servante.teleJump.forceSetPoint((hero._level == null ? null : (hero._level == null ? null : hero._level.map).getRoomAt(hero.cx, hero.cy)).x + spotTacEnd.cx, (hero._level == null ? null : (hero._level == null ? null : hero._level.map).getRoomAt(hero.cx, hero.cy)).y + spotTacEnd.cy);
    
        }, 0, null);
            this.cm.__add(function(): Void {
        servante.teleJump.dynOnExecute(0.0);
    }, 0, null);
            this.cm.__add(function() {
        var cdInst: tool.Cooldown.ToolCdInst;
        var servanteCd: tool.Cooldown = servante.cd;
        var frames: Float = 99999.0 * servante.cd.baseFps;
        if (!servanteCd.fastCheck.exists(511705088)) {
            servanteCd._setF(511705088, frames, false);
        }
    }, 0, null);
        } else {
            if (Std.downcast(hero._level.lDisp, Lighthouse) != null) {
                this.cm.__add(function() {
        Std.downcast(hero._level.lDisp, Lighthouse).manager.openedDoors = true;
    }, 0, null);
            }
            this.cm.__add(function() {
        var viewport2: Viewport = hero._level.viewport;
        viewport2.tw.create_(function(): Dynamic { return viewport2.zoom; }, function(var1: Dynamic): Void {

        (viewport2).set_zoom(cast(var1, Float));
    
        }, null, 1.0, null, 500.0).update(viewport2.updateSizes);
    }, 0, null);
            this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
        }
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.shakeS(1.0, 0.0, 0.5);
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.track(servante, false);
    }, 0, null);
        this.cm.__add(function(): Void { hero.lookAt(servante); }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.attackAnnounce(hero);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 750, null);
        if (this.servanteSurvival != null) {
            this.cm.__add(function(): Void {
        this.servanteSurvival.spr.get_anim().play("atkA", null, null);
    }, 0, null);
        }
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.track(servante, false);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 500, null);
        if (this.servanteSurvival != null) {
            this.cm.__add(function() {
        var arg0ServanteSurvival: en.mob.AmazonSurvival = this.servanteSurvival;
        var arg0ServanteSurvival2: en.mob.AmazonSurvival = this.servanteSurvival;
        pr.Game.ME.curLevel.lAudio.playEventAt(this.spellSound, (arg0ServanteSurvival.cx + arg0ServanteSurvival.xr) * 24.0, (arg0ServanteSurvival2.cy + arg0ServanteSurvival2.yr) * 24.0 - arg0ServanteSurvival2.hei * 0.5, null, null, null);
    }, 0, null);
            this.cm.__add(function() {
        var arg0ServanteSurvival: en.mob.AmazonSurvival = this.servanteSurvival;
        var arg0ServanteSurvival2: en.mob.AmazonSurvival = this.servanteSurvival;
        pr.Game.ME.curLevel.fx.radiusExplosion((arg0ServanteSurvival.cx + arg0ServanteSurvival.xr) * 24.0 + 60.0 * this.servanteSurvival.dir, (arg0ServanteSurvival2.cy + arg0ServanteSurvival2.yr) * 24.0, 3.5, 16776960, 0.7);
    }, 0, null);
            this.cm.__add(function() {
        var arg0ServanteSurvival: en.mob.AmazonSurvival = this.servanteSurvival;
        var arg0ServanteSurvival2: en.mob.AmazonSurvival = this.servanteSurvival;
        pr.Game.ME.curLevel.fx.dispLine((arg0ServanteSurvival.cx + arg0ServanteSurvival.xr) * 24.0, (arg0ServanteSurvival2.cy + arg0ServanteSurvival2.yr) * 24.0 - arg0ServanteSurvival2.hei * 0.5, (this.servanteSurvival.dir == 1 ? 0.85 : 2.29), 96.0);
    }, 0, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.shakeS(1.0, 1.0, 0.5);
    }, 0, null);
        }
        this.cm.__add(function(): Void {

    
        }, 500, null);
        this.cm.__add(function(): Void { hero.lookAt(servante); }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.track(hero, false);
    }, 0, null);
        this.cm.__add(function(): Void {
        HUD.ME.show(null);
    }, 0, null);
        this.cm.__add(function(): Void { servante.setNemesisTarget(hero); }, 0, null);
        this.cm.__add(function(): Void {
        servante.inSecondBossFight = true;
    }, 0, null);
        this.cm.__add(function(): Void {
        servante.lockAiS(0.3);
    }, 0, null);
        if (servante != null) {
            this.cm.__add(function(): Void {
        servante.removeAllAffects(27);
    }, 0, null);
            this.cm.__add(function(): Void {
        servante.removeAllAffects(25);
    }, 0, null);
            this.cm.__add(function(): Void {
        servante.removeAllAffects(5);
    }, 0, null);
            this.cm.__add(function() {
        servante.cd._unsetK(511705088);
    }, 0, null);
            this.cm.__add(function() {
        servante.cd._unsetK(1054867456);
    }, 0, null);
            this.cm.__add(function(): Void {
        servante.setDotsResistance(false);
    }, 0, null);
            this.cm.__add(function(): Void {

        var cdInst: tool.Cooldown.ToolCdInst;
        var cdRecv: tool.Cooldown = servante.cd;
        var cdFps: tool.Cooldown = servante.cd;
        cdRecv._setF(1050673152, (this.manager.get_currentTimeInBossRoom() + 0.3) * cdFps.baseFps, false);
    
        }, 0, null);
            this.cm.__add(function(): Void {
        servante.tpAwayFromHeroBool = false;
    }, 0, null);
            this.cm.__add(function() {
        servante.cd._unsetK(1042284544);
    }, 0, null);
            this.cm.__add(function(): Void {
        servante.hasFight = true;
    }, 0, null);
            this.cm.__add(function(): Void {
        servante.tpInsideBossRoom(0.1);
    }, 0, null);
        }
        this.cm.__add(function(): Void {

        HUD.ME.initBossBar(servante, [this.servanteSurvival]);
    
        }, 0, null);
        this.cm.__add(function(): Void {
        HUD.ME.showBossBar();
    }, 0, null);
        if (this.servanteSurvival != null) {
            this.cm.__add(function(): Void {
        this.servanteSurvival.removeAllAffects(27);
    }, 0, null);
            this.cm.__add(function(): Void {
        this.servanteSurvival.removeAllAffects(25);
    }, 0, null);
            this.cm.__add(function(): Void {
        this.servanteSurvival.removeAllAffects(5);
    }, 0, null);
            this.cm.__add(function(): Void {
        this.servanteSurvival.inSecondBossFight = true;
    }, 0, null);
            this.cm.__add(function(): Void {
        this.servanteSurvival.setNemesisTarget(hero);
    }, 0, null);
            this.cm.__add(function(): Void {
        this.servanteSurvival.lockAiS(0.3);
    }, 0, null);
            if (servante != null && servante.life > 0 && !servante.destroyed) {
                this.cm.__add(function() {
        var cdInst: tool.Cooldown.ToolCdInst;
        this.servanteSurvival.cd._setF(1042284544, 99999.0 * this.servanteSurvival.cd.baseFps, false);
    }, 0, null);
                this.cm.__add(function() {
        this.servanteSurvival.cd._unsetK(1050673152);
    }, 0, null);
                this.cm.__add(function(): Void {
        this.servanteSurvival.tpAwayFromHero(0.3, true, false);
    }, 0, null);
            }
        }
        this.cm.__add(function(): Void {
        this.manager.resetBossFightData();
    }, 0, null);
        this.cm.__add(function() {
        var viewport2: Viewport = hero._level.viewport;
        viewport2.tw.create_(function(): Dynamic { return viewport2.zoom; }, function(var1: Dynamic): Void {

        (viewport2).set_zoom(cast(var1, Float));
    
        }, null, 1.0, null, 500.0).update(viewport2.updateSizes);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
    }












}
