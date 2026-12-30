// This file has been completely decompiled.
package cine;

import level.LevelMap;
import level.LevelTypes.Marker;
import level.Room;
import ui.HUD;
import libs.misc.Tweenie;
import tool.Cooldown.__ClosureCtx_6328;
class StartAmazonBrutalBossFight extends GameCinematic {
    public var manager: en.AmazonManager;
    public var servante: en.mob.AmazonBase;
    public var servanteBrutal: en.mob.AmazonBrutal;
    public var servanteSurvival: en.mob.AmazonSurvival;
    public var servanteTactic: en.mob.AmazonTactic;
    public var tpSpellSound: hxd.res.Sound;

    public function new(hero: en.Hero) {
        this.tpSpellSound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/weapon/weapon_throwingspear_tp.wav", hxd.res.Sound); }) : hxd.res.Sound);
        super();
        tool.log.LogUtils.logInformation("Begin Lighthouse Brutal Boss Fight", cast { fileName: "src/cine/StartAmazonBrutalBossFight.hx", lineNumber: 16, className: "cine.StartAmazonBrutalBossFight", methodName: "new" });
        this.manager = (pr.Level.inlineL41(hero._level.entitiesByClass, 26020) : Array<en.AmazonManager>)[0];
        var game: pr.Game = pr.Game.ME;
        var bossDoors: Array<en.inter.door.BossDoor> = pr.Level.inlineL41(hero._level.entitiesByClass, 30847);
        this.servante = (pr.Level.inlineL41(hero._level.entitiesByClass, 38651) : Array<en.mob.AmazonBrutal>)[0];
        this.servanteSurvival = (pr.Level.inlineL41(hero._level.entitiesByClass, 17814) : Array<en.mob.AmazonSurvival>)[0];
        this.servanteTactic = (pr.Level.inlineL41(hero._level.entitiesByClass, 52880) : Array<en.mob.AmazonTactic>)[0];
        this.servanteBrutal = (pr.Level.inlineL41(hero._level.entitiesByClass, 38651) : Array<en.mob.AmazonBrutal>)[0];
        this.manager.onBossFightCinematicStarted();
        this.manager.initCurrentFireStopDuringnBossSpot();
        var spot: Marker = (hero._level == null ? null : (hero._level == null ? null : hero._level.map).getRoomAt(hero.cx, hero.cy)).getMarker("CustomSpot", "bossSpot");
        var spotTacEnd: Marker = (hero._level == null ? null : (hero._level == null ? null : hero._level.map).getRoomAt(hero.cx, hero.cy)).getMarker("CustomSpot", "airShootLeft");
        var spotBrutalStart: Marker = (hero._level == null ? null : (hero._level == null ? null : hero._level.map).getRoomAt(hero.cx, hero.cy)).getMarker("CustomSpot", "brutalSpawnPoint");
        var spotSurvivalStart: Marker = (hero._level == null ? null : (hero._level == null ? null : hero._level.map).getRoomAt(hero.cx, hero.cy)).getMarker("CustomSpot", "SurvivalSpawnPoint");
        var var167: Bool;
        if (this.servanteSurvival != null) {
            var servanteSurvival5: en.mob.AmazonSurvival = this.servanteSurvival;
            var167 = servanteSurvival5.life > 0 && !servanteSurvival5.destroyed;
        } else {
            var167 = false;
        }
        var cdInst2: tool.Cooldown.ToolCdInst;
        if (var167) {
            this.servanteSurvival.setAffectS(27, 99999.0);
            this.servanteSurvival.setAffectS(25, 99999.0);
            this.servanteSurvival.setAffectS(5, 99999.0);
            this.servanteSurvival.lookAt(hero);
            this.servanteSurvival.didIntroduce = true;
            this.servanteSurvival.cd._setF(1042284544, 99999.0 * this.servanteSurvival.cd.baseFps, false);
            this.servanteSurvival.setPosCase((hero._level == null ? null : (hero._level == null ? null : hero._level.map).getRoomAt(hero.cx, hero.cy)).x + spotSurvivalStart.cx, (hero._level == null ? null : (hero._level == null ? null : hero._level.map).getRoomAt(hero.cx, hero.cy)).y + spotSurvivalStart.cy, null, null);
            var servanteSurvival7: en.mob.AmazonSurvival = this.servanteSurvival;
            var servanteSurvival4: en.mob.AmazonSurvival = this.servanteSurvival;
            pr.Game.ME.curLevel.fx.smokeBomb((servanteSurvival7.cx + servanteSurvival7.xr) * 24.0, (servanteSurvival4.cy + servanteSurvival4.yr) * 24.0 - servanteSurvival4.hei * 0.5, 72.0, 16777215, null, null);
            this.servanteSurvival.cd._unsetK(1048576000);
            this.servanteSurvival.cd._unsetK(1046478848);
            this.servanteSurvival.cd._unsetK(1044381696);
            this.servanteSurvival.interruptSkills();
            this.servanteSurvival.cleanDOT();
            this.servanteSurvival.setNemesisTarget(hero);
            this.servanteSurvival.inSecondBossFight = false;
            this.servanteSurvival.inFirstBossFight = false;
            this.servanteSurvival.inThirdBossFight = true;
            this.manager.inFightAmazon = 0;
        }
        var var299: Bool;
        if (this.servanteTactic != null) {
            var servanteTactic3: en.mob.AmazonTactic = this.servanteTactic;
            var299 = servanteTactic3.life > 0 && !servanteTactic3.destroyed;
        } else {
            var299 = false;
        }
        if (var299) {
            this.servanteTactic.setAffectS(27, 99999.0);
            this.servanteTactic.setAffectS(25, 99999.0);
            this.servanteTactic.setAffectS(5, 99999.0);
            this.servanteTactic.didIntroduce = true;
            this.servanteTactic.cd._setF(1042284544, 99999.0 * this.servanteTactic.cd.baseFps, false);
            this.servanteTactic.setPosCase((hero._level == null ? null : (hero._level == null ? null : hero._level.map).getRoomAt(hero.cx, hero.cy)).x + spot.cx - 3, (hero._level == null ? null : (hero._level == null ? null : hero._level.map).getRoomAt(hero.cx, hero.cy)).y + spot.cy, null, null);
            var servanteTactic5: en.mob.AmazonTactic = this.servanteTactic;
            var servanteTactic2: en.mob.AmazonTactic = this.servanteTactic;
            pr.Game.ME.curLevel.fx.smokeBomb((servanteTactic5.cx + servanteTactic5.xr) * 24.0, (servanteTactic2.cy + servanteTactic2.yr) * 24.0 - servanteTactic2.hei * 0.5, 72.0, 16777215, null, null);
            this.servanteTactic.cd._unsetK(1048576000);
            this.servanteTactic.cd._unsetK(1046478848);
            this.servanteTactic.cd._unsetK(1044381696);
            this.servanteTactic.interruptSkills();
            this.servanteTactic.cleanDOT();
            this.servanteTactic.setNemesisTarget(hero);
            this.servanteTactic.inFirstBossFight = false;
            this.servanteTactic.inSecondBossFight = false;
            this.servanteTactic.inThirdBossFight = true;
            this.manager.inFightAmazon = 0;
        }
        var var447: Bool;
        if (this.servante != null) {
            var servante4: en.mob.AmazonBase = this.servante;
            var447 = servante4.life > 0 && !servante4.destroyed;
        } else {
            var447 = false;
        }
        if (var447) {
            this.servante.setAffectS(27, 99999.0);
            this.servante.setAffectS(25, 99999.0);
            this.servante.setAffectS(5, 99999.0);
            this.servante.hasGravity = false;
            this.servante.setPosCase((hero._level == null ? null : (hero._level == null ? null : hero._level.map).getRoomAt(hero.cx, hero.cy)).x + spotBrutalStart.cx, (hero._level == null ? null : (hero._level == null ? null : hero._level.map).getRoomAt(hero.cx, hero.cy)).y + spotBrutalStart.cy, null, null);
            var servante6: en.mob.AmazonBase = this.servante;
            var servante2: en.mob.AmazonBase = this.servante;
            pr.Game.ME.curLevel.fx.smokeBomb((servante6.cx + servante6.xr) * 24.0, (servante2.cy + servante2.yr) * 24.0 - servante2.hei * 0.5, 72.0, 16777215, null, null);
            this.servante.cd._unsetK(1048576000);
            this.servante.cd._unsetK(1046478848);
            this.servante.cd._unsetK(1044381696);
            this.servante.interruptSkills();
            this.servante.cleanDOT();
            this.servante.didIntroduce = true;
            var servante7: en.mob.AmazonBase = this.servante;
            var servante3: en.mob.AmazonBase = this.servante;
            var var567: Int = ((hero == null ? servante3.dir : ((servante3.cx + servante3.xr) * 24.0 > (hero.cx + hero.xr) * 24.0 ? -1 : 1)) >= 0 ? 1 : -1);
            if (servante7.onDirChange != null && servante7.dir != var567) {
                servante7.onDirChange(var567);
            }
            @:bypassAccessor servante7.dir = var567;
            this.manager.inFightAmazon = 0;
            this.servante.spr.get_anim().play("wallLand", null, null).stopOnLastFrame();
            for (e in (cast pr.Level.inlineL41(this.servante._level.entitiesByClass, 1428) : Array<en.Bullet>)) {
                e.destroy();
            }
        } else {
            var var594: Bool;
            if (this.servanteSurvival != null) {
                var servanteSurvival8: en.mob.AmazonSurvival;
                servanteSurvival8 = this.servanteSurvival;
                var594 = servanteSurvival8.life > 0 && !servanteSurvival8.destroyed;
            } else {
                var594 = false;
            }
            if (var594) {
                this.servante = this.servanteSurvival;
            } else {
                var var600: Bool;
                if (this.servanteTactic != null) {
                    var servanteTactic6: en.mob.AmazonTactic;
                    servanteTactic6 = this.servanteTactic;
                    var600 = servanteTactic6.life > 0 && !servanteTactic6.destroyed;
                } else {
                    var600 = false;
                }
                if (var600) {
                    this.servante = this.servanteTactic;
                }
            }
        }
        this.servante.nextIsTPBool = false;
        hero.cancelMainSkills(null);
        hero.cancelVelocities();
        var jumpDataSurvival: tool.skill.mobSkill.TeleJump.TeleJumpData = new tool.skill.mobSkill.TeleJump.TeleJumpData();
        var jumpDataTac: tool.skill.mobSkill.TeleJump.TeleJumpData = new tool.skill.mobSkill.TeleJump.TeleJumpData();
        this.cm.__beginNewQueue();
        this.cm.__add(function(): Void {
        HUD.ME.hide(null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 500, null);
        if (pr.Game.ME != null && pr.Game.ME.isTraining() || pr.Game.ME.isBossRush()) {
            this.cm.__add(function(): Void {
        this.manager.startFightMusic(true);
    }, 0, null);
        }
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.track(this.servante, false);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 500, null);
        if (bossDoors.length > 0) {
            for (e1 in bossDoors) {
                var var640: Room;
                var640 = (e1._level == null ? null : (e1._level == null ? null : e1._level.map).getRoomAt(e1.cx, e1.cy));
                var servante8: en.mob.AmazonBase;
                servante8 = this.servante;
                if (var640 == (servante8._level == null ? null : (servante8._level == null ? null : servante8._level.map).getRoomAt(servante8.cx, servante8.cy))) {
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
        }
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.shakeS(1.0, 0.0, 0.5);
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.track(this.servante, false);
    }, 0, null);
        this.cm.__add(function(): Void {
        hero.lookAt(this.servante);
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.attackAnnounce(hero);
    }, 0, null);
        if (this.servanteBrutal != null) {
            this.cm.__add(() -> {
        this.servanteBrutal.cineTargetWallPos = { x: ((hero._level == null ? null : (hero._level == null ? null : hero._level.map).getRoomAt(hero.cx, hero.cy)).x + spot.cx) + 5, y: (hero._level == null ? null : (hero._level == null ? null : hero._level.map).getRoomAt(hero.cx, hero.cy)).y + spot.cy };
        return;
    }, 0, null);
            this.cm.__add(function(): Void {
        this.servanteBrutal.move = new tool.mv.MvFly(this.servanteBrutal);
    }, 0, null);
            this.cm.__add(function(): Void {
        this.servanteBrutal.move.speed = 0.8;
    }, 0, null);
            this.cm.__add(function(): Void {
        this.servanteBrutal.spr.get_anim().play("wallJump", null, null);
    }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 100, null);
            this.cm.__add(function(): Void {
        this.servanteBrutal.spr.get_anim().play("spinAtk", null, null).loop(null);
    }, 0, null);
            this.cm.__add(function() {
        this.servanteBrutal.cd._hasSetF(511705088, 99999.0 * this.servanteBrutal.cd.baseFps, false);
    }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 750, null);
            this.cm.__add(function(): Void {
        this.servanteBrutal.spr.get_anim().play("idle", null, null).loop(null);
    }, 0, null);
        }
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.shakeS(1.0, 0.0, 0.5);
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.track(this.servante, false);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 500, null);
        if (this.servanteBrutal != null) {
            this.cm.__add(function(): Void {
        this.servanteBrutal.move.stop();
    }, 0, null);
            this.cm.__add(function(): Void {
        this.servanteBrutal.dx = 0.0;
    }, 0, null);
            this.cm.__add(function(): Void {
        this.servanteBrutal.dy = 0.0;
    }, 0, null);
        }
        if (this.servanteSurvival != null) {
            this.cm.__add(() -> {
        this.servanteSurvival.addAfterImage((((hero._level == null ? null : (hero._level == null ? null : hero._level.map).getRoomAt(hero.cx, hero.cy)).x + spot.cx + 4 * this.servanteSurvival.dir * -1) * 24 : Float), ((hero._level == null ? null : (hero._level == null ? null : hero._level.map).getRoomAt(hero.cx, hero.cy)).y + spot.cy - 4) * 24, this.servante.dir);
        return;
    }, 0, null);
            this.cm.__add(() -> {
        pr.Game.ME.curLevel.fx.teleportArrival(((hero._level == null ? null : (hero._level == null ? null : hero._level.map).getRoomAt(hero.cx, hero.cy)).x + spot.cx : Float), (hero._level == null ? null : (hero._level == null ? null : hero._level.map).getRoomAt(hero.cx, hero.cy)).y + spot.cy, 1.0, 15286550);
        return;
    }, 0, null);
            this.cm.__add(() -> {
        var servanteSurvival2: en.mob.AmazonSurvival = this.servanteSurvival;
        var servanteSurvival3: en.mob.AmazonSurvival = this.servanteSurvival;
        pr.Game.ME.curLevel.fx.aggressiveTeleport((servanteSurvival2.cx + servanteSurvival2.xr : Float) * 24.0, ((servanteSurvival3.cy + servanteSurvival3.yr) * 24.0 - servanteSurvival3.hei * 0.5 : Float), ((hero._level == null ? null : (hero._level == null ? null : hero._level.map).getRoomAt(hero.cx, hero.cy)).x + spot.cx : Float), (hero._level == null ? null : (hero._level == null ? null : hero._level.map).getRoomAt(hero.cx, hero.cy)).y + spot.cy, 15286550, 0.0, 0.3);
        return;
    }, 0, null);
            this.cm.__add(() -> {
        this.servanteSurvival.setPosCase((hero._level == null ? null : (hero._level == null ? null : hero._level.map).getRoomAt(hero.cx, hero.cy)).x + spot.cx, (hero._level == null ? null : (hero._level == null ? null : hero._level.map).getRoomAt(hero.cx, hero.cy)).y + spot.cy, null, null);
        return;
    }, 0, null);
            this.cm.__add(function() {
        var arg0ServanteSurvival: en.mob.AmazonSurvival = this.servanteSurvival;
        var arg0ServanteSurvival2: en.mob.AmazonSurvival = this.servanteSurvival;
        pr.Game.ME.curLevel.fx.dust_effect((arg0ServanteSurvival.cx + arg0ServanteSurvival.xr) * 24.0, (arg0ServanteSurvival2.cy + arg0ServanteSurvival2.yr) * 24.0 - arg0ServanteSurvival2.hei * 0.5 - 15.0, 1.0, 12299659);
    }, 0, null);
            this.cm.__add(() -> {
        var servanteSurvival2: en.mob.AmazonSurvival = this.servanteSurvival;
        var servanteSurvival3: en.mob.AmazonSurvival = this.servanteSurvival;
        pr.Game.ME.curLevel.fx.entityTeleport((servanteSurvival2.cx + servanteSurvival2.xr : Float) * 24.0, ((servanteSurvival3.cy + servanteSurvival3.yr) * 24.0 - servanteSurvival3.hei * 0.5 : Float), ((hero._level == null ? null : (hero._level == null ? null : hero._level.map).getRoomAt(hero.cx, hero.cy)).x + spot.cx * 24 : Float), ((hero._level == null ? null : (hero._level == null ? null : hero._level.map).getRoomAt(hero.cx, hero.cy)).y + spot.cy + 1) * 24 * 0.5, 16612096, false, true, true);
        return;
    }, 0, null);
            this.cm.__add(function() {
        var arg0ServanteSurvival: en.mob.AmazonSurvival = this.servanteSurvival;
        var arg0ServanteSurvival2: en.mob.AmazonSurvival = this.servanteSurvival;
        pr.Game.ME.curLevel.lAudio.playEventAt(this.tpSpellSound, (arg0ServanteSurvival.cx + arg0ServanteSurvival.xr) * 24.0, (arg0ServanteSurvival2.cy + arg0ServanteSurvival2.yr) * 24.0 - arg0ServanteSurvival2.hei * 0.5, null, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        this.servanteSurvival.spr.get_anim().play("idle", null, null).loop(null);
    }, 0, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.shakeS(1.0, 0.0, 0.5);
    }, 0, null);
        }
        if (this.servanteBrutal != null) {
            this.cm.__add(function(): Void {
        this.servanteBrutal.spr.get_anim().stopWithStateAnims();
    }, 0, null);
            this.cm.__add(function(): Void {
        this.servanteBrutal.spr.get_anim().play("idle", null, null).loop(null);
    }, 0, null);
        }
        if (this.servanteTactic != null) {
            this.cm.__add(function(): Void {

    
        }, 500, null);
            this.cm.__add(function(): Void {
        this.servanteTactic.teleJump.setTeleJumpData(jumpDataTac);
    }, 0, null);
            this.cm.__add(() -> {
        this.servanteTactic.teleJump.forceSetPoint((hero._level == null ? null : (hero._level == null ? null : hero._level.map).getRoomAt(hero.cx, hero.cy)).x + spotTacEnd.cx, (hero._level == null ? null : (hero._level == null ? null : hero._level.map).getRoomAt(hero.cx, hero.cy)).y + spotTacEnd.cy);
        return;
    }, 0, null);
            this.cm.__add(function(): Void {
        this.servanteTactic.teleJump.dynOnExecute(0.0);
    }, 0, null);
            this.cm.__add(function() {
        this.servanteTactic.cd._hasSetF(511705088, 99999.0 * this.servanteTactic.cd.baseFps, false);
    }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 450, null);
        }
        this.cm.__add(function(): Void {

    
        }, 750, null);
        this.cm.__add(function(): Void {
        hero.lookAt(this.servante);
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.track(hero, false);
    }, 0, null);
        this.cm.__add(function(): Void {
        HUD.ME.show(null);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.servante.setNemesisTarget(hero);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.servante.inSecondBossFight = false;
    }, 0, null);
        this.cm.__add(function(): Void {
        this.servante.inThirdBossFight = true;
    }, 0, null);
        this.cm.__add(function(): Void {
        this.servante.lockAiS(0.3);
    }, 0, null);
        this.cm.__add(function(): Void {
        HUD.ME.initBossBar(this.servante, [this.servanteSurvival, this.servanteTactic]);
    }, 0, null);
        this.cm.__add(function(): Void {
        HUD.ME.showBossBar();
    }, 0, null);
        if (this.servante != null) {
            this.cm.__add(function(): Void {
        this.servante.removeAllAffects(27);
    }, 0, null);
            this.cm.__add(function(): Void {
        this.servante.removeAllAffects(25);
    }, 0, null);
            this.cm.__add(function(): Void {
        this.servante.removeAllAffects(5);
    }, 0, null);
            this.cm.__add(function(): Void {
        this.servante.setDotsResistance(false);
    }, 0, null);
            this.cm.__add(function() {
        var cdInst: tool.Cooldown.ToolCdInst;
        var cdRecv = this.servante.cd;
        var cdFps = this.servante.cd;
        cdRecv._setF(1050673152, this.manager.get_currentTimeInBossRoom() * cdFps.baseFps, false);
    }, 0, null);
            this.cm.__add(function(): Void {
        this.servante.tpAwayFromHeroBool = false;
    }, 0, null);
            this.cm.__add(function() {
        this.servante.cd._unsetK(1042284544);
    }, 0, null);
            this.cm.__add(function(): Void {
        this.servante.hasFight = true;
    }, 0, null);
            this.cm.__add(function(): Void {
        this.servante.tpInsideBossRoom(0.1);
    }, 0, null);
        }
        if (this.servanteBrutal != null) {
            this.cm.__add(function(): Void {
        this.servanteBrutal.move.stop();
    }, 0, null);
            this.cm.__add(function(): Void {
        this.servanteBrutal.dx = 0.0;
    }, 0, null);
            this.cm.__add(function(): Void {
        this.servanteBrutal.dy = 0.0;
    }, 0, null);
            this.cm.__add(function(): Void {
        this.servanteBrutal.currentSkill = this.servanteBrutal.skillsPattern.length - 1;
    }, 0, null);
            this.cm.__add(function() {
        var cdInst: tool.Cooldown.ToolCdInst;
        this.servanteBrutal.cd._setF(618659840, 0.6 * this.servanteBrutal.cd.baseFps, false);
    }, 0, null);
        }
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
        this.servanteSurvival.inSecondBossFight = false;
    }, 0, null);
            this.cm.__add(function(): Void {
        this.servanteSurvival.inThirdBossFight = true;
    }, 0, null);
            this.cm.__add(function(): Void {
        this.servanteSurvival.lockAiS(0.3);
    }, 0, null);
            var var945: Bool;
            if (this.servanteTactic != null) {
                var servanteTactic7: en.mob.AmazonTactic;
                servanteTactic7 = this.servanteTactic;
                var945 = servanteTactic7.life > 0 && !servanteTactic7.destroyed;
            } else {
                var945 = false;
            }
            var var951: Bool;
            if (!var945) {
                if (this.servante != null) {
                    var servante9: en.mob.AmazonBase;
                    servante9 = this.servante;
                    var951 = servante9.life > 0 && !servante9.destroyed;
                } else {
                    var951 = false;
                }
            } else {
                var951 = true;
            }
            if (var951) {
                this.cm.__add(function() {
        var cdInst: tool.Cooldown.ToolCdInst;
        this.servanteSurvival.cd._setF(1042284544, 99999.0 * this.servanteSurvival.cd.baseFps, false);
    }, 0, null);
                this.cm.__add(function() {
        this.servanteSurvival.cd._unsetK(1050673152);
    }, 0, null);
                this.cm.__add(function(): Void {
        this.servanteSurvival.hasFight = false;
    }, 0, null);
                this.cm.__add(function(): Void {
        this.servanteSurvival.nextIsTp();
    }, 0, null);
                this.cm.__add(function(): Void {
        this.servanteSurvival.tpAwayFromHeroBool = true;
    }, 0, null);
                this.cm.__add(function(): Void {
        this.servanteSurvival.tpAwayFromHero(0.3, true, false);
    }, 0, null);
            }
        }
        if (this.servanteTactic != null) {
            this.cm.__add(function(): Void {
        this.servanteTactic.removeAllAffects(27);
    }, 0, null);
            this.cm.__add(function(): Void {
        this.servanteTactic.removeAllAffects(25);
    }, 0, null);
            this.cm.__add(function(): Void {
        this.servanteTactic.removeAllAffects(5);
    }, 0, null);
            this.cm.__add(function(): Void {
        this.servanteTactic.inSecondBossFight = false;
    }, 0, null);
            this.cm.__add(function(): Void {
        this.servanteTactic.inThirdBossFight = true;
    }, 0, null);
            this.cm.__add(function(): Void {
        this.servanteTactic.lockAiS(0.3);
    }, 0, null);
            var var1006: Bool;
            if (this.servanteSurvival != null) {
                var servanteSurvival9: en.mob.AmazonSurvival;
                servanteSurvival9 = this.servanteSurvival;
                var1006 = servanteSurvival9.life > 0 && !servanteSurvival9.destroyed;
            } else {
                var1006 = false;
            }
            var var1012: Bool;
            if (!var1006) {
                if (this.servante != null) {
                    var servante10: en.mob.AmazonBase;
                    servante10 = this.servante;
                    var1012 = servante10.life > 0 && !servante10.destroyed;
                } else {
                    var1012 = false;
                }
            } else {
                var1012 = true;
            }
            if (var1012) {
                this.cm.__add(function() {
        var cdInst: tool.Cooldown.ToolCdInst;
        this.servanteTactic.cd._setF(1042284544, 99999.0 * this.servanteTactic.cd.baseFps, false);
    }, 0, null);
                this.cm.__add(function() {
        this.servanteTactic.cd._unsetK(1050673152);
    }, 0, null);
                this.cm.__add(function(): Void {
        this.servanteTactic.hasFight = false;
    }, 0, null);
                this.cm.__add(function(): Void {
        this.servanteTactic.nextIsTp();
    }, 0, null);
                this.cm.__add(function(): Void {
        this.servanteTactic.tpAwayFromHeroBool = true;
    }, 0, null);
                this.cm.__add(function(): Void {
        this.servanteTactic.tpAwayFromHero(0.3, true, false);
    }, 0, null);
            }
        }
        this.cm.__add(function(): Void {
        this.manager.resetBossFightData();
    }, 0, null);
        this.cm.__add(function() {
        var viewport2: Viewport = hero._level.viewport;
        viewport2.tw.create_(function(): Dynamic { return viewport2.zoom; }, function(_setV: Dynamic): Void { viewport2.set_zoom(cast(_setV, Float)); }, null, 1.0, null, 500.0).update(viewport2.updateSizes);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
    }











}
