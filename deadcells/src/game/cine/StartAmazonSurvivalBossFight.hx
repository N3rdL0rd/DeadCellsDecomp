// This file has been completely decompiled.
package cine;

import level.LevelDisp;
import level.LevelMap;
import level.LevelTypes.Marker;
import level.Room;
import ui.HUD;
import level.disp.Lighthouse;
import libs.Process;
import libs.data.GetText;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.Text;
import tool.Cooldown.__ClosureCtx_6270;
import tool.Cooldown.__ClosureCtx_6328;
import tool.Cooldown.__ClosureCtx_6916;
class StartAmazonSurvivalBossFight extends GameCinematic {
    public var manager: en.AmazonManager;
    public var servante: en.mob.AmazonSurvival;
    public var spellSound: hxd.res.Sound;
    public var tpSpellSound: hxd.res.Sound;

    public function new(hero: en.Hero) {
        this.tpSpellSound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/weapon/weapon_throwingspear_tp.wav", hxd.res.Sound); }) : hxd.res.Sound);
        this.spellSound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/enm_amazon_s_release1.wav", hxd.res.Sound); }) : hxd.res.Sound);
        super();
        tool.log.LogUtils.logInformation("Begin Lighthouse Survival Boss Fight", cast { fileName: "src/cine/StartAmazonSurvivalBossFight.hx", lineNumber: 13, className: "cine.StartAmazonSurvivalBossFight", methodName: "new" });
        this.manager = (pr.Level.inlineL41(hero._level.entitiesByClass, 26020) : Array<en.AmazonManager>)[0];
        var game: pr.Game = pr.Game.ME;
        var bossDoors: Array<en.inter.door.BossDoor> = pr.Level.inlineL41(hero._level.entitiesByClass, 30847);
        this.servante = (pr.Level.inlineL41(hero._level.entitiesByClass, 17814) : Array<en.mob.AmazonSurvival>)[0];
        this.manager.onBossFightCinematicStarted();
        this.manager.initCurrentFireStopDuringnBossSpot();
        var var117: Bool;
        if (this.servante != null) {
            var servante7: en.mob.AmazonSurvival = this.servante;
            var117 = !(servante7.life > 0 && !servante7.destroyed);
        } else {
            var117 = true;
        }
        if (var117) {
            return;
        }
        var spot: Marker = (hero._level == null ? null : ((hero._level == null ? null : hero._level.map)).getRoomAt(hero.cx, hero.cy)).getMarker("CustomSpot", "bossSpot");
        var tpSpot: Marker = (hero._level == null ? null : ((hero._level == null ? null : hero._level.map)).getRoomAt(hero.cx, hero.cy)).getMarker("CustomSpot", "bossTPSpot");
        var servanteCd2: tool.Cooldown = this.servante.cd;
        var var141: Float = Math.ffloor(99999.0 * this.servante.cd.baseFps * 1000.0) / 1000.0;
        var get3: tool.Cooldown.CdInst = servanteCd2.fastCheck.get(1042284544);
        var cdInst2: tool.Cooldown.CdInst;
        if (get3 != null && var141 < get3.frames && false) {
        } else {
            if (var141 <= 0.0 && get3 != null) {
                if (get3 != null) {
                    servanteCd2.cdList.remove(get3);
                    get3.frames = 0.0;
                    servanteCd2.fastCheck.remove(get3.k);
                }
            } else {
                if (get3 != null) {
                    get3.frames = var141;
                } else {
                    cdInst2 = new tool.Cooldown.CdInst(1042284544, var141);
                    servanteCd2.fastCheck.set(1042284544, cdInst2);
                    servanteCd2.cdList.push(cdInst2);
                }
            }
        }
        this.servante.interruptSkills();
        this.servante.setPosCase(((hero._level == null ? null : ((hero._level == null ? null : hero._level.map)).getRoomAt(hero.cx, hero.cy)).x + spot.cx), (hero._level == null ? null : ((hero._level == null ? null : hero._level.map)).getRoomAt(hero.cx, hero.cy)).y + spot.cy, null, null);
        var servante9: en.mob.AmazonSurvival = this.servante;
        var servante4: en.mob.AmazonSurvival = this.servante;
        pr.Game.ME.curLevel.fx.smokeBomb((servante9.cx + servante9.xr) * 24.0, (servante4.cy + servante4.yr) * 24.0 - servante4.hei * 0.5, 72.0, 16777215, null, null);
        this.servante.cd._unsetK(1044381696);
        this.servante.cd._unsetK(1046478848);
        this.servante.cd._unsetK(1048576000);
        this.servante.didIntroduce = true;
        var servante10: en.mob.AmazonSurvival = this.servante;
        var servante5: en.mob.AmazonSurvival = this.servante;
        var var253: Int = (((hero == null ? servante5.dir : ((servante5.cx + servante5.xr) * 24.0 > (hero.cx + hero.xr) * 24.0 ? -1 : 1))) >= 0 ? 1 : -1);
        if (servante10.onDirChange != null && servante10.dir != var253) {
            servante10.onDirChange(var253);
        }
        servante10.dir = var253;
        this.servante.cleanDOT();
        this.servante.setAffectS(27, 99999.0);
        this.servante.setAffectS(25, 99999.0);
        this.servante.setAffectS(5, 99999.0);
        this.servante.spr.get_anim().play("idle", null, null).loop(null);
        this.servante.spr.get_anim().stopWithStateAnims();
        var var284: Bool;
        if (this.servante != null) {
            var servante11: en.mob.AmazonSurvival = this.servante;
            var284 = servante11.life > 0 && !servante11.destroyed;
        } else {
            var284 = false;
        }
        if (var284) {
            for (e in (cast pr.Level.inlineL41(this.servante._level.entitiesByClass, 1428) : Array<en.Bullet>)) {
                e.destroy();
            }
        }
        hero.cancelMainSkills(null);
        hero.cancelVelocities();
        var langT: GetText = Lang.t;
        var servante12: en.mob.AmazonSurvival = this.servante;
        if (servante12._infos == null) {
            servante12._infos = Data.mob.byId.get(servante12.type);
        }
        var nameBossTxt: Text = Assets.makeMedievalText(langT.get(servante12._infos.name, null), true, null, null);
        game.root.addChildAt(nameBossTxt, Const.ROOT_DP_CTX_UI);
        var moved5189: Float = (Std.int(((Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width())) - Std.int(nameBossTxt.get_textWidth() * nameBossTxt.scaleX)) >> 1);
        nameBossTxt.posChanged = true;
        nameBossTxt.x = moved5189;
        var moved5432: Float = ((Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height())) * 0.18;
        nameBossTxt.posChanged = true;
        nameBossTxt.y = moved5432;
        nameBossTxt.alpha = 0.0;
        nameBossTxt.set_visible(!ui.Console.ME.flags.exists(ui.Console.HIDE_UI));
        this.cm.__beginNewQueue();
        var servante13: en.mob.AmazonSurvival = this.servante;
        if (servante13.life <= 0 || servante13.destroyed) {
            this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
        }
        this.cm.__add(function(): Void {
        HUD.ME.hide(null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 600, null);
        this.cm.__add(function() {
        var viewport2: Viewport = this.servante._level.viewport;
        viewport2.tw.create_(function(): Dynamic { return viewport2.zoom; }, function(var1: Dynamic): Void {

        (viewport2).set_zoom(cast(var1, Float));
    
        }, null, 1.3, null, 300.0).update(viewport2.updateSizes);
    }, 0, null);
        this.cm.__add(function(): Void {

        var _tween: Tween = this.tw.create_(function(): Dynamic { return nameBossTxt.alpha; }, function(this_: Dynamic): Void { nameBossTxt.alpha = cast(this_, Float); }, null, 1.0, null, 400.0);
    
        }, 0, null);
        var var366: Bool;
        if (bossDoors.length > 0) {
            var servante6: en.mob.AmazonSurvival = this.servante;
            var366 = servante6.life > 0 && !servante6.destroyed;
        } else {
            var366 = false;
        }
        if (var366) {
            for (e1 in bossDoors) {
                var var373: Room;
                var373 = (e1._level == null ? null : ((e1._level == null ? null : e1._level.map)).getRoomAt(e1.cx, e1.cy));
                var servante14: en.mob.AmazonSurvival;
                servante14 = this.servante;
                if (var373 == (servante14._level == null ? null : ((servante14._level == null ? null : servante14._level.map)).getRoomAt(servante14.cx, servante14.cy))) {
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
            this.cm.__add(() -> {
        this.servante.addAfterImage((((hero._level == null ? null : (hero._level == null ? null : hero._level.map).getRoomAt(hero.cx, hero.cy)).x + tpSpot.cx + 4 * this.servante.dir * -1) * 24), ((hero._level == null ? null : (hero._level == null ? null : hero._level.map).getRoomAt(hero.cx, hero.cy)).y + tpSpot.cy - 4) * 24, this.servante.dir);
        return;
    }, 0, null);
            this.cm.__add(() -> {
        pr.Game.ME.curLevel.fx.teleportArrival(((hero._level == null ? null : (hero._level == null ? null : hero._level.map).getRoomAt(hero.cx, hero.cy)).x + tpSpot.cx), (hero._level == null ? null : (hero._level == null ? null : hero._level.map).getRoomAt(hero.cx, hero.cy)).y + tpSpot.cy, 1.0, 15286550);
        return;
    }, 0, null);
            this.cm.__add(() -> {
        pr.Game.ME.curLevel.fx.aggressiveTeleport(((hero._level == null ? null : (hero._level == null ? null : hero._level.map).getRoomAt(hero.cx, hero.cy)).x + spot.cx : Float), ((hero._level == null ? null : (hero._level == null ? null : hero._level.map).getRoomAt(hero.cx, hero.cy)).x + spot.cy : Float), ((hero._level == null ? null : (hero._level == null ? null : hero._level.map).getRoomAt(hero.cx, hero.cy)).x + tpSpot.cx), (hero._level == null ? null : (hero._level == null ? null : hero._level.map).getRoomAt(hero.cx, hero.cy)).y + tpSpot.cy, 15286550, 0.0, 0.3);
        return;
    }, 0, null);
            this.cm.__add(() -> {
        this.servante.setPosCase(((hero._level == null ? null : (hero._level == null ? null : hero._level.map).getRoomAt(hero.cx, hero.cy)).x + tpSpot.cx), (hero._level == null ? null : (hero._level == null ? null : hero._level.map).getRoomAt(hero.cx, hero.cy)).y + tpSpot.cy, null, null);
        return;
    }, 0, null);
            this.cm.__add(function() {
        var arg0Servante: en.mob.AmazonSurvival = this.servante;
        var arg0Servante2: en.mob.AmazonSurvival = this.servante;
        pr.Game.ME.curLevel.fx.dust_effect((arg0Servante.cx + arg0Servante.xr) * 24.0, (arg0Servante2.cy + arg0Servante2.yr) * 24.0 - arg0Servante2.hei * 0.5 - 15.0, 1.0, 12299659);
    }, 0, null);
            this.cm.__add(function(): Void {
        var servante2: en.mob.AmazonSurvival = this.servante;
        var servante3: en.mob.AmazonSurvival = this.servante;
        pr.Game.ME.curLevel.fx.entityTeleport(((servante2.cx + servante2.xr) * 24.0 : Float), ((servante3.cy + servante3.yr) * 24.0 - servante3.hei * 0.5 : Float), ((hero._level == null ? null : (hero._level == null ? null : hero._level.map).getRoomAt(hero.cx, hero.cy)).x + tpSpot.cx * 24), ((hero._level == null ? null : (hero._level == null ? null : hero._level.map).getRoomAt(hero.cx, hero.cy)).y + tpSpot.cy + 1) * 24 * 0.5, 16612096, false, true, true);
    }, 0, null);
            this.cm.__add(function() {
        var arg0Servante: en.mob.AmazonSurvival = this.servante;
        var arg0Servante2: en.mob.AmazonSurvival = this.servante;
        pr.Game.ME.curLevel.lAudio.playEventAt(this.tpSpellSound, (arg0Servante.cx + arg0Servante.xr) * 24.0, (arg0Servante2.cy + arg0Servante2.yr) * 24.0 - arg0Servante2.hei * 0.5, null, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 750, null);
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

    
        }, 1000, null);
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
        this.cm.__add(function(): Void {
        this.servante.spr.get_anim().play("atkE", null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 500, null);
        this.cm.__add(function() {
        var arg0Servante: en.mob.AmazonSurvival = this.servante;
        var arg0Servante2: en.mob.AmazonSurvival = this.servante;
        pr.Game.ME.curLevel.lAudio.playEventAt(this.spellSound, (arg0Servante.cx + arg0Servante.xr) * 24.0, (arg0Servante2.cy + arg0Servante2.yr) * 24.0 - arg0Servante2.hei * 0.5, null, null, null);
    }, 0, null);
        this.cm.__add(function() {
        var arg0Servante: en.mob.AmazonSurvival = this.servante;
        var arg0Servante2: en.mob.AmazonSurvival = this.servante;
        pr.Game.ME.curLevel.fx.radiusExplosion((arg0Servante.cx + arg0Servante.xr) * 24.0 + 60.0 * this.servante.dir, (arg0Servante2.cy + arg0Servante2.yr) * 24.0, 3.5, 16776960, 0.7);
    }, 0, null);
        this.cm.__add(function() {
        var arg0Servante: en.mob.AmazonSurvival = this.servante;
        var arg0Servante2: en.mob.AmazonSurvival = this.servante;
        pr.Game.ME.curLevel.fx.dispLine((arg0Servante.cx + arg0Servante.xr) * 24.0, (arg0Servante2.cy + arg0Servante2.yr) * 24.0 - arg0Servante2.hei * 0.5, (this.servante.dir == 1 ? 0.85 : 2.29), 96.0);
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.shakeS(1.0, 1.0, 0.5);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 450, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.track(this.servante, false);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 500, null);
        this.cm.__add(function(): Void {

        (game.tw.create_(function(): Dynamic { return nameBossTxt.alpha; }, function(nameBossTxt_cap: Dynamic): Void { nameBossTxt.alpha = cast(nameBossTxt_cap, Float); }, null, 0.0, null, 600.0)).end(nameBossTxt.remove);
    
        }, 0, null);
        if (this.servante != null) {
            this.cm.__add(function(): Void {
        var cdInst: tool.Cooldown.CdInst;
        this.servante.cd._setF(1050673152, 2.5 * this.servante.cd.baseFps, false);
    }, 0, null);
        }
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
        this.servante.removeAllAffects(27);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.servante.removeAllAffects(25);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.servante.removeAllAffects(5);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.servante.setNemesisTarget(hero);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.servante.setDotsResistance(false);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.servante.inFirstBossFight = true;
    }, 0, null);
        this.cm.__add(function(): Void {
        HUD.ME.initBossBar(this.servante, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        HUD.ME.showBossBar();
    }, 0, null);
        this.cm.__add(function() {
        this.servante.cd._unsetK(1042284544);
    }, 0, null);
        this.cm.__add(function() {
        var viewport2: Viewport = hero._level.viewport;
        viewport2.tw.create_(function(): Dynamic { return viewport2.zoom; }, function(var1: Dynamic): Void {

        (viewport2).set_zoom(cast(var1, Float));
    
        }, null, 1.0, null, 500.0).update(viewport2.updateSizes);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.manager.resetBossFightData();
    }, 0, null);
        this.cm.__add(function(): Void {
        this.manager.fightAmazonIndex = 0;
    }, 0, null);
        this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
    }












}
