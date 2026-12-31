// This file has been completely decompiled.
package cine;

import level.LevelTypes.Marker;
import level.Room;
import libs.Process;
import libs.heaps.slib.HSprite;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.Text;
import libs.Cooldown;
import Viewport;
import libs.Cooldown.__ClosureCtx_6270;
import libs.Cooldown.__ClosureCtx_6297;
import libs.Cooldown.__ClosureCtx_6303;
import libs.Cooldown.CdInst;
import ui.HUD;

class EnterLighthouse extends GameCinematic {
    public var servanteSurvival: en.mob.AmazonSurvival;
    public var servanteTactic: en.mob.AmazonTactic;
    public var servanteBrutal: en.mob.AmazonBrutal;
    public var manager: en.AmazonManager;
    public var nbWidthCase: Int;
    public var entranceRoom: Room;

    public function new(hero: en.Hero) {
        this.nbWidthCase = 2;
        super();
        this.manager = (pr.Level.inlineL41(hero._level.entitiesByClass, 26020) : Array<en.AmazonManager>)[0];
        var game: pr.Game = pr.Game.ME;
        this.servanteSurvival = (pr.Level.inlineL41(hero._level.entitiesByClass, 17814) : Array<en.mob.AmazonSurvival>)[0];
        this.servanteTactic = (pr.Level.inlineL41(hero._level.entitiesByClass, 52880) : Array<en.mob.AmazonTactic>)[0];
        this.servanteBrutal = (pr.Level.inlineL41(hero._level.entitiesByClass, 38651) : Array<en.mob.AmazonBrutal>)[0];
        var lustre: en.inter.Lustre = (pr.Level.inlineL41(hero._level.entitiesByClass, 14369) : Array<en.inter.Lustre>)[0];
        var rooms: Array<Room> = ([] : Array<Room>);
        for (room in pr.Game.ME.curLevel.map.rooms) {
            if (room.name == "startLighthouse") {
                rooms.push(room);
            }
        }
        this.entranceRoom = rooms[0];
        var servanteTactic: en.mob.AmazonTactic = this.servanteTactic;
        if (servanteTactic.onDirChange != null && servanteTactic.dir != -1) {
            servanteTactic.onDirChange(-1);
        }
        @:bypassAccessor servanteTactic.dir = -1;
        hero.cancelMainSkills(null);
        hero.cancelVelocities();
        hero.resetTpItems();
        hero.resetChargeDashItems();
        var playerFinalPos: Marker = this.entranceRoom.getMarker("CustomSpot", "PlayerFinalPos");
        var nameBossTxt: Text = Assets.makeMedievalText(Lang.t.get(pr.Game.ME.curLevel.map.infos.name, null), true, null, null);
        game.root.addChildAt(nameBossTxt, Const.ROOT_DP_CTX_UI);
        var stageW: Int = (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var textX: Int = (Std.int(stageW - Std.int(nameBossTxt.get_textWidth() * nameBossTxt.scaleX)) >> 1);
        nameBossTxt.x = textX;
        var stageH: Int = (Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        nameBossTxt.y = stageH * 0.18;
        nameBossTxt.alpha = 0.0;
        nameBossTxt.set_visible(!ui.Console.ME.flags.exists(ui.Console.HIDE_UI));
        var lustreBaseY: Float = lustre.spr.y;
        var x: Array<Tween> = ([] : Array<Tween>);
        this.cm.__beginNewQueue();
        this.cm.__add(function(): Void {
        this.manager.chaseStarted = true;
    }, 0, null);
        this.cm.__add(function(): Void {
        this.manager.startFightMusic(true);
    }, 0, null);
        this.cm.__add(function(): Void {
        HUD.ME.hide(null);
    }, 0, null);
        this.cm.__add(function(): Void {
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;

        curLevelViewport.tw.create_(function(): Dynamic { return curLevelViewport.zoom; }, function(obj: Dynamic): Void { curLevelViewport.set_zoom(cast(obj, Float)); }, null, 1.2, null, 300.0).update(curLevelViewport.updateSizes);
        }, 0, null);
        this.cm.__add(function(): Void {
        }, 150, null);
        this.cm.__add(function() {
        var viewport: Viewport = hero._level.viewport;

        viewport.tw.create_(function(): Dynamic { return viewport.zoom; }, function(obj: Dynamic): Void {
        (viewport).set_zoom(cast(obj, Float));
        }, null, 1.0, null, 500.0).update(viewport.updateSizes);
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.track(lustre, false);
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 450, null);
        for (e in (cast pr.Game.ME.curLevel.entitiesByClass.get(30847) : Array<en.inter.door.BossDoor>)) {
            this.cm.__add(function(): Void {
        e.shine = false;
    }, 0, null);
            this.cm.__add(function(): Void {
        e.closeAndLock(null);
    }, 0, null);
        }
        this.cm.__add(function(): Void {
        hero.lookAt(this.servanteSurvival);
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.attackAnnounce(hero);
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.attackAnnounce(this.servanteSurvival);
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 260, null);
        this.cm.__add(function(): Void {
        var _tween: Tween = this.tw.create_(function(): Dynamic { return lustre.spr.rotation; }, function(x_cap: Dynamic) {
        var spr: HSprite = lustre.spr;
        spr.rotation = cast(x_cap, Float);
    }, null, -0.7, TType.TBurnIn, 700.0);
        x[0] = _tween;
        }, 0, null);
        this.cm.__add(function(): Void {
        x[0].onEnd = function() {
        var _tween: Tween = this.tw.create_(function(): Dynamic { return lustre.spr.rotation; }, function(x_cap: Dynamic) {
        var spr: HSprite = lustre.spr;
        spr.rotation = cast(x_cap, Float);
        }, null, 0.3, TType.TBurnIn, 1100.0);
        x[0] = _tween;
        x[0].onEnd = function() {
        var _tween: Tween = this.tw.create_(function(): Dynamic { return lustre.spr.rotation; }, function(x_cap: Dynamic) {
        var spr: HSprite = lustre.spr;
        spr.rotation = cast(x_cap, Float);
        }, null, -0.15, TType.TBurnIn, 700.0);
        x[0] = _tween;
        x[0].onEnd = function() {
        lustre.enableAllPhysics();

        var _tween: Tween = this.tw.create_(function(): Dynamic { return lustre.spr.rotation; }, function(x_cap: Dynamic) {
        var spr: HSprite = lustre.spr;
        spr.rotation = cast(x_cap, Float);
        }, null, -0.4, TType.TLinear, 1800.0);
        };
        };
    };
        }, 0, null);
        this.cm.__add(function(): Void {
        }, 1865, null);
        this.cm.__add(function(): Void {
        hero.setPosCase(this.entranceRoom.x + playerFinalPos.cx, this.entranceRoom.y + playerFinalPos.cy, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.track(this.servanteSurvival, false);
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.shakeS(1.0, 0.0, 0.5);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.servanteSurvival.spr.get_anim().play("introduction", null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 200, null);
        this.cm.__add(function(): Void {
        this.servanteSurvival.didIntroduce = true;
    }, 0, null);
        this.cm.__add(function(): Void {
        this.servanteSurvival.lookAt(hero);
    }, 0, null);
        this.cm.__add(function(): Void {
        var _tween: Tween = this.tw.create_(function(): Dynamic { return nameBossTxt.alpha; }, function(this_: Dynamic): Void { nameBossTxt.alpha = cast(this_, Float); }, null, 1.0, null, 400.0);
        }, 0, null);
        this.cm.__add(function() {
        var cdInst: CdInst;
        this.cd._setCd(528482304, 5.0 * this.cd.baseFps, false, null);
    }, 0, null);
        this.cm.__add(function() {
        var _tween: Tween = this.tw.create_(function(): Dynamic { return this.manager.fireAmbientChannel.volume; }, function(_setV: Dynamic): Void { this.manager.fireAmbientChannel.set_volume(cast(_setV, Float)); }, null, 1.0, null, cast 1000);
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 2500, null);
        this.cm.__add(function(): Void {
        this.servanteSurvival.scream();
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 1000, null);
        this.cm.__add(function(): Void {
        this.manager.fireStarted = true;
    }, 0, null);
        this.cm.__add(function(): Void {
        (game.tw.create_(function(): Dynamic { return nameBossTxt.alpha; }, function(nameBossTxt_cap: Dynamic): Void { nameBossTxt.alpha = cast(nameBossTxt_cap, Float); }, null, 0.0, null, 600.0)).end(nameBossTxt.remove);
        }, 0, null);
        this.cm.__add(function() {
        var viewport: Viewport = hero._level.viewport;

        viewport.tw.create_(function(): Dynamic { return viewport.zoom; }, function(obj: Dynamic): Void {
        (viewport).set_zoom(cast(obj, Float));
        }, null, 1.0, null, 500.0).update(viewport.updateSizes);
    }, 0, null);
        this.cm.__add(function(): Void {
        hero.lookAt(this.servanteSurvival);
    }, 0, null);
        this.cm.__add(function(): Void {
        hero.noDamageDuringBossBattle = true;
    }, 0, null);
        this.cm.__add(function(): Void {
        this.servanteSurvival.tpAwayFromHeroBool = false;
    }, 0, null);
        this.cm.__add(function(): Void {
        this.servanteSurvival.setNemesisTarget(hero);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.manager.fireScroll = true;
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.track(hero, false);
    }, 0, null);
        this.cm.__add(function(): Void {
        HUD.ME.show(null);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.manager.initFireStartingPoint();
    }, 0, null);
        this.cm.__add(function(): Void {
        this.manager.initSanicAchievement();
    }, 0, null);
        this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
    }

    public override function postUpdate(): Void {
        this.tw.update();
        if (this.cd.fastCheck.exists(528482304)) {
            var cd2: Cooldown = this.cd;
            var value: Float = 0.06 * this.cd.baseFps;
            var flag: Bool;
            if (cd2.fastCheck.exists(570425344)) {
                flag = true;
            } else {
                var value2: Float;
                cd2._setCd(570425344, value, false, null);
                flag = false;
            }
            if (!flag) {
                if (this.nbWidthCase < 20) {
                    this.nbWidthCase++;
                }
                for (i in 0...this.nbWidthCase) {
                    var me: pr.Game;
                    me = pr.Game.ME;
                    var curLevel: pr.Level;
                    curLevel = me.curLevel;
                    var curLevelFx: Fx;
                    curLevelFx = curLevel.fx;
                    var servanteSurvival2: en.mob.AmazonSurvival;
                    servanteSurvival2 = this.servanteSurvival;
                    var value3: Float;
                    value3 = this.nbWidthCase / 2.0;
                    var cx2: Int;
                    cx2 = servanteSurvival2.cx;
                    var cx3: Float;
                    cx3 = servanteSurvival2.cx;
                    var xr2: Float;
                    xr2 = servanteSurvival2.xr;
                    var value4: Float;
                    value4 = (cx3 + servanteSurvival2.xr) * 24.0 - Std.int(value3) * 24;
                    var value5: Float;
                    value5 = i * 24;
                    var servanteSurvival3: en.mob.AmazonSurvival;
                    servanteSurvival3 = this.servanteSurvival;
                    var cy3: Int;
                    cy3 = servanteSurvival3.cy;
                    var cy2: Float;
                    cy2 = servanteSurvival3.cy;
                    var yr2: Float;
                    yr2 = servanteSurvival3.yr;
                    curLevelFx.fireBlue(value4 + value5, (cy2 + servanteSurvival3.yr) * 24.0 + 5.0);
                }
            }
        }
    }
}
