// This file has been completely decompiled.
package cine;

import level.LevelTypes.Marker;
import level.Room;
import libs.Process;
import libs.heaps.slib.HSprite;
import libs.misc.Tweenie.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.Text;
import libs.Cooldown;
import Viewport;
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
        this.manager = (cast hero._level.entitiesByClass.get(26020) : Array<en.AmazonManager>)[0];
        var game: pr.Game = pr.Game.ME;
        this.servanteSurvival = (cast hero._level.entitiesByClass.get(17814) : Array<en.mob.AmazonSurvival>)[0];
        this.servanteTactic = (cast hero._level.entitiesByClass.get(52880) : Array<en.mob.AmazonTactic>)[0];
        this.servanteBrutal = (cast hero._level.entitiesByClass.get(38651) : Array<en.mob.AmazonBrutal>)[0];
        var lustre: en.inter.Lustre = (cast hero._level.entitiesByClass.get(14369) : Array<en.inter.Lustre>)[0];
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
        this.cm.create({
            this.manager.chaseStarted = true;
            this.manager.startFightMusic(true);
            HUD.ME.hide(null);
            pr.Game.ME.curLevel.viewport.tweenZoom(1.2, 300.0);
            150;
            hero._level.viewport.tweenZoom(1.0, 500.0);
            pr.Game.ME.curLevel.viewport.track(lustre, false);
            450;
            for (e in (cast pr.Game.ME.curLevel.entitiesByClass.get(30847) : Array<en.inter.door.BossDoor>)) {
                e.shine = false;
                e.closeAndLock(null);
            }
            hero.lookAt(this.servanteSurvival);
            pr.Game.ME.curLevel.fx.attackAnnounce(hero);
            pr.Game.ME.curLevel.fx.attackAnnounce(this.servanteSurvival);
            260;
            x[0] = this.tw.createMs(lustre.spr.rotation, -0.7, TType.TBurnIn, 700.0);
            x[0].onEnd = function() {
                x[0] = this.tw.createMs(lustre.spr.rotation, 0.3, TType.TBurnIn, 1100.0);
                x[0].onEnd = function() {
                x[0] = this.tw.createMs(lustre.spr.rotation, -0.15, TType.TBurnIn, 700.0);
                x[0].onEnd = function() {
                lustre.enableAllPhysics();

                this.tw.createMs(lustre.spr.rotation, -0.4, TType.TLinear, 1800.0);
                };
                };
            };
            1865;
            hero.setPosCase(this.entranceRoom.x + playerFinalPos.cx, this.entranceRoom.y + playerFinalPos.cy, null, null);
            pr.Game.ME.curLevel.viewport.track(this.servanteSurvival, false);
            pr.Game.ME.curLevel.viewport.shakeS(1.0, 0.0, 0.5);
            this.servanteSurvival.spr.get_anim().play("introduction", null, null);
            200;
            this.servanteSurvival.didIntroduce = true;
            this.servanteSurvival.lookAt(hero);
            this.tw.createMs(nameBossTxt.alpha, 1.0, 400.0);
            this.cd.setS("fire", 5.0, true, null);
            this.tw.createMs(this.manager.fireAmbientChannel.volume, 1.0, 1000);
            2500;
            this.servanteSurvival.scream();
            1000;
            this.manager.fireStarted = true;
            (game.tw.createMs(nameBossTxt.alpha, 0.0, 600.0)).end(nameBossTxt.remove);
            hero._level.viewport.tweenZoom(1.0, 500.0);
            hero.lookAt(this.servanteSurvival);
            hero.noDamageDuringBossBattle = true;
            this.servanteSurvival.tpAwayFromHeroBool = false;
            this.servanteSurvival.setNemesisTarget(hero);
            this.manager.fireScroll = true;
            pr.Game.ME.curLevel.viewport.track(hero, false);
            HUD.ME.show(null);
            this.manager.initFireStartingPoint();
            this.manager.initSanicAchievement();
            this.destroyed = true;
        });
    }

    public override function postUpdate(): Void {
        this.tw.update();
        if (this.cd.has("fire")) {
            var cd2: Cooldown = this.cd;
            var value: Float = 0.06 * this.cd.baseFps;
            var flag: Bool;
            if (cd2.has("fireFx")) {
                flag = true;
            } else {
                var value2: Float;
                cd2.setF("fireFx", value, true, null);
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
